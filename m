Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279474;
	b=YtmmCfjfVFIrWXBd3Khe/c2k9dsCXXz2hmiECO3ui2+v+lUuEzmhmReEc08+E9WXMfYn
	 VRxOmQOtj7YV6DLDt/GfGq5ZpQ82sRsb3KmuGeOT6EltrOv0klziJkn7DezwzMntvGaBp
	 1KbaUK174JKtbJKstm1N1lpmyFedZs0THRFhRfhfFrpJsdwyCIEt0dFf0tzWXNbU6pd3E
	 dYxB6J828jFXgLTH7/fJb4apOGlVmRkFQRbdehopuTcxe5Ru194ahPMPup5Xz3zDoIBRA
	 MrAmFmJO3HIc+ry7COT92AtYVpukrkoPvNAVNV5qxpwsddczvmstZf0fyhvjwdL4yaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279474;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=aLN7qZ2sF65qkpZ5k6xh7ZLeKLruF6tEJagC8fJZlm4=;
	b=R532BUv1toZgE2z1n2QNAL+CTU/yuLE5IzdZsYBxrOmNpQ32VGljh05oKd9TGTUKD1rY
	 ci7Icb5hT7jcD9mT4X7FbN/BwPwt8pDeAfoZfCY9uj3vEsvL0MjgP82cd07nDeMHFlDY4
	 0L6521MmbQiddSVG5mnPIVVJc/YnjI/4EfhqxMfxMtiy/pO8MeIdaeQxBXyWb6Jo3t5ze
	 Uj+gCF/PlT8jJicsfBY+9QL1QrmNIewJik29Q8WqUtNEHbxWEyBmZGiFWCDn3YA8U2pzX
	 SHkuCNy6HsqOmaw3HTzXa10QOBfgBGedq3/XbQ5V6dr5db4qggEmcd+lvH6kbnwgsfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Bt81h80h;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9ED606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 06:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Bt81h80h
X-UUID: 1f255d5ceee311f1b9cf3d4034dccee2-20261203
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=aLN7qZ2sF65qkpZ5k6xh7ZLeKLruF6tEJagC8fJZlm4=;
	b=Bt81h80huvJjLTDcuy8maTlv/5hEXRazxvMhLpt/qELKHnwPNyUwKG289JzIUMqoGjoXfBDaTf5A96T5ZL5/RH7L7nBf++JkMEHoNy1Gog3Zx2B8sWRkudSbsf80qQFiLBpXECRncpM1qAdd7mZr+MR3f/cdkwkEpBsJ+bmz3Sk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:21ea27e8-7bc8-4745-819c-e6fe6eaddfbe,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9870e3fe-3954-4ac1-a912-01015925fe8e,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1f255d5ceee311f1b9cf3d4034dccee2-20261203
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <mtk10484@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1397712382; Thu, 03 Dec 2026 14:31:07 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 14:31:06 +0800
Received: from mediatek.com (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 14:31:06 +0800
Received: by mediatek.com (Postfix, from userid 10010484)
	id 03B7820267; Thu,  3 Dec 2026 14:31:06 +0800 (CST)
From: Anthony Liu <anthony.liu@mediatek.com>
To: <anthony.liu@mediatek.com>
CC: <Emery.Hsin@mediatek.com>, <Jb.Tsai@mediatek.com>,
	<Leon.Yen@mediatek.com>, <Litien.Chang@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <Ryder.Lee@mediatek.com>, <Sean.Wang@mediatek.com>,
	<kun.wu@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<lorenzo@kernel.org>, <nbd@nbd.name>
Subject: [PATCH v2 1/2] wifi: mt76: init chan pointer to aovid unexpected behavior
Date: Thu, 3 Dec 2026 14:31:03 +0800
Message-ID: <20261203063103.2114231-1-anthony.liu@mediatek.com>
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
---
Change in v2:
	No change, try to keep patchwork series
