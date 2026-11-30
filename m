Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037341;
	b=wl5VpKc58GXkLFE4qvKYBO7ejd9tU9deQ9JShAAkI5OlBSgkgBQ0WW3LDpG+CumJJTGt
	 GGk9KXmmDiGLE//QeYxhToLSJBkBoyLjYGoCHtMI822BMF12rH/KM3mZoncWRFlPmwd69
	 9xtzGSdyGD9bR/S8tNIg/D/3PJXNAvnL4F1/KBTZ7QbWYqQ2L2bSZSMwMnKM3bYEp/OGF
	 Raymo++yoSrOQ/Ng1wQ2buM53277TgVitl3aBIYv+TpLtKHawUxpcachjgxAVpaws0hv8
	 DII5cpTJ1a6fIvl0lZz1lSgyz7A8s1MVqA05m/W1XwMpsNw60JIMwU4OxVti63rlK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037341;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JC4pbGzUtl5MNxcr9wQWb6dPasy06HJPZeWMxs+aVhY=;
	b=hA9q6PSdghKhZurCVSV4g5EEpFg812HzL7+ZyBMtwRFi2DGX8vBLR2pNN4Gpr05rlVk1
	 SQbCx+d4BnvVt3NZ8JY8ngtaXvqOxuwhkiRg58Z4FBp5TnhzwBWYgxKeFV/8avoxD6eWP
	 Z77NVHqkcxhgBKlWSHqFGtGfGoOgClRdR3xbghGiXMeqbUhuQ9IunMalNG1Pf87XYtQyX
	 OxTp13HEnVexosscuK59GKZMOSFHecVmPhMv4IqwSQBTdcRazMvf1Z/2xWCU4/eEkI3aF
	 Daj0GLzTSLJZrP/js+3rZAfQ0+frT8KbDBuq83xdO0IoD/nVgPyYN6oeZrTk9MoxpsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=sOYZt3nq;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C4E606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 11:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C4E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=sOYZt3nq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796037337; x=1796296537;
	bh=JC4pbGzUtl5MNxcr9wQWb6dPasy06HJPZeWMxs+aVhY=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=sOYZt3nqW7LMWaBSYCPTUYcuohz/+rtP7hbtERACHT949eJABcN2O3zIJlBIQ0JCc
	 YzgBdSXK/SzZI9CmZCSti0RhDQbvYmHYGQI3S/V6ru6jilFz8MN9rW2UOuLCS5N+/j
	 TBbPbc4WpfhzFktEldXA2r1oDgpsvkiVyqm0uD0OujtTp9fHzfQ2Ts6JmPWuNO8det
	 9Rmnz7UNY7DL9lmkqztECGppIeWJlyVmPcY1eSPYQ25Yyr3nO2XN8mJMkn12TM0xkx
	 FUXcmYypsZi/aNo8BiXHLLZG0wbUfpOSX5jTI4eMTqcfsRnHMmIt6OeuK4Izyvwglj
	 S3G8aE0nqRIHw==
Date: Mon, 30 Nov 2026 11:15:33 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Ping-Ke Shih <pkshih@realtek.com>
From: Janderland <janderland@proton.me>
Subject: RE: wifi: rtw89: 8852ce: firmware crash with v0.27.138.1
Message-ID: <LyrbBZqkYfWGFDl_ol5tLYLkRN3fAWFG_J-PNVlpUd5ZQme_MsgZrK6lmauqYnlcrCSm86mnA5FuWXY5bsEFzp6GNcMXj00CDDmd6R8ONak=@proton.me>
In-Reply-To: <57e439acf2f242658a24218ce0749b43@realtek.com>
References: <aMbkCjwx2a_a2S2WTeeGSBqtBdcoMBQllfpHQHMj8uNfjhmnLdZWoK8cNQqvMtoOLaUmMfpfa7-kRZmlX7-oE1gF93yUNDgs6-QKPE2AVqM=@proton.me> <57e439acf2f242658a24218ce0749b43@realtek.com>
Feedback-ID: 103273240:user:proton
X-Pm-Message-ID: cb0ba3e21c64502b26954208f7baa2c6d62420c0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,
I applied your patch and reproduced the crash. Registers 0x518-0x534:

