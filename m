Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389043;
	b=Hs6V3/D8xHjhNq4o0HElggyMuC1zN1X+FgW3CITfE91Uc3qjf2/QfPYAqrOSN+OJaX+N
	 bqepK7SCJbWn6qUEDxx3KLcreWBUphQW43OHfTuZ2Vkw7DJPRKw2qnN4yILPXk4LmmhH0
	 j50gQjUWD34ees4PkHSKhrrI3QXzrudu48b/U5VX+dfhDTkd0hV2h3jJLxS05FUvQjPQC
	 C6TSawMNBeWRrBDJQG8dQyRIrJmXzWQob2yO+lWNBC6qYbXBtYjLzeGOIf61p3CmUZklV
	 DcMPgog6OTOdD/ZWk2iVuheC134ut9FOj+CVl5bujuz5BQy5RN7h/GW4GvwuU1vQM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FbpBesBeM7bkGWreeYC25XyYcg/D8cjYYorhY1yc6iQ=;
	b=SU0BY1Qg0ZM9K+PSay/ANR4rhb2Mbyrb0e3wqMlX+xDzwvUv7t6Gkbubc5OG0Fohw1Jd
	 rA0T+MbRnRy9cw2iohBD5OL0Y8A/hS1cIRSi6cowFmQ3wNwdCyf1L2s728lOLbPyPVyah
	 /tJEX3thHyk+fXOSmNYLZcr070Dz26HIt7RX9Zjo3EVc3EK43nYPtTqHtIdyuMjsNQdwy
	 kACxJsRpPAGtp3pR9yKt+/xvmedQFTENKES5mAZCnUB1OaENTWYuzDsFSfVhrq+6aRYgH
	 ZXPscQYCyrPerDF4DNI/X/j2vzq75psrWlEC8SmS+Jj3Hwe9a6+o9zwwLNZX6lqV9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=L5t6s0Xx;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CE0606A329
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 16:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CE0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=L5t6s0Xx
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 69EEA240101
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:30:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798389035;
	bh=FbpBesBeM7bkGWreeYC25XyYcg/D8cjYYorhY1yc6iQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=L5t6s0XxqCa5VuogoHcpxIU6+5EaKwn+oIxAHYIbKS9BQZSfbpkZgWAUAQo91j9mw
	 23GVI82ebEgZ+NzECvhakHa24EUmNsV226IKBGzdNlNVD4OIyGBMTW0za+PZsA33Tf
	 AVquEo2Ggg16KItaSGGkzqP+Pm7E5uKZgZyPRVwjh8jyAukZ36v7BxrAWZLPZhpMVV
	 y07++lM3bEsoCIUt06hNX28EGkLkuNp5bq0On4z49X7dQKGz/mS5TrVVhznvjWyzeD
	 z9WGE31FPUy6qNsT15C8RsTPnWPsSgh/t1rMk/FHluFmhWZB9Z/nnDIsdn5S6mbOYI
	 RL0/umPA6J7+Q==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jy4hS2jYdz9rxL;
	Sun, 27 Dec 2026 17:30:32 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	Sven Eckelmann <se@simonwunderlich.de>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Felix Fietkau <nbd@nbd.name>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	=?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
Subject: [PATCH ath-next 2/3] wifi: ath9k: judge RX inactivity by the time the radio could listen
Date: Sun, 27 Dec 2026 16:30:33 +0000
Message-ID: <20261227163001.18194-3-nick.hainke@posteo.de>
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

