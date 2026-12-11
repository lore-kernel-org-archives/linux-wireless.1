Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953856;
	b=E+fgGJdW7zETkVdOTd34KO8VVdMlp5mzpZ/hCBS30HWHYpuja5LXnuJNXBWGrJ8E0SS+
	 6zID7L6FgBbp+Y7vBF2K9PoMSlxIhYlI8pxyCzMz66xJPt0yai/OvXOALCnshG6H5GtnQ
	 EI9w/BWm0VXizWaQu31PDtmZrfnjMCBJsGHmRhBSer4UE593z9v6YGvELRe2hGQj04m+W
	 hAQ5DKD6mscQT4A47a/xhYGSbbwQHOo3lopAgchtDwBCnhOhn43Y6ch8PpnwZOIXJswMM
	 mLMgU9rfM+i2sQDVeYxMqpMMswQWVb2D5OOFFo/A1gYSrO9Zn1QzksHVHsFqxTiRfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=76Dh1oXw/o8W2i4VzTa/LUpfR9knP/AJcpVaRcTQM8A=;
	b=EkpS/drSFiA2Y9/kIkNp5ullKBAvl+m+wN9OnCgtoDlG/rx5U3NUgbUUpf5NHJ+DAnEP
	 lsAwrtK7BJvYCMPBzRyR4liEOD4NHXLXvqf1/t9PiPXyT2Lv2npthBBSCq7f2CP8Xgx3Q
	 AzjTLrtMWx8K3SPwF9FNmHSiPVGX3gaeok2+AZHOb5KmqlyQwTLAwFl8f45Y7O0EXe52F
	 5Qx312/oqxgxqtYG8xaWoHSDKm1zn8eHqf2FWOWVSU1SYjNDUi4cMVavtiU6tMTf5UZaK
	 9QzQU7N9QT93pqoEETexZGy5K2wgO3AhRkcPaUbDM4KH37GAxDmrIQ4OeSehXvTAqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2CM6ybW;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D072606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D072606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2CM6ybW
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso255037c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953855; x=1797558655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76Dh1oXw/o8W2i4VzTa/LUpfR9knP/AJcpVaRcTQM8A=;
        b=R2CM6ybWijppwMGCiAdTZHtAYaKY16ngtVNW+aGLce+miufbv02fmDRQrAxYjw7ZUF
         W36OlHZhQLeJHCWs9P3wOSl4BO526iB65yBZdbpY53GlXC3wdPuZA6D/K7EheBOpI/Fk
         bUR3G7oVS/kfzAQVAi61hF1UxDOYDNEgtS6giWNwugT+6cvqPvRehhWb4IbGr1oFrfx0
         zigLuWJa+U0kmdeFoiQyU+4T21L8VYQP5hXwqChd0E2v5Tfrp9e4W2opoKsROolxAuEc
         TvT2vdvXsw3v8HB1dtiALSQIJRgXwd6zWM9v3WiWlxNygeLAXwdizr7zZxJUlLPVMK+o
         wYMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953855; x=1797558655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=76Dh1oXw/o8W2i4VzTa/LUpfR9knP/AJcpVaRcTQM8A=;
        b=DAuxa3mQ7yqEGsLsYTHNn/V+wm/Ogk2gAoHfev8LPBg6DDQ+jFG2GH2KC983HusBW3
         GdQ7/RrzwdHMrvc/Kpq5TVSl/jVq0e6OLL8FFEFHEc5tS1gNk9mSoUMw2+kb7eORAl3+
         UaJVHHEXZqr+eHPDRlLgLEVdfi7F9Jtpr8O3H7x6WfIleUm+CHoXJ8/o66zHQWBdIPv9
         MT0uQwrR9OPeg+iO9+xvu1wuNr+BxttbPtHMh4KOjs136c4D/nbXjh5D/3mbv3Pj6iSf
         pxSO0wscnv9Pr5tOOmCwXS/TbmGPWYiSMiQynKoF8+P4uOJ3WOhU7UvtMQO0oRN9GaXH
         CjmQ==
X-Forwarded-Encrypted: i=1; AL+hErFr/pmmbf9RBG0kkUC+ZhW24J1RGffMytyWB+Im9ZMUqD8JF7n4j0o74m7qgK6HMxVlOCjZ4A2uYa+d81/atA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsWZpmuE10rKdqy3xazQJvGghtYbVssJpNGjSkRPnS6WBXWe4F
	bchdVwyJ38y0pJa74E6zJV/3gpfkBlIZTi9hDM9ReL3NGNkJZ8wblJ4OIEC2pg==
