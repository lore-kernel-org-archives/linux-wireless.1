Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422970;
	b=lPmeqXzUkwO3JKn3kKyo2bKoDWdHMYCf6QX3PDhUcnzAFD9SWiKR6Sk9NryeHEaKWUqx
	 6zbxe2nk2cBTZ8Gx3edM3H+apeXmBpNLZVHfkrhEq3SeTYq+3ErRDdsbabZqaBR6yC7Cj
	 RBnIkyVLj4ISkeOknRA04sXAjpFfEaEVbj1kjv/dZ+8dA1NX+zK1hXbpzrSoIjJtGP8Mf
	 3YNYWpGomrqB6AbJpCOqHtvBPjnlT+MBPp0fNK9UtaxNRThI6BYvdYeZeTOfeaY1qLIkD
	 5tT08ZWHVZu8+TUPDNhuaMHAQu8CvTFInnVraDjzhwT53wiLBqPoz7MzhmdqSzh72aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422970;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aNlR0pgPqYndPrBuIKgD8m5zwpx5VV8ICIsAWsiu/fs=;
	b=on+tYFMc4VJxmwAkZG/VcKJaCTTHVjPWET6Bky3K3Bm2/BX3+Jqp/VlYlqLqvKy5saM+
	 If/Nz3NNNk82c2GvFl4fr3pukK8LeH9y9I86Esm3S3SHFSWZ86UqGoZ6kzLdbwyH54/W9
	 zDE42YSCJU6GAz1UCd9nMXiYTKnw0u5ivuq30/LsBnAno0aeRxFVZXaaQnNzuTJO9UbjN
	 OMGVT/szIbEYnFw0NGY6aPwkgQK7FZ4N4vpBTXRmbk5MMmpQgreHJ+3L4C2Rio3+EVPci
	 PoFl04S00zB3fgyL3CxOgQPDZr+cByEMKNRwKojT1Mid7MSUWV3/RmM1v8v/sitQp+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=dWshh8yB;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84DB606A321
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=dWshh8yB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=aNlR0pgPqYndPrBuIKgD8m5zwpx5VV8ICIsAWsiu/fs=;
	t=1797422969; x=1798632569; b=dWshh8yBEQGz7EZX2upgDuWQ5CHUPymXuh5oizhpuJ0TY0p
	xizY6yYehUn7A+86he/IGRHxK7Ypugy4nllI1z6HwFw6DCstBIjgqy5iPo6xQxdifDDtnRdgRtsLR
	a/NIMVniiquDU+7lfVaQh0p3bdCyiwMWaQJ9Pg7Jr74XB/Hc7Py9qmn6/KtDUI6yw0G9fIMzeodFT
	91Md4hZLfbFqtLwxprTW5ydyOTb25duSJRhcn3rfPp75R84JILbPUDwpDlVTPbEnC/BnOtIjLePEQ
	JnpfegOwMD72KzByVAqvHElPjko8CReLUdl8/P/6XPKALPWd3PumJB4DuQbDK6QA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnoz-00000002aom-2uGS;
	Wed, 16 Dec 2026 13:09:26 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 09/30] wifi: mac80211: release frames from TXQs to PS stations
Date: Wed, 16 Dec 2026 13:07:10 +0100
Message-ID: <20261216130817.a598695b7287.I1496b121c9b032e6b9e38938c35b262567c047e3@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216120817.121243-32-johannes@sipsolutions.net>
References: <20261216120817.121243-32-johannes@sipsolutions.net>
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

From: Johannes Berg <johannes.berg@intel.com>

When a station goes to sleep, frames may be on its TXQs.
These are indicated in the TIM but for most drivers are
never released. Since the goal is to buffer frames on
TXQs start here by releasing them when requested by the
station.

