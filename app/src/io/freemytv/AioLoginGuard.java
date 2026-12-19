package io.freemytv;

/**
 * Remembers a refused password login until the address or account changes. Asking again on every
 * refresh only fills the manager's sign-in limit, which then locks out the whole household.
 */
final class AioLoginGuard {
    private String key, message;

    synchronized String refusal(String login) { return login.equals(key) ? message : null; }

    synchronized void refuse(String login, String why) { key = login; message = why; }

    synchronized void clear() { key = message = null; }
}
