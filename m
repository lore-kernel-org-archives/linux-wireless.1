Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028499;
	b=J+rvogpwDLkEPWEcwuhBsXHiKepGkjIj7UwFwHatW4GsTDIJPldURR/M8vPrjnDNLoLS
	 TNAcntnRXx8ZrzM+lCenDbHOZy3orj3VoWAg4nB76VC6nRtxGJzT42URPbn7OziYOHfJ4
	 X35NMnXig4GILZG4ZKyPrzegxr9T+6K1/Vqlt9jBHDrfmqIt7JwTkRb8vf25kq/MYhANp
	 3p4jDG7sr14cwSvYokukn6KhjrXL/96l/MLjLkyX8vUlgZhKZDWaTEl4G3x9ZTtA2aLDp
	 DAStAO9jih2q7mf6XXolVUVcfOVkzQSgKIh9VKj6l73LpEQPQ8QXxReRwUyiHC4M3eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
	b=dUkD17SCwTkbJibfaFTEcCYJT4Nt/RhDfNVg3V8JcyGShuBpdFYSec9cNGoO/jYcOOb1
	 o/bomAG17KoharcqgENfynePQd0IK3f95Xznr5zCdlDoIgANUMtHT1M2gHeYdbSg7lSis
	 0H6L1eeb6VzYQYYrd7lc7GWcPptckmYu/KAStwRPK7k7jyr2FuFnQHIrMFdOQsyqM/ZQJ
	 lW91jLDuo2ylxw6XXdYtCF4TIJ0y5gY1jGFlDMXy+bmPS/GWCEAfuFZs0Bpf1FkXeyS2a
	 NHoA0xxK3BPmSBMSSMGVx5WuRtOTtdHA9ZCIcDXcxMyvGxBhqTe5gAXpjVthVXInyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=glqTUMz5;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E89F606A690
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E89F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=glqTUMz5
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c599178442fso275525966b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028497; x=1798633297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
        b=glqTUMz5xpEK8MEwFp4G9Xv8d7dqOw1nqnVEUWDUX9wzZmfoTeFQh+IXIp3kr0L3CW
         bqNbrQS11rTh1Yfr3lQAKBqcozLLBjGUP9FFx4aD0iDERZOvNspuTeMvz7WoyxOmSGug
         OKJDVJYlNqGCq9H93PWqraGpJoIVbB8ZQGB4tKkmgpctIAxDiSG/b0t1iBidOX0NvAJc
         Umx6WZNNNHWammXjUI937XrD2cHZQfuVIRd3JtADAZt1muYA6Id6GWTD5T5+xY0GJXZ5
         tcD44kZa+Z+aQ2pgYMwYLuI/RDcicPcRTRH5nkjV9OhBHf5eiXB7uh/UG9d+y99NiUg0
         Anyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028497; x=1798633297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
        b=y4fTb3uzjN8wFaScDw1qv29npJTuF3Hky8FL7Q/jmVi1ELAAuPOuNoOvRi+edva0Di
         Av1whWG0hJG4FG0nGp91cDb+tGJWEQQQT9rL1CVDERlQSn9oXSOt5pOq4R2J6EohggBA
         9wRmv5bJUqkwMTPaZtL2n2DBrUz88N0c2CjWy2cwYcCfiL9iIQs7hbY9878cwGMns4Jm
         cnGfSUQcSSAlmekzBhXus1acl7s4HGuL0bT2EbwhYV17jpCxq6JjJxHTHMDR+pPlRUaW
         6n+jK48ELNAMY/sQNaN7nleW+KrvjpzcUGVv0Rl0aWfWIRfyZadMwb6DcKgpyZEY2ZKk
         ueJA==
X-Gm-Message-State: AB4q+uGlqEnotrw0TBRRf0XEfqYybzXm1aXYMLQNi2XS99VPivfmqAul
	jiFH0v9qM1J/ghIKgKrBSsAze8Vumps7Upm3PFyI1ZfjAtnaVDz7tVAq7H7/QQPVFA==
X-Gm-Gg: AZFdTZeV+ryBJENKR42qiJk9kXEthWOMS/JEkxp1fBjb8hHWKKxHrZk78bsc1WMAJn/
	3B3ETEsbmbMek2TzV9ICIwYMv/Z3gkhQLKhoEUqDVhMPJSJhBkbCKuzgMqDSQjddbGgEQOhyVbV
	5HU28LGWwgPBFIzxoT+E5+CDsoCitN/1r23PMChFeOrJeGGp0HIWNNPz9faAi81H46NP6iVaIOZ
	4m3F/BH7Mr2AZLgeR/CtmZJUJCV8wuhUGcd+5ov88xpKk7vTlwhZ7oECxUp2GLmXdjNZilN9HFT
	LoQXhcBT2b1EpL7T83xbkLPielQVilq5L/q71iqelXWSUbNh08/BcrDE2DK39nyhKHi1WEUPhgr
	/aKZu7BE/TalF3CaiLfKjwg65I1nDsB8G+wwgmUs+7xU8c865M7cbAt39PNUlDaGyKZaigd4F/X
	GWWsV227Wuge/XZIoZAJx5BFf4JHEJSn31XVi2VhhD5iZU1EtPng/robSax0u0nv3cupE/kCd45
	TkYrBUFOQtAnZp1+Ku7951cZywE2brqnYwSbuGKovfPr0J8L9BUHTmPYO+wmstrtJ4I003iS76A
	qD1KXraFE6CuC8JFDTP6rHikC6G3ykd+bcRkimgp89TA23IJ4yQdwX6rQ3bFPWY/0uUUPARckwx
	rhx9VnJpLt1KuaNQX+H4DmSifIZWzUWRZMkn2yVXrusSQ1/DsYKV3CoWy85hks8svhsczx4sgXz
	kOryP4K6I3TdvYdXsBVnJKXR7aMJQ7o15l5pw219f/ZyY5dWOEzXXXN0AVAA90GC5dpIUZgutgm
	rbk9MmzFf7FQHYv9U7fFtZOyUWuh7BAFYMgJGOJEeIe+GYmzkGzqKu02wdZ1Sk7GsZx7d2XEmLG
	MYWzwO/yvB+6J5PXKAZGbM06Op6goifkZQ==
