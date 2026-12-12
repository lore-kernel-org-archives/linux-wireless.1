Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109063;
	b=aSVhNcP8hZYKuCepntPCm7LRKNFi6LVaqXVT/w7szFskP1d4Vh8bZJajYO1+UfIwx+iv
	 PCNhLsLaUsa7mFa4G/Get1HzQxylFZPpmsJ5F9jUrKNg8dzMo/gj9L06o6WeolfHdhKbw
	 O9EIxFr2uq0axFnmHubAoPmFKBomb26wTIgaU765PNvrm7Iw0YdjGyzr+x2TpH6x9IIfQ
	 ly4Bldp6mDtLTO7gNKMrmjpkXYqmf45mpWM6URbXKPWSHdV4Di4PkNVFixDS5tnZxOzjZ
	 8ov6hZ5R4SRftI+Z5HgP9AN3MOaaf1MOgv65u81AZ255VrkkDF1ZAk9FcvaTbfZju7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109063;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FCqLkiH/NZJjytxaYB8b/2jkZKbDx/mmXoFr2MNPsbc=;
	b=cX6vZaIwiQbIaGqC6AiuOWZSZnjUZLADsaCsBMpydJ32MYTlv+ez+1skqdiJpCtt73As
	 EZGXfCEJ9+fOzZo2Oe1pAHmWKNiO5cZpVd/OYhUz9HCrGrJsquuRQZjp98HZO42pNHFjM
	 0afSYbZ2OymU/c6xdCvmdyzPigE++IWGmlxhcKaPcNKGUfHYqz5/u0kVRsVKqdHD63uga
	 Y8wATaQrCLlBmETPrN/SbZX9y8heCj2jGTFRUDKTZyTrPnDcTlmMzplzfdVIALFeYwdln
	 ZsYtIkIU+3mesbsw4AinX741d6PQLwbC+lWWkIlNVWOInhUiSjWCH3kf0MH8OZRj04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=tgzSkYxi;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23747606A335
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23747606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=tgzSkYxi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=FCqLkiH/NZJjytxaYB8b/2jkZKbDx/mmXoFr2MNPsbc=; b=tgzSkYxiHJKbZntZQZYPVVGVKK
	VFEzXhoOyC/B61leUojg/Z8+RmcKxpt56FAs3sVRPoDPiL3s2sqrbhCtElyXubunRjMPcM7uMFrzD
	EoBHBgjsZZkDhjlror5p2O9JyuynMRz78ZHjWkXZeZ4CUj2OHEkNU4GjXoxCtgQXrJ44=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA0-0025QI-1q
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:40 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 04/18] wifi: mt76: hold the TXQs of a wcid at a limit of frames in flight
Date: Sat, 12 Dec 2026 21:57:24 +0100
Message-ID: <20261212205738.3482172-4-nbd@nbd.name>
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

The WA firmware of mt7986 and mt7981 drops the frames of a station in
TWT operation above a limit of frames in flight. mt76 has no count of
the frames in flight of a wcid that a driver could hold at such a limit.

