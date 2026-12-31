Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710637;
	b=sUun923Tgxs9ORG+E3Z10lL+GgXrgu+Xj5gbqRdPwf04zPzhg9jMj8p+VJ/0dM4tiwy5
	 wtD5FVTP2cfpBW7HIVI8Xyh2SDmDW+w1i5fAn2O/w/DK8WKJfEEZBfz9EpT9aVIEZq1V0
	 SKcPipE6+t313NSR9lPCaEoPxa0TKZ/oukAQ0Ry6aQzzF/MF/DUZSxgGqtJOfh82VVGCl
	 IOPDLnVRiCMpCHYhirit8RpMAD7eLdTXYWyvOq+sUg0QSiRgLekwk9SuuSPHFGstDPF2/
	 rCmPoVYlVagcxt0VmGm0CuSH2D7uafy2dTIPFrEVYcU73vc4JnE8icJyb1iKA7hggrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vgSfkEOpvHhcIr76KZSLLNiL5W67hrqvQO40rhHjpG4=;
	b=bgRMZlqta/9oJH92OeSf5HnDGvwyscwYUc0oxpEuPLSqmVLoINA5456wJo9pBKantHnT
	 +majLRqOSS/OBWarU3NuZ90I/w9XX9KGSz28OD6gK6xCYDnjzgCyu18I+5c00KhvXVdSI
	 TxT7jXaDm61IBWRTYpsIJxpa0chaV2qCPP2oH1Vq0LUFRGtb8AoBHj/gDY7c1MBAC+qGf
	 vTW9zx4n4S/kyq964NuPjgKoz5DXpxZuBafpl6jeaF3lAX7fR55rHrF+G2j2nNfcwI3eC
	 A6lfdgXwt8a3gLKHeD+4BoObGJ+KXvIhoe+Hh5tvjsA831hF5IIgBfQOQTOmdcnwxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=JNbHqAq7;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43902606A687
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43902606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=JNbHqAq7
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id A9862240101
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:50:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710634;
	bh=vgSfkEOpvHhcIr76KZSLLNiL5W67hrqvQO40rhHjpG4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=JNbHqAq7J2aEMO0mjzTM4OmrWn+snzi+Fct5g3damhsSmtn/oFvH6bRhUvD/YE2dd
	 fgpQeJhChPv8qHZK35YMqHoKDweQX3/3TtKUVkHpWwnYt8+vQRo71WitfF0yyx09LO
	 0oGYsWua84KnPNmHJXNpGipp1Tvd1BfG25hIFucO1KWRfg7hyqmGIAuVRp7n0qXNPI
	 8hyryRV6MV1qRBSnjilNgpFM8EiSJoMmd7WlxmZaej4yZKELMsZ0u/1eB4gLlPofwm
	 xxrlpsm9vAXG/dQag02jpdb1wmomjtiHZr8KGTmbNk2CzzZeKCh5hsM4msizk4PAok
	 BNjkCGFOobe9A==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0Md420p0z9rxV;
	Thu, 31 Dec 2026 10:50:32 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH ath-next 3/3] wifi: ath9k: calibrate a radio that only monitors
Date: Thu, 31 Dec 2026 09:50:32 +0000
Message-ID: <20261231095016.592402-4-nick.hainke@posteo.de>
In-Reply-To: <20261231095016.592402-1-nick.hainke@posteo.de>
References: <20261231095016.592402-1-nick.hainke@posteo.de>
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

A radio that is started with only passive monitors is in station opmode
without a station interface, and ath_check_ani() stops the calibration
timer in that case. The IQ calibration a reset starts is never read
back, so an AR9002 monitor receives without IQ correction, and the
noise floor calibration is not repeated.

In my lab tree an AR9280 monitor on channel 6 decoded none of 1000
probes at MCS 13 on the first attempt after a fresh boot without the
IQ correction, and 88 to 97% with it.

Keep the timer running while the radio monitors. mac80211 adds no
interface for a passive monitor, so check in ath9k_config() when
IEEE80211_CONF_MONITOR is reported, and when another interface is
removed and leaves the monitor behind. ath9k_stop() clears
ATH_OP_ANI_RUN so that the next start arms the timer again.

Two things change besides:

- A radio that only monitors gets the calibrations but not ANI. ANI
  raises the detection thresholds: with its highest level the monitor
  received 0.01 instead of 19 frames per second at -80 dBm or below. A
  monitor left behind by a beaconing access point used to keep that
  interface's ANI and no longer does.
- ath_check_ani() now also runs at the first configuration after the
  start. This gives an OCB radio the timer and ANI, which it did not
  have.

An active monitor is not covered.

Tested on ath-next on two AR9280 (PCIe) boards: a monitor had the IQ
correction 1.0 to 1.2 s after the start and after each of 17 resets.
Without the patch it stayed off.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/link.c | 17 +++++++++++++++--
 drivers/net/wireless/ath/ath9k/main.c | 16 ++++++++++++++--
 2 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/link.c b/drivers/net/wireless/ath/ath9k/link.c
