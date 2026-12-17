Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541631;
	b=u44r3WHw1EajuBuW54HLW7tOJFmzhUYR+kITa/Lw209o162yKz3EhKGDA7OVVZqEztok
	 LygmtfmXIg3CREvNfnSqHfnaZ/tQyz+0DKDCfXtWJjARBFS7PUy65/oh8khaoW+V0+jPC
	 D56km70iQS2E6p7sFgqYfJRoPZM3NHSdZ+c0tFfGJqrIner7ZemDzr//a4lRAbddGX/2V
	 hiLESMPqOIusF7UKhGAz6GQFaQlSHsYUlXiI3hTmoWIfqTEbRinXdj0BwnuKW4qiN98OA
	 7VKGOpKYOEww+Bem1gOyP5EeDi/DD00V4Ncy1wZKRM3SSC8ipkXe7dvoRoIBMCmXpeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=;
	b=kzQl3D3mQWirzaYWxzYad9hL1y7jXzpW986Zp5kEvc0cNXFPAlmJ7/3GjVOQUDaL3EsX
	 Qyl7IXx/sdDBSZVA8uT1k1arFgozD5nh6GFu/o9YnC4kt1T8WQ48+3+Lgcq9pzhllTfHj
	 xNRikOQUXi51ahfsmvXnQsXdR0ug2onyeHXEBItBtz0u77H5ORrlnny7RvlQwgKDgWEAd
	 fooJ+FRkVA/m5HfiHBuLiUrPsJX0q+lQY48sr67OfMK7lMcEnQmdAFr5yjylkEy5o2N7X
	 ZB8KU7gGcUbbPkv030zYNTafHXQxsGbYSprsQgmV4er/Sq6WjDypsLl4+nYmW1sjzSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LW1Md6PN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD30606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LW1Md6PN
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680c5f45206so666206d50.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 13:07:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541630; cv=none;
        d=google.com; s=arc-20260327;
        b=dbd0fQDC4Cf6d9sGkfMe6AH5yP0XTv+5OLZwod8inB0qn82cTDJxN+Q0qRDESp/7nl
         IRU0Yw00XNXsX3fU//pDlaF4lLtKsyfGkmZgxp8MRpVwFt5dP8xy+xhZWKDV/rHWH1u9
         2CJPUhz98g9cd91EJmQkfloqdPsRjXS7FoBTIwYTo7UBVDLnyDDVnj+LeUihIhqlTe0r
         NmpIv+NfAD2NG7k5JRATpijEXdWOxlhY7nlTSDAqXELM4wVLjRG0b4X4vSd7wz4YORQ+
         oNHXL/Pql0zjKBkDVDvPp/JblHa+Ws0+4DAb7cEDKOJys8WrwVwIEWR+b40vM1RFZNGB
         1pTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=;
        fh=vFTMrE4wRUjEnK6v2aozb+q0utV7AsqqR30fNdq05ME=;
        b=g9X3oWOQJCd53Nc93w20fQyQbCm8LyAGyDkn8wpfI7qnAe9kWLsTlt9SDNMP5JOiSA
         QkbZZvtewqZTaOZC2IeH3l4JLGmNU4180biNj4ZanogYJXMcZbNGnc4ZXgtI1TU4vP2c
         SsNifQCK2kn4YWMyhkbkxgI1Ov2A4vsL2DouBMbjhaIT4L58nVX9VufX9m9t26fs/mMD
         e0kpTjooTgwB8F2g2lUYzOxcw+JLXAiTWDqwPggXEMfBvUSFGKoi3kAw4ISwYaABT2C5
         kx8yEHPsnY5OpfWxbzMLR9LPrbrmzoH7lGRhIvjr8yAgTLe3gMwopj5pzYs9Ge05X98L
         3pzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541630; x=1798146430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=;
        b=LW1Md6PNPRbctSVV67IPb3kRgqXMkZne/fEV4WLsIFfLIGOpfrvNKLVKNsge93G7JO
         fGOX4bFJjBEeRRNAICofg+cwIApbfACsu/+pCtAMNf2fWtVIHCQ5G94XNbbhmmq9itlO
         0I/Jlo+yoCGIVEYulobFOyH90YRStQZNGcIIONfgbnbLFrfxNzQnzNZ6JXhYzRa2c3kt
         mGzlu14RGdhGOasX8nIPC37cNYyqHkkUlDksni+WO+tBDjPPmD+pkoL0c/3nKIgjWfTx
         zD7ishyZ55zHoZIruUDW2pYaM0mfgYCSYYUT7UKL9ZmwXoii7YZuYek9ngMt4VxtPRax
         0ALg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541630; x=1798146430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mCsNO/6RV0NTti8DC5f0qsZl12Vy7xR1BdwCSAXcSbw=;
        b=NzmrunmEuIuiaGS2x60aLEey0ywUKWV+dE3l9XZRihbWq/woKXtBGbIDf7N86vNl+u
         h/WBiLVoGTV29lreZIgQXfhq36ZQv5HvoDfw/pb7R53UM6M49I/YguJYLQIXALojskro
         wSQJ2S5KDTW/FTQ3DaqzygnrvZoMqWQ2CuQnD4NsmcFKhSCJ+f0BZkfF64PmbEug8/hP
         +pYWyPDtEFzixE7M4Hxmlmy3lT5ZDrrgchm7hjjHdBj7BQaPR3mrU7xU8ekwQ4wirkVL
         dx10+uMc7xJmgJqRPGPuHaTJR/RqHhKo2zbvySE7X4uG67Y18KOITckU/fA1pzdKuBsY
         ZDlQ==
