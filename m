Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592888;
	b=WiCg+YWPR+VWQ+pIp8GshHfNo+RL06/ccH6g3YIAhea5Wwialqs23ZopfqJJEKZ00O40
	 zDA8NoJ6ELTjrMyrrbVmYr98vqdtE3913aTp8A6a6bQSNeOr+/XRJvR6EIvbJIaIoy+ho
	 29QvhlfnXrXrO+LO/JfHjCWAnIRzja/suWBUcY8wOvVPvAT27Nq+EpWaJeY3BXGDnUVBq
	 9R4QJXsK8WtXEPNawQGBmvr/IwX5nKkAIy/pCHswn/qvaL83zBGNHvzUQeLPMC43Ws6r7
	 v+ZbePvZJ04w1XRPXJgTft8iXae6cM8QinOyWyxI3QCwpVso7RjhNGcIDUom9jPcBGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G6r9MGqC41gculoMB2ULUaTUD7XHcNoJToHi9lNIL7g=;
	b=kESudIFz8xP+Eq6VSmswj1BH5HannIiQdyh/+Pk+sa448TRpeQkMlCoxxORzYzZ2sC9w
	 XzE7H9mobZr7iMP0/6tyFCjFDt4MWExgEVwxM82HY4pmuYmHLJEw119TEThxd68zckMu/
	 AIMsqW9vzJ49w7KoQ9ozeo9kBPOEGGbi7Ka3SJt6LYNA8InLzwXkAXozC1/2FzgzlmiPT
	 THfcyC/WSYtNOwBIChk3AojJ5mZFZv3pX9xnH5jNjY2lXs59afonKnByF+UlB+QFXW8+4
	 EnIKQFQ0uBORJ3AFFV310DFpHNlxZgGpECDk8Rk0BhASkHdVtY3Ybz81deRaTFYeZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PsGf0m26;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1074760A260D
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 21:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1074760A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PsGf0m26
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so3477985a12.2
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 13:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592886; x=1797197686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6r9MGqC41gculoMB2ULUaTUD7XHcNoJToHi9lNIL7g=;
        b=PsGf0m26yfbJU3ezRZ46GP/a0V5SYTA7bkIMcObcVa0rEmxee0uTtPRtLZDLNtw+oY
         nYsbQH5DWBnhZhyFfaemQhnFtRFQTnkCs09xEcUNkLLSyWubOJCXyi3feLp9SilR+RNF
         /p9ZFT/c74DYNSST1CXxpoZ3By1koGUZ8ETw1DdABYIrLN27Fl1c7P29w6HzahHdYswt
         0whPDslfPc++xAbgwzqL1CqVCJECbtcYmz3dEmYQOo/eNBj72QsSpsuD1K/9R++1AQIA
         l06etln/9ioYt9ucHdUZOJLsWLD1xg51pZGYQpcxDL15H5+8rGewfHLjj7hK3vEylUWR
         HvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592886; x=1797197686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6r9MGqC41gculoMB2ULUaTUD7XHcNoJToHi9lNIL7g=;
        b=i2M20CRDshzWNYj6pOpICvWuyW3UBdyhX3E3+p0Q1sB8pC8QYCtfXLonu1UU7o9IRV
         M/kFr/5ZNDWay5QjNTV9ZhJ4hJCmiwqLejGcLvlF7TWF+/4c168p4AIgWXfvgHwCgbCT
         cq1pHMzpHKAH2mnyW6oULUdqy11OC4ghTri8w4g+WFo2yPgaNhU9vPqM66vDfYSJBVIN
         ymUSqDHfJ5X/24sHUkykvvb+cbpl3GJ3522pPkVIEFWVxp/vDENMjnRs59cOiqIgW2zw
         tBDKn5VKxRvurJaAVRyPcSl4fhF3Nb7mNjqqB+Q5cMIm/EKhG2xbepeNAr+nCY0Oa+cy
         zm4Q==
X-Gm-Message-State: AB4q+uF9lnby5d2o1N4YsMQOiTX0mWtzGAwb+/BHHb0PL6QZBOyaeLym
	2c8025lvxdEII72DJBhLOwd8jPexJ7j4gzMnhfXDyCOGSxsdyoYkn+MFcboCoWvzlg==
