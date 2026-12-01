Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092049;
	b=KsUrAUnb6NBClOerQvoKb4Yp6rra+y4TFRMZQNOEVuOMSCwuVK12V+QmZEG2uDaAgvgx
	 84wKOYu+j6d/xilIeZqeEhhqlCW5AAvQ5qkQ2BFPONrr0NPrn0fgFlYN6j9vbxx0hn2O7
	 NdRIITsHX88QWSbQjyEthflXYHpzSt03jYUWcQ6jaf9MTZzOa9SClA/Pg8KQMWyO7JU2r
	 h2AwogOZUPelPXwrEJZtE+GjltXPixtqzdORYhGm7/iJmzcL+EMVFgUwOvwFk8yBkDOUG
	 K4phs+h+8cPGn/eM4J3SWWHgmNnAErnoz1fhjyuUcwHeISoyDl3jKbutuT1C3grmhWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
	b=HkZf4QOfDoFpYU+g2cnxmmPQdC4u/Z5FvfxvFNN8NtDaBWE1o+mLf6eYywMoh3BfPeqv
	 pXP9jirQ7W8No+/vxMUxaYX3YtZHhrmYvSRSQgvoyvYDNqPYxP4n42i0ZbLN9IlfQ/3/0
	 GhT0zna4wAwZLFZKGC9V5L4nMV3dXFiUgJefZY9LyYNQEltvwneWY6Wc8L9V5VrXoaglb
	 OANt4vMttqcjXmxWn5wJvkEeABISSuFz/Py+l/fUur8dzWbbYkyBQgnWKpTYGLvUnXDRm
	 z4PkLm12WIta3ClIz40LiIDzUXf678yY1jj1nDuRp3X73rUyO7RGoLtts5pk2HZDCtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHHPgRKc;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8CE606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8CE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHHPgRKc
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3863db981d4so15566622eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 18:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092048; x=1796696848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
        b=OHHPgRKcB1Du/ZQfkxo6hmIqamNfg203/1u1Y3yDSw4MByN+ow7ooHlHgVCXCnR6kG
         BmaUeKnsGK6Qk4BZNqUp6j/oz6zTa7BNS+PLCzdqu6NwU/UtffgMYHnbIdCy019GuHP4
         1euXiicWwfXpU6D+un6JvkXfIxUNDHqiLxqybOG0GkqCM25P5eCGeUFWIdLOX0kMivme
         6W7UK8z7Tv9qTms5F5c6c8DVHJX4gp1wY7h+4drm8KNaQlZp5jyi3MGagUkX6c35/cXu
         aWS8avr4w1nAsZpJ6cmVLkUpy6AuB4KQNRZ//mzN110c0tKG6rpGUax7yLah96NBJoKe
         LA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092048; x=1796696848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
        b=eSdwQgxa1r7PCfD/0FCSVcxUmB3fNIrr9kt9I1aaeZHLtVm6n9GcxuwUNECO5uLU8y
         kwHATpt77fHPws+uBoEso7/nMJE+RjEupaz656UTeOZLtLs/WO4uF94Fp6d4DC1/M4PA
         YPY5J28OEuPZrYYXlMhYbliEov8Ay2DWcccZk7va5+OwBCaoOk6WFlAYnxu/FEEQ2kL1
         SBBIbohZLGTuceKM012umOPayCANGKHfb2dn09C2DyqXKBGiIrnUTskDPKWI7Xxg7Hvj
         QDFH/bFw5mp8/6mGZRlb7S3z4/XApkofAbu85BAu7FZbhz7uXZvEGp9HIr+6mT9gLXxU
         +cSQ==
X-Forwarded-Encrypted: i=1; AL+hErHwRApaMtYCdKFi0VqifPBy5RJ3aMosNHcwjUVNZd983Ni2hn7F7kPjqmO2y+22EVcaj215PPOPHP0Z7+4PsA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/m2NsIUjSvFef+Tyvv4vfTd6PUkP1M2jGaglxM+1gqKVqOiFKi
	vvBWQaM6Y694IrTlTijns0pB2lEINKpDtAjz3ZbVxu2P7zYjOFUj7+N9
X-Gm-Gg: AZFdTZeV25amcbBXmQpIWkffRwkJDak/CB+GExrgrzRpQRKRxDwu2Q1OLlGjq09jGTv
	90+GsJYjSLpYM3Bg/w/N99ijF0GN0sw0oXcGy7O46BVpzIN+0YZ4DRHm9w605rzLggnLCPhe2kd
	uhugT/+EbD5Xe06YB9agRfjxv4B/iQdDqnqgNLkolslyGuMkgC1/18exflth+t2yXijOkqub6FJ
	aV8aLSRdcYDn48Tam8nxKIxLy9/NmkchFkxJw9pKarbTwzjrbDVk66Ge1YQb6J7B7UIwl1qZPif
	ksbh2fVFuGpTzUL3RPnfckrbMkRxKpxVM/8eYZJIRltvvMo5bWWC3PJvQ2AQuZKI9NQrPUmiP4F
	V/92321tMNsV5g2jUrBnI6eEWjPT+0ZJQaaYSlkpsET/wU8j7/khUpwxpLuL+FDhE4mpAs0SUQJ
	ArvPgmvaqB8R31GCBb29jorvDBq42tFE23kmY65hpcfENNd3S/9A425tWKljiZv+crRtgyxsAfa
	M0q6yWHEmZb6uM9aTnh+ZQJqcRxaEKiK4zFPmtEDGfzRkR26fsxFUQ0ehrMhJhT7E8SXGk06oL1
	TR1oIkIQDuzItScd7T7yEmcTSCABL6IcmR9+PKXSB3+ozUY=
X-Received: by 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr23449686eec.21.1796092048091;
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116475958eec.24.2026.11.30.18.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:27:27 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.6.y 1/2] wifi: ath11k: fix ack signal strength calculation
Date: Mon, 30 Nov 2026 18:27:20 -0800
Message-Id: <083ae2cbf5ba4cf6c3f2a03a2c84c2c5c87a470f.1795996800.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996800.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996800.git.henryzhang62@gmail.com>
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
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c  | 16 ++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h  |  4 ++--
 drivers/net/wireless/ath/ath11k/hal_tx.h |  4 ++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 22a0d5070..52f0c43ed 100644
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
index 61be2265e..795fe3b8f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause-Clear */
 /*
  * Copyright (c) 2018-2019 The Linux Foundation. All rights reserved.
- * Copyright (c) 2021, 2023 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2021, 2023-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
 #ifndef ATH11K_DP_TX_H
@@ -13,7 +13,7 @@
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

