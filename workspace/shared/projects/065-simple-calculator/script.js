(() => {
  const primaryDisplay = document.querySelector('[data-display-primary]');
  const secondaryDisplay = document.querySelector('[data-display-secondary]');
  const controls = document.querySelector('[data-controls]');
  const ctaButton = document.querySelector('[data-scroll-target]');

  let firstOperand = null;
  let operator = null;
  let waitingForSecondOperand = false;

  const operatorSymbols = {
    add: '+',
    subtract: '−',
    multiply: '×',
    divide: '÷'
  };

  const operations = {
    add: (a, b) => a + b,
    subtract: (a, b) => a - b,
    multiply: (a, b) => a * b,
    divide: (a, b) => (b === 0 ? 'Error' : a / b)
  };

  const setPrimary = (value) => {
    primaryDisplay.textContent = value;
  };

  const setSecondary = (value) => {
    secondaryDisplay.textContent = value;
  };

  const formatNumber = (value) => {
    if (value === null || value === undefined) return '0';
    if (value === 'Error') return 'Error';
    const num = Number(value);
    if (!Number.isFinite(num)) return 'Error';
    const trimmed = parseFloat(num.toFixed(10));
    const text = trimmed.toString();
    return text.length > 12 ? trimmed.toExponential(6) : text;
  };

  const showError = (message = 'Undefined operation') => {
    setPrimary('Error');
    setSecondary(message);
    firstOperand = null;
    operator = null;
    waitingForSecondOperand = false;
  };

  const updateExpression = (explicitSecond = null) => {
    if (firstOperand === null || !operator) {
      setSecondary(primaryDisplay.textContent);
      return;
    }
    const symbol = operatorSymbols[operator] ?? '';
    const secondValue = explicitSecond ?? (waitingForSecondOperand ? '' : primaryDisplay.textContent);
    const tail = secondValue ? ` ${secondValue}` : '';
    setSecondary(`${formatNumber(firstOperand)} ${symbol}${tail}`.trim());
  };

  const inputDigit = (digit) => {
    if (waitingForSecondOperand) {
      setPrimary(digit);
      waitingForSecondOperand = false;
      return;
    }
    if (primaryDisplay.textContent === '0' || primaryDisplay.textContent === 'Error') {
      setPrimary(digit);
    } else {
      setPrimary(primaryDisplay.textContent + digit);
    }
  };

  const inputDecimal = () => {
    if (waitingForSecondOperand) {
      setPrimary('0.');
      waitingForSecondOperand = false;
      return;
    }
    if (!primaryDisplay.textContent.includes('.')) {
      setPrimary(`${primaryDisplay.textContent || '0'}.`);
    }
  };

  const toggleSign = () => {
    const current = primaryDisplay.textContent;
    if (current === 'Error') return;
    if (current.startsWith('-')) {
      setPrimary(current.slice(1));
    } else if (current !== '0') {
      setPrimary(`-${current}`);
    }
  };

  const clearEntry = () => {
    setPrimary('0');
  };

  const clearAll = () => {
    firstOperand = null;
    operator = null;
    waitingForSecondOperand = false;
    setPrimary('0');
    setSecondary('0');
  };

  const performCalculation = (op, first, second) => {
    const handler = operations[op];
    if (!handler) return second;
    return handler(first, second);
  };

  const handleOperator = (nextOperator) => {
    const inputValue = Number(primaryDisplay.textContent);

    if (operator && waitingForSecondOperand) {
      operator = nextOperator;
      updateExpression('');
      return;
    }

    if (firstOperand === null) {
      firstOperand = inputValue;
    } else if (operator) {
      const result = performCalculation(operator, firstOperand, inputValue);
      if (result === 'Error') {
        showError('Cannot divide by zero');
        return;
      }
      firstOperand = result;
      setPrimary(formatNumber(result));
    }

    operator = nextOperator;
    waitingForSecondOperand = true;
    updateExpression('');
  };

  const evaluate = () => {
    if (operator === null || firstOperand === null || waitingForSecondOperand) {
      updateExpression('');
      return;
    }

    const secondOperand = Number(primaryDisplay.textContent);
    const previousValue = firstOperand;
    const result = performCalculation(operator, firstOperand, secondOperand);

    if (result === 'Error') {
      showError('Cannot divide by zero');
      return;
    }

    const formatted = formatNumber(result);
    setPrimary(formatted);
    setSecondary(`${formatNumber(previousValue)} ${operatorSymbols[operator]} ${formatNumber(secondOperand)} =`);

    firstOperand = result;
    operator = null;
    waitingForSecondOperand = false;
  };

  const handleAction = (action) => {
    switch (action) {
      case 'clear-all':
        clearAll();
        break;
      case 'clear-entry':
        clearEntry();
        break;
      case 'decimal':
        inputDecimal();
        break;
      case 'evaluate':
        evaluate();
        break;
      case 'sign':
        toggleSign();
        break;
      default:
        break;
    }
    updateExpression('');
  };

  controls?.addEventListener('click', (event) => {
    const button = event.target.closest('button');
    if (!button) return;

    button.classList.add('pressed');
    setTimeout(() => button.classList.remove('pressed'), 150);

    if (button.dataset.digit) {
      inputDigit(button.dataset.digit);
      updateExpression('');
      return;
    }

    if (button.dataset.operator) {
      handleOperator(button.dataset.operator);
      return;
    }

    if (button.dataset.action) {
      handleAction(button.dataset.action);
    }
  });

  const keyOperatorMap = {
    '+': 'add',
    '-': 'subtract',
    '*': 'multiply',
    'x': 'multiply',
    'X': 'multiply',
    '/': 'divide'
  };

  document.addEventListener('keydown', (event) => {
    const { key } = event;
    if (key >= '0' && key <= '9') {
      inputDigit(key);
      updateExpression('');
      return;
    }

    if (key === '.' || key === ',') {
      inputDecimal();
      updateExpression('');
      return;
    }

    if (key === 'Enter' || key === '=') {
      event.preventDefault();
      evaluate();
      return;
    }

    if (key === 'Backspace') {
      event.preventDefault();
      clearEntry();
      updateExpression('');
      return;
    }

    if (key === 'Escape') {
      clearAll();
      return;
    }

    const mappedOperator = keyOperatorMap[key];
    if (mappedOperator) {
      event.preventDefault();
      handleOperator(mappedOperator);
    }
  });

  ctaButton?.addEventListener('click', (event) => {
    event.preventDefault();
    const selector = ctaButton.dataset.scrollTarget;
    const target = document.querySelector(selector);
    target?.scrollIntoView({ behavior: 'smooth', block: 'center' });
    ctaButton.classList.add('cta-button--active');
    setTimeout(() => ctaButton.classList.remove('cta-button--active'), 400);
  });

  clearAll();
  console.info('Simple Calculator ready for input.');
})();
