Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109064;
	b=dAdgrzwe9vRv5dgFRJptd3ifT3M70MnSH/RgJCbzDcUQMO765znoGNVP6XTqsXziSXgS
	 oNfsEb3gXsur2AIHQZZhaNs84KOpAqaqvQ14pkKZaqBpKAY7YKcxXml2V3jEb1AnQgbc6
	 lwvROdSwb/tAX9v3DnTj6xUbGRG0E7wgBztgt9e6uOo9xfHEESNKOeXvsg23cYF/06rIq
	 fZMIOAy7AReN+pWfVJyaQGe7JDSdw/ntEsLnEmuhTaAaYngtNtzivL9PKdSZg68QiHsJ4
	 84t4YiGvAmjJujLPy0alle34KNPT21kHKCVYeOpuw4GrB13C0JRDKw96NWazrsyTldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109064;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c3KrekSfn88ll7cUhsNF1hBJ2XYfpiNzMeY2DQ7TR+Q=;
	b=4TclvVOrX9IKFPTxe0nxo+cDsAl5qKFeNjKVACuKktIrPl0aqErTb9kaYuA3tQBP4m6x
	 STz4GV3gmvCP0cxV7TDLhKchRzWEjcQJ7z3l9FOVFRj8stfVt77wae3usX41ne5p5v1nL
	 gIMRPSVOecuAQ1Ov4ct9h/4j6VqA7x3PckQ3qdzKJWyOBENlWhH37chP5/dWyDjkuAE4G
	 wSlPZwPOt4o5eLrEyF9QURIULZvzhw05fkwmMHD08OqCyrd8sUBg+DLXquxGdBt3ZYTs8
	 RvJduk94PPQEx8vODCffIxmwKiJdckU6fTF57hEJywkzDiCE6HWIJR0YZsd9F0bnu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=OnUnIxJc;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F05606A691
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F05606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=OnUnIxJc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=c3KrekSfn88ll7cUhsNF1hBJ2XYfpiNzMeY2DQ7TR+Q=; b=OnUnIxJc5w0PBSP4ZPzN+TjDQe
	8iU2MkahmKOU0TSkvDHJ9i72HajAF48HW0o/zKbDHFNYTGSFVPsoV6RIOSgz2gFEDjLvZwZB8/Tj6
	8B9Aml6J9RvP+WAjdC+b88Slco3NgeSgb3MjFKjaKofLq05fgT1pn2uvfduyzbgWOGiU=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA1-0025QI-0r
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:41 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 08/18] wifi: mt76: hold a station in power save at 8 frames in flight
Date: Sat, 12 Dec 2026 21:57:28 +0100
Message-ID: <20261212205738.3482172-8-nbd@nbd.name>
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

With MT_DRV_HW_PS_BUFFERING, mt76 sends a dozing station one frame per
TXQ at a time, gated by AQL. The firmware holds that frame until the
station wakes, so each further frame of a wake or a service period waits
for a round trip between host and firmware.

Hold a dozing station at 8 frames in flight instead, through its
in-flight limit, which the drivers set at each PS transition. 8 frames
cover that latency and stay below the drop limit of WA for a dozing
station: 32 on mt7986 and mt7981, 128 on mt7996. The WA of mt7915 does
not limit host frames.

On mt7915, a dozing station with a TWT agreement keeps its TWT limit, as
its frames wait for the next service period. On mt7986 and mt7981 the
limit that WA takes from the PS enter caps it. A STA_REC_BASIC keeps the
limit of a dozing station.

Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt76.h     |  1 +
 .../net/wireless/mediatek/mt76/mt7915/mcu.c   | 36 +++++++++++++++----
 .../wireless/mediatek/mt76/mt7915/mt7915.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7996/mac.c   | 11 +++++-
 .../net/wireless/mediatek/mt76/mt7996/mcu.c   |  4 +--
 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  2 ++
 drivers/net/wireless/mediatek/mt76/tx.c       | 29 ++-------------
 7 files changed, 47 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 840402f47358..6fc3649dcd3e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -25,6 +25,7 @@
 #define MT_SKB_HEAD_LEN		256
 
 #define MT_MAX_NON_AQL_PKT	16
