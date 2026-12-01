Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138084;
	b=JQ4jhx2ZtXfFJxrQSxr4/Ns7Goo0Au3ecvLMBlqKtctvp5zAE8DLJzmvDo2JLgEO1bhO
	 TUyyFF345K2iS/1p9TMkP/aBRH5cV7caSG8aZR+T0JI8N84F45A2bK/2WlqtpDh71bZBw
	 sNIYzCF12ykZNiFdNhcRzugumF16IFaVfhZW0yPhfLLY5P1frchOy1mqhDSlDYlypT3Ux
	 U35QDN7vjA667Odu+Zs3AnM3BoTJDQ5//trXnOssDm997nqIKDLcgDtVqa5Om6L3Vm2nZ
	 UT32npcM8OoVt2nfeU8pohCXZfbho+78IX+mQ+3jH0g45shbj0QxRo33XeEf5kDcXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138084;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WTr6FvMAeZtIwfOdW81AeigCXvn3iNEaiVp1L8ed3Nw=;
	b=NVwq7/TJBasTzVddtwBSRenAkhahnvoi88xDYGq8lzmseklTHNiuUL275A01ZbTJb3Q/
	 nGx7yI45aqUSDLmroTnDZ5j+8QQn1Jii6vBuIALUEM2NbKsrgV758NDcSdrM3fVQJ/od3
	 0KgELifUml+bOotIso+r3qMjXEfyfhjSY0GPHwg5CEtpzI7RSNV+0UGtSSCg8NQJyWu23
	 590R1mZegj0LazDLZmK+MrKSmghoWtaMQ5Rb7FXpiSKusNTFGgHwlTVYR1jF0YC61FAlz
	 oDUFvSevIlABnZ9ThBVIOU8QrfX9Nrg8jGUEdVWHTOk6DKHZ8t2Tk8oVOyBXSYu9RfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vzUwJklk;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD4D606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 15:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD4D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vzUwJklk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796138081; x=1796397281;
	bh=WTr6FvMAeZtIwfOdW81AeigCXvn3iNEaiVp1L8ed3Nw=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vzUwJklkg0AOpBktU2jtgcNmT0ZaGJTRLLet8krGC18rekcBagmGq0H91QAkVeaGd
	 9oRHo0hS6mr/QIwnKOCNFRcowJLOQYgQ7dGezjeh3HARCFh2KcSciSnZeuIPG9O1UP
	 0CyHZZmFq3DfMP39AcikREL5xEuq/UplxJGQql13w679YR97IDSVIlCQELDZFki2cr
	 cCH6w1YSSk8rHE0juYF3+A+bPSUBqqgvtvwlyVbXiXwx5t+ghHkn9cH450AK9NCicx
	 hnEpQAXShKpUbN2AOVKQSh1zaPJrqor+ZxmwuWbYIOWLdMDQbXvcCkUc8YPqEruq1q
	 QHA6yiKYg2XAA==
Date: Tue, 01 Dec 2026 15:14:37 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Ping-Ke Shih <pkshih@realtek.com>
From: Janderland <janderland@proton.me>
Subject: RE: wifi: rtw89: 8852ce: firmware crash with v0.27.138.1
Message-ID: <4gJCHmqT40sm9AZj9k6JMXC6sn7MtOwRT5keK1NVSvlNRKgAkPEXS9J9oOHeDdCVm12C-xgdvs1Fwe4evyZbq81_8ciKoTEgZ3FP9mGpr0w=@proton.me>
In-Reply-To: <cdea0ca0e1f3435fae220b1a624adb98@realtek.com>
References: <aMbkCjwx2a_a2S2WTeeGSBqtBdcoMBQllfpHQHMj8uNfjhmnLdZWoK8cNQqvMtoOLaUmMfpfa7-kRZmlX7-oE1gF93yUNDgs6-QKPE2AVqM=@proton.me> <57e439acf2f242658a24218ce0749b43@realtek.com> <LyrbBZqkYfWGFDl_ol5tLYLkRN3fAWFG_J-PNVlpUd5ZQme_MsgZrK6lmauqYnlcrCSm86mnA5FuWXY5bsEFzp6GNcMXj00CDDmd6R8ONak=@proton.me> <cdea0ca0e1f3435fae220b1a624adb98@realtek.com>
Feedback-ID: 103273240:user:proton
X-Pm-Message-ID: 3c8dde2dc223941fcce9526c7db56a92518c8533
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
Early result with the test firmware (md5sum 5438c1e3225effb71f6648ea9145463=
5):
no crash after 30 minutes, including suspend-to-RAM, WireGuard traffic and =
a Bluetooth headset connected while streaming some music. Kernel 7.3.6-arch=
1-2.

I will keep testing and report back.

Thanks,
Jose



El martes, 1 de diciembre de 2026 a las 08:45, Ping-Ke Shih <pkshih@realtek=
.com> escribi=C3=B3:

> Janderland <janderland@proton.me> wrote:
> > Hi,
> > I applied your patch and reproduced the crash. Registers 0x518-0x534:
> >
> > 0x518 =3D 0x78656f43
> > 0x51c =3D 0x6e6f4d5f
> > 0x520 =3D 0x6d69745f
> > 0x524 =3D 0x00007265
> > 0x528-0x534 =3D 0x00000000
> >
> > Read as little-endian ASCII, this is "Coex_Mon_timer".
> >
> > FW EPC/RA (0x20148bb2) and fw PC (0x20150b6a) match my original report.
> >
> > Kernel: 7.3.6-arch1-1
> > Firmware version: 0.27.138.1
> > Full kernel logs (MAC addresses and hostname redacted):
> > Bluetooth enabled: https://gist.github.com/bolorino/4c0b58368a34ae5d0f3=
9e347c80366c4
> > Bluetooth blocked: https://gist.github.com/bolorino/b813f6b090a15e1fc70=
f02e9c38cf668
> >
>=20
> Please use attached firmware to see if it can help.
>=20
> Since the firmware version is the same as before, please use md5sum to co=
nfirm:
>=20
> 5438c1e3225effb71f6648ea91454635  /lib/firmware/rtw89/rtw8852c_fw-2.bin
>=20
> Ping-Ke
>=20
>=20
> 
