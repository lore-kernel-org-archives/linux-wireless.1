Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028498;
	b=ofCysDFKz2Kuq7T1kyNM/ka+QeVnZ9FMnh0W48q3hYLud/m50yHJXrGEqBKGe9eeDebY
	 R42NGlLg/ZwFXQduzl8vINjN1mruqOgzk4KFOxJBxoCGGkCmaC6kTWhPBH0W2pPoDs0dF
	 wk4KeTmvZqaQr6cH4HtyhvK7h1lFROseZxpJiXagm/hZE12D6JBmZDsdi9PggP1sbhUx9
	 clFYfJfKq4YiIFw+g5w3UsoFfHI2QB2NeHrUUu03/YAXttTFMxrLlBDBr9/sJtuJaRfSw
	 au7AjNV8ZUYNCOnYYDo3S5jlgYh8XDa3FPTEoz0RAEngzWDbF3CligdJi8WFZKN6xQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
	b=ANJOOJHZg427EkIFVhThqU9SQ/Hui9hzb8AxAHgCOFAKonVQWEqCSKqQ8EToko41aTZ8
	 gVAQ4MIrxOO3QKztCpu0E5zUyRT57Mq0C8ayfsWkeKsuoqHQL54wOVhtDdfw5vn+hTv7y
	 uTETUuMvmwpHeMyfrdq5MNYdy2D7ZR+nCJ/BObdqIi+f0tLW94QlogCMZapyf70u/dFmJ
	 uAp0nmmXAnDTukUQz6TYd4/wcuHRmsHlaENqMRFGBLZ/h216FGpaVZXjnXMAEZf/TLLvW
	 mDgOxxcM9JDJgDK75paJGRwkSQL9kn0dYJ1hk86qGYNdi//DgjBqUGI90uiGurSjw6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PvUNNWQK;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8FB60A5BEB
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8FB60A5BEB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PvUNNWQK
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59a1620ef2so296832166b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028496; x=1798633296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
        b=PvUNNWQK70eXlBcMYanQrVpB/jfQKU9GV1orpqrkq7H2cLgxlGtcxlqpdi1nEcpm14
         3lH7lZu+2N2dZ803D6XNhkvc0G24hbg+cs/QqcX2eIJdiLI40axrgNFvLvMr3d3axbwe
         TjXECAldmcBaLr4tpFjOCs/OgiIFcEB3MR9h7DgKvxVUAVdA9Ipsvs3cPyry8ID8uICl
         sSt69yASI2F1XyIpMcEguehBJNC9hr+nXD9h6tPBQcG4BOvLOQDMNecH3oG0eKxO29hr
         DC3MfrisT7u4I7Em7dx9Ck1cgAMJdlwrWuwX1G4VfcBpa+OQomqDc8YIBXpROq/V3rTy
         DuiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028496; x=1798633296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
        b=MQq1G2RMvJldYtZ0o4Pg7BKFzMvsx8KRVTUEunALBbLoX0cItGYQI77EfQU4aF0Sv1
         eiDoFo68wclSrdy3dZ08F9i3RINHLME4OzrGHagv4yLJjATTLmy2WXbSxAWZrdNwUdMP
         /tzSPHI7sSNYMzD3bzpOzrLYbmFi+zjzJmIv+3MVpXAf6j0VP/gVuWdMZbng7xBmMsSw
         lom6TqVBR0MKmL88+Gzx2KG9//JjbrsYgB9TYmLwwfSOEg1RrefRYkEVSCGL3zvC+yyq
         PZmWCKG51uy6/K5f5urutUpR2qoCH/4XodDKHN/BeRUB0FUiGgL/CTSFg0fipUrcH/uv
         9Csg==
X-Gm-Message-State: AB4q+uFgYvayfuP9KYJiDUpPvmF9dCH0+32485rlu4qI1vSqKUbPsulQ
	y7DrYxlMK+J+40ZW+7qVNC3pFo8e8KVG+7FPfvtYUSJk7DNfk4ObTBPBXycKQfkoFQ==
