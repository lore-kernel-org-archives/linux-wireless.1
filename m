Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627183;
	b=AiqLbYUhb+eUJ4xiOgSnQuU28FKFImDZ8A+gHctjC4e+kXwqfJGPfv0z97Jn+qxfRdMG
	 BYsvTLRfro+KESTkegsdndnXJ0eaN0nuONpLtjz7z8AvyQUtqbToxKA+wvWkmHVadp1Vd
	 tGgQkW5Wa5qeplhHxYcUrz/vW71h41aDwDpa3jAtNSxsbJ2IqqLXDleuW+D3c9Z0bMff/
	 1Yb5jcJ7/gpcyDMByu1Jp/l2lFV7tpbeb9PblVYJb89SWNm8cCG53+Qn1coGzPGIs5fOa
	 cOTSAP+942mSHLjUAx2S40wFd8TPuNcsHy4URzsJ7otDmVlf+1flrjQWllMEY06ez8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627183;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=o04rFm4XfeHD1gjVLuXZfvtUjy6q8Af+Pjeyu5KVlCE=;
	b=bPExqZlsdrhbsMTgGGLHH/gswIHbOnJC/0q+W56JQBy8htCfp4lsd5D4darpabcVKd5e
	 ZTk9aahVvobv3WMAKswoUS5C1h8AFjMsRQ6G3CIH037eb2ya8RpqEBzTYI8qNesJXyPwD
	 FyZZCt7DQ+FDC01Tzl+LBhN+L1wutBjm1j3bzyclrhvcW6zUeneCZM65AVoxX5uJDTeO7
	 srX7mU3HVHR/F/gyTd8jNH+K6RYaeeOZK9IaOGiMQ6EqBSqQi3iTjSYx9pV8bKPOty7C5
	 /fBAyzFhDQ2LEBs757J0vUlXiJIbwqMwGHTshURKHLK/mji7vtDY9ON+EbAd4kEA9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Y6UKSwe7;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDAB606A331
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDAB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Y6UKSwe7
X-UUID: fdd88a04fb2411f1a7aecdb2598be72c-20261219
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=o04rFm4XfeHD1gjVLuXZfvtUjy6q8Af+Pjeyu5KVlCE=;
	b=Y6UKSwe7l6qfLBt7pIhgiVf0MI5at/rPul6oCZEpjhwgUsSXoJC55pCBRAXKUZlZIMD0OsbO4zNF9Ylcirdk96A5U77ZurpBDT4cwkt0cc2iPKAlfOHbNiwFBPlwpO8iHTXMbk+8wa3sVrnpbaE7Dx1YiU/XAG4ZMGKUoEoUvCg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1ea00d38-0ada-446b-a2a4-8751dbecebd0,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:c6f49e54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: fdd88a04fb2411f1a7aecdb2598be72c-20261219
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1351192624; Sat, 19 Dec 2026 04:52:52 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 04:52:50 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sat, 19 Dec 2026 04:52:49 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: <linux-mediatek@lists.infradead.org>, <linux-wireless@vger.kernel.org>,
	Shayne Chen <shayne.chen@mediatek.com>, Ryder Lee <ryder.lee@mediatek.com>
Subject: [PATCH 2/2] wifi: mt76: mt7996: fix division by zero in TWT setup
Date: Fri, 18 Dec 2026 12:52:45 -0800
Message-ID: <20261218205245.4102121-2-ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261218205245.4102121-1-ryder.lee@mediatek.com>
References: <20261218205245.4102121-1-ryder.lee@mediatek.com>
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

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index f36da545045b..8b238f51027d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -3179,7 +3179,8 @@ static int mt7996_mac_check_twt_req(struct ieee80211_twt_setup *twt)
 	duration = twt_agrt->min_twt_dur << 8;
 
 	interval = (u64)mantissa << exp;
-	if (interval < duration)
+	/* the schedule code divides by the interval with a 32-bit divisor */
+	if (interval > U32_MAX || interval < duration)
 		return -EOPNOTSUPP;
 
 	return 0;
-- 
2.45.2

