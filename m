Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423541;
	b=1yHS13BOukZW/u4C2awfKcXYXvfIvFSD7s6ZZwEqPFkE6YTVhWkEJgNIvwjUjs0MA0V2
	 Jdu+xdzYgoWA+/fKFOSwirtvc8q89qrNtr6b2+Inn7q4ZD1JTpceolW9X8ZUQh/I1hcts
	 7OJSHI4TNSBOnLTBL3xsIeAdGz+Z3PwDmmBEsssnyVZ4O5/3J/1j1IsoHfNVhJyQWReWy
	 Cw8zPRzKj14cLflv8KOQIorySDsLhBi6Vpfhncn1eLzFV7Xcnr/k+gijc/6vRb9+IY11O
	 ixa0ejpDk38vEOCYP6VH/CY2nIFZ7T1SOMJ2ObmwVfbW4G8aenQP2p8K52uTgbNmrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423541;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6JuR1Qdv7MjTT1CYlshpCBHZ7ytuCWwsgWqjsgDEsoE=;
	b=r+Ln/jorb92LXWxvfnJ15TD8gd6rx/6emvlLny/yfFEqR6Ssmwg3WMCO0nXrezFFhKa6
	 h5HLDtt+HrAjR9H6hA4X+F73cF7tZg1bjtbK1R9nOLMbgvwHwxvxQCCGDWpEnuBaZfq+N
	 FfrDJn1CPeWSTKcw2UWs7mI0SfjObrYGH/6mITf9WnWfibkZqpBXTvno6WrdmVj+TYwLb
	 No0FQVZ46SPVCogNH4PS5ooFgLHrTyXAS31esqhVc6+XpByByTfeNLOGNTAyP3uzkYEBH
	 2U57fOt6P6IdaZDlwhPMVtxzeMyl+vZ3LMyQmgvac6p2fBeVUInf7xPWLuorxld+Jew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b="Ug/K57BY";
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CCE606A324
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Ug/K57BY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=6JuR1Qdv7MjTT1CYlshpCBHZ7ytuCWwsgWqjsgDEsoE=;
	t=1797423541; x=1798633141; b=Ug/K57BY6IEISwDI2zxxLLVnMq0i0zZrSbAbLh6wcs7F2ZI
	AZl7l1jsy/yqVvYLrCxlYuToDyH+xlDoFaO9rZxLHe3VGml6fS7bL8unkfuwBObkklQkvQzqUQvNM
	LcaUltZ3P6MQUWu5uhrR8wpE8Hpu/q4FbEtx/d1yorq5VruslEBhNDrkULfOtgYRsVOupGu16V+uc
	A297Yj3QfXKY2MrYF92bzNzci8kHa8NbF24bDhVmhb4FhbHY9luqi2vhWj7U0mWor9XxwGy0nh97o
	JRhJgt+R6msIS+HZjRGK5jrd1uGhop+P7wdlSqg6om5Xa8ZWOtuYILtie6rwqYSw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnyD-00000002gob-3bAE;
	Wed, 16 Dec 2026 13:18:58 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 12/30] wifi: mac80211: don't apply CoDel to PS-buffered frames
Date: Wed, 16 Dec 2026 13:13:34 +0100
Message-ID: <20261216131829.64c0e7dffb6f.I35261392f830f475f9e2d5cb4378681dda12f393@changeid>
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

