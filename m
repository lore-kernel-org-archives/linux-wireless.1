Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422969;
	b=DdyUSIjmkhFc281VrZCCj3u1yS2ri0ZEts1nArM54uQPmA0z0T0CsTLbJ50H6kVOLEgy
	 euLV9pyP3pC4sYyH2AiuIm6C1lDFKaFkB+ZmEaQjHd95+KEIz9eBNI/VJKC7agqbO/DkR
	 36hjuRhY0AWnG3/lIiaCs38MuF9Jx+A/PoAk6Ol7rNRuFeQh6cOs2OJnYYpQ8UNANpOOG
	 Mawl9BEqsBoeuRDKxwUE2mLTD3o20xc1yVHMzqgYYUi1Zz8c+lp+2oNxhW5x5ev2ka38o
	 4SkMN0rmsYQ4SVizyC5nN1ZjZfV0dJJzmaKy3XYUlGpThkt06eUUP9A6Ok42in3sp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422969;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F3//1wKBTFBTcqWosKMglWlACNtPOMtgx9xIzrPOdO0=;
	b=zOuDpQrtwdcYqH+0L+1Quh65WRRHtWUQvrOyZrco+1yGb0uDDWMhksWygsuUCamho2nL
	 heXaU2sxSWWzDCmKXGliQ4q/Qhkd7yslzTNrAmkr4ZY2uKxIH97+HDeb95KQicFhow5P7
	 DcTLQJeevLKWVQ37p5+4YhUfkpwZSvzp4ZnuMn9Tjx5lqZakDrpKpJQCBYLaoBuwI1CU4
	 B/Sgin60hOMmPlLH+p8JLByVQqJMFbD+xqPscrzV9/VtwI36ZEPne0a5OWJgtKiOAZV53
	 aG3dR3NrK8LVPE4hvrfGhEuXFUebasfOS8/MBvyJO2FhYhvVTUxF5eeNmjfE5/hAAQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=trvZwvqO;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34683606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=trvZwvqO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=F3//1wKBTFBTcqWosKMglWlACNtPOMtgx9xIzrPOdO0=;
	t=1797422968; x=1798632568; b=trvZwvqOdDYgSINJzDuxK8heKuI3GQ8cNPpssAPYqcTmayD
	evkAVzkurSUjpxGtNPrEgE6sG2BLPOP2MkfxKCaeIbUUMvumg1oXwOhLeRr5TLSl0s9FN2nes3rCi
	kUBxxjj/T/7Z1SLWZAdsZ6hG2faVqgrcNI5bGbtGGcJ4moJVykH2DH5DFb16/MuYkxwyGce8D13sN
	3p3ihiapU78B80WyBTBuVWhFMaHGS4N8Qd01NICvbIOl+gY2Kn3AK0z+RxdOxO/Yuq+VPYmRGvrAO
	+OytHLjRHcs62vMRyrvnk2OMYQp/uQvrZBXH7lyeXhiYpOe1yXJLRVxdakHksYNQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnox-00000002aom-1EZP;
	Wed, 16 Dec 2026 13:09:24 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 08/30] wifi: mac80211: stop tracking TXQ-buffered TIDs for PS STAs
Date: Wed, 16 Dec 2026 13:07:09 +0100
Message-ID: <20261216130817.85eb29b403d4.I758baf9b73434644ff529cb01d6366191e282776@changeid>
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

The txq_buffered_tids bitmap is initialized when the station goes
to sleep, not updated after. Frames are normally not put onto the
TXQs while a station is sleeping, but it might race (and thus get
it wrong), it's not updated when the TXQ is empty (drivers can
release frames from TXQs for PS-Poll etc.), and I want to switch
PS buffering to happen on TXQs.

