Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346653;
	b=LFFVyOh7Mmbw4GZ5dE2GnDcwba5DyhuqiwaxkqqkHWaYHF/O4cH3oktGbv0MhouUz6T7
	 zhocCsOwvCLczI9/1JGexXn1l/Fcj5nwC6F8EQNTXDPKcB9Lgmvgdu8xUERqupzGoX6TG
	 lN9I9hQT6agVE5qTqvG70AGylBkgf+ub2Ls/K7vFxmz4XTXAhOH5UAC2VBS5oGz8FGJaE
	 elH1V61fwIusjeoJ9lF5JXGA/822pli2bAK0urmkQBM8QU/zDaXROiKAtWVQPrQOtf5kl
	 fcYQcaz6lUSv9FrJkfO/l1HrVlmF7kkWKFk+t1KLlSZ1MiVDkLg/IkzHoBvM7mkYnjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346653;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=17urIf8r90EXqqLkZKUgKEXiTbXoHeJttKe1QUZ86mY=;
	b=XFY/SLbR+OzFMMR8/8BQY13vENe3y1BWfPxog2rtmAo6lmBYdrIxFbAatI8YqL+QaGrh
	 8DZkLp1ag15NvW8HN+FqMcE0Ffvhdop8HPgzB3Sp/rTTEkSuCT8oBnZQcRTWQN800PG5c
	 Xq4+5WyL/KNgwMXbXgzj+mWzZcQpulpzGARNwKMZdmON+pNqRAU7ZFmfFHK0vCnkQ0J3Q
	 gYa8fP3LkyfO5920KQc+E7qPACawgR0WxIZo8ehWpZyymvQuD7QhawxtWm27JLMQCxA3z
	 k28+QuxroZehiAx/xYkjC68ArivxqOX8xoRx6+knEFe7OT5lQ8YmaXFe4+E2ayddcFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KjEtH5vU;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7B060A2602
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B7B060A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KjEtH5vU
X-UUID: d4d52d4af89711f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=17urIf8r90EXqqLkZKUgKEXiTbXoHeJttKe1QUZ86mY=;
	b=KjEtH5vUDcPhEleaRvxmRKKvnP+4Qmj752/wRJcDqVduW5yGBd64qWsKm8RCVkYoZgpYBjBNoo58Ly4It27+H47MQiKQLC0hiwzPe/vxCcUcWmv4XatShOXrYcgCMbTiTgkL2lr1cXOhjcG+PvHMn1n7bO+6npF2ZOScoA4d6oo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:0263173a-83d6-4a81-87e4-ec4bef3eb10f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:63a3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d4d52d4af89711f1b9cf3d4034dccee2-20261215
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 189421811; Tue, 15 Dec 2026 22:57:21 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:21 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:21 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 06/22] wifi: mt76: mt792x: add a gated mt792x_mcu_set_dev_active() helper
Date: Tue, 15 Dec 2026 22:56:55 +0800
Message-ID: <20261215145712.635341-7-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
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

Add a per-link dev_active flag and a wrapper around
mt76_connac_mcu_uni_add_dev() that skips a redundant DEV (de)activation
command and keeps the flag in sync with the firmware DEV state.

This is a preparation patch before the MT7925 MLO DEV (de)activation work.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  5 +++++
 .../net/wireless/mediatek/mt76/mt792x_core.c  | 20 +++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 6529b77e18b2..8ba0db6b45de 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -204,6 +204,7 @@ struct mt792x_bss_conf {
 	struct ewma_rssi rssi;
 	struct ieee80211_tx_queue_params queue_params[IEEE80211_NUM_ACS];
 	unsigned int link_id;
+	bool dev_active;
 
 	bool absent;
 
@@ -761,6 +762,10 @@ void __mt792x_mac_link_bss_remove(struct mt792x_dev *dev,
 void mt792x_mac_link_bss_remove(struct mt792x_dev *dev,
 				struct mt792x_bss_conf *mconf,
 				struct mt792x_link_sta *mlink);
+int mt792x_mcu_set_dev_active(struct mt792x_dev *dev,
+			      struct ieee80211_bss_conf *link_conf,
+			      struct mt792x_bss_conf *mconf,
+			      struct mt76_wcid *wcid, bool enable);
 void mt792x_config_mac_addr_list(struct mt792x_dev *dev);
 int mt792x_mcu_chip_config(struct mt792x_dev *dev, const char *cmd);
 int mt792x_mcu_set_dyn_pcie_gen(struct mt792x_dev *dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_core.c b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
index fc96ea5805c5..9303f3281666 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
@@ -318,6 +318,26 @@ void mt792x_mac_link_bss_remove(struct mt792x_dev *dev,
 }
 EXPORT_SYMBOL_GPL(mt792x_mac_link_bss_remove);
 
+int mt792x_mcu_set_dev_active(struct mt792x_dev *dev,
+			      struct ieee80211_bss_conf *link_conf,
+			      struct mt792x_bss_conf *mconf,
+			      struct mt76_wcid *wcid, bool enable)
+{
+	int ret;
+
+	/* skip a redundant command when already in the requested state */
+	if (mconf->dev_active == enable)
+		return 0;
+
+	ret = mt76_connac_mcu_uni_add_dev(&dev->mphy, link_conf,
+					  &mconf->mt76, wcid, enable);
+	if (!ret)
+		mconf->dev_active = enable;
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(mt792x_mcu_set_dev_active);
+
 void mt792x_remove_interface(struct ieee80211_hw *hw,
 			     struct ieee80211_vif *vif)
 {
-- 
2.45.2

