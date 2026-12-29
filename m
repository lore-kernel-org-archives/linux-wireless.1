Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516600;
	b=VOCuKBDPpLUygLPmQKu8FrMDHrG2vHCuz2IfloxBHktz2gQF7RLB+5SRycZJfnIZDG/7
	 y5EX4fazvW9O1C45OnjNxuSIrLu0WAHO9ytFW1AsVaLZ84hQWKqR5mjCSPBNNXY3qLcFE
	 5Cpwz4tR3FF4FP7QhdVDczIbYKOiUGBbNjItW0e+L830TTbkVqUd/WF0hU0PxJZdq9M6Y
	 5QaRh+rs1o1SG/EBuALTvXPH+Pqtr4bViBHZmaVCwBI3N1UimVSNNef0Wr40XEoDoSktT
	 5jacoJQ77JE4Q+7Noq1ZAZfg8TuuXthngZ5PYipZ4PsBdlIYBkVSwh1NiEcexXg2BqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=4NS0Q7g+nq33ERbplKUDLQMgR59U2n3JTJEff+QbO40=;
	b=Ge3T2GVMgO921AoiXpb+4AL0Yc0JgJdwYhqtGMHJasLAO0wazofXcJKtn9wXAai/UaP4
	 LtoZrIdI72LnvROHtMVNcmbpfoSuvw+9tspPDC1+tSfp5p43lL71UcppaGicBNkp4AgM5
	 ulBHH1x713skDSH/TKueNoscWchP4VeVmyCibNNB3dC300BSvj2HlMuamDUFj9fF1sjXy
	 A9UcnNqxxdTqtYq2v7e1yQipDI1zJYDPr4fT2xgvxEjOSc1s7jJl0ALvKde13E9YS9vjn
	 pzAvzDdi6RaSgChQYLp1C9OmSj4Qg6X4RmwuPzzvlWZ3Sx4wMW2oHTVdWq0CNodfmbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1miZouj;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F5D606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 03:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F5D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1miZouj
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2299722a12.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 19:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516600; x=1799121400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NS0Q7g+nq33ERbplKUDLQMgR59U2n3JTJEff+QbO40=;
        b=o1miZoujLAkN7A/YaF9fWMgBM+bopuaNAjPCmmiam1CIO2Ja+p2M+hVCqrC37rKBDb
         IlPrNlmXOxW+NDRDmYXll3lGyGplT/SyffeonXPL33BAsp70GGLpfN1ulfTAGWMxCI+j
         Y14KM7zLy/sf8vfdNYUZkC+KfymPhBwH9OWu2gkl+DcBJ9c2G28mgKLnXcxr/u22Ls8M
         BaNpy91rhlbdp/kY8U4OJZ7tSjQxULgRajgQeiUPuo723+EG8CIFcSQOGbuZVUSk/9Qv
         qp6fcyeTnOM/P9wZUFjkWAClAx8gZBr29s+A1nPXOUfiSvISHR2vlyrfhbW0luY9St4r
         rCiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516600; x=1799121400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NS0Q7g+nq33ERbplKUDLQMgR59U2n3JTJEff+QbO40=;
        b=hZC8MxxnkCETRdb2YKBGVqNnz6HlJmz1pZEdiWjfiE8MDkEleUfrjJlicRM8uhbXnE
         bh7eU560ao5DxPlMJpMs3ZPSEvu/R8kla2NM4/kdTI77xe9YoqDAJkMB7AYvYtXiY2WC
         gw8GbxO2YsljKmlth81hSw8nboxEcT8yT3ifCcOH1HlE4kebXKdcvxmXjlm2ikeskoy1
         8SFQ1UOHDW2iH2/WUVXLWga8jehj0nmtzBbQiNEcUQZdICEbqmM48owk3UIthweT42be
         azKiC8vE56VQgWl6h6siR1f8VfsktHGLqcy/rv46y6ylltR47aFAsGF6jk59RVlZaMcI
         qz7A==
X-Gm-Message-State: AB4q+uFmbHCJRJoeyEGYjhIwPofWcI8e4KDg+VF4Q2slZNDAwaqakBCG
	xaPZeol45fhW4HOC5Erh5pAEDzTC27w1dyRFMuz4nE+C+4bZiFhftZIA