Frames for sleeping stations remain on the TXQs now, applying
CoDel to them would start dropping them due to a long wait on
dequeue, but for PS STAs they will be on the queues for a while.
Bypass CoDel while a STA is sleeping and for a while (10s) or
when the queue drains after it wakes up, and for frames that
were enqueued after the wakeup as well, which really is the
common case.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/ieee80211_i.h |  7 +++++
 net/mac80211/sta_info.c    |  6 ++++-
 net/mac80211/tx.c          | 52 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 64 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index c9e173767870..fc5f741957af 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -979,6 +979,7 @@ enum txq_info_flags {
 	IEEE80211_TXQ_AMPDU,
 	IEEE80211_TXQ_NO_AMSDU,
 	IEEE80211_TXQ_DIRTY,
+	IEEE80211_TXQ_PS_BACKLOG,
 };
 
 /**
@@ -991,6 +992,9 @@ enum txq_info_flags {
  * @schedule_order: used with ieee80211_local->active_txqs
  * @schedule_round: counter to prevent infinite loops on TXQ scheduling
  * @flags: TXQ flags from &enum txq_info_flags
+ * @ps_backlog_end: with %IEEE80211_TXQ_PS_BACKLOG, indicates when
+ *	the station woke up, i.e. frames before this were just queued
+ *	due to powersave
  * @txq: the driver visible part
  */
 struct txq_info {
@@ -1004,6 +1008,7 @@ struct txq_info {
 	struct sk_buff_head frags;
 
 	unsigned long flags;
+	codel_time_t ps_backlog_end;
 
 	/* keep last! */
 	struct ieee80211_txq txq;
@@ -2786,6 +2791,8 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
 			struct txq_info *txq, int tid);
 struct sk_buff *ieee80211_tx_dequeue_ps_release(struct ieee80211_local *local,
 						struct txq_info *txqi);
+void ieee80211_txq_ps_backlog_start(struct ieee80211_local *local,
+				    struct txq_info *txqi);
 void ieee80211_txq_purge(struct ieee80211_local *local,
 			 struct txq_info *txqi);
 void ieee80211_purge_sta_txqs(struct sta_info *sta);
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 74ce6833b73f..ff062c30e3d7 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2066,10 +2066,14 @@ void ieee80211_sta_ps_deliver_wakeup(struct sta_info *sta)
 	/* this can be called in process context, e.g. for mesh */
 	local_bh_disable();
 	for (i = 0; i < ARRAY_SIZE(sta->sta.txq); i++) {
+		struct txq_info *txqi;
+
 		if (!sta->sta.txq[i] || !txq_has_queue(sta->sta.txq[i]))
 			continue;
 
-		schedule_and_wake_txq(local, to_txq_info(sta->sta.txq[i]));
+		txqi = to_txq_info(sta->sta.txq[i]);
+		ieee80211_txq_ps_backlog_start(local, txqi);
+		schedule_and_wake_txq(local, txqi);
 	}
 	local_bh_enable();
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index e774b9d8d596..3ca0a814f735 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1380,6 +1380,55 @@ static void codel_drop_func(struct sk_buff *skb,
 	ieee80211_free_txskb(hw, skb);
 }
 
+/* bypass codel since PS can last a long time */
+static bool ieee80211_txq_codel_bypass(struct txq_info *txqi,
+				       const struct fq_flow *flow)
+{
+	struct sta_info *sta;
+	struct sk_buff *skb;
+
+	if (!txqi->txq.sta)
+		return false;
+
+	sta = container_of(txqi->txq.sta, struct sta_info, sta);
+	if (test_sta_flag(sta, WLAN_STA_PS_STA) ||
+	    test_sta_flag(sta, WLAN_STA_PS_DRIVER) ||
+	    test_sta_flag(sta, WLAN_STA_PS_DELIVER))
+		return true;
+
+	if (likely(!test_bit(IEEE80211_TXQ_PS_BACKLOG, &txqi->flags)))
+		return false;
+
+	/*
+	 * Stop treating as backlog after it cleared or after 1s
+	 * (the latter to avoid time wrap and issues from that).
+	 */
+#define IEEE80211_TXQ_MAX_PS_BACKLOG	MS2TIME(MSEC_PER_SEC)
+
+	if (!txqi->tin.backlog_packets ||
+	    codel_time_after(codel_get_time(),
+			     (codel_time_t)(txqi->ps_backlog_end +
+					    IEEE80211_TXQ_MAX_PS_BACKLOG))) {
+		clear_bit(IEEE80211_TXQ_PS_BACKLOG, &txqi->flags);
+		return false;
+	}
+
+	skb = skb_peek(&flow->queue);
+	return skb && codel_time_before(codel_skb_time_func(skb),
+					txqi->ps_backlog_end);
+}
+
+void ieee80211_txq_ps_backlog_start(struct ieee80211_local *local,
+				    struct txq_info *txqi)
+{
+	spin_lock_bh(&local->fq.lock);
+	if (txqi->tin.backlog_packets) {
+		txqi->ps_backlog_end = codel_get_time();
+		set_bit(IEEE80211_TXQ_PS_BACKLOG, &txqi->flags);
+	}
+	spin_unlock_bh(&local->fq.lock);
+}
+
 static struct sk_buff *fq_tin_dequeue_func(struct fq *fq,
 					   struct fq_tin *tin,
 					   struct fq_flow *flow)
@@ -1395,6 +1444,9 @@ static struct sk_buff *fq_tin_dequeue_func(struct fq *fq,
 	cparams = &local->cparams;
 	cstats = &txqi->cstats;
 
+	if (unlikely(ieee80211_txq_codel_bypass(txqi, flow)))
+		return fq_flow_dequeue(fq, flow);
+
 	if (flow == &tin->default_flow)
 		cvars = &txqi->def_cvars;
 	else
-- 
2.56.1

