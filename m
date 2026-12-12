Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109063;
	b=HMi8hm6nqwWor/zNx6ebzvH7pSVwRLptAMfy3dbGFv/lQySOLx8nGuHQ8C0THX66MgiS
	 NOOWIsFgxKHVM3PzLGj2Tj3PQ6j4nImOEMvTEx8B8rCBzJaDsl3rRFt9naOLvjNKVFhwJ
	 jI30Lku6lAY/DWlMl+N64K0Fi81StYGVYtzA0H6C0indlYgiP8Cikt7ASBsQ1b06q6+f3
	 nGvT8Bv6YuaYRgh37qh/uFiQbMrH0ra/Ku9QRtG9CtSdeY+prjpx3z/PdJXmYxH+VA6Hg
	 eRs20H+cwFbqls/imdeT8m5SUkXWjGk7+JZ2UP15x7XfyAw+i7luEC7jAqDZdlJFn3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109063;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PG1Rldw/ImQ5z3arc//Yl04tuEfE2ejoMipn5zosIA8=;
	b=vKdcEmy8h+mDJe1GtTEJx9HX7LD8JReevIH9THKsygE+dBAeK5c1VlkrJiFc1mpa/YLO
	 KBOdQafe+SzsYNezg68AsQF51ILK8gfr2HKen5zrqRsKH8wua00zKUb+xn2CSCwb/JqFS
	 mrSIDCGYzY6MZjIkNljep7N1dUxEo7p9gE9xA1vEAO4p4kpBEUeJZMqTBbiWT8BcDzeg/
	 OA2Hb+5iLDc1PsOTkQYWPIvLTxYhEyoMEsiGUn7ApwQk7wdyLhqQ4Sytx1CBH5LXS0e8F
	 lv0YybESjD8gvl9WnGyLn9akg+qvhQgZP5KkkP7A319kJR+zKQw1s2jq0rvANm+Zxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=AlGExAXl;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B389606A331
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 20:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B389606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=AlGExAXl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=PG1Rldw/ImQ5z3arc//Yl04tuEfE2ejoMipn5zosIA8=; b=AlGExAXl4E1ahOzxkAPb3rnlqa
	rq+62FKeasY3YHFM+JihxXdV40lyEnQnStBRUhgKhLeg+sgg4GCppuvQMk+wh2Xkt1v41bu+gP32z
	voeNG9g1IroCEp8MgIbn0vdes7hXckPoFUth6HnavM8WtjxCV7HepidCCU1yXuQeU6Zc=;
Received: from p200300cadf12440000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df12:4400::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcUA1-0025QI-1w
	for linux-wireless@vger.kernel.org;
	Sat, 12 Dec 2026 21:57:41 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Subject: [PATCH mt76-next 10/18] wifi: mt76: buffer disconnect frames for stations in power save
Date: Sat, 12 Dec 2026 21:57:30 +0100
Message-ID: <20261212205738.3482172-10-nbd@nbd.name>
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