The RX inactivity check added by commit b5f871ab4913 ("wifi: ath9k: Add
RX inactivity detection and reset chip when it occurs") resets the chip
when it has seen fewer than one RX interrupt per second over a check
interval of four seconds, counting the runs of the tasklet that had one
to serve. A radio cannot receive while it transmits, and the ACKs and
BlockAcks that answer its own frames raise no RX interrupt. An access
point with a saturated downlink therefore falls below the limit while
its receiver works.

Seen on an AR9280 (PCIe) access point on channel 36, HT20, with one
station and a saturated UDP downlink. With the unmodified driver on
ath-next the channel survey showed 89 to 90% transmit time and the check
reset the chip 10 times in 300 s, the first time after 9.7 s. The
station sent an echo request every six seconds and every one of the 50
was answered.

Judge the radio by the time it could listen: the check interval minus
the transmit time the channel survey counted in it. The survey is kept
current by the ANI timer, so no register is read. Listening time and RX
interrupts are collected over the checks until the listening time adds
up to one check interval, or until 15 checks have passed, which takes
about a minute at the usual interval between checks. The verdict then
needs one RX interrupt per second of listening and at least one at all.
At a steady 93% transmit time, 15 four-second intervals add up to 4.2 s
of listening if no interval among them counts as transmit time for the
reasons below; a radio that transmits up to that much is then held to
the old rate, and one that transmits more is still reset when it has
heard nothing in them. An idle radio is judged as before. While nothing
updates the survey, which besides the ANI timer a survey dump and a
change of channel do, no transmit time is seen and the rule is the old
one.

An interval at whose ends the radio was on different channels, or in
which the survey was cleared, counts as transmit time and so never makes
a reset more likely. A survey is cleared through the new
ath_clear_survey(), which makes the check forget its last reading under
cc_lock: the counter of a busy transmitter can be back above the old
value by the next check, so a comparison of the two readings would not
show that it was cleared. Time spent off channel within any other
interval counts as listening time, as all time did before.

This trades some of the old rule's reach for a busy transmitter. The
commit that added the check describes deaf chips that still raise a few
RX interrupts. If such a chip also keeps its transmitter busy, for
example with retries of frames that are never acknowledged, it is now
judged over up to 15 checks, and a few interrupts in that time keep it
from being reset, where the old rule reset it whenever it saw fewer than
four in four seconds. A receiver that goes deaf while a busy transmitter
is collecting is judged on the interrupts from before first, so its
reset can take two such periods. Acknowledged transmissions would be a
more direct sign of a working receiver, but whether a deaf chip still
receives ACKs is not known to me, so this change does not use them.

The patch ran on ath-next, with this series and nothing else, on the
access point above. With a saturated UDP downlink (89 to 90% transmit
time) it had no reset in 300 s, where the unmodified driver had 10, the
first after 9.7 s. With multicast at 93% transmit time it had none in
180 s, the unmodified driver 18. With the receiver switched off through
AR_DIAG_SW it was reset after 7.8 s when idle and after 96 s at 93%
transmit time, the case of two periods above. With the access point
scanning one frequency every four seconds under the saturated downlink,
which clears the survey of its channel each time, it had no reset in
300 s and the unmodified driver had 10. The same run without
ath_clear_survey() had none either, so it does not show the case that
function is there for. That case was checked with a host-side test of
the function, which is not part of this patch.

The cause was analysed, and the change and this message were written,
with the help of an AI coding assistant (Claude by Anthropic).

Fixes: b5f871ab4913 ("wifi: ath9k: Add RX inactivity detection and reset chip when it occurs")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/ath9k.h   |  5 ++
 drivers/net/wireless/ath/ath9k/channel.c |  4 +-
 drivers/net/wireless/ath/ath9k/link.c    | 93 ++++++++++++++++++++++--
 drivers/net/wireless/ath/ath9k/main.c    |  2 +-
 4 files changed, 94 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/ath9k.h b/drivers/net/wireless/ath/ath9k/ath9k.h
index 5c15b2e3cdcf..cab7f56de303 100644
--- a/drivers/net/wireless/ath/ath9k/ath9k.h
+++ b/drivers/net/wireless/ath/ath9k/ath9k.h
@@ -737,6 +737,7 @@ void ath9k_csa_update(struct ath_softc *sc);
 #define ATH_PLL_WORK_INTERVAL     100
 
 void ath_hw_check_work(struct work_struct *work);
+void ath_clear_survey(struct ath_softc *sc, struct survey_info *survey);
 void ath_reset_work(struct work_struct *work);
 bool ath_hw_check(struct ath_softc *sc);
 void ath_hw_pll_work(struct work_struct *work);
@@ -1016,6 +1017,10 @@ struct ath_softc {
 	u32 intrstatus;
 	unsigned long rx_active_check_time;
 	u32 rx_active_count;
+	u32 rx_active_listen_ms;
+	u32 rx_active_checks;
+	u64 rx_active_tx_ms;
+	int rx_active_survey_pos;
 	u16 ps_flags; /* PS_* */
 	bool ps_enabled;
 	bool ps_idle;
diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index cfb1c90eb4b6..9dd6b8eac250 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -60,10 +60,10 @@ static int ath_set_channel(struct ath_softc *sc)
 
 		sc->cur_survey = &sc->survey[pos];
 
-		memset(sc->cur_survey, 0, sizeof(struct survey_info));
+		ath_clear_survey(sc, sc->cur_survey);
 		sc->cur_survey->filled |= SURVEY_INFO_IN_USE;
 	} else if (!(sc->survey[pos].filled & SURVEY_INFO_IN_USE)) {
-		memset(&sc->survey[pos], 0, sizeof(struct survey_info));
+		ath_clear_survey(sc, &sc->survey[pos]);
 	}
 
 	hchan = &sc->sc_ah->channels[pos];
diff --git a/drivers/net/wireless/ath/ath9k/link.c b/drivers/net/wireless/ath/ath9k/link.c
index 90ba5afc1d72..dbc72dcfa7e7 100644
--- a/drivers/net/wireless/ath/ath9k/link.c
+++ b/drivers/net/wireless/ath/ath9k/link.c
@@ -52,27 +52,106 @@ static bool ath_tx_complete_check(struct ath_softc *sc)
 	return false;
 }
 
