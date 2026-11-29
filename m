Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983590;
	b=ElsAm+2cwY9UoW9G+ZHa0100d/wHK/QPGyfFr+++AuT/iHj2BvjjOw0EA4nKOuvjsXSb
	 q29x5Hx+BNAavFcJErZ9VbWSaF+fRdWza2tS9bZzqzk1DieubwoX/rRW+OWIZHjC6ake7
	 KQ/camRhqdmGXuQa+8dXvjQWrRlT6kKK0+6uh03KEXXQx8qBDKxOUh0pOIvFXJhDxttVu
	 3wxbhvN1WrdsiTQC3JaOEC5r6dMrPrqJslt6jCZ4jxvQiIhPTXa24keuR8TP4mJ2Q2Jsb
	 C0kZ/GR9EsgM4/YOUYwjVjBEPTJ+4cO2pvL1NAqh1JKDWsLd0DtQAnHQ47MnsXidv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983590;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=rM/fsCc4qUx4BwBwhHI/BHAdvXsz6VcvMH2O7jdbFfg=;
	b=puDme8sum9JDURe+E5YGBHTaXPDhOkwwkTZx1qHLrQLfBqxlTqZZ+qlK0OVB0kxEFEWD
	 bZA1D2IHxPcD3WPQFovq/co8lLctHerBaNi5n6EZPJhzbEmffkkNv7BrTU0HGmNJbUBRl
	 oET6H2/EA6i+6RKLqrYBxXOn2TxLKncItKMC2P9dCwrgY95PZ3SlvevLh3q6tlE+nQG78
	 qB5Rjmc5plk5c16FTZndKHDd7Z52dpQmA2NrD23ACNvyyAuYsBsg4UC+Xe9/jLNCMfOIA
	 fbAZc08q374FRiFwvxc7G1MOF8FbI/BQiSxdfbP0pN+J7/ueSBxXHLHbQ15S3MW+IBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuta.io;
	spf=pass smtp.mailfrom=tuta.io;
	dkim=pass header.d=tuta.io header.i=@tuta.io header.a=rsa-sha256 header.s=s1 header.b=yD8sdCu1;
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89540606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 20:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89540606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuta.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuta.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuta.io header.i=@tuta.io header.a=rsa-sha256 header.s=s1 header.b=yD8sdCu1
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id CD9DF1AEFD874
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 21:19:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1795983587;
	s=s1; d=tuta.io;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Date:Date:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:Sender:Feedback-ID;
	bh=rM/fsCc4qUx4BwBwhHI/BHAdvXsz6VcvMH2O7jdbFfg=;
	b=yD8sdCu1cMJ9uJDPjeKK8l9VIbGZ6rTc9sDF5i/xRsD59C8xDulrMTzZwPv1JZgM
	iN3ZPdSEOi7onmXvNKEo3S/dPHSY4bgq/YrH1bTLZZbpGncehZLIZ2HV6o55RmXqja2
	0j97tnYvmEDply3KefiG+y5rfBROHgLf4AqEPtHaSCiIipZW5GL6AXddxqAiMUev7Yr
	93uzNtDP3uFXYObvhjrNrrE7B9rLlih/V4sHODROKvEb2aqzfeZN7LAi1QLFdgOy2WX
	jkPVxzgJMtlpwrycGEy4Rkh4mg2SYUNW/9fOjUGlPHtyDvGWdcl2fT65eOD7de596ZP
	5/GUqnyJ0Q==
Date: Sun, 29 Nov 2026 21:19:47 +0100 (CET)
From: lpx1@tuta.io
To: Linux Wireless <linux-wireless@vger.kernel.org>
Message-ID: <P7cxbo_--F-9@tuta.io>
Subject: [BUG] RTL8852CE
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Feedback-ID: 0190704aa0a8ea1b408a9ea3cd784bdfdf60bf6de1abbc2297f5cc3465a8e3a2bcffbae80c5e5b1c014dace6be5a87afaa:015d499086c9e19ca1198f3589dd0a8b0d1cecd0304eac8bf27a73871772c95da727bfc533977c0c48023f637ae33d6ab7:tutamail


Hello,


I am also experiencing the same firmware regression with the Realtek RTL885=
2CE WiFi adapter on Arch Linux and Fedora 45 Linux Kernel=C2=A0


The problem started after updating linux-firmware-realtek from version 2026=
1019-1 to 20261124-1.


Hardware:

WiFi adapter: Realtek RTL8852CE
Driver: rtw89_8852ce
Distribution: Arch Linux Fedora 45=C2=A0

Affected firmware:

0.27.138.1 (20261124) =E2=80=93 crashes
0.27.129.4 (20261019) =E2=80=93 works correctly

Error messages:

