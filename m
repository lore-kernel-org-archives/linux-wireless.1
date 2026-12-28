Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425582;
	b=ybUUZDMdE1ouDze1b2qOMMK2glP7lMKzrwNqrjE4Y5dNl7DJ/U0m1NS+LvJWIVM4L9xU
	 H+tN7F9MZ5GhMOn4mkG4suN9pNBAVO59lfvmzPGcXZzaH9MEbTjZZs9ssbQ2QCnU8VsbX
	 3efpltrQTx8eD3NEIE7zyaV20yQSDYeiwtEsUJ3eVZXl8duSfVuJ/6Bo1cc6VpDlyfB3Q
	 5OrzLA7Sm+dec9HIoLS9W5kHRZwh1Aydu3Xgw0aqEcsecpYFlOJJUm5OQoCgl2TCS0nuf
	 KSs1aQAwqAi+V1+/Iget23bLwXQLchb+dQ9lJo0X34+YwuhPXa/mBdN0o4sagQZvBUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425582;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YzssWYQCrGm5BOKA/UcACWrYCfKILeIyTCNJebiMFDY=;
	b=cpT9TK2VYdekxSDohnt66tyTV4EDKW/5MZMgJnbxv+b+AILQVgvgA2wl8Jdr0HXtjJ7R
	 fyKorwAJ5yvbtssH8fFqnIimUSPIytNUgRuwv/ZbaucSAl9lmjuRoNPkk4TcUXcKbfXyV
	 atu4vtUhu+t0LK8n8KDaFo2voTbq8ATDOkAlOVLLEEpjH6fhiA0+ce4zJXo7Ozup8+06S
	 y5G2X/rZLATyjHEL/JmLrpZXFxGvuIE+Tjl2ww805MbwUntbFiIfjELEj38CdppAQ121X
	 uvbGM/LaCaiApUWl4T7UBw9qxdkzk599QIqANwwm377oDnZQBEJhkuASHbSeog0y3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=oiADCEiC;
	arc=none smtp.remote-ip=95.215.58.55
Received: from out-55.mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA012606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 02:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA012606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=oiADCEiC
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zWljD9OAN0MdzPpADeQRae1CqfIgcFCLIdQq0atvgMs=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425579; v=1; x=1799030379;
 b=oiADCEiChDlU1DMuE1OfBcih5ghIDteVGDbc1la7Zxcbv2zVP15MeuOmhUqsJTFl7uKuS7k+
 cpKcQOHS0SvHJ0ITYGNp1SdUl4wXROsVCmO5K/b1nPChwVN55/myT1nJc1TKpS7XMAE8YmwCIZA
 FL4TNEJ049TQwoO0OaRGyFAXjEJLUHptu0QmV37XTTWOMyMUJSd29QY6Wg2yK73ADEZnGJuPV1e
 +JyIFS6NEPon/qeh0qjn/PpZFd5vu3n6G3d1OXomUoFL8A9DogGO8vvHYyN6nbYaCj6ydDiCKjf
 w9vtRrm/pz9pKDZlq8S4xHiVwC1Uov0XhEiqrxNugRgug==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 98aaca4c2674a28d;
	Mon, 28 Dec 2026 02:39:39 +0000
X-Mizu-Trace-ID: 98aaca4c2674a28d
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	Zhi-Jun You <hujy652@gmail.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH mt76 v2 2/2] wifi: mt76: mt7925: reorder RX frames for firmware block ack sessions
Date: Sun, 27 Dec 2026 19:39:23 -0700
Message-ID: <20261228023923.88006-3-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228023923.88006-1-lucid_duck@justthetip.ca>
References: <20261228023923.88006-1-lucid_duck@justthetip.ca>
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

The firmware also answers the AP's block ack requests itself, so
mac80211 never sees them and never puts the received frames back in
order. Download drops.

The firmware does report each session it starts or stops. Use those
reports to start and stop the reordering.

MT7925 on PCIe, 5 GHz download in Mbit/s:

    patch 1 only    408, 469
    both patches    723, 788, 798, 808

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 87 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 26 ++++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  2 +
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  3 +
 7 files changed, 123 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index 88d3eecd89a1..f15931577a7e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -321,6 +321,8 @@ int mt7925_register_device(struct mt792x_dev *dev)
 #endif
 	skb_queue_head_init(&dev->phy.scan_event_list);
 	skb_queue_head_init(&dev->coredump.msg_list);
