Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627183;
	b=jFprFecWIatVtw81AEZVZO61VMdRRrhtHCFvwUXrESbtea6h+HhYA1g6Bk13n+Fl4i56
	 3Qz4QBamlIH9pbS+8Gs1D08oztg4wb6dkY069xEwp6WXdtgcyYQXwNGvrV+tIVDEArbEO
	 03sBxYJJJ5VEnqOKtMGig1SLA5iw7l5Zev4ek7ovYME5dw6htNKCx00M/xw6hmbhEaU5I
	 nGVklMS8KHt/hlSuPfYZMSDftMGzdf1KTObhK+8y5vbl9EtPBZs9YAai2al45NutJqRgf
	 J2tMAMMPWaw8eo+HGKxfgX6XBf0yQcWHEI7QZnTnzLYqwgvMu6SoKQQa7APSXRSWYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627183;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=B3ZufiZ/MxIzxIEdHnLwaxzcH3JhiVrb9ZjOvHZVC/I=;
	b=k5xIvql0ktxTuh5RlHCSw3BvxTgnbpDd2NfjqyZbOp2PYsLqjMbX3/jQsVyQpgMuFO9H
	 EhrFo5sgSsb3s2u7zMPqClyh8cAGml8G8BwYwkHXSptI21PzzDEMEZvGmWQGPbHxn9w7g
	 FZbz9c7ypiwqtcUO808Jq3IquRPXAll8Y+E3kBBD0hWrcj4yk1PuzAzsuPFvjgT5PhVJU
	 GjCCPrsR4gnZL7cRuDhLc4PTi4dbJfcf+fmfqvZAuGZiWhgmvq1cJAYHHcVSscOE0ntGp
	 HOGQuo2fr+W6F6pcXT7suwWNA3I0YwwWK0d61IGeGTr0MicfLMuy08RslCfyH11gcqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=iS1MY7QQ;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8AB606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=iS1MY7QQ
X-UUID: fc8f2806fb2411f1b9cf3d4034dccee2-20261219
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=B3ZufiZ/MxIzxIEdHnLwaxzcH3JhiVrb9ZjOvHZVC/I=;
	b=iS1MY7QQpPMlK4WYCc/PqmpoETOV+QQsb1YOrRkmypCrONIlm3vqkVHhtRgdVlniJ0xTbNHRb7BhoevM8Qkvb4Cpua68FcAFtI48dR+2cb1sNvR9sWySJBJsaCNfztEqC7W5AFIls3z08DwuD9FcvZEbyB9v0Q8GosoUKBDvg/8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:09e261b8-eb27-492f-9a29-208a45570183,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:2de0925d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: fc8f2806fb2411f1b9cf3d4034dccee2-20261219
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 470861735; Sat, 19 Dec 2026 04:52:49 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 04:52:48 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sat, 19 Dec 2026 04:52:47 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: <linux-mediatek@lists.infradead.org>, <linux-wireless@vger.kernel.org>,
	Shayne Chen <shayne.chen@mediatek.com>, Ryder Lee <ryder.lee@mediatek.com>
Subject: [PATCH 1/2] wifi: mt76: mt7915: fix division by zero in TWT setup
Date: Fri, 18 Dec 2026 12:52:44 -0800
Message-ID: <20261218205245.4102121-1-ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
Content-Type: text/plain
X-MTK: N

The TWT interval is a u64 but is used as the u32 divisor of
div_u64_rem(). A station can pick a mantissa and exponent that truncate
it to 0. Reject intervals that do not fit in 32 bits.

Fixes: 3782b69d03e7 ("mt76: mt7915: introduce mt7915_mac_add_twt_setup routine")
Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index b3d4abf6a9ed..48b247244fa4 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -2258,7 +2258,8 @@ static int mt7915_mac_check_twt_req(struct ieee80211_twt_setup *twt)
 	duration = twt_agrt->min_twt_dur << 8;
 
 	interval = (u64)mantissa << exp;
-	if (interval < duration)
+	/* the schedule code divides by the interval with a 32-bit divisor */
+	if (interval > U32_MAX || interval < duration)
 		return -EOPNOTSUPP;
 
 	return 0;
-- 
2.45.2

