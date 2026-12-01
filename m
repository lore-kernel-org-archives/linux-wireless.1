Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092086;
	b=IBzebrv2vAcL3Zp4AknwuVavV4C588yw4SHaYoYSb5xA/kZmCNS9NVUSuPF7vxFk9dtL
	 bmrI2GvXnU3KlobbhWjms+oqy3OBwWpP4INGu7k3kfVtuFDfA0MEKMlZN+/eUc5vcFB9r
	 MnFrgK7Q0mJfJoJe6AsT6zmV85wx18sLiIIwmg5WGdcfwWa/WMfttxaeL8jXeUNKUNG4s
	 YrsLJqRtDPF/eykTe5YHNepgp6d5s94Kg6Sd/w4vEoBRene6K4/OUB9nsefjeCrgCrXI+
	 3zOXTRoPB77dbMx/J/iLz6Mfz9cbPggmLHzAFpzumNGezYxSDaafTyWleXLuLTS6PQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NXn9O+32cGZK04hA5FhyNyIfl20HplrhQhNkukQPaEE=;
	b=BKdS1rbWc+WqVnbzpMkxXEiBvG1ClVFGwJEkzd2XpJTC3PvkJ1hiCY4gFPWh00q3JTCV
	 WKHTRg1J+wTREdCuj/6lkal4D2Jlrfkf25qQn87qcC0cOaPMO8yk3u13yEfF46/whwQ11
	 vgVv7Ipe3IKWd154Cowh8RNp5oFaYfSYQ+6psZeLBarweH7I5DXw5kf1ZXkBJNPCZSdYb
	 NutTkF5wggJa7aIRp+gRu9K8jh13rn7SevvdFamDhCVh40/Z7XXoZrK3kh9yLhq4OdBK4
	 XW5SKHb8rQ/0hG6v5LhK+TVok4cm4rojd4+ANvuau/OWKNtMSjiia8M88Fwy9x3UiwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=am+ghLfz;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DAD606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=am+ghLfz
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so4752530c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 18:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092085; x=1796696885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXn9O+32cGZK04hA5FhyNyIfl20HplrhQhNkukQPaEE=;
        b=am+ghLfza8rWH7m5r9BRt79e5PQD4gbfnKf3qfXEK2dNqtxHA0nVGzqxaMk1e9uWAd
         Zu6+Gzik6isqHCQB/G0DU8eNrbIhA4eWUmy0FmxBnSZ62FXYOIad6xA6plNT7GIp+LyY
         h8tl0JYokAyW/Rdqd4zRQQrX5CC1ZN29lIbwrGwEZxScRfOLgdk5B74up6aVKVG4WbaW
         CSI/7xT0WoyNctXGhNFpWAwt48fB+7EA51HVeIkkujOaUDgPwWaPMcIWOTVcjWKeaiBA
         msWXwO/7vwionslD7W+eA0zRQoEAfuAhf4Zhdm0B53GMOI5nGVscOIdndkTqqYpzEHwA
         4BVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092085; x=1796696885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXn9O+32cGZK04hA5FhyNyIfl20HplrhQhNkukQPaEE=;
        b=OVNIsEUc4K7dqvbsKGfN5FAs2n9SZ5fNMnEoov5letFIwDsZt5niEOX48QfN8S0fNJ
         37ehRAsighmtWtNzgEcfSDir+Sia0J0CJdTEi7cnvTL+Q7QrldYA5fbRPVynbAK1CQ+u
         15jFcFDiS4mmTjIvptX0zcLa13mtBdBlwS1n2DRL7/o7qAphvYt5qPhcaJaXxb4zznZs
         ciH9TYaivwQoX0qiXWf2vPWtDMFC4BZJAaozEWympNK4a5mNrHf39LugZZGub/dUY8WD
         XqqnJDP2xXgXuSPFm455Ng/Gq/Yk3s2P7pdQupru5kB3OsaTjLzIwJepqdTOlDw9iXsG
         ndVQ==
X-Forwarded-Encrypted: i=1; AL+hErFT9hiSdAR47zoMFnzex0agI8UpV/4VUBpuEzGs8mXn/ogbnkqYFe7xCnRlSXa4vu4MUWxFLLGXKzNGde4TMA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8BSSWfe/EoYLzPSohJ/bNbn6BugPySl2O0eLlLZJ3hOJFTDmnJ
	hmomY3PgLoLhM8vcaijrakXnue9b00MtEvsElmsB9u9SINfRKj3OjG2C
X-Gm-Gg: AZFdTZfcRGbMe6nYk/01pBsJtOe8Rz9pKk5G+9KbULaFO6NoiUjz5jSHkB5tybILy8H
	26WRKhEtrPoxDaeIjFqRtNFGYYvBz3cDEVqlrpPgkx6FfHNuZoCYbCNV9MsrK09RVTXGKijE+TI
	Ex4XNbHqpmL8nflwVMAUO5pcJ8g6wBiNc3ZwkCAlQboFDkwGb++k2U5S+6Wz4fuqvFzi2CQtyNZ
	KLl0b0AADj8XTaYKSuNzECCu+uyiwCSxHOFzXji05bst7+pmyGIWufRq+lECCqO5BXs5FRA5RYv
	jLH8J2VtEzC+PM/DDYDduhwk3uM7IcTjkw1bF2B/E+ZUf8bj9gshazU9jNS+XzrQcfJeKlcPW0A
	HtWaC0QUpZ//g25LrbGx+HPz3FVA+4Uqyi5kNzjbTLAwE96b+UCoacYrH0kDKbTiw+/PU0BLU51
	lfmIeHT7XQ0SjLPLUimQ+mGLNrC2TimurbBI8yFmjKrwTatQCpCHQDENR/DT6WrENk0shExq2p5
	DKb7NqbC4ywd3rOnz1XRouU3ohaw+L78sXrKTQzcqm+hYOIJiRbkn8qznPMscjlDhFxW6pp85tk
	HLvVELmr129XMXC6ZPUfyS0leNNN5WbkZbnLQdUniYqHO4Y=
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr24040463c88.7.1796092085345;
        Mon, 30 Nov 2026 18:28:05 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116478427eec.24.2026.11.30.18.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:28:05 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.1.y 1/2] wifi: ath11k: fix ack signal strength calculation
