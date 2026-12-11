Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953891;
	b=rdxUeZG2oQln08aEAyzdAW13RTZDhwQKYXkBbAsN52qK6GtBXvvrvC4G/3GfuBVyLIV/
	 7qM28NKjyabXH52lSgmguMR2BFfL6G+N0GwVwAIrxwrde0ZmDS0Z9uu2Wkt89WEOVTgM9
	 ys0AxTy57nqo029XmTGDBYJvWhaHFXq+bh6r8KfvvaazBqh0JNy6YKK5DuxB8tnddspB4
	 lkO8vMeai3OChep1MQFKnkjI4l3x60PMC1naovj26jWKV4PPhzNrHp3S+uQJua9d8k6pA
	 3qMS3r70KbXKm3YZRVz9YksWguNFIK2KRdeXgnJo7ovkOjm7B5sDOMYq6YskvLWFKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j0AmIZa7TfFFngFPdfme3kIB8BsEVS26hCFNdl7vR5A=;
	b=rwlICuktQoZIt0FAApR0LntACvrwS3IPa/cik+HWaXIwB88LDlwa4dEbmxEewnq0k2uv
	 qztMSfV5Ymg7+rcnop3eKb+hx+9bQ2lrOApruWR9BaBZ3q8X4E6n4DBtwPmu+dRTNYa6p
	 922vWGSaPDLx2+XkcuP3ILhr1L5OaONhHTwR5PyLaWRmEywDniY7EfvJs9enuIzpaKT85
	 NlIJt43oxE/zREZL1G6ZwPzvk0v4MbzcuovsQVi/Fl1wPDGGmiKbpoOlbAyEKMQx42EtA
	 bh6cQPMSIVhg9M/i5ekGkY5BpgkTVdKJ1Zd6ZLF0Tdx5IWN2NjAVPlxZceXcd/eW2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpMffAGG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE9360A5BC8
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE9360A5BC8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpMffAGG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so575201eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953890; x=1797558690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0AmIZa7TfFFngFPdfme3kIB8BsEVS26hCFNdl7vR5A=;
        b=IpMffAGGdmyMzP6q/q8OjfCtzPIgBclD5ipGnYhrdjjsD9gga41lQdksmaFL4G4zRP
         XzEEzSp2RnyJX0Lp81aWNhxx7XcxuF25Q4idA9rQzZ6AkUvGb6FpUXmbPE7Chtcv5uVZ
         ljdObqEY+AuwP1suYzbpAwUXLLiX2DVPo/L7IO0jbfaJxIXpV3qevE2H/j+UUdwaNzRv
         zhb/i722qfaftiFnE8VF7nh2Ja5RkglIqsEAEBGgtDTSCk/AiRUqwhwHeuLICUl6wi7m
         CEkQDzAalXWiQmmpsNd0Qb0WEXi6hOJNMhws4P0fn7TYvzVB4Y9sXsfBNep+AXQUf2lB
         i5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953890; x=1797558690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0AmIZa7TfFFngFPdfme3kIB8BsEVS26hCFNdl7vR5A=;
        b=DZpgN9A3abqwCJSQn/jQM3G1bHXsPDd//QVA0imRmEzdAm66Mo3gT4vtY7gfDuEM6N
         1BxU+fxxkIkNn0+u9mbMydasgyd/2/7vmMuzxJk+FSWSMWdms+9bp7eIpXaKTIvQws8L
         ceU8sImfYRmhIY8LwMwZotK5/uPtI/Pfm5V/sEcJfS3BzN86krwCcdHvwS1PAYjNzjYw
         McHdx1X7PcdopIubNhhFhvi5w8XF+oLCWMvMTY4F5ru0nT6Mkfd1IuCXraf2KsJFPFHK
         rXtHzoHU8SuUt3D10cuR/VkOqaNoePhddfm51spsYz2AMhuY/PhhFU/SeUxXMsXluFYK
         Xtpg==
X-Forwarded-Encrypted: i=1; AL+hErGgTKpNkxShmgN2kY0MA0PPMjxfEeuSUpKUlA8yFSMUJo6foAWooUlE0TtW14j/wYVdfjuNnWKIcNAhV6Fojw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1ycjyfgUWsLKADZ1UC8O4tr+WgrVRbSnZ3h0nnD/gAYJJ19sm
	VGwh+T+kuDKqCynXWPshyB/4B5NdTc8PdAvNEWR8rTb9RypN4TH+KT4m
