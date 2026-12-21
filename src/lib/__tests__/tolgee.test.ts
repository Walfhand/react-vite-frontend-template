import { expect, it, vi } from 'vitest';
import { createTolgee } from '../tolgee';

// Use the bundled translations even on machines configured for live editing.
vi.mock('@/config/env', () => ({
    env: { TOLGEE_API_URL: '', TOLGEE_API_KEY: '' },
}));

it('loads the selected locale instead of displaying the English fallback', async () => {
    const tolgee = createTolgee();
    const title = () =>
        tolgee.t('home.title', 'Welcome to Your App', { noWrap: true });

    await tolgee.run();
    try {
        await tolgee.changeLanguage('fr');
        expect(title()).toBe('Bienvenue dans votre application');

        await tolgee.changeLanguage('nl');
        expect(title()).toBe('Welkom bij uw app');

        await tolgee.changeLanguage('en');
        expect(tolgee.t('nav.home', { noWrap: true })).toBe('Home');
    } finally {
        tolgee.stop();
    }
});
