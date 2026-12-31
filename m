Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710636;
	b=xcUlVLf1ePX/Ob4VlVkxi7O+xvWcsWBCXpDYO3pY0yVcDTtbfhhlqGAaa7WbP1tsbTwY
	 zGnE2EbHJ1Eb1lmKeFkXD3imr4ERW8oFYLnSlIvyIIBsEPlNo3qWSSRD6DAvfGK/gHKI7
	 EhmCKQjY/xiZUnpu1mpxLnuRgfXzQOUhaY/sGlPi5YrcuGWx1mdHnM5xckIfqphKr8K5s
	 wh+qtekrcXAG+CKMkuEKaeto1tCY6DYZySLOjh21YJKNOpHQMasscQjVUjikzZTeNjP1t
	 uxtxsvSEuQ279CJyaxAfO92KkqjXWAdrEkkjNDJ27eAgnlc33naX801v05U/rPn6A4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k2THEsN/3EQYsGnoMUza624AOKl0DHXll7iI/MZ7C/s=;
	b=HcYOc5a+2M3GsQpRsT78qSPiOCm+qF9ldYsw+k7feNYqPpcBYpydvLKTGwND+rxZWQ9J
	 tdtIF5BeHUX2LiEcFb1A2t6ELXlih8Moe1qXLibtPYciDaR6NuIQ0P6h9Bah98HLqtVAR
	 paQrslGE2lCb1mK88ULqQ/0Gpw6JJew9Q/tKDFzP82cfKhS/3jel669ZzlkJf3nkQ8i9F
	 RUZgBwjrZuVAYwPTMc9qbenYnt7dOywZczu5QAhV8mFWLYvrbQvq0IK0QHTBjbUwtDT7y
	 hrz9HfYYGH2f7jwDa7K7R1fje66UOpX0d4xE1d/aBjKfQlMTtUBsejAXU4c9EEkD5Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Yy6MnQr+;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483DE606A688
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483DE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=Yy6MnQr+
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 9CF29240103
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 10:50:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798710633;
	bh=k2THEsN/3EQYsGnoMUza624AOKl0DHXll7iI/MZ7C/s=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=Yy6MnQr+zxFlyYFs3Las9Hp6QrJq0PdeoL5frocDURd6mk7j+ukdz4ABfWugeHrld
	 vfqLFTcxnc0lTFXMe6r9hm7m+ymm8ympThCjrmXtT2spzLVtId/Nd4gvtStP0WLiQs
	 5A3Q+gUIpsTMIr/SdDbQmFUlopSHMiGmDUS8nNlNoyz0LRGxi4PMxhrZQjsbbH2pTA
	 7rLNrq6NNLMG7qUSZb1fwIuk2VBeX0e2eJaCcCAC7yDfs1KOj08qeu3uYx2YjpLDYv
	 wGAIzpVJglzGpNBA03wCRY5bar89r5HXCxzYNzg/zrMs03hoDrqyrIUyNQN2Krm6LG
	 lUfNhy6XOzNPg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k0Md30hg2z9rxT;
	Thu, 31 Dec 2026 10:50:31 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH ath-next 2/3] wifi: ath9k: keep calibrating when ANI is disabled through debugfs
Date: Thu, 31 Dec 2026 09:50:31 +0000
Message-ID: <20261231095016.592402-3-nick.hainke@posteo.de>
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

Writing 0 to the debugfs file "ani" deletes the timer that runs
ath_ani_calibrate(). That timer also reads back the IQ and ADC
calibrations and runs the noise floor calibration, so these stop as
well. After the next reset an AR9002 receives without IQ correction for
as long as ANI stays disabled.

The timer can also stay off when ANI is enabled again: an
ath_check_ani() while it is disabled sets ATH_OP_ANI_RUN without arming
the timer, and the write of 1 then finds the flag set and does nothing.

Let the switch stop only the adaptation. The timer keeps running and
skips ath9k_hw_ani_monitor() while ANI is disabled. The PHY errors and
the listen time counted in that time are dropped, so that they do not
raise the immunity levels when ANI is enabled again.

Tested on ath-next with an AR9280 station and access point: with ANI
disabled the IQ correction was back 1.1 s after a reset, and without
the patch it was still off after 40 s. After disabling ANI, associating
and enabling it again the unpatched driver ran no calibration in 12 s.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 05c0be2f7f10 ("ath9k: Add a debug entry to start/stop ANI")
Fixes: da0d45f7b1dd ("ath9k: Fix ANI management")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
 drivers/net/wireless/ath/ath9k/ani.c   |  8 ++++++++
 drivers/net/wireless/ath/ath9k/debug.c | 10 ++--------
 drivers/net/wireless/ath/ath9k/hw.h    |  1 +
 drivers/net/wireless/ath/ath9k/link.c  | 10 +++++++---
 4 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/ani.c b/drivers/net/wireless/ath/ath9k/ani.c
