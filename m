Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902850;
	b=QMhb8Gmuu2A9YGU42gVJYIgBzIDieD5E7RtGZsw+1qgM92T073fKugALSPFCeBOeqbAe
	 nnWHbJ3ONrz1FepNdIbhZSNtSO8Spv5dVSRRJ704Bbf9FE+K7gDGRwoikVM/sz3qx4AzL
	 IqTHZLux46ztQIR1BrGpe8TzvkhS90PUxCJT2qiTVwzSPEPt/MwgnFTqCsHxFSNDBSvTK
	 euH3KpRm92kUXZf5ugNcCxpoffpZyPKkwr8kTz00Jyx2JDGG0VFhPtB2NOmLwQgux/Jpv
	 002VJ5LNCBOg6tIeTSdZE16RgDRqry0AV8VsNS0H19ftApIi1cJTFXLPWawEcnFBeIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=h9130zXGhLkeoPBkXl+4v+E+Wi88v/iIFjtQpLYyLy0=;
	b=c/oYJFNo1Ona+XwSLif69ej4U6sLjcZb7sgyDKA57UbpcO2DwrkxH3Eh4gbKC75Fp00Z
	 Gxd5k8biVrILoKNqUymTAjLfVWlVBwHrD4pteuW6BIU3mOAwMjfcAFI5bKpcsMov4/2Od
	 mGwdt5ZAGvY+0mrqh87nIVdJilziKL9RjUsUUaexXdGfF7ctKQBnFZmsP2I9raTe8nNwF
	 PzVMioY39G3aU87K14IT2RBgS2F9R3pJsJRVK6LzpwY4QjRnAyLN3aVzLn18apiZWdpgP
	 U8HDS6jz0jPRiWmU/VZU3Xa0hdq/1sydOSbrGWsQIfHsTsocUdn2XTaNDqq30bKZfSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5pKVFAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D1D606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 11:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5pKVFAi
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db8985419so2448395d50.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 03:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796902849; cv=none;
        d=google.com; s=arc-20260327;
        b=MLgYZTxU4PLErdQAwV68tvIes2esAiaJuxe+Y1jW8m2bM7B+F1Ufbqzond7RQa3k2Y
         SZWWfDc2W8KcIzzkYKveNF5fEANaKkeNPpyYGGLVEtFmh2W4vq5XG8e/cckikLOZhDp3
         ShdbqP6XQy+Oadtnmdzo5ClrdnHIhAb9F+wLlR0xVMr5o+5o0Hi+9sBzKFb9A09orH5H
         s3kGRAB88WOWTOGC5oc67iXjydPOuC17UD1LuyBDwiiyrET4gChGSBv/S3ptbEnLPtOV
         eld/2DAMQPPiz9ngmym8IBAGfsanpGcsD4M49uh8oPDjYEaFYkQoIQ6jOQU2S3LlbJZS
         WGzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=h9130zXGhLkeoPBkXl+4v+E+Wi88v/iIFjtQpLYyLy0=;
        fh=LIy1uXiDTGnavgo6dxiklW+7t64dmkbnygv2w3t0bUk=;
        b=Jvvuh4/Sm+fKz2JI9/7rCiFpiKpcIo0Cvb+reKxvRT1rvSMJWmEkUDhLXqOEkt8dts
         AiHosobceWfCmpz0n8xt2OUg4VC+Onh6E6LV1xAO6MyzrNfwwL7LOVUHu+IzCndgaLnn
         6QpUtDH0/EpCLgdw90tC3GpsGX8EzbO6GA5Hl2RLFRQQ6GT7AYxjNLnmnQ1fHe5SwKVo
         vbHpYkfdsmAEHwPRnHFum0LrhjtopT/Q6xWrYSdCFNy0dhUBEmRHmJxsHhJYG4Z1q1Ch
         oABBbneqf/Wjpt2pg6T8zUYAK2zHebG6smWUv00jAGYLAH4zpyjfB8siGbvP0XStVxCk
         pDqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902849; x=1797507649; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9130zXGhLkeoPBkXl+4v+E+Wi88v/iIFjtQpLYyLy0=;
        b=S5pKVFAirKe7mQmlOLAbaWdR11CerJO5k7LQZT/XE25nAMa4MPMB5vFp4kqXG0iP+g
         SxHy9YTGC5K8MxE28LlWbfj/eharBDDl33Sr/uWl08bWD0JdF+6fr4yfBxy/slrl8Ncf
         BU6FW1CheUt7twygHIn7OFf3AxFpfvNr3zrWI/xPwGdB9Doe29Tagsz6z74tjOPprISA
         chNobb6yLaY+bM/MpmkjLddG5b/zWCIO1f6C3AbAXZWcVs70DzImPxIXOpe0hHjvLkYo
         f4aKoan0yfhOUpR4RlprQrg9dI2e568F9TzKb6ZNFDt8w7XFps4VJPUpGKYlTePFoPfG
         gFsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902849; x=1797507649;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h9130zXGhLkeoPBkXl+4v+E+Wi88v/iIFjtQpLYyLy0=;
        b=02sBx45UD6/QyGOHrPTF8E68EAMzK0yN3SZDqWdbrQXWw82AmzJ/hRFgYyC/8kfQ72
         D+Qk4TYuvSW1YjwZVjzaYk6tnF4b2lyANrnF4TvJlfipjzf0z5YqiqW4PcqdYJK4AWWs
         nOWp3ZJuQhWyRVs+S+C/vVBXGw6cpd9jKavCaz9TvyPlz2tFh71nc8qtIdx8nYJJc/Vb
         kAfXcjJfddiCHXeTCvyybgoi7jtQMg2XDgoQeiC8c80BBq6NCWWzdSXPVaEcqQcqe4e7
         I5n5KNDBOvCwRtU+XdMoT3XWP68ISQzgzByNg2MRZglyA5XJFHNiLum/vEiVenmcGXDm
         TVag==
