Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199494;
	b=Vfw1UlVN81qzcu59ziQu6utbH7eUfG1T9HDdVZucfOm6qURicurgi0Un4fiZzw0x2dAh
	 A9PvMfxywxM9NZyMSHhLMd99/xTNjcRQZr8AHhQiZNVHFQQhlu6ysajhTAG/7kfcaW9xh
	 cI5x2+4/wa+q3ByVsKwYVS9VskzTfq76utFnqLmUbAB1Ye6QjNGNbjsXgEmmfFJbh6fkw
	 zWvRhBzU/h4XFID3d5IvzjjMstQX15d7edV1Y5yKSe4LkxN9KTLSFR/Y19WcZRqyVbvhS
	 nkSMeY1B4/xeGFqElF2uEpmV1Zh/rouBImrtcO9mALYzTwgaFNSHoGsoslMnzY4MuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199494;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=0wFQ1onmHkOZyDHg+HK28DxcbRESy/kEJ+TtRgSRnIA=;
	b=p5PTTkDA/b6qmRFZZg81kCEXgpVT8a9nFrusVMOBLMOAKdxxutDKzwwiySZ9juZ9iJNg
	 QPBLG6RFhgHPi4/16N7hOpaD8Q1za7JwWCTTBUKXGHDnSptvrsghV68jhq08HSdAOs5qR
	 nuxd04VF2btSjLQ9Ca1UZeJE11D8Ts6Q4qHPXjBMEKG4093dgG2W4DkxSFAZglQOUntcI
	 BlUXUanXo72MSI0s2M26Ku/Te5wEDkiRp0f99hXDXnL3OZCmclq905iKHC1RI+CBLFiN3
	 VveQoBEGwb4v9HJ7JuQxukHH/RPcR1c7CotuHr2hT5sPmhQasYJXiC5tRCGTMSkSzmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=VahTC2TV;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B5F606A325
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B5F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=VahTC2TV
X-UUID: e82c4df2ee2811f1a7aecdb2598be72c-20261202
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=0wFQ1onmHkOZyDHg+HK28DxcbRESy/kEJ+TtRgSRnIA=;
	b=VahTC2TVG1PPMfnnoSXNtn1uwv3lhzNMA/CmFfj1ISRAFHr8fmqtVsAkg7t6glZ/ZEs/+aimWepfe5ZCJK4+0uZlOrgQVPYOoVRRy/xyC/QT4smY6IxvDqMEFC/ihRuF8/L12+7+OMEJI24S10fS3whrG1nmsuoQUfEmakOI3tg=;
X-CID-CACHE: Type:Local,Time:202612021618+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:18116fe9-fa09-459c-a31a-3d17888506e1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:759e5a1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e82c4df2ee2811f1a7aecdb2598be72c-20261202
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <mtk10484@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 254162466; Wed, 02 Dec 2026 16:18:08 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N2.mediatek.inc (172.21.101.76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 16:18:07 +0800
Received: from mediatek.com (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 2 Dec 2026 16:18:07 +0800
Received: by mediatek.com (Postfix, from userid 10010484)
	id 4EBD020267; Wed,  2 Dec 2026 16:18:07 +0800 (CST)
From: Anthony Liu <anthony.liu@mediatek.com>
To: <anthony.liu@mediatek.com>
CC: <Emery.Hsin@mediatek.com>, <Jb.Tsai@mediatek.com>,
	<Leon.Yen@mediatek.com>, <Litien.Chang@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <Ryder.Lee@mediatek.com>, <Sean.Wang@mediatek.com>,
	<kun.wu@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<lorenzo@kernel.org>, <nbd@nbd.name>
Subject: [PATCH v1 1/2] wifi: mt76: init chan pointer to aovid unexpected behavior
Date: Wed, 2 Dec 2026 16:18:05 +0800
Message-ID: <20261202081806.1297416-1-anthony.liu@mediatek.com>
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

In mt76_remain_on_channel(), defensively initialize chandef.chan with
the requested channel instead of using an empty initializer.

Signed-off-by: Anthony Liu <anthony.liu@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/channel.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/channel.c b/drivers/net/wireless/mediatek/mt76/channel.c
index b3c17f76b101..0db1e5456c30 100644
--- a/drivers/net/wireless/mediatek/mt76/channel.c
+++ b/drivers/net/wireless/mediatek/mt76/channel.c
@@ -449,7 +449,7 @@ int mt76_remain_on_channel(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			   struct ieee80211_channel *chan, int duration,
 			   enum ieee80211_roc_type type)
 {
-	struct cfg80211_chan_def chandef = {};
+	struct cfg80211_chan_def chandef = { .chan = chan };
 	struct mt76_phy *phy = hw->priv;
 	struct mt76_dev *dev = phy->dev;
 	struct mt76_vif_link *mlink;
-- 
2.45.2

