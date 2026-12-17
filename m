Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496166;
	b=aIowr/27cHRYa3hGQ+9Ryxqp9i7UAW98Fq2/AgkaqYRgxbABZqhDaiHif8riHxiz6CrA
	 vxmD8dm2bDkkYIhASE2LaB3HUyR7bpP+eBma5sWMr41oMbSLS+3h0Qp31ffOYF1rTnwvd
	 AM3ev4Hfg8a647LOnAqNoaClT5SmayLF3PK56ZWZkZUfrYTw0ej/ym++fsVcrBQpxgj0n
	 sasFtD2e8tsdvZe8Q62rmQfKu2zN4QBTpb+40HiAfFBVSUTCgxvPYzwF45iRgq2mjDRCs
	 rzUam5/SNWvpEbH6il4DwFYzXx2pK/GX4mpZOwVW3idcYssC6XJkf5tJGgAeUFZ6Mqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/sAAGmElI2scVmKVRphpyIhkNWzm40X3MrCy1k+IbZo=;
	b=iSNtoEgI07XqsMqMN0PFUggWpy9+FpDJdxv+TRTo+sntUOpM4LSn0aQxlkRhMZi6RCGS
	 sT08a1oNEKgu8T23MIYibN894mDHddmVcJR9DYkWjft8KZVeKq23Djm+JO9Pkgploj07y
	 R3B/hA08jU7WOGyNM0slpa0o1dj9DAyx944EEXMzRYtTWlZRbAApJE7H78I6ZdIDgGhO+
	 8q+gt7ir009PbtDszUi9v/a5zvTazLBWffNK0fBoI3j3wpwuyi98nTQQcOSovzZwYKbFZ
	 WRwSQef8O6TdqhJcw3PE5B5c+dPWN65xzGDMJEXMopcDLUcIBhOffDqnkJVAIWDiihA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsT3pfoZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285CB606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 08:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsT3pfoZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1313766eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 00:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496165; x=1798100965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sAAGmElI2scVmKVRphpyIhkNWzm40X3MrCy1k+IbZo=;
        b=WsT3pfoZYNkpLhXakbPjvpRw+oiT2jqkkwgK6Ovwn96MU6c716uvwPnBogkRfa7I5N
         8A7iWowd25N/QYfOiyZQLNekwkKsc87/shoBs20JTk3kCDFsKxR84uPie+gQPM23hEAS
         /VDpMJKaVdh/UILJwrSH3WdEZq+9CwsIWozPpGK3BcAXa5uoSQXT+GWR6bsyBn305id1
         8+GBVHmh8GrlY6Hfv4/EC/MUCR15ipR04IDft+JbJ9A2mDuf15FGHstHz2Cj5T9ePO8N
         oMIsiSlzQ1K1+GBsDmpACrdxcW62SR1s29SvijuMQzIGpA1EaKkE9m0Qcy/EbViTWQjW
         jOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496165; x=1798100965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sAAGmElI2scVmKVRphpyIhkNWzm40X3MrCy1k+IbZo=;
        b=R6GP4rFfD8z1uDLnI196LR+qG4nnHX5JiPNwh1UKYM628FquJLeL5CF5qC3CdpJnZJ
         ol1QFyHGwJisf3vmVa0G3C6H7IgeybJg6qvLAvSMLas1ZUunbRDOWKGR2vQhyKmd2gB/
         BO9Gwj+GUuZ1FdCthKbJq4RuAzywI1v4130HpvMKDBWUHfxQpL9VWCAeRDDMwQ73lW+1
         TZitMqyLtsdcBds0mozVH6WuXIsMDyhJ5AYArYOOQqt0HRpvJwxuj8hUMYdXEsTTr4Dw
         4QktJFgvOb9zlqOjwFqG+Trutxn8DUsDBJhErag8tx1tLhdpCwnVwhEqmbsakq+6mlPC
         7bcQ==
X-Forwarded-Encrypted: i=1; AL+hErFeclPllg78kMSrRpmJLgqpRH9tSLfPE0ylzPLzjwsXMshs9wLUH+t1D4z+/5UdLVORVGgiCCcNBny5VB+vhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpTBjmWbA9t62IT3JLsDb6XtJOIxzL1VeR5ari/DtpZjEetrm8
	zu/QXukoqOd2hTXhBfnbY2078bwhGs3WFi/imZ0Sy1l5W/6ljFBeG0yN
