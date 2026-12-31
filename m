Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710233;
	b=EnMf4/3oSrQavZtZWm021xhHJV/rZu05cS0luaNv7ydZ8FKbDG/wOnAyRgSL5qNv2e8E
	 X0+Ar5fNy12qbHWvGPjpckt+H5yFWcs6FDkUGRJL5h9gR2jSh+LAOKMEVYay+U1t1ED5f
	 s2YDO2D/YDxCq3JB+Blr4Tu3SoEmx3bJ+8GaCXBMgJzXJBfsd+zRn1DWZn/YzsZ5N9kpf
	 A3irGgtDi1oum8lN/aTG6gB6wwFTY4xeHpa87T6zKWlEzED50hBzybTaA94QqqlJi+LOE
	 7vqZd/FRr0w5FSEPa3zv1JIOyHkfRQg8ZeLiCLMJ8eqAwNmItboV+MGBfZpG9Da/kig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mlLKP7meC+UtnOgmVKrpjyOSZHEf/P88X5jwLdF6Ogs=;
	b=nz7LCs4hLzb/N3+OqHln22d7oukbJWOBBw3y3LBTds+Q5L1SyEW35YBzYN9qtJ3u1sxL
	 gQUa9Tpfy9qFY5A/revMsFOUpZqZ+J6p9jHSzUIyKiHFgLTssdfwElUn938EoOcOJAFRI
	 3fc+CJtOeu4v0CbhXf2nr7ysZOX6zp3S9T9eQEMhLy131xre3/iYdIejuRtm3xO+iz9d0
	 mDfZEktmIjyQCiYXDxlpnVb/owLNAs5/kEi27WUH3JNUqyre3wLnbTqM1YBhJLZv7cwnn
	 k8ALCNCwxr+BIFhkb0a9IKCXjnbxwRBXDjxZ2z+y7c7DZ9HAREbTmwcv3F8QIKEsMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=LfE5dYSG;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9074E606A68B
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9074E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=LfE5dYSG
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id DED5E240101
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:43:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710224;
	bh=mlLKP7meC+UtnOgmVKrpjyOSZHEf/P88X5jwLdF6Ogs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=LfE5dYSGrQDeh3LLrFG6wk3Oia2ohLQsPatQZuUCquOmv7HtDxPJ4sH4qa+1SLzkK
	 vEdEVBnb56Rw7wFni3w1soe247amNZTtYN0vRJepFNvEGn9Sp6e3pPoShDmtlYL7Er
	 QKH+gqKq8kcp4L8SWM+EYne2f1JoSMWkHV+9DysPNMk8qJr5tRZGwYg+BmUHyWXfiu
	 voEYLphrrV02tQXWUf5Lsknd3qJnSooOByUggKI6A0v7LbFBeIRlJWfirmeSYFIpGH
	 2lbRS5pz0rsAQSkG7Jkzr10UDbKrBvSWxm1qYKNpPD5ig/128jMxOFfoG8Hz1a+p5w
	 G87BrExqVKAkw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0MT65LhSz6v4W;
	Thu, 31 Dec 2026 10:43:38 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nick Kossifidis <mickflemm@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Thomas Huehn <thomas.huehn@hs-nordhausen.de>
Subject: [PATCH ath-next 1/2] wifi: ath9k: take the rates from ieee80211_get_tx_rates() again
Date: Thu, 31 Dec 2026 09:43:39 +0000
Message-ID: <20261231094315.591380-2-nick.hainke@posteo.de>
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

Since commit 7f3a6f5dd207 ("ath9k: switch to rate table based lookup")
ath9k copies the rate table of a station itself. What
ieee80211_get_tx_rates() adds for each frame is lost: RTS for legacy
rates above the RTS threshold, ERP protection, the short preamble and
control.skip_table.

Go back to ieee80211_get_tx_rates(), which reads the same table. It
needs the RCU read lock, which the queues scheduled after a reset do
not hold.

Tested with two AR9280 on 2.4 GHz, the access point sending UDP
datagrams of 1400 bytes. RTS frames in 10 s without and with the patch:

  legacy rates, RTS threshold 256      0   8403
  legacy rates, ERP protection         0   8693
  MCS rates, ERP protection          325   6714

With the short preamble allowed, frames at 11 Mbit/s had the long
preamble without the patch and the short one with it. No lockdep
report with PROVE_RCU and resets under load.

As an access point that forwards UDP from Ethernet to an AR9280 station
on 5 GHz, a PC Engines apu2 (AMD GX-412TC, four cores at 1 GHz) used
18.9% of its four cores without and 19.3% with the patch at 20000
datagrams of 200 bytes per second, and 8.15 and 8.23% at 50 Mbit/s of
1400 bytes (medians of ten alternating runs). Saturated HT20 throughput
was 87.7 (86.2 to 89.8) and 86.8 (86.1 to 88.6) Mbit/s.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 7f3a6f5dd207 ("ath9k: switch to rate table based lookup")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/xmit.c | 48 +++------------------------
 1 file changed, 5 insertions(+), 43 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index c8b9ef6dd6f7..08a79ceb63ff 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -160,52 +160,14 @@ static void ath_send_bar(struct ath_atx_tid *tid, u16 seqno)
 			   seqno << IEEE80211_SEQ_SEQ_SHIFT);
 }
 
-static bool ath_merge_ratetbl(struct ieee80211_sta *sta, struct ath_buf *bf,
-			      struct ieee80211_tx_info *tx_info)
-{
-	struct ieee80211_sta_rates *ratetbl;
-	u8 i;
-
-	if (!sta)
-		return false;
-
-	ratetbl = rcu_dereference_bh(sta->rates);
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
 static void ath_set_rates(struct ieee80211_vif *vif, struct ieee80211_sta *sta,
 			  struct ath_buf *bf)
 {
-	struct ieee80211_tx_info *tx_info;
-
-	tx_info = IEEE80211_SKB_CB(bf->bf_mpdu);
-
-	if (!ath_merge_ratetbl(sta, bf, tx_info))
-		ieee80211_get_tx_rates(vif, sta, bf->bf_mpdu, bf->rates,
-				       ARRAY_SIZE(bf->rates));
+	/* after a reset the queues are scheduled without the RCU read lock */
+	rcu_read_lock();
+	ieee80211_get_tx_rates(vif, sta, bf->bf_mpdu, bf->rates,
+			       ARRAY_SIZE(bf->rates));
+	rcu_read_unlock();
 }
 
 static void ath_txq_skb_done(struct ath_softc *sc, struct sk_buff *skb)
-- 
2.98.0

