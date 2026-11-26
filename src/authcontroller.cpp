#include "authcontroller.h"

#include <QRegularExpression>

AuthController::AuthController(QObject* parent)
    : QObject(parent)
{
    m_delay.setSingleShot(true);
    m_delay.setInterval(900);
    connect(&m_delay, &QTimer::timeout, this, [this] {
        const bool demoOk = m_pendingEmail.compare(QStringLiteral("demo@example.com"), Qt::CaseInsensitive) == 0
            && m_pendingPassword == QStringLiteral("demo1234");
        if (demoOk) {
            setUser(QStringLiteral("Darshana"), m_pendingEmail, QStringLiteral("tok_demo_7f3a"));
            m_authenticated = true;
            emit authenticatedChanged();
            emit userChanged();
            setError({});
            emit loginSucceeded();
        } else {
            setError(QStringLiteral("Invalid email or password. Use demo@example.com / demo1234."));
            emit loginFailed();
        }
        setBusy(false);
    });
}

void AuthController::login(const QString& email, const QString& password)
{
    if (m_busy)
        return;

    clearError();

    const QString trimmedEmail = email.trimmed();
    if (!isValidEmail(trimmedEmail)) {
        setError(QStringLiteral("Enter a valid email address."));
        emit loginFailed();
        return;
    }
    if (password.size() < 6) {
        setError(QStringLiteral("Password must be at least 6 characters."));
        emit loginFailed();
        return;
    }

    m_pendingEmail = trimmedEmail;
    m_pendingPassword = password;
    setBusy(true);
    m_delay.start();
}

void AuthController::logout()
{
    if (m_busy)
        return;

    m_authenticated = false;
    m_userName.clear();
    m_userEmail.clear();
    m_sessionToken.clear();
    setError({});
    emit authenticatedChanged();
    emit userChanged();
}

void AuthController::clearError()
{
    if (m_error.isEmpty())
        return;
    m_error.clear();
    emit errorMessageChanged();
}

bool AuthController::isValidEmail(const QString& email) const
{
    static const QRegularExpression pattern(
        QStringLiteral(R"(^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$)"));
    return pattern.match(email.trimmed()).hasMatch();
}

void AuthController::setBusy(bool value)
{
    if (m_busy == value)
        return;
    m_busy = value;
    emit busyChanged();
}

void AuthController::setError(const QString& message)
{
    if (m_error == message)
        return;
    m_error = message;
    emit errorMessageChanged();
}

void AuthController::setUser(const QString& name, const QString& email, const QString& token)
{
    m_userName = name;
    m_userEmail = email;
    m_sessionToken = token;
}