Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339358;
	b=F8CoBEXOx+SOXz6OcB9JyrKwCDV6kJ779BwvM1rTqlnjl5DSU4ykP74w+1z0he5uBWgy
	 MrLmcliASra5kjDDcAIL0EjmiPWKy31QfHwqgyXd2FQQO0YSJXLhZEIBU/LhiKR/uIBp6
	 FNUHz2+rST81cpYqyDrB0u2FS9ZZFAlcK5uhcVc+hlKoAhsPem1vAVJ2L4jsgkSA8xV4A
	 r6dXfwQFHR7bWzSVKSvui2uAcge0XeHhhRbRdq1YVPgc/DoWB2g7Oux4GkDvOw+uoUgLD
	 mp+L26NtZtvmKu48csZKnFhSwWd0QhMbJejpPKbUwxcnQYlBZcI4bWzwXUycgPtIgCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0REVY/kYkp3GQ0KfJBXyBVRoo6xOcqthngDkyi5HQ2k=;
	b=3Iyu8z8RzyqnOfSTPgI9dUINqgXuU1yqg+ByAfwCVMqafaf5GVhYJehwawfwoAjsniLg
	 bmUWRWvH04vvZ1Ww5I1bHeBqGvLwUerogNsqsX9qi/mzg/zWEN38S/y2I9396MYSTbx9K
	 fjJ5Sk4CoVLQCfJ/ZPn2s1kpg+DnLVJHpwDLJcTwbcv7bsoKz4mXgKVaZK96TnYPAaB1N
	 nW3aOIfH8Nw1Dg8hnBLByMbxTuGystezHLegddt2c/aqO5OQeyR7BvFi0mmsgDs67ZvUZ
	 gpXl59rYOu8oXvzXMMKEu3IUyboFwjP1GNb3yreLfuO6ZCronw6ifMhnbcfAIPUbI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fi4i6ANa;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B7C606A324
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 12:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B7C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fi4i6ANa
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4941795e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 04:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339356; x=1797944156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0REVY/kYkp3GQ0KfJBXyBVRoo6xOcqthngDkyi5HQ2k=;
        b=Fi4i6ANaGRFhCKBHFbz0ZAfDHTTiV/vnfF72D46P+BqUZG/lcYV9pgJaAT7CErlATl
         9hF+VKCmDEA4GIFbGavN/UgRyYI95jYmzINhdzqco32xfIEDIVRNKlFy2KZzaK9d1g1t
         X4ipI0u35X3jhoZ74ItFoV6khhMqBpVXxnsS5Mi/q9PoK32YH21IYpbo0drhZZcxyTc7
         wET8nPiVk0FdsXj3bqI/B5TAqn7J4ZxOl9nw1rAEqqpXh3yHkgBSSKhhx7Njgc1fi62O
         wgxYHJ36pEaOkVyC+W+EFvWRgL1FALH7aHixn0EaGqlyyrOCBJYQYIzjBXEG9OAQitBR
         9E2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339356; x=1797944156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0REVY/kYkp3GQ0KfJBXyBVRoo6xOcqthngDkyi5HQ2k=;
        b=ZH8uG6uhEsV/wP3N/vAYrLpKDZ/8onTDRoTEZd9FCfMg8WWAPHn/Yd1fwRVe5bUWk9
         TqmtBNm8/FtPHCS/ZIHC9G+DdPyQxudmjZ0hjH8CDymdru7VgG+mGREv8nFWLr9+q/r0
         9/iZ6rKY8exxC2Ri4WOf1Z0YOboo+djw2Jv0ZDrD8su5IdLIo/YppbI9AbkDXrYr7Ez1
         wo14xzMMXpPqel4eC6SRCQPZ7k8CblsJmlkkVbyKs033rycRI6rs1JCdoydN8EppUEuX
         +CXYLpVaVx2dACV3ktiHyblJANWBvDd+uV7KYSy8diFBkmNlZ/5fbGqHmgf1uCl/ehj/
         Wplw==
X-Forwarded-Encrypted: i=1; AL+hErGBMPGJ0zUjaDDt2p05X17XVmBJnjJLqLrE/4u+Qxt6TMBVm48cCa+tkh72XiOafCO+qHKr2tWmeVhpIYY1Xg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHk8h5nsoI/CtovmCb3YabaadAnFHpmIaEylQFb7kUEAaUXgYbf
	WJt3fhRNH61WyG+7JIhUEOAiq8uQSvDxxLqNCnJouwyejgZozKYYkpuZ
