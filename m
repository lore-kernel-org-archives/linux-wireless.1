Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953843;
	b=xlhv9U50m/YVyPP/HFT0+xrDNN6y4AZ9GO1uJyx0nsMY5occsS8XRCipvpJHykSSG82F
	 1jCsfbu26A3e0r36cH80/va1V/Q6YDeXwcNIQdGe8K3GstPyle5h6KElFDFlyVnrJXw1X
	 xKxN55HWFxlkP7Y8iGCIvlH+NrqcfncPaSsE8lgpCOhwcb2xc3HKB1X8xH6Gp7UAm7IpO
	 iG6VuIDBfagvcMVeLYS4aZhBCvkBOfQ13WwucO+rG7yfrkA1T5LKdV+6Um8t/7mV/spMS
	 HVDnNeD3clwlsgCQ6sQQCy6Bsh1rW6SRPq66bn3NEC8O4TEAarC+5WsSlc8YtOfyahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WRmFj6d+MegWc8AoybkvezieAzORFICm5YLCEojafD0=;
	b=Kz0Xiri/Eg0wHkmZjW5z0lkscqK19TFn9/5ZKT3xXMijhpim5C4Zc9TQsqtoQ3KthWgJ
	 DvbuZSImXgfV6/Jzfd/6eBWmy4zpWpMH9vb+VkcN1bqnPjipwGTzPA4pECP/fRfjKpXbm
	 cCKyjN72VweBN4zL+K8TJlVPeE/5HiwCW6zrDfDuSEDmHChOa+a6oty6XQW84yDIlB9jy
	 w3WNdLi891b9GndEVZZVslYsThsLGpz5YHAOpkXSQOQsKJ7aUaxEEzmEQ3tV9diUtv19V
	 O8EY5RdqSnGqCx7a/df8/vVh2W7hfRc/mcMByL/zLo8OOTyzdtRqrRr3VVLGkI36vlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfPbQBu7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957A9606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfPbQBu7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so574501eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953842; x=1797558642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WRmFj6d+MegWc8AoybkvezieAzORFICm5YLCEojafD0=;
        b=ZfPbQBu7V95FDyB1X8zmyJpdskoCa8Iqzu3fJbWLqg1bav4z3rwQDODv9bden23PqL
         hfee7VgfvLu8hrjcezFA6aBxq+vPsGTmout5PVHA1W36ogKbXjs6w+YXRg71QHI5CWNC
         PQ/rCJu63ztT9AdiYmmbcHZY5fKCieb9KVtchUBEH+z/MX8xer0sWnAInAdQ7I3dPld3
         AtwPOfU7KhsM1N4WY/2Vpxswbel3L7PP6eMsLxA5CGvUB2piYZ9MMpx3XQfG3fbCx4YC
         9SynU6/p7M3yzOwzZZtEo1PYScvPHX9V8ucS0RV4MFGxze0zsW6rhX8Pkku2acD+MDHp
         kPjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953842; x=1797558642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WRmFj6d+MegWc8AoybkvezieAzORFICm5YLCEojafD0=;
        b=fXP1Q6Z0GZHiuUPcyczHJQB+7mamBnDZdXfRZ7ijbaDkXmf7/qMZDUoGXo6j3rnYin
         cj/nLSgJIbkQ4ttQv97ZpDz0W5Gqsq+8hqnVMqeNyRenvVL/uJ8fIn7XGusvQn2CJRoh
         6CERFY6noP/uYCShyv1r8NSVgI/oTqFRCQgxemA5QGtI0m7Jk3YqaoHnzf77yh6+OeOi
         oizBshstEODIP3JV55WbK15vhZEkMQhGNw+kzSQ+ZR7v6hq1pInEK/g6AvN3uGWom4Q+
         20a/86BhId28qljv4OAP5nj010dkYv4c97DHQX/uRc0HvoOhft1m5wgxPl/5Kd7+FWBF
         1hDA==
X-Forwarded-Encrypted: i=1; AL+hErG+Zf1RZ3LYgqtS38vd4xrbnfilz1EpwtjhmUN8ZuqggWzNLHjekIw570Bkl5e8neVgGeEbKoZyVZi42DyDyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkt/okazV5svfbekk3jri4nWbCmTfRYdn9hh3sXQ1hN/XXvg03
	Be0z19bppBhhwJQneYwfpeHYMRhDsar8tDpfetNFBthVmOBcgIvxS18l
X-Gm-Gg: AZFdTZdD953/3Votx+E2+yjRSNTX+6rZEL089vq1mhimasTkrsfmUYRDoTt4HLGmnqG
	GtOtxJpZsOB1e7+0NeBOKSuRZFCUiO8FPqbFjY9NHhS/eKhUFClEncM5rWmIhULJTaqi/iGp6EW
	IhgoPa1X0nZkKRl5zHi80q8AfAAnAVvFCcykebY6wmZT2oFC9co/hdHpoSOKyXJuNzwtUVXoksS
	sKnhv3Ff2sZazExhAWaQJcxxqwuYaaHDVVys5Cp40QF2NjtcMGpeQClqEFddUSV/oS8XEPdrJ94
	NByOLncNdy8IypQ05+Ch0tG5skD8XRn+wzg6CmL0NdN2OBg8t6tvdQ5xQcUXe/atTFBSMzDUHV8
	qiNeqnsNe2DsrP4QVpRqmJnzTpdFtYulCxaW+fyVofaTdpFte4HfYs/Z9lzoDB6hQiT35ex+O6b
	3kYQvKyk5+Kbn6Yle3MX6FBewLbFo43H2nyAdJDB0sUZ1E56qLcNW/ERI+gcKkcXUzoq7baSFUJ
	z9WEjcFKyzCfr0LmPxWlo+sP4Q0va88a6In/KkcUVtvSrBlir/38WiuwNn3hsOmKj5xiRR5mJje
	l886mQARMTerw2iD0+HyubMVoXLrg7mb+EPDXSt4QRdCi9iXIfShUYIiRg==
X-Received: by 2002:a05:693c:3944:b0:387:4952:474c with SMTP id 5a478bee46e88-389e3642b5cmr1154737eec.21.1796953841587;
        Thu, 10 Dec 2026 17:50:41 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7798af3sm407908eec.21.2026.12.10.17.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:41 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 10 Dec 2026 17:50:36 -0800
Message-ID: <20261211015036.2960222-1-yyh94306@gmail.com>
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
the configured RPS map. In addition, when the NPU reports the invalid
sentinel 0xffff, passing it to skb_set_hash() and
airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
queues whose descriptor info word is not an NPU FOE descriptor, which
would stamp a constant mixed L4 hash onto unrelated traffic and suppress
software flow hashing.

Only call mt76_npu_check_ppe() for NPU RX queues, return early on the
0xffff invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with
jhash_1word() before calling skb_set_hash() so RPS distributes flows
across CPUs, and keep passing the unmixed hardware FOE ID to
airoha_ppe_dev_check_skb().

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mac.c | 3 ++-
 npu.c        | 6 +++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..2bd59537 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -717,7 +717,8 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		status->flag |= RX_FLAG_8023;
 		mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
 				     *info);
-		mt76_npu_check_ppe(&dev->mt76, skb, *info);
+		if (mt76_queue_is_npu_rx(&dev->mt76.q_rx[q]))
+			mt76_npu_check_ppe(&dev->mt76, skb, *info);
 	}
 
 	if (rxv && !(status->flag & RX_FLAG_8023)) {
diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index c5169352..52e91107 100644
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

