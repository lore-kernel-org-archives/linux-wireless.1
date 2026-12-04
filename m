Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349949;
	b=WNloPmG/uo7Uia4LM2TimftXni+vbIkMrnulDNwvtp8PmXhgG6B+O96yswfI7tayVCVw
	 42II+FhnHx5Jk2nvxCs2TYk9DTp80L2s9LFDvHxkAEsGcSyLrpGp1cDLemWkvXtJFlQMr
	 tVQsgLPVcpc3FbOr3hrUzZ/HkJ2CkRoIHjY3K8uCsZhEzoHpvYLt/CypxF5ScPf5/0HbB
	 1EtRk45/Wz2Hd4MUNyBbMBRSRXwfe5tHMmTUH1COBXYaMzQaSM4B9GBdO5l5Bg5gnlpm9
	 mQcdAZG2AhyaAHQIdbRSoUgAQVp4FrRAnN4jNZz/QJCHqxrblWUboOQk1hmBSHB5WOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349949;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0S8OwHLucV/nE+v1OnczvU3Y67P+paiT0b3yR1ZW3dg=;
	b=VclQvjejAJMn1r1DSdeaj2vCeLOtycvwoNRLIH2suOZJ8fSD2vKzt7DqFZUJP9jde5BO
	 dv0VowThSYFa9xN0MPqHQKR9Uw1j5RhTgeGq4+I8tWs3J8sad42LcuifKHMbODTQ47oWl
	 kC8ZWtOHZKh5JyYoS+//Z/ZUViixguVISGNXBrG8zVGFP7MKj7kKafifXVMorSLL/TZSB
	 1qFBCIDzANaIafjXc91jc1giiWmxER9ZePlWaAuLCnDu4ESKnFVk2zabbexuiwHM90W93
	 72stbniasiQQum3djiGNqhHKlklbsUXgtpw1SAeMxrzIEhYnRLP2K4TPsPmksSBZSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=emJ5wWY1;
	arc=none smtp.remote-ip=95.215.58.55
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B690606A334
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 02:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B690606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=emJ5wWY1
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sBv6VGT4V61gUwmijZ1NiGnJm1Ox1t/IwtXdtH9g7JQ=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796349946; v=1; x=1796954746;
 b=emJ5wWY156CfgjP51/stzRGlLvz26VLEaanHqe6l8A+7gOD1uLyE8Ub8Fs2Gr68yOUhmC580
 UrZ+XTMI4eAOW/XOtM8YAxquWKRb9MgDalPTPsomf+tCNeZ/USSBPOujybXt+zT6g1sO/SyYZz8
 ixawYf41rNkOXPfraP/TqVzFRzlwm5ZSkIktHq8BrL5bW1bDWoe6iNAc4/ppB1CqY81796ogCqH
 2upl2byP2BAXNhxVGpRrdBe7UqOUpl0wIXoAsYGJyNibmcAECBqP0rDXcZOng6HVpMVpXCQ8ejx
 nCWkwKnYdxO6BB+uxLTUinhGCMjvwALBKVsZeZ6FG+WOg==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 99ed29fd0f50c88c;
	Fri, 04 Dec 2026 02:05:46 +0000
X-Mizu-Trace-ID: 99ed29fd0f50c88c
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: mt76: mt7925: reorder RX frames for firmware block ack sessions
Date: Thu,  3 Dec 2026 19:05:18 -0700
Message-ID: <20261204020518.10166-3-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204020518.10166-1-lucid_duck@justthetip.ca>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca>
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

The firmware also takes the AP's block ack requests itself, so mac80211
never sees them and no reordering is set up. Frames are passed up as
they arrive, and download drops.

Start and stop reordering from the firmware's reports instead, on the
station's default link as the driver does for mac80211's sessions.

Netgear A9000, USB 2, 5 GHz download in Mbit/s:

    patch 1 only    143, 144, 199
    both patches    266 to 272

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 87 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 26 ++++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  5 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  3 +
 7 files changed, 125 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index b8d629f9bbe5..1161e7279f28 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -320,6 +320,8 @@ int mt7925_register_device(struct mt792x_dev *dev)
 #endif
 	skb_queue_head_init(&dev->phy.scan_event_list);
 	skb_queue_head_init(&dev->coredump.msg_list);
+	INIT_WORK(&dev->ba_offload_work, mt7925_ba_offload_work);
+	skb_queue_head_init(&dev->ba_offload_events);
 
 	INIT_WORK(&dev->reset_work, mt7925_mac_reset_work);
 	wiphy_work_init(&dev->reset_vif_work, mt7925_mac_reset_vif_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index b7413da2a2d1..78e8eaf24bec 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -757,6 +757,11 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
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
@@ -792,6 +797,88 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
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
index 7a9005db9c00..6bed898e7609 100644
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
index 09c2ba580e67..53d36eab2f74 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -388,6 +388,7 @@ void mt7925_mcu_set_suspend_iter(void *priv, u8 *mac,
 void mt7925_connac_mcu_set_suspend_iter(void *priv, u8 *mac,
 					struct ieee80211_vif *vif);
 void mt7925_set_ipv6_ns_work(struct work_struct *work);
+void mt7925_ba_offload_work(struct work_struct *work);
 void mt7925_nan_deferred_work(struct work_struct *work);
 
 int mt7925_mcu_set_sniffer(struct mt792x_dev *dev, struct ieee80211_vif *vif,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index e524f9517a75..ac3bf92041df 100644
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
index b1f6ef35fffb..e2e3255587f2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -362,8 +362,11 @@ static void mt7925u_disconnect(struct usb_interface *usb_intf)
 	/* mt792xu_disconnect() ends in mt76_free_device(), so the work has to
 	 * go before it rather than after mt76_unregister_device() as on PCI.
 	 */
-	if (dev)
+	if (dev) {
 		cancel_work_sync(&dev->nan_deferred_work);
+		cancel_work_sync(&dev->ba_offload_work);
+		skb_queue_purge(&dev->ba_offload_events);
+	}
 
 	mt792xu_disconnect(usb_intf);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 23c308ffcb15..a37e82fa3196 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -419,6 +419,9 @@ struct mt792x_dev {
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

