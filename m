Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284100;
	b=Wv7yJZUCVBKMN6hRPIvHj5zMmsLNY0xFpesuOgs44VlQxz8B/RxBu7EmwIf2DYhRzdnC
	 9zeHfmfFXB2zgsp0Cx/Jnd9zXVXoH5vv5JV0FlMMMasLwbqg06zcSJkbhh5LfZ6R+lGAz
	 GjabSB7Sl/e3s+Oaiz5/oybdRTj8X21HmBmdxK8LGMRDo2w2gZdWOzwFfbHijarC29z/1
	 IKbWhn8GBykjsabyQlCxK43IL7DMAkdqE+icGBPufxc+oPeTYdqLjoICXSapeQKIXlOTW
	 T+s/yxCdz2p5x2aaePf3eB2iFz/jcDZLQQhzPjfcWrbrdLmspg9sgwkkORchPgqoWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284100;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=/FKhm0OjpicRp2snhs0vgP3gIrqAkgsDo/H1imjvRXU=;
	b=IaG8BGqnUtgo0L4IJP+sYyHLVP0bxmt2Ioy51IpLoZ8gqogO7WoeCYY72uXPmyjpx6qB
	 kBmyozsFm0sLrXIgtugfcMpN6nskq5lVvz7jmSkw6DTaFePIjxAPz8Ft4hjPhmRsXE3M4
	 F5LemyjEAB8qWCii2y1J+e4s6pd4WosLDipyVsaeROw1bIT9mmqwhai8tr6DVW58Ms5tZ
	 Npn1/9RolQZHEgzw4P37huEPnjD0kEbCxr/vmmshIi7wkCLT1L+9KKm6DyDl2FGWtIVU7
	 IRQ9C2A1T7NqUt4ghPa4Gj1NN2MXg+D3gwKlSVKGb7OF8uP8Nh0qsum8FHYd7yzC9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IvVeTCdn;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B86606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 07:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IvVeTCdn
X-UUID: e59db93eeeed11f1b9cf3d4034dccee2-20261203
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=/FKhm0OjpicRp2snhs0vgP3gIrqAkgsDo/H1imjvRXU=;
	b=IvVeTCdn+U065A9MDtkYYBPwATYbAMTKKlaYUGWogJDOk3RM6+4pcMknasoC7dMQCLoKBdQ2G9R9PdMgaCCxTfQq2XnX+nC8+WKt1YdZ9l8CGRqE124HmSlaaqpvWiDNUQ1XpaWSZwEGaCGzXAQL1kfP6rfiZUVKB8bcZcpgkGI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:4089ee84-ec4f-40b3-8588-239bcbb69019,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:5e91661a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e59db93eeeed11f1b9cf3d4034dccee2-20261203
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1216352667; Thu, 03 Dec 2026 15:48:15 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 15:48:14 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 3 Dec 2026 15:48:14 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>,
	<eason.lai@mediatek.com>, Anthony Liu <anthony.liu@mediatek.com>
Subject: [PATCH v2] wifi: mt76: fix possible NULL access in mt76_tx
Date: Thu, 3 Dec 2026 15:48:11 +0800
Message-ID: <20261203074811.2168369-1-eason.lai@mediatek.com>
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

Add WARN_ON_ONCE(!wcid) early return and drop redundant wcid NULL check

Co-developed-by: Anthony Liu <anthony.liu@mediatek.com>
Signed-off-by: Anthony Liu <anthony.liu@mediatek.com>
Signed-off-by: Eason Lai <eason.lai@mediatek.com>
---
v2: replace WARN_ON() by WARN_ON_ONCE()
---
 drivers/net/wireless/mediatek/mt76/tx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index 1621fc3e2cfb..4dde5cbd1cf6 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -377,7 +377,7 @@ mt76_tx(struct mt76_phy *phy, struct ieee80211_sta *sta,
 	struct mt76_dev *dev = phy->dev;
 	struct sk_buff_head *head;
 
-	if (mt76_testmode_enabled(phy)) {
+	if (WARN_ON_ONCE(!wcid) || mt76_testmode_enabled(phy)) {
 		ieee80211_free_txskb(phy->hw, skb);
 		return;
 	}
@@ -385,7 +385,7 @@ mt76_tx(struct mt76_phy *phy, struct ieee80211_sta *sta,
 	if (WARN_ON(skb_get_queue_mapping(skb) >= MT_TXQ_PSD))
 		skb_set_queue_mapping(skb, MT_TXQ_BE);
 
-	if (wcid && !(wcid->tx_info & MT_WCID_TX_INFO_SET))
+	if (!(wcid->tx_info & MT_WCID_TX_INFO_SET))
 		ieee80211_get_tx_rates(info->control.vif, sta, skb,
 				       info->control.rates, 1);
 
-- 
2.45.2

