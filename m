Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953851;
	b=vYvdpd/UrzwmjNNwR6r4/DBZHmJIRtJDK3xWjER1Y+ropKJm4E6ui169ekpiWLppi0/X
	 WCUPcWAa0Og37trl7uCJgtZcdf7zvIeQFJB+kaVSJHTq8BJDM62cw1lHxG7qaq7C9bhMQ
	 MNLh5pk4mIYqbu+C9loqcxKRcM/p7QxmVfXrbdEqcflDIq+CzkEPusl/P9C+Wk/aro/jz
	 hGcREdNyDXq9rOTLY8VqzcX8BHvSmeCCegDqbo/+5LrkYFcl9oGI4rHpSVixC6HBNA9qw
	 ufOPP/I/taNbJj1n12QMawg16AoPJVOBcEeLsYqA/AumpdLI/49dSDqvAOGnpRidQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WhupaOzmyeR+gpHq6laaydS3VW0d4TyYQzpc+e1SOmg=;
	b=JinGl4YI/3sUl3Qr4bUOycuLJG/G2/1PJ0wKFDMG5GY4e9sZ04CVVA5Nay8Cw66Vo983
	 irmoaF8Cnq9hXrkxYdH66Aym04+RtJZyztzYlvx2UnU2q6QmqrCFFOhmrjTUrTxGH6NEW
	 HZK6gIE8GB/CgNwP7QjQ/P3fMh4TAbf48kHFesPlmMof3W9aFT9PjgJVVM5p1fXXszkNW
	 v4mwDYQJFKkprOD4DFdHzfdFEvFAKeu+Z6nG1E3lYPgQqhWllVgmlmn6lPbZNRzQ8gRWM
	 G7K7opSzAc233ssI3z5S5LYXRJdQcT1oPMBD03tfl//hi0JsSJqx3W9kXDgtGaWclHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD3HMwqm;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CFF606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD3HMwqm
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387609bc451so167125eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953850; x=1797558650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhupaOzmyeR+gpHq6laaydS3VW0d4TyYQzpc+e1SOmg=;
        b=KD3HMwqmrKyAQ2gsPw6PuQiD7IAPotFZShV9jxjhq3++mVgJ24lOqYwF4+JfXSQugS
         rEhosZumh+djajpnMjkcACr0jmKgUD3VC9jpJbVimTGf07W67bYNF+PSmY8neCf5ROV4
         lZqfbr0eDx+/lj+S+qZasGHHgXiWBjk18TdnM0n0rREKyyNfqnW0B3A1/fshP9w2ZjHO
         wNqQVdxhDr5tl8ishBuMpJ0QTS89juyjaL7JcX2DqF1AOAqLcjsyrYzNWZwSC5kBJMsD
         PmCIoGkA/t1Ni+i2Jin18Vo3PH88U/jbYZ+MQ3UogpckrscSFMZPktyLO4qsU6RRBZCW
         PT6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953850; x=1797558650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhupaOzmyeR+gpHq6laaydS3VW0d4TyYQzpc+e1SOmg=;
        b=24V9dJ0VffF2dVc2qJYQNW3ahhcHpG3LoJjoXzvdPvsZHUVgoTrb86oIOa8Z+FIprj
         OH0F/oumJQamordMefRhnqSHpt5RQ1SOe//AwrEKZ2u2ljRO82dXpIr8/O3l0PgP2Hyz
         FYDXM6QPoJedMiqkzoYTZgnxXxcOnP6GN0SvqWJDqPYVTUCrilyOjXE/DjL1WcrQyZ08
         ax+QxfznhghBYu6znDIlcI9c57ToXq/koGVWzFPQiiigK6S9SG3X9wzMiJ9emH/ZsGnk
         e5Uz6luU6Y2e8FLuIh5qfhQIxbd4lkbim0XIlt7kxnZAjWz4vS83C3hDlxJbsRHvl2ky
         6hjQ==
X-Forwarded-Encrypted: i=1; AL+hErEpZPQgji1BuWZrfcfZpr7sv55xLwDwSTYHt3ijQ1jtfYO8ZPegYnve2tdRpa4jgsYDCE7RnxZTAI0F1r8mXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwDCEIQ5kcANTHXqwPtPjcapTLV43iayDIiCuIxpdRLEFxCdPz
	DpQ/vlJXOdEuuYgiA0MlKxODoYpbjX5sutuDe0JYZNfosl8rVD2ja/VU
