Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022347;
	b=OIfglODrR46PNUe+tPNttr/iQR4k4iKb3U4rwMCzlZkB8xkbmVzW3xiZVlcyFBTI2MSb
	 H+B9Tjon9viosjDt5J00bZsHDH0Jfmf8H/TOPA/xYVeuZUkfBf0zuBlQRgzi0ZEnuFi1r
	 KZpI0m0mxMm10ubQPt/F+/8cR1f8ePlRCcy0+wBPvZBW8qJsrq0heDtDP5C0JQNDhu3b1
	 Dm9RR31lS2MCiNYEoTIEApGwQizlaYwgirDjuNsMn7DdMTsL5eWXXrjLm/poZPzftNTnp
	 pYdEiaMLTKm9UaFErWv95nx4Qck9nRGiyoRLe1o0/G7VuFAReSLKGnFLdnMfXevXGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022347;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5TZGas0CxcM4jFqTwRr3UzbhBSfC61mWADqe3Ye1m4U=;
	b=d3V4biHijEK1VrvU9qJkS8FZmYxi4evbqtzSr3KYrFEPCWLcudZJNNbqAxhvJ71bSoTb
	 Q9wBGeudSwyUiNvaiw1nGb/YUSSB0+3fBnXCxSnKgsHjDvWRqMGu6eOHBOcDLgTMp22y9
	 zit2+pCBd5r8ClXHLqg3n7aCjF5qVPaS+4ahSbfDyViU0maT8hgiusJBJ6731+HdB7v6n
	 qgWhkRjfjIRMfmzwx9UMXEp5OeEbtDI2spyte0ULH2nc+zuI4pyLEbMgC/Dr3nTaDjf7M
	 sFekbhv4P+VTZ0p1BaOV+cu6UQXNuaMWYyh4AX7zu0b0P51KGESiH+iSRbXqkw07jOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=uk7eaxqjyjh3nf5znyz6eojio4.protonmail2 header.b="pNL/rw6w";
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CC0606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=uk7eaxqjyjh3nf5znyz6eojio4.protonmail2 header.b=pNL/rw6w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=uk7eaxqjyjh3nf5znyz6eojio4.protonmail2; t=1797022344;
	x=1797281544; bh=5TZGas0CxcM4jFqTwRr3UzbhBSfC61mWADqe3Ye1m4U=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pNL/rw6wi5aUagGBMRPe+NA7/90GtlKzPK49bs/vf/XKydoA4s45t3XG1knGmaYqe
	 lvAfIA4Jb4iN66+Yt1rb94UrlYpreYdhyEVVRSO4lmgAf+qvuvV3ZBFXohV5obde+B
	 lNzp5QtOwAEgRxOKn47zGjvV2/ptOpt3e4LuF47W7qwdT0JpvL9l6M4tfdBGIC5XPY
	 pCGNE4NDLl0cVkJFAAoMrOe29Q0rAlCINyFeDsR10Vl5C/bgT08NtyzTi1/nFciSUT
	 M6b3idBfolKTkI4PnZYYrMr+6EUZhUyrzykaEfE07L2RptdVoR60jlE/TS29qVWfxO
	 5YOgQ0mKaYcGw==
Date: Fri, 11 Dec 2026 20:52:19 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: noliox <noliox@proton.me>
Cc: "pkshih@realtek.com" <pkshih@realtek.com>, "rtl8821cerfe2@gmail.com" <rtl8821cerfe2@gmail.com>, "martin@rfdeck.de" <martin@rfdeck.de>
Subject: rtw88: RTL8822BU (2357:0138) in USB3 mode: chip rewrites REG_LED_CFG bits under load, throughput drops 3-7x
Message-ID: <D04iKGmP_mh7nZPpMULYtCQzmTqJ9dNsOeqAapYYpI9SZvcMUUm0V59DFeN6uz-ubdC5-1zxxyJWxW1shs6uClIvs07N_tQ5vgkRNg8o3Sk=@proton.me>
Feedback-ID: 215756000:user:proton
X-Pm-Message-ID: a8edd1091d6c7e489d38fdc31e80fdf5045e7061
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
This follows my thread with Martin about the RTL8822BU (TP-Link 2357:0138,
rtw88_8822bu, firmware 30.20.0) and switch_usb_mode, but it is a separate
finding, so I am starting a new thread. It is unrelated to the -71/-110
errors seen during the USB re-enumeration.

Setup: Fedora 45, kernel 7.3.6 and 7.3.8, adapter directly on an xHCI
SuperSpeed port (tested on two ports), station mode, 5 GHz AP, 80 MHz VHT,
signal about -70 dBm. The kernel is tainted by the NVIDIA proprietary modul=
e;
I could not test without it, but the change described below is made by the
chip, not by the host.

Observation: with switch_usb_mode=3DY (USB 3), under load (Speedtest)
throughput drops 3-7x within seconds and the adapter LED turns off and stay=
s
off. With switch_usb_mode=3DN (USB 2.0), same AP, neither happens.

Evidence (usbmon on the adapter, plus userspace register access using the
same vendor control request the driver uses):

1. In 7 usbmon captures in mode Y (12 events), REG_LED_CFG (0x4c) changes t=
o
=C2=A0 =C2=A0the same value, 0xb40d8182 (first read after the event), with =
no host
=C2=A0 =C2=A0write to it: the driver only does its read-modify-write of LED=
2_SV
=C2=A0 =C2=A0(bit 19). Normal values look like 0x00208282 / 0x01288282. Cha=
nged
=C2=A0 =C2=A0bits: 31, 29, 28 and 26 set, LED1_CM 2 -> 1, bit 21 cleared. I=
n the one
=C2=A0 =C2=A0usbmon capture in mode N (51 s of heavy load) it never happens=
.
2. While in that state throughput is 3-7x lower (e.g. 181 -> 51 Mbit/s,
=C2=A0 =C2=A098 -> 12-20 Mbit/s), the TX rate falls to 27-117 Mbit/s and pi=
ng reaches
=C2=A0 =C2=A0seconds. USB transfers complete with status 0 in the slow phas=
e (one run
=C2=A0 =C2=A0had 3 bulk OUT -71 on ep 6 during upload). Bulk OUT stalls of =
0.4-3 s
=C2=A0 =C2=A0appear at the start of some events.
3. Intervention: from userspace, clearing only bits 31, 29, 28 and 26 of
=C2=A0 =C2=A00x4c (everything else untouched) restores throughput and TX ra=
te within
=C2=A0 =C2=A01-5 s with the LED still off (8 restores that included these b=
its, in 5
=C2=A0 =C2=A0runs). Restoring only the LED bits (LED1_CM=3D2, bit 21) turns=
 the LED back
=C2=A0 =C2=A0on but throughput stays at 5-9 Mbit/s.
4. In some cases the chip rewrites the same value again 1-6 s after a
=C2=A0 =C2=A0restore; in others it does not.

Questions:
- Does firmware 30.20.0 write REG_LED_CFG? What do bits 31/29/28 mean in
=C2=A0 0x4c on the 8822B? (reg.h only names them in REG_PAD_CTRL1.)
- Why only in USB 3 mode?
- Would re-applying the pin-mux setup that rtw_mac_pre_system_cfg() does
=C2=A0 (clearing PAPE_SEL_EN/LNAON_SEL_EN) be an acceptable workaround, or =
is
=C2=A0 this a firmware matter?

I can provide the raw usbmon captures and the small scripts I used.

Thanks,
Noliox
