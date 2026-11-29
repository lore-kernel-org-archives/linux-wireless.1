Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963349;
	b=iYa5SB6jTFDqjxLibWaCuPsdkhS/jbSPi1PHhcIq/AsxnzsR3BBhPuD0iiBGhi/0Kj/D
	 sfJZ8J6xnYLDERUKTrovIbNXsZQ5WmwDRpoZkNJJyU/8wDoJzeCuKWbO5FxQiLhd6+69M
	 FLGr9KbsHpNdovtZIAVD0OpqVHuaE10vR98UKSavo3toc+jLDxcuhbHLcO07VbpaJCf4X
	 8xX8G6vayov3dOVDYxfoyCRshumvQXfn4TFKIh5ser2A66RthiiU1SnbQUAIR6lYt+lCc
	 DA2r65nqkQNJZ7VPFn9jBi2HTzD4CQnPxCtz/wlzNknIhkBWkFi0DARTE6rxKqgjAvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qt7lb2H/Ffn4a5QWme7+f5ueOPRnIbcs9gJ56sK/SNM=;
	b=CKAhM6QVY7Qty98liYWKrZKLdBHDW4SEZhfnwzpj2LuG18OJnJrmiV5NUf2wk7MoatdE
	 +jWtr0yGnbFchMenUP2AOHQw96xEmUyLKa949Glr0n0DEkwD8zI+A4Dr761uSiouQUoHC
	 W2q24yucHdP+czpO9rkTRPX8TB9sUQtXT+R5Js3y3NLLAlA6EUTQaJJ3rcfJ/DOD+dlUd
	 ZynTl2qw4rfnkFwtFQI/whMouGyg57nA5zVF3G0Q3/urNnlelgnvJJCaPkbgb7Zi8MTyR
	 d5EgaWxqYuXAzsYWGAm2aOeoTUbvdvlkeruo2PL3ir/8P2x4pN/+YIBHLmsc440vMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LZucFvBk;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45490606A336
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45490606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LZucFvBk
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51c294cef6so321417566b.3
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 06:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963348; x=1796568148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qt7lb2H/Ffn4a5QWme7+f5ueOPRnIbcs9gJ56sK/SNM=;
        b=LZucFvBkL4kNeAaGt46hzI1zb1qftlFBXJiR62oR527iSs0B6pZs5MACezSEHTSGWb
         /I1SoX85jAFWc+MHyUNblt9QACqlyvJvsNKArvTvItwehoqjJsYJMWrPQ4uKuywfPlpG
         KFSXpfP4uteAC0YYDQpiUgpnQnN3VFEsZBCftggovfxvjZBP71MAeCkYmmA/B96XSzgC
         ikNLb5qHDMy5o35w/3y4nGdfWzgVixCppiGLhFXmmZCL10v03fsVQKJnz2SY0vV1pyJv
         UdvFaCTqHObIuKtJ5vIhG1DIeCdv4GyBVPV9GxpP1YZpOXdiTkz1iIePMWcvEdMrI3C5
         /LHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963348; x=1796568148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qt7lb2H/Ffn4a5QWme7+f5ueOPRnIbcs9gJ56sK/SNM=;
        b=ZBa/fBeO16cm4CDveuFscfAmA3ovbChsfTIRU7TOOfGc5SQYath5rFtw5zdX9KDhwj
         TAJKLIWSg2HefmYGMAsxEyk1iPRRpz1Oi2x++C7BT8ZEmlJS525YkYp3qWkO2VY0mdoR
         ZMiDKtXvRLmT6WX1aYeIXYTvVRJ11727nKMt2ZmAeEfUFSPYpOg0hos9qXsdKcX4Z0YN
         P1AZ8fFsxU+sD7Mvb4eYHXvYXjlSNfENxToz3kfDd0V24JIZFN+ThOfWsWTzgA750t25
         nR/MHDQVOg5RaJhLOCq+fi4B3B152gBzSx9kNTh8Me3YWyXLRjbGjYy0QQqgQkfxQ5lj
         Gf9g==
X-Gm-Message-State: APuU4Z+Oz4C+DRFVulKqWNDZE+8HndvjbUg/Qts3oh3U1xQLjSvvcDqh
	gbAI6/WAZV225CHQHw9nOLvcfIX+PxCYOM6DucKSa7ZswrvrLNVZoZtWkGcjyjuvGQ==