index 34db59ecbe84..08a85991c1ba 100644
--- a/drivers/net/wireless/ath/ath9k/link.c
+++ b/drivers/net/wireless/ath/ath9k/link.c
@@ -323,6 +323,16 @@ void ath_paprd_calibrate(struct work_struct *work)
 	ath9k_ps_restore(sc);
 }
 
+/* A radio that only monitors is calibrated, but does not run ANI. */
+static bool ath_ani_monitor_only(struct ath_softc *sc)
+{
+	struct ath_hw *ah = sc->sc_ah;
+
+	return READ_ONCE(ah->is_monitoring) &&
+	       ah->opmode == NL80211_IFTYPE_STATION &&
+	       !test_bit(ATH_OP_PRIM_STA_VIF, &ath9k_hw_common(ah)->op_flags);
+}
+
 /*
  *  ANI performs periodic noise floor calibration
  *  that is used to adjust and optimize the chip performance.  This
@@ -338,7 +348,8 @@ void ath_ani_calibrate(struct timer_list *t)
 	bool longcal = false;
 	bool shortcal = false;
 	bool aniflag = false;
-	bool ani_enabled = !READ_ONCE(common->disable_ani);
+	bool ani_enabled = !READ_ONCE(common->disable_ani) &&
+			   !ath_ani_monitor_only(sc);
 	unsigned int timestamp = jiffies_to_msecs(jiffies);
 	u32 cal_interval, short_cal_interval, long_cal_interval;
 	unsigned long flags;
@@ -504,7 +515,9 @@ void ath_check_ani(struct ath_softc *sc)
 				goto stop_ani;
 		}
 	} else if (ah->opmode == NL80211_IFTYPE_STATION) {
-		if (!test_bit(ATH_OP_PRIM_STA_VIF, &common->op_flags))
+		/* a radio that only monitors needs the calibrations too */
+		if (!test_bit(ATH_OP_PRIM_STA_VIF, &common->op_flags) &&
+		    !ah->is_monitoring)
 			goto stop_ani;
 	}
 
diff --git a/drivers/net/wireless/ath/ath9k/main.c b/drivers/net/wireless/ath/ath9k/main.c
index 07797cc89ee0..b7ad0796428f 100644
--- a/drivers/net/wireless/ath/ath9k/main.c
+++ b/drivers/net/wireless/ath/ath9k/main.c
@@ -961,6 +961,9 @@ static void ath9k_stop(struct ieee80211_hw *hw, bool suspend)
 
 	set_bit(ATH_OP_INVALID, &common->op_flags);
 
+	/* let the next start arm the timer of a passive monitor again */
+	clear_bit(ATH_OP_ANI_RUN, &common->op_flags);
+
 	ath9k_hw_phy_disable(ah);
 
 	ath9k_hw_configpcipowersave(ah, true);
@@ -1434,6 +1437,10 @@ static void ath9k_remove_interface(struct ieee80211_hw *hw,
 
 	ath9k_calculate_summary_state(sc, avp->chanctx);
 
+	/* this may leave only a passive monitor */
+	if (sc->sc_ah->is_monitoring)
+		ath_check_ani(sc);
+
 	ath9k_set_txpower(sc, NULL);
 
 	mutex_unlock(&sc->mutex);
@@ -1527,11 +1534,13 @@ static int ath9k_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 	if (changed & IEEE80211_CONF_CHANGE_MONITOR) {
 		if (conf->flags & IEEE80211_CONF_MONITOR) {
 			ath_dbg(common, CONFIG, "Monitor mode is enabled\n");
-			sc->sc_ah->is_monitoring = true;
+			WRITE_ONCE(sc->sc_ah->is_monitoring, true);
 		} else {
 			ath_dbg(common, CONFIG, "Monitor mode is disabled\n");
-			sc->sc_ah->is_monitoring = false;
+			WRITE_ONCE(sc->sc_ah->is_monitoring, false);
 		}
+		/* a passive monitor has no interface, so check here */
+		ath_check_ani(sc);
 	}
 
 	if (!ath9k_is_chanctx_enabled() && (changed & IEEE80211_CONF_CHANGE_CHANNEL)) {
@@ -2666,6 +2675,9 @@ static void ath9k_unassign_vif_chanctx(struct ieee80211_hw *hw,
 	ctx->nvifs_assigned--;
 	list_del(&avp->list);
 	ath9k_calculate_summary_state(sc, ctx);
+	/* as in ath9k_remove_interface() */
+	if (sc->sc_ah->is_monitoring)
+		ath_check_ani(sc);
 	for (ac = 0; ac < IEEE80211_NUM_ACS; ac++)
 		vif->hw_queue[ac] = IEEE80211_INVAL_HW_QUEUE;
 
-- 
2.98.0

