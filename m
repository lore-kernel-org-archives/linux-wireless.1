Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963348;
	b=Vgfr+fx3U5jYoIzFlDzNknwdcMqDsP/UMwdh0v3HJ0cF/67PMVpznbCVwK2aMmKg2lqI
	 H8j4RXWtoTyJfBW8GC8E+gxPDqrGZ1Oz0lX/EHZzV6Q6Ys0Sor86lCn2HBRPKu1VxCjOu
	 SeetpjuxLXqP2l5e732WXf1229WgBgV3rMhxcbmu6P7TYIcswbxjQbTQgSux9HD6tp1Mg
	 7gkaC51KnZEfaD1ZRXzeAdMd9MWc3RG8dCM/JNzE+Y2WxnNBsq97VDqeROJDNKWwoyL//
	 lHzCTb1UH8/mMTVD+zIrBW4bE+IQJmOQpZ8mtBnylufCUHp4/VK4OfpX92p/B0773WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
	b=W8o/LwogSXOhlMvXPMevCRnPMtS6x+0LSa7OYG2qYJpZFFGVkvvlxVap3VoM6OXCTEpB
	 CTiTdmtGH52ABGhpeEUQamPJPECMHbjmqAhqNcZtujedwc/h54zv3eGm6NUEqCCqtPBHE
	 UC/GxACGO2hTlmOfrR5H3PLfJOkgRdqVCKQE+jUN3CW4uKKZyrj6ELrWkLkMCrSscegPX
	 FxB3Ei5oBo5/SJzhWWjXaiaSEtDvK2LQKJp5gFumfxShA8Z42b/XekR7qHwreG1ZFDt24
	 aOgBH5S6BE2qzvfDvWA51/Ty1wwDQSgWMDcy/63VWahTiStUtA/qRUxRbo2bls9BTfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="U/N/XrEN";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51B0606A336
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 14:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51B0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U/N/XrEN
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5188e17487so601080766b.2
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 06:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963346; x=1796568146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
        b=U/N/XrENXzxymbXdQDPFGwiy3Ibnews8hesQfD4EFjkUckj2OTPnW9gUB+Gs/P2Obg
         5CkhrXERVhIvo8jzkZ/9d6R3cqwLnuNmdzBGG6Qnxo/wumf2as+ta0twjeUx/LxTUbq4
         OjMv2r5ynrzkVEBVLIy+TAznduYQjxPy372J0tiNdno/SSWTJrzRwoqb0QZDn4cVw/7S
         3F0Cw9Lwkl/3sDZba3NdWdjgMxzgC+gHGpNyPhlAQmDz5Xet8D5K6bk021Aj9lKmPwMB
         42dHupNLqsmBCrudU007LvxmVbUuJcEtPR0fELcpko4xiRaI/pLzqG4CVsalWmZGyvew
         xUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963346; x=1796568146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EeBfHLm6+XB0U6YAgPYjdpRv74gX3P7C4iCv4xrTO/0=;
        b=u1cq0h/OhTSQ9JYAbYT4EoI9R9/p52nBTnaNNLRHhXVr0CyKbOq+YceuE3PVr3I+5k
         V5Vr/nmUJpf+8nreZiO/mc9ivFrYKLClYV0ahRDLF4BI3QcmUHSb8IFQY0uzPWl5cpSI
         nfgm1LxpwWpRpRHwXQ9q+22+kKRuRR5fvPMltdYdx9e5qIkyuH+ZRR8Cu1GHU+kGVxpM
         5dKJARw9Y3HV68yklQPVahaIf7A+tXHvDcGxjvWtQ2BE0W3dzNZuM5YQ63K1aGpKAn6C
         wpcnHa/XZomRVOE3Mf0ZBNfm0im7gCUrMj1Qz6bSx5Uvr8sMNMUC5+LEmuKTwzMPXa/p
         /TqQ==
X-Gm-Message-State: APuU4Z8n2kTgd36zSzWUZnX5agG3AfRGpZ1ZglUYbUdreTL5sk3VZAyp
	8TcUxJUVDelMIufyYSz1OG54RXFB7AdHgbCe7SRVLPRUcob3Vj6Zw4N7AKsUFHQWRA==
