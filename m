Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423586;
	b=ELwkloDIImu0ukIce6fpqBb8V7x3X9FpPxGas2Ou2LNd0VB0V6uDchgHkKx6Y/73pbVF
	 OnTc6DRwESvBJxo69N8e2mkBdKvNt9bLwloTF7tWRNQ4sqxKFSqDZFeGD26Jzff77kOqW
	 tarFizCKEN66Z8eZdYGYIvRKlOC1wAmXKyY7mKNZ2npOrrtXUI4kTzPfDt1ZSZ7AXricE
	 cTIf0FWR26aFiK640nZf1na563Lj+JAsNodradRMrYiQy8LOvq29WKTZlQjcyFL5HINqa
	 Y1depYK4FumFRLSU7FP3J/RB8cVyjz2i+w6ZUhq4CBoNOWXOeVkVMavnwVyOWmsH+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423586;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=z+dHOlgD8+uUH62GrdluXFOS18Z4P9NJvHdEr+0w5tw=;
	b=BhtazfOHVWpnEHawo9BzLxz++MJ7YC2oZ+WBOzSla1vCvVCNm7rcZSHT2CER2ZspLKus
	 6lR7Hn2tFajpgRqxr6jtnRBITQ69Gvd36JvU66nKF+HMCCRQfvzKp55gXW/l9h+OwLMv8
	 edqF00X+s0AmikhpM+O1yC1qpmXiM01f+nCUuSVmiMXFjZHleoVHpDIqE9jPl/EjqjeG1
	 HMnM4bzvxfCiO9IQWoUhCJliqDmNwdXAhZvAijboENFeBbOfey0nla+htPdxQ2ua6xctK
	 clzYe0CXs9e03kfsnTU1Aq1eWXY9XayNqT3QPDGxNiztSa40pIO3CoHhMpt5DcnY8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=x+q3GMLA;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D6E606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=x+q3GMLA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=z+dHOlgD8+uUH62GrdluXFOS18Z4P9NJvHdEr+0w5tw=;
	t=1797423586; x=1798633186; b=x+q3GMLAICSemi05Rw83mvQ2dpKdlcvSM52qJJQyUWw4rFo
	R1MlHcLBp4oiNs/1hQRMAnhebT1Qs4ysGIKbwwS1eq7mq9NSYZk7QcEFEkhF1ULdSFD8BYdKshxms
	WQB3nIEbYEvt4Uei73oyg0ANqkd3AcO2ZW83KbjSx7xF/FSpk7RTc2s+yIIJiIuexWcn92Gr86Ozp
	0a1cK7SbEiJD9rTan+ROj6JcpWiSGBcMh3xYPGmooOwwzwo1RgxHNhnMVk0MWcs+Fs5d9nsDAj3T2
	nlg/GJNQiwG2MUb6FoYpscNNQLPn3hrJJJ2rmcPLu5Yhrg7JpQikj83QPtpVFZew==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnys-00000002gob-3lm7;
	Wed, 16 Dec 2026 13:19:41 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 24/30] wifi: mac80211: encapsulate fast-xmit frames at TXQ dequeue
Date: Wed, 16 Dec 2026 13:13:46 +0100
Message-ID: <20261216131829.397618a67cf5.I79ca20a109d2d4d7108f500a94aa5ea5d8ed0e41@changeid>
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

Instead of building the 802.11 header using fast-xmit when a
frame is transmitted, keep it on the TXQ in ethernet format,
and build the header on dequeue. For now only for fast-xmit,
but the target is to handle (almost) all frames that way so
we get better reactivity to changes while the frames are on
the queue, and can (eventually) also transfer the queues of
one AP MLD to another during SMD Transition.

For now, this breaks software A-MSDUs (we can't build those
in ethernet format), the next patch creates them at dequeue
instead of enqueue, also improving reactivity.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/ieee80211_i.h |  7 ++++
 net/mac80211/tx.c          | 83 +++++++++++++++++++++++++++++++++++---
 2 files changed, 84 insertions(+), 6 deletions(-)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index abba74a235d2..db06959c4fd3 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -184,6 +184,13 @@ typedef unsigned __bitwise ieee80211_tx_result;
 
 #define IEEE80211_TX_UNICAST		BIT(1)
 
+/*
+ * Internally, use "need encap" since it's the better name, but the
+ * hardware might do it instead of sofwtare, so alias it to the HW
+ * flag - that way don't need to translate.
+ */
+#define IEEE80211_TX_INTFL_NEED_80211_ENCAP	IEEE80211_TX_CTL_HW_80211_ENCAP
+
 struct ieee80211_tx_data {
 	struct sk_buff *skb;
 	struct sk_buff_head skbs;
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index dfd51cfe309e..93747198a824 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4007,6 +4007,31 @@ void __ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 	kfree_skb(skb);
 }
 