X-Gm-Message-State: APuU4Z+VQVzDRHUZ1I30HI0lKR4PHxkI7m+KuHNJRavsefkghlxQ5fW3
	eLMM0OHnxtKYRX0RiTOm4e5HsFhMwS4zkozyuR7ySg/INNyuVr9Yp3Olfzf9e0O3CXP/hdWS7ol
	thOBPEOG1yADVrywp4V1UO/0euiijK18PiSJi
X-Gm-Gg: AZFdTZeQk129FEwsy59lvrruf7tWdFgCwmeFvSap2Wy+vOdKnvZ/h3uO/Nimb/ruiyU
	DjCN5k4ODr0p+OTPLYj5+zd8ME/XygrW3GtyigmqAiHW3Hi5tiW+xxw7/etwgUkXF378aFAd0W1
	Lw56RM/yXxWIa6fPqR+x/kAeNRqyW7gV8g5cxuwMRtT6zt3leH2edgUhdibKse8hOVK/SmVZImR
	CWU8c0WFDfgiVNCTiE4pB+KFMnQhe2RzGDE+j1oxV1h9ZLX/4N7EtSBYXsupdkSXW3QYBs3iw9d
	XzS06PLWmZ7Sai2hY2hg8UKic5KN7Uh09FuHuCm3GG26xyWzLpLv4ghCPkWYud6XkZi6tKzBYxn
	gCRxQFS/8QGXE3+dx0f8WSmhx+C6S/zmqFZ0fBw==
X-Received: by 2002:a05:690e:43c3:b0:67d:9bce:53b6 with SMTP id
 956f58d0204a3-6802daef300mr1698833d50.68.1796902848684; Thu, 10 Dec 2026
 03:40:48 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?546L6Ie057+U?= <marka8542@gmail.com>
Date: Thu, 10 Dec 2026 19:40:37 +0800
X-Gm-Features: Aa3M54rMhaNtFtakNovKKEdIvjhy7LfZC2Xxb_QqXXpXlc_1YDiouwN15cTO-HE
Message-ID: <CAFnn3oO=TfR=-SmFO4StsdMOfKA05w4yvogcfkbxh+OiuqAo5A@mail.gmail.com>
Subject: [Bug Report] RTL8851BE 5GHz Wi-Fi disconnects when Bluetooth headset
 is connected on SteamOS
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com, guwolf@guwolf.com
Content-Type: text/plain; charset="UTF-8"

Hello Realtek and Linux wireless developers,

I would like to report a Wi-Fi/Bluetooth coexistence issue with the
Realtek RTL8851BE wireless adapter running SteamOS.

HARDWARE

Motherboard: ASUS PRIME B550M-K WIFI
Wireless module: Integrated onboard Realtek RTL8851BE
Wi-Fi adapter: Realtek RTL8851BE PCIe [10ec:b851]
Subsystem: AzureWave [1a3b:6110]
Wi-Fi interface: PCIe
Bluetooth interface: Internal USB interface (not an external USB dongle)
Wi-Fi driver: rtw89_8851be
Bluetooth driver: btusb
Bluetooth firmware: rtl_bt/rtl8851bu_fw.bin
Wi-Fi firmware: rtw89/rtw8851b_fw-1.bin
Wi-Fi firmware version: 0.29.41.5
Bluetooth headset: Final UX5000

SOFTWARE

OS: SteamOS
Kernel: 7.2.7-valve2-2-neptune-72

PROBLEM DESCRIPTION

When connecting my Bluetooth headset while connected to a 5 GHz Wi-Fi
network, the Wi-Fi connection becomes unstable and frequently
disconnects.

The kernel log shows repeated authentication and association failures:

wlan0: authenticated
wlan0: associating to AP with corrupt beacon and probe response
wlan0: associate with AP (try 1/3)
wlan0: associate with AP (try 2/3)
wlan0: associate with AP (try 3/3)
wlan0: association with AP timed out

This happens when Bluetooth is enabled and the headset is connected.

ADDITIONAL OBSERVATIONS

1. The Wi-Fi connection is stable when Bluetooth is disabled.
2. Switching to 2.4 GHz Wi-Fi significantly improves stability while
Bluetooth is connected.
3. The 2.4 GHz connection has lower throughput (approximately 25 Mbps).
4. Windows does not exhibit the same Wi-Fi/Bluetooth coexistence
problem on this hardware.
5. Both Wi-Fi and Bluetooth are provided by the same onboard wireless
module on the motherboard. Bluetooth is internally connected through
the motherboard's USB interface, not through an external USB adapter.

RELATED UPSTREAM FIX

I found the following patch:

685dc94d51ca
wifi: rtw89: coex: Disable pre-AGC for out-of-band links

The patch description mentions RTL8851BE, 5 GHz Wi-Fi, and 2.4 GHz
Bluetooth coexistence.

The reported test environment also uses Wi-Fi firmware version
0.29.41.5, matching my firmware version.

Could you please help clarify:

1. Does this patch address the issue described above?
2. Is this fix already included in the relevant Linux kernel versions?
3. Could this fix be backported to the SteamOS kernel 7.2.7?
4. Is there any additional motherboard-specific coexistence
configuration required for the ASUS PRIME B550M-K WIFI?
5. Is there any recommended workaround for RTL8851BE users running SteamOS?

I can provide additional kernel logs and diagnostic information if needed.

Thank you for your time and assistance.

Best regards
