Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710231;
	b=kahG/Zcpr4iUXlOWnopApQWxb0y3fqd2LvfG8dWiWI7V/l4xP2XW8FKSc4J79/wDqpw5
	 aFekgnmFX5kaaxq0dOEkbKlIhS0gXLwmGUa8+Lp7eT8PQYjeJsp/NAr4DxgFkzOdWDFt4
	 tiTiXAWh1xt3iyTFD5Su98K3ZdEsY8a7da8Z8tPwJ5ANGE5cevqagZ74O1dxEzB+tjQxi
	 4tzuBd5sUFf2+A8Sipd0bSVPaDBR1amQek78NGsChrf8JxAJR64nzMZOg9PUEHcIFQGfk
	 1IthUJdLCM97DSekLp8cwsvM9HuhV71G8NcRdqdeH4QPwlYlqFGcaFYRyiNP4OrzRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KKXtNrgsJ6LXlVrvO8G1ovtsYHJDYsHxJ1A8iwrLEKg=;
	b=lE1aL06nBP9eo3EvKqa9287+G7p9Xxe5DJsCSafD+DJh3X7SLKqS4e1dEq+1rMjEKiR+
	 eGfN1aQMQ77eZ25r5gHMj9i7n0O7/YGbeQjNb8ciZSwLVAIU2+vESeT3UV6g4WWB510iN
	 fusK2tFhukG6KMgwZ2+XnELtnx5JH8wuwHQTVRtzBDl0WU9uFaCm30N36VOXbyOxSgTF3
	 sJ06g8XcsQRbsnaBPEUQ1SPOENzPKgJ8cC9SeiJDfVcR+mbLZrmG1bAarvWAGwOGmWHqD
	 g7jJHwsKD24LnC6Z/unHsnlpOusuca2yKGr2SBs0vY0itwT6O2F57ZMGYWPFE61YSEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Zd4QHCum;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55EF606A683
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55EF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Zd4QHCum
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id E032B240027
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:43:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710222;
	bh=KKXtNrgsJ6LXlVrvO8G1ovtsYHJDYsHxJ1A8iwrLEKg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=Zd4QHCum6FYN2v8LnZd3DKhjEi6YvuOQOc9jNg4Bji+z8qsFhyTp2CEVvKvc3YxE1
	 x20HUhDXw06vTSQHVCwFc9gZvf/g+koOoPSFOxo6aPwAQ00TY3pa8ZF/mT8/ugxGjQ
	 2EX+TYzpY07Q5vWma9Sj2y0aNIlp3adfa0o00cp51JQSzhgczTRhm+hWUOJiOFPbBn
	 Za8o6WhElpJLo20qPeXJTrZ/ystVGZacnqEy3u3PyTsgLtVQx8mnjsSTJOKbtzcpuY
	 kOwDBJZ5uXwtLeqD7pTuSABrKXz3JyLtzxRnfyXcmS7CpX+L0eE/DGQ+sQPBjmQ4B5
	 3h7CEMn9BlDBQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0MT92qmKz6v4X;
	Thu, 31 Dec 2026 10:43:41 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nick Kossifidis <mickflemm@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Thomas Huehn <thomas.huehn@hs-nordhausen.de>
Subject: [PATCH ath-next 2/2] wifi: ath5k: take the rates from ieee80211_get_tx_rates() again
Date: Thu, 31 Dec 2026 09:43:42 +0000
Message-ID: <20261231094315.591380-3-nick.hainke@posteo.de>
In-Reply-To: <20261231094315.591380-1-nick.hainke@posteo.de>
References: <20261231094315.591380-1-nick.hainke@posteo.de>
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

Since commit a5d862da9105 ("ath5k: switch to rate table based lookup")
ath5k copies the rate table of a station itself. What
ieee80211_get_tx_rates() adds for each frame is lost: RTS above the RTS
threshold, ERP protection, the short preamble and control.skip_table.
ath5k takes RTS and CTS-to-self from the flags of the first rate, which
the rate table does not set, so it sends neither.

Go back to ieee80211_get_tx_rates(), which reads the same table.

Compile-tested only. The same change in ath9k is tested on AR9280.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: a5d862da9105 ("ath5k: switch to rate table based lookup")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath5k/base.c | 44 ++-------------------------
 1 file changed, 2 insertions(+), 42 deletions(-)

diff --git a/drivers/net/wireless/ath/ath5k/base.c b/drivers/net/wireless/ath/ath5k/base.c
index 610a3321b497..564b120e266a 100644
--- a/drivers/net/wireless/ath/ath5k/base.c
+++ b/drivers/net/wireless/ath/ath5k/base.c
@@ -727,43 +727,6 @@ ath5k_get_rate_hw_value(const struct ieee80211_hw *hw,
 	return hw_rate;
 }
 
-static bool ath5k_merge_ratetbl(struct ieee80211_sta *sta,
-				struct ath5k_buf *bf,
-				struct ieee80211_tx_info *tx_info)
-{
-	struct ieee80211_sta_rates *ratetbl;
-	u8 i;
-
-	if (!sta)
-		return false;
-
-	ratetbl = rcu_dereference(sta->rates);
-	if (!ratetbl)
-		return false;
-
-	if (tx_info->control.rates[0].idx < 0 ||
-	    tx_info->control.rates[0].count == 0)
-	{
-		i = 0;
-	} else {
-		bf->rates[0] = tx_info->control.rates[0];
-		i = 1;
-	}
-
-	for ( ; i < IEEE80211_TX_MAX_RATES; i++) {
-		bf->rates[i].idx = ratetbl->rate[i].idx;
-		bf->rates[i].flags = ratetbl->rate[i].flags;
-		if (tx_info->control.use_rts)
-			bf->rates[i].count = ratetbl->rate[i].count_rts;
-		else if (tx_info->control.use_cts_prot)
-			bf->rates[i].count = ratetbl->rate[i].count_cts;
-		else
-			bf->rates[i].count = ratetbl->rate[i].count;
-	}
-
-	return true;
-}
-
 static int
 ath5k_txbuf_setup(struct ath5k_hw *ah, struct ath5k_buf *bf,
 		  struct ath5k_txq *txq, int padsize,
@@ -796,11 +759,8 @@ ath5k_txbuf_setup(struct ath5k_hw *ah, struct ath5k_buf *bf,
 	else
 		sta = NULL;
 
-	if (!ath5k_merge_ratetbl(sta, bf, info)) {
-		ieee80211_get_tx_rates(info->control.vif,
-				       sta, skb, bf->rates,
-				       ARRAY_SIZE(bf->rates));
-	}
+	ieee80211_get_tx_rates(info->control.vif, sta, skb, bf->rates,
+			       ARRAY_SIZE(bf->rates));
 
 	rate = ath5k_get_rate(ah->hw, info, bf, 0);
 
-- 
2.98.0

