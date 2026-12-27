Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389041;
	b=bQ7+d+1KQLjAYBe5Yjwg2XunaMMwjZpQmGrrf4Gm+O0Z1sZWJVRsnuAOxEcgzY6yQgjw
	 2bKMGGY4GNekkOE2OCLPAc2gFEaRWesQDnKFO6lfXXy4WBsrY4l0fa2/uoyk6CsWEDUZ+
	 se5McdDvvykkwZv/zjfTOobg+fX7rLevcajEm1XWSbEa/llGP3TqA/1IkcBzT9AjLSc7s
	 73XoX0dsRXBAmQ2vLXhXBNqx9xNeZfQQ3I5IdAzF6BNIf7a7lYVj5fGfbxZW9ogghMH9T
	 jKCO6PVtsOhfsDqn60weG0viNvxT/JiOnTcH6xvt5l8FXJc81s6Emyb1I0u6qAvV9Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389041;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xlGgyMuLMlTrhQN+cGzQm2g96lbmpsw8oqaFuC0hnfc=;
	b=mECWFWLD5rr4NrEJA6qvuUzblJsTGDP9jYXYYIU+yIZY89EuPpq921UmxdjX60pIBCZZ
	 LLSKuxIjPwP2cgYlgs1J6uoCFT/lbjj+v04J6pmoPq15tEVnucUFERXnFu1Cn9DfH5Llj
	 ve5qxre/8I5HihzEGdGlktfQWv+CHBs4Qpa93oWXSkuZfab+BliEDtv8fEAvBc5j2B0Qg
	 ZgY/e++FnsBiAxzTsiECNiegm8+XAQDuSy6H8gIPhMnt/G4ksZdngjtWzONdcZZ7QIPE7
	 HjmKDih3C7Qzz9Y5srhWM9bos/wrfeDHHGTN7hF4BblYiZOlK+UnZBOu/09QQtTXN3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=NL4mx7Zf;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BCD606A321
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BCD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=NL4mx7Zf
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id E7793240104
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:30:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798389038;
	bh=xlGgyMuLMlTrhQN+cGzQm2g96lbmpsw8oqaFuC0hnfc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=NL4mx7ZfsVe4m8+igfOpifnBeIMilCYJSiRVWWqhCqcuZVcIkUbWOybmDdnihrOXE
	 4co7uzLo5BWwPQoTPiU8Awgy1BmUhel/QBRXn8ZqOSiZ/M6/yS6ryKc2O+GAtOy7FG
	 bYfM/gzG4xVxcypVd1FIXqKcTFTI95OrVCoMbcd9NXXV9EBOlZ8tea/18G1YqYC673
	 6rZ5OJCgRhdidZccaLQBm15uhkQOhTzD2Xq3rcrO9CEO26BDhLTubI2YkRXofQCCQA
	 ohFUA84GE7wQRjsQVoe4UzpR4Sb0lj7hdf1/Usfev2xNP6zay+6TBJaaI6mJvzRej9
	 wvi6Ey+WgRcRA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jy4hW5hKNz9rxM;
	Sun, 27 Dec 2026 17:30:35 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	Sven Eckelmann <se@simonwunderlich.de>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Felix Fietkau <nbd@nbd.name>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	=?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
Subject: [PATCH ath-next 3/3] wifi: ath9k: restore background spectral scan after reset
Date: Sun, 27 Dec 2026 16:30:36 +0000
Message-ID: <20261227163001.18194-4-nick.hainke@posteo.de>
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

A background spectral scan runs until it is disabled, but it does not
survive a chip reset. A full reset in ath9k_hw_reset() loads the initial
values of the spectral scan registers again, which clears the enable and
active bits of AR_PHY_SPECTRAL_SCAN, and ath_startrecv() computes the
receive filter again, without the PHY error bits the FFT samples arrive
under unless radar detection is enabled. spectral_mode stays
SPECTRAL_BACKGROUND, so spectral_scan_ctl goes on reporting "background"
while no sample arrives until "trigger" is written again. Userspace is
not told about a reset, and the driver resets the chip on its own: after
a hang, after RX inactivity, after a failed calibration and when it
changes the channel.

Seen on an AR9280 (PCIe) that scans in background mode for hours as a
spectral sensor. On ath-next, on two AR9280 (PCIe) boards, one as a
station and one as a monitor: after a reset through debugfs
AR_PHY_SPECTRAL_SCAN was back at its initial value, the receive filter
had lost the PHY error bits and the samples had stopped, while
spectral_scan_ctl still read "background".

