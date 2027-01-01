Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806851;
	b=IbtyVXWrPkBpTKUYJQT1mbdMaje1jdhG3yfbjhrxj122Cax88ZVEB89WYDLZkfUk0uyd
	 0KJ7cQK04TrejZMNBTQipNQf/X1htjKmdRT5BGc9DFF0jiYV89qRMcRfPgjtAELawwDoM
	 NZ/dmvzE4E7kGA+iamsDLEuZyn77VnKNrkCA50JS80dVhEBGtHyzbTcUUfgb4/MBIBcF2
	 DAD21DCUAbyOrRc+TSX6vjZjvnjGqBGoa7QWn0/khGgP4FM3VadvaUU4MkGIrcQy5HroH
	 9FljiK/h+ljg2I0ELHIkeOmXQLcL+2XTCV+FLMaP43onJ/9g1k1NLpJuAsTAA/6GIkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=swE4vnr14Y4VKLGN5jmuDYcnFLPELN8GhXVTl8QXb3o=;
	b=M9Z4rmEHj8hFOjnIYvbdoQ/wWwytJHysdS3ELBTh6pS7pRr0kVial8GMagRUQiRdceF1
	 PoJBTcnd9LqcKJ//M67HYceyraEG45EVfi7uqrEI6igfAE3MGA7h5PyttST4yg4bIZBX0
	 Bs/BMgpnxhX0g03aRVHxR+J7v1x331KtOcHnRPryJtYgWQXO0OA6djQ95aARwQ0vdZ8nk
	 DETiXHlRrXolU7UT3pE6pInIoiz3iDMLWByqfkE3w0b45a4sxMeyOrcvztnKzWmr7nd/o
	 HsO9nIP/vxkV2r4Mdn701jx/UsGri9AAbPNr9ixLWTsfbnuDcI+uVv8dRNrCOv/M8OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=ik7UOjKN;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4779A606A687
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 12:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4779A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=ik7UOjKN
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id B44B6240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:34:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798806848;
	bh=swE4vnr14Y4VKLGN5jmuDYcnFLPELN8GhXVTl8QXb3o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=ik7UOjKN0P1pJwaFxz0E5EbzwS8o2ehj41MgX0NMLmX6OD/QSnpuU2Gs+HzwBwLWA
	 IA0kTQ96cXTAQW9QP0nm1Wn4Ja1fdXs4OdorzgKmUaFwp4CSZVjSb45zV1o/WlwxnQ
	 NsBZ2/thTXnvoNMLYaGIhJ8gVcezQYN1Jpe9v86AnckvGZv1YPDzsR7ClKADpDe3a9
	 xKZPOXx7xaBII8se823CJyArs+ZEiZhzK+AUPL3rvJU+Svyj+3fasatt9R+67/aXQg
	 3yrP+a1SzLnrfHRmST7u+f7Lq2tA9tmWy5OGx/06yNk2rGQAlV0gcMEj08KglJHbF1
	 JpJ7ABCtQBPrA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k13CK72s3z9rxB;
	Fri,  1 Jan 2027 13:34:05 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Alexander Wetzel <Alexander@wetzel-home.de>,
	Manikanta Pubbisetty <manikanta.pubbisetty@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jason Self <j@jxself.org>
Subject: [PATCH wireless-next 1/2] wifi: mac80211: fix lost wake-up of the vif TXQ
Date: Fri, 01 Jan 2027 12:34:06 +0000
Message-ID: <20270101123354.162922-2-nick.hainke@posteo.de>
In-Reply-To: <20270101123354.162922-1-nick.hainke@posteo.de>
References: <20270101123354.162922-1-nick.hainke@posteo.de>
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

__ieee80211_wake_txqs() wakes the TXQs of one AC. For the vif TXQ and
the NAN TXQ it clears IEEE80211_TXQ_DIRTY before it compares the AC, so
a call for another AC clears the mark and the call for the TXQ's own AC
wakes nothing. Group-addressed frames queued during a queue stop then
wait until the next one is queued or the driver gets to the TXQ for
another reason.

Compare the AC first, as the loop over the station TXQs does.

Seen with ath9k as AP on wireless-next: a broadcast frame queued while
the queues were stopped reached the station only together with the
next frame, sent 3 s later, in 5 of 6 rounds. With the patch it arrived
right after ieee80211_wake_queues() in 6 of 6. The NAN TXQ was not
tested.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 21a5d4c3a45c ("mac80211: add stop/start logic for software TXQs")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Test: the AP stops its queues for 500 ms through a test-only debugfs
file (ieee80211_stop_queues(), msleep(), ieee80211_wake_queues()),
sends one broadcast datagram 100 ms into the stop and a unicast
datagram 3 s after the wake; the station logs both arrivals. Without
the patch the aqm files still showed one packet a second after the
wake in 5 of 6 rounds, and the broadcast arrived together with the
unicast frame. In the remaining round, the first, it went out at the
wake; I do not know what scheduled the TXQ there.

 net/mac80211/util.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index a390d8ca44f1..77f51ad3f896 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -371,14 +371,14 @@ static void __ieee80211_wake_txqs(struct ieee80211_sub_if_data *sdata, int ac)
 		/* txq and txq_nan_dw are mutually exclusive */
 		WARN_ON_ONCE(vif->txq_nan_dw);
 
-		if (!test_and_clear_bit(IEEE80211_TXQ_DIRTY, &txqi->flags) ||
-		    ac != vif->txq->ac)
+		if (ac != vif->txq->ac ||
+		    !test_and_clear_bit(IEEE80211_TXQ_DIRTY, &txqi->flags))
 			txqi = NULL;
 	} else if (vif->txq_nan_dw) {
 		txqi = to_txq_info(vif->txq_nan_dw);
 
-		if (!test_and_clear_bit(IEEE80211_TXQ_DIRTY, &txqi->flags) ||
-		    ac != vif->txq_nan_dw->ac)
+		if (ac != vif->txq_nan_dw->ac ||
+		    !test_and_clear_bit(IEEE80211_TXQ_DIRTY, &txqi->flags))
 			txqi = NULL;
 	}
 
-- 
2.98.0

