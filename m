Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851905;
	b=RK0D1Za9azG51qaksShg4dD+oI35H2HnF9rNGoq1NNqPhoweMtbSDbYx3CgVLEz26YRv
	 qAmjCFTZY0ZieMiSVW7TZKtQHhabyBiVUACch1mjkt8zC7GKdiF+cKxObyJRfkn4DE5Mc
	 OHJjIoCxnYl4YgpNx/UwofJvsDaumJTzraBfr4ma8vXaXRdI4B/QDwxwNUYjJTy9dxIKd
	 0B3l3bMD9eK4BRblNfYBaSYtIj4mkSFuOWh7kZSRr6ITbg2jZR55RmWpr0JrxrB54VKR0
	 Q5ZwKE5VOJXuXFWCIrT5X5uoQYqMN/RYebAkYOmM7Lj3W4SASE7LyY8siTOGSYYyU8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=Jb4zFR5dnD5/RhZzvlgALe6IlcyT5rTgXiumR9dcVzM=;
	b=ziHTd0hJqtyOmUw91eddemHX890HmqAsvK5/35MD8YNHGk9iIHteCg3RxC0XJ6f9fBtw
	 GX2fRDnH1HUg8sRIw47j0u3X+wmS+Bh6BtxE/cagL/NSnMJKDYkROXsiJRvcR2zc0l0wI
	 gY1BPsTh29KlgF2JOK2hrkRT1qxnFq5hg6JVM2V+Uy/Av7RxG0K6kb7OseCtJTIXsiYyl
	 WXe+L7Jaiq+qb09iJa1Zf1k/j/HuD5hKcMwN9Po9lbUgewE3UnO18QQZ7JpUWKpxSa9aH
	 R9nHGLm/8BY5QFZV1+2JAeqSZiHEbAGLEctAM2Ik+JhCPSjQ/4suMqrRClbbuSxRnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Gz9kIb93;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EE0606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 01:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Gz9kIb93
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 65BBF240101
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 02:05:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798851902;
	bh=Jb4zFR5dnD5/RhZzvlgALe6IlcyT5rTgXiumR9dcVzM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=Gz9kIb934feYt4Kagvjgsod78HHZzA1g8L7w7vnrKT2NKuQX4Mq74FmR7MrYe3Wwb
	 qoQ8+oShEUZTJW3xsP0LJvGHY6uYchprbYpjEtG2PRfwjcfSvLkl66SRONOnsCBlkY
	 gf/fu2Dny+dSy74m5C05VHKr9ItN9tWhEbfhdSwzPvN9D7bBSIEQYOTWIq81Sc0PAy
	 lccJfG6GNIBDECVnpLf84F+QN5V2yEuq4R69M4AphYJVymAS1eqSXQLG0eqwqzuih9
	 ogVfdyDKpuNyLCFspTzaTA1eybOiNOyrdxLQ5g5UWeJojS2Hy1gZLncwaylTDcJXXA
	 qXeKYwRLqRiTg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1Msl5gZJz9rxB;
	Sat,  2 Jan 2027 02:04:59 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-current] wifi: ath9k: set the channel context timers up again after a stop
Date: Sat, 02 Jan 2027 01:05:00 +0000
Message-ID: <20270102010455.1715824-1-nick.hainke@posteo.de>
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

