
#ifndef FREEDSPAPPLICATION_H
#define FREEDSPAPPLICATION_H

#include <QGuiApplication>
#include <memory>

class QtEngine {

    int argc_;
    char** argv_;
    std::unique_ptr<QGuiApplication> app_;

    public:
        /* Constructor */
        /*  */
        QtEngine( int argc, char *argv[ ] );
        int start_engine( void );
};

#endif // !FREEDSPAPPLICATION_H