0x518 =3D 0x78656f43
0x51c =3D 0x6e6f4d5f
0x520 =3D 0x6d69745f
0x524 =3D 0x00007265
0x528-0x534 =3D 0x00000000

Read as little-endian ASCII, this is "Coex_Mon_timer".

FW EPC/RA (0x20148bb2) and fw PC (0x20150b6a) match my original report.

Kernel: 7.3.6-arch1-1
Firmware version: 0.27.138.1
Full kernel logs (MAC addresses and hostname redacted):
Bluetooth enabled: https://gist.github.com/bolorino/4c0b58368a34ae5d0f39e34=
7c80366c4
Bluetooth blocked: https://gist.github.com/bolorino/b813f6b090a15e1fc70f02e=
9c38cf668

Thanks,
Jose


Enviado desde un correo electr=C3=B3nico seguro de Proton Mail.

El lunes, 30 de noviembre de 2026 a las 08:43, Ping-Ke Shih <pkshih@realtek=
.com> escribi=C3=B3:

> Janderland <janderland@proton.me> wrote:
> > Hi,
> > After upgrading linux-firmware-realtek from 20261019 to 20261124 on
> > Arch Linux, my RTL8852CE (AzureWave subsystem) firmware crashes.
> >
> > Kernel: 7.3.6-arch1-1
> > Bad firmware: v0.27.138.1
> > Good firmware: 0.27.129.4
> >
> > Downgrading to 20261019 restores WiFi. It seems stable for more than 24=
 hours.
> >
> > After the downgrade, the card was missing from the PCI bus until I full=
y removed AC power.
> >
> > Relevant dmesg:
> > [  903.528421] ieee80211 phy0: Hardware restart was requested
> > [  905.806121] rtw89_8852ce 0000:08:00.0: FW status =3D 0xcb001228
> > [  905.806131] rtw89_8852ce 0000:08:00.0: FW BADADDR =3D 0x0
> > [  905.806135] rtw89_8852ce 0000:08:00.0: FW EPC/RA =3D 0x20148bb2
> > [  905.806138] rtw89_8852ce 0000:08:00.0: FW MISC =3D 0x0
> > [  905.806141] rtw89_8852ce 0000:08:00.0: R_AX_HALT_C2H =3D 0x30000036
> > [  905.806144] rtw89_8852ce 0000:08:00.0: R_AX_HALT_C2H_CTRL =3D 0x0
> > [  905.806147] rtw89_8852ce 0000:08:00.0: R_AX_HALT_H2C =3D 0x0
> > [  905.806149] rtw89_8852ce 0000:08:00.0: R_AX_HALT_H2C_CTRL =3D 0x0
> > [  905.806152] rtw89_8852ce 0000:08:00.0: R_AX_SER_DBG_INFO =3D 0x0
> > [  905.806158] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806172] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806185] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806198] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806212] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806225] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806239] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806252] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806266] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806279] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806292] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806306] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806319] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806332] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806346] rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> > [  905.806358] rtw89_8852ce 0000:08:00.0: SER catches error: 0x4000
> > [  905.853285] rtw89_8852ce 0000:08:00.0: firmware failed to ack for le=
aving ps mode
> > [  905.853288] rtw89_8852ce 0000:08:00.0: SER catches error: 0x4000
> > [  905.868084] rtw89_8852ce 0000:08:00.0: c2h reg timeout
> > [  905.918397] rtw89_8852ce 0000:08:00.0: rtw89: failed to leave lps st=
ate
> > [  905.968190] rtw89_8852ce 0000:08:00.0: firmware failed to ack for le=
aving ps mode
> > [  905.968192] rtw89_8852ce 0000:08:00.0: SER catches error: 0x4000
> > [  905.982965] rtw89_8852ce 0000:08:00.0: c2h reg timeout
> > [  905.982966] rtw89_8852ce 0000:08:00.0: SER catches error: 0x4000
> > [  906.033288] rtw89_8852ce 0000:08:00.0: rtw89: failed to leave lps st=
ate
> > [  906.033290] rtw89_8852ce 0000:08:00.0: SER catches error: 0x4000
> >
>
> [...]
>
> >
> > If there is any other information I can provide, I'd be happy to help.
>
> Please apply attached patch to collect registers 0x518~0x534, and report
> the dmesg like above (or full dmesg).
>
> Ping-Ke
>
>