Trigger the scan again when a reset completes, so that the hardware
matches the reported state. ath9k_start() takes the same path, so the
scan also comes back when the device is started again. Setting the mode
back to disabled on a reset would make the reported state right as well,
but it would end a scan that was asked to run until further notice at a
moment userspace cannot see, and so would every change of channel. The
manual and channel scan modes are not restored: a manual scan is a
single burst, and ath_set_channel() triggers a channel scan itself.
The restore triggers nothing off channel or while radar detection is
enabled, which uses the same PHY errors.

Selecting background mode does not start a scan, the "trigger" written
after it does. Remember that in spec_priv->triggered, set by the trigger
and cleared when the mode changes, and restore only a scan that was
running. Selecting background mode again leaves it set: the scan goes on
then.

The samples of a background scan arrive as PHY errors.
ath9k_cmn_spectral_scan_trigger() enables those bits of the receive
filter in the chip only, and the next ath_calcrxfilter(), for example
from ath9k_configure_filter(), would drop them, so it now keeps them
once a background scan has been triggered.

spectral_scan_ctl shares no lock with the reset path, so a reset could
restore the scan while another CPU was carrying out a command. A
"disable" that completed while a reset was restoring the scan could
leave the mode at background and the scan enabled, and the next reset
would trigger it once more. Add a mutex to the spectral state. The
control file takes it before it tests ATH_OP_INVALID, so that a command
that waited for a reset sees an interface that was set down meanwhile,
and holds it for the command; ath_reset_internal() and ath9k_start()
take it before sc_pcu_lock and hold it until the reset is complete, so a
command sees the chip either before a reset or after the restore.
ath_set_channel() holds it while it checks for channel scan mode and
triggers that scan. A "background" written in between would otherwise
get the flag of that trigger, and the next reset would start a scan
nobody asked for. ath9k_htc shares the control file and restores
nothing; there the mutex only serialises the commands.

The patch ran on ath-next, with this series and nothing else, on two
AR9280 (PCIe) boards on channel 36, one as a station and one as a
monitor, at about 660 samples per second. Without the patch the samples
ended with every reset. With it, a reader polled the debugfs file every
10 ms around 20 resets through debugfs on the monitor and 140 on the
station. The longest gap it saw between two batches of samples was
0.01 s in all 20 tests on the monitor and at most 0.02 s in 139 of the
140 on the station, to the nearest 0.01 s. In the remaining test the
reader saw 575 samples in the first 0.9 s of the 3 s window that began
at the time set for the reset, and none in the rest. Samples were back
before the next reset request. The station also lost its access point
and associated again during that run. What stopped the samples in that
test is not known. The samples also went on after a scan, after a change
of channel and after the interface was set down and up. After "disable"
a reset started nothing, nor did it in background mode without a trigger
or in manual mode. The station kept 660 samples per second when the
receive filter was written again (allmulti); without the patch it fell
from 658 to 82.

Without the mutex, the control file no longer read "disable" 40 ms after
"disable" had been written in 21 of 15000 tries on the monitor and in 3
of 6000 on the station, while another thread kept writing the debugfs
reset file; with the mutex it read "disable" in all of them. Without the
mutex in ath_set_channel(), background mode had the triggered flag set
four times in 80 scans of the station during which "chanscan" and
"background" were written in turn and nothing wrote "trigger"; with the
mutex, in none.

The cause was found, and the change and this message were written, with
the help of an AI coding assistant (Claude by Anthropic).

Fixes: e93d083f42a1 ("ath9k: add spectral scan feature")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Further tests, and how the two races named in the changelog were
provoked. This part is not meant for the commit message.

The following ran in the form sent here, on the two boards named in the
changelog. Each of 100 further resets on the monitor was followed by
samples. With the receiver switched off through AR_DIAG_SW the samples
came back by themselves in each of three tries, after gaps of 5.1 to
8.2 s, and the driver's count of resets by the RX inactivity check rose
by one each time. In six runs of 300 s without a requested reset there
was no gap longer than 1 s. In one of two such runs with an earlier
form, in which the control file tested ATH_OP_INVALID before it took the
mutex, the samples stopped once for 6.2 s and came back by themselves.
What stopped them then is not known.

To test the mutex, one thread wrote the debugfs reset file with 4 ms
between its writes while another wrote "background", "trigger" and, up
to 20 ms later, "disable", and read the control file back 40 ms after
that. Without the mutex the file no longer read "disable" in 21 of 15000
such tries on the monitor, and in 3 of 6000 on the associated station,
there with 20 ms between the reset writes. With the mutex it read
"disable" in all of them.

