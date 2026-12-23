Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043460;
	b=1n+BsVUilZ6EZBSlyBRq+ZVrB/cwJ3P9s/VMM1IMiA+CiRiI5Oilr7EKS59sYy6bQfCS
	 yXqHvus95h0voaX7rpJc1JxN9amUvM6Lpg8pUN1MCZeJztGkHiUDoAkfnwVoCdO1N732B
	 e0MppUQUrqAADSJjBGRYdx5Iv/BEOGoNvof4kyh2jkeGFzozkXRZSNw5vBdSnMOegLjqI
	 mzTY1I+Vjm2rDeWMDMFIFJGIq8xs9C7JH4s/F4KDgsG2vQUJFnwu6Hc+V2hLrW0brRrBz
	 e0kDZ10cMOP0r7KpUOs6UZGBot3PL7mFVvwmVxrO/v1gY0mPhPHSTLhhTUgdZBAH8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
	b=bUl7e0dtTiY31BGgyQxQvnvLNAdTO7QXEJw0uwzKJJSlFHSVl1NmyInpgPFPDuZeox4V
	 NU3ZOJZ7E/lgXqaj2Iv62dubF2AX2nJNUkJwycJwT9X+C51fJ7QiifBntuoiSs8Oo4eEU
	 afDtwtk8UfdXdB+Tbuzpt3w3YOYo0198XTIA05aqDAybsvMGamZuQdzx0VNYzw6rBcOZn
	 kdq0freaRqf3wCc5Lzq7oJ+3aT2hbFIQ2tP35s5qA7Ko5ZBKrmQNyZ5OGXBmMRX1pFA7b
	 YI0w1ffnI1rS3XLmdoj+oayRIkl9nzuIrBEJEt1gZGILbkQlo2kR/c2d0Xmvb7pGeCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvXtr8sP;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30F2606A334
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 16:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30F2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvXtr8sP
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-702fd86d674so1996202eaf.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043459; x=1798648259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=XvXtr8sPEWPQw4KBduBn0ooM+/WqLgBflaiV8og9r4g8eoiaARhxRmbJfymZvNfOxp
         IHx/VKeaIAd7ym7JbSq64sY6lyPKAP8iv73rUUNAC+Tz2NVpWoYF04cI2iEkzFAqTQ6q
         /9IcIi5BgcvAByRngVLCuiyjt3ZaZtt8vPi3bEkD+aiBz1IeW9WWHonkKs1vjHTFANKq
         zGLHG8tNQx2GqpSDJ77EBvklnZwWHbztlScf6KXSkr6WxMogirQNE2JOuRThAXvo7g7p
         S/byVE99SmEVVRbcYzpFH62wlcFVbdA1XHCqLkRo6zbfMB7cXMf2j6TN+Zzig/CIefzd
         jERw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043459; x=1798648259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F3k0dAPwKX1YDZA8PYHKAdrxiyUVl6sa2ZCUSQbGb44=;
        b=nlV74LWyeQCHiGCe8IVQ8xkwPYTx3Jiyi2v8W+GBr9VciEjzhv+1k67l1d97UGYgOg
         2Hzad/IqzFkYO+AktdKh9mlZL0SD0aWnB9PNKpB5CbqV9d48eb6kirxEH/M58zWY4Jlj
         fTU7SnmJIuHoFCCCmgr3Zf1vNIEFlLNdd5ovNXGJGkY5YLnKGq4wI1zbrkzz3q3/O9J7
         ItHteT4Migkz3WduMrYXeCjyEjYUKjh60GmlHvRG/U4+wCiCQyzb6DmTIhKZT8uC6hHm
         Lbuh5mP2ieJCL4YLCaqnLEM2i9YhtOdV6IoZf6QnU2qf791mWBTf/3F7G3PL+GbHJNP3
         8mrQ==
X-Forwarded-Encrypted: i=1; AL+hErE5VlM4O0I7YkZTTMBwBFMocLQaZ2tS6KQNGIVz8JdLotkrbZHF7n3TOqeankUb7j8HIuFPKiX60A0XqpbA4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzLVM5NnGXAx2rf2hB1nTp+4tkV4u6OMGu7Ae1QW4R0viIokQ7
	9EO3q90nPGxHG0wflsTv3mt+nwHss3CEcCvYy9hh/Sh0DZoZmvCx9wrE