+/*
+ * Clear the survey of a channel. The RX inactivity check must not take a
+ * difference across this, so it forgets where it last read the survey.
+ */
+void ath_clear_survey(struct ath_softc *sc, struct survey_info *survey)
+{
+	struct ath_common *common = ath9k_hw_common(sc->sc_ah);
+	unsigned long flags;
+
+	spin_lock_irqsave(&common->cc_lock, flags);
+	memset(survey, 0, sizeof(*survey));
+	sc->rx_active_survey_pos = -1;
+	spin_unlock_irqrestore(&common->cc_lock, flags);
+}
+
 #define RX_INACTIVE_CHECK_INTERVAL (4 * MSEC_PER_SEC)
+/* Listening time is collected over at most this many check intervals */
+#define RX_INACTIVE_MAX_CHECKS 15
+
+/*
+ * Milliseconds of the last check interval the radio spent transmitting,
+ * taken from the channel survey, which the ANI timer keeps current. An
+ * interval at whose ends the radio was on different channels, or in which
+ * the survey was cleared, counts as transmit time, which never makes a
+ * reset more likely.
+ */
+static u32 ath_survey_tx_ms(struct ath_softc *sc, u32 interval)
+{
+	struct ath_hw *ah = sc->sc_ah;
+	struct ath_common *common = ath9k_hw_common(ah);
+	unsigned long flags;
+	u64 tx, last;
+	int pos, last_pos;
+
+	if (!ah->curchan)
+		return interval;
+
+	pos = ah->curchan - &ah->channels[0];
+	spin_lock_irqsave(&common->cc_lock, flags);
+	tx = sc->survey[pos].time_tx;
+	last = sc->rx_active_tx_ms;
+	last_pos = sc->rx_active_survey_pos;
+	sc->rx_active_tx_ms = tx;
+	sc->rx_active_survey_pos = pos;
+	spin_unlock_irqrestore(&common->cc_lock, flags);
+
+	if (pos != last_pos || tx < last)
+		return interval;
+
+	return min_t(u64, tx - last, interval);
+}
 
 static bool ath_hw_rx_inactive_check(struct ath_softc *sc)
 {
 	struct ath_common *common = ath9k_hw_common(sc->sc_ah);
-	u32 interval, count;
+	u32 interval, count, listen;
 
 	interval = jiffies_to_msecs(jiffies - sc->rx_active_check_time);
-	count = sc->rx_active_count;
 
 	if (interval < RX_INACTIVE_CHECK_INTERVAL)
 		return true; /* too soon to check */
 
-	sc->rx_active_count = 0;
 	sc->rx_active_check_time = jiffies;
 
-	/* Need at least one interrupt per second, and we should only react if
-	 * we are within a factor two of the expected interval
+	/*
+	 * A radio cannot receive while it transmits, and the ACKs and
+	 * BlockAcks that answer its own frames raise no RX interrupt. Judge
+	 * it by the time it could listen: collect that time, and the
+	 * interrupts, until it adds up to one check interval.
+	 */
+	listen = interval - ath_survey_tx_ms(sc, interval);
+
+	/* We should only react if we are within a factor two of the expected
+	 * interval
+	 */
+	if (interval > RX_INACTIVE_CHECK_INTERVAL * 2) {
+		sc->rx_active_count = 0;
+		sc->rx_active_listen_ms = 0;
+		sc->rx_active_checks = 0;
+		return true;
+	}
+
+	sc->rx_active_listen_ms += listen;
+	if (sc->rx_active_listen_ms < RX_INACTIVE_CHECK_INTERVAL &&
+	    ++sc->rx_active_checks < RX_INACTIVE_MAX_CHECKS)
+		return true; /* too little listening time to check */
+
+	count = sc->rx_active_count;
+	listen = sc->rx_active_listen_ms;
+	sc->rx_active_count = 0;
+	sc->rx_active_listen_ms = 0;
+	sc->rx_active_checks = 0;
+
+	/*
+	 * Need at least one interrupt per second of listening, and at least
+	 * one at all, so that a radio that transmits nearly all the time is
+	 * still reset when it has heard nothing in RX_INACTIVE_MAX_CHECKS
+	 * checks.
 	 */
-	if (interval > RX_INACTIVE_CHECK_INTERVAL * 2 ||
-	    count >= interval / MSEC_PER_SEC)
+	if (count >= max(listen / MSEC_PER_SEC, 1U))
 		return true;
 
 	ath_dbg(common, RESET,
diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index 07797cc89ee0..e32f7de76878 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -2396,7 +2396,7 @@ static void ath9k_sw_scan_start(struct ieee80211_hw *hw,
 			sc->cur_survey = &sc->survey[pos];
 		}
 
-		memset(sc->cur_survey, 0, sizeof(struct survey_info));
+		ath_clear_survey(sc, sc->cur_survey);
 		sc->cur_survey->filled |= SURVEY_INFO_IN_USE;
 	}
 }
-- 
2.98.0

