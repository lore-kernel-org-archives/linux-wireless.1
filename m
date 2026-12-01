Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114399;
	b=CCXczxZQ9C00qHDd5UEI1/x60MbI7zgcJdFy2Pf+dpkD9ADngryp6twUYa2pckOlILFb
	 Rm3PQcbrpYyFqnSofsVHPtbfmFU2r0pKQyfKMELDCO0038RX+o1X4eXLNDgMVHOAZYsdD
	 2fu9wH3iufg21Xwzk0AFXdh6qJK8z20/Xz4PMmWEOdsUzMCnTXVq6BQFDKcEXKB7TG4za
	 lHxTR1GyY8W9BcX1cNqk61Yghp9rGFquNJA6+fTZRsUM8km8O9+ujlwIZb2War4ATAFu3
	 zBf+YJwjuHBlV14BHDCGBre0MCfKMOaT94L1Xm/onOtwV31pdvYJ6SiXb0/Ibaw5Lpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
	b=O4pdmFPxufAh+EpqmgwFIYf5841NmvTsHP2rkGKqGjfiSLht4nBywaM0aP5jJzzn4xnS
	 nKUCCLWFvFpmLPDqwXwwq47QUqte+UTDgtfJp/1+2q/uG3JvVnLQ8o1pGPM31iE8z/skN
	 o1Bv8lSXUiJMWP8+ZtSy5wU2V+TkzkcCnreKm+MF9O+/ATy+pe6AYZhP9pUOwVubaFDtz
	 gYYgs21fSSYNKvtKUumy5AYNPsuKVKJfJiqEKBSuKZjtRDhDSSOiJTqvRWehJxRWjOi5o
	 l7g+ieIWaA7WvReLPk+ah47EG4IthK2rlB14pUAYVuMIxzzCqQTBqIYy4Grnawy6C2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445BD606A682
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445BD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8268115e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114398; x=1796719198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=F3aWMDALXu5DgHXDDoQKH/MvQEsrafVw6M/94yW4I7wCo4CCI5dQxp/aYx1RJMDxCB
         TudRkSM9/TzNboZv7Bx7CYVX6VUUmB5u/mkSHM0zcT985eODhsXkWn1IHtHAMEOFDbZJ
         Q+F/I4JCrsqoJMyAfrzkWWUK7zq3Of7o/F1yaL1TnxOTxR+t3PbvJKLR1zJl+vRT2apK
         5GwDrwMm/si8Xct4u1k2gVMvKgenACRco8b94mBkJaesJMbqdbN0hDv65oGPd4YL4eg0
         57ADKmoPzfHKb2u4tT1bD4mL2NPQ1yIZQ9hsw+JWrymR4cQ32u634dq5c72cDueRZNsJ
         Zw6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114398; x=1796719198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=f6EdaYqvCsXaGFtiXLfw1hQ9oHnKVgRuHc8Comxu10n6huy5uJmgzMrsqCSht/+9WZ
         I7B3uMSlazk7ofbkfP5GBTSWSxzUhYoNtnHPd3e6OafnJKKG4SRHtJ7YoY7ST+6ZAjVg
         cDNsd2iGsJhtM1svJMrf9ezfmY8DPELNmxn+ncsB4LJcz9PrnH0Qgb8lb0hrk/q3iZ8d
         9fWEqGnnNLxhLNA2xoC/9Vj49w8eHAxYflscDwO+c9sB6YhJL6WDpsLrTy/xO6ROJYZQ
         dFhklOHnkF1oe8LNar/F4FLheJWlO8F9I9pApPARLNvmZnXEGq7mzAKEuK4s4z7+saeN
         DLlw==
X-Gm-Message-State: APuU4Z/kwPqd0Zv/qI5kxzWMzhg/z3UBOgin9sTBHKHUC67pYM3F+w5d
	k2lyEuhVx1+woRyWE5eQrD38xrrhAjHVFsEm32KF38fv7dTiG4K6w4s0+zKRVNjfElONm1fjulB
	Jc9ESxIM=
X-Gm-Gg: AZFdTZf0nDPRb7lhGfif/+IsAA47GTUMAcDS7l1NPSII6F9tbKDuzEQQ5AFu0sBKHiz
	U7Sm1226B36M+vRd4lyWl69VbdPrWUkSK6RGbaiT05UzrP94YIbajShPCoYFyTVQvCWajmT4zVg
	vAvyVpNQ8qls5E/ZZjvSXwGyhSUScCWB4sRE35pGQyNvxKmoHuF1TaixvCPFY1DbvIolpoDrEWU
	G9KicXO6PSkuO2tBiPuqHf92O0MnwfLlk0zcfs3oPKQb7uvzoihLi5lGeynwCKbP+pbjABxKfdF
	6cXpVuq+zyXRI+0XO23pYr4xJQkmGDg+eOmmjPM8kQMMAnRP4+g/Te/ayFMjQ85ODaBfEmvHVho
	uD9DwlPFhe/IfL9u+zRvgFDmu5qtHJvz7xUdiDrrOdIY+ivHKbqmTrL4jd4DSgdyrAebNKiKZP5
	B9n3Bjq64MOfeTheokrToWl0AODNBN+EsBe/6HMIVnXX4PuHocnSNwRCCGFNbMNRBj174Q7IibR
	fwXprb+qnRq8v3033xQmv+maPQRphQ92KG4SI6Q+gQU6kaa/X0FAFZorqJ9PsEv88z44Iavrgp6
	xK61GQ6sqT/AZJfE/MN8npV+YQSY/vvrf+KhEF7KFtlIyRPITRqxaipLEvDv7eOOwXx+PEqOaIN
	58vRKN39oVzbw91m86t+tPoLF7EA2LC18YT+FND77G0gBwQGcN09lL0AeHT6dAOQ18orX0HgXT+
	QQsPNIrdU5BGbEmaD0z9ut4gf6CEhoQJEh/+XtMybf0JpUv0tSLWSLkg7i63FDBVHAZJc=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr770517175e9.15.1796114397689;
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1060184545e9.12.2026.12.01.00.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Tue,  1 Dec 2026 09:39:46 +0100
Message-ID: <20261201083948.2283803-11-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
overwrites the status from cw1200_sdio_irq_subscribe() before checking
it. Handle both errors and unwind setup on failure.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2f25cf0028eb..b992f6cd6e79 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-	sdio_enable_func(func);
+	status = sdio_enable_func(func);
 	sdio_release_host(func);
+	if (status)
+		goto clear_drvdata;
 
 	status = cw1200_sdio_irq_subscribe(self);
+	if (status)
+		goto disable_func;
 
 	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
 				   self, &func->dev, &self->core,
@@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 				   self->pdata->macaddr,
 				   self->pdata->sdd_file,
 				   self->pdata->have_5ghz);
-	if (status) {
-		cw1200_sdio_irq_unsubscribe(self);
-		sdio_claim_host(func);
-		sdio_disable_func(func);
-		sdio_release_host(func);
-		sdio_set_drvdata(func, NULL);
-		kfree(self);
-	}
+	if (!status)
+		return 0;
 
+	cw1200_sdio_irq_unsubscribe(self);
+disable_func:
+	sdio_claim_host(func);
+	sdio_disable_func(func);
+	sdio_release_host(func);
+clear_drvdata:
+	sdio_set_drvdata(func, NULL);
+	kfree(self);
 	return status;
 }
 
-- 
2.56.0