X-Gm-Gg: AZFdTZfs4EgssBpW7fROdp2ghXhDAmeHldAPKX3AHYdcBtGxF3/OWKYiN4YiPLqM9zD
	Ofp+bjG9GnN3TNw9DjIcnWkcYIkah1dOjRJbXBVOynTuC7jXE/5kVR07IH6OhEkbFG17XYiljVh
	qDaw9TOtZoKEw3Cs3InWDv9+swn9TTOI6y2nXrbIfQd3gmEye8vZlgsOxhyRvQ9rM4ptPoeCcBF
	iKCXzgODuu+2nkvnSARpNit6J+arIeTXtTLQE6U3Qm5fKNe3goG5lWnRmbpKb/3yEx93MPtlClz
	MCHHcJN4onMZfMS/OjNAuNwOE2egLZUKOFpMAh+zYgLShcUkr+7ppVAEeR+wGVCtW9eFsNMbtoF
	HMJ8V1feccVhKhYUsthuHfKhxjk234lkqfFadJvhh0C0KnNfsCvZezlVLXmn2AKDA0fM1WuIB+Y
	rPUe0w9/vNRSjZ5MxSaYhZL/pd7UESwCX+2ydFg3qUfVu6L08dQa5/8QDU+j1z+aeAeOyH0NVlX
	ABVZkZMkPCy3FhJkgHwsL7j/4Tpi8gVX1U9rcKnn65i5cUvtazzUnzewNB4nXOUf0+qL24IUxqH
	Xtj7BxroRE/61pSAxR2KAJ+scvqtabrITc6cldF1+kU9v6P5/7+7x/GG0uy81YxpZzpWszZ850h
	EZNvo4+yYC5pyHfHfBo0gM7jtfZfEYm43M/RSGsJwnzwDZOohB0SBx9ljcXXhfSbmDWZAY02gU+
	RZxXB8uSbF1b6nE5+39xJ5egnc2ktfz/78bsOqiFv1nHsnOkbyPrrrtVGTGTa44FETGvFn3eHsu
	uSxjZOObhKBew/gHii8wlUJKJCGnTx0OiNT7L7+HkMKjCcitrjMDrufAum2TJh35X2/dLjRaiq8
	Ylv3PO9m8kVF2wouYuxnmKT0XR9rsDpHOdEwi3GaA0RuRfNxF08IkdQ=
X-Received: by 2002:a17:907:3d0d:b0:c55:8b99:e616 with SMTP id a640c23a62f3a-c59ea80f10cmr359039466b.37.1798028496369;
        Wed, 23 Dec 2026 04:21:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 09/11] wifi: ath11k: give a monitor only the frames it asked for
Date: Wed, 23 Dec 2026 13:21:24 +0100
Message-ID: <b13ade29e60ad35e73d83ece8201fd3cb1ea2bf7.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

A monitor interface can leave out control frames and the frames of other
networks, for example with "iw dev mon0 set monitor none". ath11k takes
note of the flags and does nothing with them. The hardware copies every
frame on the channel to memory, the CPU processes it, and the user gets
it. On a busy channel most of that is acknowledgments and the traffic
of the neighbours.

The filter of the monitor rings has separate bits for frames that are
sent to this device and for all others, by frame type. Set those of the
others from the flags, and set them again when the flags change.

Frames for this device stay enabled in the hardware. The signal
strength of a station that only receives comes from its block acks.
Drop control frames later instead when no monitor wants them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 +++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 64 ++++++++++++++++++-------
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++-
 4 files changed, 65 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..4211b6272fadf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5091,6 +5091,7 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct sk_buff *mon_skb, *skb_next, *header;
 	struct ieee80211_rx_status *rxs = &dp->rx_status;
+	struct ieee80211_hdr *hdr;
 	bool fcs_err = false;
 
 	mon_skb = ath11k_dp_rx_mon_merg_msdus(ar, mac_id, head_msdu,
@@ -5099,6 +5100,11 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 	if (!mon_skb)
 		goto mon_deliver_fail;
 
+	hdr = (struct ieee80211_hdr *)mon_skb->data;
+	if (ieee80211_is_ctl(hdr->frame_control) &&
+	    !(READ_ONCE(ar->filter_flags) & FIF_CONTROL))
+		goto mon_deliver_fail;
+
 	header = mon_skb;
 
 	rxs->flag = 0;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index c82168c9597bf..13e4c117db680 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1184,18 +1184,38 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 	return 0;
 }
 
