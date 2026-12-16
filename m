Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423526;
	b=tDvA35N9OAYhP9pJ61ZryMRLZrWNHEeEplE49OHJOjD7GW3AW1qltnRwDDWk5jaU0A8e
	 OF74AyeUTI79kH4eqJeEOzDh3a1IiXC9yufNMV6G5+IqPhUYeY+/gVIPSQDUgvZx1AH2r
	 3ZYrnd0JyR+3rpRNAJp48RURUCD/6f+EUnmw5jOGDC024VC5JsGPQKWw2t+9CTRFd418L
	 ptsO6EU7kF2lrwR8itw6AluR1Swv7Yby1brjQpjjPdTbmq+87g9gMHwkjQuQfuHBVlZ4p
	 DYnx3mXDzHPwPSJvg6ik0yH4LpvAV5Nl1ILCEfOYE8IZJwqHiQ0jKEo82GxVgJVpijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423526;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DtZ93lUASczElGDaalp4rWxnVrHorQvSOVE/SH/sEjk=;
	b=jiI+Kv5FkevCqFKOdImBj5yhLpd3gHWHTBu04G8ei3LA2udtQBO5RUGuPmqr0pGJEUgn
	 EJiKBtQ+LZQQpEUmLudbfBlXAKw81IABvR5spt6ZXlGMRtD8lA7svXkQGMT7GOlmF47x2
	 8CYHbdigJ+ZsoQw3wDIGKr4pP7oZbG/Q580PJRvpk5Hn1FVpBu6H+QfVpl/N57HNP6m7u
	 oyHAyzQdf0leKymGcsLlBTiq1ppbwGWWWR5k01FQ2F0eobWOs73WHthng9Z6ojQzFI4tG
	 ZY0dZ3xywL8nzwbh7KvepVe0H+osS7GcOUiysF0uyTg+nv2eM70Q8xyeoD3zV2y3IqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=gV7nNZ1t;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF00606A32E
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=gV7nNZ1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=DtZ93lUASczElGDaalp4rWxnVrHorQvSOVE/SH/sEjk=;
	t=1797423526; x=1798633126; b=gV7nNZ1tK3Bu0Zv1lwyuGTsuZkxX1Xxz1FFzduuTBO4XXpV
	+XwP+7086YXLj2IXxE3qbnUk+zTk6iaD/sm4YfxTBPDhvvo3OF4GJavuXXMtvmt8dpA7qWzIXrb7X
	kNMkKX56AobxduzEFUFwwxHP83FLP72lI+FCy67fWbX1QGvtJM85eqE33wS/+SZFGy/T9x+wuCZKE
	1HJGkY6nLOsMAEDQvrqoCFzehyB/k9/il8O+UHDfcC/q5ue0X0aOu+DeDPm8WRi4DLOlpvw4V8TFy
	GY9zk9p2uWdII7bDJJej9sM3RXsFH8pBNLUQ3dWrWjetcJVPHuyFuvfnO63ddtvA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnxy-00000002gob-2dru;
	Wed, 16 Dec 2026 13:18:43 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 03/30] wifi: mac80211: remove dead aggregation TX code
Date: Wed, 16 Dec 2026 13:13:25 +0100
Message-ID: <20261216131828.f78674a2a3fb.Ib7123ab2aad768ab1968125dca44740525a5538c@changeid>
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

Since TXQs are paused for TX aggregation start, and we forced
all drivers to use TXQs in mac80211, ieee80211_tx_prep_agg()
can't find that there's no TXQ anymore. Delete the dead code.

TX now also no longer looks at the aggregation state with the
lock held, so update the docs.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/sta_info.h |  6 +--
 net/mac80211/tx.c       | 85 ++---------------------------------------
 2 files changed, 5 insertions(+), 86 deletions(-)

diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index b4913b9a6244..3947be691fd3 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -181,11 +181,7 @@ struct sta_info;
  * This structure's lifetime is managed by RCU, assignments to
  * the array holding it must hold the aggregation mutex.
  *
