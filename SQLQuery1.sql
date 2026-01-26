USE [master]
GO

/****** Object:  Database [EventifyDb]    Script Date: 2026-01-26 10:48:02 ******/
CREATE DATABASE [EventifyDb]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'EventifyDb', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\EventifyDb.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'EventifyDb_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\EventifyDb_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [EventifyDb].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO

ALTER DATABASE [EventifyDb] SET ANSI_NULL_DEFAULT OFF 
GO