SER catches error: 0x4000
firmware failed to ack for leaving ps mode
rtw89: failed to leave lps state

Downgrading to the previous firmware version fixes the problem.


This appears to be a firmware regression affecting multiple RTL8852CE users=
.


Could you please investigate this issue and provide a fix?


I can provide additional logs and hardware information if needed.


Best regards


buci@fedora:~$ lspci -nnk | grep -A 4 -i network
01:00.0 Network controller [0280]: Realtek Semiconductor Co., Ltd. RTL8852C=
E PCIe 802.11ax Wireless Network Controller [10ec:c852] (rev 01)
Subsystem: Realtek Semiconductor Co., Ltd. Device [10ec:c886]
Kernel driver in use: rtw89_8852ce
Kernel modules: rtw89_8852ce
02:00.0 Non-Volatile memory controller [0108]: Micron Technology Inc 2550 N=
VMe SSD (DRAM-less) [1344:5416] (rev 01)
buci@fedora:~$ sudo dmesg | grep -iE 'rtw89|firmware'
[sudo] Passwort f=C3=BCr buci:=C2=A0
[=C2=A0 582.976952] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.976993] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977034] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977076] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977116] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977130] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977145] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977159] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977178] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977268] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 582.977281] rtw89_8852ce 0000:01:00.0: SER catches error: 0x4000
[=C2=A0 583.094187] rtw89_8852ce 0000:01:00.0: firmware failed to ack for l=
eaving ps mode
[=C2=A0 583.094190] rtw89_8852ce 0000:01:00.0: SER catches error: 0x4000
[=C2=A0 583.108598] rtw89_8852ce 0000:01:00.0: c2h reg timeout
[=C2=A0 583.170371] rtw89_8852ce 0000:01:00.0: rtw89: failed to leave lps s=
tate
[=C2=A0 583.590560] rtw89_8852ce 0000:01:00.0: FW status =3D 0xf6001228
[=C2=A0 583.590808] rtw89_8852ce 0000:01:00.0: FW BADADDR =3D 0x0
[=C2=A0 583.590816] rtw89_8852ce 0000:01:00.0: FW EPC/RA =3D 0x20148bb2
[=C2=A0 583.590822] rtw89_8852ce 0000:01:00.0: FW MISC =3D 0x0
[=C2=A0 583.590829] rtw89_8852ce 0000:01:00.0: R_AX_HALT_C2H =3D 0x30000036
[=C2=A0 583.590835] rtw89_8852ce 0000:01:00.0: R_AX_HALT_C2H_CTRL =3D 0x0
[=C2=A0 583.590840] rtw89_8852ce 0000:01:00.0: R_AX_HALT_H2C =3D 0x0
[=C2=A0 583.590846] rtw89_8852ce 0000:01:00.0: R_AX_HALT_H2C_CTRL =3D 0x0
[=C2=A0 583.590852] rtw89_8852ce 0000:01:00.0: R_AX_SER_DBG_INFO =3D 0x0
[=C2=A0 583.590861] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.590955] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.590972] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.590989] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591006] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591023] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591040] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591057] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591074] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591091] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591108] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591125] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591142] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591159] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591176] rtw89_8852ce 0000:01:00.0: [ERR]fw PC =3D 0x20150b6a
[=C2=A0 583.591221] rtw89_8852ce 0000:01:00.0: SER catches error: 0x4000
[=C2=A0 583.708110] rtw89_8852ce 0000:01:00.0: firmware failed to ack for l=
eaving ps mode
[=C2=A0 583.708112] rtw89_8852ce 0000:01:00.0: SER catches error: 0x4000
[=C2=A0 583.722122] rtw89_8852ce 0000:01:00.0: c2h reg timeout
[=C2=A0 583.784002] rtw89_8852ce 0000:01:00.0: rtw89: failed to leave lps s=
tate
[=C2=A0 584.219516] rtw89_8852ce 0000:01:00.0: FW status =3D 0x5c001228

https://bbs.archlinux.org/viewtopic.php?pid=3D2315316#p2315316

https://lore-kernel.gnuweeb.org/linux-wireless/CA%2BqHB0qP9Bm2noNr2Z0M2mCE0=
YwGOL5tjFFCkjOGT8EsLxF9hw%40mail.gmail.com/?utm_source=3Dchatgpt.com

https://lore-kernel.gnuweeb.org/linux-wireless/aMbkCjwx2a_a2S2WTeeGSBqtBdco=
MBQllfpHQHMj8uNfjhmnLdZWoK8cNQqvMtoOLaUmMfpfa7-kRZmlX7-oE1gF93yUNDgs6-QKPE2=
AVqM%3D%40proton.me/?utm_source=3Dchatgpt.com




