Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953881;
	b=mVk1MYmMEiXKsgF1FRDu+l6lj4KZdCWf2fpn19yOou1HLGHr4phs921OPQnwpC3HUOS5
	 ASrwGHvLPLonZOS40eFeHaCDhMdijq2028DyAtxFmnQD8iDHxnE1cn3UAiVRkg6TZyhaH
	 J5k6ezT1cUw0/YUJHZpBN3Yhx3xw/hsUC4N08MeN+O0cE/4aScpt8qlsay1RKENdUnxSR
	 1K0oLdF6fDa+cBYXmFfa3acRJzlOVYe6lLTsyDhfRibwLP4cabGm8Y77w3RFJu105PqJV
	 0ZMQjEI56Eh/ey12m29LZw1hIh/J58uumJPt2qDmLtIs3saOajDx99t4qMGpnRAUblw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W0ekig8OBUkY/u9nnsdv0NsJptFkRTQogcMqTBh9PCs=;
	b=mdA7xLmAzmVwHqoIZ3g9VIGX9AoeWxDfguUjn0ijYXILlspoeLIWWBC3DTooIGdt6Ktv
	 FutJ7q+aUY3/uIg18eBYOFJLFT2VjUOytVA7JQfXBbnzNzkRIBlhWMajdgWQyLelVZRLA
	 2hpWTBnNA5zwaeZJMGIRiHEnx+AnDUc+CN6vPzUKlnIBHVKB3M7ebLXQ3Aw7snua2R6v8
	 m3fR7Xj9YOlqheJ77mnsgQ6deHAWlRk1WunK3uqWeEmC5MhYnJc7cIlGWA8u8+zweTvM3
	 mQSOS+7S4N+Kd36qsHUF7ulnzEwz0U3y9SaC0+NtLMI8CZOPGzPoGOvwx+ONSM3LbLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNIZpdAF;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54721606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54721606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNIZpdAF
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso833984eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953880; x=1797558680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0ekig8OBUkY/u9nnsdv0NsJptFkRTQogcMqTBh9PCs=;
        b=jNIZpdAFQDTzEKL4J5w/80V4HSdiPFTKxl+jSGiZwEsxYmiaffS/ja31lk7ZyPtZeV
         P31xd6PUQKILL93cwu1J5Nr2TToVcb5Da4/GMQXuBwhDYybl/w9plVS8oOL9PYDRRQUh
         C5mvZu+3ULhbmjySzvYKPuxUK100tJ1lAkjR+J15WDK7dlY+K7VZi2bcMVr+eKOclrmG
         4aEqe3lKJCAuHlKs9K8VM4OOlhIS5jMN0vwJnUFJHOPWZEOlOk15kGNmdm3Y2z7zgU8J
         SXt6EYeA5MShkUKp8fmbNV0kS/rcTVQQte9t/BAOE/xgCf0+zfoFSv0L7rjAsafGNyy8
         WvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953880; x=1797558680;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0ekig8OBUkY/u9nnsdv0NsJptFkRTQogcMqTBh9PCs=;
        b=pajJRDLL5896abKODMawijSW8jnDnwxOYMqGEX+kTFq8Ynb7zWPEjLLBXqLEtsUF32
         b8kpZXvoH52we1zW4816dgtcutKru852Wbt32PIZ2AVBSf2T/4gUpWLdFlDWmnmvdcWu
         +EibH32oIdSHievisvi6Kp9v6EMbnM7whfdH7bX61cPw+iD//BSs3gtsYIlcyu/nduDa
         uM8p2ufQl8k0HTJply7rf9RFqja6vRz4hpDxjqF89YIwM6upRJEj2UBya9p9CZAIzUNU
         nqEqJJzfj0XMDLnG1RlfMYXT/RvLhblJkcMHw2mZYbV8i+83gurrhN+ulbmrBuOXu+90
         PH7g==
X-Forwarded-Encrypted: i=1; AL+hErFlE4Cc78oq7jT9WS1v4SrvPU28sXgGbzmLxzMtHmNLykP0XTEMmE3xm8PpxF2MzV42wHR/10anpFWjOqsEKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/AMI2+OUs+jhEqTNZiFrRqbYA8fcStOOlPeLUgl69TsObChq8
	1GURKHD3APjwJLgpjTe5vaYLHK3JwBmL0a8OgQktX/7gNNbdhlZ9wz6W
