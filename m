Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332106;
	b=iVmniaoQ4ibhigPtQvw/5L0EVmnj8puWl7yCcn8dmoNkiDMnFvSRV7xSZ4GgoEYCPVTW
	 fjUpQ3re5ZrAWmVl8gvFS+sS46fo9Khj3y5Tx+NTfmhQaa9nsdzFmUthrDACdDfaHDr7w
	 VkbxOL6CRKoYC5s4QpvCB28vyuH9BNIj2QSt9uOLz5v4oopodA9gt0/3jyesxdWiDMBlP
	 lqJi0CA2ewBBwwBDzdSpMv60Joai/0ReTDgdX4Ecc49e5MfGic0WcHy7UlzmAT5nsMffC
	 W5+kJOKehf6bo9jLYqBLV4adeOoCby2YCy+o4jMrC/VPYvIZiyBBl4GWCyieqvOV0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lg26QfwjS/Nit/5DqAY7v12RyGGulcHBeKl+0At0D6o=;
	b=FaR+gt1bKkn4zR+OVf6jtYKXrryFz2u9RIWSv50CqhnrAJ6WyM83IwIk4rAjdrxL9miU
	 J0/n7lBEmShrk6hEB76wxZb2ZnEYKkH6T7oft2mJFp5wHP6qdU/zTphxRoqFmaq3dFyn/
	 Xdod197FTOO92YOjbPfZ/29c+2FehEiek1j9YrC+uP/peglIPY84MGlJAruVm/KutnMvl
	 jMdl3Um24MY9vd1PtXvhFVRQyvW0gX+2D1jY9crWfBC/AnBRyNZlK/zx5Hh/PiDIN9HGo
	 QvBg1xo9Ebe+8lLkmTbrf519YrQt2IFSIyV2oqnZYljW0qr6AeGWdjKjszlCFoviSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUBGmtz5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1599C606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 00:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1599C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUBGmtz5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so31053805e9.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 16:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798332104; x=1798936904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lg26QfwjS/Nit/5DqAY7v12RyGGulcHBeKl+0At0D6o=;
        b=yUBGmtz5hpkIGjHP6EKCtQthKBptIZONw4Jypl38xqEdZgEA0yVfnHhdkd5Ai1GoYh
         ZCKecVPjCqwXoiKigdFhZg55he2qEDGkxijOGYzWvH9NAeOg/st+Zp2+x+GeHGic8alX
         vnc3XT4poLj7ZTszo8mdFULv9ldmILxxo34cageQDSq30Ip8yWmv0tRr41xXT9E6kLyF
         hZUogLoOFbxIAoYlCvQFNQ07kBWARxI7Nt5s6iyzmMy3/4A8ot5yZfAL/1Za9TD4B7/Q
         FxKmRh95h4Bx+QyQJ3ZQzU3wYiN9D4ImCumOprr7uLivlNC8GRFy+n2Zcf47CWDEyeoY
         bARw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798332104; x=1798936904;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lg26QfwjS/Nit/5DqAY7v12RyGGulcHBeKl+0At0D6o=;
        b=KSXF7+O6KvJtGcGifVUBLHkJVMeel14xS5zXaOMVfxQzoN6ArCc65oe33BJujpd+n6
         XjZR+1PcmxiZLUleiyv+TUolsLPu4f99DtaO6sRsdIRkVkM2ch6Lza4/13VwGDH1Dije
         1FMzbUS9nAAIHB8Xqc1Qr8oCk1ddownPZDVCYqEDUcv4WXvcuQrWKGEIcpBh0YMBWBzF
         q17oOXfe35CdD76CJ8erxJunkA46aq4Rs5/zk9wxXApy8PD46sB00+p44Ig8X18yUxoB
         Gpwe/A6Veh4ip5lUjXXykbw2nVMwintDGyUndl/rHyI3Rx8gaxLq5gHY7Ie6b1nxiu0M
         AgFg==
X-Forwarded-Encrypted: i=1; AL+hErG6O/tafuagAdm7p7yPE9E2q2JJDUnOov+sqituE+XnWIJEolgCKL1HXsrhaM0bHFIDlwBeHgNafGhtsA3Nfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZwBILKWaaJZtuniDYXmpuPVV3sg0xuUQ8A71T06zeDX1ESSES
	yo99CvWumNP5cXTJDnHk5Akx+6x33MvinveaQ5aoEdtLyDu2VfoUW0Xl
