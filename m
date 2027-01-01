Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806852;
	b=pHZnGp7EkegNpRHH1fxCXAlWv6vgVzBRje1UZTlFA6oPxs/b0Z+KKv5A+wFBuBhCSEdu
	 /9GdHu6RIzVTHfI4ybvyQcE5qnqpYWmcy6Cx8+OuGu3zPl24ulBQosax6KFvZps7vVhDF
	 4mC58zy348zePUrOyqnRGmeH9JFiyWecXoAEzfMqiMhC2/faqyRwLvnM06WnAkLV4zFK/
	 ukby+T7obHObYBbFci8uSp1Gwj8MA6ocBfjjm5WTs567We2JGFKhfBMg81w5X2rIDFQ4d
	 v/Q5cG9AJO2iJ5MaziQnn0k6QR+uiua4LJ5EAa8FndYE/Brw19E+/FAuDqWYzrMZTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806852;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N0+9W/MJe3Pq42TOJ1+lcQOSEJ7HQcwx2YLVkKXi7WI=;
	b=nwTMVlsNkkSk5r6EAje2ZWLi3rNv7TW8z7PUKV7gT7ayHtulkd5qYDKxm3AyMW5C688t
	 r/Jr5Hmg8cKc1eRPvWUyLNu9kfJO0tHZ3qiWmROSpY03U4mv4A+Gw4/If+gzAJxRZSrz0
	 at4UM3mW+RoD1FeRQCsaSnjeU0DqV7nyXNdkzNS0vDSxwOv+0DfgiYTpfoeDYJhJoOftP
	 IlArxOBiUCNotCNY8ngTbyXMc/hb0U/CoxBxzx2cq91LJ5d+4/ssay5o8v3R50kDhOAT8
	 h1u60ouoYlSqVYinax5QPfp9J0oNKvnIoQuflan/muG8B+ZOqYEcTPj9Mdm/0IwbwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=BnFIZrgw;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8833606A690
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 12:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8833606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=BnFIZrgw
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 6AD50240101
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:34:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798806850;
	bh=N0+9W/MJe3Pq42TOJ1+lcQOSEJ7HQcwx2YLVkKXi7WI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=BnFIZrgwtkJ2XZlBcJlSz/phodOKGavSHDIWpoENxjh+OzBJPUc9UXgf4FzufgtHc
	 5HL5UGyyhoSS0ISWTh+Q7blIGh82lcTxAMSY/fKgh7hNksQ81HHuLEQXkkQEDNapP7
	 O8k0GOs+EnFK93zaVdZ2FTrgQDJUOqEOrGmYX3Bew4wNl5AKLE3S1Dxf8mqXjqf/Bc
	 ybnlBhpFHyYg1+5lZQxRtkTLr2/FRSF+bN6KIJu1ViU7w7rwlmNTQQARMaUYDLqpkf
	 M3rk+9VzTf1Afr512EzVbQSks6DLUzK/ZoS3KLrPLATlYPHE0Fny0Jpvo3b9JWFS0e
	 SX3fvH4+6usQg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k13CM1RPSz9rxB;
	Fri,  1 Jan 2027 13:34:07 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Alexander Wetzel <Alexander@wetzel-home.de>,
	Manikanta Pubbisetty <manikanta.pubbisetty@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jason Self <j@jxself.org>
Subject: [PATCH wireless-next 2/2] wifi: mac80211: mark a stopped TXQ for waking under the queue lock
Date: Fri, 01 Jan 2027 12:34:07 +0000
Message-ID: <20270101123354.162922-3-nick.hainke@posteo.de>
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

__ieee80211_tx_dequeue() reads the stop reasons under
queue_stop_reason_lock and sets IEEE80211_TXQ_DIRTY after it has
dropped the lock. If the queue is woken in between,
__ieee80211_wake_txqs() finds the TXQ unmarked and does not wake it,
and its frames stay there until something else schedules it.

Set the bit while the lock is held. The wake path clears the stop
reason under the same lock before it looks at the TXQs.

I have only seen this with the window widened: with ath9k as AP on
wireless-next and an artificial 40 ms delay at that place, a frame
queued about 20 ms before ieee80211_wake_queues() reached the station
only together with the next frame, sent 3 s later, in 10 of 10 rounds.
With the patch and the same delay it arrived right after the wake in
10 of 10.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 4444bc2116ae ("wifi: mac80211: Proper mark iTXQs for resumption")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Test: as for patch 1, with a unicast datagram sent from another CPU at
a planned 20 ms before the wake, and udelay(40000) in front of the
set_bit(), for the test only. In the patched kernel the same delay is
at the same place, which is then inside the lock. The test says
nothing about how often the race is lost without the delay.

A missed wake leaves the mark set, so the next wake of that queue finds
the TXQ even if it loses the race again. The test therefore clears the
mark with an empty stop/wake cycle after each round. Without that only
the first round after loading the module showed the stuck frame.

 net/mac80211/tx.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 9568be77c3b1..faf076dead40 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4387,14 +4387,14 @@ static struct sk_buff *__ieee80211_tx_dequeue(struct ieee80211_hw *hw,
 
 		spin_lock_irqsave(&local->queue_stop_reason_lock, flags);
 		q_stopped = local->queue_stop_reasons[q];
+		/* mark for waking later */
+		if (unlikely(q_stopped))
+			set_bit(IEEE80211_TXQ_DIRTY, &txqi->flags);
 		spin_unlock_irqrestore(&local->queue_stop_reason_lock, flags);
 	}
 
-	if (unlikely(q_stopped)) {
-		/* mark for waking later */
-		set_bit(IEEE80211_TXQ_DIRTY, &txqi->flags);
+	if (unlikely(q_stopped))
 		return NULL;
-	}
 
 	spin_lock_bh(&fq->lock);
 
-- 
2.98.0