X-Gm-Gg: AZFdTZcdiOdtVJm5BZB8Llu0+HhQVxLjmuwrcpBFzszdFqm3lv/T6IW1mrl1VcI2Cj7
	6veFz/H6v6fsN00UcF9799gj7BTld1jCnjQXa637MZ00/CTKdIgNqcM8w6MDBVXluzv8XWCdwAg
	svufBbAJHY6zIaiPa3YX45atSFdTbkxXjXqGF25QpxCKnPOj1xrjjfYJ5AGPFABRTi58LN8qi6a
	hyOuJQWN2f4u0udrLzVDEhePU6S8eJDmwkG/BYNjQmjEYMQ4wTXoBpXYil5TRfbduxX1rYEwpKZ
	QdlthVv7Ak+ere2fuxyEMmNgtxiie2i9gdjYqyEhvXFg5MTAHPerY7tm8wekVkzr7q80eYncyBN
	5N3awrlDpC8bbiLp/fU9cLg4JBZQggiYLMa1Gj7yMdNMc4o7Zg31ylqHAYPjfEakc0sMikuHW+7
	6xF+j/aN9hkbTYw4JyUoPgsYnUehA8EgO3zY2o4iQPqDMCIMQN0e2rIl9LmC2oHvtXo9cXEASn1
	QUeN2kCiD/I20zH5NTlCaCOSCiP0sjWJIOHAhG2jyHFEiGrADdrgv0ZCYorByZLHTypR+aZzIOh
	rfak0Fw/2jV2zw2yy8bxbBAJxEgp5iK2Vv2v
X-Received: by 2002:a05:7300:3c20:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389e34c134amr1070401eec.3.1796953889639;
        Thu, 10 Dec 2026 17:51:29 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm400648eec.23.2026.12.10.17.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:29 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 1/2] wifi: mt76: widen TX MPDU and A-MSDU MIB counters to 64-bit and fix PER
Date: Thu, 10 Dec 2026 17:51:19 -0800
Message-ID: <20261211015120.2961638-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015120.2961638-1-yyh94306@gmail.com>
References: <20261211015120.2961638-1-yyh94306@gmail.com>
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

tx_mpdu_attempts_cnt, tx_mpdu_success_cnt, tx_amsdu[], and tx_amsdu_cnt
in struct mt76_mib_stats are 32-bit, so multiplying by 100 for percentage
reporting overflows at ~42.95 million MPDUs/TXDs, well before the
accumulators themselves wrap. In mt7996 debugfs tx_stats, Tx PER also
reports 100% when attempts == 0 and truncates success * 100 / attempts
before subtracting from 100, rounding every fractional loss upward.

Widen those four cumulative fields to u64, switch mt7915_mac_update_stats()
to the existing unsigned u32 val for MT_PLE_AMSDU_PACK_MSDU_CNT so bit-31
samples cannot sign-extend into u64, update percentage calculations to
div64_u64() across mt7915, mt792x, and mt7996 debugfs, compute mt7996 Tx
PER from failed MPDUs with DIV64_U64_ROUND_CLOSEST() (clamping success to
attempts), and print "N/A" when attempts == 0.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt76.h           |  8 ++++----
 mt7915/debugfs.c |  8 +++++---
 mt7915/mac.c     |  6 +++---
 mt792x_debugfs.c |  8 +++++---
 mt7996/debugfs.c | 24 ++++++++++++++++--------
 5 files changed, 33 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 8f804a40..dbea4db1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1122,8 +1122,8 @@ struct mt76_mib_stats {
 
 	u32 tx_ampdu_cnt;
 	u32 tx_stop_q_empty_cnt;
-	u32 tx_mpdu_attempts_cnt;
-	u32 tx_mpdu_success_cnt;
+	u64 tx_mpdu_attempts_cnt;
+	u64 tx_mpdu_success_cnt;
 	u32 tx_pkt_ebf_cnt;
 	u32 tx_pkt_ibf_cnt;
 
@@ -1152,8 +1152,8 @@ struct mt76_mib_stats {
 	u32 rx_vec_queue_overflow_drop_cnt;
 	u32 rx_ba_cnt;
 
-	u32 tx_amsdu[8];
-	u32 tx_amsdu_cnt;
+	u64 tx_amsdu[8];
+	u64 tx_amsdu_cnt;
 
 	/* mcu_muru_stats */
 	u32 dl_cck_cnt;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
index 14a800ba..d9c94116 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: BSD-3-Clause-Clear
 /* Copyright (C) 2020 MediaTek Inc. */
 
+#include <linux/math64.h>
 #include <linux/relay.h>
 #include "mt7915.h"
 #include "eeprom.h"
@@ -761,11 +762,12 @@ mt7915_tx_stats_show(struct seq_file *file, void *data)
 	/* Tx amsdu info */
 	seq_puts(file, "Tx MSDU statistics:\n");
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8d ",
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
 			   i + 1, mib->tx_amsdu[i]);
 		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3d%%)\n",