X-Gm-Gg: AZFdTZez6Z0JUJ7rlkV1HBifEvCu4DAMH3XOZQ0GEzT8okb+hc2n9MWYcYzZBF45GIe
	Tbe2vqGW4PTcaFYeaWZR2ftiqaygeVAAhHvhxcwk4Kp74FBBDDsZn1s+xCmSyfi7sa1/zKf/VQu
	CtsKDIx2onKBRcTV8TQKxRjP5qf2v39NzMTYNAz6VlOzOGL2vl58e5OAk9ayNifsVfUcZgqj1Gk
	EW18GoAnFC1GFajYq3oA9+soTXEIirI/PsP50BmTNcdz5I8m683PSzf0lPWSrrQhX+HIZAfIlg0
	QVGstLP85JNviue7qD2wNbZfHmmp7y+BlgW1aBqg0HDG1QO2xFmSHbHzZ4Kk6/WJ0Ia5z9rfULD
	t/0OGiGegzkIdK2ouiUL+epHlw22vnQVVFJrIqjW2ZeCViDDj6IvWjnGu/PPmoViif8cWS+EzTA
	bGQDBTnCCaSOvtycx96j0sEhz/c06Pnom3rhS2f82cI/LceH+nzMTpvsGGLYIJSuNmID8HeI0Bn
	rDL9wcr0ga+PxTxagG0QxCa7f40+0nz9Po9bceMMU4uXHCAvUxq4dBUt01mia+/o1vAr+tYe/xZ
	e3TU+xCvZAUmkOsz1Xb2WrbcJItWM8TqlKe5erjoPvBpNNh8WCYknMshYg==
X-Received: by 2002:a05:7300:4306:b0:387:7d6:a91e with SMTP id 5a478bee46e88-389e35a7231mr1082422eec.6.1796953880410;
        Thu, 10 Dec 2026 17:51:20 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d18bsm516237eec.5.2026.12.10.17.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:20 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: mt7996: fix TX A-MPDU histogram base and debugfs buckets
Date: Thu, 10 Dec 2026 17:51:15 -0800
Message-ID: <20261211015115.2961456-1-yyh94306@gmail.com>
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

MT_TX_AGG_CNT() starts at MIB_TRDR1 instead of MIB_TRDR0 across the
per-chip MIB register maps (MT7996 0xa24 vs 0xa28, MT7992 0xb20 vs 0xb24,
MT7990 0xc10 vs 0xc14), shifting all 16 hardware A-MPDU length buckets by
one word and reading past the end of the 16-register TRDR block on i=15.
In addition, debugfs tx_stats only prints 15 of the 16 hardware buckets,
omitting the top open-ended bucket (above bound[14]).