X-Gm-Gg: AZFdTZcJRuqndHOnnzAZxtBOQ0MGkhb90X5KcsYQ4MtyLZcl73J6nNld+R4X0bGEGa+
	2rwsN5dONbbhgI4g1d+NK/rjEGCh8lwW2RmNl69Rnqen9CS7n3XrFeJTnd1VtQDpbO56kid7J1P
	SNsbJAGV+LXQySfdQzI2wFhI5nb1bfa9tHOxhRd/LCVgv5JyO0aiMa7eiUuU+9LFXhvk2+K1Pyu
	FWzwHg31gJ1kwfVYd+DdyuftqG+UV5p/XtwzZum+f7M5TRBogBJgjP/w1r+J0KH7/5vl+jZgIzl
	zxVKssjvvb2T+OOwPofRIhnYEg2VcC3NGp1Fn173Zs8jAwlEwh+p44j1psZqDPe2BlaCr74PPxj
	plXlgy7DXFFGKGUi3ejK2LINk+dK8s74sFNP+mTNYmFUx4kQKETwofVX7C0bLPb3917nF1fzgUl
	Z0/cZbKMV+LOKtCZ0jxej56s8GMsm38B7ijA3gGv0mmsgpt6RWocmTUNAqbxEA5fL8R6293u5L7
	taHWGtABRxMcGJRMSk213Jne4lz6Kv//X98v8PUnRyEdp9ckNV8TDenK2ykp2TOEAJ5Pdja06nH
	YoYHzrPq41kryyoKIZsyn1T8vro3MoOdOo/JWxkjihC5A5dS+pBsKhscjkngfPNwf8SBAPZIGOY
	ZF3PRRhOkCzS5Q1yIR/GUODWTnvQ55iTqZQHlc9rHWd8Kswrg7+osXKC1szxbp+09aFxVaL6oe2
	hAQGiD6QewJTeERUhkJHZZ
X-Received: by 2002:a05:6a20:7491:b0:3e2:3392:53f1 with SMTP id adf61e73a8af0-430dade047dmr20664327637.5.1798516599788;
        Mon, 28 Dec 2026 19:56:39 -0800 (PST)
Received: from [127.0.1.1] (125-227-154-99.hinet-ip.hinet.net. [125.227.154.99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4829396a12.22.2026.12.28.19.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:56:39 -0800 (PST)
From: LiangCheng Wang <zaq14760@gmail.com>
Date: Tue, 29 Dec 2026 11:56:30 +0800
Subject: [PATCH wireless-next 4/4] wifi: brcmfmac: use the BIP algorithm id
 for the IGTK on BCM43752
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-brcmfmac-p2p-43752-v1-4-3f5260229115@gmail.com>
References: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
In-Reply-To: <20261229-brcmfmac-p2p-43752-v1-0-3f5260229115@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>, 
 Angus Ainslie <angus@akkea.ca>, Kalle Valo <kvalo@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Hector Martin <marcan@marcan.st>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, LiangCheng Wang <zaq14760@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516589; l=2213;
 i=zaq14760@gmail.com; h=from:subject:message-id;
 bh=+E9jhojYgwNRH3vZZyLrY4Cdt0nTHhDTtMSCO4Pycj4=;
 b=cLvZGXGm+2zo5cODk1zwr2W3z211uck0vkVusuHu7DPtX3764k9Np27iizgjbuyXJ4hu2jK2E
 u2zZCmcMqL1Bq3TCN5XRh/ml+EwsjCPbqbj9N0Qz1CFkAGbn7p6wq/z
X-Developer-Key: i=zaq14760@gmail.com; a=ed25519;
 pk=5IaLhzvMqasgGPT47dsa8HEpfb0/Dv2BZC0TzSLj6E0=

The BCM43752 firmware rejects an IGTK installed as CRYPTO_ALGO_AES_CCM:

  send_key_to_dongle: wsec_key error (-52)

As a result, connections that require management frame protection fail,
both as station and as AP. Starting a P2P group owner fails as well when
wpa_supplicant enables management frame protection for the group.

On this chip, use the BIP algorithm id, like newer versions of the vendor
driver (bcmdhd) do.

Fixes: d2587c57ffd8 ("brcmfmac: add 43752 SDIO ids and initialization")
Signed-off-by: LiangCheng Wang <zaq14760@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 5 ++++-
 drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 28a94d94b6ca2410cd92183866c94fd4dd89f836..b633bfb3bdc3184e3dad2182f3126b675f9504c9 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -2872,7 +2872,10 @@ brcmf_cfg80211_add_key(struct wiphy *wiphy, struct wireless_dev *wdev,
 		brcmf_dbg(CONN, "WLAN_CIPHER_SUITE_TKIP\n");
 		break;
 	case WLAN_CIPHER_SUITE_AES_CMAC:
-		key->algo = CRYPTO_ALGO_AES_CCM;
+		if (drvr->bus_if->chip == BRCM_CC_43752_CHIP_ID)
+			key->algo = CRYPTO_ALGO_BIP;
+		else
+			key->algo = CRYPTO_ALGO_AES_CCM;
 		val = AES_ENABLED;
 		brcmf_dbg(CONN, "WLAN_CIPHER_SUITE_AES_CMAC\n");
 		break;
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h b/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h
index c465208c4331824a57fc6e69df340b46d66e603e..a00a37d11acdafb4ea62394cdfc89661037e3379 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcmu_wifi.h
@@ -200,6 +200,7 @@ static inline bool ac_bitmap_tst(u8 bitmap, int prec)
 #define CRYPTO_ALGO_AES_RESERVED1	5
 #define CRYPTO_ALGO_AES_RESERVED2	6
 #define CRYPTO_ALGO_NALG		7
+#define CRYPTO_ALGO_BIP			13
 
 /* wireless security bitvec */
 

-- 
2.34.1