X-Gm-Gg: AZFdTZcQHBE3hOuXQuGURrTOfK+egjbGRkdFWxGRclWgmXwGZiD5XocltxDlURa4OXX
	NZh24x3EiYD4W/edfjvhJUIptZExVWJw4+v78JGGAjpW4xMHkULox0llpnNdKA4fP1b7OrnHgoq
	9NoA5Ji404bVheMu5js32GEirJ4bEd0qsIDbopMQouIa1/oGyP7BLHBD+93VpKcH4QIR7dxkbXQ
	EqfgxWXMP3ioz4p0ygtL/a/Lumd1ui4FzkyVRncKBnGKRIAdf55+1LK2PP3Noq9ffDBj8bsKWFV
	IOL4nibYX5EXM0D8UIQlW2P3XbuiM5Fn5CYnEJbxYbeyfbcV3cb93MZJvtCOfz3wprgN0InptrI
	I+PD0pUhRTlTpPMcuZYnBGzHYg9GSrzo8bJbsyjf6d+s39BvpDzbbVWF3l4eWRv/DAO3wZ4iKg3
	8kfQhB/61iMYHpz4d8ev2own2Wsy5ZadDdPn1pJkYn3CcJlCfZqb8TfLvU9DevVuMENA4dqiiW+
	GyLqyNDPotCgg0YOfj+0Jb6O2o6ZDGqNK1pTd6/Fvd6eS8pqziAJ5xoUQLvKxLSjnzVT5bd0jqZ
	AKAqVvIg1f0jiYiXxhGVfEXqNEWUWfSRxM3QtJAIRMqH565znhdZQl2dZyjpAAT4VJOOf4/PqOz
	gLkz3Ug8XVGrOxUdOVOugm1Ux9kmUoOp0QKngWsPuaZ9FoXTaI+IkyHCcA0plvb6kUUjcOQf/GX
	bLCcVpUidtPHyDsZ5SFgu1Ml34qvBYQeZfT99n9nVHqZfRWD0WLdyVzngg5Fy4wxlVWc/ZvNvu7
	CTl8RhGNSEG6HYSrJHeCB4vpnPYx3vziipmMjeEEcaOVE2tXBywppakUzr3YL7hho01Ctfp/xiX
	iOrK4Mt6Jy1k
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr1724848766b.27.1795963346013;
        Sun, 29 Nov 2026 06:42:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:25 -0800 (PST)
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
Subject: [PATCH ath-next 2/3] wifi: ath11k: keep a lone low-rate PPDU from the rate given to mac80211
Date: Sun, 29 Nov 2026 15:42:18 +0100
Message-ID: <20261129144219.1443259-3-julius@bairaktaris.de>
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

mac80211 estimates the airtime of each frame it dequeues from the rate
of the station's last TX status, and AQL charges the station that
estimate. ath11k reports the rate of the station's last PPDU, so one
PPDU sent at a basic rate makes every frame dequeued until the next
PPDU statistics cost tens of times its airtime, and AQL holds the
station back for that time. On an IPQ8074 AP, 0.14 % of the data PPDUs
to a station receiving 89 Mbit/s went out at 6 Mbit/s, about 11 a
second.

Keep a running average of the station's PPDU rates, and do not report
a rate more than four times below it unless eight PPDUs in a row have
one, so that a real drop of the rate still reaches mac80211 after eight
PPDUs. The station's statistics still show the rate of each PPDU.


Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  5 ++++
 drivers/net/wireless/ath/ath11k/dp_rx.c |  2 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c   | 37 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/mac.h   |  2 ++
 5 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index d28e0c043f5ed..16bea4c4d9bc9 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -533,6 +533,8 @@ struct ath11k_per_ppdu_tx_stats {
 };
 
 DECLARE_EWMA(avg_rssi, 10, 8)