-static void ath11k_dp_tx_monitor_pkt_filter(struct htt_rx_ring_tlv_filter *filter)
+static void ath11k_dp_tx_monitor_pkt_filter(struct ath11k *ar,
+					    struct htt_rx_ring_tlv_filter *filter)
 {
-	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
-				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
-	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
-				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
-	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
-				    HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+	/* The statistics of the stations need all frames sent to this device.
+	 * Those that no monitor asked for are dropped on delivery.
+	 */
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2;
 	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
-				    HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
-				    HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
-				    HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+				    HTT_RX_MON_FP_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_BCN_PRBRESP_PROMISC)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_BEACON |
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_RESP;
+
+	if (ar->filter_flags & FIF_PROBE_REQ)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_REQ;
+
+	if (!(ar->filter_flags & FIF_OTHER_BSS))
+		return;
+
+	filter->pkt_filter_flags0 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags3 |= HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_CONTROL) {
+		filter->pkt_filter_flags2 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+		filter->pkt_filter_flags3 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG3;
+	}
 }
 
 /* The status ring serves the statistics of the stations, the packet log and
@@ -1231,7 +1251,7 @@ int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
 				HTT_RX_FILTER_TLV_FLAGS_ATTENTION;
 
 		if (monitor)
-			ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+			ath11k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	}
 
 	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
@@ -1254,25 +1274,35 @@ int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
 
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 {
-	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct ath11k_base *ab = ar->ab;
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	int ret = 0, ring_id = 0, i;
+	int ret;
 
 	if (ab->hw_params.full_monitor_mode) {
-		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab,
-							 dp->mac_id, !reset);
+		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab, ar->dp.mac_id,
+							 !reset);
 		if (ret < 0) {
 			ath11k_err(ab, "failed to setup full monitor %d\n", ret);
 			return ret;
 		}
 	}
 
+	return ath11k_dp_tx_htt_monitor_filter_config(ar, reset);
+}
+
+int ath11k_dp_tx_htt_monitor_filter_config(struct ath11k *ar, bool reset)
+{
+	struct ath11k_pdev_dp *dp = &ar->dp;
+	struct ath11k_base *ab = ar->ab;
+	struct htt_rx_ring_tlv_filter tlv_filter = {};
+	int ret = 0, ring_id = 0, i;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
 	ring_id = dp->rxdma_mon_buf_ring.refill_buf_ring.ring_id;
 
 	if (!reset) {
 		tlv_filter.rx_filter = HTT_RX_MON_FILTER_TLV_FLAGS_MON_BUF_RING;
-		ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+		ath11k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	}
 
 	if (ab->hw_params.rxdma1_enable) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 8f0732472e3a5..332f2451da288 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -34,6 +34,7 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
 				   u64 cookie);
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset);
+int ath11k_dp_tx_htt_monitor_filter_config(struct ath11k *ar, bool reset);
 int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable);
 
 int ath11k_dp_tx_htt_rx_filter_setup(struct ath11k_base *ab, u32 ring_id,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 77d4c62dc10b1..22d17114d4c7e 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7420,11 +7420,21 @@ static void ath11k_mac_op_configure_filter(struct ieee80211_hw *hw,
 					   u64 multicast)
 {
 	struct ath11k *ar = hw->priv;
+	bool changed;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 
 	*total_flags &= SUPPORTED_FILTERS;
-	ar->filter_flags = *total_flags;
+	changed = ar->filter_flags != *total_flags;
+	WRITE_ONCE(ar->filter_flags, *total_flags);
+
+	if (changed && test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags)) {
+		ret = ath11k_dp_tx_htt_monitor_filter_config(ar, false);
+		if (ret)
+			ath11k_warn(ar->ab, "failed to set monitor filter: %d\n",
+				    ret);
+	}
 
 	mutex_unlock(&ar->conf_mutex);
 }
-- 
2.53.0

