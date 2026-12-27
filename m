Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389040;
	b=dMGydcX1K9DaHsmWqsuFkXz/PMRb2X22FsmQG/gDD/sfh0oQWSEP8WIoPx96YTeGj295
	 7AI3fvJIJUpy1VDUe55BoI07Ar5ivoXhb3fhg0VnhnnfAyXCUA6ZgrzGtCMS0hX4Wj7Pm
	 GhnjprQP6q0My83EfWpqlnwIS7t4LP10MB5bqjsLXoXYJ9X3dGQ2kdINzrY18Jcqzwlku
	 Cgki6yT6uQVFg7bx1yj8c63feLx3XbO0aTfUt2y+ocMPrFXhy2J6Ai0RCyppaLl4i96OA
	 WIA4hfmynibet4va2sfwZW3bTzg1UOOdtzVI3Y6sEp579MLc8ZijVcXZb9onmJR0Ejw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIpTuNW3Qj9WyC7LILjeTAxo2SvkvoDJhM9Xgo+0vvs=;
	b=XRwZcfFD/EtktI9+AK7zPnTSLhbOUSUOF9A4Inv1I5N3ifpbfOQndm3cKzrOvjRhD+VX
	 ay8PBS2h7nS1o8tPQfNSNG6cYKGhI8QeRtXjVd60qgAx83tZd4oaYu2Zhx+yIZDhLgW0y
	 d29dybVckNUf8GcCNNUC+cfPON5/8y+3niRggpEBfIi3U+tXaLGMnASQjT+05ZRnay63Z
	 p8vfolSYVBZfPtU4ONYnXWgkNWqHSOyNd29IDsrRa7U4JL42uMqsj6DUuycKueXbitncs
	 ECganRKimycy5tbTc8pDGUFt/BkBoS2bA8avwZwgtddFoHXk1eC7Wa/vsfJ4FjaNKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=LoniCdGM;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE259606A320
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 16:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE259606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=LoniCdGM
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id B81E7240101
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:30:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798389031;
	bh=aIpTuNW3Qj9WyC7LILjeTAxo2SvkvoDJhM9Xgo+0vvs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=LoniCdGMqtyEcuX8RRvqBSEaAplCA8NjuOrBK+s90RHUhm4GbIDpb5q00zTaIkPir
	 /7Jc292RX6FYQ3bxFjilJyllUzqJ0Ai5xFjwv0cLPgSgNtPQSMTSAmFitpAtKaqWGf
	 uAMuheIY0vVeb4Q+Cvcl2TR6ahhbzpPJsMqJu6vgVM2gmKtJnqmhxOzpT+lN788zYO
	 tNSG0KMPZJKJ0ECLHwFRUUIUhnwTygcEXf5qt3JMZQdMM5vzR3f+4d0M7JAI7oq5EG
	 eJxpz0IObHjFmwYouvERviYyg8iHg9vSuzVYW976jymsQCr2D4U4Al6o5QiBWtnPz8
	 /zGBLfQxttXTw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jy4hN45BFz9rxN;
	Sun, 27 Dec 2026 17:30:28 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	Sven Eckelmann <se@simonwunderlich.de>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Felix Fietkau <nbd@nbd.name>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	=?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/3] wifi: ath9k: drop the power save reference when a calibration fails
Date: Sun, 27 Dec 2026 16:30:29 +0000
Message-ID: <20261227163001.18194-2-nick.hainke@posteo.de>
In-Reply-To: <20261227163001.18194-1-nick.hainke@posteo.de>
References: <20261227163001.18194-1-nick.hainke@posteo.de>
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

ath_ani_calibrate() wakes the chip with ath9k_ps_wakeup() and returns
without the matching ath9k_ps_restore() when ath9k_hw_calibrate() fails,
which it does when the noise floor calibration does not load in time
(ath9k_hw_loadnf() returns -ETIMEDOUT). Every such failure leaves one
reference behind. ps_usecount then never drops to zero again, so the
chip no longer enters network sleep in station power save, and the sleep
timer that puts an idle chip into full sleep is never armed, not even
after the last interface has gone down. Nothing resets the count short
of unbinding the device.

Restore the reference before returning. The reset work that is queued
there takes its own reference.

Found by reading the code. A calibration did not fail on its own in my
setup, so the test forced it: on an AR9280 (PCIe) station running
ath-next, a kretprobe made ar9002_hw_calibrate() return -ETIMEDOUT three
times. Without this patch ps_usecount read 1, 2 and 3 after them. With
ps_enable=1 the chip, in network sleep in 192 of 200 reads before, was
in network sleep in none of 200 reads afterwards and was awake after the
interface had been set down. With this patch the count read 0 each time,
the chip was in network sleep in 181 of 200 reads afterwards (169 of 200
before) and in full sleep after the interface had been set down.

The cause was found, and the change and this message were written, with
the help of an AI coding assistant (Claude by Anthropic).

Fixes: 7b8aaead958e ("ath9k: restart hardware after noise floor calibration failure")
Cc: stable@vger.kernel.org
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/link.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath9k/link.c b/drivers/net/wireless/ath/ath9k/link.c
index 5d7e3ddb6dbc..90ba5afc1d72 100644
--- a/drivers/net/wireless/ath/ath9k/link.c
+++ b/drivers/net/wireless/ath/ath9k/link.c
@@ -409,6 +409,7 @@ void ath_ani_calibrate(struct timer_list *t)
 		if (ret < 0) {
 			common->ani.caldone = 0;
 			ath9k_queue_reset(sc, RESET_TYPE_CALIBRATION);
+			ath9k_ps_restore(sc);
 			return;
 		}
 
-- 
2.98.0

