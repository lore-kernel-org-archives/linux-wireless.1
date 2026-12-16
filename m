Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423005;
	b=nQzGu1xgYNauMWGxfPmkKvHX+KIBRSOUQo+IYGBPar7gu3yabSjR5Y8JvYgvybDQaax5
	 WKow6UHszTqTJ7gBolfzSs2EDfVn0cva7Zm+y8wYzZLMx+YCcyAItLjSZmXGMgtRuSAud
	 K1e1Gwc3HsGIzlKxFGuDyxkyrBtvfmIe4ej9OSXvDq+EXxq2mABe07rxKxteq8Pff78UJ
	 58AyiIivpoyJo+h3bP3kaCahhus1z4YCTm6c670M52j4E5iut1RCtCJlKtHZoODfwaDxJ
	 4+jttkpBCKMA1Wvf/rbC+uP11Vm1GHz0X+hgsl3j3Gl/mRd8dOSxXMTy9wLMjrK/7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423005;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2IaJPnFXsmV3Q5uIckTDRvkg3TXnafoNxsU2zB9R4rY=;
	b=Yl+3wFzsDGlUGswIZ7VFMOIusMx2bwSXeVo2/pvWCz22KrGzFmqsr87ZGepVpEn6iYZW
	 O3ic9HDXrww8gpX09LVN+vJudQFbk4DTGuu88TzqWXb1nY/chED1vMt+gAVSfAk3zijBI
	 ethSulg2A6bj/FqLiWVpXUA2NAzEDRm8P1ZlXs+bH/10xCyT0NMzmVGiqBbCfI8gxgi45
	 ZXrLYrz1t3+Ix6v8+RIfGbdxbWGz5pZD7Onfb9ikFG3tMUGt0qzRacNJK1oo9A6nODNQM
	 Yj07ZxUcmx1aK8o55cyuapzg32beiBmSECyGg/n2nmhqm4a9NcZRAOrnYoRgeOZAdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=wGfN51Ru;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7DD606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 12:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=wGfN51Ru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=2IaJPnFXsmV3Q5uIckTDRvkg3TXnafoNxsU2zB9R4rY=;
	t=1797423004; x=1798632604; b=wGfN51RuaV5XTqwxipMw7LWp8Ys3zke/gDnafvbYuMNykTU
	VQnPwZWqO0f8gEejcFdPKwIsoCBONT4E4Jc1rxaBiTQGskSPOATK7MUW7VWv9beBLiD2FDYc3PSlx
	bcBPc3YMqhv3+2Nwl6Sr6N2avsjdad06UtRwBdk0bs0YETDKqN800OnR0QPGzHIrAA3kupMjsgbTm
	L/UM4T7K3qfKihn2Um1aUe68lUr+OphvksKeRMq+zAs7wNubIPmdVTCR6PA2ZThQUQwZpB1bfnift
	NfXSmiAN8cmumE5YyV+ETICKhdf7pDuNUE3v60PkSHlIuaR/zglwcKx0heWfot9A==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdnpY-00000002aom-0GuP;
	Wed, 16 Dec 2026 13:10:01 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: linux-wireless@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH v2 19/30] wifi: mac80211: avoid reordering PS-release MMPDUs
Date: Wed, 16 Dec 2026 13:07:20 +0100
Message-ID: <20261216130817.73a33e21ceca.I95f4e1e96d78128cfc62f0dd34b6601185feb553@changeid>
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