Remove the bitmap, calculate the information when needed, and
update the TIM when we queue a frame onto a previously empty TXQ
as well as when sending a PS null response (as the TIM bitmap may
have been wrong in that case).

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/rx.c       |  2 --
 net/mac80211/sta_info.c | 40 +++++++++++++++++++++++++++++++++++-----
 net/mac80211/sta_info.h |  2 --
 net/mac80211/tx.c       | 12 ++++++++++++
 4 files changed, 47 insertions(+), 9 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd17691..1c3215602269 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -1692,8 +1692,6 @@ static void sta_ps_start(struct sta_info *sta)
 		if (!list_empty(&txqi->schedule_order))
 			list_del_init(&txqi->schedule_order);
 		spin_unlock(&local->active_txq_lock[txq->ac]);
-
-		assign_bit(tid, &sta->txq_buffered_tids, txq_has_queue(txq));
 	}
 
 	sta_info_recalc_tim(sta);
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 6db97a1c6f07..db7c97c6a737 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -1212,9 +1212,33 @@ static unsigned long ieee80211_tids_for_ac(int ac)
 	}
 }
 
+static unsigned long ieee80211_sta_txq_buffered_tids(struct sta_info *sta)
+{
+	struct fq *fq = &sta->local->fq;
+	unsigned long tids = 0;
+	int tid;
+
+	if (!test_sta_flag(sta, WLAN_STA_PS_STA) &&
+	    !test_sta_flag(sta, WLAN_STA_PS_DRIVER))
+		return 0;
+
+	/* synchronize with enqueue */
+	spin_lock_bh(&fq->lock);
+	for (tid = 0; tid < IEEE80211_NUM_TIDS; tid++) {
+		struct ieee80211_txq *txq = sta->sta.txq[tid];
+
+		if (txq && txq_has_queue(txq))
+			tids |= BIT(tid);
+	}
+	spin_unlock_bh(&fq->lock);
+
+	return tids;
+}
+
 static void __sta_info_recalc_tim(struct sta_info *sta, bool ignore_pending)
 {
 	struct ieee80211_local *local = sta->local;
+	unsigned long txq_buffered_tids;
 	struct ps_data *ps;
 	bool indicate_tim = false;
 	u8 ignore_for_tim = sta->sta.uapsd_queues;
@@ -1254,6 +1278,8 @@ static void __sta_info_recalc_tim(struct sta_info *sta, bool ignore_pending)
 	if (ignore_pending)
 		ignore_for_tim = BIT(IEEE80211_NUM_ACS) - 1;
 
+	txq_buffered_tids = ieee80211_sta_txq_buffered_tids(sta);
+
 	for (ac = 0; ac < IEEE80211_NUM_ACS; ac++) {
 		unsigned long tids;
 
@@ -1269,8 +1295,7 @@ static void __sta_info_recalc_tim(struct sta_info *sta, bool ignore_pending)
 
 		indicate_tim |=
 			sta->driver_buffered_tids & tids;
-		indicate_tim |=
-			sta->txq_buffered_tids & tids;
+		indicate_tim |= txq_buffered_tids & tids;
 	}
 
  done:
@@ -2032,7 +2057,6 @@ void ieee80211_sta_ps_deliver_wakeup(struct sta_info *sta)
 
 	BUILD_BUG_ON(BITS_TO_LONGS(IEEE80211_NUM_TIDS) > 1);
 	sta->driver_buffered_tids = 0;
-	sta->txq_buffered_tids = 0;
 
 	if (!ieee80211_hw_check(&local->hw, AP_LINK_PS))
 		drv_sta_notify(local, sdata, STA_NOTIFY_AWAKE, &sta->sta);
@@ -2228,6 +2252,7 @@ static void
 ieee80211_sta_ps_get_frames(struct sta_info *sta, int n_frames, u8 ignored_acs,
 			    enum ieee80211_frame_release_type reason,
 			    struct sk_buff_head *frames,
+			    unsigned long txq_buffered_tids,
 			    unsigned long *driver_release_tids)
 {
 	struct ieee80211_sub_if_data *sdata = sta->sdata;
@@ -2249,7 +2274,7 @@ ieee80211_sta_ps_get_frames(struct sta_info *sta, int n_frames, u8 ignored_acs,
 		if (skb_queue_empty(frames)) {
 			*driver_release_tids |=
 				sta->driver_buffered_tids & tids;
-			*driver_release_tids |= sta->txq_buffered_tids & tids;
+			*driver_release_tids |= txq_buffered_tids & tids;
 		}
 
 		if (!*driver_release_tids) {
@@ -2297,7 +2322,9 @@ ieee80211_sta_ps_deliver_response(struct sta_info *sta,
 	__skb_queue_head_init(&frames);
 
 	ieee80211_sta_ps_get_frames(sta, n_frames, ignored_acs, reason,
-				    &frames, &driver_release_tids);
+				    &frames,
+				    ieee80211_sta_txq_buffered_tids(sta),
+				    &driver_release_tids);
 
 	more_data = ieee80211_sta_ps_more_data(sta, ignored_acs, reason, driver_release_tids);
 
@@ -2330,6 +2357,9 @@ ieee80211_sta_ps_deliver_response(struct sta_info *sta,
 		tid = 7 - 2 * ac;
 
 		ieee80211_send_null_response(sta, tid, reason, true, false);
+
+		/* the TIM bit may have been stale, e.g. due to a TXQ purge */
+		sta_info_recalc_tim(sta);
 	} else if (!driver_release_tids) {
 		struct sk_buff_head pending;
 		struct sk_buff *skb;
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index 68aa1ff26003..2d240d6d3e51 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -669,7 +669,6 @@ struct ieee80211_sta_removed_link_stats {
  *	entered power saving state, these are also delivered to
  *	the station when it leaves powersave or polls for frames
  * @driver_buffered_tids: bitmap of TIDs the driver has data buffered on
- * @txq_buffered_tids: bitmap of TIDs that mac80211 has txq data buffered on
  * @assoc_at: clock boottime (in ns) of last association
  * @last_connected: time (in seconds) when a station got connected
  * @last_seq_ctrl: last received seq/frag number from this STA (per TID
@@ -756,7 +755,6 @@ struct sta_info {
 	struct sk_buff_head ps_tx_buf[IEEE80211_NUM_ACS];
 	struct sk_buff_head tx_filtered[IEEE80211_NUM_ACS];
 	unsigned long driver_buffered_tids;
-	unsigned long txq_buffered_tids;
 
 	u64 assoc_at;
 	long last_connected;
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 5387a2f8d197..a6f05991fddb 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1428,6 +1428,7 @@ static void ieee80211_txq_enqueue(struct ieee80211_local *local,
 {
 	struct fq *fq = &local->fq;
 	struct fq_tin *tin = &txqi->tin;
+	struct sta_info *sta = NULL;
 	u32 flow_idx;
 
 	ieee80211_set_skb_enqueue_time(skb);
@@ -1444,11 +1445,22 @@ static void ieee80211_txq_enqueue(struct ieee80211_local *local,
 			IEEE80211_TX_INTCFL_NEED_TXPROCESSING;
 		__skb_queue_tail(&txqi->frags, skb);
 	} else {
+		/* TXQ becomes non-empty, update TIM if STA is sleeping */
+		if (txqi->txq.sta && !txq_has_queue(&txqi->txq)) {
+			sta = container_of(txqi->txq.sta, struct sta_info, sta);
+			if (!test_sta_flag(sta, WLAN_STA_PS_STA) &&
+			    !test_sta_flag(sta, WLAN_STA_PS_DRIVER))
+				sta = NULL;
+		}
+
 		flow_idx = fq_flow_idx(fq, skb);
 		fq_tin_enqueue(fq, tin, flow_idx, skb,
 			       fq_skb_free_func);
 	}
 	spin_unlock_bh(&fq->lock);
+
+	if (sta)
+		sta_info_recalc_tim(sta);
 }
 
 static bool fq_vlan_filter_func(struct fq *fq, struct fq_tin *tin,
-- 
2.56.1