+/* a bitrate in 100 kbit/s, over about the last 16 PPDUs */
+DECLARE_EWMA(txrate, 4, 16)
 
 struct ath11k_per_peer_cfr_capture {
 	enum ath11k_cfr_capture_method cfr_method;
@@ -555,7 +557,10 @@ struct ath11k_sta {
 	struct work_struct set_4addr_wk;
 	struct rate_info txrate;
 	u32 peer_nss;
+	/* the rate given to mac80211, ath11k_mac_sta_report_txrate() */
 	struct rate_info last_txrate;
+	struct ewma_txrate txrate_avg;
+	u8 txrate_low;
 	u64 rx_duration;
 	u64 tx_duration;
 	u8 rssi_comb;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 1e4080caaa80d..2c80bd8066fed 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1511,7 +1511,7 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	if (tx_duration)
 		ieee80211_sta_register_airtime(sta, airtime_tid, tx_duration, 0);
 
-	memcpy(&arsta->last_txrate, &arsta->txrate, sizeof(struct rate_info));
+	ath11k_mac_sta_report_txrate(arsta);
 
 	/* PPDU stats reported for mgmt packet doesn't have valid tx bytes.
 	 * So skip peer stats update for mgmt packets.
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index fc3e3cb8f8b29..db1ece088bbe4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -692,7 +692,7 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 	 * mac80211, which estimates airtime from it.
 	 */
 	if (ab->hw_params.single_pdev_only)
-		arsta->last_txrate = arsta->txrate;
+		ath11k_mac_sta_report_txrate(arsta);
 
 	if (ath11k_debugfs_is_extd_tx_stats_enabled(ar))
 		ath11k_debugfs_sta_add_tx_stats(arsta, peer_stats, rate_idx);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e82efca9ac8d7..b7b9ebfacf3ec 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6637,6 +6637,43 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+/* A PPDU rate this many times below the average is an outlier, and this many
+ * outliers in a row are the station's rate.
+ */
+#define ATH11K_TXRATE_OUTLIER_DIV	4
+#define ATH11K_TXRATE_OUTLIER_RUN	8
+
+/**
+ * ath11k_mac_sta_report_txrate() - set the rate given to mac80211
+ * @arsta: the station, with the rate of its last PPDU in txrate
+ *
+ * mac80211 estimates the airtime of each frame it hands to the driver from
+ * the rate of the last TX status, and AQL charges the station that
+ * estimate. A single PPDU sent at a rate far below the station's usual
+ * one, a basic rate for example, would multiply the charge of every frame
+ * dequeued until the next PPDU is reported. Keep such a rate from the
+ * reported one, unless ATH11K_TXRATE_OUTLIER_RUN PPDUs in a row have it.
+ *
+ * Context: holds ab->base_lock.
+ */
+void ath11k_mac_sta_report_txrate(struct ath11k_sta *arsta)
+{
+	unsigned long avg = ewma_txrate_read(&arsta->txrate_avg);
+	u32 rate = cfg80211_calculate_bitrate(&arsta->txrate);
+
+	if (!rate)
+		return;
+
+	ewma_txrate_add(&arsta->txrate_avg, rate);
+
+	if ((unsigned long)rate * ATH11K_TXRATE_OUTLIER_DIV < avg &&
+	    ++arsta->txrate_low < ATH11K_TXRATE_OUTLIER_RUN)
+		return;
+
+	arsta->txrate_low = 0;
+	arsta->last_txrate = arsta->txrate;
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index b78a357b5472e..4e9fd2efca308 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -13,6 +13,7 @@
 
 struct ath11k;
 struct ath11k_base;
+struct ath11k_sta;
 
 struct ath11k_generic_iter {
 	struct ath11k *ar;
@@ -161,6 +162,7 @@ struct ath11k *ath11k_mac_get_ar_by_vdev_id(struct ath11k_base *ab, u32 vdev_id)
 struct ath11k *ath11k_mac_get_ar_by_pdev_id(struct ath11k_base *ab, u32 pdev_id);
 
 void ath11k_mac_drain_tx(struct ath11k *ar);
+void ath11k_mac_sta_report_txrate(struct ath11k_sta *arsta);
 void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac);
 void ath11k_mac_peer_cleanup_all(struct ath11k *ar);
 void ath11k_mac_tx_mgmt_pending_free(struct ath11k *ar);
-- 
2.53.0

