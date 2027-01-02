Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881925;
	b=i7D0XRGoETCLsOSJg6qAAZhRt8yx3Jh2EzjfgxpdMb36/qU4RwGEz/+IDJpb9j0jfAEe
	 5cYMQwslI5tFJeKW604q5yo54/hCN188FZBY1OmFL69kqz+pI5U2jq/rdv+ouSKoEkV0P
	 cibU0tXtY2xhLZaYpSFRUDevh6VteWpGgIR/GGT2HW+bs/4bCKgOSgi1tb6LNshcU20Cr
	 XiO5oJ0bmj9eeM9TKhFPSIBN1bhwSzI+uGHnG3Ktlsg180vDhpWp8RVZD+THhXrQhdm+p
	 wga8P37Bk27Muz8Tsp4K2SMrgaWI7bhlx6cAYiLhmoWJqrug1cvjB0M41rcdHlcbdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=zNsclpVZTz1yIPrFEaR2rcH0Ni8EG+mbA+iluSgQnpA=;
	b=SyLdjACELcqK2QxWJ0t+1Ote8/DAlkhBAJLc3qRv/RlYLEIPYpl4w5k37k+2HfuIxxdI
	 WxeCJCd1BH0XD1UAjPFwMXkgSHdghfB8mMBqCxL53VI4GvkVQmKDv2PBo/O6jVSr+GsGv
	 S0ZVe31NMqoYdH/cetydh/purAEMPO1exC8qZtIxe1ZApROAKU1nzZwJsIoAhx9TgpCfS
	 mSZvcLgQuY69E1DfjxpIJDjlUooohzdWghWdsBm4QPDEbWG1OHHdyK5JRyHacZIHGy6eh
	 4kHaOW0rQNdE1+MidvZAuFwm4eYd9/blIimewWWgHvEPGU6VCzTKaxVwyvDHt3IuxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=bdZFp3No;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813E0606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 09:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=bdZFp3No
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 78913240101
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 10:25:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798881922;
	bh=zNsclpVZTz1yIPrFEaR2rcH0Ni8EG+mbA+iluSgQnpA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=bdZFp3NopnHWFclg69M4D1K2zAtPKxd74gm11cIzj2VMa5V0PhaiakNZDMUiiBM9R
	 jwdrSliEHQxgJA6hCoSRHzrVc1TacwdR1CB24K4swqLs3DN/3CvvBdbLvzATF4PN2b
	 xMQoHbUOG1H2H+msZsnE+9BOFptVGn7jmCAIyP85QBekHDkrdrHgwhOF7MyTVjmV5p
	 omLLJEFl3O8GXD7d6+Cmo4s52kXzaraHt4zvcYTPukBzjlholQ3ZZIH72J26i3IUZJ
	 CYxVd9QSYHM8bTlI6a0u6eEx3o/uxN9/bLaEF5WMSCVVI5KWffDYZNDM/KwiZFCvcc
	 bEgb81IgZKdGw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1Zz11PLNz9rxM;
	Sat,  2 Jan 2027 10:25:17 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next] wifi: ath9k: hold the RCU read lock to send the scan probe requests
Date: Sat, 02 Jan 2027 09:25:17 +0000
Message-ID: <20270102092503.2547230-1-nick.hainke@posteo.de>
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

ieee80211_tx_prepare_skb() must be called under the RCU read lock, its
TX handlers dereference the keys of the interface. ath9k calls it for
the probe requests of a scan from ath_chanctx_work() with only
sc->mutex held, and lockdep reports at the first scan with
use_chanctx=1:

  net/mac80211/tx.c:560 suspicious rcu_dereference_check() usage!
   ieee80211_tx_h_select_key+0x5dc/0x990 [mac80211]
   ieee80211_tx_prepare_skb+0xdc/0x1c0 [mac80211]
   ath_chanctx_set_next+0x437/0x680 [ath9k]
   ath_chanctx_work+0x2d/0x40 [ath9k]

Take the lock around the loop over the SSIDs, as
ath_chanctx_send_ps_frame() does for the power save frames.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 78b21949711e ("ath9k: Implement hw_scan support")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Tested on an AR9280 with ath-next (6c17058df513), use_chanctx=1 and a
kernel with PROVE_RCU and DEBUG_ATOMIC_SLEEP. Without the patch lockdep
reports tx.c:560 and tx.c:572 at the first active scan; with it there
is no report, in two runs, each after a reload of mac80211. The probe
requests still go out: an active scan gets one TX status per SSID and
channel and probe responses in the BSS list, a passive scan sends none.

 drivers/net/wireless/ath/ath9k/channel.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index cfb1c90eb4b6..5f838d295e32 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -1026,9 +1026,11 @@ static void ath_scan_channel_start(struct ath_softc *sc)
 
 	if (!(sc->cur_chan->chandef.chan->flags & IEEE80211_CHAN_NO_IR) &&
 	    req->n_ssids) {
+		/* for ieee80211_tx_prepare_skb() */
+		rcu_read_lock();
 		for (i = 0; i < req->n_ssids; i++)
 			ath_scan_send_probe(sc, &req->ssids[i]);
-
+		rcu_read_unlock();
 	}
 
 	ath_dbg(common, CHAN_CTX,

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

