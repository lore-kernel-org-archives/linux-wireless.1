Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109064;
	b=NS6bbPKGe7Hoqqxm6rMLgtRsKC5la9YleWAFkXUlYbcxM4gkNCRJWwSsxbD2S6osPMw/
	 i0Jsqmy/Jcv57uKANoUY4dbV/oPXhdwaycOwmFi6iwabry3MOSTvOnO1/RaS2NS45K0HU
	 +QgYF3ads+oho+E16gjFWlLxzuOsGvrKckrAu4A/5ZfdTicg1EDHpEmtMwf0+q5/3jIV3
	 LouQtix0xqM5nOONh0aEyNJlu9HLCL0Vl+dWBcTW26fg/KiH1LN70sEmmp+N3hG/DqKFB
	 /iR8CYk3IU+hX3EJhMn6/nBlMv+wdeqHTwkm6XFuFQM36Q8WqS88n6PBWQduGu7/2sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109064;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MeOejtZUeq3fJeeTaHANNfiAQCuPacOVOOy+UuFGbTg=;
	b=QIRu/MUDoBLTEEC4JoYmKaUcxxcB2aofPhIxFs5nij64stcU5hGKNWCOFrwe+R/fjxkz
	 9cmqwq++VfUyVq/pMZgDCpNTHZrAYaq1TOtt88Ij173cCzkpX/1t7jxxysoUUPPrh/crU
	 lbFfa0VLlKv5Xx20vyl2W734dnV4Naftd72An/XNMKy+bRKHPvSF5nQjTQg5FNuEB0yIB
	 hRRQCgXPj0JTIeVcHuI7y6a6dz6f+T3j34xSOe4MVlfL7y4dczxnLw1pPAkIGqFCxUg7N
	 u1NXGjcWwF8Iz2jgvCcKxfVGauo2AeU43Ud3pBpLLFwlH+NOvA9Lvuob6MuD3lLZExg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=sFQhBNds;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DD5606A68A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DD5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=sFQhBNds
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=MeOejtZUeq3fJeeTaHANNfiAQCuPacOVOOy+UuFGbTg=; b=sFQhBNdsWmG/XGXngsMTUQxDMJ
	aPNNbLRsL4acKPYkNT6ZM5mdmtSJYOR7AzDA8wcuoda0mxj4rZcJHrf+Sb7wIzZ3BBy3hviGtonH3
	QiCDCPHRU043AIizakRkOLBwcebwQCpkjs/qFfekaY7RFRDOI28b19ObNyxbq1VE4OnI=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA2-0025QI-0J
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:42 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 13/18] wifi: mt76: mt76x02: stop the calibration work on a channel change
Date: Sat, 12 Dec 2026 21:57:33 +0100
Message-ID: <20261212205738.3482172-13-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212205738.3482172-1-nbd@nbd.name>
References: <20261212205738.3482172-1-nbd@nbd.name>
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

Since commit f4fdd7716290 ("wifi: mt76: partially move channel change
code to core"), mt76x0 and mt76x2 no longer cancel the calibration work
before a channel change. During a scan, the work then calibrates the
scan channel, and each off-channel step of the scan takes longer.

Cancel the calibration work before each channel change.
mt76x02_sw_scan_complete() queues it again when the scan is done.

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/main.c     | 2 +-
 drivers/net/wireless/mediatek/mt76/mt76x02.h         | 1 +
 drivers/net/wireless/mediatek/mt76/mt76x02_util.c    | 8 ++++++++
 drivers/net/wireless/mediatek/mt76/mt76x2/pci_main.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c | 2 +-
 5 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/main.c b/drivers/net/wireless/mediatek/mt76/mt76x0/main.c
index a2763cf648b5..a22ba75a2660 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/main.c
@@ -64,7 +64,7 @@ int mt76x0_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 	struct mt76x02_dev *dev = hw->priv;
 
 	if (changed & IEEE80211_CONF_CHANGE_CHANNEL)
-		mt76_update_channel(&dev->mphy);
+		mt76x02_change_channel(dev);
 
 	mutex_lock(&dev->mt76.mutex);
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02.h b/drivers/net/wireless/mediatek/mt76/mt76x02.h
index da35daeb977a..219c37f18575 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02.h
@@ -199,6 +199,7 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi,
 			   enum mt76_txq_id qid, struct mt76_wcid *wcid,
 			   struct ieee80211_sta *sta,
 			   struct mt76_tx_info *tx_info);
+int mt76x02_change_channel(struct mt76x02_dev *dev);
 void mt76x02_sw_scan_complete(struct ieee80211_hw *hw,
 			      struct ieee80211_vif *vif);
 void mt76x02_sta_ps(struct mt76_dev *dev, struct ieee80211_sta *sta, bool ps);
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index 4784affea140..085a4b395581 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -628,6 +628,14 @@ void mt76x02_remove_hdr_pad(struct sk_buff *skb, int len)
 }
 EXPORT_SYMBOL_GPL(mt76x02_remove_hdr_pad);
 
+int mt76x02_change_channel(struct mt76x02_dev *dev)
+{
+	cancel_delayed_work_sync(&dev->cal_work);
+
+	return mt76_update_channel(&dev->mphy);
+}
+EXPORT_SYMBOL_GPL(mt76x02_change_channel);
+
 void mt76x02_sw_scan_complete(struct ieee80211_hw *hw,
 			      struct ieee80211_vif *vif)
 {
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/pci_main.c b/drivers/net/wireless/mediatek/mt76/mt76x2/pci_main.c
index 7f61f4afbf91..2865e5190e03 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/pci_main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/pci_main.c
@@ -90,7 +90,7 @@ mt76x2_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 	mutex_unlock(&dev->mt76.mutex);
 
 	if (changed & IEEE80211_CONF_CHANGE_CHANNEL)
-		mt76_update_channel(&dev->mphy);
+		mt76x02_change_channel(dev);
 
 	return 0;
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
index 57550ab3b7da..ef83c6e24749 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
@@ -84,7 +84,7 @@ mt76x2u_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 	mutex_unlock(&dev->mt76.mutex);
 
 	if (changed & IEEE80211_CONF_CHANGE_CHANNEL)
-		mt76_update_channel(&dev->mphy);
+		mt76x02_change_channel(dev);
 
 	return err;
 }
-- 
2.47.3