- * The TX path can access it under RCU lock-free if, and
- * only if, the state has the flag %HT_AGG_STATE_OPERATIONAL
- * set. Otherwise, the TX path must also acquire the spinlock
- * and re-check the state, see comments in the tx code
- * touching it.
+ * The TX path accesses it under RCU, lock-free.
  */
 struct tid_ampdu_tx {
 	struct rcu_head rcu_head;
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index ed12ceb05b21..67075c27f60b 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1153,79 +1153,6 @@ ieee80211_tx_h_calculate_duration(struct ieee80211_tx_data *tx)
 
 /* actual transmit path */
 
-static bool ieee80211_tx_prep_agg(struct ieee80211_tx_data *tx,
-				  struct sk_buff *skb,
-				  struct ieee80211_tx_info *info,
-				  struct tid_ampdu_tx *tid_tx,
-				  int tid)
-{
-	bool queued = false;
-	bool reset_agg_timer = false;
-	struct sk_buff *purge_skb = NULL;
-
-	if (test_bit(HT_AGG_STATE_OPERATIONAL, &tid_tx->state)) {
-		info->flags |= IEEE80211_TX_CTL_AMPDU;
-		reset_agg_timer = true;
-	} else if (test_bit(HT_AGG_STATE_WANT_START, &tid_tx->state)) {
-		/*
-		 * nothing -- this aggregation session is being started
-		 * but that might still fail with the driver
-		 */
-	} else if (!tx->sta->sta.txq[tid]) {
-		spin_lock(&tx->sta->lock);
-		/*
-		 * Need to re-check now, because we may get here
-		 *
-		 *  1) in the window during which the setup is actually
-		 *     already done, but not marked yet because not all
-		 *     packets are spliced over to the driver pending
-		 *     queue yet -- if this happened we acquire the lock
-		 *     either before or after the splice happens, but
-		 *     need to recheck which of these cases happened.
-		 *
-		 *  2) during session teardown, if the OPERATIONAL bit
-		 *     was cleared due to the teardown but the pointer
-		 *     hasn't been assigned NULL yet (or we loaded it
-		 *     before it was assigned) -- in this case it may
-		 *     now be NULL which means we should just let the
-		 *     packet pass through because splicing the frames
-		 *     back is already done.
-		 */
-		tid_tx = rcu_dereference_protected_tid_tx(tx->sta, tid);
-
-		if (!tid_tx) {
-			/* do nothing, let packet pass through */
-		} else if (test_bit(HT_AGG_STATE_OPERATIONAL, &tid_tx->state)) {
-			info->flags |= IEEE80211_TX_CTL_AMPDU;
-			reset_agg_timer = true;
-		} else {
-			queued = true;
-			if (info->flags & IEEE80211_TX_CTL_NO_PS_BUFFER) {
-				clear_sta_flag(tx->sta, WLAN_STA_SP);
-				ps_dbg(tx->sta->sdata,
-				       "STA %pM aid %d: SP frame queued, close the SP w/o telling the peer\n",
-				       tx->sta->sta.addr, tx->sta->sta.aid);
-			}
-			info->control.vif = &tx->sdata->vif;
-			info->control.flags |= IEEE80211_TX_INTCFL_NEED_TXPROCESSING;
-			info->flags &= ~IEEE80211_TX_TEMPORARY_FLAGS;
-			__skb_queue_tail(&tid_tx->pending, skb);
-			if (skb_queue_len(&tid_tx->pending) > STA_MAX_TX_BUFFER)
-				purge_skb = __skb_dequeue(&tid_tx->pending);
-		}
-		spin_unlock(&tx->sta->lock);
-
-		if (purge_skb)
-			ieee80211_free_txskb(&tx->local->hw, purge_skb);
-	}
-
-	/* reset session timer */
-	if (reset_agg_timer)
-		tid_tx->last_tx = jiffies;
-
-	return queued;
-}
-
 void ieee80211_aggr_check(struct ieee80211_sub_if_data *sdata,
 			  struct sta_info *sta, struct sk_buff *skb)
 {
@@ -1310,14 +1237,10 @@ ieee80211_tx_prepare(struct ieee80211_sub_if_data *sdata,
 			tid_tx = rcu_dereference(tx->sta->ampdu_mlme.tid_tx[tid]);
 		}
 
-		if (tid_tx) {
-			bool queued;
-
-			queued = ieee80211_tx_prep_agg(tx, skb, info,
-						       tid_tx, tid);
-
-			if (unlikely(queued))
-				return TX_QUEUED;
+		if (tid_tx && test_bit(HT_AGG_STATE_OPERATIONAL, &tid_tx->state)) {
+			info->flags |= IEEE80211_TX_CTL_AMPDU;
+			/* reset session timer */
+			tid_tx->last_tx = jiffies;
 		}
 	}
 
-- 
2.56.1

