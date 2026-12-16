Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423540;
	b=2SshSBYd48F+kijpFnFHM8ZlJnsdUfASGNvqBtV+tmrIJGa9UQ6e0P+Ll/rDpv+cb5iU
	 U4w69CV6W4f8holg7PdDadyq4T/NPMYaZ0kn+We6aV0Evs/vTBy9Orug57a4G6hvFS20d
	 dKa1nj/XVGAgNuEb60RdOsKgR3fRYxz3aQgnmrqDbNieXbLpI5ghSuwqYRD2Q85CIs5d6
	 88moyFcdpHNLpS6Ma9n1QOEYyFsaA1yf6Taoy8D3m34bHh/3bIJ46qmZHyEqNITNoLomh
	 bWpyTFe9lzOxctNLXJHZPHtJpzVp+oxyefxCb2vX3SLN6Hp56o7VMP3kbJ4oTcs8EfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423540;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EJxVvT34U8S3BLfgqrHjzxTBTOD0jTurHr+ncc2HF1w=;
	b=M9Dnir2dpbFEs+QGnnEv65HNScGG2wWEBPp9kG/lJ4HN36p+25XqTp8vPCfCokVJbg2f
	 dJP/8WzvR3JZQ0idx5IYEs19RxmoqKXjsUhE34CteQC7+YGpOYqcvHu15DlypVIGfz/yZ
	 LeaczJ6VJl5ytNF/K7Mvefp1D3nanQfXsVuy9p6u2s3Bi0IR1A1wZkOx6pk/oeYnIsQWu
	 FSUp2SECOVt/g45y2Yy7oz0FSwbGwiy316wwQZMBN+1rXtXRpEooG+wSRbt4wD7wQ1xW4
	 9IOjzWMKY9mL8K1Vje7V5XUuviMB4X7EDt6jvSFgHRaf0G6nKEl7GvpfyATwFbjPUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=x5F+3mm2;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979C9606A322
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=x5F+3mm2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=EJxVvT34U8S3BLfgqrHjzxTBTOD0jTurHr+ncc2HF1w=;
	t=1797423539; x=1798633139; b=x5F+3mm2OaH98z4wzkTXg9NA8kWGJfNTbJ4spwUn8d4YSJ7
	UctiorVck3/EOjkVCtIW4kjUsivU8qRTLPM7pEO9WLHjJfW9sN6I/5s6n4vwvk1fa1PeS/0RDaaaM
	6Fi463Z/hIHWx8+GTkqMi2kY6LqQgVPH0hhY4txJzxu97gC8AjNLm1GUicDOajj3hoT/kTQSXa5N8
	NM0ogumzvDomiSbqLHb4J8VCDfkRZCuTNWI9ltumVMthkd9OOIyzQQLTmFYBLSNs9WHgZ4d/H4ZYZ
	env48aIGi5EwKXSg2oNcK/Iq+t2gwjGCToWPLylDq1TcmgeS4lFL5P9i4zC4OmkQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnyB-00000002gob-3E0J;
	Wed, 16 Dec 2026 13:18:56 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 11/30] wifi: mac80211: don't TX from TXQs of sleeping STAs
Date: Wed, 16 Dec 2026 13:13:33 +0100
Message-ID: <20261216131829.1dde16f62c49.Ie205a0532bc14d49172cee5e145ec4c1562136da@changeid>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216121828.123460-32-johannes@sipsolutions.net>
References: <20261216121828.123460-32-johannes@sipsolutions.net>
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

While a station is in powersave, frames still on its
TXQs are transmitted if the driver pulls from the TXQ,
but this isn't really right, it should only be done if
the station wakes up or is polling for them.