X-Gm-Message-State: AB4q+uEmWfz5KArlb9lZi8TnX+Reo9Csml33gH/ItFunbwrkS3Eu3YTa
	GRGqivRrok4+Rrxci5CV6P0aP3mUSR/hEZq3YkF23KbLL9TStpRr3Ju7uOpS6Vi2sWTLgVNNyVh
	PZdtZoWTJgdm9NAiwcE7fFvginEcqSVHonz/xKpQ=
X-Gm-Gg: AZFdTZfjYjvR2xJmfmBL5T2QgqWfFDVJJKWwO0VYdW0F/kRfHRebPq8Wj5wBkwsICoE
	1PEIzb0FGJOPyW9YymKPZwzsKRj0VB+nn0pbyg08Rj/jHY6pHZiSLHWZw5cOg7DvCSD81R9aEI8
	P14OxSWrL2ERcy89WT+QKw++gq0duRzWduGlo3HCX5pOZ1Egj7xvtzpps6uktFKQ0urQnyRcDh7
	nel+e3EQSEC7ugqb00S1cUNLkYhIQH67IbTHDtUtP5g/gcJxPlTWbvgUcaD+pgHEW78N5rNNIbM
	EGSP2wTiEdZ2Rk06Xf51EHOqPd8smw9dEz0U0nHFgfuiQHEj7dFNa4azbyBurNwhO/Gwo4XgiGL
	o/Hl5N6408KUt1nJxQSkm+T0wthdGWwOCP33D4j6Ylhq/YD2W6X2zsVSQ4asBbpCSOEL1GTC+gc
	tM/JW1lB5vLAgMZcU=
X-Received: by 2002:a05:690e:47a1:20b0:680:4714:d851 with SMTP id
 956f58d0204a3-680bd5aa7c9mr801497d50.23.1797541630148; Thu, 17 Dec 2026
 13:07:10 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?S=C3=B3crates_Medina?= <socrates.medina@gmail.com>
Date: Thu, 17 Dec 2026 16:06:59 -0500
X-Gm-Features: Aa3M54rk5OkaXA0-0RZxhq1PTiL5gcGDPh4C8KQfbIAEgrG06c5fpabvEJlbDfw
Message-ID: <CAFq=iARevBoVTfXy9ce_zG_oOSVuRPkjjPC=jR6tc5b5KtVQSA@mail.gmail.com>
Subject: [BUG RESEND] wifi: mt76: mt7925e: MT7927 firmware hangs on scan while
 connected (SCAN-FAILED -110, MCU timeout, chip reset)
