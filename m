Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422962;
	b=IhAGOX8wYC/rmAFtySjBtPYm7bVC/5gfFgvonBEi+sVTWlQv2JnFcAmixnWOPYgcgFa9
	 NOnmAYsd9bHXrNTr3ry9aJ1M4UUSzryGDib/4wI3NckIUGF4+IH3toFxT2iFKV37MhSiX
	 RenPkriTQysklHGp8u2sHaHt28T5OtsrOfRj5pTc7pz8i1SJxmy6K8dwTwEdEBRIw/QiQ
	 pqfT8LGXn0/HD20QCDBihjnF5hfytr8ijfEky8QuMpRTbae/VddFcBWfSQVBkw0T7m4Tv
	 ro1oNJXrzi07YRo68DqZKuI4naXimT43ht1D0ZeAnASRvuj8neTKCO/5+ylfEs+AE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422962;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R2YB1F39qL1vm8ahP4qwBqO+v3ARvbHKJIWUhmtoXN8=;
	b=AE7L44snXOmilt6PjReIDAy2ifwwR6SEhnm5bLSfP+sFoCFf+cdmyJzqIWyZWlTVcajW
	 oCeBJobc0y20F1sQNGl8KgZ5YHURKqdBhsdfjKUZF4hMFCtxfMkT1eLX4RxUCZ42V7O0D
	 hEwIrnawK6GryuOY8wulZ8zrlzM1Gy52vlZO2n7wM1s95kbrKFGUYAfkxm5XuzcQj8pby
	 TrtjfywNFczrHL/4kdd92EudVK0l0c8pkYXE3oEWmmUq6TF+434W3JiYBIRJiIXzdQuKu
	 J2dr39poAc3mpreowTaf+uw7NkfRjCrFSoWa6l1DHQGyRiO3ik+tCHbcSv+VRXZmK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=YKjrGKOn;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7A9606A339
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=YKjrGKOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=R2YB1F39qL1vm8ahP4qwBqO+v3ARvbHKJIWUhmtoXN8=;
	t=1797422962; x=1798632562; b=YKjrGKOnKFhDMQnVjCPimMUpuNkRyJYHhENEpM+LpNYE6Po
	VpksMI1XnxAidExEZNNO00jgFkccRSG6H2iw+k3wf6c14+WZc5PDVATvXTWt1VDQdZCoexiYRYWLS
	3EE2InJ7PpjaaiqtomsT86IvYAFDXncO08H12rya1BQOvo18f7QSrOtnFZ0d8YNcMysoZwRKj1OmG
	Io/zNhAIuTqgSyzFzixTyad1qmPa7b9r57aibJbw+tZ8Udt9EKcUQUAG706kjtUaEvwNMGupXZHnV
	ih8qSd7PhHjAEtrPYWiW44R6PD/M+l/Th3OnpZScN4U1TMObL7jv88tPK8C+b7zg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnot-00000002aom-2jBI;
	Wed, 16 Dec 2026 13:09:19 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 05/30] wifi: mac80211: remove aggregation queue stop reason
Date: Wed, 16 Dec 2026 13:07:06 +0100
Message-ID: <20261216130817.459d9541b0e5.I8030cec9bbb4398d69f0f89b9eb54ff2ea84c59d@changeid>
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

Similar to the previous cleanup, the aggregation-related queue
stop reason was only used for splicing packets to/from pending,
so it can go away now. The spinlock was only needed for that,
so remove that too.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/agg-tx.c      | 53 --------------------------------------
 net/mac80211/ieee80211_i.h |  3 ---
 net/mac80211/main.c        |  4 +--
 3 files changed, 1 insertion(+), 59 deletions(-)

diff --git a/net/mac80211/agg-tx.c b/net/mac80211/agg-tx.c
index d5b2203e5b14..6567b57ec635 100644
--- a/net/mac80211/agg-tx.c
+++ b/net/mac80211/agg-tx.c
@@ -142,45 +142,6 @@ void ieee80211_assign_tid_tx(struct sta_info *sta, int tid,
 	rcu_assign_pointer(sta->ampdu_mlme.tid_tx[tid], tid_tx);
 }
 
