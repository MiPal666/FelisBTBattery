<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE TS>
<TS version="2.1" language="cs_CZ">
<context>
    <name>BluetoothDeviceModel</name>
    <message><source>Bluetooth device</source><translation>Bluetooth zařízení</translation></message>
    <message><source>Battery</source><translation>Baterie</translation></message>
    <message><source>Left</source><translation>Levé</translation></message>
    <message><source>Right</source><translation>Pravé</translation></message>
    <message><source>Case</source><translation>Pouzdro</translation></message>
    <message><source>System D-Bus is not available</source><translation>Systémový D-Bus není dostupný</translation></message>
    <message><source>BlueZ is not available: %1</source><translation>BlueZ není dostupné: %1</translation></message>
    <message><source>BlueZ returned no objects</source><translation>BlueZ nevrátilo žádné objekty</translation></message>
    <message><source>Bluetooth service is not available</source><translation>Služba Bluetooth není dostupná</translation></message>
    <message><source>Bluetooth device is no longer available</source><translation>Bluetooth zařízení už není dostupné</translation></message>
    <message><source>Connecting…</source><translation>Připojuji…</translation></message>
    <message><source>Disconnecting…</source><translation>Odpojuji…</translation></message>
    <message><source>Connection failed: %1</source><translation>Připojení se nezdařilo: %1</translation></message>
    <message><source>Disconnection failed: %1</source><translation>Odpojení se nezdařilo: %1</translation></message>
    <message><source>%1 batteries</source><translation>%1 baterie</translation></message>
    <message><source>BlueZ stopped</source><translation>BlueZ bylo zastaveno</translation></message>
</context>
<context>
    <name>MainPage</name>
    <message><source>About</source><translation>O aplikaci</translation></message>
    <message><source>Compatibility note</source><translation>Poznámka ke kompatibilitě</translation></message>
    <message><source>Refresh</source><translation>Obnovit</translation></message>
    <message><source>%1 paired · %2 connected · %3 reporting battery</source><translation>%1 spárovaných · %2 připojených · %3 hlásí baterii</translation></message>
    <message><source>Connected</source><translation>Připojeno</translation></message>
    <message><source>Disconnected</source><translation>Odpojeno</translation></message>
    <message><source>Battery</source><translation>Baterie</translation></message>
    <message><source>Source: %1</source><translation>Zdroj: %1</translation></message>
    <message><source>Battery is not reported by BlueZ</source><translation>BlueZ nehlásí stav baterie</translation></message>
    <message><source>Tap to disconnect</source><translation>Klepnutím odpojit</translation></message>
    <message><source>Tap to connect</source><translation>Klepnutím připojit</translation></message>
    <message><source>No paired Bluetooth devices</source><translation>Žádná spárovaná Bluetooth zařízení</translation></message>
    <message><source>Pair a Bluetooth device in system settings and refresh.</source><translation>Spárujte Bluetooth zařízení v systémovém nastavení a obnovte seznam.</translation></message>
