Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544144;
	b=V4l5w1LfIBmclvIIGhHaCBIqsu0JiSQSC4mHWlBJEKg91HOJ8+4Ln5tsqUXsFy9Rs+nW
	 kysN2zNgvVZx/LcxKtGEKjMQM3F2UEAhTWLtVYNTJMhTTa9aj1JN0W7Wh8AcPyOLzfTTu
	 pF+JUWZP+YkXcsSpRWZW0Aka+8tJfI2i8b4SnNGfelL2XXahcZRjIsktAcSZx4rR53zL7
	 x4biGiczltO1wqv6DSqHpDxnm68QPwKs5H1VnwnlH40kOpjvmXh1+3v+BslcgC3ism5Ag
	 TRafhisWuAebzyCb6YFExrZDpVK/bPE0kvOzkQjMc6DU+v0n+PWwozxEplUNlJyUgOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxYCJSptGp/WXFvzOtSRTZFZNWjw9S9/clEVirW1JLA=;
	b=BemEA8tjGk1n9vyebhULgDyDgotNdPFFHCstNH8vKuecXI/7+3reLoeni4/e0FNPhW4d
	 Kj1uCeu8oKdz67U55hgL+ho2B06zK/DiGvxvwYrbZhhq8isEt0jSTTpUjvryMb238d22v
	 e37EYzsaWjOBbCCXWvZpAwYXuiceI5kmQu6eBJ2F4KcKJlCqOeOAFFmJ5x+sDq/g8a6WZ
	 oOoxi+coMGhw47XFfVW50jW8O0ziD87ZhNuMaIqd27ft0AjKAyIqtEnVr1xTedjsDPVhD
	 V/uh2aHBrbHR0BU2Ej7ZcFSSS7ct5dtHiVU4/jVsPhVSuum4gTI/P6eOH3P4703TmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOxFKJp2;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30645606A321
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 08:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30645606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOxFKJp2
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so14471485e9.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 00:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796544142; x=1797148942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxYCJSptGp/WXFvzOtSRTZFZNWjw9S9/clEVirW1JLA=;
        b=kOxFKJp25teOcv+x9cSng5056xKJ8D72LwKpuqGl2vfGKANyARmc8qAqc8V7IsXjAi
         79aRAQrGY9tQJvV1C8/TG7RgroI7QBEjBQtC0TsQ9zKluFCPBVxBYmTjptoEZXfvbMHf
         CJ4Vc6pavA5ydO+t1O5ufqrhH2uwIoo6vzmWmq3Zr+SAGVXPsuXQwP0dc0mFFbDXaNyF
         gyVuXPk3k31GCL3Y6ZzHaLqFPDBxINKEszQLMylPrBlJz/3dExkpj8wo3jjTHrBdQ7aZ
         zTw9wJ6DkjBJ7XxHGUzcHJdfOeysapW0KBrRBedAwPtpyhQla5ikFNM2KEXQm5FSqzhQ
         rtTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544142; x=1797148942;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxYCJSptGp/WXFvzOtSRTZFZNWjw9S9/clEVirW1JLA=;
        b=QHFFqHJcNff+mfgF+Ni3CDUKGdzaTF7ycieOMIV0zTva8gU4uOqfKU3RBTETKpjSA4
         aLVuCCHN8Dq/VlDlvpNMOprlXTAwer1hJTXLmi5IeqL1XG40hVEF48toEBgpo1Uakn8F
         6JagrvJogyFxo8tJySc9re4bWaVxztOG21yn/q6/9mw9y6HMhUXQQ9FyuaVeqsbhiyZY
         Kn0Dpa4edsD/zfG3hn25Q+NZa8cQtPUGSPoLARzQ0PZNP0NLbKpoKZ6U4qvmWSghVEiS
         5oVm0ev6kYGLgtdPcPwvZQvEbGoAcKkDqOvd+/dtalKI4p/gc8486TvP7ka8R2eXtk0U
         Q7sw==
X-Forwarded-Encrypted: i=1; AL+hErEfISNzBv1uKXre09WOwdoxz973zlX1PmHC+7fhn6yVX0QxHzZqWtHT4HR1zkOnCD6vSVHXNfHd+cVCo32EMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+bRmTdRG7PNbl8DOBY/XHMqLSwnAr3L+4RvdmfQalzEiuPu6i
	m0Eb3u5ZFa6RcnAcekVQCiHmCnGI2ZdQNcpklPeFRSdA4JWv6gac7+EH
