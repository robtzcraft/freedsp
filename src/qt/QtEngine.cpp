
#include <iostream>
#include <QGuiApplication>
#include "./QtEngine.h"

QtEngine::QtEngine( int argc, char *argv[ ] ) : argc_( argc ), argv_( argv ) {
    app_ = std::make_unique<QGuiApplication>( argc_, argv_ );
    app_->setQuitOnLastWindowClosed( true );
}

int QtEngine::start_engine( void ) {
    std::cout << "Starting Qt engine" << std::endl;
    return app_ ? app_->exec( ) : -1;
}
