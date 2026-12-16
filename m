Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422996;
	b=VEFSm7skdR/3QmbObLbpppYpUAnvd9dqQ58WpV9/28tiq1ejV8jPDR5pzb0H6oCwyz4p
	 mje/xdrN3Y6ZQDGKWmyldiHp24OD17wg20JPd9YKEgFa0V3wBy7wMU/tavDyzV7ghKKgE
	 1GAdhYAeAM5m8R7NUrIZyG2WAh9L+UHSLZZShNqGwe+Or6R+2h9OhnfyD7juPH87qU63J
	 iI+b3OgLLcnVJLmbW7x2OM9BwRa6BmdrCBd3QXbqpaPE7yxoeM/3P0vyHwd++nfIFgU/g
	 izeFNLQdgus8KpBBxnf+VoM8+SBrvBKvYYYqhpReXUxXGKtz2bUSvkVCai8lGzzMqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422996;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qTKcXdNuLdT9RUx5DU8tLzJbFxnTZRKOSSaNF7XfOEM=;
	b=IMYl2W3zVfdCQSpFg5Ff8qDGhL9LiCJr7TedrFltrrO5iCIc3mDFpK2APskqVAxJzvA3
	 kEN4ra3RoMeu6MZ8u0y+fY6SlOmqQAel3iPw5tK3GjTwXs1R6kooSRGQUsIgmnZlWwJwb
	 PMXnYpgUgxn9jtPpVMq4PjkIPvvUjjmp3rNB27og0I71FZ7YEBsLjwe9KXvSesgGccgvJ
	 VKaa4yP2oXVCqDdxZKc4SUvZ1BF7Mg96fHVFaQqhY4vpc/wz7hQFp+LlBan/U9vzW7WCp
	 lYEdU15T8HG1mHE+HVc7OqDqEio1OmPMQZkM+6rgm/X7SFcMd3XeAeshQisYH//50PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Ha5Wo2dR;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D187606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Ha5Wo2dR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=qTKcXdNuLdT9RUx5DU8tLzJbFxnTZRKOSSaNF7XfOEM=;
	t=1797422996; x=1798632596; b=Ha5Wo2dRHl/jERN5rrllqNAMC8NovnN8osh4T6dSaS9tQmR
	tkdSIhinpgIBL+BKwcSuKupD77Qfoxp3s4sdda0CB2uWTz6QMXEPEhmjEDGHKymFzhrI8PmCWgTyt
	QYYaATSkqW2IgBU4rufDXgYreSTfx93fh/Zaj0xe8yUysnj35KLPlJHbr0Wh+j4JQznyKb21PZSqb
	+7N3LME7AB0i7V8Yp3CEv8uVZCg6UVyC2iypbUfFr+cvaL0+ruBsCS3q5/NNCiJIsPkiH+6cqxpib
	YWABlnc1TOjLd7RH/hiv+DH4qEKdT4f85pNZbq0PHIN9bD9/jNsT5U3BuiCsBCqw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnpQ-00000002aom-12c5;
	Wed, 16 Dec 2026 13:09:52 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 15/30] wifi: mac80211: hold frames for sleeping STAs on TXQs
Date: Wed, 16 Dec 2026 13:07:16 +0100
Message-ID: <20261216130817.574a3ce2ec07.I18b725863dd936973b7dff9d9f553ae51ee24474@changeid>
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

We currently use a separate PS buffer for (data) frames,
move to putting the PS buffered frames onto TXQs so they
are released from there by the poll/wakeup handling.
This will let us remove the extra powersave queue step
later.

