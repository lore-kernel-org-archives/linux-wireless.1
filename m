Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988411;
	b=1N9SDR74JWg3pvnEc7mUXJko1tT7IZwUpGsIqOU5QUcXbZhhlyg5MzpHTQbCKBHDvZDg
	 KZ7SwZeH0Rze1NwdVz6CJi/bG3u9Yyi5Za4Typlbp+D4r4Qgzzx4NE1auTJIU9d0M7NuF
	 1gp1g8JAOegnRsUdNnb1VtFyFRnUF53GisuqK0go0ot0jKdHRqbjEm1Of2EAW/u3vrr3+
	 I2CJYJMxQHLEu5+nTdl6020mhSz37yRGZUK2kHoyZsRMcU4+dBPLHAWz9AYDEwIjkjYWB
	 ZiOYwDnVrnK+WavF0fF9r7q5G/8wcXppKNWylXnXMLGTRSUUmBB79rt/vsfnV9/x+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988411;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:List-Unsubscribe:From:To:
	 Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=mRV2iNfV0l43STQmqV34B4VvETYGbcQyhRGVt0Bm754=;
	b=M6uaK4d/TzgMZIVzc/0hYXe4NTOh9fgkfE+CmtCEf4h0Q4Ql3CE4kCJQ7pP0+lWNebv7
	 Pyv8wurKOm7jchOAdm2bzyKvURd8Q7J4/JxGy9CrasE7p4QWeoJLOwQiJ4qce7k/QT8I8
	 CT08pdGfwOxo9isgcPvmVsckUoKyedv7fJoEIgwCrHPdfLKpNxTDOlDmBNqSvRR/fuTl7
	 QBSfrcGZDxYkZo31rFphoYlGdOug4/w36pfIF/Mp3MVa+v8ha9vPYFBbSIpcPeLlEOfSB
	 YrEVcPNbsr59I7XPSmJY1OcHK2K8tjhVxonJGZ5zkaWcdPB6RWzx/eyksLdToaI1e2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=uQiRrDu0;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=QjsC6gHl;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68672606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 21:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68672606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=uQiRrDu0;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=QjsC6gHl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1795988410;
	h=List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=mRV2iNfV0l43STQmqV34B4VvETYGbcQyhRGVt0Bm754=;
	b=uQiRrDu0NQqB5ahIBMoy+Aucapi4eGQRFNbwJRYvBWXTPUsJIZjdo6RqgZExh4id
	YDrbqyg2N7ttmgCqNEbRZ8mZ8Lz6S3t2nh3rrB7zXYE53rnMyNCH3bn+Ovwp26TPYk+
	ciR8pDQ7VKSEzKBKEJj5KKTghj2Gn7cjSr7OSDd0daDWz3lBQiuawwSZtQBAQQ8lmGd
	IZlgj3M+v4g9SLq2bbhfOCoJ0DPBcxGuOISTNjIYipgsNprSa+AZ6cx3max/qjc0H2y
	bakX5FWgQiips5ScFOEcwVli1kl/QzzvLuZahhXCIYE/CiuGJ2rIqgk2Kh4RNicSHWJ
	KlbYTIlDDQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1795988410;
	h=List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=mRV2iNfV0l43STQmqV34B4VvETYGbcQyhRGVt0Bm754=;
	b=QjsC6gHlpSgi+GKr8vhXxTMXtXl39DvTltWbJuezFVyFzipM3jQ4yPD4VapEIqmv
	reFiJAo2NOLZkibaCYQqcqXb/9vqYVzd8cmRhTf92sYal3J2zB5cf/7pGAGP5RxCEhX
	DNZ50fnl+W3OFQKex8uMhrALy40h10bPk7Fh2wbM=
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [RFC/INFO] Hardware quirks of SmartChip S9082C / S9082xs SDIO
 Wi-Fi clone (02E7:9082)
Message-ID: <010001a22940500d-2e86b513-d1aa-425d-b998-335e6b61665d-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 21:40:10 +0000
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
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.11.29-24.110.104.197

Hi Ping-Ke, hi linux-wireless,

I'm writing to share hardware analysis and =
register quirk details for the SmartChip S9082C / S9082xs SDIO Wi-Fi chip =
(SDIO ID 02e7:9082), an RTL8189ES clone commonly found in budget Amlogic =
S905W/S905X TV boxes (TX3 Mini, X96 Mini, etc.).

While based on the =
RTL8189ES architecture, the silicon has two critical differences that cause=
 association failure if driven by unmodified RTL8189 logic:

1. RF Synthesizer Frequency Offset:
During baseband initialization, =
register 0x4026 must be programmed to 0xac82. Without this write, the PLL =
frequency synthesizer operates with a +25 MHz offset, resulting in =
authentication timeouts with standard 2.4 GHz 802.11b/g/n access points.

2. OTP EFUSE Layout:
The internal OTP EFUSE content on S9082C is inverted =
(bitwise NOT / 1s-complement) compared to standard Realtek EFUSE maps.

I have verified these quirks in an out-of-tree driver on Linux 6.x =
(https://github.com/Neur-alx/s9082c-linux-driver). Documenting this here in=
 case rtw88 or mac80211 ever adds SDIO support for 8189/8188 series chips =
and needs to recognize the 02e7:9082 device ID.

Regards,
Alex
