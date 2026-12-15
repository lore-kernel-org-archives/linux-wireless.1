Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374369;
	b=YO1zpZfXV5ILGwkoZhaj11y3xAaRcwRKhQVftd0NwXkPDxOzm/Fu9ql4Ajlr5Mmak+7o
	 5u5mKd6+f0ukX39yEI5uzMuaaeTUMNBXa3KYdhbqNQW5HfWULSZF76c2t5+8o1sBMGhHg
	 q1uIjFxhPaQeYtafU17cgkILCZyrcpEtvD7RaPIp4XMkrmQKzDBvQy3/gaF+v9j2FlmaN
	 0Dgqc5ffUtcnRHECXndaJPFP6w98KbN/6Qky8CHqwNERLIzkjAYmPxUsikN3gaB9v2GpY
	 BXwdlO2BxV8IS9iipev1Lm//8JClQb0ULKKO6YnSdlP6Pqo7q096KQNTwQYMNOktt9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
	b=bxLhwqyn1rxMId6Ctjl+HCcvP83x/XH4mYeH7Xm2EbA9Tpr5plYeLGxqwh3exj7qqGul
	 ASnmZxhoogMLgpvMfli+Ayr2a0yQVFwlEZF54o1aDCXOxHNCNvX3WF2cA2/al/aam6ur/
	 ucUIuRbeRStnt6nHHcFbYL7IHT/ZMfJo5VvUkUsMAYM2FQn7ZHrr3J8UmjRQnef/GlfWs
	 Zia+jfjtRaQc/iP5cIkdFo7vM8gOCBInB5paNQlD5UocK2YoL4mprfJmG03i5X4YB3Pbk
	 vwmEDsnN7gV+KTRZRXGKA9jAlJgONgQZYj4/q51mXgwquBAXJbMALcOmA462LvaUdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaAHC9Kx;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD7E606A6B5
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD7E606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaAHC9Kx
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso10558545e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374367; x=1797979167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
        b=EaAHC9KxlIvwFoq59RYCqdYOrSnHWQFL8YpiSOpk1B272uMsCgJASJeKOfiBvijmJT
         POeJh8/Yr9o8dyDoNxJ4fL05s6dLOKa3uCqTSBM3jWK/CQxc6S+d6WLWFfJb1gZGzZ3H
         chRpk7f6B5sIObhcWcnbFDYJoEBS2IgFkxGbGyoIgdv3XOSWoQ6feDIUz4L4sETJ26bM
         XySL6VRuDGXOmYa4lz0PPcCBK6gbAz7pLQH+lEPxM9GkKINmo5b7DCGovxtP5PSvTAqb
         HPE43nrsGw3IuEzO0A6tEeEDeSQr6PnmAF5pFJ5qvaHDm/Xr0LU3O71SYumvk834uV5T
         h2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374367; x=1797979167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
        b=l9Fvts0L4Iv2J18+OZeN2BY+QjbpIkWKcO3TAAjsWDc3JlSsB1DSTCfAT0d8PHOyyH
         cQYb3QdSiG7quOtqeu6DEVB9Tm6hfCZXqF0EzgeprhZyBelQ5yUVCeKIGJh1s6UFe+H5
         wwhj129nfZACEoCNrNUs8h7ZTAyFQ+c2a1NsxOwHmeYzBoz25XenDtHQlZey/WzxkPtM
         7g6OjBZlkJeA80GtPTpoLFAX3tETUVM7dkgQZhxLD1cDOASyyoBHb+DhD1nKcVJzO+06
         eRnBkmnKQB5z4uSmXjcw+gO3fsjlRW+jDIEkL5xeVQEIWF0FyoIPve3iyVMwtPvawuiM
         0akg==
X-Gm-Message-State: AB4q+uFztScdrygFvYRaZlCqzk1ANM/cdHqeBF7N1o4jOG2d4eJibGfm
	B1xohyPDkMo4qEb8yzv5HKCNtFaMhejkZDT2T4Ylz0o6tsOZ6EN4uXDh8p0pMx4w
X-Gm-Gg: AZFdTZe2jkfZYA1/fgxQq0R6QT4E2GmDcmn7awHwVp07VF4cT51Qs71Hyi8yCoJnCh7
	jIV4H2vP/rSvpzxfX/2faWkVj1u+R2wYZn3AR5bYiEHBDZC6C/5pqGclduYgx6ACcAeu7WNz2bg
	ZI0Lq81ubkbC8KuVdAhgfGUn/7daY8mdAOh88m/lmkyLlA6lLCMiWgrYcwg+6lUwBk8F4u3vOx1
	FQRFS2Sln5oeZZSA+H0QYRp9nRL1U4TguPK3cdqtqKdofxdZL9qy9LkTKAsqbE+oCF0rHI29a1B
	14w/v7WlhxcpzYnPgAZ5ozztR3uufTobD8ZkcuIl9p3My5ZyScKtq6VZuZxr29chZE+ta8HO8pv
	V7ijJFuL8A8H4h6PWe+oSVYULxPa8T6w2GEA4U5zUUxjWdV4BxtVJ+2PKQNnqbuM2yXBkExBWE2
	M1icbPDa3BRDtmlODqm7CNKgigZgq7mrsKHa0I+ijSNsMT6uQ0FMV7+orFGnj2ckXvdaWnzv+Zv
	k6/8dFljMFcvrdoC3t0Xu1Mx88a2nCpCz+FV93mv/zlNTZ5OkMEpyvGe+031vIuQGbJ5vKlF90p
	CkjTLFRcIG7kUTVfEDNfgNOGG6K5f45TIHdro3hCa89uHp4n
X-Received: by 2002:a05:600c:34d2:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bd92c778efmr11920845e9.1.1797374367501;
        Tue, 15 Dec 2026 14:39:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf694sm1307249f8f.57.2026.12.15.14.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:27 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Tue, 15 Dec 2026 23:39:06 +0100
Message-ID: <20261215223908.177979-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index a38a9fde140b..cf544525a1bf 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -88,19 +88,41 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