To: linux-wireless@vger.kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I'm seeing a reproducible firmware hang on an MT7927 (mt7925e driver)
when a scan is requested while the card is connected. The MCU stops
responding, the driver reloads the firmware, and the connection drops.
Sometimes it recovers by itself; sometimes WiFi stays "connected" but
passes no traffic until NetworkManager is restarted.

Hardware / software
- Card: MediaTek MT7927 (PCI 14c3:7927, subsystem Foxconn 105b:e124),
onboard on ASUS ROG STRIX X870E-E GAMING WIFI (AMD Ryzen 7 9800X3D)
- Kernel: 7.3.9-2-cachyos (CachyOS, Arch-based)
- linux-firmware-mediatek: 20261124
- Firmware: WIFI_MT6639_PATCH_MCU_2_1_hdr.bin, HW/SW Version
0x8a108a10, Build Time 20260414133750a; WM Firmware Version
____000000, Build Time 20260414134255
- Driver prints at init: "MT7927 raw CHIPID=3D0x0000, forcing
chip=3D0x7927", "ASIC revision: 0000"
- AP: TP-Link Archer AX6000 (802.11ax), 5 GHz, regulatory domain US.
During the observations below the AP was in WPA/WPA2-Personal mixed
mode; it is now WPA2-Personal (AES only), with no change in behaviour
so far.
- NetworkManager + wpa_supplicant, KDE Plasma 6.8

Trigger
The hang happens shortly after desktop login, when the KDE network
applet requests a scan while wlan0 is already associated. Log from one
occurrence (login at 08:01:27):

  08:01:28 wpa_supplicant: wlan0: CTRL-EVENT-SCAN-FAILED ret=3D-110
  08:01:28 kernel: mt7925e 0000:0b:00.0: Message 00020016 (seq 1) timeout
  08:01:28 kernel: mt7925 txwi_free: fallback sta=3D00:31:92:f6:53:ce wcid_=
idx=3D1
  08:01:28 kernel: mt7925e 0000:0b:00.0: Loading firmware patch:
mediatek/mt7927/WIFI_MT6639_PATCH_MCU_2_1_hdr.bin

On other occurrences the sequence continues with:

  kernel: wlan0: Driver requested disconnection from AP 00:31:92:f6:53:ce
  kernel: mt7925 txfree: wcid_idx=3D1 sta=3DNULL wcid_sta=3D-1   (repeated =
many times)
  wpa_supplicant: wlan0: CTRL-EVENT-DISCONNECTED
bssid=3D00:31:92:f6:53:ce reason=3D3 locally_generated=3D1

Before any workaround, this happened 1-4 times within the first few
minutes after every boot, and then the link was mostly stable.

What I tried
- mt7925e disable_aspm=3D1: no improvement (4 disconnects / 4 firmware
loads within 3 minutes of boot)
- mt7925_common disable_clc=3D1: fewer drops (about 1 per boot), but not go=
ne
- NetworkManager wifi.powersave =3D 2 (power save off)
- Locking the connection to the AP's BSSID (802-11-wireless.bssid),
which avoids background/roaming scans while associated: with this,
there were 0 disconnects, 0 SCAN-FAILED and only the initial firmware
load, consistently over 4 boots (previously every boot showed 1-4
drops).

This points to the firmware not handling a scan command while associated.

Separate observation, in case it's related: WoWLAN (magic packet) is
advertised by the driver but does not work. After resume from S3
(deep), the MCU times out ("Message 00020008 (seq 3/4) timeout"), the
firmware is reloaded and the station entry is lost (txfree ...
sta=3DNULL).

I'm happy to test patches, newer firmware, or provide full dmesg/journal ou=
tput.

Thanks,
S=C3=B3crates Medina