Also consider them for the more-data bit, and document this.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 include/net/mac80211.h     |  11 +++-
 net/mac80211/ieee80211_i.h |   2 +
 net/mac80211/sta_info.c    | 116 +++++++++++++++++++++++++++++++------
 net/mac80211/tx.c          |  29 ++++++++--
 4 files changed, 132 insertions(+), 26 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index e2355317abd3..e5b8e69c64c6 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -3779,7 +3779,8 @@ void ieee80211_purge_tx_queue(struct ieee80211_hw *hw,
  * the station sends a PS-Poll or a uAPSD trigger frame, mac80211
  * will inform the driver of this with the @allow_buffered_frames
  * callback; this callback is optional. mac80211 will then transmit
- * the frames as usual and set the %IEEE80211_TX_CTL_NO_PS_BUFFER
+ * the frames, including frames it took from the station's TXQs,
+ * via the @tx callback and set the %IEEE80211_TX_CTL_NO_PS_BUFFER
  * on each frame. The last frame in the service period (or the only
  * response to a PS-Poll) also has %IEEE80211_TX_STATUS_EOSP set to
  * indicate that it ends the service period; as this frame must have
@@ -3817,6 +3818,12 @@ void ieee80211_purge_tx_queue(struct ieee80211_hw *hw,
  * from are ignored since mac80211 doesn't know how many frames the
  * buffers for those TIDs contain.
  *
+ * If the driver doesn't implement @allow_buffered_frames, the TIDs passed
+ * to @release_buffered_frames also include those with frames on the
+ * station's TXQs, and the driver should release these by dequeuing them
+ * with ieee80211_tx_dequeue(). Otherwise, mac80211 releases the frames
+ * on the TXQs itself, in a separate service period.
+ *
  * If the driver also implement GO mode, where absence periods may
  * shorten service periods (or abort PS-Poll responses), it must
  * filter those response frames except in the case of frames that
@@ -4516,6 +4523,8 @@ struct ieee80211_prep_tx_info {
  *	more-data bit must always be set.
  *	The @tids parameter tells the driver which TIDs to release frames
  *	from, for PS-poll it will always have only a single bit set.
+ *	If @allow_buffered_frames isn't implemented, frames for these TIDs
+ *	may also be on the station's TXQs and should be released from there.
  *	In the case this is used for a PS-poll initiated release, the
  *	@num_frames parameter will always be 1 so code can be shared. In
  *	this case the driver must also set %IEEE80211_TX_STATUS_EOSP flag
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index 61f4593a093a..c9e173767870 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2784,6 +2784,8 @@ void ieee80211_txq_teardown_flows(struct ieee80211_local *local);
 void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
 			struct sta_info *sta,
 			struct txq_info *txq, int tid);
+struct sk_buff *ieee80211_tx_dequeue_ps_release(struct ieee80211_local *local,
+						struct txq_info *txqi);
 void ieee80211_txq_purge(struct ieee80211_local *local,
 			 struct txq_info *txqi);
 void ieee80211_purge_sta_txqs(struct sta_info *sta);
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index db7c97c6a737..df1ecc27fd0a 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2225,6 +2225,7 @@ ieee80211_sta_ps_more_data(struct sta_info *sta, u8 ignored_acs,
 			   enum ieee80211_frame_release_type reason,
 			   unsigned long driver_release_tids)
 {
+	unsigned long buffered_tids;
 	int ac;
 
 	/* If the driver has data on more than one TID then
@@ -2236,26 +2237,99 @@ ieee80211_sta_ps_more_data(struct sta_info *sta, u8 ignored_acs,
 	    hweight16(driver_release_tids) > 1)
 		return true;
 
+	buffered_tids = sta->driver_buffered_tids |
+			ieee80211_sta_txq_buffered_tids(sta);
+	buffered_tids &= ~driver_release_tids;
+
 	for (ac = 0; ac < IEEE80211_NUM_ACS; ac++) {
 		if (ignored_acs & ieee80211_ac_to_qos_mask[ac])
 			continue;
 
 		if (!skb_queue_empty(&sta->tx_filtered[ac]) ||
-		    !skb_queue_empty(&sta->ps_tx_buf[ac]))
+		    !skb_queue_empty(&sta->ps_tx_buf[ac]) ||
+		    buffered_tids & ieee80211_tids_for_ac(ac))
 			return true;
 	}
 
 	return false;
 }
 
+static bool ieee80211_sta_ps_from_txqs(const struct sta_info *sta)
+{
+	struct ieee80211_local *local = sta->local;
+
+	if (sta->sdata->vif.offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED)
+		return false;
+
+	return !local->ops->release_buffered_frames ||
+	       local->ops->allow_buffered_frames;
+}
+
+/* multiple fragments count as a single buffer unit (BU) */
+static bool ieee80211_sta_ps_frame_ends_bu(struct sk_buff *skb)
+{
+	struct ieee80211_hdr *hdr = (void *)skb->data;
+
+	if (IEEE80211_SKB_CB(skb)->flags & IEEE80211_TX_CTL_HW_80211_ENCAP)
+		return true;
+
+	return !ieee80211_has_morefrags(hdr->frame_control);
+}
+
+static int ieee80211_sta_ps_dequeue_txqs(const struct sta_info *sta,
+					 unsigned long tids, int n_frames,
+					 struct sk_buff_head *frames)
+{
+	struct ieee80211_local *local = sta->local;
+
+	local_bh_disable();
+	rcu_read_lock();
+
+	while (n_frames > 0 && tids) {
+		int tid = find_highest_prio_tid(tids);
+		struct txq_info *txq;
+		struct sk_buff *skb;
+
+		txq = to_txq_info(sta->sta.txq[tid]);
+		skb = ieee80211_tx_dequeue_ps_release(local, txq);
+		if (!skb) {
+			tids &= ~BIT(tid);
+			continue;
+		}
+
+		__skb_queue_tail(frames, skb);
+		if (ieee80211_sta_ps_frame_ends_bu(skb))
+			n_frames--;
+	}
+
+	rcu_read_unlock();
+	local_bh_enable();
+
+	return n_frames;
+}
+
+static int ieee80211_sta_ps_dequeue(struct sk_buff_head *queue, int n_frames,
+				    struct sk_buff_head *frames)
+{
+	struct sk_buff *skb;
+
+	while (n_frames > 0 && (skb = skb_dequeue(queue))) {
+		__skb_queue_tail(frames, skb);
+		n_frames--;
+	}
+
+	return n_frames;
+}
+
 static void
 ieee80211_sta_ps_get_frames(struct sta_info *sta, int n_frames, u8 ignored_acs,
 			    enum ieee80211_frame_release_type reason,
 			    struct sk_buff_head *frames,
-			    unsigned long txq_buffered_tids,
 			    unsigned long *driver_release_tids)
 {
+	unsigned long txq_buffered_tids = ieee80211_sta_txq_buffered_tids(sta);
 	struct ieee80211_sub_if_data *sdata = sta->sdata;
+	bool from_txqs = ieee80211_sta_ps_from_txqs(sta);
 	struct ieee80211_local *local = sdata->local;
 	int ac;
 
@@ -2274,25 +2348,27 @@ ieee80211_sta_ps_get_frames(struct sta_info *sta, int n_frames, u8 ignored_acs,
 		if (skb_queue_empty(frames)) {
 			*driver_release_tids |=
 				sta->driver_buffered_tids & tids;
-			*driver_release_tids |= txq_buffered_tids & tids;
+			if (!from_txqs)
+				*driver_release_tids |= txq_buffered_tids & tids;
 		}
 
 		if (!*driver_release_tids) {
-			struct sk_buff *skb;
+			int remaining;
 
-			while (n_frames > 0) {
-				skb = skb_dequeue(&sta->tx_filtered[ac]);
-				if (!skb) {
-					skb = skb_dequeue(
-						&sta->ps_tx_buf[ac]);
-					if (skb)
-						local->total_ps_buffered--;
-				}
-				if (!skb)
-					break;
-				n_frames--;
-				__skb_queue_tail(frames, skb);
+			n_frames = ieee80211_sta_ps_dequeue(&sta->tx_filtered[ac],
+							    n_frames, frames);
+			if (from_txqs) {
+				unsigned long txq_tids = txq_buffered_tids & tids;
+				n_frames = ieee80211_sta_ps_dequeue_txqs(sta,
+									 txq_tids,
+									 n_frames,
+									 frames);
 			}
+
+			remaining = n_frames;
+			n_frames = ieee80211_sta_ps_dequeue(&sta->ps_tx_buf[ac],
+							    n_frames, frames);
+			local->total_ps_buffered -= remaining - n_frames;
 		}
 
 		/* If we have more frames buffered on this AC, then abort the
@@ -2302,6 +2378,10 @@ ieee80211_sta_ps_get_frames(struct sta_info *sta, int n_frames, u8 ignored_acs,
 		if (!skb_queue_empty(&sta->tx_filtered[ac]) ||
 		    !skb_queue_empty(&sta->ps_tx_buf[ac]))
 			break;
+
+		if (from_txqs &&
+		    ieee80211_sta_txq_buffered_tids(sta) & tids)
+			break;
 	}
 }
 
@@ -2322,9 +2402,7 @@ ieee80211_sta_ps_deliver_response(struct sta_info *sta,
 	__skb_queue_head_init(&frames);
 
 	ieee80211_sta_ps_get_frames(sta, n_frames, ignored_acs, reason,
-				    &frames,
-				    ieee80211_sta_txq_buffered_tids(sta),
-				    &driver_release_tids);
+				    &frames, &driver_release_tids);
 
 	more_data = ieee80211_sta_ps_more_data(sta, ignored_acs, reason, driver_release_tids);
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index a6f05991fddb..f9878525f386 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -3918,8 +3918,9 @@ static bool ieee80211_drop_unauth_port(struct ieee80211_tx_data *tx)
 	return true;
 }
 
-struct sk_buff *ieee80211_tx_dequeue(struct ieee80211_hw *hw,
-				     struct ieee80211_txq *txq)
+static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
+					      struct ieee80211_txq *txq,
+					      bool ps_release)
 {
 	struct ieee80211_local *local = hw_to_local(hw);
 	struct txq_info *txqi = container_of(txq, struct txq_info, txq);
@@ -3937,13 +3938,17 @@ struct sk_buff *ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 
 	WARN_ON_ONCE(softirq_count() == 0);
 
-	if (!ieee80211_txq_airtime_check(hw, txq))
+	if (!ps_release && !ieee80211_txq_airtime_check(hw, txq))
 		return NULL;
 
 begin:
-	spin_lock_irqsave(&local->queue_stop_reason_lock, flags);
-	q_stopped = local->queue_stop_reasons[q];
-	spin_unlock_irqrestore(&local->queue_stop_reason_lock, flags);
+	if (ps_release) {
+		q_stopped = false;
+	} else {
+		spin_lock_irqsave(&local->queue_stop_reason_lock, flags);
+		q_stopped = local->queue_stop_reasons[q];
+		spin_unlock_irqrestore(&local->queue_stop_reason_lock, flags);
+	}
 
 	if (unlikely(q_stopped)) {
 		/* mark for waking later */
@@ -4110,8 +4115,20 @@ struct sk_buff *ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 
 	return skb;
 }
+
+struct sk_buff *ieee80211_tx_dequeue(struct ieee80211_hw *hw,
+				     struct ieee80211_txq *txq)
+{
+	return __ieee80211_tx_dequeue(hw, txq, false);
+}
 EXPORT_SYMBOL(ieee80211_tx_dequeue);
 
+struct sk_buff *ieee80211_tx_dequeue_ps_release(struct ieee80211_local *local,
+						struct txq_info *txqi)
+{
+	return __ieee80211_tx_dequeue(&local->hw, &txqi->txq, true);
+}
+
 static inline s32 ieee80211_sta_deficit(struct sta_info *sta, u8 ac)
 {
 	struct airtime_info *air_info = &sta->airtime[ac];
-- 
2.56.1

