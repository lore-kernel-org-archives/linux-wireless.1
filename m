Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953853;
	b=d/+Rcu3e7gB8aHuCgLdxlIv28GdfLt/Q5/GkO7NU0Jw0YZ5kqrEiZ/IgBmAf36pgg94R
	 6Doy8gT/zIy/wnmAYRvrAROylOV6sDRfei9cwVfa8K5nI83/lijqRO0GdlaxZhtEFpAVD
	 zJPtBC80bg6wRMgi+RKNnC9+6IWkOG5sz3LbvS8p2MGiKum6fV7l14J67mokrNuIZvegj
	 IMxDgnnD4yv7eCjkVNN1Kwz7xcISjNc96DVJxnaXn3+Yc8yTH3C83tNKCBMJ4mdkXpUCl
	 IZ7XNiAiJoAPrSEksArrfGm9i1HaB8LtYktX0IB+80zaZxTtLG4+1vQXrJSNsMRmg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=POgu7YLwIBV+yc94xotMy5eEYvzso/h0prABDkPrElM=;
	b=PTlhjRTqVNTgAGwaWiA4AM0qtRZadIrCJke5tLa0xnym+K27ui6otYCvZBPNILQ5Q5lA
	 nFppxU8jZ8bfWC2yAFNCMqjyJh17Mtq8IDkvkOaXdJDtwrU7GKTwlLidWD6SpabEt1aeb
	 7h3eUF8vw9H6AtZgQyr3UyrRMYdMS3OVxKD7zDpL1JrGxrZiTkl5y6u6V+PvkdZIIdwoo
	 VuUL4DVoMlMfIObtzM1Yg/DdNjAAXve4CpjE81BaBekN+Nr6CM8Vcj4Fo+v+8bHqCGOK+
	 cfSTaqX4praj4iMh/z5cjnEiSrCTKtZc8Cikkn5fo5umemBpYbQewxf31kHN3jgVbng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrCEZbJA;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8549B606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8549B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SrCEZbJA
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so574678eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953853; x=1797558653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POgu7YLwIBV+yc94xotMy5eEYvzso/h0prABDkPrElM=;
        b=SrCEZbJAd4F9SummgqY8/+uHLFr8lYQbDhBTgBR6K2Y1jaTuRuQZU0XJ1/Gqp8Br8v
         Z0C5bYQj5zEn9D6ld4ehDE+1lgjlo509HQNRxYtRzozakiY5/wrVV4QLYqSozYGC/0p1
         dBiU57MvPn5po/HPN0z5Vy2kui8UMTmIP8p6DK8BsvXR7p/lm/GO2zA1swwdfgbj6nDr
         V1WbCdjdgPln4kwwtGq/9qn1S080BUygglWO2AkeLbS8UXY6ggj6TpnP6Mwn60jB+MPF
         NRkXRYIw3jvfz7u6DyTUcqZpCswdEzc3nyQ5Lb7lD3BzoRDblJKQk0eTsIqIGTqHCW4s
         kzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953853; x=1797558653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POgu7YLwIBV+yc94xotMy5eEYvzso/h0prABDkPrElM=;
        b=gd57wAd7RY1oe7RqoE9eAM7Xivg+3owt5khEeFiUO1KKUAbcpyWjC8/kta22efZika
         Ybkecsjc1AysG1ZFzD1MGGaUpR2vOx2G5Thr9HPu9PqqNeMTgq8+VsEOwHQhf18Bpcv8
         7+BpZ4zSX/scRDsorXPZDKeyRX1UA2rZtqQBmjBViC9klD4yiYdbvkV2lAmMgDi5phzl
         YrHMTCSE8E0Ub9Pog7GWGHVM7DoZ5NUqqlE2B8QvCYpAh3o7uvh09WS59zqr0dSAZzvV
         W2SFIWzhhyrBNoaQSdBmtv9OlroUQJMEeWEgmNFZx91vEqv/C05YXfLGnkhVmoBydnew
         AYJQ==
X-Forwarded-Encrypted: i=1; AL+hErHqmow4cC4smBL7B54tCDQyrNQMylHl/l3BfR2gRwCNmXtVED8URw6j3WECblvxYFChrW8WPEpliLA9OD7SXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUc5QJRBsKOtI5gchHskn6WBiPlTOV/KMoFJyaHh4aSVUZ8cWY
	sCDClRgGzOhgouGejeNMpUnarstMXvldL2Rv58o0xd2qi5wa7zfPmH9+
