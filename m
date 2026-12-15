Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374362;
	b=Nk29zuWlWjJc5uD59wqynropDIqmK77UQNZhYAN+rWdxB5aH7bN2Q0GIznnC8ZbL2qII
	 WmC9Zstu4eqi6FE12XK13vD3ydywCnHZIcBHULrohKXtKqCx1rk+Cn8iLVnl5sZk8oOIJ
	 VKYi5lBPGgUjzSRBppT+JW63a8n81DNiO4xOpsiS/HUvk9lZNl4bb2G8gMdx8hCNfQeXy
	 fOXZjl53R3IsLB1eexPQKC7dt2LIzqkpY//IuF+ecGroaknbPbSQcj80JmgH9QkBXEZ8R
	 6NC3/d/iRSViN9Eb41sjgToV7laYPsGUA5Qz/I7FOBn5mBautrnE5e9YYGXQHW/XV/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
	b=E4AaQ8yuO2cKvmEaQDla8X689QT/9c7xag17WaehFA+CFawaKTd14IQt9+N1mixbpzyW
	 k7zGgxaSg2v5hQwoH+4nqfhb7pmn6jK0v484H4edcf0f9dvCAMzO0e6NEzu6vWEhjEtkJ
	 x1it7tLPHXi6VZNLDVjpJ3NKvGcADZwFNeAafpwW6LquC/fSwhNmqS5QyW/uqLuEPiRPa
	 R6BymCgu8kkDHEURPOKoVMfZY/MwAi8AyA2GlTwEWwvs6U6TomI5OfPS3/d3f5zJ3u1qW
	 bijG5iNo0Y8cfqjEg94m69xYymEzmBs1JidkvDc2jenJrBdeewvRgjww6dnjcleDYcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkBA+tTM;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84F560A262A
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84F560A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkBA+tTM
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso12631635e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374359; x=1797979159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
        b=DkBA+tTM1CgYMWVjtwz1FerTl48DJxvuNA0CuBQxOGkCx/l3itKIWNX69ORGNEIna4
         bBPS/iD0hR2XvIY35eILvd77kxNAAsyGmAgH5HA7+OQIRVG9my3tMS7JZYBSPviPvMY3
         20cdZWiCIqqc/KyaZkY1LHudFoQOuaHGIYTWpxodNRZoCcwHEr2OVvfMI04St+sJpA9g
         6IHe7icAc47JWnIhA8y/b3J4fkf0w8rPMmonsEVev6l4fn8intaNv5sK8EMKY/cu+Sva
         Ilk+OJdGOrZ6AWf0rhZ8Oyut3Uhv3M4TymvteYB0LwQa6UorG0S8WFsiWSWDyvzr/5vX
         TV9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374359; x=1797979159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
        b=lgMpJsVdCi1Q/YFb/B0Az/+gEuHzpghCwEQytR+XmXGdvVPgFJRbr8Airpvks+eLv5
         prrfF7pKLBo5pzUi03SxVU4lQ03DtoOR37qCF+VL/iXDrCDiH1UabluH7p5GSh/snpXz
         a30r5KmuMEtjXfh8sY6AEeLsGq6iRac7dqgEJ86FewcWVPuu3tzc2TRRI47R2bnwI5to
         07fe72pmEKDtdaTSlUXD/eqz+1DXEO+LCo3XF+rlhcDV8KfZ+pzEXJ8jGclcWlxNnLK9
         opTEwMlX+i/1lzMwfa2ENg6WiGmGhL5gpckpl3K18Q31qZeUXUREE+Bw3xrFYiXWadGK
         0ysA==
X-Gm-Message-State: AB4q+uH/psJbeh987HzidwFi2kLlL0kHlllI9bsqFMZyx0/A1s4uTFBe
	t5rFJ8gIykYCKDOS57RJbPr7HnEKesSDlIh5TMRTf+Gy8haPyg/YzRu4VwTWkpSx
X-Gm-Gg: AZFdTZfUZG+n6Cfxj3ZIHtOfuRd4uOq0EFgXPtMxMMZXG5V3jK21GkpIGzWQ47otsrO
	VaVyARJhbbUPwSriMxJ/pXG8wkmw+redotmURxSrUxSIBpR81ZUgceMPxo4HUjUGv/jJEMk/EZO
	nsozq6XouTlaVV1ZIydPZKo7bAiJE2xu49P3Pikqkj0KCZj+iVvZtRlggxMwDv5kO1SW4OABfFv
	wNg4628l9dxrJPiUNf9/D8IDwQfUgoOvtPZByrFCFzApir8CqJ0Fo7TAfOBsU8A1/QWXKRfSb1N
	yglxn96lq8Y0PwYXO4wQjBujioGC4sJJ2fdVpLiUeg9+dDzlsmVz/TVKBHLznzwFcLcLjRq1ytW
	npq4UaFcWGR8aHL+ddtRQASGqV5Im645X2jpWwnRnJ0bwULNiFIIE5sAKO9/hlwqPnVOnLfi9JJ
	jsO9IU1otaoOnDUwEepOP+sUMggWoXEtFwC3lcuLP6cesv9udb4i+9L+3sxmbXMxwdn4hSpfoBl
	hDSg4NZNvEy/goIq5siO6opjFu7Pu8llhnB/F9kZRYJNJld4hPXJORFxUWjS0O3hsBEZBh0DE+v
	T3SGHfBeHem739SqvrqkJ7UqYMo=
X-Received: by 2002:a05:600c:414c:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd92d3722amr9899355e9.26.1797374359532;
        Tue, 15 Dec 2026 14:39:19 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm134150475e9.4.2026.12.15.14.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:19 -0800 (PST)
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
Subject: [PATCH wireless-next v2 07/10] bcma: Add BCM63178 chip ID
Date: Tue, 15 Dec 2026 23:39:04 +0100
Message-ID: <20261215223908.177979-8-wafgo01@gmail.com>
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

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index d29950e06b0a..a119578f3b8a 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1