X-Gm-Gg: AZFdTZfIMxsXmQjFm7Y0eGG9JDBMLT0ukL5nSarR9C7OwL7NuUSXGvfaszqe4oSXP6a
	hOvmyliHwVLXCbSt7oXSJOqpX4sW0S+15nfnmh5LxZHr88vIy0uJ2BFqRfqUpK9zvElQmZKahJt
	P2v7zB/0PGwmhytPzR6fBjCQ62laB5PWb43V7jVyP/NfICaY4nQjEzq1wlwLSsSIsC02iA6H1yN
	tMWVKird2ULGGlLbv+PcAXoZNYCP+MaI+WaVan+4lRu/u7AJ17x+vbXPQjOnWbq0yfz1NxGawgs
	soFij22rBY1qCWVorBh6Jw80wp1MROy5u/WRPzf6UibdksjoQ0qp59cRiVtDv1Ff2mAO8AxWVdk
	Vfj5ae5+JYAbwqjJ12ze1n/JHYsahnAqtoteEDn/Bd+a/RQcchbtecKgEtwDf8gdazVsJVBMzsR
	f0n4u98EWA38XEd1GLqF2ZkDEbv4fPv/oUPV77LhJLmqCniPR+HVLRobgqhdUZvH5hae8W9k2w0
	7Xpum61RYJQ8dP0lRD/L7pONzJZEIQUaxI22GL2jTtMrE192RO3CAGj8HBP+yrp8WDpbVMCQ+MD
	XQGp8Ra1jBbLeLhybRLeeGOaqBJ7blzrZHmU
X-Received: by 2002:a05:7300:dc08:b0:383:9f52:e54d with SMTP id 5a478bee46e88-389e7e19643mr109220eec.8.1796953850137;
        Thu, 10 Dec 2026 17:50:50 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:49 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 1/3] wifi: mt76: mt7996: fill 160 MHz BF fallback for EHT 320
Date: Thu, 10 Dec 2026 17:50:40 -0800
Message-ID: <20261211015042.2960411-2-yyh94306@gmail.com>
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

From: Jihong Min <hurryman2212@gmail.com>

mt7996_mcu_sta_bfer_eht() packs EHT >80 MHz beamforming row/column
information into separate 160 MHz and 320 MHz nibbles. For 320 MHz
stations, share the 160 MHz nibble calculation from the 160 MHz case
before OR-ing in the existing 320 MHz values.

This gives firmware a valid beamforming matrix fallback when feedback or
sounding bandwidth contracts from 320 MHz to 160 MHz during traffic. On
W1700K2 EHT320 diagnostics, both nibbles stay populated instead of leaving
the lower fallback nibble zero for QCNCM865 clients.

Fixes: ba01944adee9 ("wifi: mt76: mt7996: add EHT beamforming support")
Signed-off-by: Jihong Min <hurryman2212@gmail.com>
[Yanghan Ye: share the 160 MHz calculation with the 160 MHz case]
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107db..cb556aab 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -2232,6 +2232,7 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 		return;
 
 	switch (link_sta->bandwidth) {
+	case IEEE80211_STA_RX_BW_320:
 	case IEEE80211_STA_RX_BW_160:
 		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_160MHZ_MASK, ve->phy_cap_info[2]);
 		sts = EHT_PHY(CAP1_BEAMFORMEE_SS_160MHZ_MASK, pe->phy_cap_info[1]);
@@ -2241,8 +2242,9 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 
 		bf->nrow_gt_bw80 = min_t(u8, snd_dim, sts);
 		bf->ncol_gt_bw80 = nss_mcs;
-		break;
-	case IEEE80211_STA_RX_BW_320:
+		if (link_sta->bandwidth != IEEE80211_STA_RX_BW_320)
+			break;
+
 		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_320MHZ_MASK, ve->phy_cap_info[2]) +
 			  (EHT_PHY(CAP3_SOUNDING_DIM_320MHZ_MASK,
 				   ve->phy_cap_info[3]) << 1);
@@ -2251,8 +2253,8 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 				      IEEE80211_EHT_MCS_NSS_RX);
 		nss_mcs = nss_mcs ? nss_mcs - 1 : 0;
 
-		bf->nrow_gt_bw80 = min_t(u8, snd_dim, sts) << 4;
-		bf->ncol_gt_bw80 = nss_mcs << 4;
+		bf->nrow_gt_bw80 |= min_t(u8, snd_dim, sts) << 4;
+		bf->ncol_gt_bw80 |= nss_mcs << 4;
 		break;
 	default:
 		break;
-- 
2.43.0