X-Gm-Gg: AZFdTZdjeCs39ZPoL/IDim3iv08rHrCdc19mX6YSPnCIbbDeCpY/aUTPc9Az3lOXSlE
	ugYgFbxB6Qe8I1Or4kw3rf+OA2vaUZyYTaadSmckMDFZKAidnztmdKZKyHUwwaby1l1+kMnGoom
	Aciy+KsbFl9kb3T4nlmSlIGT0Xakmb5C9VZFahj2MTGhieAk0keGS3H0eCD8856esOvBXepih4C
	/Yb5dKmqGo20zf+bvsta0TCHMSeZ8VO3UzHZpCZv6Jc9xIwZqdG/kGHlMHukq2E0ivzbiH+2PTx
	2YbVd/BCc4OIsuNA1CZrZ/LqNb5ewxcEZ6IeJ4VbCPkqwyAOGgiI7jJgVA4CMQG6mFRCsdxeU0B
	pE0lWROfW3I3LkQt0UV2VPb1voPC+yxU6KkV9Y4+8Vteh4ECYvrCNFHaUOcCliLmIqi+J8a8cRY
	llVGL/D+W7ka4+qfhCyAAcDrYJ4/g0AftizhlK4Na7bByHN95SIAWn1OugwP6+xUFSr8+Yn51B7
	l2XFozzmPpM8JHmGSW+N4CfLAc4qSF7tv5Um68zegLpFYEhpIkC2N0K8QKt9Gn+BRNZYfIxrkFV
	qSX4e/QXeS37T67tfI2mQL/VGIahdWpfS6QPI/xaLiwr2tsVIbJjKZA=
X-Received: by 2002:a05:7300:a2c5:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38a725f2b25mr1345724eec.19.1797496165084;
        Thu, 17 Dec 2026 00:29:25 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm20687729eec.9.2026.12.17.00.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:29:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Zhi-Jun You <hujy652@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 17 Dec 2026 00:29:19 -0800
Message-ID: <20261217082919.738837-1-yyh94306@gmail.com>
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

mt76_npu_check_ppe() passed the raw 16-bit NPU FOE entry index directly
to skb_set_hash() with PKT_HASH_TYPE_L4. Because RPS computes
reciprocal_scale(skb->hash, map->len) using the upper bits of a 32-bit
hash, any 16-bit value below 0x10000 always maps to the first CPU in
ordinary RPS maps. In addition, when the NPU reports the invalid
sentinel 0xffff, passing it to skb_set_hash() and
airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
queues whose descriptor info word is not an NPU FOE descriptor, which
can stamp a bogus L4 hash onto unrelated traffic and suppress software
flow hashing.

Pass the RX queue to mt76_npu_check_ppe() and return early for non-NPU
RX queues (matching the WED PPE helpers), return early on the 0xffff
invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with jhash_1word()
before calling skb_set_hash() so RPS distributes flows across CPUs, and
keep passing the unmixed hardware FOE ID to airoha_ppe_dev_check_skb().

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76.h       |  5 +++--
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c |  2 +-
 drivers/net/wireless/mediatek/mt76/npu.c        | 12 ++++++++----
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 8f804a40..af2cff42 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1805,8 +1805,8 @@ int mt76_testmode_set_state(struct mt76_phy *phy, enum mt76_testmode_state state
 int mt76_testmode_alloc_skb(struct mt76_phy *phy, u32 len);
 
 #ifdef CONFIG_MT76_NPU
-void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
-			u32 info);
+void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
+			struct sk_buff *skb, u32 info);
 int mt76_npu_dma_add_buf(struct mt76_phy *phy, struct mt76_queue *q,
 			 struct sk_buff *skb, struct mt76_queue_buf *buf,
 			 void *txwi_ptr);
@@ -1826,6 +1826,7 @@ int mt76_npu_send_txrx_addr(struct mt76_dev *dev, int ifindex,
 			    u32 o_status_addr, u32 o_count_addr);
 #else
 static inline void mt76_npu_check_ppe(struct mt76_dev *dev,
+				      struct mt76_queue *q,
 				      struct sk_buff *skb, u32 info)
 {
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..ae16b5ab 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -717,7 +717,7 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		status->flag |= RX_FLAG_8023;
 		mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
 				     *info);
-		mt76_npu_check_ppe(&dev->mt76, skb, *info);
+		mt76_npu_check_ppe(&dev->mt76, &dev->mt76.q_rx[q], skb, *info);
 	}
 
 	if (rxv && !(status->flag & RX_FLAG_8023)) {
diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index c5169352..ceb2cf5c 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2025 AIROHA Inc
  * Author: Lorenzo Bianconi <lorenzo@kernel.org>
  */
+#include <linux/jhash.h>
 #include <linux/kernel.h>
 #include <net/flow_offload.h>
 #include <net/pkt_cls.h>
@@ -133,13 +134,13 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 	return 0;
 }
 
-void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
-			u32 info)
+void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
+			struct sk_buff *skb, u32 info)
 {
 	struct airoha_ppe_dev *ppe_dev;
 	u16 reason, hash;
 
-	if (!mt76_npu_device_active(dev))
+	if (!mt76_queue_is_npu_rx(q) || !mt76_npu_device_active(dev))
 		return;
 
 	rcu_read_lock();
@@ -149,7 +150,10 @@ void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
 		goto out;
 
 	hash = FIELD_GET(NPU_RX_DMA_FOE_ID_MASK, info);
-	skb_set_hash(skb, hash, PKT_HASH_TYPE_L4);
+	if (hash == FIELD_MAX(NPU_RX_DMA_FOE_ID_MASK))
+		goto out;
+
+	skb_set_hash(skb, jhash_1word(hash, 0), PKT_HASH_TYPE_L4);
 
 	reason = FIELD_GET(NPU_RX_DMA_CRSN_MASK, info);
 	if (reason == PPE_CPU_REASON_HIT_UNBIND_RATE_REACHED) {
-- 
2.43.0

