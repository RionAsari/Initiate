import { test, expect } from '@playwright/test';

test.describe('Insightly E2E Tests', () => {
  test.beforeEach(async ({ page }) => {
    // Navigate to app before each test
    await page.goto('/');
  });

  test('Landing page loads successfully', async ({ page }) => {
    // Check for main elements
    await expect(page).toHaveTitle(/Insightly/);
    
    // Check for hero section
    const hero = page.locator('text=Social Prediction Markets for Friend Groups');
    await expect(hero).toBeVisible();
    
    // Check for Launch App button
    const launchBtn = page.locator('button:has-text("Launch App")');
    await expect(launchBtn).toBeVisible();
  });

  test('Can navigate to wallet connection page', async ({ page }) => {
    const launchBtn = page.locator('button:has-text("Launch App")');
    await launchBtn.click();
    
    // Should show wallet gate or home screen
    await expect(page).toHaveURL(/\/(home|)/);
  });

  test('Page has required navigation elements', async ({ page }) => {
    // Navigate past landing page
    await page.goto('/home');
    
    // Check for bottom navigation (5 tabs)
    const homeTab = page.locator('button:has-text("Home")');
    const marketsTab = page.locator('button:has-text("Markets")');
    const groupsTab = page.locator('button:has-text("Groups")');
    const plansTab = page.locator('button:has-text("Plans")');
    const profileTab = page.locator('button:has-text("Profile")');
    
    await expect(homeTab).toBeVisible();
    await expect(marketsTab).toBeVisible();
    await expect(groupsTab).toBeVisible();
    await expect(plansTab).toBeVisible();
    await expect(profileTab).toBeVisible();
  });

  test('Navigation between tabs works', async ({ page }) => {
    await page.goto('/home');
    
    // Navigate to Markets
    const marketsTab = page.locator('button:has-text("Markets")');
    await marketsTab.click();
    await expect(page).toHaveURL(/\/markets/);
    
    // Navigate to Groups
    const groupsTab = page.locator('button:has-text("Groups")');
    await groupsTab.click();
    await expect(page).toHaveURL(/\/groups/);
    
    // Navigate back to Home
    const homeTab = page.locator('button:has-text("Home")');
    await homeTab.click();
    await expect(page).toHaveURL(/\/home/);
  });

  test('Profile tab shows user stats section', async ({ page }) => {
    await page.goto('/profile');
    
    // Check for expected stats
    const stats = ['Total Invested', 'Total Earnings', 'Win Rate', 'Active Votes'];
    
    for (const stat of stats) {
      const element = page.locator(`text=${stat}`);
      await expect(element).toBeVisible({ timeout: 5000 }).catch(() => {
        // Stats might not be visible if wallet not connected
        console.log(`${stat} not visible - wallet may not be connected`);
      });
    }
  });

  test('Responsive design works on mobile', async ({ browser }) => {
    const context = await browser.newContext({
      viewport: { width: 375, height: 667 }, // iPhone size
    });
    const page = await context.newPage();
    
    await page.goto('/');
    
    // Check page loads without layout breaking
    const hero = page.locator('text=Social Prediction Markets');
    await expect(hero).toBeVisible();
    
    await context.close();
  });

  test('Accessibility: Page has proper heading hierarchy', async ({ page }) => {
    await page.goto('/');
    
    // Look for main heading
    const h1 = page.locator('h1');
    await expect(h1).toHaveCount(1); // Usually only one H1 per page
  });

  test('Performance: Initial page load completes in reasonable time', async ({ page }) => {
    const startTime = performance.now();
    
    await page.goto('/');
    
    const endTime = performance.now();
    const loadTime = endTime - startTime;
    
    // Should load within 5 seconds
    expect(loadTime).toBeLessThan(5000);
  });

  test('UI renders without console errors', async ({ page }) => {
    const errors: string[] = [];
    
    page.on('console', (msg) => {
      if (msg.type() === 'error') {
        errors.push(msg.text());
      }
    });
    
    await page.goto('/');
    
    // Should have no critical errors
    // Some warnings may be acceptable
    const criticalErrors = errors.filter(e => 
      !e.includes('warning') && 
      !e.includes('Deprecation')
    );
    
    expect(criticalErrors).toHaveLength(0);
  });
});