X-Gm-Gg: AZFdTZdjQJ489JoD5TVtoUETNe5D+ujmSnAg+19K9hQ5LDk1alXzIx48BkfUKMSUZhA
	Znwpie9SUSMbgyWPtvYA0E0i6ZEXBtmcjTd8TzZymv9EMMOaTaRUxCjr5Xk2WNt9mOFPMHci+yp
	0hmsEfnmOMgF7aaKnuvBH2ygorz+dZVV2TGQjN59xWD3fOKUgB0PVivUDh0xz09wBVzb+Bd16UT
	xGVFzdO15gS5J3nO2ztV2tBxdmzmW56Q6JE2JlEmc8fVtm9rwpJcvVjX6TJLIyWX/0bQJzur3ht
	/Ggp0UPnsiHQt46Lfm5T4g+U3QMGMzaL7cjWxj3C8x4IAi4kCy1yHK+Jlp6/MA2zfJvRv1O9+vA
	niChjcimzcJtfyagfQe9f4KKnigIIdW4P8lhZmm/rYrDDD0nqaGbHhy3CKoHK/JPwxg//bGWrfi
	lEht9cbatawcYJJqmqbUqBqoZmKK+YkagfrSGp+AsrmciVsao9wHMfb+l+kxCV5nNbPaLuxUv5i
	6zPVq6OqqPhWV/oMjrp2uv6WohUi70I3uIIYyhki2vnG74lEenFndrg7yGNH4ZQxCquE+UwtfUz
	QRpBD990bKGC9quvZCIYsskDZIwjSnyHrL0dIEqD5JH7lONG0Zs68asFVYgHLUuHmzxLNxMZ2/t
	qRr/opXHXSiSsgybLZDJB7cfZS6TySlY+w7t/VvGgNVhGdbjbk/TXDyU4SVIxWpNKQRxI2ZUy0F
	nT0xICA+IEiUxiuPrY6sa8POsmayXVLQQaIMBkNuaS3G2iqd82o5xIqA==
X-Received: by 2002:a05:600c:1f8d:b0:4bb:f0eb:cfe with SMTP id 5b1f17b1804b1-4bbf0eb0d1cmr96094015e9.29.1796544137754;
        Sun, 06 Dec 2026 00:02:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-2d0b-e46f-9c83-5136.ipv6.o2.cz. [2a00:1028:8388:a84e:2d0b:e46f:9c83:5136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm167029245e9.13.2026.12.06.00.02.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 00:02:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org
Subject: Please apply four rtw88 commits to 6.18.y
Date: Sun,  6 Dec 2026 09:02:16 +0100
Message-ID: <20261206080216.41371-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

please consider these four commits, in this order, for the 6.18.y stable
tree:

  bf14367719fa ("wifi: rtw88: validate RX rate to prevent out-of-bound")
  aa7d92e83811 ("wifi: rtw88: Add more validation for the RX descriptor")
  658e3c836969 ("wifi: rtw88: coex: Ignore BT info byte 5 from RTL8821A")
  8adb609f645b ("wifi: rtw88: Add BUFFALO WI-U3-866DHP to the USB ID list")

They are in mainline since 7.1, 7.2, 7.1 and 6.19. The second one
needs the first to apply. All four apply to v6.18.66 in this order with
offsets only, and rtw88 builds without a warning (arm64 defconfig with
every rtw88 driver enabled, W=1). This is build-tested only.

Some RTL8821CE cards return bursts of garbage RX data
(https://bugzilla.kernel.org/show_bug.cgi?id=221286). 6.18.y passes it
on to mac80211 and to the C2H handler, which gives the "Rate marked as
a VHT rate but data is invalid" WARN in ieee80211_rx_list(). The NULL
pointer crash from that report is already fixed in 6.18.53 by
d5e6f353ce1e. Together the first two commits drop such frames.

The third fixes Bluetooth audio dropouts on RTL8821AU, which 6.18
supports. The last one adds a device ID.

AUTOSEL picked the first and the third for 7.0-6.18 in April, but they
did not make it into a release.

I only ask for 6.18.y. RTL8821A support starts with 6.13, and the two RX
patches would need a real backport for 6.12 and older. I noticed the gap
because OpenWrt 25.12 takes its wireless drivers from 6.18.y through
backports.

Thanks,
Josef