-/*
- * When multiple aggregation sessions on multiple stations
- * are being created/destroyed simultaneously, we need to
- * refcount the global queue stop caused by that in order
- * to not get into a situation where one of the aggregation
- * setup or teardown re-enables queues before the other is
- * ready to handle that.
- *
- * These two functions take care of this issue by keeping
- * a global "agg_queue_stop" refcount.
- */
-static void __acquires(agg_queue)
-ieee80211_stop_queue_agg(struct ieee80211_sub_if_data *sdata, int tid)
-{
-	int queue = sdata->vif.hw_queue[ieee80211_ac_from_tid(tid)];
-
-	/* we do refcounting here, so don't use the queue reason refcounting */
-
-	if (atomic_inc_return(&sdata->local->agg_queue_stop[queue]) == 1)
-		ieee80211_stop_queue_by_reason(
-			&sdata->local->hw, queue,
-			IEEE80211_QUEUE_STOP_REASON_AGGREGATION,
-			false);
-	__acquire(agg_queue);
-}
-
-static void __releases(agg_queue)
-ieee80211_wake_queue_agg(struct ieee80211_sub_if_data *sdata, int tid)
-{
-	int queue = sdata->vif.hw_queue[ieee80211_ac_from_tid(tid)];
-
-	if (atomic_dec_return(&sdata->local->agg_queue_stop[queue]) == 0)
-		ieee80211_wake_queue_by_reason(
-			&sdata->local->hw, queue,
-			IEEE80211_QUEUE_STOP_REASON_AGGREGATION,
-			false);
-	__release(agg_queue);
-}
-
 static void
 ieee80211_agg_stop_txq(struct sta_info *sta, int tid)
 {
@@ -234,25 +195,17 @@ static void ieee80211_remove_tid_tx(struct sta_info *sta, int tid)
 
 	tid_tx = rcu_dereference_protected_tid_tx(sta, tid);
 
-	ieee80211_stop_queue_agg(sta->sdata, tid);
-
 	/* future packets must not find the tid_tx struct any more */
 	ieee80211_assign_tid_tx(sta, tid, NULL);
 
-	ieee80211_wake_queue_agg(sta->sdata, tid);
-
 	kfree_rcu(tid_tx, rcu_head);
 }
 
 static void ieee80211_agg_abort_start(struct sta_info *sta, int tid,
 				      struct tid_ampdu_tx *tid_tx)
 {
-	struct ieee80211_sub_if_data *sdata = sta->sdata;
-
 	spin_lock_bh(&sta->lock);
-	ieee80211_stop_queue_agg(sdata, tid);
 	ieee80211_assign_tid_tx(sta, tid, NULL);
-	ieee80211_wake_queue_agg(sdata, tid);
 	spin_unlock_bh(&sta->lock);
 
 	ieee80211_agg_start_txq(sta, tid, false);
@@ -848,13 +801,7 @@ static void ieee80211_agg_tx_operational(struct ieee80211_local *local,
 
 	drv_ampdu_action(local, sta->sdata, &params);
 
-	spin_lock_bh(&sta->lock);
-
-	ieee80211_stop_queue_agg(sta->sdata, tid);
 	set_bit(HT_AGG_STATE_OPERATIONAL, &tid_tx->state);
-	ieee80211_wake_queue_agg(sta->sdata, tid);
-
-	spin_unlock_bh(&sta->lock);
 
 	ieee80211_agg_start_txq(sta, tid, true);
 }
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index a74b1e711733..61f4593a093a 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -1417,7 +1417,6 @@ enum queue_stop_reason {
 	IEEE80211_QUEUE_STOP_REASON_DRIVER,
 	IEEE80211_QUEUE_STOP_REASON_PS,
 	IEEE80211_QUEUE_STOP_REASON_CSA,
-	IEEE80211_QUEUE_STOP_REASON_AGGREGATION,
 	IEEE80211_QUEUE_STOP_REASON_SUSPEND,
 	IEEE80211_QUEUE_STOP_REASON_SKB_ADD,
 	IEEE80211_QUEUE_STOP_REASON_OFFCHANNEL,
@@ -1646,8 +1645,6 @@ struct ieee80211_local {
 	struct tasklet_struct tx_pending_tasklet;
 	struct tasklet_struct wake_txqs_tasklet;
 
-	atomic_t agg_queue_stop[IEEE80211_MAX_QUEUES];
-
 	/* number of interfaces with allmulti RX */
 	atomic_t iff_allmultis;
 
diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb8..9bb3c3755e5f 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1032,10 +1032,8 @@ struct ieee80211_hw *ieee80211_alloc_hw_nm(size_t priv_data_len,
 	spin_lock_init(&local->ack_status_lock);
 	idr_init(&local->ack_status_frames);
 
-	for (i = 0; i < IEEE80211_MAX_QUEUES; i++) {
+	for (i = 0; i < IEEE80211_MAX_QUEUES; i++)
 		skb_queue_head_init(&local->pending[i]);
-		atomic_set(&local->agg_queue_stop[i], 0);
-	}
 	tasklet_setup(&local->tx_pending_tasklet, ieee80211_tx_pending);
 	tasklet_setup(&local->wake_txqs_tasklet, ieee80211_wake_txqs);
 	tasklet_setup(&local->tasklet, ieee80211_tasklet_handler);
-- 
2.56.1