X-Gm-Gg: AZFdTZeibxvUfsPrLBVzo2Mmf09Y0GFzEGB+yKC/k9qz9BzpP/bPzn/kNoFodSL42a2
	XkGHgp99XsVmo6miWkFr/oYoHoizrXL3KTk/Ga/08oGv2cBGcXjjL4NP2R9SVSdy3bfi14+2rIE
	4EoSbeO2Jm8G3OcVh2iGAzPeoNqOw5iIFMcryQZ+ixVZscQPNxH+oq+c7iqgA1B/XHWzU05QT3m
	Bx3NdrhePRKVNazCnveivzEat51XL39MMV7FWu0BHnqe7lnIe5NGRs2wB86Gi7WhA7PJoNLx38w
	uChrjzUCxhcaINyq69he365OnZdlD7It1ZpSmE57z3YssjT4ZmqRvihWIFp1NKhOC49v+IkCam+
	pCEhwNAiOWzAhDAoIZTzZoSgzLibk3Rw7SaCqIDln8dBzYrCJFAhy6PYWkB4tkwfw2ngeWWbu3p
	oO5qtei855/AamhPcoEmOJZeaqmSmJ6bE4gJ5M/J3zl331xmRuZ2aAtSvPlCY/E9lGaIksFRugV
	OojI0fRcygxwLH9atFpm3rUdku6K/ffp1d2LiAdHTqEdhczb450gLDjkU6OYoHf5nnN20/GpyZs
	HIsySVhvbtfhGULcRp0zT+9eb87egH38hoYSoWWJ22r40Q16NqJOdeFgneMa281fZGXEq3MeGUs
	uRW6Bxsdi+Y6vTiOpQy6n5DrSeuDxkUWuzDoaMgarVizzpm50I29PoDR0wBoVOtXOAsK/prwEyJ
	dc0mNzOYHvOmBHgysaagiZA6jfjitX1UJPjIVAndzNfT2pYqH9O/U8aLQIQPU+wpEVsRj3/qabC
	rNxOavtpx+svJw4p9LbtX9Mo+p8vnAacqiKGGgfhk+ZbxZMj7gKL1WMdEPpmcUO/RJKQmyW7xul
	OP3Yjb9UbHWeN790z4w0Xb4ZDZfdqTMIRKICbAT6VZ4=
X-Received: by 2002:a05:6402:1955:b0:6b5:875a:c2a0 with SMTP id 4fb4d7f45d1cf-6bcc1c13dd3mr4475033a12.24.1796592886341;
        Sun, 06 Dec 2026 13:34:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 8/8] wifi: ath12k: pass the TID of a received 802.3 frame to mac80211
Date: Sun,  6 Dec 2026 22:34:33 +0100
Message-ID: <20261206213433.2093409-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

ath12k_dp_rx_deliver_msdu() delivers frames with Ethernet decap as
RX_FLAG_8023, and mac80211 counted all of them on TID 0. Pass the TID
from the rx descriptor data of the MSDU, or IEEE80211_NUM_TIDS when the
MPDU has no QoS control. The TID field has 4 bits, so add the QoS
control valid bit of MPDU_START to struct hal_rx_desc_data.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- Take the TID from rx_info instead of rxcb->tid, which
  *rx_status = *status overwrote before v1 read it. Found by the
  hosted Sashiko review of v1.
- Pass IEEE80211_NUM_TIDS for a frame without QoS control. Found by an
  LLM review (Claude).

 drivers/net/wireless/ath/ath12k/dp_rx.c             | 2 ++
 drivers/net/wireless/ath/ath12k/hal.h               | 1 +
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 8 ++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 9 +++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 9 +++++++++
 5 files changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d5..cfa539df09d2c 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1409,6 +1409,8 @@ void ath12k_dp_rx_deliver_msdu(struct ath12k_pdev_dp *dp_pdev, struct napi_struc
 
 	rx_status = IEEE80211_SKB_RXCB(msdu);
 	*rx_status = *status;
+	rx_status->tid = rx_info->qos_ctrl_valid ? rx_info->tid :
+						    IEEE80211_NUM_TIDS;
 
 	/* TODO: trace rx packet */
 
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 343e1636b4cc8..0c61a08f4374e 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -739,6 +739,7 @@ struct hal_rx_desc_data {
 	    is_mcbc:1,
 	    seq_ctl_valid:1,
 	    fc_valid:1,
+	    qos_ctrl_valid:1,
 	    is_to_ds:1,
 	    is_from_ds:1;
 	u16 msdu_len;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..3f0dfeedcb31d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -260,6 +260,12 @@ static bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(struct hal_rx_desc *des
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(struct hal_rx_desc *desc)
 {
 	return le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
@@ -403,6 +409,8 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->seq_ctl_valid =
 				ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcc2072(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_qcc2072(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_qcc2072(ldesc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..060e5ea1f7fdf 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -722,6 +722,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcn9274_compact.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1024,6 +1031,8 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcn9274(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(rx_desc);
 	rx_desc_data->is_from_ds = ath12k_wifi7_hal_rx_h_from_ds_qcn9274(ldesc);
 	rx_desc_data->is_to_ds = ath12k_wifi7_hal_rx_h_to_ds_qcn9274(ldesc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(rx_desc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..3751bf8589bac 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -340,6 +340,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.wcn7850.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(struct hal_rx_desc *desc)
 {
@@ -620,6 +627,8 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_wcn7850(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_wcn7850(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_wcn7850(ldesc);
-- 
2.53.0

