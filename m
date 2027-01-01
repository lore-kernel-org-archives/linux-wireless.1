Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807360;
	b=aCDjBnlktmZic1sFy/CaffCUgf8A1LV0EYwlbWyP1cSFhsb0WKwZN1ZG2kVFe9q1yWYC
	 xCJErXIix8rFP8TXbr9iRQE8qmTl9PK7R9Hzyl++bVAY97KcJn6tryWIgU15mBqzOTlcn
	 59AjyrRn1sXZG5Y4p4QUnFLbF9SCLGovcaDY0tiIIKFNcIc1nJCRGMOH7ByOmRNDLG71R
	 KOJH0k/UEjD5nIxXIfqRfJyqSgw0wJpklpzkk5oHBC5DZA8uiz+fEic6EV+O/1tmK6wOU
	 w0e3yhUFZTilG8h8NqqajZQVyJNgm8xpbGwgh7BcIQiwQNU/k4MgXsePq+vD9ZaZ+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=jz78JVTpPthxbYlGhPrdOL+dq0lrsErOEB9YMx61Ih4=;
	b=gZIZAw7HfOL8X7rupSZKz19T9p5hrQdppUU9IEhFOgqlD4pMm6P0EOOyFQEo2tPio29z
	 Skawp0d03vPN7Uj5rLqR3XfASgxqX7SL8nAQjz7YkDy3mGf5iiOYhopdZvAMbWdZ2uH18
	 J/gkCHWkcK5LTTKADfQcNHxZzOrWRluVueoZ/hdJaQpcd4Q0/AarBWB9AHyop3iYNP3Io
	 4z1L5Nmx4fK5+zGE1VfZ0FAZrYlC+J/bxdQPOYCP+eDe4b2+/hXDjAfJt07c4mZf5Yc1T
	 MR6oS/PkFfqSqRSp/1bxej+kgCVRhMuj/qLz8dMAvZxxohYYmzzDR8Wvrqba2fFtajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b="DMxR/oTa";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E6E606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 12:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=DMxR/oTa
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id C00F8240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:42:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798807356;
	bh=jz78JVTpPthxbYlGhPrdOL+dq0lrsErOEB9YMx61Ih4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=DMxR/oTaOofb1PeqOn3p3E5+y9uTLUuwCtFZ72Nf8CiU8BZs2zB0pswZDLlVhnUB1
	 /pr6oE5/4GzhNLEb/iNq/s0xgCGOURu/t64fGZ1uKikkuKis8nioNl14DvRzX9Otn+
	 uFpVMBLMCFblXO7F1JVi7aZJzxpqNLvhlU+ODI3UfWpDFAq9Psm9OF4DxipPbukUJr
	 J541fUhkgs8i7ko3dVwPcg3yZnb73J+9wD1ACNI4U9mBHnK0n0SpzFsewEFDwws0vV
	 PSJFbF/ELQRdUmB2bKC8o+W0iEwTd2wd06YA8goNQlFlVriSOShgojjsgm9r+BiCIk
	 PBF6PDUAxKzOg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k13P55FwBz9rxL;
	Fri,  1 Jan 2027 13:42:33 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH ath-next] wifi: ath9k: do not charge airtime for flushed frames
Date: Fri, 01 Jan 2027 12:42:33 +0000
Message-ID: <20270101124217.214176-1-nick.hainke@posteo.de>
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

When a reset drains the hardware queues, ath_drain_txq_list() completes
every pending buffer with a zeroed TX status and ATH9K_TX_FLUSH.
ath_tx_process_buffer() still registers airtime for it, and with a
zeroed status that is one transmission at the first rate of the frame,
whatever happened to the frame on the air.

Skip the airtime for flushed buffers, like the rate control status.

On an AR9280 AP on ath-next with a saturated UDP downlink, 21 queue
drains registered 59 ms of airtime in 32 calls. With the patch 24
drains registered none.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 63fefa050477 ("ath9k: Introduce airtime fairness scheduling between stations")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Test: kprobes on ath_drain_all_txq() and
ieee80211_sta_register_airtime() during 10 pairs of resets through
debugfs, 100 Mbit/s of UDP offered to one station. The probes count
what is registered during a drain, not what was on the air.

 drivers/net/wireless/ath/ath9k/xmit.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/xmit.c b/drivers/net/wireless/ath/ath9k/xmit.c
index c8b9ef6dd6f7..fcdb71ff911a 100644
--- a/drivers/net/wireless/ath/ath9k/xmit.c
+++ b/drivers/net/wireless/ath/ath9k/xmit.c
@@ -750,7 +750,8 @@ static void ath_tx_process_buffer(struct ath_softc *sc, struct ath_txq *txq,
 	if (sta) {
 		struct ath_node *an = (struct ath_node *)sta->drv_priv;
 		tid = ath_get_skb_tid(an, bf->bf_mpdu);
-		ath_tx_count_airtime(sc, sta, bf, ts, tid->tidno);
+		if (!flush)
+			ath_tx_count_airtime(sc, sta, bf, ts, tid->tidno);
 		if (ts->ts_status & (ATH9K_TXERR_FILT | ATH9K_TXERR_XRETRY))
 			tid->clear_ps_filter = true;
 	}

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

