#pragma once

#include <QString>
#include <QStringList>
#include <QVector>

#include "Wpis.hpp"

class Calculator
{
public:
    double obliczSrednia(QVector<Wpis> m_wpisy, QString reqType = NULL);
    double obliczSuma(QVector<Wpis> m_wpisy, QString reqType);
    double obliczMin(QVector<Wpis> m_wpisy, QString reqType);
    double obliczMax(QVector<Wpis> m_wpisy, QString reqType);
    double obliczMediana(QVector<Wpis> m_wpisy, QString reqType);
    double obliczBilans(QVector<Wpis> m_wpisy);
    double obliczProcentOszczednosci(QVector<Wpis> m_wpisy);
};