Base MT_TX_AGG_CNT() on MIB_TRDR0 (0xa24/0xb20/0xc10), define
MT7996_TX_AGG_CNT_NUM (16) for hardware counter reads/resets and debugfs
output, print the 16th debugfs bucket as an open-ended "N+" range, and
format the unsigned u32 histogram counts with %u.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 7 ++++---
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c     | 4 ++--
 drivers/net/wireless/mediatek/mt76/mt7996/mmio.c    | 6 +++---
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h  | 1 +
 drivers/net/wireless/mediatek/mt76/mt7996/regs.h    | 4 ++--
 5 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index a39ceba..92ad02c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -425,7 +425,7 @@ static void
 mt7996_ampdu_stat_read_phy(struct mt7996_phy *phy, struct seq_file *file)
 {
 	struct mt7996_dev *dev = phy->dev;
-	int bound[15], range[8], i;
+	int bound[MT7996_TX_AGG_CNT_NUM - 1], range[MT7996_TX_AGG_CNT_NUM / 2], i;
 	u8 band_idx = phy->mt76->band_idx;
 
 	/* Tx ampdu stat */
@@ -442,10 +442,11 @@ mt7996_ampdu_stat_read_phy(struct mt7996_phy *phy, struct seq_file *file)
 	for (i = 0; i < ARRAY_SIZE(bound) - 1; i++)
 		seq_printf(file, "%3d -%3d | ",
 			   bound[i] + 1, bound[i + 1]);
+	seq_printf(file, "%7d+ | ", bound[ARRAY_SIZE(bound) - 1] + 1);
 
 	seq_puts(file, "\nCount:  ");
-	for (i = 0; i < ARRAY_SIZE(bound); i++)
-		seq_printf(file, "%8d | ", phy->mt76->aggr_stats[i]);
+	for (i = 0; i < MT7996_TX_AGG_CNT_NUM; i++)
+		seq_printf(file, "%8u | ", phy->mt76->aggr_stats[i]);
 	seq_puts(file, "\n");
 
 	seq_printf(file, "BA miss count: %d\n", phy->mib.ba_miss_cnt);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e0..25f253e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2155,7 +2155,7 @@ void mt7996_mac_reset_counters(struct mt7996_phy *phy)
 	u8 band_idx = phy->mt76->band_idx;
 	int i;
 
-	for (i = 0; i < 16; i++)
+	for (i = 0; i < MT7996_TX_AGG_CNT_NUM; i++)
 		mt76_rr(dev, MT_TX_AGG_CNT(band_idx, i));
 
 	phy->mt76->survey_time = ktime_get_boottime();
@@ -3082,7 +3082,7 @@ void mt7996_mac_update_stats(struct mt7996_phy *phy)
 	cnt = mt76_rr(dev, MT_MIB_BFTFCR(band_idx));
 	mib->ack_fail_cnt += cnt;
 
-	for (i = 0; i < 16; i++) {
+	for (i = 0; i < MT7996_TX_AGG_CNT_NUM; i++) {
 		cnt = mt76_rr(dev, MT_TX_AGG_CNT(band_idx, i));
 		phy->mt76->aggr_stats[i] += cnt;
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
index a2e1b3f..f634c8e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
@@ -55,7 +55,7 @@ static const u32 mt7996_offs[] = {
 	[MIB_BSCR6]		= 0x9e4,
 	[MIB_BSCR7]		= 0x9e8,
 	[MIB_BSCR17]		= 0xa10,
-	[MIB_TRDR1]		= 0xa28,
+	[MIB_TRDR0]		= 0xa24,
 	[MIB_TSCR0]		= 0x6b0,
 	[MIB_TSCR1]		= 0x6b4,
 	[MIB_TSCR2]		= 0x6b8,
@@ -100,7 +100,7 @@ static const u32 mt7992_offs[] = {
 	[MIB_BSCR6]		= 0xae0,
 	[MIB_BSCR7]		= 0xae4,
 	[MIB_BSCR17]		= 0xb0c,
-	[MIB_TRDR1]		= 0xb24,
+	[MIB_TRDR0]		= 0xb20,
 	[MIB_TSCR0]		= 0x6b0,
 	[MIB_TSCR1]		= 0x6b4,
 	[MIB_TSCR2]		= 0x6b8,
@@ -145,7 +145,7 @@ static const u32 mt7990_offs[] = {
 	[MIB_BSCR6]		= 0xbd0,
 	[MIB_BSCR7]		= 0xbd4,
 	[MIB_BSCR17]		= 0xbfc,
-	[MIB_TRDR1]		= 0xc14,
+	[MIB_TRDR0]		= 0xc10,
 	[MIB_TSCR0]		= 0x750,
 	[MIB_TSCR1]		= 0x754,
 	[MIB_TSCR2]		= 0x758,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index b11143f..a4d834f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -115,6 +115,7 @@
 #define MT7996_MAX_STA_TWT_AGRT		8
 #define MT7996_MIN_TWT_DUR		64
 #define MT7996_MAX_QUEUE		(__MT_RXQ_MAX +	__MT_MCUQ_MAX + 3)
+#define MT7996_TX_AGG_CNT_NUM		16
 
 /* NOTE: used to map mt76_rates. idx may change if firmware expands table */
 #define MT7996_BASIC_RATES_TBL		31
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
index b89ac39..32d5795 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
@@ -63,7 +63,7 @@ enum offs_rev {
 	MIB_BSCR6,
 	MIB_BSCR7,
 	MIB_BSCR17,
-	MIB_TRDR1,
+	MIB_TRDR0,
 	MIB_TSCR0,
 	MIB_TSCR1,
 	MIB_TSCR2,
@@ -343,7 +343,7 @@ enum offs_rev {
 
 #define MT_MIB_BFTFCR(_band)			MT_WF_MIB(_band, 0x5d0)
 
-#define MT_TX_AGG_CNT(_band, n)			MT_WF_MIB(_band, __OFFS(MIB_TRDR1) + ((n) << 2))
+#define MT_TX_AGG_CNT(_band, n)			MT_WF_MIB(_band, __OFFS(MIB_TRDR0) + ((n) << 2))
 #define MT_MIB_ARNG(_band, n)			MT_WF_MIB(_band, 0x0b0 + ((n) << 2))
 #define MT_MIB_ARNCR_RANGE(val, n)		(((val) >> ((n) << 4)) & GENMASK(9, 0))
 
-- 
2.43.0

