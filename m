Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423529;
	b=iE5ashbQgShV+CV4CODVBo7kXQGXOxVPyQEeo8fQfG2CnS6AkRK+LFV1s9hYz+QISWks
	 H0tmSjjKKyG2onuLjLE375wRURRdmObTmVp+Qpl1BbDaAmLKGgEbP6beRuMkn/tSQbRD4
	 sJRvvaIJmNP79Lo16JaJwMo/plhpjejeQwViNroum01wjmev2BwyAnKVMHjzjn7tzAZ32
	 smBcVjzqfOZ4S23xY1QzXcBCEYMskmUQtb/IHk+B2WdoOgL6UaUD8j/OmJOBShXwkhpCE
	 m+0Il5GyKU6T6e9oXqtweBy1XsaYkNWZoOD+YlmBSTCyzNXBv/k8FB1S5ky2kPlFTpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423529;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R2YB1F39qL1vm8ahP4qwBqO+v3ARvbHKJIWUhmtoXN8=;
	b=tpBbDGf0t20OwixtjSTm+VSHSeal8O64ZSlIEN1dw0K/LBgE39kIflT9IgEhlJt9sGCy
	 kOlmWb6Egs/JVO64u0a+5LgnD8iLZtabvOouflhqhOs0b5xThAUHCwySl5i3aZ1iqnTLa
	 kErrCDAxqPIFbb44bNAY3CHg7Ts9u6ONvYivFyu2Ep4jsYcPSkl5qqw10/qYQploof+kG
	 /vCyjlKFThFl2eGnLZLVWQbkZW0gcmA9BC54NI2ZIKRWMwTBi4t/xyAxwcoEb5KlJHMxd
	 zGKQMy3U5RtX6s/nfF9oUi7k15M6zgeRBAmsz4UzAWMfa/uSpPcJXuIDryNmc4cWTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=DSBwk2E5;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38C5606A32E
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=DSBwk2E5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=R2YB1F39qL1vm8ahP4qwBqO+v3ARvbHKJIWUhmtoXN8=;
	t=1797423528; x=1798633128; b=DSBwk2E5xubvC9zRg7oXdyBA+AEeB4GL/eoenAzyOIjr+Pk
	NqoiwyFJ3tVGCk26lIAqb7SIbmOvo7paa6CpS+DuU7Y6XFU2MyseoRa6/5wa5mfnWvTLUxkmlaes9
	BPXdArufDwex2zjrNrk/O/STaATarx5zfKYxDXwIfc/hUhYhiJglZpmWU9H8DifMXkU9iq+2PHF63
	TMN8/JraIAh1k8jvKTrp6oaQU563BIXEzhj7BNd/OUKn/Kz88I0X+cDqYxC70CoP6NtxTHYUMboVe
	Qti42H/OVHMcf4TQ5aYbgToOKIOtf+8cHUHfCgsRe4E+qzAsMQucI4bIhpW7+l9g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdny1-00000002gob-42oc;
	Wed, 16 Dec 2026 13:18:46 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 05/30] wifi: mac80211: remove aggregation queue stop reason
Date: Wed, 16 Dec 2026 13:13:27 +0100
Message-ID: <20261216131828.459d9541b0e5.I8030cec9bbb4398d69f0f89b9eb54ff2ea84c59d@changeid>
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