Disallow pulling from a TXQ when the station is asleep
unless it's a poll response, and document this.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 include/net/mac80211.h  | 16 ++++++++++++----
 net/mac80211/mesh_ps.c  |  1 +
 net/mac80211/sta_info.c |  8 ++++++++
 net/mac80211/sta_info.h |  3 +++
 net/mac80211/tx.c       | 31 +++++++++++++++++++++++++++++++
 5 files changed, 55 insertions(+), 4 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index e5b8e69c64c6..23548408305b 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -3772,10 +3772,16 @@ void ieee80211_purge_tx_queue(struct ieee80211_hw *hw,
  * driver is also notified of powersave transitions by calling its
  * @sta_notify callback.
  *
+ * While the station is asleep (or blocked, see below), frames that are
+ * already on its TXQs remain there: the TXQs aren't scheduled, and
+ * ieee80211_tx_dequeue() doesn't return frames from them, except when
+ * they're released as described below.
+ *
  * When the station is asleep, it has three choices: it can wake up,
  * it can PS-Poll, or it can possibly start a uAPSD service period.
  * Waking up is implemented by simply transmitting all buffered (and
- * filtered) frames to the station. This is the easiest case. When
+ * filtered) frames to the station, and scheduling its TXQs again.
+ * This is the easiest case. When
  * the station sends a PS-Poll or a uAPSD trigger frame, mac80211
  * will inform the driver of this with the @allow_buffered_frames
  * callback; this callback is optional. mac80211 will then transmit