+	INIT_WORK(&dev->ba_offload_work, mt7925_ba_offload_work);
+	skb_queue_head_init(&dev->ba_offload_events);
 
 	INIT_WORK(&dev->reset_work, mt7925_mac_reset_work);
 	wiphy_work_init(&dev->reset_vif_work, mt7925_mac_reset_vif_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 7c9928a78af6..885ea6ead6f0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -989,6 +989,11 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 		 * would replace the firmware's at the peer and then time out.
 		 */
 		dev->fw_ba_offload = true;
+		if (test_bit(MT76_STATE_RUNNING, &dev->mphy.state)) {
+			skb_queue_tail(&dev->ba_offload_events, skb);
+			ieee80211_queue_work(mt76_hw(dev), &dev->ba_offload_work);
+			return;
+		}
 		break;
 	case MCU_UNI_EVENT_BSS_BEACON_LOSS:
 		mt7925_mcu_connection_loss_event(dev, skb);
@@ -1027,6 +1032,88 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 	dev_kfree_skb(skb);
 }
 
+static void
+mt7925_mcu_ba_offload_rx(struct mt792x_dev *dev, struct tlv *tlv)
+{
+	struct mt7925_mcu_rx_addba_tlv *addba = (void *)tlv;
+	struct mt7925_mcu_rx_delba_tlv *delba = (void *)tlv;
+	u16 tag = le16_to_cpu(tlv->tag), len = le16_to_cpu(tlv->len);
+	struct mt76_wcid *wcid;
+	u16 idx;
+	u8 tid;
+
+	if (tag == UNI_EVENT_BA_OFFLOAD_RX_ADDBA && len >= sizeof(*addba)) {
+		idx = le16_to_cpu(addba->wlan_idx);
+		tid = addba->tid;
+	} else if (tag == UNI_EVENT_BA_OFFLOAD_RX_DELBA &&
+		   len >= sizeof(*delba)) {
+		idx = le16_to_cpu(delba->wlan_idx);
+		tid = delba->tid;
+	} else {
+		return;
+	}
+
+	if (idx >= MT76_N_WCIDS || tid >= IEEE80211_NUM_TIDS)
+		return;
+
+	mt792x_mutex_acquire(dev);
+	wcid = rcu_dereference_protected(dev->mt76.wcid[idx],
+					 lockdep_is_held(&dev->mt76.mutex));
+	if (wcid && wcid->sta) {
+		struct mt792x_link_sta *mlink;
+
+		/* Reorder on the station's default link, as ampdu_action does */
+		mlink = container_of(wcid, struct mt792x_link_sta, wcid);
+		wcid = &mlink->sta->deflink.wcid;
+
+		if (tag == UNI_EVENT_BA_OFFLOAD_RX_ADDBA)
+			mt76_rx_aggr_start(&dev->mt76, wcid, tid,
+					   le16_to_cpu(addba->ssn) >> 4,
+					   le16_to_cpu(addba->win_size));
+		else
+			mt76_rx_aggr_stop(&dev->mt76, wcid, tid);
+	}
+	mt792x_mutex_release(dev);
+}
+
+static void
+mt7925_mcu_ba_offload_event(struct mt792x_dev *dev, struct sk_buff *skb)
+{
+	struct tlv *tlv;
+	u32 tlv_len;
+
+	if (!skb_pull(skb, sizeof(struct mt7925_mcu_rxd) + 4))
+		return;
+
+	tlv_len = skb->len;
+	tlv = (struct tlv *)skb->data;
+
+	while (tlv_len >= sizeof(*tlv) &&
+	       le16_to_cpu(tlv->len) >= sizeof(*tlv) &&
+	       le16_to_cpu(tlv->len) <= tlv_len) {
+		mt7925_mcu_ba_offload_rx(dev, tlv);
+
+		tlv_len -= le16_to_cpu(tlv->len);
+		tlv = (struct tlv *)((u8 *)tlv + le16_to_cpu(tlv->len));
+	}
+}
+
+/* The firmware reports the receive block ack sessions it agreed to and
+ * tore down. mac80211 never saw those ADDBA requests, so start and stop
+ * the reordering here instead.
+ */
+void mt7925_ba_offload_work(struct work_struct *work)
+{
+	struct mt792x_dev *dev = container_of(work, struct mt792x_dev,
+					      ba_offload_work);
+	struct sk_buff *skb;
+
+	while ((skb = skb_dequeue(&dev->ba_offload_events))) {
+		mt7925_mcu_ba_offload_event(dev, skb);
+		dev_kfree_skb(skb);
+	}
+}
+
 void mt7925_mcu_rx_event(struct mt792x_dev *dev, struct sk_buff *skb)
 {
 	struct mt7925_mcu_rxd *rxd;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index f188a3c67d60..5b59d4f62d64 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -41,6 +41,32 @@ struct mt7925_mcu_rxd {
 	u8 tlv[];
 };
 
+enum {
+	UNI_EVENT_BA_OFFLOAD_RX_ADDBA = 0,
+	UNI_EVENT_BA_OFFLOAD_RX_DELBA = 1,
+	UNI_EVENT_BA_OFFLOAD_TX_ADDBA = 2,
+};
+
+struct mt7925_mcu_rx_addba_tlv {
+	__le16 tag;
+	__le16 len;
+	__le16 wlan_idx;
+	__le16 win_size;
+	__le16 timeout;
+	__le16 ssn;	/* sequence control, the SSN in bits 4-15 */
+	u8 token;
+	u8 tid;
+	u8 rsv[2];
+} __packed;
+
+struct mt7925_mcu_rx_delba_tlv {
+	__le16 tag;
+	__le16 len;
+	__le16 wlan_idx;
+	u8 tid;
+	u8 rsv;
+} __packed;
+
 struct mt7925_mcu_uni_event {
 	u8 cid;
 	u8 pad[3];
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index ee58bad0ea3e..657569b198e7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -440,6 +440,7 @@ void mt7925_mcu_set_suspend_iter(void *priv, u8 *mac,
 void mt7925_connac_mcu_set_suspend_iter(void *priv, u8 *mac,
 					struct ieee80211_vif *vif);
 void mt7925_set_ipv6_ns_work(struct work_struct *work);
+void mt7925_ba_offload_work(struct work_struct *work);
 void mt7925_nan_deferred_work(struct work_struct *work);
 
 int mt7925_mcu_set_sniffer(struct mt792x_dev *dev, struct ieee80211_vif *vif,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index b99d4e148d61..047fc5ff8236 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
@@ -120,6 +120,8 @@ static void mt7925e_unregister_device(struct mt792x_dev *dev)
 	mt76_unregister_device(&dev->mt76);
 	set_bit(MT76_REMOVED, &dev->mphy.state);
 	cancel_work_sync(&dev->reset_work);
+	cancel_work_sync(&dev->ba_offload_work);
+	skb_queue_purge(&dev->ba_offload_events);
 	if (is_mt7928(&dev->mt76))
 		cancel_delayed_work_sync(&dev->perf.work);
 	mt792x_reset_vif_work_cancel(dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index 86ff336c8523..d84ece706b23 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -386,6 +386,8 @@ static void mt7925u_disconnect(struct usb_interface *usb_intf)
 		mt792xu_reset_work_cleanup(dev);
 		cancel_work_sync(&dev->nan_deferred_work);
 		cancel_work_sync(&dev->clear_airtime_work);
+		cancel_work_sync(&dev->ba_offload_work);
+		skb_queue_purge(&dev->ba_offload_events);
 	}
 
 	mt792xu_disconnect(usb_intf);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 8607ea379af2..cbfb79307fb0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -486,6 +486,9 @@ struct mt792x_dev {
 	/* IPv6 addresses for WoWLAN */
 	struct sk_buff_head ipv6_ns_list;
 
+	struct work_struct ba_offload_work;
+	struct sk_buff_head ba_offload_events;
+
 	enum environment_cap country_ie_env;
 	u32 backup_l1;
 	u32 backup_l2;
-- 
2.56.1

