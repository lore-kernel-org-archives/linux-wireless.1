Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886278;
	b=CjUA3gK2HHL7tWWUdZ13ttyEj9SMDeMmzHkpjQsTbZ36y6CiEgKuu48B1f0tSNwNjXG+
	 hAFAauTd0xpAjtPS2hoD23ykqTGTU4Nq7Lfnhj7vaaycSymxwtPVcuuOEd99t5yX1bl6m
	 RaLiLqX3TUbzjxaxgkheSXtB9iR+qrataLnGXA/lV1h7j+B/m/f6+HS0YA7ClfzSSNRCT
	 gWvuBBDXkWLS8nNs9zXykF709gqagVTWU2/PffDXr55D+qUVODNb2u/XlOEIxXDi4r6fC
	 p5DyMCRTGoLD8VaYYo4zC32hLKoqh1lGh6gV7S8A/WpN4UKDIKbNtqRdkLX4FClZsAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886278;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=STBgjsQMqk12G+/d5df66Ag17JfjoohnM5knevf4h/Q=;
	b=NcLPIVD3PfBpQnMxYO4CprO2rMTbVkfqJ8UmQ6a67ap+To+ofua+HJS/oOnfLvY0erMo
	 l8yAq3vEjijnJROvtWv35k6qmmMoP6xNSxFX6GVcuAtWeBPLHChWiwgTahIt6H6hsaVxt
	 QSvzPq4o+AFFlP51j0E7k03YlnpGm+7tvY3OztAoSxhk9kNgu/qEamfY/9qG7I3azKI7y
	 N44+stSv09c6XwUhRbQSY7xDq326fvQs7NPt1f3vPZsy2O7nqq2GG3weGuZMRCEwmoiVW
	 SW6eZYfBtC6lqaihHQFpXqkFzSzVXOiltQmEnUajyjH8D7IRza+o4OB8ZkSC8Sn3TPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=jm8TeskI;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636E4606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 07:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=jm8TeskI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796886257;
	bh=STBgjsQMqk12G+/d5df66Ag17JfjoohnM5knevf4h/Q=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=jm8TeskIm+TtuxRcpZey/fMuuxQKufhHn5U9f1U63N44C8cmomWivqYDX6+laCBzC
	 6tl+1xmWWB7USgof2cks5uJn2J8KGmjVR4KAAJTVUr7Gp0q1iuTEKlIC8jR7490lJT
	 Uz2WsJliClTaOjv9uXl1UsXv48MFzg0H67+sJLrg=
X-QQ-mid: zesmtpgz7t1796886252t5c3c18ab
X-QQ-Originating-IP: p7Nd9lf77Iz/8vGkESDexM4D00mX7mMBUECeNQZrd7w=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 15:04:11 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 11375101374058597511
From: Tongchen Gou <goutongchen@uniontech.com>
To: goutongchen199389@163.com,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: ath5k: fix beacon slot selection once TSF exceeds 2^42 us
Date: Thu, 10 Dec 2026 15:04:10 +0800
Message-Id: <20261209100027.108116-1-goutongchen@uniontech.com>
X-Mailer: git-send-email 2.20.1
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
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: MWOk5ZZJYOSjmTd/XJbV4AUx6WR+veK64ctsWplY1fnc45rFYmZpOxlV
	GvormUwnlswdrM447+o0RKTqHIa0oyQTDy0LEZYah3BTshOreOmk48G1CI7qFUx2UMngXKM
	rCiCvJxqdFLhRo5bNOGg4okSfTZ8pKDKqC+7VPpZNggUNbRbvoOPVLVmNOgMuCi6UzWuL8X
	m+1jkNEkm81igIULN3tUIW69MXZrQpPr7sNHmQjP7UsVAIFhx1BqwNPMLLbXgZxuM1f3cd+
	ZInknCJxAYKqMuoPAeiN9USo7OOJFbuJkOHJiK4BW+YW0BbJh5O/CaCY26z4ERuFh7MoVBe
	ficJf1LBHi/SUznW0bbCt1YNEOZ80+stdX7M6pVHGN8obZxazkHf4Iw090nu2Ic+fe7AXKs
	76gGnbNbinI4PliY1CODPuk9c7VjSN8vyyZM3Zs25B7jYHJDWXNJ4KfyXsGP0QdG1ksfE1x
	pkNSqCIIbR9vAdxPeYh8LC+/lF4Y1DPQfnq9RAP5nlF0QTNWJHVMIBElqBjVP/uyQSAOMj7
	CZWArD9eDKePiJLAkkxFnKq05CSEDdAehhXsJyC9Rdlo7eOcqfi7Oct0dIh502zmvtS95Pe
	Htwu7PUg7qi7qBu0zaEdst5SRu8z+nln+cJbOII91Tu4ccKh+8GGK2E2TSiRtj53y7Qj823
	prf712y/mIi6GZEK0huonspgBtb4j59FC9tc0WCaTtqUWkvUbujaoy8URDQMdc8QLb+aHMC
	bVldWrJkNYgxQVLZerlPCW4vLlVFq3GJJBUsLx9aR+4lF2AA8kCnDocp8XAdR0eG7vcCNrF
	1IrFPG+HlBZv+p0LMVK1aqzT5J5x8Wcaa97uXbIRewGxKC1Hx9P++aImL9McKo3/kU8fezp
	hN80ZrryaK+V+X1Y//fYZgHGOUFZ4N0bJzg6926goXlWc3nI11pnKLZ3awV0V4eEnvFuShw
	HgNCz9/FvP2/KxQO3BvVMdDQhBGygzTdwlHu91S+hdp4k8uUbA7oXUbu3hhrLZd4SoDR6t4
	GASvX+u/lBV9UDrm95aYRhjezY1sk=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

