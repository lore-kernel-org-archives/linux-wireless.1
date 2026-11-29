Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950499;
	b=ZcAFwprwvbrG6ilWUglVNigObINDl+pw23gLEayOMaYZ12AwlbA4swDh3YZHnOfjenIv
	 L9GytS0XnC7lai2HICDMYZacWxyUi7iCOdgE2Sw+jz50OPAGv0JOW36r91+aCCstHjt/c
	 jMaxgS8Doj36EnsJVaIbnUAuVS8hmQzYB8hP1pq1Tl8l+mBUJhIJ4LAkp817F//PsAxgM
	 L3m4Ord/iZ8KsPYtglIVTQT137N+QHA/hp5FlenPZ2E8xM4pR/Qua0dAXX5j4/9vKKgIz
	 pkzrMpvmwqxbADMyexR7Hgn1bhrfVWmettHV5Urm+4RFwz8+ahoD6cAeW4Y+9fYCAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950499;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FALg66zlbJy9jBoTdV8AKe4Luhorhd1fQQjFSmjTwlo=;
	b=Y3ihTpGW8xWiG0LiK1vGOxw5//h4X2ws9LvWNUsx+keZjGhIny2T/9QqqZQ2lF4aK8nf
	 2U4uVCI5ivhbY9OHLC007X9hLzNe70qPQddnIP0hVM6XZbWvVji02R0xMFgNfFkrbKuJu
	 lo4WCpW2n9DFqDHa5uhrurrvbp11v9+e3fnXYLHCZ6vj0ZjhuW7g3MSV9Hj0IQ6Ytf/Km
	 cqi7CVjhMxAeDpctS/l1j9JUwd96zerDDv33nuVfTqVLE6SfeAZxa5vEE4V0NoXYiiqMB
	 LrOO5Sw/eczyFoBUOP52lYLtvxkDsx9Y554Hjs0MnQc5EFdMhD1FF/w9j+6QHUH8HFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=o8Ack5oV;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC06D606A329
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 11:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC06D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=o8Ack5oV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795950495; x=1796209695;
	bh=FALg66zlbJy9jBoTdV8AKe4Luhorhd1fQQjFSmjTwlo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=o8Ack5oV9OtbcmKo5m6hoA8ThIYZ5eOUxsjOipJRkIP1Yg0qRbZKeD0SJCuBSvbQZ
	 K9rIgPeWJ/lv0mRqIOqEIDU+j0MKx+gm991CG/fgASCjyZNbisJPT0fLgvq0aw0p2P
	 bdguKhU+tv+8JbQCKLZFm9BSb+aBm9A9uXEo/iRm0gTN/Dc5+E8xpXNsIHd9Miuqus
	 9N+RcqOKd0paREHohhTQ4SZ1WO1q8F0HK05wWuVep1ZGSQkRW5J62NYiKqLLN8hBMs
	 SAZ7SH1drflW2xi4wG4cFwa2pi1il5F3aOZZdsnouvz6Z8uzDgC3jgTwKh1pLr4L5w
	 E+QTYWNIDOBmg==
Date: Sun, 29 Nov 2026 11:08:11 +0000
To: martin@rfdeck.de
From: noliox <noliox@proton.me>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com, rtl8821cerfe2@gmail.com
Subject: Re: [REGRESSION?] rtw88_8822bu: severe throughput drops and USB errors in USB 3.0, stable in USB 2.0
Message-ID: <4Wl7Boxxf4oErMUGzqTlx6UJpccqSaz_rGkKWUc57ZU_zO7oElwPYSY21KgG9qR0Kh3M8YQKOyjkSPSftlrJd_doAnMvQpmqejuySUv18go=@proton.me>
In-Reply-To: <20261128231309.Horde.6X__O6-Q_6BbxNQxiTllp6g@mail.your-server.de>
References: <20261128231309.Horde.6X__O6-Q_6BbxNQxiTllp6g@mail.your-server.de>
Feedback-ID: 215756000:user:proton
X-Pm-Message-ID: 1649ab265e1f8d3e65061d56457bc5e4dc4a2989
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

Hi Martin, and list,

Some context for the list, since this thread may have started without
it: RTL8822BU (TP-Link 2357:0138, rtw88_8822bu, firmware 30.20.0) on
Fedora, plugged straight into a USB 3 port. With switch_usb_mode=3DY
(the default) the adapter re-enumerates as SuperSpeed and, under
sustained download, I get severe stalls: multi-second ping latencies,
the activity LED going off, and the link to the AP dropping. With
switch_usb_mode=3DN (USB 2.0) the same adapter has been stable in the
short tests I have done so far. Martin has the same model with
firmware 27.2.0 and asked whether my -71 errors show up only at load
or also during the stalls.

Answer for my capture (switch_usb_mode=3DY, station mode): both errors
appear only during the High-Speed -> SuperSpeed re-enumeration, not
during the stalls.

22:57:49.520867 3-2: Firmware version 30.20.0, H2C version 14
22:57:49.746872 3-2: write register 0xc4 failed with -71
22:57:50.226249 4-2: Firmware version 30.20.0, H2C version 14
22:57:50.251877 3-2: rtw_usb_reg_sec: reg 0x4e0, usb write 1 fail, status: =
-110
22:57:50.252143 usb 3-2: USB disconnect, device number 10

I also went through ~3 months of boot logs (Aug 23 - Nov 28):

- 66 mode-switch sequences (3-x -> 4-x) with kernels 7.1.9 through
  7.2.11 show your errors: the 0xc4 and/or reg 0x4e0 write failing
  with -71, always logged before the firmware line of the SuperSpeed
  device.
- The 14 sequences with kernels 7.3.5 and 7.3.6 (since Nov 27 12:27)
  all show -110 instead: on reg 0x4e0 in 13 of them, only on 0xc4 in
  one. In the 10 sequences where 0xc4 fails with -71 and reg 0x4e0
  with -110, the latter comes 501-510 ms after the former, matching
  the 500 ms timeout of the usb_control_msg in rtw_usb_reg_sec.
- Outside the mode switch I see 6 bursts of -71 on the bus 4
  (SuperSpeed) instance during operation, and no other -71/-110
  there. For 5 of them the full kernel log is still available: each
  ends in "USB disconnect" of the device within 26 ms of the first
  error, with no xhci errors, and the device comes back 2.5-8 s
  later. In three of those it reappeared on a different physical
  port, so it was replugged by hand; for the other two I cannot say.
  I read them as register accesses racing with the device going away.

During the Speedtest stall in the capture above I saw no further -71
or -110, and no "failed to get tx report". The only kernel event was a
new authentication/association with the AP at 22:59:06, about 0.2 s
before pings resumed. I do not know what triggered it.

"failed to get tx report from firmware" appears across kernels from
7.1.9 through 7.3.6, so it is not new in 7.3. The logs don't tell me
how much traffic there was at those moments. I also saw it with a
different chip (RTL8821AU) on a High-Speed port, so it may not be
specific to the mode switch.

Note that my kernel is tainted by the out-of-tree NVIDIA driver (P, O,
E). I can repeat the test without it if that helps.

Martin, which kernel version are you running? That would tell whether
the -71/-110 split follows the kernel.
