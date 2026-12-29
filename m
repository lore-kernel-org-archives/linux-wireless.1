Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570980;
	b=utTFUVVEdNN+ybUKGyy1WJ5kvX3dgwxKEdfGG6W4fi27mglBI2H6xM5RAzScNCjAwLmr
	 SEtLNtjNkMcINFU9ebfLLobPVAoQ4OXS3j67w+d78HIzewXJLkvsn6Ho/eJIt7P9j8ssL
	 0Stku6REQTmxZ5iMkTl75jgo0xAgtGhydxO6nqsF5Abw01QXy6Z+jijYOgepBhd6OdNe/
	 Lcf3nm4SBN0KJiSh198fVLsJMdx9ROQ6MAKHQPtM1qi/Sd/tY2J5OMUYb2KrvtZp0aAJJ
	 4JWcOkFfXVPnWezWC451AZ8XQuh3k8OD2CLf9n5w2ji6ATSEAfiV8MtGHdTOuA/DwhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2rFSCHRYDIwpxoughlbaDJeQif/EA4mA6tdl9prpbWU=;
	b=VHdVQ6Yfs3gI8q8W0n8pOBf9dKqkSfe9WU8B3EZX2/g+zBv7UNW8rdvYaCCceoQHELvD
	 gOcayqotkwHTrP/TVWKc1I3fhBP/7bJE+rK2SlaDl0nu/V+foE+dTEVp6qTOe1eOnrBrK
	 2wvUNwoDbJHK37s+ReU7aiVENdoePDC74eKHY7bOQYAFiN1WOsmhav/N2apFNtHw0Pkfx
	 VUkxZMmSeTLECPULra+oBu9cDugMFh033aAZEHZ5dtkbqlK/vCdGIBWrhxVDwc+3Ghdoj
	 t9boVyli50iNesjz4yJ7t+mtBLq7d6HeSg7MXUTSGplw9+0U3FJC/EGZLCKCHDZamvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db0eBAQa;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEB3606A335
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEB3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db0eBAQa
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so46852445e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570978; x=1799175778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2rFSCHRYDIwpxoughlbaDJeQif/EA4mA6tdl9prpbWU=;
        b=Db0eBAQai2Z9q16NlwFNw5hi183ywCSlfAf2+6W14wyyePguBVGYKNLP4uU6OAYqiF
         mObFMgb/BV4s3WCmYa7LcDkzIVlz/7a5BJRFnZMy4z5z4HPx7xaKHxNgIMGWjhC4jyMT
         CV84WWlb2tweXEXGqxgf1tHmxgjL08z5Cy0hycgz6ZsUbCiX9zgqE7AvH4krrxUhhRPG
         Wuoyu9Bg3Th5gMmBmfOb6CmDqrEKCgDkmZKnDL+8E9/bhgBV6fgA1ajdQ4J3oJE/gUrf
         hLsQohNSmuC328XMU3ORtnr2lxKykS3yYc3yMix6EQbbXQjqSBtGP5+Y+xtHIyXdoRsU
         a7Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570978; x=1799175778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2rFSCHRYDIwpxoughlbaDJeQif/EA4mA6tdl9prpbWU=;
        b=gVUQybU2rdPn4znTv+2qfdVSmC1/DbVoSqSl9vvpLai/70py2cbyahJPj0gFHoyYTL
         QV+WvaDN2Mo2bCSSoXY9tIB4yR597ipxvik+VRyEFzBEATE693GtU7IihEDp4Lz/OW8N
         K7RPZeFDxYnzFbpOZE48PzOHzcIf9rRSgAj62wFivQI5gVtg4NvIDHUEWdjlD5mtabtu
         col/fMi8JZn6w10Nj6g3eHv9pzCNMbcyREnsf9N1qP3Q0MAzphGJMcrJim0xtL25Y8wj
         Sf4jRuTJFTjwkyIOib8R7H+AhJdJ4xQEWBLl6NR/BJJjj81G6s7ALhAdz9N9pC+51mbL
         Em0w==
X-Forwarded-Encrypted: i=1; AL+hErEN7nt899NNBmT6EHfiLY+2CqjZgJtYZtr6Sce45qJkVvhDtyPUe3X1nex9NGTSbuBc26EBmmCz4ZNvse0EaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiaO9wnRmWZRAUmkDNKduhyAp6/ed0b6ikcZ7qlmD+OAPxOhuZ
	K83ph/PekXMRSvQZGS6DYjBsRurZsadjP9VZ26Us0a+3OqlcJ9fMcohh
X-Gm-Gg: AZFdTZdLVRrsdfPUBEMlgaNlZAowZsmqgg+u7tAluZVW/YYNnVihyUghTmhUiH3GgpG
	NktbvVwy4BLw4VSdBfarvcr0pdP6wZseHssbLMry3y64PiHwwFXj1tZhyErFqYc+QvOmUeDjug8
	7PQdT7JvQKDfTFAW5QCB1q2AX5aFYwKvaaQSaSN9+bW4vYKIKjCDOAxbL2fB0JdRnMKhp7UMZbA
	maKxBJjsEpXhex05DGhIhGQjyEAl/dfmIYI/TiUDjO0/Wyut466fHIHRYK6SbnhzTYiue+sVZBZ
	rCB6BWlgpaVqUtw5HX2yu2YPfLqCJJYpfJJG2c+xWyXr6V8ZCX6i2baPzIxyfegb6IzjWWroDzs
	JLAmUfWMafTMcAXLPSPXgFuBdwMZdfm5E1wyAyQGGiJOT4e6Q+/GehzvSDTAqYiRe35m5b6uMf3
	UrsH4olnQwPZNPQsmINAsFH1Y1xj7LqY3BI/19wptft2DmYX+PWnscRYjwt/A/R0W39fyhsl3dL
	8oLKqZAX+xMYlZ46sQgJM6RSjwb58hpOs6H4/EI1zFH6+Lk6qbPcbB8b36IoE7C8laByiNXnoEL
	Uo/WKtskRSLzzV1jFHhMzjW8aRF1DuMII42Yu8sZfV6aug/DUsh7dNCs
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdcf8b5cbemr392909095e9.16.1798570977988;
        Tue, 29 Dec 2026 11:02:57 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:57 -0800 (PST)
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
	Alan Almeida <alan241093@gmail.com>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v7 07/10] wifi: rtl8xxxu: keep the 8188e beacon in the queue
Date: Tue, 29 Dec 2026 20:02:47 +0100
Message-ID: <20261229190250.3651374-8-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229190250.3651374-1-mehmet.fide@gmail.com>
References: <20261229190250.3651374-1-mehmet.fide@gmail.com>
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
    v7: rtl8xxxu_write8_set() (Ping-Ke); the Tested-by tags of v6 are not
    carried, as the code changed
    
    v6: KEEP_BCNQ_PORT0/1 for bits 3 and 4 (Ping-Ke)
    
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/core.c | 4 ++++
 drivers/net/wireless/realtek/rtl8xxxu/regs.h | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 69d1a35aa762..1cde44ece1a2 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -7004,6 +7004,10 @@ static int rtl8xxxu_add_interface(struct ieee80211_hw *hw,
 		rtl8xxxu_write16(priv, REG_TSFTR_SYN_OFFSET, 0x7fff); /* ~32ms */
 		rtl8xxxu_write8(priv, REG_DUAL_TSF_RST, DUAL_TSF_RESET_TSF0);
 
+		if (priv->rtl_chip == RTL8188E)
+			rtl8xxxu_write8_set(priv, REG_MBID_NUM,
+					    KEEP_BCNQ_PORT0 | KEEP_BCNQ_PORT1);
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