X-Gm-Gg: AZFdTZfWyFHTi76zZhw2g/+gCw4m5HnJ1mx92c6DRjoDPkFiIpUBnNTH8icAufXNRA5
	qJ0ZT9hz2GoVwXg2M2YOxbw9e1nC3bdf/Y9ZmS0ZKqgjGkkLidxfzd4GQ+HaSG2dd3l261FA/o6
	/G+0f7VvoBfKbroaUUnXrnxH7t4OXhszRpbCSOMaeIPG+7xSFBt44prnAt4q6RuUe5wATUX9TDN
	zrD43nHr2s+hYc1uiK2l1EXuyXpSYJTPBXmXDlwJl7dDx2uhCi19PpUsElZviBV9B7591EBVULH
	mXn+Ko6PC1ahRR8iv/tK72lARmFoU131ZRQEDzzFKRu/pD3OxXLABD2KMx+/+Fay+TQOlX5qZR4
	sIsUYeXB54CooJvaAtWzSuvbQMp0mRKzmVV/ZZ4Y20F/RD6lQCPAS+AN0nvs/sWg9g+QCX2vW70
	5eqaT0BbsJopCXwo9dY8byhyGJ+SEo2NUpyzW3t92ySXtz8a+Otr/D+in8H2bqRLy1Jr7EDWMFA
	iZcXbjtM1i3gMs6cCcFbbog22v8Q8ddcLReblqmevU4VgdY+EPrLfwgOkDo1ufJByOatcR3AFrX
	7xTZ+CammPohkWb3YVSndjl/TTYX6wQEMspZq5SK3sk4yrw+bC58bynYW6rkmDiPMNzW17POxd+
	zmH7F+IvpoGdMsqcVTTFbqkv1gmqY55vdeLQZ3D8Z7YBBHKkIkKhaG10GDWMXFmxvFiNjIsGmXf
	nwx/gkjlsYeYPiD6ZV74NZ+rWZ+ZTIcK1UPVbHJIWLlFd+UFjF3eAfBQPTgIzt/fmOTT3aAxFZe
	DmMrFvtvQsmNh3sjJd0+3eHKhkuPAvAF6VR2HcDwgG0i4RapBpcR7fNcllMcd1kQBe273gDikaL
	vaZoS1gFaRe8
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2243762066b.9.1795963347501;
        Sun, 29 Nov 2026 06:42:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 3/3] wifi: ath11k: set the AQL limits of a station from its PPDUs
Date: Sun, 29 Nov 2026 15:42:19 +0100
Message-ID: <20261129144219.1443259-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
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

With the same 12 ms AQL high limit for every station, a station that
the AP is the bottleneck for keeps up to 12 ms of airtime queued in
the firmware, and each of its frames waits behind it. The firmware
needs much less to stay busy: two of the station's PPDUs, one on the
air and one being built, and the airtime of the frames on the air until
their TX completion is reaped, which for a lone completion waits for
the completion interrupt timer (1000 us).

Set each station's high limit per access category with
ieee80211_sta_set_aql_limits() from what the PPDU statistics show:

  high = 2 x PPDU duration x charge per air time + 1000 us

