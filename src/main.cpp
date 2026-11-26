#include "authcontroller.h"

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>

#include <memory>

int main(int argc, char* argv[])
{
    QGuiApplication app(argc, argv);
    QQuickStyle::setStyle(QStringLiteral("Material"));
    app.setOrganizationName(QStringLiteral("Darshana"));
    app.setApplicationName(QStringLiteral("QtAuthFlow"));

    const auto auth = std::make_unique<AuthController>();

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty(QStringLiteral("auth"), auth.get());

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        [] { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule(QStringLiteral("AuthFlow"), QStringLiteral("Main"));
    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}