+#define MT_PS_TX_LIMIT		8
 #define MT_TXQ_FREE_THR		32
 
 #define MT76_TOKEN_FREE_THR	64
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
index de2d4100d2de..3e80045173b3 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
@@ -423,11 +423,24 @@ mt7915_mcu_rx_bcc_notify(struct mt7915_dev *dev, struct sk_buff *skb)
 			mt7915_mcu_cca_finish, mphy->hw);
 }
 
+static u16
+mt7915_mcu_ps_limit(struct mt7915_sta *msta, u16 limit, bool v2)
+{
+	if (!msta->twt.tx_limit)
+		return MT_PS_TX_LIMIT;
+
+	if (!v2)
+		return msta->twt.tx_limit;
+
+	return min_not_zero(msta->twt.tx_limit, limit);
+}
+
 static void
 mt7915_mcu_rx_ps_sync(struct mt7915_dev *dev, struct sk_buff *skb)
 {
 	struct mt7915_mcu_ps_notify_v2 *p2 = (void *)skb->data;
 	struct mt7915_mcu_ps_notify *p = (void *)skb->data;
+	struct mt7915_sta *msta;
 	struct mt76_wcid *wcid;
 	u16 wcid_idx, limit;
 	bool v2, ps;
@@ -453,16 +466,24 @@ mt7915_mcu_rx_ps_sync(struct mt7915_dev *dev, struct sk_buff *skb)
 	if (!wcid || !wcid_to_sta(wcid))
 		return;
 
+	msta = container_of(wcid, struct mt7915_sta, wcid);
 	if (limit == MT7915_PS_LIMIT_TWT || limit == MT7915_PS_LIMIT_TWT_MANY) {
-		if (v2)
-			mt76_wcid_tx_limit_set(&dev->mt76, wcid, ps ? limit : 0);
-		if (ps)
-			mt7915_mac_sta_ps_transition(dev, wcid, false);
+		msta->twt.tx_limit = ps ? limit : 0;
+		if (!ps) {
+			bool dozing = test_bit(MT_WCID_FLAG_PS, &wcid->flags);
+
+			mt76_wcid_tx_limit_set(&dev->mt76, wcid,
+					       dozing ? MT_PS_TX_LIMIT : 0);
+			return;
+		}
+
+		mt76_wcid_tx_limit_set(&dev->mt76, wcid, v2 ? limit : 0);
+		mt7915_mac_sta_ps_transition(dev, wcid, false);
 		return;
 	}
 
-	if (!ps)
-		mt76_wcid_tx_limit_set(&dev->mt76, wcid, 0);
+	mt76_wcid_tx_limit_set(&dev->mt76, wcid,
+			       ps ? mt7915_mcu_ps_limit(msta, limit, v2) : 0);
 	mt7915_mac_sta_ps_transition(dev, wcid, ps);
 }
 
@@ -1904,7 +1925,8 @@ int mt7915_mcu_add_sta(struct mt7915_dev *dev, struct ieee80211_vif *vif,
 	if (ret)
 		return ret;
 
-	mt76_wcid_tx_limit_set(&dev->mt76, &msta->wcid, 0);
+	if (!test_bit(MT_WCID_FLAG_PS, &msta->wcid.flags))
+		mt76_wcid_tx_limit_set(&dev->mt76, &msta->wcid, 0);
 
 	return 0;
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h b/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
index 8ba11c457111..e8d4c8ba4692 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mt7915.h
@@ -151,6 +151,7 @@ struct mt7915_sta {
 
 	struct {
 		u8 flowid_mask;
+		u16 tx_limit;
 		struct mt7915_twt_flow flow[MT7915_MAX_STA_TWT_AGRT];
 	} twt;
 };
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 7a33f5ec0551..906f3a4cfc98 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2519,6 +2519,15 @@ mt7996_mac_reset_sta_iter(void *data, struct ieee80211_sta *sta)
 		mt7996_mac_sta_remove_link(dev, sta, i, true);
 }
 
+void mt7996_mac_sta_ps_set(struct mt7996_dev *dev, struct mt76_wcid *wcid,
+			   bool ps)
+{
+	mt76_sta_ps_transition(&dev->mt76, wcid, ps);
+	if (wcid == mt76_wcid_primary(wcid))
+		mt76_wcid_tx_limit_set(&dev->mt76, wcid,
+				       ps ? MT_PS_TX_LIMIT : 0);
+}
+
 static void
 mt7996_mac_reset_sta_ps(struct mt7996_dev *dev)
 {
@@ -2532,7 +2541,7 @@ mt7996_mac_reset_sta_ps(struct mt7996_dev *dev)
 		    !test_bit(MT_WCID_FLAG_PS, &wcid->flags))
 			continue;
 
