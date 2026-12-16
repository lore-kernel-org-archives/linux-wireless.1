Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423551;
	b=09hGvy78vJeNLL8HqDZmY1YzV6KiTjVxCtwRHhlAOEGgRdl1A6K9PX16ytQHx4PYOvzl
	 HbM5nTmVmJxDvdf29aVGp+ZNkiA0YK2IpcYw+wzaVYVqjA8UDc1u6CFfenLlfga1aykO0
	 ORnE74UHaIgvzBkU7XYjRk4GMFHPAnpsbr1+P66uDYBouvBviAb/fKUIWYdHNta48EiEQ
	 ZQ3MSyLukhLnC9uB+f3FM13VNRIQw/Fotu0Sxr1nO0e1HwMwusm4rdRFrUEB3IvSB7fC5
	 vFHK8eEKsocFG4DnR/ngStncizlo/K3fxYg0/CVcuT5mJqWW1BLdmlEnzB188s8zNzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423551;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EKnm4g9Q/pzwdp+ggwKU40C7QoxqM7/kPgFvswRkepA=;
	b=ltZ77W0bbGs2SqxWWjOgI5MLlfb6vPrFPrWg4JaaZinqgm8hy2RT/6jPcrwP6bO+p4ds
	 H6Dm8dYXH2COI9ZEB3xqvKB+V93Uu2hl1ZgbbAXK89STQvMjsjTqnQ5CLhLU3dvYKNU1T
	 2gYoYQTsr9ZUrCbmHN3UjCMyPTV+G7i/UcMFpNJjLS0pFy4mv1QApLUTjOBM4NH+JOrRR
	 dsqIaEcCjWiBRBhZaX2+RQTrr2tflJ184JbCsbs9b34Dy+vGzorYlej3T1IjMN1G6IBo0
	 DWa7g0AoXyHrJt991n8wGrHUIYk8lGoV1btRqXub+Z5VTi2vs9IkORxAQTAdZxL6g7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Qc9MXQcz;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85903606A322
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Qc9MXQcz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=EKnm4g9Q/pzwdp+ggwKU40C7QoxqM7/kPgFvswRkepA=;
	t=1797423551; x=1798633151; b=Qc9MXQcz/Hbc0kw2abXUSmRSEPVHxmfNcqPNU3lq0LEwXd9
	OCTrdOyia7M/4DnfMUe9jFjt3dvjTc1hNQK9e+dQITBypCQsYbAOp+7exmbos57Xn1JNSbHnuXJcM
	GFW8gyMGUZdF+3usU2BWRvMYHEMFUSjPWcCoE3msSJe2TVS7j5F3hm64A5ezYjMButR95fSCdY3MX
	kqV5bDhV3kQWzMMGJM+gZ+eT2DClappnvXynZkNApBj17u5r/7Z2qepzw8SVJMfLDQXZwDtfOPs47
	B0+AhaT9gKeROHLLHmLRs42rPUqZ9ayjPO6/+O4sWgrTravW9fyBVXq4gUiAyNrQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnyO-00000002gob-2M7u;
	Wed, 16 Dec 2026 13:19:08 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 16/30] wifi: mac80211: move ieee80211_txq_enqueue() up
Date: Wed, 16 Dec 2026 13:13:38 +0100
Message-ID: <20261216131829.5deb48b300eb.Ideed75ef92bc6c4c7c958b47bd39a88c137cb961@changeid>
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

ieee80211_txq_enqueue() will be needed by the powersave buffering
code, so move it and the helpers it uses before that, to avoid a
forward declaration. No functional changes.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/tx.c | 126 +++++++++++++++++++++++-----------------------
 1 file changed, 63 insertions(+), 63 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 4dc3a1982c20..23c49492ad59 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -308,6 +308,69 @@ ieee80211_tx_h_check_assoc(struct ieee80211_tx_data *tx)
 	return TX_CONTINUE;
 }
 