Commit 81394dfb9a79 ("wifi: ath9k: delete channel-context timers on
deinit") shuts both timers down in ath9k_deinit_channel_context(). That
function does not run when the device goes away, it runs in every
ath9k_stop() and every WoW suspend, and the timers are set up only
once, in ath9k_init_softc(). A timer that was shut down ignores
mod_timer(), so neither of them fires again after the first stop.

With use_chanctx=1 a scan then stays on its first channel and a
remain-on-channel period never ends: both wait for the offchannel
timer.

Keep the shutdown and set the timers up again in ath9k_start(), in
ath9k_resume() and when ath9k_suspend() fails.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 81394dfb9a79 ("wifi: ath9k: delete channel-context timers on deinit")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Tested on an AR9280 with ath-next (6c17058df513), use_chanctx=1 and a
lockdep kernel with timer debug objects. Without the patch the first
scan and remain-on-channel work; after "ip link set down; up" the scan
gives no result within 45 s and the period does not end. With the
patch both work through six down/up cycles. The WoW paths were not
run, the card has no WoW.

ath9k_suspend() returning 1 needs nothing: cfg80211 then stops the
device, and ath9k_start() follows at resume.

 drivers/net/wireless/ath/ath9k/ath9k.h   |  6 ++++++
 drivers/net/wireless/ath/ath9k/channel.c | 10 +++++++---
 drivers/net/wireless/ath/ath9k/main.c    |  2 ++
 drivers/net/wireless/ath/ath9k/wow.c     |  4 ++++
 4 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/ath9k.h b/drivers/net/wireless/ath/ath9k/ath9k.h
index 5c15b2e3cdcf..cc229e336fbe 100644
--- a/drivers/net/wireless/ath/ath9k/ath9k.h
+++ b/drivers/net/wireless/ath/ath9k/ath9k.h
@@ -464,6 +464,7 @@ ath_chanctx_get(struct ieee80211_chanctx_conf *ctx)
 bool ath9k_is_chanctx_enabled(void);
 void ath9k_fill_chanctx_ops(void);
 void ath9k_init_channel_context(struct ath_softc *sc);
+void ath9k_setup_channel_timers(struct ath_softc *sc);
 void ath9k_offchannel_init(struct ath_softc *sc);
 void ath9k_deinit_channel_context(struct ath_softc *sc);
 int ath9k_init_p2p(struct ath_softc *sc);
@@ -505,6 +506,11 @@ static inline void ath9k_fill_chanctx_ops(void)
 static inline void ath9k_init_channel_context(struct ath_softc *sc)
 {
 }
+
+static inline void ath9k_setup_channel_timers(struct ath_softc *sc)
+{
+}
+
 static inline void ath9k_offchannel_init(struct ath_softc *sc)
 {
 }
diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index cfb1c90eb4b6..467d2418e369 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -1351,13 +1351,17 @@ void ath9k_offchannel_init(struct ath_softc *sc)
 	sc->offchannel.chan.offchannel = true;
 }
 
-void ath9k_init_channel_context(struct ath_softc *sc)
+/* ath9k_deinit_channel_context() shuts the timers down at every stop */
+void ath9k_setup_channel_timers(struct ath_softc *sc)
 {
-	INIT_WORK(&sc->chanctx_work, ath_chanctx_work);
-
 	timer_setup(&sc->offchannel.timer, ath_offchannel_timer, 0);
 	timer_setup(&sc->sched.timer, ath_chanctx_timer, 0);
+}
 
+void ath9k_init_channel_context(struct ath_softc *sc)
+{
+	INIT_WORK(&sc->chanctx_work, ath_chanctx_work);
+	ath9k_setup_channel_timers(sc);
 	init_completion(&sc->go_beacon);
 }
 
diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index 740a6fc7b067..833c0288bada 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -667,6 +667,8 @@ static int ath9k_start(struct ieee80211_hw *hw)
 	ath9k_ps_wakeup(sc);
 	mutex_lock(&sc->mutex);
 
+	ath9k_setup_channel_timers(sc);
+
 	init_channel = ath9k_cmn_get_channel(hw, ah, &ctx->chandef);
 	sc->cur_chandef = hw->conf.chandef;
 
diff --git a/drivers/net/wireless/ath/ath9k/wow.c b/drivers/net/wireless/ath/ath9k/wow.c
index ed4152cd44f0..da207d400fb7 100644
--- a/drivers/net/wireless/ath/ath9k/wow.c
+++ b/drivers/net/wireless/ath/ath9k/wow.c
@@ -273,6 +273,9 @@ int ath9k_suspend(struct ieee80211_hw *hw,
 
 	set_bit(ATH_OP_WOW_ENABLED, &common->op_flags);
 fail_wow:
+	/* the suspend is off and no ath9k_start() follows */
+	if (ret < 0)
+		ath9k_setup_channel_timers(sc);
 	mutex_unlock(&sc->mutex);
 	return ret;
 }
@@ -286,6 +289,7 @@ int ath9k_resume(struct ieee80211_hw *hw)
 
 	mutex_lock(&sc->mutex);
 
+	ath9k_setup_channel_timers(sc);
 	ath9k_ps_wakeup(sc);
 
 	spin_lock_bh(&sc->sc_pcu_lock);

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.98.0