For now management frames are only there if the driver
opted in to the management TXQ, that changes later.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 include/net/mac80211.h     |  8 ++---
 net/mac80211/ieee80211_i.h |  2 ++
 net/mac80211/rx.c          |  3 ++
 net/mac80211/sta_info.c    | 67 ++++++++++++++++++++++++++++---------
 net/mac80211/sta_info.h    |  1 +
 net/mac80211/tx.c          | 68 +++++++++++++++++++++++++++++++++++++-
 6 files changed, 128 insertions(+), 21 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 23548408305b..71ecfa20cd58 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -3772,10 +3772,10 @@ void ieee80211_purge_tx_queue(struct ieee80211_hw *hw,
  * driver is also notified of powersave transitions by calling its
  * @sta_notify callback.
  *
- * While the station is asleep (or blocked, see below), frames that are
- * already on its TXQs remain there: the TXQs aren't scheduled, and
- * ieee80211_tx_dequeue() doesn't return frames from them, except when
- * they're released as described below.
+ * While the station is asleep (or blocked, see below), frames for it are
+ * held on its TXQs: the TXQs aren't scheduled, and ieee80211_tx_dequeue()
+ * doesn't return frames from them, except when they're released as
+ * described below.
  *
  * When the station is asleep, it has three choices: it can wake up,
  * it can PS-Poll, or it can possibly start a uAPSD service period.
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index e8b4b43c7b80..5a8ccaef8898 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2794,6 +2794,8 @@ struct sk_buff *ieee80211_tx_dequeue_ps_release(struct ieee80211_local *local,
 						struct txq_info *txqi);
 void ieee80211_txq_ps_backlog_start(struct ieee80211_local *local,
 				    struct txq_info *txqi);
+unsigned int ieee80211_txq_expire(struct ieee80211_local *local,
+				  struct txq_info *txqi, unsigned long timeout);
 bool ieee80211_txq_queue_filtered(struct ieee80211_local *local,
 				  struct txq_info *txqi, struct sk_buff *skb);
 void ieee80211_txq_purge(struct ieee80211_local *local,
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index ec8205ecd654..fb3753f04beb 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -1699,6 +1699,9 @@ static void sta_ps_start(struct sta_info *sta)
 	}
 
 	sta_info_recalc_tim(sta);
+
+	/* expire held frames at a regular interval */
+	sta_info_schedule_cleanup(local);
 }
 
 static void sta_ps_end(struct sta_info *sta)
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index c09c445779ca..73d42c6333c7 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -1331,33 +1331,41 @@ void sta_info_recalc_tim(struct sta_info *sta)
 	__sta_info_recalc_tim(sta, false);
 }
 
-static bool sta_info_buffer_expired(struct sta_info *sta, struct sk_buff *skb)
+static int sta_info_buffer_timeout(struct sta_info *sta)
 {
-	struct ieee80211_tx_info *info;
 	int timeout;
 
-	if (!skb)
-		return false;
-
-	info = IEEE80211_SKB_CB(skb);
-
 	/* Timeout: (2 * listen_interval * beacon_int * 1024 / 1000000) sec */
 	timeout = (sta->listen_interval *
 		   sta->sdata->vif.bss_conf.beacon_int *
 		   32 / 15625) * HZ;
 	if (timeout < STA_TX_BUFFER_EXPIRE)
 		timeout = STA_TX_BUFFER_EXPIRE;
-	return time_after(jiffies, info->control.jiffies + timeout);
+	return timeout;
 }
 
