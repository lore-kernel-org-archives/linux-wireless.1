Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109062;
	b=KmOvGP3F2dZr6458nwKtO4MD2CO06ufoIbKtr4Up2Nb1zzFt1KpjvrpXqIdv6Q/akp2c
	 6npbZjpEnArmry58eVnVzoj9So0B+bNfGwN/7hEWp3tDbKLuABoSL/RIUpGDIvFcRyzgh
	 I/arPtuXdq9SSVUxvpzXsQpMCzzec+K7dsc6TvmuQW1krwtpU/GNvz2HthY/rI10OlsuL
	 THxXI2pp8pj5JAA/3WbA3OE19nnsIoKcBLkNiyPjAojpNhUHZeUgsV3ElX/x3NPmsSqY2
	 B0oogcHwLzK9/Co8gDJMooyG5HWMicUuEM5lEqbxM91zs4z8D4s+MKjf/L2DNjlv/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109062;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1XV0dPYijJdewOSNkOapkir6E6kB+SL4ejbqdXARQJA=;
	b=eIuFHg+ZTpviaF2KL3mr0bWR9Yj5XKreIAMmHCIg/0R7z0PAyam2mh0cNXZn5zx6lRBB
	 bgxc0LRgHSRzmmCvQbNRE1B40Ru4BLnVqR59O4nhLmVK0FohflFLXWPZ8OkAFvty3McEo
	 pigDZUOkEI5/exJNQCd8/tm3VbOAz1Z/ssHVgscBEHO4t88jsbyQbvxc+4c8g3ABB97wc
	 UHROu0IQQ7Bc7f53VrbyNsIyZRfCUvRHF4fmUuJnlb+P0XeWgZPDlMR8gfGzbQvqo1HcK
	 HUgqaKP/N9qYhH2soniwNoK+nIkUbJbtGCof3dY9bByOUqkUbq9Tk6lQcGjAMe99qCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b="kHba0qE/";
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5DD606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=kHba0qE/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=1XV0dPYijJdewOSNkOapkir6E6kB+SL4ejbqdXARQJA=; b=kHba0qE/zv3WXg5GcoeXrmPZDE
	KD4Z65hBtMu6u8ggb2ztBFj2ETiwbTHdkKTDIX1Ip/DA1+k/5jhC8q2SUnO9yegG8dQ6G8dfnFDS2
	IBJf6VuRfgnQhIKNhmyi+Xi3EPplY4zB8RjD4V2bTkYidwgh0psfIP440N9aETdUR3t4=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA0-0025QI-1H
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:40 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 03/18] wifi: mt76: mt7925: report the end of a ROC that the driver aborts
Date: Sat, 12 Dec 2026 21:57:23 +0100
Message-ID: <20261212205738.3482172-3-nbd@nbd.name>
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

mt7925_roc_abort_sync() and mt7925_abort_roc() end a granted ROC of
mac80211 in the firmware without ieee80211_remain_on_channel_expired().
mac80211 has no timer of its own for a hardware ROC, so the ROC stays on
local->roc_list until the interface goes down: scans are deferred or
fail with -EBUSY, and no further ROC is granted. Reachable via a
Deauthentication from the AP during a ROC, and via
mt7925_mgd_complete_tx().

Report the expiry at each driver abort of a ROC of mac80211, once, like
the work and the reclaim. A cancel needs no report, since
ieee80211_cancel_roc() ends the ROC itself.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Fixes: 45064d19fd3a ("wifi: mt76: mt7925: fix a potential association failure upon resuming")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 38 ++++++++++++-------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index c0e2b4f27ab9..7603bd309d61 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -576,12 +576,14 @@ static void mt7925_roc_abort_all(struct mt792x_phy *phy, u8 token, u8 bss_idx)
 	}
 }
 
-static bool mt7925_roc_clear(struct mt792x_phy *phy)
+static bool mt7925_roc_clear(struct mt792x_phy *phy, bool *report)
 {
 	bool active;
 
 	spin_lock_bh(&phy->roc_lock);
 	active = test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state);
+	if (report)
+		*report = phy->roc_expiry_token == phy->roc_token_id;
 	phy->roc_expiry_token = -1;
 	spin_unlock_bh(&phy->roc_lock);
 
