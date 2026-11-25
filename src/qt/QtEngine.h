
#ifndef FREEDSPAPPLICATION_H
#define FREEDSPAPPLICATION_H

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <memory>

class QtEngine {

    int argc_;
    char** argv_;
    std::unique_ptr<QGuiApplication> app_;
    std::unique_ptr<QQmlApplicationEngine> qml_engine_;

    public:
        /* Constructor */
        /*  */
        QtEngine( int argc, char *argv[ ] );
        ~QtEngine( );
        int start_engine( void );
};

#endif // !FREEDSPAPPLICATION_H
