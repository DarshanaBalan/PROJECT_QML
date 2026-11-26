#pragma once

#include <QObject>
#include <QTimer>

class AuthController final : public QObject {
    Q_OBJECT
    Q_PROPERTY(bool busy READ busy NOTIFY busyChanged)
    Q_PROPERTY(bool authenticated READ authenticated NOTIFY authenticatedChanged)
    Q_PROPERTY(QString errorMessage READ errorMessage NOTIFY errorMessageChanged)
    Q_PROPERTY(QString userName READ userName NOTIFY userChanged)
    Q_PROPERTY(QString userEmail READ userEmail NOTIFY userChanged)
    Q_PROPERTY(QString sessionToken READ sessionToken NOTIFY userChanged)

public:
    explicit AuthController(QObject* parent = nullptr);

    bool busy() const { return m_busy; }
    bool authenticated() const { return m_authenticated; }
    QString errorMessage() const { return m_error; }
    QString userName() const { return m_userName; }
    QString userEmail() const { return m_userEmail; }
    QString sessionToken() const { return m_sessionToken; }

    Q_INVOKABLE void login(const QString& email, const QString& password);
    Q_INVOKABLE void logout();
    Q_INVOKABLE void clearError();
    Q_INVOKABLE bool isValidEmail(const QString& email) const;

signals:
    void busyChanged();
    void authenticatedChanged();
    void errorMessageChanged();
    void userChanged();
    void loginSucceeded();
    void loginFailed();

private:
    void setBusy(bool value);
    void setError(const QString& message);
    void finishLogin(bool ok, const QString& message);
    void setUser(const QString& name, const QString& email, const QString& token);

    QTimer m_delay;

    bool m_busy{false};
    bool m_authenticated{false};
    QString m_error;
    QString m_userName;
    QString m_userEmail;
    QString m_sessionToken;

    QString m_pendingEmail;
    QString m_pendingPassword;
};