+static void ieee80211_set_skb_enqueue_time(struct sk_buff *skb)
+{
+	struct sk_buff *next;
+	codel_time_t now = codel_get_time();
+
+	skb_list_walk_safe(skb, skb, next)
+		IEEE80211_SKB_CB(skb)->control.enqueue_time = now;
+}
+
+static void fq_skb_free_func(struct fq *fq,
+			     struct fq_tin *tin,
+			     struct fq_flow *flow,
+			     struct sk_buff *skb)
+{
+	struct ieee80211_local *local;
+
+	local = container_of(fq, struct ieee80211_local, fq);
+	ieee80211_free_txskb(&local->hw, skb);
+}
+
+static void ieee80211_txq_enqueue(struct ieee80211_local *local,
+				  struct txq_info *txqi,
+				  struct sk_buff *skb)
+{
+	struct fq *fq = &local->fq;
+	struct fq_tin *tin = &txqi->tin;
+	struct sta_info *sta = NULL;
+	u32 flow_idx;
+
+	ieee80211_set_skb_enqueue_time(skb);
+
+	spin_lock_bh(&fq->lock);
+	/* TXQ becomes non-empty, update TIM if STA is sleeping */
+	if (txqi->txq.sta && !txq_has_queue(&txqi->txq)) {
+		sta = container_of(txqi->txq.sta, struct sta_info, sta);
+		if (!test_sta_flag(sta, WLAN_STA_PS_STA) &&
+		    !test_sta_flag(sta, WLAN_STA_PS_DRIVER))
+			sta = NULL;
+	}
+
+	/*
+	 * For management frames, don't really apply codel etc.,
+	 * we don't want to apply any shaping or anything we just
+	 * want to simplify the driver API by having them on the
+	 * txqi.
+	 */
+	if (unlikely(txqi->txq.tid == IEEE80211_NUM_TIDS)) {
+		IEEE80211_SKB_CB(skb)->control.flags |=
+			IEEE80211_TX_INTCFL_NEED_TXPROCESSING;
+		__skb_queue_tail(&txqi->frags, skb);
+	} else {
+		flow_idx = fq_flow_idx(fq, skb);
+		fq_tin_enqueue(fq, tin, flow_idx, skb,
+			       fq_skb_free_func);
+	}
+	spin_unlock_bh(&fq->lock);
+
+	if (sta) {
+		sta_info_recalc_tim(sta);
+		sta_info_schedule_cleanup(local);
+	}
+}
+
 /* This function is called whenever the AP is about to exceed the maximum limit
  * of buffered frames for power saving STAs. This situation should not really
  * happen often during normal operation, so dropping the oldest buffered packet
@@ -1332,15 +1395,6 @@ static struct txq_info *ieee80211_get_txq(struct ieee80211_local *local,
 	return to_txq_info(txq);
 }
 
-static void ieee80211_set_skb_enqueue_time(struct sk_buff *skb)
-{
-	struct sk_buff *next;
-	codel_time_t now = codel_get_time();
-
-	skb_list_walk_safe(skb, skb, next)
-		IEEE80211_SKB_CB(skb)->control.enqueue_time = now;
-}
-
 static u32 codel_skb_len_func(const struct sk_buff *skb)
 {
 	return skb->len;
@@ -1471,60 +1525,6 @@ static struct sk_buff *fq_tin_dequeue_func(struct fq *fq,
 			     codel_dequeue_func);
 }
 
-static void fq_skb_free_func(struct fq *fq,
-			     struct fq_tin *tin,
-			     struct fq_flow *flow,
-			     struct sk_buff *skb)
-{
-	struct ieee80211_local *local;
-
-	local = container_of(fq, struct ieee80211_local, fq);
-	ieee80211_free_txskb(&local->hw, skb);
-}
-
-static void ieee80211_txq_enqueue(struct ieee80211_local *local,
-				  struct txq_info *txqi,
-				  struct sk_buff *skb)
-{
-	struct fq *fq = &local->fq;
-	struct fq_tin *tin = &txqi->tin;
-	struct sta_info *sta = NULL;
-	u32 flow_idx;
-
-	ieee80211_set_skb_enqueue_time(skb);
-
-	spin_lock_bh(&fq->lock);
-	/* TXQ becomes non-empty, update TIM if STA is sleeping */
-	if (txqi->txq.sta && !txq_has_queue(&txqi->txq)) {
-		sta = container_of(txqi->txq.sta, struct sta_info, sta);
-		if (!test_sta_flag(sta, WLAN_STA_PS_STA) &&
-		    !test_sta_flag(sta, WLAN_STA_PS_DRIVER))
-			sta = NULL;
-	}
-
-	/*
-	 * For management frames, don't really apply codel etc.,
-	 * we don't want to apply any shaping or anything we just
-	 * want to simplify the driver API by having them on the
-	 * txqi.
-	 */
-	if (unlikely(txqi->txq.tid == IEEE80211_NUM_TIDS)) {
-		IEEE80211_SKB_CB(skb)->control.flags |=
-			IEEE80211_TX_INTCFL_NEED_TXPROCESSING;
-		__skb_queue_tail(&txqi->frags, skb);
-	} else {
-		flow_idx = fq_flow_idx(fq, skb);
-		fq_tin_enqueue(fq, tin, flow_idx, skb,
-			       fq_skb_free_func);
-	}
-	spin_unlock_bh(&fq->lock);
-
-	if (sta) {
-		sta_info_recalc_tim(sta);
-		sta_info_schedule_cleanup(local);
-	}
-}
-
 bool ieee80211_txq_queue_filtered(struct ieee80211_local *local,
 				  struct txq_info *txqi, struct sk_buff *skb)
 {
-- 
2.56.1