-		mt76_sta_ps_transition(&dev->mt76, wcid, false);
+		mt7996_mac_sta_ps_set(dev, wcid, false);
 	}
 	rcu_read_unlock();
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 65f2563d856a..4b0b99121bb1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -955,7 +955,7 @@ mt7996_mcu_ps_transition(struct mt7996_dev *dev, u16 wcid_idx, bool ps)
 	if (ps && READ_ONCE(msta_link->twt.flowid_mask))
 		return;
 
-	mt76_sta_ps_transition(&dev->mt76, wcid, ps);
+	mt7996_mac_sta_ps_set(dev, wcid, ps);
 }
 
 static void
@@ -1028,7 +1028,7 @@ mt7996_mcu_rx_ps_sync(struct mt7996_dev *dev, struct sk_buff *skb)
 					continue;
 
 				ps = bitmap[i / 8] & BIT(i % 8);
-				mt76_sta_ps_transition(&dev->mt76, wcid, ps);
+				mt7996_mac_sta_ps_set(dev, wcid, ps);
 			}
 			break;
 		}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index fda43d2ae620..524fb6ceacce 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -953,6 +953,8 @@ void mt7996_mac_work(struct work_struct *work);
 void mt7996_mac_reset_work(struct work_struct *work);
 void mt7996_mac_dump_work(struct work_struct *work);
 void mt7996_mac_sta_rc_work(struct work_struct *work);
+void mt7996_mac_sta_ps_set(struct mt7996_dev *dev, struct mt76_wcid *wcid,
+			   bool ps);
 void mt7996_mac_update_stats(struct mt7996_phy *phy);
 void mt7996_mac_twt_teardown_flow(struct mt7996_dev *dev,
 				  struct mt7996_vif_link *link,
diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index d627b17032ad..f2ffe06c9f6f 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -596,13 +596,6 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 	bool stop = false;
 	int idx;
 
-	if (test_bit(MT_WCID_FLAG_PS, &wcid->flags)) {
-		if (!(dev->drv->drv_flags & MT_DRV_HW_PS_BUFFERING))
-			return 0;
-		if (ieee80211_txq_aql_pending(phy->hw, txq))
-			return 0;
-	}
-
 	if (mt76_wcid_tx_held(wcid))
 		return 0;
 
@@ -621,9 +614,6 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 	if (idx < 0)
 		return idx;
 
-	if (test_bit(MT_WCID_FLAG_PS, &wcid->flags))
-		goto out;
-
 	do {
 		if (test_bit(MT76_RESET, &phy->state) || phy->offchannel)
 			break;
@@ -649,7 +639,6 @@ mt76_txq_send_burst(struct mt76_phy *phy, struct mt76_queue *q,
 		n_frames++;
 	} while (1);
 
-out:
 	spin_lock(&q->lock);
 	dev->queue_ops->kick(dev, q);
 	spin_unlock(&q->lock);
@@ -685,23 +674,9 @@ mt76_txq_schedule_list(struct mt76_phy *phy, enum mt76_txq_id qid)
 
 		q = phy->q_tx[qid];
 
-		if (test_bit(MT_WCID_FLAG_PS, &wcid->flags)) {
-			if (!(dev->drv->drv_flags & MT_DRV_HW_PS_BUFFERING))
-				continue;
-
-			if (!mt76_txq_stopped(q))
-				n_frames = mt76_txq_send_burst(phy, q, mtxq, wcid);
-
-			if (unlikely(n_frames < 0))
-				return n_frames;
-
-			/* an undrainable PS station would starve all others */
-			if (n_frames > 0 || mt76_txq_stopped(q))
-				ieee80211_return_txq(phy->hw, txq, false);
-
-			ret += n_frames;
+		if (test_bit(MT_WCID_FLAG_PS, &wcid->flags) &&
+		    !(dev->drv->drv_flags & MT_DRV_HW_PS_BUFFERING))
 			continue;
-		}
 
 		if (mt76_wcid_tx_held(wcid))
 			continue;
-- 
2.47.3