</context>
<context>
    <name>NoticePage</name>
    <message><source>Compatibility note</source><translation>Poznámka ke kompatibilitě</translation></message>
    <message><source>Bluetooth devices come in many different configurations, and it is not possible for us to test every available model.</source><translation>Bluetooth zařízení existují v mnoha různých provedeních a není v našich možnostech otestovat všechny dostupné modely.</translation></message>
    <message><source>Battery information, including separate values for the left and right earbuds and charging case, depends on the individual device and on what the system Bluetooth stack exposes through BlueZ.</source><translation>Informace o baterii, včetně samostatných hodnot pro levé a pravé sluchátko a nabíjecí pouzdro, závisí na konkrétním zařízení a na tom, co systémový Bluetooth stack zpřístupní přes BlueZ.</translation></message>
    <message><source>Felis BT Battery Audio displays only values actually reported by the Bluetooth device and system stack. It never estimates battery levels.</source><translation>Felis BT Battery Audio zobrazuje pouze hodnoty, které skutečně hlásí Bluetooth zařízení a systémový stack. Stav baterie nikdy neodhaduje.</translation></message>
    <message><source>We welcome feedback on GitHub about any Bluetooth device, whether it works correctly or not. Please include the device model, Sailfish OS version and which battery values are displayed.</source><translation>Uvítáme zkušenosti s jakýmkoli Bluetooth zařízením na GitHubu, ať už funguje správně, nebo ne. Uveďte prosím model zařízení, verzi Sailfish OS a které údaje o baterii se zobrazují.</translation></message>
    <message><source>Open GitHub issues</source><translation>Otevřít GitHub Issues</translation></message>
    <message><source>Tested environment</source><translation>Testované prostředí</translation></message>
    <message><source>Primary test scope: Bluetooth audio devices on Jolla Phone 2026 / Sailfish OS with BlueZ 5.87.</source><translation>Hlavní rozsah testování: Bluetooth audio zařízení na Jolla Phone 2026 / Sailfish OS s BlueZ 5.87.</translation></message>
    <message><source>Multiple batteries</source><translation>Více baterií</translation></message>
    <message><source>The GUI can display multiple BlueZ Battery1 components (for example left, right and case), but this has not been verified on physical hardware. On the tested BlueZ 5.87 stack, TWS audio devices normally expose only a single HFP or aggregate battery value.</source><translation>GUI umí zobrazit více komponent BlueZ Battery1 (například levé, pravé a pouzdro), ale na fyzickém hardwaru to zatím nebylo možné ověřit. Na testovaném stacku BlueZ 5.87 TWS audio zařízení běžně zpřístupňují pouze jednu HFP nebo agregovanou hodnotu baterie.</translation></message>
    <message><source>Non-audio devices</source><translation>Neaudio zařízení</translation></message>
    <message><source>Suitable non-audio hardware reporting a battery through BlueZ was not available for testing. Devices exposing the standard org.bluez.Battery1 interface are intended to be displayed, but this is currently unverified on real hardware.</source><translation>Pro test nebylo k dispozici vhodné neaudio zařízení, které hlásí baterii přes BlueZ. Zařízení zpřístupňující standardní rozhraní org.bluez.Battery1 má aplikace zobrazit, ale na skutečném hardwaru to zatím není ověřeno.</translation></message>
</context>
<context>
    <name>AboutPage</name>
    <message><source>About</source><translation>O aplikaci</translation></message>
    <message><source>Version %1</source><translation>Verze %1</translation></message>
    <message><source>Bluetooth battery monitor and connection control for Sailfish OS.</source><translation>Sledování baterií a ovládání připojení Bluetooth zařízení pro Sailfish OS.</translation></message>
    <message><source>Shows battery values actually reported by Bluetooth devices and lets you connect or disconnect paired devices through BlueZ.</source><translation>Zobrazuje hodnoty baterie skutečně hlášené Bluetooth zařízeními a umožňuje připojit nebo odpojit spárovaná zařízení přes BlueZ.</translation></message>
    <message><source>The package also includes the FelisBTBattery oFono companion plugin, which publishes supported HFP audio battery reports to BlueZ.</source><translation>Balíček také obsahuje doprovodný oFono plugin FelisBTBattery, který publikuje podporované HFP údaje o baterii audio zařízení do BlueZ.</translation></message>
    <message><source>It does not estimate battery charge and does not use vendor-specific battery protocols.</source><translation>Stav baterie neodhaduje a nepoužívá protokoly baterie specifické pro výrobce.</translation></message>
    <message><source>Created by Michal with the assistance of Klára (AI).</source><translation>Vytvořil Michal s pomocí Kláry (AI)</translation></message>
    <message><source>Source code on GitHub</source><translation>Zdrojový kód na GitHubu</translation></message>
    <message><source>License</source><translation>Licence</translation></message>
    <message><source>This application is free software under GNU GPL version 3 or later (GPL-3.0-or-later). The bundled oFono companion plugin is licensed under GPL-2.0-or-later.</source><translation>Tato aplikace je svobodný software pod licencí GNU GPL verze 3 nebo novější (GPL-3.0-or-later). Přibalený doprovodný oFono plugin je licencován pod GPL-2.0-or-later.</translation></message>
    <message><source>Open compatibility note</source><translation>Otevřít poznámku ke kompatibilitě</translation></message>
</context>
<context>
    <name>CoverPage</name>
    <message><source>%1 connected</source><translation>Připojeno: %1</translation></message>
</context>
</TS>