@@ -3820,8 +3826,9 @@ void ieee80211_purge_tx_queue(struct ieee80211_hw *hw,
  *
  * If the driver doesn't implement @allow_buffered_frames, the TIDs passed
  * to @release_buffered_frames also include those with frames on the
- * station's TXQs, and the driver should release these by dequeuing them
- * with ieee80211_tx_dequeue(). Otherwise, mac80211 releases the frames
+ * station's TXQs, and the driver must release these by dequeuing them
+ * with ieee80211_tx_dequeue() during that call, it can't dequeue them
+ * at any other time. Otherwise, mac80211 releases the frames
  * on the TXQs itself, in a separate service period.
  *
  * If the driver also implement GO mode, where absence periods may
@@ -4524,7 +4531,8 @@ struct ieee80211_prep_tx_info {
  *	The @tids parameter tells the driver which TIDs to release frames
  *	from, for PS-poll it will always have only a single bit set.
  *	If @allow_buffered_frames isn't implemented, frames for these TIDs
- *	may also be on the station's TXQs and should be released from there.
+ *	may also be on the station's TXQs, and can only be dequeued from
+ *	there during this call.
  *	In the case this is used for a PS-poll initiated release, the
  *	@num_frames parameter will always be 1 so code can be shared. In
  *	this case the driver must also set %IEEE80211_TX_STATUS_EOSP flag
diff --git a/net/mac80211/mesh_ps.c b/net/mac80211/mesh_ps.c
index 0916de33e6a9..ddf35cdd558a 100644
--- a/net/mac80211/mesh_ps.c
+++ b/net/mac80211/mesh_ps.c
@@ -525,6 +525,7 @@ static void mps_frame_deliver(struct sta_info *sta, int n_frames)
 		 * exchange.
 		 */
 		info->flags |= IEEE80211_TX_CTL_NO_PS_BUFFER;
+		info->control.flags |= IEEE80211_TX_CTRL_PS_RESPONSE;
 
 		if (more_data || !skb_queue_is_last(&frames, skb))
 			hdr->frame_control |=
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 10e07660f9ad..74ce6833b73f 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2054,6 +2054,8 @@ void ieee80211_sta_ps_deliver_wakeup(struct sta_info *sta)
 		return;
 
 	clear_sta_flag(sta, WLAN_STA_SP);
+	/* ensure flag clearing is visible to scheduled TXQs */
+	smp_mb__after_atomic();
 
 	BUILD_BUG_ON(BITS_TO_LONGS(IEEE80211_NUM_TIDS) > 1);
 	sta->driver_buffered_tids = 0;
@@ -2543,6 +2545,10 @@ ieee80211_sta_ps_deliver_response(struct sta_info *sta,
 	} else {
 		int tid;
 
+		/* driver handles - allow it to release ... */
+		if (!ieee80211_sta_ps_from_txqs(sta))
+			WRITE_ONCE(sta->ps_release_tids, driver_release_tids);
+
 		/*
 		 * We need to release a frame that is buffered somewhere in the
 		 * driver ... it'll have to handle that.
@@ -2555,6 +2561,8 @@ ieee80211_sta_ps_deliver_response(struct sta_info *sta,
 		 */
 		drv_release_buffered_frames(local, sta, driver_release_tids,
 					    n_frames, reason, more_data);
+		/* ... until here it's not allowed to release any more */
+		WRITE_ONCE(sta->ps_release_tids, 0);
 
 		/*
 		 * Note that we don't recalculate the TIM bit here as it would
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index 199f98be51d1..0e48a8008ffb 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -669,6 +669,8 @@ struct ieee80211_sta_removed_link_stats {
  *	entered power saving state, these are also delivered to
  *	the station when it leaves powersave or polls for frames
  * @driver_buffered_tids: bitmap of TIDs the driver has data buffered on
+ * @ps_release_tids: TIDs for which the driver can dequeue from TXQs during
+ *	during release_buffered_frames(), only non-zero during that
  * @assoc_at: clock boottime (in ns) of last association
  * @last_connected: time (in seconds) when a station got connected
  * @last_seq_ctrl: last received seq/frag number from this STA (per TID
@@ -755,6 +757,7 @@ struct sta_info {
 	struct sk_buff_head ps_tx_buf[IEEE80211_NUM_ACS];
 	struct sk_buff_head tx_filtered[IEEE80211_NUM_ACS];
 	unsigned long driver_buffered_tids;
+	unsigned long ps_release_tids;
 
 	u64 assoc_at;
 	long last_connected;
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index f9878525f386..e774b9d8d596 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -3918,6 +3918,22 @@ static bool ieee80211_drop_unauth_port(struct ieee80211_tx_data *tx)
 	return true;
 }
 
+static bool ieee80211_txq_ps_tx_ok(const struct txq_info *txqi)
+{
+	struct sta_info *sta;
+
+	if (!txqi->txq.sta || txqi->txq.tid == IEEE80211_NUM_TIDS)
+		return true;
+
+	sta = container_of(txqi->txq.sta, struct sta_info, sta);
+
+	if (likely(!test_sta_flag(sta, WLAN_STA_PS_STA) &&
+		   !test_sta_flag(sta, WLAN_STA_PS_DRIVER)))
+		return true;
+
+	return READ_ONCE(sta->ps_release_tids) & BIT(txqi->txq.tid);
+}
+
 static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 					      struct ieee80211_txq *txq,
 					      bool ps_release)
@@ -3945,6 +3961,9 @@ static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 	if (ps_release) {
 		q_stopped = false;
 	} else {
+		if (!ieee80211_txq_ps_tx_ok(txqi))
+			return NULL;
+
 		spin_lock_irqsave(&local->queue_stop_reason_lock, flags);
 		q_stopped = local->queue_stop_reasons[q];
 		spin_unlock_irqrestore(&local->queue_stop_reason_lock, flags);
@@ -4183,6 +4202,14 @@ struct ieee80211_txq *ieee80211_next_txq(struct ieee80211_hw *hw, u8 ac)
 	if (!txqi)
 		goto out;
 
+	if (!ieee80211_txq_ps_tx_ok(txqi)) {
+		/* reschedule on station wakeup */
+		list_del_init(&txqi->schedule_order);
+		if (txqi == head)
+			head = NULL;
+		goto begin;
+	}
+
 	if (txqi == head) {
 		if (!found_eligible_txq)
 			goto out;
@@ -4239,6 +4266,7 @@ void __ieee80211_schedule_txq(struct ieee80211_hw *hw,
 
 	has_queue = force ||
 		    (!test_bit(IEEE80211_TXQ_STOP, &txqi->flags) &&
+		     ieee80211_txq_ps_tx_ok(txqi) &&
 		     txq_has_queue(txq));
 	if (list_empty(&txqi->schedule_order) &&
 	    (has_queue || ieee80211_txq_keep_active(txqi))) {
@@ -4351,6 +4379,9 @@ bool ieee80211_txq_may_transmit(struct ieee80211_hw *hw,
 	if (list_empty(&txqi->schedule_order))
 		goto out;
 
+	if (!ieee80211_txq_ps_tx_ok(txqi))
+		goto out;
+
 	if (!ieee80211_txq_schedule_airtime_check(local, ac))
 		goto out;
 
-- 
2.56.1

