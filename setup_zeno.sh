#!/data/data/com.termux/files/usr/bin/bash

echo ""
echo "================================================"
echo "   Configuration Zeno1 - IA locale"
echo "================================================"
echo ""

echo "[1/5] Mise a jour de Termux..."
apt update -y && apt full-upgrade -y
echo "OK"
echo ""

echo "[2/5] Installation Ollama..."
pkg install -y ollama
echo "OK"
echo ""

echo "[3/5] Configuration demarrage automatique..."
mkdir -p $HOME/.termux/boot
cat > $HOME/.termux/boot/start_ollama.sh << 'BOOTEOF'
#!/data/data/com.termux/files/usr/bin/bash
sleep 15
ollama serve &
BOOTEOF
chmod +x $HOME/.termux/boot/start_ollama.sh
echo "OK"
echo ""

echo "[4/5] Demarrage Ollama..."
ollama serve &
sleep 5
echo "OK"
echo ""

echo "[5/5] Telechargement modele qwen2.5:3b (~2 GB)..."
echo "Patience, cela peut prendre 15-30 minutes..."
ollama pull qwen2.5:3b

echo ""
echo "================================================"
echo "   INSTALLATION TERMINEE !"
echo "   Retourne dans Zeno1 et appuie sur C'est fait"
echo "================================================"
echo ""