-				   mib->tx_amsdu[i] * 100 / mib->tx_amsdu_cnt);
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(mib->tx_amsdu[i] * 100,
+					     mib->tx_amsdu_cnt));
 		else
 			seq_puts(file, "\n");
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 61c9c8ef..d2e6b199 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -1932,9 +1932,9 @@ void mt7915_mac_update_stats(struct mt7915_phy *phy)
 	mib->tx_bf_rx_fb_nr_cnt += FIELD_GET(MT_ETBF_PAR_RPT0_FB_NR, cnt);
 
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		cnt = mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
-		mib->tx_amsdu[i] += cnt;
-		mib->tx_amsdu_cnt += cnt;
+		val = mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
+		mib->tx_amsdu[i] += val;
+		mib->tx_amsdu_cnt += val;
 	}
 
 	if (is_mt7915(&dev->mt76)) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c b/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c
index 8eb62fc1..8035c217 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: BSD-3-Clause-Clear
 /* Copyright (C) 2023 MediaTek Inc. */
 
+#include <linux/math64.h>
 #include "mt792x.h"
 
 static void
@@ -49,11 +50,12 @@ int mt792x_tx_stats_show(struct seq_file *file, void *data)
 
 	seq_puts(file, "Tx MSDU stat:\n");
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8d ",
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
 			   i + 1, mib->tx_amsdu[i]);
 		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3d%%)\n",
-				   mib->tx_amsdu[i] * 100 / mib->tx_amsdu_cnt);
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(mib->tx_amsdu[i] * 100,
+					     mib->tx_amsdu_cnt));
 		else
 			seq_puts(file, "\n");
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index a39ceba9..246009dd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2022 MediaTek Inc.
  */
 
+#include <linux/math64.h>
 #include <linux/relay.h>
 #include "mt7996.h"
 #include "eeprom.h"
@@ -503,7 +504,7 @@ static void
 mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 {
 	struct mt76_mib_stats *mib = &phy->mib;
-	u32 attempts, success, per;
+	u64 attempts, success;
 	int i;
 
 	mt7996_mac_update_stats(phy);
@@ -511,21 +512,28 @@ mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 
 	attempts = mib->tx_mpdu_attempts_cnt;
 	success = mib->tx_mpdu_success_cnt;
-	per = attempts ? 100 - success * 100 / attempts : 100;
-	seq_printf(file, "Tx attempts: %8u (MPDUs)\n", attempts);
-	seq_printf(file, "Tx success: %8u (MPDUs)\n", success);
-	seq_printf(file, "Tx PER: %u%%\n", per);
+	seq_printf(file, "Tx attempts: %8llu (MPDUs)\n", attempts);
+	seq_printf(file, "Tx success: %8llu (MPDUs)\n", success);
+	if (attempts) {
+		u64 failed = attempts - min(success, attempts);
+		u64 per = DIV64_U64_ROUND_CLOSEST(failed * 100, attempts);
+
+		seq_printf(file, "Tx PER: %llu%%\n", per);
+	} else {
+		seq_puts(file, "Tx PER: N/A\n");
+	}
 
 	mt7996_txbf_stat_read_phy(phy, file);
 
 	/* Tx amsdu info */
 	seq_puts(file, "Tx MSDU statistics:\n");
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8d ",
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
 			   i + 1, mib->tx_amsdu[i]);
 		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3d%%)\n",
-				   mib->tx_amsdu[i] * 100 / mib->tx_amsdu_cnt);
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(mib->tx_amsdu[i] * 100,
+					     mib->tx_amsdu_cnt));
 		else
 			seq_puts(file, "\n");
 	}
-- 
2.43.0