X-Gm-Gg: AZFdTZeOGle5QKAzg0KgovJ+okVDNvNFkcsEEOYvzhJyRIVXXvFX3rUX3VL1/u5crix
	m1yNP1D5rSlZkR0CyC3npeSMZnREzHgqSZhIkibeDY4qhJEew+0VTyBUcmakW5XFBdMMnzdAPkM
	NF7Ttra5oJmXaqLMQUcV4hPuiak/PmfAwevQLJHhaS2w6IMt1EHQuJQmW29AUCAZ/t3nMlTlWy4
	7zwBTp+ZXJe5b0R5K09NqYP7EqdGfVNSIEKK8+LsuLOQZGoNdfV/kqWZ+sF82Q4P0sp5mP0qnOM
	63awRLxAR1VWzaaNoltNjs9uLkBzM6Wa+P1PumInGGJ0KdBZqm/1ix9PhtkpZLZu7cC1wxMN9zu
	MARxz7TeeRUBTjB1zDMSbSo3H3CZ4Evsf7PQXv1z2UVlxZlIvbOsIqodIbsXQE0nEQq5puOW3bh
	6EiQJITCghU3kM6i4Pz+xI+4pxHqAfjszZo/3H/81Ab7Fn1cF44GEI7KfVSPtf1aaBJPGzF9onf
	IQbJc8bQjl8xq81faDlzzdMlz28yvQ7oxXU7Orrr6GfViKW8KZONjRlRbv4+5mNwYVc0JinmQvO
	+iKsSp3zyiEU5m9hx7frhCykcvLD1oxiwsazvi7evL3DvqhmirEdqO14cQ==
X-Received: by 2002:a05:7300:b905:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-389e35f239cmr1101652eec.7.1796953852699;
        Thu, 10 Dec 2026 17:50:52 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:52 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 2/3] wifi: mt76: mt7996: fix EHT 320 MHz sounding dimension bit packing
Date: Thu, 10 Dec 2026 17:50:41 -0800
Message-ID: <20261211015042.2960411-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015042.2960411-1-yyh94306@gmail.com>
References: <20261211015042.2960411-1-yyh94306@gmail.com>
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

In IEEE 802.11be EHT PHY capabilities, the 3-bit Number of Sounding
Dimensions (320 MHz) field is split across CAP2 bits 7:6 (low two bits,
IEEE80211_EHT_PHY_CAP2_SOUNDING_DIM_320MHZ_MASK) and CAP3 bit 0 (bit 2,
IEEE80211_EHT_PHY_CAP3_SOUNDING_DIM_320MHZ_MASK).

Four sounding dimensions encode as 3 and fit in the two CAP2 bits, but
five sounding dimensions (reachable when EEPROM parsing reports five
chains) encode as 4 and require CAP3 bit 0. mt7996_init_eht_caps() never
populated CAP3 bit 0 (and overwrote phy_cap_info[3] unconditionally),
while mt7996_mcu_sta_bfer_eht() shifted the CAP3 bit left by 1 instead
of 2 when reconstructing snd_dim.

OR the high bit into phy_cap_info[3] after initializing phy_cap_info[3]
on 6 GHz and reconstruct snd_dim with `(CAP3 << 2)`.

Fixes: ba01944adee9 ("wifi: mt76: mt7996: add EHT beamforming support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...s/net/wireless/mediatek/mt76/mt7996/init.c | 4 ++++
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 9632cebd..1f6d6316 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1678,6 +1678,10 @@ mt7996_init_eht_caps(struct mt7996_phy *phy, enum nl80211_band band,
 		IEEE80211_EHT_PHY_CAP3_NG_16_MU_FEEDBACK |
 		IEEE80211_EHT_PHY_CAP3_CODEBOOK_4_2_SU_FDBK |
 		IEEE80211_EHT_PHY_CAP3_CODEBOOK_7_5_MU_FDBK;
+	if (band == NL80211_BAND_6GHZ)
+		eht_cap_elem->phy_cap_info[3] |=
+			u8_encode_bits((sts - 1) >> 2,
+				       IEEE80211_EHT_PHY_CAP3_SOUNDING_DIM_320MHZ_MASK);
 
 	eht_cap_elem->phy_cap_info[4] =
 		IEEE80211_EHT_PHY_CAP4_EHT_MU_PPDU_4_EHT_LTF_08_GI |
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index cb556aab..387eb32c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -2245,9 +2245,9 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 		if (link_sta->bandwidth != IEEE80211_STA_RX_BW_320)
 			break;
 
-		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_320MHZ_MASK, ve->phy_cap_info[2]) +
+		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_320MHZ_MASK, ve->phy_cap_info[2]) |
 			  (EHT_PHY(CAP3_SOUNDING_DIM_320MHZ_MASK,
-				   ve->phy_cap_info[3]) << 1);
+				   ve->phy_cap_info[3]) << 2);
 		sts = EHT_PHY(CAP1_BEAMFORMEE_SS_320MHZ_MASK, pe->phy_cap_info[1]);
 		nss_mcs = u8_get_bits(eht_nss->bw._320.rx_tx_mcs9_max_nss,
 				      IEEE80211_EHT_MCS_NSS_RX);
-- 
2.43.0