X-Received: by 2002:a17:907:6591:b0:c59:dc8a:c7ba with SMTP id a640c23a62f3a-c59ea94961fmr407140566b.42.1798028497388;
        Wed, 23 Dec 2026 04:21:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:36 -0800 (PST)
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
Subject: [PATCH ath-next 10/11] wifi: ath12k: give a monitor only the frames it asked for
Date: Wed, 23 Dec 2026 13:21:25 +0100
Message-ID: <af559873d80ac0f0c7088c647103ce6018224190.1798009677.git.julius@bairaktaris.de>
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
networks, for example with "iw dev mon0 set monitor none". ath12k stores
the flags for the first radio and does nothing with them, so every frame
on the channel goes to memory and to the user.

The filter of the monitor ring has separate bits for frames that are
sent to this device and for all others, by frame type. Set those of the
others from the flags on every radio, and set them again when the flags
change.

Frames for this device stay enabled in the hardware, because the
statistics of the stations come from them. Drop control frames later
instead when no monitor wants them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/dp_htt.c      | 49 +++++++++++++------
 drivers/net/wireless/ath/ath12k/mac.c         | 19 +++++--
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  7 +++
 3 files changed, 58 insertions(+), 17 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index acccc929a8697..894bc06b17c3f 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -1206,6 +1206,40 @@ int ath12k_dp_tx_htt_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 	return 0;
 }
 
+static void ath12k_dp_tx_monitor_pkt_filter(struct ath12k *ar,
+					    struct htt_rx_ring_tlv_filter *filter)
+{
+	/* The statistics of the stations need all frames sent to this device.
+	 * Those that no monitor asked for are dropped on delivery.
+	 */
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2;
+	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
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
+}
+
 int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -1232,20 +1266,7 @@ int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 		tlv_filter.enable_rx_tlv_offset = true;
 		tlv_filter.rx_tlv_offset = HTT_RX_RING_PKT_TLV_OFFSET;
 
-		tlv_filter.pkt_filter_flags0 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
-					HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+		ath12k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	} else {
 		tlv_filter = ath12k_mac_mon_status_filter_default;
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 92f54e5078dc0..6686298bf7c6b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11288,13 +11288,26 @@ void ath12k_mac_op_configure_filter(struct ieee80211_hw *hw,
 {
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
 	struct ath12k *ar;
+	int i, ret;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
-	ar = ath12k_ah_to_ar(ah, 0);
-
 	*total_flags &= SUPPORTED_FILTERS;
-	ar->filter_flags = *total_flags;
+
+	for_each_ar(ah, ar, i) {
+		if (ar->filter_flags == *total_flags)
+			continue;
+
+		WRITE_ONCE(ar->filter_flags, *total_flags);
+
+		if (!ar->monitor_started)
+			continue;
+
+		ret = ath12k_dp_tx_htt_monitor_mode_ring_config(ar, false);
+		if (ret)
+			ath12k_warn(ar->ab, "failed to set monitor filter: %d\n",
+				    ret);
+	}
 }
 EXPORT_SYMBOL(ath12k_mac_op_configure_filter);
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
index 1c4fa29626a13..bde0eaf3a5d77 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
@@ -2479,13 +2479,20 @@ ath12k_wifi7_dp_mon_rx_deliver(struct ath12k_pdev_dp *dp_pdev,
 			       struct hal_rx_mon_ppdu_info *ppduinfo,
 			       struct napi_struct *napi)
 {
+	struct ath12k *ar = ath12k_pdev_dp_to_ar(dp_pdev);
 	struct sk_buff *mon_skb, *skb_next, *header;
 	struct ieee80211_rx_status *rxs = &dp_pdev->rx_status;
+	struct ieee80211_hdr *hdr;
 
 	mon_skb = ath12k_dp_mon_rx_merg_msdus(dp_pdev, mon_mpdu, ppduinfo, rxs);
 	if (!mon_skb)
 		goto mon_deliver_fail;
 
+	hdr = (struct ieee80211_hdr *)mon_skb->data;
+	if (ieee80211_is_ctl(hdr->frame_control) &&
+	    !(READ_ONCE(ar->filter_flags) & FIF_CONTROL))
+		goto mon_deliver_fail;
+
 	header = mon_skb;
 	rxs->flag = 0;
 
-- 
2.53.0

