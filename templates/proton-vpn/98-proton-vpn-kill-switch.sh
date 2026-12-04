# Proton VPN: kill switch permanente no boot - VoidBR (runit)
# Equivale ao proton-vpn-kill-switch-boot.service do Arch/Debian: roda no
# estágio 1 do runit, antes de qualquer serviço de rede subir.
# O app grava/remove o arquivo abaixo quando o modo permanente é ligado/desligado
# (voidbr-kill-switch-runit.patch).

if [ -e /var/lib/proton-vpn/kill-switch-permanent ] &&
	[ -x /usr/libexec/proton-vpn-kill-switch-service ]; then
	msg "Proton VPN: aplicando kill switch permanente..."
	/usr/libexec/proton-vpn-kill-switch-service --apply-boot-rules ||
		msg_warn "Proton VPN: falha ao aplicar o kill switch permanente"
fi