@@ -602,8 +604,9 @@ static bool mt7925_roc_granted(struct mt792x_phy *phy)
 void mt7925_roc_abort_sync(struct mt792x_dev *dev)
 {
 	struct mt792x_phy *phy = &dev->phy;
+	bool report;
 
-	if (!mt7925_roc_clear(phy))
+	if (!mt7925_roc_clear(phy, &report))
 		return;
 
 	timer_delete_sync(&phy->roc_timer);
@@ -611,23 +614,30 @@ void mt7925_roc_abort_sync(struct mt792x_dev *dev)
 	cancel_work(&phy->roc_work);
 
 	mt7925_roc_abort_all(phy, phy->roc_token_id, phy->roc_bss_idx);
+
+	if (report)
+		ieee80211_remain_on_channel_expired(phy->mt76->hw);
 }
 EXPORT_SYMBOL_GPL(mt7925_roc_abort_sync);
 
 static int mt7925_abort_roc(struct mt792x_phy *phy,
-			    struct mt792x_bss_conf *mconf)
+			    struct mt792x_bss_conf *mconf, bool cancel)
 {
+	bool report = false;
 	int err = 0;
 
 	timer_delete_sync(&phy->roc_timer);
 	cancel_work_sync(&phy->roc_work);
 
 	mt792x_mutex_acquire(phy->dev);
-	if (mt7925_roc_clear(phy))
+	if (mt7925_roc_clear(phy, cancel ? NULL : &report))
 		err = mt7925_mcu_abort_roc(phy, mconf->mt76.idx,
 					   phy->roc_token_id);
 	mt792x_mutex_release(phy->dev);
 
+	if (report)
+		ieee80211_remain_on_channel_expired(phy->mt76->hw);
+
 	return err;
 }
 
@@ -727,13 +737,13 @@ static int mt7925_set_roc(struct mt792x_phy *phy,
 
 	err = mt7925_mcu_set_roc(phy, mconf, chan, duration, type, token);
 	if (err < 0) {
-		mt7925_roc_clear(phy);
+		mt7925_roc_clear(phy, NULL);
 		goto out;
 	}
 
 	if (!wait_event_timeout(phy->roc_wait,
 				mt7925_roc_granted(phy), 4 * HZ)) {
-		mt7925_roc_clear(phy);
+		mt7925_roc_clear(phy, NULL);
 		timer_delete_sync(&phy->roc_timer);
 		mt7925_mcu_abort_roc(phy, mconf->mt76.idx, phy->roc_token_id);
 		err = -ETIMEDOUT;
@@ -767,13 +777,13 @@ static int mt7925_set_mlo_roc(struct mt792x_phy *phy,
 
 	err = mt7925_mcu_set_mlo_roc(phy, mconf, sel_links, 5, token);
 	if (err < 0) {
-		mt7925_roc_clear(phy);
+		mt7925_roc_clear(phy, NULL);
 		goto out;
 	}
 
 	if (!wait_event_timeout(phy->roc_wait,
 				mt7925_roc_granted(phy), 4 * HZ)) {
-		mt7925_roc_clear(phy);
+		mt7925_roc_clear(phy, NULL);
 		timer_delete_sync(&phy->roc_timer);
 		mt7925_mcu_abort_roc(phy, mconf->mt76.idx, phy->roc_token_id);
 		err = -ETIMEDOUT;
@@ -807,7 +817,7 @@ static int mt7925_cancel_remain_on_channel(struct ieee80211_hw *hw,
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_phy *phy = mt792x_hw_phy(hw);
 
-	return mt7925_abort_roc(phy, &mvif->bss_conf);
+	return mt7925_abort_roc(phy, &mvif->bss_conf, true);
 }
 
 static int mt7925_set_link_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
@@ -1451,7 +1461,7 @@ mt7925_mac_set_links(struct mt76_dev *mdev, struct ieee80211_vif *vif)
 
 	if (band == NL80211_BAND_2GHZ ||
 	    (band == NL80211_BAND_5GHZ && secondary_band == NL80211_BAND_6GHZ)) {
-		mt7925_abort_roc(mvif->phy, &mvif->bss_conf);
+		mt7925_abort_roc(mvif->phy, &mvif->bss_conf, false);
 
 		mt792x_mutex_acquire(dev);
 
@@ -1513,7 +1523,7 @@ int mt7925_mac_sta_event(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 	if (mvif->roc_join_held && !sta->tdls &&
 	    (ev == MT76_STA_EVENT_AUTHORIZE || ev == MT76_STA_EVENT_DISASSOC)) {
 		mvif->roc_join_held = false;
-		mt7925_abort_roc(mvif->phy, &mvif->bss_conf);
+		mt7925_abort_roc(mvif->phy, &mvif->bss_conf, false);
 	}
 
 	switch (ev) {
@@ -2368,7 +2378,7 @@ mt7925_start_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 
 	/* The FW asserts if the host never aborts a granted request */
 	if (roc_taken)
-		mt7925_abort_roc(mvif->phy, mconf);
+		mt7925_abort_roc(mvif->phy, mconf, false);
 
 	return err;
 }
@@ -2520,7 +2530,7 @@ static void mt7925_mgd_complete_tx(struct ieee80211_hw *hw,
 		return;
 	}
 
-	mt7925_abort_roc(mvif->phy, &mvif->bss_conf);
+	mt7925_abort_roc(mvif->phy, &mvif->bss_conf, false);
 }
 
 static void mt7925_vif_cfg_changed(struct ieee80211_hw *hw,
@@ -3028,7 +3038,7 @@ void mt7925_csa_work(struct work_struct *work)
 	mt792x_mutex_release(dev);
 
 	if (roc_started)
-		mt7925_abort_roc(mvif->phy, mconf);
+		mt7925_abort_roc(mvif->phy, mconf, false);
 
 	ieee80211_chswitch_done(vif, !ret, link_id);
 }
-- 
2.47.3