X-Gm-Gg: AZFdTZcyYiJJzepmtEf+1R1u3Ax4WFu/qjvOhMpzBNEF/v9QWneEU4w/372TO0uB+Jc
	0mAbM/QJDmkdRpoaq6sChfcB/Ubit2S6mOgEkUrSGEKD7qyCPPouVDe8s4WBKeRmtZcXH77Btue
	y+hh2kEC6x3y6EDxLj/LONXeobOze4sveabQ4KXJjsyp9ZtYw2IZmGyYVBHfcGxvscmvyskGKGr
	KAn4sw5/gMIpr1bEOmy7b23GJ1KaUDKth/ApS5vLr78tAc76xe7Dqk8t7ROXKlIu/4H8fWM4Zof
	d5PAxHpI5CjxGpuSKTkNXc4twipVFrjgYS3s/g5qQlfiNYg1ZeI33Eq6Paw8vHTu9fBBTR7Wq8o
	3+/69rlhjoyJkXR2/BnWC2DPYuuRqcHOcO8deKa6Q0A1l0/nBj9E0UD1HzxezVvi/zaQReXk4Rm
	vfFraRkhFk0uyLmr9D2/pqWOCAhyC/+PFarJVjyQs+cG63wT0QPwPtCumysk2LKorIgseCUVA89
	7Z8fROnmTK0RgPPP68pM+Jw2bm+x7C8eP3r+uMB430uynQzsZozAm9+fmTTpIJQeCcVjWC/UV3X
	EJZN398XuICznuP4wWth3vq/ja/WQ2hCHetB/2PDbPDbinkOXwZjW1qk33FbJE8O04FcQ6etgfd
	rv5duNP1/Ak+cE+PScrTtNPySEhYqFT6HZR74HxJKpLVvnSfOovxaV0XJkPVMCgRGByX22tM6Gz
	rDPWBxT40Ooz8xcRFtz8p5ep1PllSWp22OCZYmbA4cmH+NIJE+0YZ6NzGRX9O7LTvYSwcOyPduQ
	mV5
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr229115565e9.15.1798332104262;
        Sat, 26 Dec 2026 16:41:44 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-bcec-8e5f-47e5-7dd6.ipv6.o2.cz. [2a00:1028:8388:a84e:bcec:8e5f:47e5:7dd6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm47375628f8f.21.2026.12.26.16.41.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 16:41:44 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>,
	Rafael Beims <rafael.beims@toradex.com>,
	linux-wireless@vger.kernel.org
Subject: 6.12.y: wifi: mwifiex: enable host mlme on sdio W8997 chipsets
Date: Sun, 27 Dec 2026 01:41:43 +0100
Message-ID: <20261227004143.36619-1-pepe.schlehofer@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hello,

please consider this commit for 6.12.y:

  659e43fd37e8 ("wifi: mwifiex: enable host mlme on sdio W8997 chipsets")

Without it the 88W8997 on SDIO has no WPA3 in 6.12, neither as a client
nor as an access point. The driver has had the code for it since 6.12,
but only the IW416 has it enabled there. The commit changes one line and
applies cleanly to 6.12.123.

The later fixes for host MLME are already in 6.12.y (d51cafee5d5f,
1bc55db2d347 and 25c45a2075cc), and 6.18.y and newer have the commit from
mainline. If the firmware does not have key API v2, the driver keeps host
MLME disabled.

A Turris MOX user tested WPA3 access points on two of these routers, with
the driver from 6.12.96 and only this change [1].

The commit also moves client mode on this chip to host MLME, so it
affects WPA2 networks too. Two series with more fixes for host MLME are
on the list and not merged yet [2][3]. Brian, Francesco, Rafael, are you
fine with this commit in 6.12.y now, or should it wait for them?

[1] https://forum.turris.cz/t/turris-mox-unresolved-issues/12571/34
[2] https://lore.kernel.org/linux-wireless/20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com/
[3] https://lore.kernel.org/linux-wireless/20261221074510.27297-1-antoine.pichot@gmail.com/

Thanks,
Josef