X-Gm-Gg: AZFdTZd9JMUDq7dRPzywijyINl8DFaOoyMhcAx/vsp5EacqtQnVJ79O5NQ7+74Oi7Ly
	EGX8h4Y2arXyeYxBDUvofW9Pa8FtgwPqRwEdJWd2uSVYAnKKBLSrE/mJa5T//yJ+jfy8xx9GTEq
	expRlAWUdAkpRfAZKgbfxFh3v5ZoDpGYwrW3K/gLh5pnknfyPMhQaL3hylDOUSBuThhTx3rBbYX
	tnEVn34Gi38cv/wmeV1ydsU7pUXl9e5gwjbrKYGeWiwsT4Y2WFraoYNY3FSeH4aR/aVK9zcPEJ3
	PW483rvZzTuKj8pH0Mpu5yOmZsSiC61V88vfSv6harzxQ/3W5VTnfbdyWfXPpW3C+lYm5I6/Ed6
	3syYHDGRR15rV3FVsLC5bqd+Rez7VK+6Cw8DosmlFB/UdGWigJ2U+iPDQ/OayY38IrnTGfVbzjq
	x6gTm76g5/6MZvSosFtLArS8dxADcHvCle7WxjRQmuJptS+oUP0YrcicrynPItdEOPa1FrRDNy0
	xgn1AwuOm0CtU4bJaxCgKY4GxS6vlEIDm+/WqfMGiki21CQb4HNiZLNwZ1Q5xQVdaLPN5OW+zpz
	8f71AMjAqCQ/pVv16xl2bXTvWVOPg03uvgY=
X-Received: by 2002:a05:600c:4ecd:b0:4bc:32f0:8102 with SMTP id 5b1f17b1804b1-4bc368b27bbmr160470985e9.17.1797339356396;
        Tue, 15 Dec 2026 04:55:56 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80008845e9.11.2026.12.15.04.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:55:56 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v6 7/9] wifi: rtl8xxxu: keep the 8188e beacon in the queue
Date: Tue, 15 Dec 2026 13:55:46 +0100
Message-ID: <20261215125548.2635981-8-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215125548.2635981-1-mehmet.fide@gmail.com>
References: <20261215125548.2635981-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An 8188e AP sends a single beacon after it starts. The chip clears the
beacon queue after each beacon unless bits 3 and 4 of REG_MBID_NUM are
set, which rtl8xxxu never does. Clients then find the AP only by an
active scan.

Set the bits when an AP interface is added, as the vendor driver does
in its AP mode setup.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v6: KEEP_BCNQ_PORT0/1 for bits 3 and 4 (Ping-Ke)
    
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 6 ++++++
 drivers/net/wireless/realtek/rtl8xxxu/regs.h | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index a7a64823c775..54e8241255d4 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7004,6 +7004,12 @@ static int rtl8xxxu_add_interface(struct ieee80211_hw *hw,
 		rtl8xxxu_write16(priv, REG_TSFTR_SYN_OFFSET, 0x7fff); /* ~32ms */
 		rtl8xxxu_write8(priv, REG_DUAL_TSF_RST, DUAL_TSF_RESET_TSF0);
 
+		if (priv->rtl_chip == RTL8188E) {
+			val8 = rtl8xxxu_read8(priv, REG_MBID_NUM);
+			val8 |= KEEP_BCNQ_PORT0 | KEEP_BCNQ_PORT1;
+			rtl8xxxu_write8(priv, REG_MBID_NUM, val8);
+		}
+
 		/* enable BCN0 function */
 		rtl8xxxu_write8(priv, REG_BEACON_CTRL,
 				BEACON_DISABLE_TSF_UPDATE |
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/regs.h b/drivers/net/wireless/realtek/rtl8xxxu/regs.h
index 508f1b042b1f..80c61e568f73 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/regs.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/regs.h
@@ -695,6 +695,8 @@
 #define  BEACON_DISABLE_TSF_UPDATE	BIT(4)
 
 #define REG_MBID_NUM			0x0552
+#define  KEEP_BCNQ_PORT0		BIT(3)
+#define  KEEP_BCNQ_PORT1		BIT(4)
 #define REG_DUAL_TSF_RST		0x0553
 #define  DUAL_TSF_RESET_TSF0		BIT(0)
 #define  DUAL_TSF_RESET_TSF1		BIT(1)
-- 
2.56.0