From: niecheng <niecheng1@uniontech.com>

ath5k's beacon handler derives the staggered beacon slot from the TSF
reported by the hardware as

        tsftu = TSF_TO_TU(tsf);      /* (u32)(tsf >> 10) */
        slot = ((tsftu % ah->bintval) * ATH_BCBUF) / ah->bintval;

TSF_TO_TU() truncates its result to 32 bits, so tsftu is
(tsf / 1024) mod 2^32 and wraps every 2^42 us (~50.9 days). 2^32 is
not a multiple of the beacon interval (2^32 mod 100 = 96 for the
default of 100 TU), so every wrap shifts the computed position within
the beacon interval by 4 TU. Depending on where in the interval the
SWBA event arrives, the wrong slot is chosen after one or more wraps,
delaying that BSS's beacon by a whole staggered slot and potentially
making power-save clients miss their target beacon transmit time. The
state only recovers when the TSF is reset.

Compute the offset within the beacon interval from the 64-bit TSF
instead, by keeping the TU value 64-bit wide. For TSF values below
2^42 us the result is identical to the old calculation. Use
div_u64_rem() to avoid direct 64-bit division on 32-bit systems.
TSF_TO_TU() still has other users and is left untouched.

This is the same issue already fixed for the sibling drivers ath9k by
commit 15a174764be1 ("wifi: ath9k: fix beacon slot selection once TSF
exceeds 2^39 us") and ath9k_htc by commit 05497f91c322 ("wifi:
ath9k_htc: fix beacon slot selection once TSF exceeds 2^42 us").

Fixes: b1ae1edf9e98 ("ath5k: Allow ath5k to support virtual STA and AP interfaces.")
Cc: stable@vger.kernel.org
Signed-off-by: niecheng <niecheng1@uniontech.com>
Signed-off-by: Tongchen Gou <goutongchen@uniontech.com>
---
diff --git a/drivers/net/wireless/ath/ath5k/base.c b/drivers/net/wireless/ath/ath5k/base.c
index 610a3321b4971..b236f0cad9866 100644
--- a/drivers/net/wireless/ath/ath5k/base.c
+++ b/drivers/net/wireless/ath/ath5k/base.c
@@ -2013,12 +2013,24 @@ ath5k_beacon_send(struct ath5k_hw *ah)
 			ah->num_mesh_vifs > 1) ||
 			ah->opmode == NL80211_IFTYPE_MESH_POINT) {
 		u64 tsf = ath5k_hw_get_tsf64(ah);
-		u32 tsftu = TSF_TO_TU(tsf);
-		int slot = ((tsftu % ah->bintval) * ATH_BCBUF) / ah->bintval;
+		/*
+		 * Use the full 64-bit TU value instead of TSF_TO_TU(),
+		 * which truncates to 32 bits and wraps every 2^42 us
+		 * (~50.9 days). The modulo must be taken on the
+		 * untruncated value, otherwise the slot can be
+		 * miscomputed around the wrap.
+		 */
+		u64 tsftu = tsf >> 10;
+		u32 offset;
+		int slot;
+
+		div_u64_rem(tsftu, ah->bintval, &offset);
+		slot = (offset * ATH_BCBUF) / ah->bintval;
 		vif = ah->bslot[(slot + 1) % ATH_BCBUF];
 		ATH5K_DBG(ah, ATH5K_DEBUG_BEACON,
-			"tsf %llx tsftu %x intval %u slot %u vif %p\n",
-			(unsigned long long)tsf, tsftu, ah->bintval, slot, vif);
+			"tsf %llx tsftu %llx offset %x intval %u slot %u vif %p\n",
+			(unsigned long long)tsf, (unsigned long long)tsftu,
+			offset, ah->bintval, slot, vif);
 	} else /* only one interface */
 		vif = ah->bslot[0];
 
-- 
2.47.2