+static bool ieee80211_xmit_fast_queue(struct ieee80211_sub_if_data *sdata,
+				      struct sta_info *sta,
+				      const struct ieee80211_fast_tx *fast_tx,
+				      struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+
+	memset(info, 0, sizeof(*info));
+	info->band = fast_tx->band;
+	info->control.vif = &sdata->vif;
+	info->flags = IEEE80211_TX_CTL_FIRST_FRAGMENT |
+		      IEEE80211_TX_CTL_DONTFRAG |
+		      IEEE80211_TX_INTFL_NEED_80211_ENCAP;
+	info->control.flags = IEEE80211_TX_CTRL_FAST_XMIT |
+			      u32_encode_bits(IEEE80211_LINK_UNSPECIFIED,
+					      IEEE80211_TX_CTRL_MLO_LINK);
+
+#ifdef CONFIG_MAC80211_DEBUGFS
+	if (sdata->local->force_tx_status)
+		info->flags |= IEEE80211_TX_CTL_REQ_TX_STATUS;
+#endif
+
+	return ieee80211_queue_skb(sdata->local, sdata, sta, skb);
+}
+
 static bool ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 				struct sta_info *sta,
 				struct ieee80211_fast_tx *fast_tx,
@@ -4016,8 +4041,7 @@ static bool ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 	struct ieee80211_hdr *hdr = (void *)fast_tx->hdr;
 	struct tid_ampdu_tx *tid_tx = NULL;
 	struct sk_buff *next;
-	struct ethhdr eth;
-	u8 tid = IEEE80211_NUM_TIDS;
+	u8 tid;
 
 	/* control port protocol needs a lot of special handling */
 	if (cpu_to_be16(ethertype) == sdata->control_port_protocol)
@@ -4042,8 +4066,6 @@ static bool ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 		}
 	}
 
-	memcpy(&eth, skb->data, ETH_HLEN - 2);
-
 	/* after this point (skb is modified) we cannot return false */
 	skb = ieee80211_tx_skb_fixup(skb, ieee80211_sdata_netdev_features(sdata));
 	if (!skb)
@@ -4051,8 +4073,14 @@ static bool ieee80211_xmit_fast(struct ieee80211_sub_if_data *sdata,
 
 	skb_list_walk_safe(skb, skb, next) {
 		skb_mark_not_on_list(skb);
-		__ieee80211_xmit_fast(sdata, sta, fast_tx, skb, tid_tx,
-				      eth.h_dest, eth.h_source);
+
+		skb = skb_share_check(skb, GFP_ATOMIC);
+		if (unlikely(!skb))
+			continue;
+
+		/* can only fail if the station is no longer uploaded */
+		if (!ieee80211_xmit_fast_queue(sdata, sta, fast_tx, skb))
+			ieee80211_free_txskb(&sdata->local->hw, skb);
 	}
 
 	return true;
@@ -4121,6 +4149,40 @@ static void ieee80211_txq_mcast_ps(struct ieee80211_local *local,
 		IEEE80211_SKB_CB(skb)->flags |= IEEE80211_TX_CTL_SEND_AFTER_DTIM;
 }
 
+static int ieee80211_txq_build_hdr(struct ieee80211_tx_data *tx)
+	__must_hold_shared(RCU)
+{
+	const struct ieee80211_fast_tx *fast_tx;
+	struct sk_buff *skb = tx->skb;
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ethhdr eth;
+
+	info->flags &= ~IEEE80211_TX_INTFL_NEED_80211_ENCAP;
+
+	fast_tx = rcu_dereference(tx->sta->fast_tx);
+	if (fast_tx && fast_tx->key == tx->key) {
+		memcpy(&eth, skb->data, ETH_HLEN - 2);
+		if (ieee80211_fast_tx_encap(tx->sdata, fast_tx, skb,
+					    eth.h_dest, eth.h_source)) {
+			ieee80211_free_txskb(&tx->local->hw, skb);
+			return -ENOMEM;
+		}
+		return 0;
+	}
+
+	info->control.flags &= ~IEEE80211_TX_CTRL_FAST_XMIT;
+
+	/* use sta->sdata for VLAN, info->control.vif is the AP */
+	skb = ieee80211_build_hdr(tx->sta->sdata, skb, tx->sta);
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	ieee80211_set_qos_hdr(tx->sta->sdata, skb);
+	dev_sw_netstats_tx_add(skb->dev, 1, skb->len);
+	tx->skb = skb;
+	return 0;
+}
+
 static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 					      struct ieee80211_txq *txq,
 					      bool ps_release)
@@ -4229,6 +4291,15 @@ static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 		info->flags |= (IEEE80211_TX_CTL_AMPDU |
 				IEEE80211_TX_CTL_DONTFRAG);
 
+	/* the fast-xmit check here distinguishes from HW offload */
+	if (info->flags & IEEE80211_TX_INTFL_NEED_80211_ENCAP &&
+	    info->control.flags & IEEE80211_TX_CTRL_FAST_XMIT) {
+		if (ieee80211_txq_build_hdr(&tx))
+			goto begin;
+		skb = tx.skb;
+		hdr = (struct ieee80211_hdr *)skb->data;
+	}
+
 	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
 		if (!ieee80211_hw_check(&local->hw, HAS_RATE_CONTROL)) {
 			r = ieee80211_tx_h_rate_ctrl(&tx);
-- 
2.56.1

