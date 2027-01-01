Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810593;
	b=nzCfh/3tqTX2tsSKkhsRMN+Gsle/D4YlMAnMDKyvOWbNbyTiSZFh2FmMfyI3BRMvdTQ3
	 aZR0+QVS03C9RWFDxQ2bhKi94Vr3lnM1XUd5kmgGChDrY9cCabvlW6pCDpX4jzgblmnKW
	 FrTsDr4cRzXLkrNG4L6MnA9uevZw+ZrPNUyQmWiLqsLIlnBkmYjRMvkplvn1/ORUrT/t/
	 0AgOFPCK2Emm6rldEktTD1BU4oQHK1+8HsBCGvKGVMw5WDMThtS5G/Yz6/z6H2WIy0USK
	 dRwOroHthiXNOJzyhciM8hNWzGZZxWX+mutnwKCYYth6sKYZNALQ61gB+e1rUQERCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V+uRl6L6kVD0GL2cFL2TzFgFy+3U57UgB4Nqi1+OnoI=;
	b=sYz9VZLiASYks/MCqVnhHU0jDNUkT94YikcW4s0ywdc/V7KXnkEiLCLpjr+oixvcDw7k
	 KfovRJieKt+ZPRev+/+aIoMOUwSJzmha63T12PUdBh6+KB6cHHXmCEx8wqXmV0qdGWqlb
	 JyJMbI1Rz6Ssaewt8f+yq4VEe6qwPe1JFu9mL7ebXEI6q2kpqcZHlW9SY2ioyn5Io/9Xz
	 9c2Lecdew7Sd+RgZJT+KvF9XI/AdU4w/5eN/9n2d80ZRi69dR4jIV3HKn56WbLxdyDeuC
	 xGq9RvyFrJfp+leuP+SwArQ3ghGtPC6LMYKrK9PgP6L7UBQQAu4A5SOtX57/S7eusrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=AsFdQQhY;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B2C606A683
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 13:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B2C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=AsFdQQhY
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 9DCC5240027
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 14:36:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798810585;
	bh=V+uRl6L6kVD0GL2cFL2TzFgFy+3U57UgB4Nqi1+OnoI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=AsFdQQhY4Wwoorka5e5QFJ9BpnmlkP5pcxED9pJQwxPcFdmRy12ISt1vGt6rzSNGe
	 7Ei6LcL2O4wUBppdMl2ogZua3pPydMHkxIaK2WUy1Ff/eMq0gCTfUKvQbDPzmpeQu4
	 zG3H84aLatooSkCGaHUbs3ArKxSkpFAJhsMbKG+1VCrGmYbmebyv7twLPY0mgSyDY5
	 EZcRrC5b9+/dDakg1MHgMlHXFQ4scptWT9Hpxb9HE1A7xT28FmsVH0zhw5s0/T8QMo
	 kGHxFcJVB4b5ZKjCfzjlLDPAiqP6//UwRqUKw2mcKjyunfMGR3X3DtWKxEj73zpmbr
	 yHtTt6ENiditQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k14bC0k7Nz6v56;
	Fri,  1 Jan 2027 14:36:23 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next 2/2] wifi: ath9k: do not let a reset outlive ath9k_stop()
Date: Fri, 01 Jan 2027 13:36:23 +0000
Message-ID: <20270101133615.242289-3-nick.hainke@posteo.de>
In-Reply-To: <20270101133615.242289-1-nick.hainke@posteo.de>
References: <20270101133615.242289-1-nick.hainke@posteo.de>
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

ath9k_stop() cancels hw_reset_work before it has shut down the
interrupts and tasklets. Until then a fatal interrupt, the baseband
watchdog or a stuck beacon can queue the work again. It then runs after
the hardware has been stopped, or waits for sc_pcu_lock while that
happens, and resets the chip and starts RX on a stopped device. A reset
that completes in between can have started the periodic works again.

Return from ath_reset_internal() when ATH_OP_INVALID is set, and cancel
the works once more after ath9k_stop() has set it.

With a reset queued from inside ath9k_stop() by a test hook, an AR9280
on ath-next called ath9k_hw_reset() and ath_startrecv() once more than
the stop itself does. With the patch the work still runs, but the two
extra calls are gone.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 236de5149b9c ("ath9k: always call ath_reset from workqueue context")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Test: a module parameter, for the test only, queues hw_reset_work
inside ath9k_stop(), after the first ath_cancel_work() or under
sc_pcu_lock before the shutdown. kprobes counted the calls of
ath9k_hw_reset() and ath_startrecv() over the stop: 3 and 2 without
the patch (6 and 4 where two resets were queued), 2 and 1 with it on
an AP, and 2 and 1 against 1 and 0 on an idle managed interface. The
counts do not show when exactly the extra calls ran relative to the
return of ath9k_stop().

On this path the periodic works were not started again: after an
ifdown the channel context is gone and cur_chan->offchannel is set,
and ath_complete_reset() skips ath_restart_work() then. The second
ath_cancel_work() is for a stop with the channel still set.

 drivers/net/wireless/ath/ath9k/main.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index 4204971a4fd5..0f983b798412 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -295,6 +295,11 @@ static int ath_reset_internal(struct ath_softc *sc, struct ath9k_channel *hchan)
 	tasklet_disable(&sc->bcon_tasklet);
 	spin_lock_bh(&sc->sc_pcu_lock);
 
+	if (test_bit(ATH_OP_INVALID, &common->op_flags)) {
+		r = -EIO;
+		goto out;
+	}
+
 	/* A reset that ran since the caller set the flag has cleared it. */
 	set_bit(ATH_OP_HW_RESET, &common->op_flags);
 
@@ -970,6 +975,9 @@ static void ath9k_stop(struct ieee80211_hw *hw, bool suspend)
 
 	spin_unlock_bh(&sc->sc_pcu_lock);
 
+	/* a reset since the cancel above may have started them again */
+	ath_cancel_work(sc);
+
 	for (i = 0; i < ATH_KEYMAX; i++)
 		ath9k_pending_key_del(sc, i);
 
-- 
2.98.0