X-Gm-Gg: AZFdTZfIOveKCayV76JUNXiHoPhzOXTJG7vAkZqWkD9AltZNqFf8xTqutYbpNG9I/1K
	ro5Q+KQxU5055ucvT9d2N/VqxFDAhGwCwx3rMd1+X5ghi8BKAyeOcpg2LCISI4IzsXQWAWrLcc1
	juSJQdtMStfjQebJQh3SjRMXswJ69Ifjy9p/NtrIPZDwtfBaUYZ+NBFxPVXhZKE+xZAMJeYsOiw
	scV4Kr+qY/D7zr6wQwnohMxnSCXd6QIeHuBUQ+qU35EgJUtBQpSEq4lYpvv9+DM8HW2Lxatj64M
	sUvwwSV0uj5WzO0laCQ9DURmU8CDM3cQm8ihK5xxLGFB2QKsQeaqZt4BEN1/akvBhT46Fv1hUkO
	PmQNYLEiHAuCqzrphZzeXD2PEp1B2gmzult7TG6sz+mnXYwBo4yz+cL5CxAAYQls4SAOCwT5mKf
	MOB8Kbt8zhutcbH9TNhTf/4D8k9kb93fEBg5aLtneq1rZPqAkvdHtYu3RT+dzYEnbtTnLPj34Qf
	Gu+KS8uqrqYKj8VqTCHEyCKjCbUO8VlQPtakFlAlbKGnFoApeJUumKqMqee8m6cwLjMLo/ZjPyU
	K1suKmKRrqmgRAEU0fpa+m6AG78Sh2tJeFyA
X-Received: by 2002:a05:7301:3c0b:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-389e361fa2emr1014617eec.20.1796953855272;
        Thu, 10 Dec 2026 17:50:55 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:55 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 3/3] wifi: mt76: mt7996: clamp >80 MHz EHT BF ncol to nrow
Date: Thu, 10 Dec 2026 17:50:42 -0800
Message-ID: <20261211015042.2960411-4-yyh94306@gmail.com>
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

In mt7996_mcu_sta_bfer_eht(), bf->ncol_gt_bw80 is populated directly
from the peer's EHT MCS/NSS map without bounding it by bf->nrow_gt_bw80.
When a peer advertises more RX streams than supported beamformee STS or
local sounding dimensions (for example on a 2x2 beamformer talking to a
4-stream peer, or asymmetric 160/320 MHz STS), ncol can exceed nrow and
request an invalid sounding matrix.

Clamp each >80 MHz bandwidth's ncol nibble to its corresponding nrow
before shifting into place.

Fixes: ba01944adee9 ("wifi: mt76: mt7996: add EHT beamforming support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 387eb32c..fb584a5f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -2233,15 +2233,18 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 
 	switch (link_sta->bandwidth) {
 	case IEEE80211_STA_RX_BW_320:
-	case IEEE80211_STA_RX_BW_160:
+	case IEEE80211_STA_RX_BW_160: {
+		u8 nrow;
+
 		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_160MHZ_MASK, ve->phy_cap_info[2]);
 		sts = EHT_PHY(CAP1_BEAMFORMEE_SS_160MHZ_MASK, pe->phy_cap_info[1]);
 		nss_mcs = u8_get_bits(eht_nss->bw._160.rx_tx_mcs9_max_nss,
 				      IEEE80211_EHT_MCS_NSS_RX);
 		nss_mcs = nss_mcs ? nss_mcs - 1 : 0;
 
-		bf->nrow_gt_bw80 = min_t(u8, snd_dim, sts);
-		bf->ncol_gt_bw80 = nss_mcs;
+		nrow = min_t(u8, snd_dim, sts);
+		bf->nrow_gt_bw80 = nrow;
+		bf->ncol_gt_bw80 = min_t(u8, nss_mcs, nrow);
 		if (link_sta->bandwidth != IEEE80211_STA_RX_BW_320)
 			break;
 
@@ -2253,9 +2256,11 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 				      IEEE80211_EHT_MCS_NSS_RX);
 		nss_mcs = nss_mcs ? nss_mcs - 1 : 0;
 
-		bf->nrow_gt_bw80 |= min_t(u8, snd_dim, sts) << 4;
-		bf->ncol_gt_bw80 |= nss_mcs << 4;
+		nrow = min_t(u8, snd_dim, sts);
+		bf->nrow_gt_bw80 |= nrow << 4;
+		bf->ncol_gt_bw80 |= min_t(u8, nss_mcs, nrow) << 4;
 		break;
+	}
 	default:
 		break;
 	}
-- 
2.43.0

