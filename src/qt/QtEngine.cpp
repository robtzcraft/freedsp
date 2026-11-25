
#include <iostream>
#include <QCoreApplication>
#include <QGuiApplication>
#include <QUrl>
#include "./QtEngine.h"

QtEngine::QtEngine( int argc, char *argv[ ] ) : argc_( argc ), argv_( argv ) {
    app_ = std::make_unique<QGuiApplication>( argc_, argv_ );
    qml_engine_ = std::make_unique<QQmlApplicationEngine>( );
    app_->setQuitOnLastWindowClosed( true );
}

QtEngine::~QtEngine( ) = default;

int QtEngine::start_engine( void ) {
    std::string qml_files_relative_path = "somethign";
    std::cout << "Starting Qt engine" << std::endl;

    if( !app_ || !qml_engine_ ) return -1;

    const QUrl url( "./src/qt/main_window/Mod.qml" );
    qml_engine_ -> load( url );
    
    if( qml_engine_ -> rootObjects( ).isEmpty( ) ) {
        std::cerr << "Failed to load QML root object" << std::endl;
        return -1;
    }

    return app_ ? app_ -> exec( ) : -1;
}
