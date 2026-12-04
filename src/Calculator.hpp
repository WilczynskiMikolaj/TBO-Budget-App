#pragma once

#include <QString>
#include <QStringList>

#include "Wpis.hpp"

class Calculator
{
public:
    double obliczSrednia(QVector<Wpis> m_wpisy, QString reqType = NULL);
};