X-Gm-Gg: AZFdTZfZXNsVKaYb/Kb0US6lXmeCEf3I3zHDB5S0IAKUL6/Yr/pbg9++Fro/4BOvhQ+
	y0++mD/hQ0HB0x3T/+rac/5wkrjnVHGSefZ4Ku386AAX4xVs/K/zGP70zYtywv6c5ANzkZeRtgG
	y1/lRHlsysmGznMD5L3axfcjSYqSH9fxf7GVcBakk3Y3rUUm5gy3+Z9vYNJ9rnpE1oS8Evz81qZ
	/HiOvnxGpcNTOdPm+0wS69PGCMNLFavMUaO7lmRxeQRvq1cBTBPo/is4kGhaABpQvVwOVqMevuV
	g5RC/oeYZEEMc4dRz28qsv2fazZH4u/stElrxqeKMyowctNPKIrMSruEC4dHZo2Y83Ye4747HCE
	ov3hqXJF5m3HYvD9fbCot1ppYYA/U2O4OLALoXLhbORcJVVdpXdUb7CIyqop6GkmG1LEnZTUVNY
	fjz8VC+/z6gW+G4pWJXOepF9W2r0GsMopzXvcoyG2qTENe6AaN7W58qB2TPJAVdHoVUroVk4Ld/
	4Vg4vN+wB1A83VG+2fMncO5iQxPWcjODrQnHKQJVn92G2yzg8J9aczWdnTFz5YrUf/SbGFgiDpK
	i1RKBRWos5Zjv8aENdVEAuxqw0ir8eJG/t3Y79j3f54F6rZ/w+JbSsPCLXXDmJNn3fe0xDnkCcX
	n/94QeazcYPAw04OWfIn7VbovI+AZkdUT/yIlf8s=
X-Received: by 2002:a4a:ee0a:0:b0:71c:8173:62a2 with SMTP id 006d021491bc7-73abcd629camr4284977eaf.1.1798043458807;
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm7801851eaf.8.2026.12.23.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:30:58 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Javier Tia <floss@jetm.me>,
	Leon Yen <leon.yen@mediatek.com>,
	Hao Zhang <hao.zhang@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Nelson Yu <nelson.yu@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Rong Yan <rong.yan@mediatek.com>,
	Quan Zhou <quan.zhou@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [RFC PATCH mt76] wifi: mt76: mt7925: add max MPDU len to the EHT capabilities
Date: Wed, 23 Dec 2026 16:30:29 +0000
Message-ID: <20261223163029.3460773-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mt7925_init_eht_caps() does not fill the Maximum MPDU Length subfield of
the EHT MAC capabilities, so the device advertises the default of 3895
bytes there, while it advertises 11454 bytes in its VHT and HE 6 GHz
capabilities. On 2.4 GHz, where the EHT subfield is the one that counts,
a mac80211 peer then limits the A-MSDUs it sends to this device to 3895
bytes.

Advertise 11454 in the EHT MAC capabilities as well. mt7996 has done so
since commit 1816ad9381e0 ("wifi: mt76: mt7996: add max mpdu len
capability").

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Not tested on hardware: this assumes that the device can receive MPDUs
of that size on 2.4 GHz as it does on 5 GHz and 6 GHz. In QEMU, a
mac80211_hwsim AP that is given these capabilities for a new station
limits A-MSDUs to it to 3895 bytes without this patch and to 11454
bytes with it.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

RFC because I have no mt7925 to test with. Can someone who has one
confirm that it receives MPDUs of 11454 bytes on 2.4 GHz?

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 8d591f265260..29ea538c07ef 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -177,7 +177,9 @@ mt7925_init_eht_caps(struct mt792x_phy *phy, enum nl80211_band band,
 
 	eht_cap_elem->mac_cap_info[0] =
 		IEEE80211_EHT_MAC_CAP0_EPCS_PRIO_ACCESS |
-		IEEE80211_EHT_MAC_CAP0_OM_CONTROL;
+		IEEE80211_EHT_MAC_CAP0_OM_CONTROL |
+		u8_encode_bits(IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_11454,
+			       IEEE80211_EHT_MAC_CAP0_MAX_MPDU_LEN_MASK);
 
 	eht_cap_elem->phy_cap_info[0] =
 		IEEE80211_EHT_PHY_CAP0_NDP_4_EHT_LFT_32_GI |

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

