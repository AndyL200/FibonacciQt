#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <fibo.h>


int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    //create calc object
    fibo calc;

    QQmlApplicationEngine engine;
    //pass object to engine context
    engine.rootContext()->setContextProperty("calc", &calc);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("qck", "Main");

    return app.exec();
}
