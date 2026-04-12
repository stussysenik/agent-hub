---
name: testing-harness
description: Provides testing workflows and command patterns for Playwright, Cypress, and Vitest. Use when setting up, running, debugging, or reviewing frontend and end-to-end tests.
---

# Testing Harness Skill

Comprehensive testing patterns across Playwright, Cypress, and Vitest.

## Playwright Patterns

### Test Locations
- E2E tests: `tests/` or `e2e/`
- Component tests: `tests/components/` or `src/**/*.spec.ts`

### Common Commands
- Run all: `npx playwright test`
- Run headed: `npx playwright test --headed`
- Debug mode: `npx playwright test --debug`
- UI mode: `npx playwright test --ui`
- Run specific test: `npx playwright test tests/example.spec.ts`
- Run specific browser: `npx playwright test --project=chromium`

### Best Practices
- Use `page.getByRole()` over CSS selectors for accessibility
- Leverage auto-waiting (no need for manual `waitFor` in most cases)
- Use `expect(page).toHaveURL()` for navigation assertions
- Take screenshots for visual regression: `await page.screenshot({ path: 'screenshot.png' })`

## Cypress Patterns

### Test Locations
- E2E tests: `cypress/e2e/`
- Component tests: `cypress/component/`

### Common Commands
- Run all: `npx cypress run`
- Open UI: `npx cypress open`
- Run headless: `npx cypress run --headless`
- Run specific test: `npx cypress run --spec "cypress/e2e/example.cy.js"`

### Best Practices
- Use `cy.intercept()` for network mocking
- Leverage custom commands in `cypress/support/commands.js`
- Use data attributes for selectors: `cy.get('[data-testid="submit"]')`
- Chain assertions: `cy.get('.alert').should('be.visible').and('contain', 'Success')`

## Vitest Patterns

### Test Locations
- Unit tests: `__tests__/` or `*.test.ts` or `*.spec.ts`
- Co-located tests: `src/**/*.test.ts`

### Common Commands
- Run all: `npm run test` or `npx vitest`
- Watch mode: `npx vitest --watch`
- UI mode: `npx vitest --ui`
- Coverage: `npx vitest --coverage`
- Run specific test: `npx vitest path/to/test.test.ts`

### Best Practices
- Use `describe()` blocks for grouping related tests
- Mock modules with `vi.mock('module-name')`
- Use `beforeEach()` for test setup, `afterEach()` for cleanup
- Test edge cases and error conditions, not just happy paths

## Testing Strategy

### Pyramid Approach
1. **Unit tests (70%)** - Vitest for business logic, pure functions, utilities
2. **Integration tests (20%)** - Vitest + Testing Library for component integration
3. **E2E tests (10%)** - Playwright for critical user flows

### When to Use Each Tool

**Vitest:**
- Pure functions and utilities
- Business logic and state management
- API clients and data transformers
- Fast feedback loop during development

**Playwright:**
- Complete user journeys (login → dashboard → action)
- Multi-page workflows
- Visual regression testing
- Performance audits with Lighthouse
- Cross-browser testing

**Cypress:**
- Component testing with real browser environment
- Network intercepting and mocking
- Time travel debugging
- Rapid feedback for UI changes

## Visual Verification Workflow

When using Chrome DevTools MCP with testing:

1. **Take baseline screenshots:**
   ```bash
   npx playwright test --update-snapshots
   ```

2. **Run visual tests:**
   ```bash
   npx playwright test --project=chromium
   ```

3. **Use Chrome DevTools for debugging:**
   - Take screenshots at failure points
   - Inspect DOM state
   - Monitor network requests
   - Audit performance

4. **Autonomous testing loop:**
   ```
   while tests_fail:
       run_tests()
       if visual_regression:
           take_screenshot()
           analyze_diff()
       fix_issue()
       commit_if_passing()
   ```

## Common Patterns

### Playwright Test Structure
```typescript
import { test, expect } from '@playwright/test';

test.describe('Feature Name', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/');
  });

  test('should do something', async ({ page }) => {
    await page.getByRole('button', { name: 'Submit' }).click();
    await expect(page.getByText('Success')).toBeVisible();
  });
});
```

### Vitest Test Structure
```typescript
import { describe, it, expect, beforeEach } from 'vitest';
import { myFunction } from './myFunction';

describe('myFunction', () => {
  beforeEach(() => {
    // Setup
  });

  it('should return expected output', () => {
    const result = myFunction('input');
    expect(result).toBe('expected');
  });
});
```

## Troubleshooting

### Playwright Issues
- **Timeout errors:** Increase timeout with `test.setTimeout(60000)`
- **Flaky tests:** Add explicit waits with `await page.waitForLoadState('networkidle')`
- **Element not found:** Use `page.waitForSelector()` before interaction

### Cypress Issues
- **Command timeout:** Increase in `cypress.config.js`: `defaultCommandTimeout: 10000`
- **Network race conditions:** Use `cy.intercept()` with `cy.wait('@alias')`
- **Detached DOM:** Add `{ timeout: 10000 }` to assertions

### Vitest Issues
- **Module not found:** Check `vitest.config.ts` for path aliases
- **Async issues:** Ensure `async/await` or return promises
- **Mock not working:** Call `vi.clearAllMocks()` in `afterEach()`

## Resources

- Playwright Docs: https://playwright.dev/
- Cypress Docs: https://docs.cypress.io/
- Vitest Docs: https://vitest.dev/
- Testing Library: https://testing-library.com/