For drivers that set MT_DRV_TX_INFLIGHT_LIMIT, count the frames in
flight of a station on its primary wcid, and hold the TXQs of the
station while the count is at the limit that the driver sets. A
completion below the limit, and a raised or removed limit, schedule the
TXQs again.

Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt76.h |   5 +
 drivers/net/wireless/mediatek/mt76/tx.c   | 116 ++++++++++++++++------
 2 files changed, 88 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 5aab0d3c4e7d..840402f47358 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -399,6 +399,7 @@ struct mt76_wcid {
 	struct mt76_rx_tid __rcu *aggr[IEEE80211_NUM_TIDS];
 
 	atomic_t non_aql_packets;
+	atomic_t tx_inflight;
 	unsigned long flags;
 
 	struct ewma_signal rssi;
@@ -424,6 +425,7 @@ struct mt76_wcid {
 	u8 rx_key_pn[IEEE80211_NUM_TIDS + 1][6];
 	struct mt76_rx_group_pn *rx_group_pn;
 	u16 cipher;
+	u16 tx_inflight_limit;
 
 	u32 tx_info;
 	bool sw_iv;
@@ -561,6 +563,7 @@ struct mt76_hw_cap {
 #define MT_DRV_IGNORE_TXS_FAILED	BIT(6)
 #define MT_DRV_HW_PS_BUFFERING		BIT(7)
 #define MT_DRV_KEEP_REPLAYED_STA	BIT(8)
+#define MT_DRV_TX_INFLIGHT_LIMIT	BIT(9)
 
 struct mt76_driver_ops {
 	u32 drv_flags;
@@ -1616,6 +1619,8 @@ void mt76_release_buffered_frames(struct ieee80211_hw *hw,
 				  bool more_data);
 void mt76_sta_ps_transition(struct mt76_dev *dev, struct mt76_wcid *wcid,
 			    bool ps);
+void mt76_wcid_tx_limit_set(struct mt76_dev *dev, struct mt76_wcid *wcid,
+			    u16 limit);
 bool mt76_has_tx_pending(struct mt76_phy *phy);
 int mt76_update_channel(struct mt76_phy *phy);
 void mt76_update_survey(struct mt76_phy *phy);
diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index 4dde5cbd1cf6..d627b17032ad 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -236,6 +236,43 @@ mt76_tx_status_check(struct mt76_dev *dev, bool flush)
 }
 EXPORT_SYMBOL_GPL(mt76_tx_status_check);
 
+static void
+mt76_sta_txq_schedule(struct mt76_dev *dev, struct mt76_wcid *wcid)
+{
+	struct ieee80211_sta *sta = wcid_to_sta(wcid);
+	struct ieee80211_hw *hw;
+	int i;
+
+	if (!sta)
+		return;
+
+	hw = mt76_phy_hw(dev, wcid->phy_idx);
+	for (i = 0; i < ARRAY_SIZE(sta->txq); i++)
+		if (sta->txq[i])
+			ieee80211_schedule_txq(hw, sta->txq[i]);
+	mt76_worker_schedule(&dev->tx_worker);
+}
+
+static void
+mt76_tx_check_inflight(struct mt76_dev *dev, struct mt76_wcid *wcid)
+{
+	int pending;
+	u16 limit;
+
+	if (!wcid || !(dev->drv->drv_flags & MT_DRV_TX_INFLIGHT_LIMIT))
+		return;
+
+	wcid = mt76_wcid_primary(wcid);
+
+	pending = atomic_dec_return(&wcid->tx_inflight);
+	if (pending < 0)
+		atomic_cmpxchg(&wcid->tx_inflight, pending, 0);
+
+	limit = READ_ONCE(wcid->tx_inflight_limit);
+	if (limit && pending == limit - 1)
+		mt76_sta_txq_schedule(dev, wcid);
+}
+
 static void
 mt76_tx_check_non_aql(struct mt76_dev *dev, struct mt76_wcid *wcid,
 		      struct sk_buff *skb)
@@ -282,21 +319,11 @@ void __mt76_tx_complete_skb(struct mt76_dev *dev, u16 wcid_idx, struct sk_buff *
 
 	wcid = __mt76_wcid_ptr(dev, wcid_idx);
 	mt76_tx_check_non_aql(dev, wcid, skb);
+	mt76_tx_check_inflight(dev, wcid);
 
 	if (wcid && (dev->drv->drv_flags & MT_DRV_HW_PS_BUFFERING) &&
-	    test_bit(MT_WCID_FLAG_PS, &wcid->flags)) {
-		struct ieee80211_sta *sta = wcid_to_sta(wcid);
-
-		if (sta) {
-			struct ieee80211_hw *hw = mt76_phy_hw(dev, wcid->phy_idx);
-			int i;
-
-			for (i = 0; i < ARRAY_SIZE(sta->txq); i++)
-				if (sta->txq[i])
-					ieee80211_schedule_txq(hw, sta->txq[i]);
-			mt76_worker_schedule(&dev->tx_worker);
-		}
-	}
+	    test_bit(MT_WCID_FLAG_PS, &wcid->flags))
+		mt76_sta_txq_schedule(dev, wcid);
 
 #ifdef CONFIG_NL80211_TESTMODE
 	if (mt76_is_testmode_skb(dev, skb, &hw)) {
@@ -346,8 +373,10 @@ __mt76_tx_queue_skb(struct mt76_phy *phy, int qid, struct sk_buff *skb,
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
 	struct mt76_queue *q = phy->q_tx[qid];
 	struct mt76_dev *dev = phy->dev;
+	struct mt76_wcid *primary;
 	bool non_aql;
 	int pending;
+	u16 limit;
 	int idx;
 
 	non_aql = !info->tx_time_est;
@@ -357,11 +386,20 @@ __mt76_tx_queue_skb(struct mt76_phy *phy, int qid, struct sk_buff *skb,
 
 	q->entry[idx].wcid = wcid->idx;
 
+	/* the hardware can report the completion on a different link */
+	primary = mt76_wcid_primary(wcid);
+
+	if (dev->drv->drv_flags & MT_DRV_TX_INFLIGHT_LIMIT) {
+		pending = atomic_inc_return(&primary->tx_inflight);
+		limit = READ_ONCE(primary->tx_inflight_limit);
+		if (stop && limit && pending >= limit)
+			*stop = true;
+	}
+
 	if (!non_aql)
 		return idx;
 
-	/* the hardware can report the completion on a different link */
-	pending = atomic_inc_return(&mt76_wcid_primary(wcid)->non_aql_packets);
+	pending = atomic_inc_return(&primary->non_aql_packets);
 	if (stop && pending >= MT_MAX_NON_AQL_PKT)
 		*stop = true;
 
@@ -532,6 +570,19 @@ mt76_txq_stopped(struct mt76_queue *q)
 	       q->queued + MT_TXQ_FREE_THR >= q->ndesc;
 }
 
+static bool
+mt76_wcid_tx_held(struct mt76_wcid *wcid)
+{
+	u16 limit;
+
+	wcid = mt76_wcid_primary(wcid);
+	if (atomic_read(&wcid->non_aql_packets) >= MT_MAX_NON_AQL_PKT)
+		return true;
+
+	limit = READ_ONCE(wcid->tx_inflight_limit);
+	return limit && atomic_read(&wcid->tx_inflight) >= limit;
+}
+
 static int
 mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 		    struct mt76_txq *mtxq, struct mt76_wcid *wcid)
@@ -552,8 +603,7 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 			return 0;
 	}
 
-	if (atomic_read(&mt76_wcid_primary(wcid)->non_aql_packets) >=
-	    MT_MAX_NON_AQL_PKT)
+	if (mt76_wcid_tx_held(wcid))
 		return 0;
 
 	skb = mt76_txq_dequeue(phy, mtxq);
@@ -653,8 +703,7 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 			continue;
 		}
 
-		if (atomic_read(&mt76_wcid_primary(wcid)->non_aql_packets) >=
-		    MT_MAX_NON_AQL_PKT)
+		if (mt76_wcid_tx_held(wcid))
 			continue;
 		if (dev->queue_ops->tx_cleanup &&
 		    q->queued + 2 * MT_TXQ_FREE_THR >= q->ndesc) {
@@ -912,10 +961,6 @@ EXPORT_SYMBOL_GPL(mt76_stop_tx_queues);
 void mt76_sta_ps_transition(struct mt76_dev *dev, struct mt76_wcid *wcid,
 			    bool ps)
 {
-	struct ieee80211_sta *sta;
-	struct ieee80211_hw *hw;
-	int i;
-
 	if (ps) {
 		set_bit(MT_WCID_FLAG_PS, &wcid->flags);
 		mt76_worker_schedule(&dev->tx_worker);
@@ -923,19 +968,24 @@ void mt76_sta_ps_transition(struct mt76_dev *dev, struct mt76_wcid *wcid,
 	}
 
 	clear_bit(MT_WCID_FLAG_PS, &wcid->flags);
-
-	sta = wcid_to_sta(wcid);
-	if (!sta)
-		return;
-
-	hw = mt76_phy_hw(dev, wcid->phy_idx);
-	for (i = 0; i < ARRAY_SIZE(sta->txq); i++)
-		if (sta->txq[i])
-			ieee80211_schedule_txq(hw, sta->txq[i]);
-	mt76_worker_schedule(&dev->tx_worker);
+	mt76_sta_txq_schedule(dev, wcid);
 }
 EXPORT_SYMBOL_GPL(mt76_sta_ps_transition);
 
+void mt76_wcid_tx_limit_set(struct mt76_dev *dev, struct mt76_wcid *wcid,
+			    u16 limit)
+{
+	u16 prev;
+
+	wcid = mt76_wcid_primary(wcid);
+	prev = READ_ONCE(wcid->tx_inflight_limit);
+	WRITE_ONCE(wcid->tx_inflight_limit, limit);
+
+	if (prev && (!limit || limit > prev))
+		mt76_sta_txq_schedule(dev, wcid);
+}
+EXPORT_SYMBOL_GPL(mt76_wcid_tx_limit_set);
+
 void mt76_wake_tx_queue(struct ieee80211_hw *hw, struct ieee80211_txq *txq)
 {
 	struct mt76_phy *phy = hw->priv;
-- 
2.47.3

