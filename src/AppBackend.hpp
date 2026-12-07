#pragma once

#include <QObject>
#include <QString>
#include <QAbstractItemModel>
#include <QUrl>
#include <QStringList>

#include "WorkbookManager.hpp"
#include "WpisModel.hpp"
#include "CsvManager.hpp"
#include "Recents.hpp"
#include "Calculator.hpp"

class AppBackend : public QObject{

    Q_OBJECT
    Q_PROPERTY(int wpisCount READ wpisCount NOTIFY wpisCountChanged)
    Q_PROPERTY(QAbstractItemModel* wpisyModel READ wpisyModel CONSTANT)
    Q_PROPERTY(QStringList recentFiles READ recentFiles NOTIFY recentFilesChanged)

    public: 
        AppBackend(QObject *parent=nullptr);

        Q_INVOKABLE int transactionCount() const;
        Q_INVOKABLE bool addWpis(const QString &date, const QString &type, double amount, const QString &comment);
        Q_INVOKABLE bool removeWpis(int id);
        Q_INVOKABLE bool zapiszCsv(const QUrl &url);
        Q_INVOKABLE bool otworzOstatniPlik(const QString &sciezka);
        Q_INVOKABLE bool otworzCsv(const QUrl &url);
        Q_INVOKABLE bool wyczyscRecentFiles();
        Q_INVOKABLE double obliczSrednia();
        Q_INVOKABLE double obliczSredniaPrzychody();
        Q_INVOKABLE double obliczSredniaWydatki();
        Q_INVOKABLE double obliczSumaPrzychody();
        Q_INVOKABLE double obliczSumaWydatki();
        Q_INVOKABLE double obliczMinPrzychody();
        Q_INVOKABLE double obliczMinWydatki();
        Q_INVOKABLE double obliczMaxPrzychody();
        Q_INVOKABLE double obliczMaxWydatki();
        Q_INVOKABLE double obliczMedianaPrzychody();
        Q_INVOKABLE double obliczMedianaWydatki();
        Q_INVOKABLE double obliczBilans();
        Q_INVOKABLE double obliczProcentOszczednosci();
        
        int wpisCount() const;
        QAbstractItemModel* wpisyModel();
        QStringList recentFiles() const;


    signals:
        void wpisCountChanged();
        void recentFilesChanged();

    private:
        WorkbookManager m_workbook;
        WpisModel m_wpisyModel;
        CsvManager m_csvManager;
        Recents m_recentFiles;
        Calculator m_calculator;
};