index 6d9f0ee26237..2a331d5903ed 100644
--- a/drivers/net/wireless/ath/ath9k/ani.c
+++ b/drivers/net/wireless/ath/ath9k/ani.c
@@ -440,6 +440,14 @@ void ath9k_hw_ani_monitor(struct ath_hw *ah, struct ath9k_channel *chan)
 }
 EXPORT_SYMBOL(ath9k_hw_ani_monitor);
 
+/* Drop what was counted for ANI since the last poll. */
+void ath9k_hw_ani_skip(struct ath_hw *ah)
+{
+	ath_hw_get_listen_time(ath9k_hw_common(ah));
+	ath9k_ani_restart(ah);
+}
+EXPORT_SYMBOL(ath9k_hw_ani_skip);
+
 void ath9k_enable_mib_counters(struct ath_hw *ah)
 {
 	struct ath_common *common = ath9k_hw_common(ah);
diff --git a/drivers/net/wireless/ath/ath9k/debug.c b/drivers/net/wireless/ath/ath9k/debug.c
index 042a4f542a94..7361b350dc24 100644
--- a/drivers/net/wireless/ath/ath9k/debug.c
+++ b/drivers/net/wireless/ath/ath9k/debug.c
@@ -195,14 +195,8 @@ static ssize_t write_file_ani(struct file *file,
 	if (ani > 1)
 		return -EINVAL;
 
-	common->disable_ani = !ani;
-
-	if (common->disable_ani) {
-		clear_bit(ATH_OP_ANI_RUN, &common->op_flags);
-		ath_stop_ani(sc);
-	} else {
-		ath_check_ani(sc);
-	}
+	/* the timer keeps running for the calibrations */
+	WRITE_ONCE(common->disable_ani, !ani);
 
 	return count;
 }
diff --git a/drivers/net/wireless/ath/ath9k/hw.h b/drivers/net/wireless/ath/ath9k/hw.h
index 983146208f26..516afe889af6 100644
--- a/drivers/net/wireless/ath/ath9k/hw.h
+++ b/drivers/net/wireless/ath/ath9k/hw.h
@@ -1153,6 +1153,7 @@ void ar9002_hw_load_ani_reg(struct ath_hw *ah, struct ath9k_channel *chan);
 
 void ath9k_ani_reset(struct ath_hw *ah, bool is_scanning);
 void ath9k_hw_ani_monitor(struct ath_hw *ah, struct ath9k_channel *chan);
+void ath9k_hw_ani_skip(struct ath_hw *ah);
 
 void ath9k_hw_set_ack_timeout(struct ath_hw *ah, u32 us);
 void ath9k_hw_set_cts_timeout(struct ath_hw *ah, u32 us);
diff --git a/drivers/net/wireless/ath/ath9k/link.c b/drivers/net/wireless/ath/ath9k/link.c
index 253cfa6467ff..34db59ecbe84 100644
--- a/drivers/net/wireless/ath/ath9k/link.c
+++ b/drivers/net/wireless/ath/ath9k/link.c
@@ -338,6 +338,7 @@ void ath_ani_calibrate(struct timer_list *t)
 	bool longcal = false;
 	bool shortcal = false;
 	bool aniflag = false;
+	bool ani_enabled = !READ_ONCE(common->disable_ani);
 	unsigned int timestamp = jiffies_to_msecs(jiffies);
 	u32 cal_interval, short_cal_interval, long_cal_interval;
 	unsigned long flags;
@@ -397,8 +398,11 @@ void ath_ani_calibrate(struct timer_list *t)
 	/* Call ANI routine if necessary */
 	if (aniflag) {
 		spin_lock_irqsave(&common->cc_lock, flags);
-		ath9k_hw_ani_monitor(ah, ah->curchan);
+		if (ani_enabled)
+			ath9k_hw_ani_monitor(ah, ah->curchan);
 		ath_update_survey_stats(sc);
+		if (!ani_enabled)
+			ath9k_hw_ani_skip(ah);
 		spin_unlock_irqrestore(&common->cc_lock, flags);
 	}
 
@@ -453,8 +457,8 @@ void ath_start_ani(struct ath_softc *sc)
 	struct ath_common *common = ath9k_hw_common(ah);
 	unsigned long timestamp = jiffies_to_msecs(jiffies);
 
-	if (common->disable_ani ||
-	    !test_bit(ATH_OP_ANI_RUN, &common->op_flags) ||
+	/* The timer also runs the calibrations, so it ignores disable_ani. */
+	if (!test_bit(ATH_OP_ANI_RUN, &common->op_flags) ||
 	    sc->cur_chan->offchannel)
 		return;
 
-- 
2.98.0