For the trigger of a channel scan, the associated station ran 80 scans
while a thread wrote "chanscan" and "background" in turn and read the
state after each pair; nothing wrote "trigger". Without the mutex in
ath_set_channel(), background mode had the triggered flag set four
times. Two of these were followed up: after one, about 660 samples per
second arrived once the scan had ended and again after a reset; after
the other, none arrived until a reset started them. 649 times the mode
was back at "chanscan" after "background" had been written, because the
trigger configures the mode it read before; unmodified ath-next did that
41 times in 30 scans. With the mutex neither happened in 80 scans.

 drivers/net/wireless/ath/ath9k/channel.c      |  2 ++
 .../net/wireless/ath/ath9k/common-spectral.c  |  5 +++++
 .../net/wireless/ath/ath9k/common-spectral.h  |  4 ++++
 drivers/net/wireless/ath/ath9k/htc_drv_init.c |  1 +
 drivers/net/wireless/ath/ath9k/init.c         |  1 +
 drivers/net/wireless/ath/ath9k/main.c         | 20 +++++++++++++++++++
 drivers/net/wireless/ath/ath9k/recv.c         |  5 +++++
 7 files changed, 38 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/channel.c b/drivers/net/wireless/ath/ath9k/channel.c
index 9dd6b8eac250..4bb717394c2c 100644
--- a/drivers/net/wireless/ath/ath9k/channel.c
+++ b/drivers/net/wireless/ath/ath9k/channel.c
@@ -91,6 +91,8 @@ static int ath_set_channel(struct ath_softc *sc)
 		ath_dbg(common, DFS, "DFS enabled at freq %d\n",
 			chan->center_freq);
 	} else {
+		guard(mutex)(&sc->spec_priv.lock);
+
 		/* perform spectral scan if requested. */
 		if (test_bit(ATH_OP_SCANNING, &common->op_flags) &&
 			sc->spec_priv.spectral_mode == SPECTRAL_CHANSCAN)
diff --git a/drivers/net/wireless/ath/ath9k/common-spectral.c b/drivers/net/wireless/ath/ath9k/common-spectral.c
index 5c8a6a120cb0..fae2cdadef7c 100644
--- a/drivers/net/wireless/ath/ath9k/common-spectral.c
+++ b/drivers/net/wireless/ath/ath9k/common-spectral.c
@@ -746,6 +746,7 @@ void ath9k_cmn_spectral_scan_trigger(struct ath_common *common,
 	 */
 	ath9k_cmn_spectral_scan_config(common, spec_priv, spec_priv->spectral_mode);
 	ath9k_hw_ops(ah)->spectral_scan_trigger(ah);
+	spec_priv->triggered = true;
 	ath_ps_ops(common)->restore(common);
 }
 EXPORT_SYMBOL(ath9k_cmn_spectral_scan_trigger);
@@ -790,6 +791,8 @@ int ath9k_cmn_spectral_scan_config(struct ath_common *common,
 					      ATH9K_RX_FILTER_PHYERR);
 	ath_ps_ops(common)->restore(common);
 
+	if (spectral_mode != spec_priv->spectral_mode)
+		spec_priv->triggered = false;
 	spec_priv->spectral_mode = spectral_mode;
 
 	return 0;
@@ -814,6 +817,8 @@ static ssize_t write_file_spec_scan_ctl(struct file *file,
 
 	buf[len] = '\0';
 
+	guard(mutex)(&spec_priv->lock);
+
 	/*
 	 * Every command below drives PHY register writes. Refuse them while
 	 * the hardware is disabled (the interface is down): on the AR9271
diff --git a/drivers/net/wireless/ath/ath9k/common-spectral.h b/drivers/net/wireless/ath/ath9k/common-spectral.h
index 6c397b8726b9..81281a05c3aa 100644
--- a/drivers/net/wireless/ath/ath9k/common-spectral.h
+++ b/drivers/net/wireless/ath/ath9k/common-spectral.h
@@ -103,6 +103,10 @@ struct ath_spec_scan_priv {
 	enum spectral_mode spectral_mode;
 	struct ath_spec_scan spec_config;
 	struct ath_rx_stats *rx_stats;
+	/* a scan was triggered since spectral_mode last changed */
+	bool triggered;
+	/* keeps spectral_scan_ctl and the restore after a reset apart */
+	struct mutex lock;
 };
 
 #define SPECTRAL_HT20_40_TOTAL_DATA_LEN	(sizeof(struct ath_ht20_40_fft_packet))
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_init.c b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
index 500cdc91ad0e..6c92ed6d8e77 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_init.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
@@ -598,6 +598,7 @@ static void ath9k_init_misc(struct ath9k_htc_priv *priv)
 	priv->ah->opmode = NL80211_IFTYPE_STATION;
 
 	priv->spec_priv.ah = priv->ah;
+	mutex_init(&priv->spec_priv.lock);
 	priv->spec_priv.spec_config.enabled = 0;
 	priv->spec_priv.spec_config.short_repeat = true;
 	priv->spec_priv.spec_config.count = 8;
diff --git a/drivers/net/wireless/ath/ath9k/init.c b/drivers/net/wireless/ath/ath9k/init.c
index 417c728869ae..c13538b57b5c 100644
--- a/drivers/net/wireless/ath/ath9k/init.c
+++ b/drivers/net/wireless/ath/ath9k/init.c
@@ -437,6 +437,7 @@ static void ath9k_init_misc(struct ath_softc *sc)
 		sc->ant_comb.count = ATH_ANT_DIV_COMB_INIT_COUNT;
 
 	sc->spec_priv.ah = sc->sc_ah;
+	mutex_init(&sc->spec_priv.lock);
 	sc->spec_priv.spec_config.enabled = 0;
 	sc->spec_priv.spec_config.short_repeat = true;
 	sc->spec_priv.spec_config.count = 8;
diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index e32f7de76878..6e60da767c62 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -231,6 +231,20 @@ static bool ath_prepare_reset(struct ath_softc *sc)
 	return ret;
 }
 