and at least 2 ms, with the low limit at half of it. mac80211 caps it
at the radio's limit. The PPDU duration is the average fes_duration of
the station's PPDUs. mac80211 charges a frame from the last reported
rate and an assumed aggregate size, not from the PPDU it goes out in,
so the PPDU term is scaled by what mac80211 charged for the frames
dequeued for the station over 20 ms against the on-air time of the
station's PPDUs that started in those 20 ms. A limit is only set when
it moves by an eighth or more, and at most every 20 ms.


Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  33 +++++++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 125 ++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/mac.c   |  10 ++
 3 files changed, 168 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 16bea4c4d9bc9..d9643bca20668 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -535,6 +535,38 @@ struct ath11k_per_ppdu_tx_stats {
 DECLARE_EWMA(avg_rssi, 10, 8)
 /* a bitrate in 100 kbit/s, over about the last 16 PPDUs */
 DECLARE_EWMA(txrate, 4, 16)
+/* over about the last 8 samples */
+DECLARE_EWMA(aql, 4, 8)
+
+/**
+ * struct ath11k_sta_aql - what sets the AQL limits of a station for an AC
+ * @charged: the airtime mac80211 charged for the frames the driver
+ *	dequeued, in usec; written under ar->txq_lock of the access category,
+ *	and only the difference of two reads is used, so it may wrap
+ * @ppdu_us: the on-air time of the station's PPDUs, in usec
+ * @charge_per_air: the charge per usec of the station's on-air time, in
+ *	1/1000
+ * @win_start: start of the window @charge_per_air is sampled over, in usec
+ *	of the firmware's PPDU start times
+ * @win_air_us: on-air time of the PPDUs that started in the window
+ * @win_charged: @charged at the start of the window
+ * @win_on: the window has started
+ * @high_us: the high limit last set
+ * @set_jiffies: when @high_us was set
+ *
+ * All but @charged are protected by ab->base_lock.
+ */
+struct ath11k_sta_aql {
+	u32 charged;
+	struct ewma_aql ppdu_us;
+	struct ewma_aql charge_per_air;
+	u32 win_start;
+	u32 win_air_us;
+	u32 win_charged;
+	bool win_on;
+	u32 high_us;
+	unsigned long set_jiffies;
+};
 
 struct ath11k_per_peer_cfr_capture {
 	enum ath11k_cfr_capture_method cfr_method;
@@ -561,6 +593,7 @@ struct ath11k_sta {
 	struct rate_info last_txrate;
 	struct ewma_txrate txrate_avg;
 	u8 txrate_low;
+	struct ath11k_sta_aql aql[IEEE80211_NUM_ACS];
 	u64 rx_duration;
 	u64 tx_duration;
 	u8 rssi_comb;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 2c80bd8066fed..15c40f943403a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1364,6 +1364,112 @@ int ath11k_dp_htt_tlv_iter(struct ath11k_base *ab, const void *ptr, size_t len,
 	return 0;
 }
 
+/* The firmware keeps a station busy with this many of its PPDUs queued */
+#define ATH11K_AQL_PPDUS		2
+/* The lowest high limit set, in usec */
+#define ATH11K_AQL_MIN_US		2000
+/* charge_per_air is sampled over windows of this long */
+#define ATH11K_AQL_WINDOW_US		20000
+/* A longer window is the station going idle, and gives no sample */
+#define ATH11K_AQL_IDLE_US		100000
+/* The on-air time a window needs to give a sample */
+#define ATH11K_AQL_MIN_AIR_US		2000
+/* A smaller change of the high limit, or one this soon, is not set */
+#define ATH11K_AQL_INTERVAL_MS		20
+
+static u8 ath11k_dp_tid_to_ac(u8 tid)
+{
+	switch (tid & 7) {
+	case 1:
+	case 2:
+		return IEEE80211_AC_BK;
+	case 4:
+	case 5:
+		return IEEE80211_AC_VI;
+	case 6:
+	case 7:
+		return IEEE80211_AC_VO;
+	default:
+		return IEEE80211_AC_BE;
+	}
+}
+
+/**
+ * ath11k_dp_aql_ppdu() - derive the AQL high limit of a station from a PPDU
+ * @aql: the station's state for the access category of the PPDU
+ * @start: the PPDU's start time, in usec of the firmware's clock
+ * @air_us: the PPDU's on-air time, in usec
+ * @high_us: the high limit to set
+ *
+ * The firmware keeps a station busy while it holds about two of its PPDUs,
+ * one on the air and one being built, and mac80211 refunds the airtime of
+ * the frames on the air only once their completion is reaped, which for a
+ * lone completion waits for the TX completion interrupt timer. The high
+ * limit is that need, in the usec of mac80211's charge that AQL compares:
+ *
+ *   high = ATH11K_AQL_PPDUS x ppdu_us x charge_per_air / 1000 + timer
+ *
+ * at least ATH11K_AQL_MIN_US. mac80211 charges a frame from the last
+ * reported rate and an assumed aggregate, so its charge is not the on-air
+ * time: charge_per_air is the airtime charged for the frames dequeued over
+ * a window against the on-air time of the PPDUs that started in it.
+ *
+ * Context: holds ab->base_lock.
+ *
+ * Return: true when @high_us is to be set.
+ */
+static bool ath11k_dp_aql_ppdu(struct ath11k_sta_aql *aql, u32 start,
+			       u32 air_us, u32 *high_us)
+{
+	u32 charged = READ_ONCE(aql->charged);
+	unsigned long ratio;
+	u32 elapsed, want;
+	u64 sample;
+
+	ewma_aql_add(&aql->ppdu_us, air_us);
+
+	if (!aql->win_on) {
+		aql->win_on = true;
+		aql->win_start = start;
+		aql->win_air_us = air_us;
+		aql->win_charged = charged;
+	} else {
+		elapsed = start - aql->win_start;
+		if (elapsed < ATH11K_AQL_WINDOW_US) {
+			aql->win_air_us += air_us;
+		} else {
+			if (elapsed <= ATH11K_AQL_IDLE_US &&
+			    aql->win_air_us >= ATH11K_AQL_MIN_AIR_US &&
+			    charged != aql->win_charged) {
+				sample = (u64)(charged - aql->win_charged) * 1000;
+				sample = div_u64(sample, aql->win_air_us);
+				ewma_aql_add(&aql->charge_per_air,
+					     clamp_t(u64, sample, 50, 4000));
+			}
+			aql->win_start = start;
+			aql->win_air_us = air_us;
+			aql->win_charged = charged;
+		}
+	}
+
+	ratio = ewma_aql_read(&aql->charge_per_air) ?: 1000;
+	want = ATH11K_AQL_PPDUS * ewma_aql_read(&aql->ppdu_us) * ratio / 1000 +
+	       HAL_SRNG_INT_TIMER_THRESHOLD_TX;
+	want = max_t(u32, want, ATH11K_AQL_MIN_US);
+
+	if (aql->high_us &&
+	    (abs_diff(want, aql->high_us) < aql->high_us / 8 ||
+	     time_before(jiffies, aql->set_jiffies +
+			 msecs_to_jiffies(ATH11K_AQL_INTERVAL_MS))))
+		return false;
+
+	aql->high_us = want;
+	aql->set_jiffies = jiffies;
+	*high_us = want;
+
+	return true;
+}
+
 static void
 ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 				struct htt_ppdu_stats *ppdu_stats, u8 user)
@@ -1384,6 +1490,9 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	u8 tid = HTT_PPDU_STATS_NON_QOS_TID;
 	u8 airtime_tid;
 	bool is_ampdu = false;
+	bool aql_set = false;
+	u32 aql_high = 0;
+	u8 aql_ac = 0;
 
 	if (!(usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_RATE)))
 		return;
@@ -1511,6 +1620,18 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	if (tx_duration)
 		ieee80211_sta_register_airtime(sta, airtime_tid, tx_duration, 0);
 
+	/*
+	 * The frames of every user of an MU PPDU are on the air for all of
+	 * it, so the limit takes the whole duration.
+	 */
+	if (tid < HTT_PPDU_STATS_NON_QOS_TID && common->fes_duration_us) {
+		aql_ac = ath11k_dp_tid_to_ac(tid);
+		aql_set = ath11k_dp_aql_ppdu(&arsta->aql[aql_ac],
+					     common->ppdu_start_tstmp_us,
+					     common->fes_duration_us,
+					     &aql_high);
+	}
+
 	ath11k_mac_sta_report_txrate(arsta);
 
 	/* PPDU stats reported for mgmt packet doesn't have valid tx bytes.
@@ -1530,6 +1651,10 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 			ath11k_debugfs_sta_add_tx_stats(arsta, peer_stats, rate_idx);
 	}
 
+	/* mac80211 frees the station once the peer has dropped it */
+	if (aql_set)
+		ieee80211_sta_set_aql_limits(sta, aql_ac, aql_high / 2, aql_high);
+
 	spin_unlock_bh(&ab->base_lock);
 	rcu_read_unlock();
 }
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index b7b9ebfacf3ec..f991b08a1ce14 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10154,6 +10154,7 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 		.sta = txq->sta,
 	};
 	struct ieee80211_hw *hw = ar->hw;
+	struct ath11k_sta_aql *aql = NULL;
 	struct dp_tx_ring *tx_ring;
 	struct hal_srng *tcl_ring;
 	struct sk_buff *skb;
@@ -10162,6 +10163,11 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 	int ret;
 	u8 ring_id;
 
+	lockdep_assert_held(&ar->txq_lock[txq->ac]);
+
+	if (txq->sta)
+		aql = &ath11k_sta_to_arsta(txq->sta)->aql[txq->ac];
+
 	ring_selector = ar->ab->hw_params.hw_ops->get_ring_selector(txq->ac);
 	ring_id = ring_selector % ar->ab->hw_params.hal_params->num_tx_rings;
 	tx_ring = &ar->ab->dp.tx_ring[ring_id];
@@ -10197,6 +10203,10 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 			break;
 		}
 
+		if (aql)
+			WRITE_ONCE(aql->charged, aql->charged +
+				   ieee80211_info_get_tx_time_est(IEEE80211_SKB_CB(skb)));
+
 		ret = ath11k_mac_tx(hw, &control, skb);
 
 		spin_unlock_bh(&tx_ring->wake_tx_lock);
-- 
2.53.0