+static bool sta_info_buffer_expired(struct sta_info *sta, struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info;
 
-static bool sta_info_cleanup_expire_filtered_txqs(struct ieee80211_local *local,
-						  struct sta_info *sta, int ac)
+	if (!skb)
+		return false;
+
+	info = IEEE80211_SKB_CB(skb);
+
+	return time_after(jiffies,
+			  info->control.jiffies + sta_info_buffer_timeout(sta));
+}
+
+/* returns whether frames are left on the TXQs that we want to expire */
+static bool sta_info_cleanup_expire_txqs(struct ieee80211_local *local,
+					 struct sta_info *sta, int ac)
 {
 	unsigned long tids = ieee80211_tids_for_ac(ac);
 	struct sk_buff_head expired;
 	struct fq *fq = &local->fq;
-	bool have_filtered = false;
+	bool have_buffered = false;
+	unsigned int n_expired = 0;
 	int tid;
 
 	__skb_queue_head_init(&expired);
@@ -1376,7 +1384,7 @@ static bool sta_info_cleanup_expire_filtered_txqs(struct ieee80211_local *local,
 				break;
 
 			if (!sta_info_buffer_expired(sta, skb)) {
-				have_filtered = true;
+				have_buffered = true;
 				break;
 			}
 
@@ -1392,7 +1400,27 @@ static bool sta_info_cleanup_expire_filtered_txqs(struct ieee80211_local *local,
 
 	ieee80211_purge_tx_queue(&local->hw, &expired);
 
-	return have_filtered;
+	if (!test_sta_flag(sta, WLAN_STA_PS_STA) &&
+	    !test_sta_flag(sta, WLAN_STA_PS_DRIVER))
+		return have_buffered;
+
+	for_each_set_bit(tid, &tids, IEEE80211_NUM_TIDS + 1) {
+		struct txq_info *txqi = sta_txqi(sta, tid);
+
+		if (!txqi)
+			continue;
+
+		n_expired += ieee80211_txq_expire(local, txqi,
+						  sta_info_buffer_timeout(sta));
+		if (txq_has_queue(&txqi->txq))
+			have_buffered = true;
+	}
+
+	if (n_expired)
+		ps_dbg(sta->sdata, "%u buffered frames expired (STA %pM)\n",
+		       n_expired, sta->sta.addr);
+
+	return have_buffered;
 }
 
 static bool sta_info_cleanup_expire_buffered_ac(struct ieee80211_local *local,
@@ -1400,9 +1428,9 @@ static bool sta_info_cleanup_expire_buffered_ac(struct ieee80211_local *local,
 {
 	unsigned long flags;
 	struct sk_buff *skb;
-	bool have_filtered;
+	bool have_buffered;
 
-	have_filtered = sta_info_cleanup_expire_filtered_txqs(local, sta, ac);
+	have_buffered = sta_info_cleanup_expire_txqs(local, sta, ac);
 
 	/*
 	 * First check for frames that should expire on the filtered
@@ -1472,7 +1500,7 @@ static bool sta_info_cleanup_expire_buffered_ac(struct ieee80211_local *local,
 	 * used to check whether the cleanup timer still needs to run,
 	 * if there are no frames we don't need to rearm the timer.
 	 */
-	return have_filtered ||
+	return have_buffered ||
 	       !(skb_queue_empty(&sta->ps_tx_buf[ac]) &&
 		 skb_queue_empty(&sta->tx_filtered[ac]));
 }
@@ -1908,6 +1936,13 @@ void sta_info_destroy_flush(struct ieee80211_local *local)
 		!list_empty(&local->sta_destroy_new));
 }
 
+void sta_info_schedule_cleanup(struct ieee80211_local *local)
+{
+	if (!timer_pending(&local->sta_cleanup))
+		mod_timer(&local->sta_cleanup,
+			  round_jiffies(jiffies + STA_INFO_CLEANUP_INTERVAL));
+}
+
 static void sta_info_cleanup(struct timer_list *t)
 {
 	struct ieee80211_local *local = timer_container_of(local, t,
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index c450fbf2f66b..8fec8f3c9170 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -1033,6 +1033,7 @@ int ieee80211_sta_set_link_valid(struct sta_info *sta,
 				 struct ieee80211_link_data *link);
 void ieee80211_sta_remove_link(struct sta_info *sta, unsigned int link_id);
 
+void sta_info_schedule_cleanup(struct ieee80211_local *local);
 void ieee80211_sta_ps_deliver_wakeup(struct sta_info *sta);
 unsigned long ieee80211_tids_for_ac(int ac);
 unsigned long ieee80211_sta_txq_buffered_tids(struct sta_info *sta);
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index faa35a1391fe..4dc3a1982c20 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -462,6 +462,12 @@ ieee80211_tx_h_unicast_ps_buf(struct ieee80211_tx_data *tx)
 			return TX_CONTINUE;
 		}
 
+		/* continue and put the frame on the TXQ */
+		if (sta->uploaded &&
+		    (ieee80211_is_data_present(hdr->frame_control) ||
+		     sta->sta.txq[IEEE80211_NUM_TIDS]))
+			return TX_CONTINUE;
+
 		ps_dbg(sta->sdata, "STA %pM aid %d: PS buffer for AC %d\n",
 		       sta->sta.addr, sta->sta.aid, ac);
 		if (tx->local->total_ps_buffered >= TOTAL_MAX_TX_BUFFER)
@@ -1513,8 +1519,10 @@ static void ieee80211_txq_enqueue(struct ieee80211_local *local,
 	}
 	spin_unlock_bh(&fq->lock);
 
-	if (sta)
+	if (sta) {
 		sta_info_recalc_tim(sta);
+		sta_info_schedule_cleanup(local);
+	}
 }
 
 bool ieee80211_txq_queue_filtered(struct ieee80211_local *local,
@@ -1544,6 +1552,64 @@ bool ieee80211_txq_queue_filtered(struct ieee80211_local *local,
 	return ret;
 }
 
+struct ieee80211_txq_expire_data {
+	codel_time_t now, timeout;
+};
+
+static bool ieee80211_txq_frame_expired(struct sk_buff *skb,
+					struct ieee80211_txq_expire_data *exp)
+{
+	codel_time_t enqueue_time = IEEE80211_SKB_CB(skb)->control.enqueue_time;
+
+	return codel_time_after(exp->now, enqueue_time + exp->timeout);
+}
+
+static bool fq_expire_filter_func(struct fq *fq, struct fq_tin *tin,
+				  struct fq_flow *flow, struct sk_buff *skb,
+				  void *data)
+{
+	return ieee80211_txq_frame_expired(skb, data);
+}
+
+unsigned int ieee80211_txq_expire(struct ieee80211_local *local,
+				  struct txq_info *txqi, unsigned long timeout)
+{
+	struct ieee80211_txq_expire_data exp = {
+		.now = codel_get_time(),
+		/* station controls listen interval, avoid too long timeout */
+		.timeout = min_t(u64, jiffies_to_nsecs(timeout) >> CODEL_SHIFT,
+				 S32_MAX / 2),
+	};
+	struct sk_buff_head expired;
+	struct fq *fq = &local->fq;
+	struct sk_buff *skb, *tmp;
+	unsigned int n_expired;
+
+	__skb_queue_head_init(&expired);
+
+	spin_lock_bh(&fq->lock);
+	n_expired = txqi->tin.backlog_packets;
+	fq_tin_filter(fq, &txqi->tin, fq_expire_filter_func, &exp,
+		      fq_skb_free_func);
+	n_expired -= txqi->tin.backlog_packets;
+
+	skb_queue_walk_safe(&txqi->frags, skb, tmp) {
+		if (!(IEEE80211_SKB_CB(skb)->control.flags &
+		      IEEE80211_TX_INTCFL_NEED_TXPROCESSING) ||
+		    !ieee80211_txq_frame_expired(skb, &exp))
+			continue;
+
+		__skb_unlink(skb, &txqi->frags);
+		__skb_queue_tail(&expired, skb);
+	}
+	spin_unlock_bh(&fq->lock);
+
+	n_expired += skb_queue_len(&expired);
+	ieee80211_purge_tx_queue(&local->hw, &expired);
+
+	return n_expired;
+}
+
 static bool fq_vlan_filter_func(struct fq *fq, struct fq_tin *tin,
 				struct fq_flow *flow, struct sk_buff *skb,
 				void *data)
-- 
2.56.1