+static void ath_restore_spectral_scan(struct ath_softc *sc)
+{
+	struct ath_common *common = ath9k_hw_common(sc->sc_ah);
+
+	lockdep_assert_held(&sc->spec_priv.lock);
+
+	if (sc->cur_chan->offchannel || sc->hw->conf.radar_enabled ||
+	    sc->spec_priv.spectral_mode != SPECTRAL_BACKGROUND ||
+	    !sc->spec_priv.triggered)
+		return;
+
+	ath9k_cmn_spectral_scan_trigger(common, &sc->spec_priv);
+}
+
 static bool ath_complete_reset(struct ath_softc *sc, bool start)
 {
 	struct ath_hw *ah = sc->sc_ah;
@@ -269,6 +283,7 @@ static bool ath_complete_reset(struct ath_softc *sc, bool start)
 		ath_restart_work(sc);
 		ath_txq_schedule_all(sc);
 	}
+	ath_restore_spectral_scan(sc);
 
 	sc->gtt_cnt = 0;
 
@@ -293,6 +308,8 @@ static int ath_reset_internal(struct ath_softc *sc, struct ath9k_channel *hchan)
 	disable_irq(sc->irq);
 	tasklet_disable(&sc->intr_tq);
 	tasklet_disable(&sc->bcon_tasklet);
+	/* no command from spectral_scan_ctl while the chip is reset */
+	mutex_lock(&sc->spec_priv.lock);
 	spin_lock_bh(&sc->sc_pcu_lock);
 
 	if (!sc->cur_chan->offchannel) {
@@ -344,6 +361,7 @@ static int ath_reset_internal(struct ath_softc *sc, struct ath9k_channel *hchan)
 out:
 	enable_irq(sc->irq);
 	spin_unlock_bh(&sc->sc_pcu_lock);
+	mutex_unlock(&sc->spec_priv.lock);
 	tasklet_enable(&sc->bcon_tasklet);
 	tasklet_enable(&sc->intr_tq);
 
@@ -680,6 +698,7 @@ static int ath9k_start(struct ieee80211_hw *hw)
 	 * be followed by initialization of the appropriate bits
 	 * and then setup of the interrupt mask.
 	 */
+	mutex_lock(&sc->spec_priv.lock);
 	spin_lock_bh(&sc->sc_pcu_lock);
 
 	atomic_set(&ah->intr_ref_cnt, -1);
@@ -740,6 +759,7 @@ static int ath9k_start(struct ieee80211_hw *hw)
 	ath9k_hw_reset_tsf(ah);
 
 	spin_unlock_bh(&sc->sc_pcu_lock);
+	mutex_unlock(&sc->spec_priv.lock);
 
 	ath9k_rng_start(sc);
 
diff --git a/drivers/net/wireless/ath/ath9k/recv.c b/drivers/net/wireless/ath/ath9k/recv.c
index 1d1114444ba3..f4aca03abc29 100644
--- a/drivers/net/wireless/ath/ath9k/recv.c
+++ b/drivers/net/wireless/ath/ath9k/recv.c
@@ -385,6 +385,11 @@ u32 ath_calcrxfilter(struct ath_softc *sc)
 	if (sc->hw->conf.radar_enabled)
 		rfilt |= ATH9K_RX_FILTER_PHYRADAR | ATH9K_RX_FILTER_PHYERR;
 
+	/* a running background spectral scan delivers its samples as PHY errors */
+	if (sc->spec_priv.spectral_mode == SPECTRAL_BACKGROUND &&
+	    sc->spec_priv.triggered)
+		rfilt |= ATH9K_RX_FILTER_PHYRADAR | ATH9K_RX_FILTER_PHYERR;
+
 	spin_lock_bh(&sc->chan_lock);
 
 	if (sc->cur_chan->rxfilter & FIF_PROBE_REQ)
-- 
2.98.0