Since commit dedf2ec30fe4 ("wifi: mt76: fix queue assignment for deauth
packets"), mt76_txq_schedule_pending_wcid() sends every Deauthentication
on the ALTX queue. The hardware sends ALTX frames at once, also to a
station in power save, so a dozing station misses the frame. A
Disassociation waits on the VO queue, but the wake of the station
releases all its AC queues together, and data held on BE can follow the
frame on air.

Where the firmware buffers frames for stations in power save, send a
Disassociation or Deauthentication to a station of an AP interface on
the BE queue. The firmware holds the frame with the data of the station,
and the held BE data leaves before it at the wake. Data held on the
other ACs can still leave after it.

Use the ALTX queue for a station that is in power save for more than a
second with its frames in flight at their limit. Such a station does not
wake for the frame, and its TX status lets user space remove the station
at once, which frees the held frames.

Fixes: dedf2ec30fe4 ("wifi: mt76: fix queue assignment for deauth packets")
Fixes: 891d63837d72 ("wifi: mt76: buffer Disassociation frames for stations in power save")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt76.h |  2 +
 drivers/net/wireless/mediatek/mt76/tx.c   | 52 ++++++++++++++++++++---
 2 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 6fc3649dcd3e..b8bdb0ac56ff 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -402,6 +402,8 @@ struct mt76_wcid {
 	atomic_t non_aql_packets;
 	atomic_t tx_inflight;
 	unsigned long flags;
+	/* jiffies of the power save enter, 0 while awake */
+	unsigned long ps_start;
 
 	struct ewma_signal rssi;
 	int inactive_count;
diff --git a/drivers/net/wireless/mediatek/mt76/tx.c b/drivers/net/wireless/mediatek/mt76/tx.c
index f2ffe06c9f6f..c448b0036855 100644
--- a/drivers/net/wireless/mediatek/mt76/tx.c
+++ b/drivers/net/wireless/mediatek/mt76/tx.c
@@ -5,6 +5,8 @@
 
 #include "mt76.h"
 
+#define MT_TX_PS_GONE_TIMEOUT	HZ
+
 static int
 mt76_txq_get_qid(struct ieee80211_txq *txq)
 {
@@ -744,6 +746,36 @@ mt76_tx_ps_bufferable(struct sk_buff *skb)
 	return ieee80211_is_bufferable_mmpdu(skb);
 }
 
+static bool
+mt76_tx_disconnect_bufferable(struct mt76_dev *dev, struct mt76_wcid *wcid,
+			      struct sk_buff *skb)
+{
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_vif *vif = info->control.vif;
+
+	return (dev->drv->drv_flags & MT_DRV_HW_PS_BUFFERING) && wcid->sta &&
+	       vif && vif->type == NL80211_IFTYPE_AP &&
+	       is_unicast_ether_addr(hdr->addr1) &&
+	       (ieee80211_is_deauth(hdr->frame_control) ||
+		ieee80211_is_disassoc(hdr->frame_control));
+}
+
+static int
+mt76_tx_disconnect_qid(struct mt76_wcid *wcid, struct sk_buff *skb)
+{
+	struct mt76_wcid *primary = mt76_wcid_primary(wcid);
+	unsigned long ps_start = READ_ONCE(primary->ps_start);
+
+	if (ps_start && time_after(jiffies, ps_start + MT_TX_PS_GONE_TIMEOUT) &&
+	    mt76_wcid_tx_held(wcid))
+		return MT_TXQ_PSD;
+
+	skb_set_queue_mapping(skb, IEEE80211_AC_BE);
+
+	return MT_TXQ_BE;
+}
+
 static int
 mt76_txq_schedule_pending_wcid(struct mt76_phy *phy, struct mt76_wcid *wcid,
 			       struct sk_buff_head *head)
@@ -762,12 +794,16 @@ mt76_txq_schedule_pending_wcid(struct mt76_phy *phy, struct mt76_wcid *wcid,
 
 		if ((dev->drv->drv_flags & MT_DRV_HW_MGMT_TXQ) &&
 		    !(info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) &&
-		    !ieee80211_is_data_present(hdr->frame_control) &&
-		    (!(wcid->tx_info & MT_WCID_TX_INFO_SET) ||
-		     !mt76_tx_ps_bufferable(skb) ||
-		     ieee80211_is_deauth(hdr->frame_control) ||
-		     head == &wcid->tx_offchannel))
-			qid = MT_TXQ_PSD;
+		    !ieee80211_is_data_present(hdr->frame_control)) {
+			if (!(wcid->tx_info & MT_WCID_TX_INFO_SET) ||
+			    !mt76_tx_ps_bufferable(skb) ||
+			    head == &wcid->tx_offchannel)
+				qid = MT_TXQ_PSD;
+			else if (mt76_tx_disconnect_bufferable(dev, wcid, skb))
+				qid = mt76_tx_disconnect_qid(wcid, skb);
+			else if (ieee80211_is_deauth(hdr->frame_control))
+				qid = MT_TXQ_PSD;
+		}
 
 		/* NAN unicast mgmt (NAFs) must stay on its AC queue: the
 		 * PSD path maps to the ALTX (force-TX) hardware queue,
@@ -937,11 +973,13 @@ void mt76_sta_ps_transition(struct mt76_dev *dev, struct mt76_wcid *wcid,
 			    bool ps)
 {
 	if (ps) {
-		set_bit(MT_WCID_FLAG_PS, &wcid->flags);
+		if (!test_and_set_bit(MT_WCID_FLAG_PS, &wcid->flags))
+			WRITE_ONCE(wcid->ps_start, jiffies | 1);
 		mt76_worker_schedule(&dev->tx_worker);
 		return;
 	}
 
+	WRITE_ONCE(wcid->ps_start, 0);
 	clear_bit(MT_WCID_FLAG_PS, &wcid->flags);
 	mt76_sta_txq_schedule(dev, wcid);
 }
-- 
2.47.3

