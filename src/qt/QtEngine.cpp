
#include <QCoreApplication>
#include <QGuiApplication>
#include <QUrl>
#include <QQmlContext>

#include "./QtEngine.h"
#include "../lib/audio.h"

QtEngine::QtEngine( int argc, char *argv[ ] ) : argc_( argc ), argv_( argv ) {
    app_ = std::make_unique<QGuiApplication>( argc_, argv_ );

    start_audio_thread( );

    qml_engine_ = std::make_unique<QQmlApplicationEngine>( );
    app_->setQuitOnLastWindowClosed( true );
}

QtEngine::~QtEngine( ) {
    qml_engine_.reset( );
    app_.reset( );

    stop_audio_thread( );
};

int QtEngine::start_engine( void ) {
    if( !app_ || !qml_engine_ ) return -1;
    const QUrl url( "./src/qt/windows/Main.qml" );
    // qml_engine_ -> rootContext( ) -> setContextProperty( "pw_version", QString::fromUtf8( '' ) );
    qml_engine_ -> load( url );
    if( qml_engine_ -> rootObjects( ).isEmpty( ) ) return -1;

    return app_ ? app_ -> exec( ) : -1;
}
