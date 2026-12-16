Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423568;
	b=dxUzmWPVoQ5VGqnhsxTPojQ4uEi7cQAMoJ1oJwMMIM8Z8Poxjg3t7/RdwXZ1Ge1o8yH6
	 VEz7tUygoATB/qT8mOnGoidBtm6IVMszK2mUSsw2gKDWXU9rVMyfhUt76PFmAFrHj+duP
	 jB3Xq0zqHLcBiR36zEWyiQIQfes3M4fLXg2HAB9U8ak+1jDJA4VpZln4hpEMUme+mPVIY
	 t3mXJ64W3RKoIuXpU3NQyD+d5IeG0WiR5N6qyd+P+zDESvxQTpxbNx1tA0dVixBUIWkuk
	 gPN3EiQ6sMTcrfx2fY2WyzXqQagCA2+mbro5hzBcfiyetCEkOPbRnyReI3dGBGGoB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423568;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2IaJPnFXsmV3Q5uIckTDRvkg3TXnafoNxsU2zB9R4rY=;
	b=YfAhxttKoCakUL3k67xoycywlxiUZcmr2EqP1y9ROMToVOfbaFbAHJLZVPoOZD6VUx7+
	 Mu9JAjGPaVMgAs6GOeGHpIH8zWZIfnM+GbfPAYUXB9B7imdFe9pCz9PBnV5N+4zsb/8II
	 YMk2ovrMjCw4g50f5hg1m1TNsS2tg7HnDnUxTChA+6ajXIgIFtsgQ+I5qTaER5hw/Np81
	 gPMg7mGbBAH3qxZQdBncBWnvl/BsuJOmcNcHRc2K9xd4C3R/n/CcFEirtfVB4AKIa/R6A
	 l6pVPLOBGOXJIILGEFcP2qeLQyCp+TJUVK7XshZDIegnUg1c48CipcIkkAUADF0Fmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Nkw8KQCL;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D0F606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Nkw8KQCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=2IaJPnFXsmV3Q5uIckTDRvkg3TXnafoNxsU2zB9R4rY=;
	t=1797423567; x=1798633167; b=Nkw8KQCLTuyXS36N03vxw6/0yuybaYn+gXhBuSZgu3GI5hP
	tyxP9nmZ8NNkmqVt5G1Qk06pGvRqVfeFOIQVQsBAT1L/eAUHf70Sy6iNogiRMVkHVjhKJgc4ZWMbe
	Zm0WxoBE5ykAWSSc568YNjRgLxqVvgJxdOWMcLGyuxsMr3d8J3so7U6kGD1cgOhoxnk4+x/JPyAm4
	xH17+l4Mv1xaoWVw/uon49nY6vQgr+W4c5IEME85tuHGG6AdqveKvDsRakvAhPyH9GA5bxxH+4W2w
	bQeibZpLEm4aRxGxYH2ppokQi3d+qoNKSPiYnlY42fllUmLhYEzwPdEqbD0D/LDA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnyd-00000002gob-3SmC;
	Wed, 16 Dec 2026 13:19:24 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v3 19/30] wifi: mac80211: avoid reordering PS-release MMPDUs
Date: Wed, 16 Dec 2026 13:13:41 +0100
Message-ID: <20261216131829.1c6aed90b1db.I95f4e1e96d78128cfc62f0dd34b6601185feb553@changeid>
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

MMPDUs released during powersave are transmitted through the
'pending' queues, per AC/HW queue, based on the SKB HW queue
mapping. This can mix up their order because we try to send
e.g. AddBA request for an AC on that AC, and if the station
then goes to sleep they might be released on wakeup together,
and cross on the TXQs.

To avoid this, assign the HW queue based on the TXQ AC when
releasing frames after/during powersave.

This isn't a new issue, but is much easier to fix now.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
---
 net/mac80211/tx.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index b820d2a69123..d7ff6903a3cd 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4279,7 +4279,18 @@ EXPORT_SYMBOL(ieee80211_tx_dequeue);
 struct sk_buff *ieee80211_tx_dequeue_ps_release(struct ieee80211_local *local,
 						struct txq_info *txqi)
 {
-	return __ieee80211_tx_dequeue(&local->hw, &txqi->txq, true);
+	struct ieee80211_txq *txq = &txqi->txq;
+	struct sk_buff *skb;
+
+	skb = __ieee80211_tx_dequeue(&local->hw, txq, true);
+	if (!skb)
+		return NULL;
+
+	/* to avoid buffered MMPDUs for different ACs crossing each other */
+	skb_set_queue_mapping(skb, txq->ac);
+	IEEE80211_SKB_CB(skb)->hw_queue = txq->vif->hw_queue[txq->ac];
+
+	return skb;
 }
 
 static inline s32 ieee80211_sta_deficit(struct sta_info *sta, u8 ac)
-- 
2.56.1