Date: Mon, 30 Nov 2026 18:27:58 -0800
Message-Id: <120adc4b116530d8b23af0b6708337d08bac05c7.1795996801.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996801.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996801.git.henryzhang62@gmail.com>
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

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit 94f228ac4f5b8c22f83865e51d3346c2d44d370d upstream.

Currently, the calculation of ack signal strength is incorrect.

This is because before calculating the ack signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm. If the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Besides, the value of ack_rssi passed by firmware to ath11k should be a
signed number, so change its type to s8.

After that, "iw wlan0 station dump" show the correct ack signal strength.

Such as:
root@CDCCSTEX0799733-LIN:~# iw wlp88s0 station dump
Station 00:03:7f:12:df:df (on wlp88s0)
        inactive time:  75 ms
        rx bytes:       11599
        rx packets:     99
        tx bytes:       9029
        tx packets:     81
        tx retries:     4
        tx failed:      0
        rx drop misc:   2
        signal:         -16 dBm
        signal avg:     -24 dBm
        tx bitrate:     1560.0 MBit/s VHT-MCS 9 80MHz VHT-NSS 4
        tx duration:    9230 us
        rx bitrate:     1560.0 MBit/s VHT-MCS 9 80MHz VHT-NSS 4
        rx duration:    7201 us
        last ack signal:-23 dBm
        avg ack signal: -22 dBm

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.30
Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.7.0.1-01744-QCAHKSWPL_SILICONZ-1

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240611022550.59078-1-quic_lingbok@quicinc.com
[ Backport to 6.1.y: leave out the Copyright line change in dp_tx.h,
  as the Copyright lines of 6.1.y differ. ]
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c  | 16 ++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h  |  2 +-
 drivers/net/wireless/ath/ath11k/hal_tx.h |  4 ++--
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cd2448861..48f362736 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -353,8 +353,12 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	if (ts->acked) {
 		if (!(info->flags & IEEE80211_TX_CTL_NO_ACK)) {
 			info->flags |= IEEE80211_TX_STAT_ACK;
-			info->status.ack_signal = ATH11K_DEFAULT_NOISE_FLOOR +
-						  ts->ack_rssi;
+			info->status.ack_signal = ts->ack_rssi;
+
+			if (!test_bit(WMI_TLV_SERVICE_HW_DB2DBM_CONVERSION_SUPPORT,
+				      ab->wmi_ab.svc_map))
+				info->status.ack_signal += ATH11K_DEFAULT_NOISE_FLOOR;
+
 			info->status.flags |=
 				IEEE80211_TX_STATUS_ACK_SIGNAL_VALID;
 		} else {
@@ -584,8 +588,12 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	if (ts->status == HAL_WBM_TQM_REL_REASON_FRAME_ACKED &&
 	    !(info->flags & IEEE80211_TX_CTL_NO_ACK)) {
 		info->flags |= IEEE80211_TX_STAT_ACK;
-		info->status.ack_signal = ATH11K_DEFAULT_NOISE_FLOOR +
-					  ts->ack_rssi;
+		info->status.ack_signal = ts->ack_rssi;
+
+		if (!test_bit(WMI_TLV_SERVICE_HW_DB2DBM_CONVERSION_SUPPORT,
+			      ab->wmi_ab.svc_map))
+			info->status.ack_signal += ATH11K_DEFAULT_NOISE_FLOOR;
+
 		info->status.flags |= IEEE80211_TX_STATUS_ACK_SIGNAL_VALID;
 	}
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 68a21ea9b..38ec89a81 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -12,7 +12,7 @@
 struct ath11k_dp_htt_wbm_tx_status {
 	u32 msdu_id;
 	bool acked;
-	int ack_rssi;
+	s8 ack_rssi;
 	u16 peer_id;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/hal_tx.h b/drivers/net/wireless/ath/ath11k/hal_tx.h
index c5e88364a..46d17abd8 100644
--- a/drivers/net/wireless/ath/ath11k/hal_tx.h
+++ b/drivers/net/wireless/ath/ath11k/hal_tx.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause-Clear */
 /*
  * Copyright (c) 2018-2019 The Linux Foundation. All rights reserved.
- * Copyright (c) 2022 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2022, 2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
 #ifndef ATH11K_HAL_TX_H
@@ -54,7 +54,7 @@ struct hal_tx_info {
 struct hal_tx_status {
 	enum hal_wbm_rel_src_module buf_rel_source;
 	enum hal_wbm_tqm_rel_reason status;
-	u8 ack_rssi;
+	s8 ack_rssi;
 	u32 flags; /* %HAL_TX_STATUS_FLAGS_ */
 	u32 ppdu_id;
 	u8 try_cnt;
-- 
2.34.1

