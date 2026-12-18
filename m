Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593979;
	b=QNt4VLZFCPWeZdqD6DwUQi8Zlspowboi1jaZyA0Po7OTu5hexiaH8G7Sri/8IjxvXIyP
	 13TfAHQIkRY1QFJn+OVlQ5WeaFU+P72feZJ9aPHSAkhSwN1h/N0Nlv9QRjPhna01l9cYQ
	 EIgMPw6/Pl1khjxjs/Un8aHIPtMkCFVTHCnYlHGOwfi2YWRJQ8N8QtnlJauIjz8mFRgbv
	 KnTQ+bif3vvlYGxSeF90WOpYjCpmbZAFVQgQ12p4b9FBq1kVekRPtwqWebs9VesRNscK5
	 IS20giS51za/JwVJk/7ZATflakZK3jPdc1wS3PwWi2gROJsWdQk+oz74GAiYqCg7b2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d3vUgiLl3yu/NKYbPfx5pFPaNHLRZELBAn/nbvtKCoI=;
	b=DrPu3nyZCE5vUSX4RXI+La30nlMn+JiCOvHIps2MF25ONlZjURak4EHs53q4qzTbGvG9
	 hjW//GcjJmm18DAXdIOkxJ26quK9htxDkYxsKXw0Hboq3mIjqsP4SCxcK8BLgB/p5NWOB
	 EzukTFR67zkcDXgCzNs1gonvFat1noBNY4gBv6Pn0QFp4RFKnRykifvuBN0JWFDiNWSRi
	 mf2b0BubU0m8RxvziaMdMcey85+Nc8aTHBCTsgBd5wHOtzJkVK2qDNku/TEypPP9QSIbs
	 h3f9OXpyt2wXQz68i0PKkK/66NXB18ndiIbYI9JEbHfxcAtMP8gfmxgYuKHWoRK3V9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bY0R5HU+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCeFfv6R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB180606A337
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB180606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bY0R5HU+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCeFfv6R
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QEFs1472606
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=d3vUgiLl3yu
	/NKYbPfx5pFPaNHLRZELBAn/nbvtKCoI=; b=bY0R5HU+iHgFucwkC9PltuHtYn5
	FQoLOplIY3Kr1Gko6TktAizWid9ULS/NHwcgu9wLpnZLefteuPIPAL/LlwnCLAqW
	D6i8Mow5hfM/EelX30mReF6sH/CvdKyKuCzWM5IrXM+WRbf3wwuHM4109NjARxmX
	gnBnR8TpyYyeRc/qF0xHIuEZYhnjfwmh5i50ZVgvGmpmC6TiyFZIqbelBUPWtNRu
	a8gwsQ3fCInszj1rtIZ3mWZaRshj84aZaIFzXuo23ZClGKtb/pfNfR2l2KI3PeJs
	8tZ2t1dUkvQJVbqroXMHiczt/YQlqUHuXhjKELzy6sikxJD6MQIRWfasV6g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a38q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:37 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2415555eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593977; x=1798198777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3vUgiLl3yu/NKYbPfx5pFPaNHLRZELBAn/nbvtKCoI=;
        b=aCeFfv6RiP4GyHwtA4hcOdOHTkLfSCZ7O/l5w2DhoMfqCOEaI1UrOiKZ9IX54G14Ym
         ITOzataDB4Z1V4VyPRlXV9vldPAXkfiOcKtq/C8G6Tnp1Tp9V1Ve1cJyNy1dcG3MCpjC
         SDrbVLpplIrZ9IHzdiQXhT2wpky0T/cDR4NILFsoAxZsHZ5YgRPC88QK3iqBUQAj1JJT
         TXo5MZbUWIO3NvMP2yLbZwyZ2sRs5mQ7KsjxU/iQiLxEQytqIB1demZD34Sww8zViolq
         900Xs+s4PW+mnCaXZd9kAw86mDXVl4KB5RwfWKelIbw04fOysXhU1/UjgNaiJn7QkKMV
         L4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593977; x=1798198777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3vUgiLl3yu/NKYbPfx5pFPaNHLRZELBAn/nbvtKCoI=;
        b=sXVehMOd5CaHx1ThWiquwkFuLsbYbU5qvtax2Ili5FyJzQZuv6c1AqCusza46TjAfF
         8CyEZlpFuaE3fcH7mj53FPe3r+EWdQi0YMGifqRqeiLID8TLhcmY3n35pryszxS5cXEJ
         y2l8kyU0QoQskRD3beNwdYjvPzmwk0Ys9KNtZLJBMTqcNKiO+H84zQxL3jbgpznH1lm3
         ilw1BfSDDOcqgzzimQS8Hx9OaY6dbt0ZKLYIrU811j75doAt3ZV548/xzMQtTKcvHSxt
         WSvh5vLs8J9/Z4cmKB0CJicIYEbox0ssaCMsexkln4OQQlovdsZIBJaFL4pxGsoios+D
         8bkw==
X-Gm-Message-State: AB4q+uFoFJ5ynQQgJNmX4hUm5Oi8fFptE2kCGKVDozSN/2guLChChNes
	cIKYsnkN25QUSDMht3Z2DHQ397kV7TKY+YAqiRoxQP1DLBOMouggESfH9xxVsaJyANWVQektO0u
	uhpgukt2ADXWXjhl1ADfsNVVX+8AfqNQJ2AbkLhJ5KUDNPDkL+u1/O/Db7qxoLOL/CT0jjw==
X-Gm-Gg: AZFdTZdrXCZOLupRLiAop9+kRJvCn9AkwyyeckvwtsrLyurqHEro9vbEeuST19sQD1e
	g6V9s7aAtcfHr6XOTiB9+HwdE/24zgMLJTOSgSyQwjbZXZNuZjTCvt7l+PXdEcnT2VOsIAwkaSQ
	iJWsBnoDoYCEYJRAD7ybfTvYgrp6DTWaf87pyUE4FXLO4V09FTTuztIaBi0FjDuggBMawEMJb0Q
	6rn4m1LO8EBEAUzv5vNOIXeO6S+Wvk+lWsE3Nsipv7z9QoabYhiGC8rmojDyN1Bdjpfu4YfFX8w
	7HHB6Iuves5gNmBntcc50EcX+doqAQRRnM7aRBk1rJCIvbA3Cyq8tQBL1R3/iyrcgT5kYffsmTi
	5l7kzXupQp95LH7Qs1/BSdM3dPaAlJTpPbn9it7YQTZjeyiTEDvdu5yu2ZealeTZOWcb0gVTtFJ
	7Ei8EAz6oXDhFSqTa/m3wnhsIC7DZu2XY4KLbKg9pL4pOw3VCNBLWzQYe4XCen95hwB2Q6ZibEZ
	Oi0
X-Received: by 2002:a05:7300:3c14:b0:389:cc12:c59b with SMTP id 5a478bee46e88-38a84dd1cf1mr2133490eec.24.1797593976966;
        Fri, 18 Dec 2026 03:39:36 -0800 (PST)
X-Received: by 2002:a05:7300:3c14:b0:389:cc12:c59b with SMTP id 5a478bee46e88-38a84dd1cf1mr2133467eec.24.1797593976312;
        Fri, 18 Dec 2026 03:39:36 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:35 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 06/15] wifi: ath12k: configure QCN9575 transmit SRNGs
Date: Fri, 18 Dec 2026 17:08:58 +0530
Message-ID: <20261218113907.2492733-7-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXz1K+jSAyXHPz
 +brzjMJPqOEDReMLh8dOrCkpqwDalWBy5YEsVvp8aTWSZHXRxQC5A7vkxfzKkPBmt0MO4PMXZa7
 /r4/GofmHlhSUxz2RhthKrnlxkVrvmHdHGaB82OrtRh+Mnhc3FHv+gGdJp+R9Ps9sQ6bsycbk9R
 sK2JQiJBL3cnSNB0tSWxrQbZnv3iFq/XJqanCydxtAi2MjvN4Ynifhyka/NJfBPMXz0ZxCvqojc
 JDvAevVxYaOonnJC63u4t3XZx09FHuDc/JjaONS3FXQmA2zBIIs1/ptEcOvALMRqsXE9Zv9wLMy
 CR6SIz37R8wIgLALTQHferVaIo0FHuMTwUPu2MzQ2V/p6xTq5eQ1JFW1SWt4Pr/TP/j/kgem4Cf
 ioloLGcqM6dj1jVlzuqSltmWdbBVdKFKwykg5oTkPBvzLiAAa2Pj0aLANiVKTKmQg0THa0B5zK4
 iMZXVkD2Z4khUqKZfOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3LM/ppY47EiB
 xDbK6jtcWHkGlM7C/Xjtd6crPe7szPgLIRwsdCeAddmbw12QkVlQjUvWBK+Xc0HxsGGuBJ7XNjh
 vw74yLqlNjxk1ykN3DPte3YQ700w3A4=
X-Proofpoint-ORIG-GUID: sIZ76_nTieMf0BoPg3A3q1iUTAYoh7bU
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251b7a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=yVbCV1G78d5wPKrd7oQA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: sIZ76_nTieMf0BoPg3A3q1iUTAYoh7bU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

QCN9575 needs TCL data, command, status and exception rings, and TQM
completion rings for its transmit datapath.

Add their descriptor layouts, register configuration and common SRNG
interrupt setup. Assign nonoverlapping host ring IDs. Move the common
REO status ID from 21 to 22 to reserve IDs 20 and 21 for the two QCN9575
REO command rings. This also changes the Wi-Fi 7 status-ring ID; its
users select the ring through the common identifier. Preserve the
remaining ring IDs and firmware-shared LMAC pointer offsets.

Size all SRNG templates to HAL_MAX_RING_TYPES. Adding ring types
otherwise allows Wi-Fi 7 shadow-register setup to read beyond the
shorter allocated templates, which can cause WCN7850 boot failures.
Zero-initialize unsupported entries so the traversal skips them.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c          |  20 +++-
 drivers/net/wireless/ath/ath12k/hal.h         |  14 ++-
 drivers/net/wireless/ath/ath12k/hw.h          |   2 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |   2 +-
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |   2 +-
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   |  31 +++++
 .../net/wireless/ath/ath12k/wifi8/hal_desc.h  | 112 ++++++++++++++++++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   |  72 ++++++++++-
 8 files changed, 250 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 0c62dc29193f..f89621155041 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -203,6 +203,15 @@ static int ath12k_dp_srng_calculate_msi_group(struct ath12k_base *ab,
 			grp_mask = &ab->hw_params->ring_mask->tx[0];
 		}
 		break;
+	case HAL_TX_COMPLETION:
+		grp_mask = &ab->hw_params->ring_mask->tx[0];
+		break;
+	case HAL_TX_EXCEPTION:
+		grp_mask = &ab->hw_params->ring_mask->tx_exception[0];
+		break;
+	case HAL_TCL_STATUS:
+		grp_mask = &ab->hw_params->ring_mask->tcl_status[0];
+		break;
 	case HAL_REO_EXCEPTION:
 		grp_mask = &ab->hw_params->ring_mask->rx_err[0];
 		break;
@@ -230,7 +239,6 @@ static int ath12k_dp_srng_calculate_msi_group(struct ath12k_base *ab,
 	case HAL_REO_CMD:
 	case HAL_SW2WBM_RELEASE:
 	case HAL_WBM_IDLE_LINK:
-	case HAL_TCL_STATUS:
 	case HAL_REO_REINJECT:
 	case HAL_CE_SRC:
 	case HAL_CE_DST:
@@ -371,6 +379,16 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 		break;
 	case HAL_RXDMA_DIR_BUF:
 		break;
+	case HAL_TX_COMPLETION:
+		params.intr_batch_cntr_thres_entries =
+			HAL_SRNG_INT_BATCH_THRESHOLD_TX;
+		params.intr_timer_thres_us = HAL_SRNG_INT_TIMER_THRESHOLD_TX;
+		break;
+	case HAL_TX_EXCEPTION:
+		params.intr_batch_cntr_thres_entries =
+					HAL_SRNG_INT_BATCH_THRESHOLD_TX_EXCEPTION;
+		params.intr_timer_thres_us = HAL_SRNG_INT_TIMER_THRESHOLD_TX_EXCEPTION;
+		break;
 	default:
 		ath12k_warn(ab, "Not a valid ring type in dp :%d\n", type);
 		ret = -EINVAL;
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index ef6dacced731..25b57e2418dd 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -100,7 +100,14 @@ struct ath12k_base;
 #define HAL_RX_UL_OFDMA_USER_INFO_V0_W1_RU_START	GENMASK(15, 9)
 #define HAL_RX_UL_OFDMA_USER_INFO_V0_W1_RU_SIZE		GENMASK(18, 16)
 #define HAL_RX_FCS_LEN                          4
+#define HAL_SRNG_INT_BATCH_THRESHOLD_TX_EXCEPTION	8
+#define HAL_SRNG_INT_TIMER_THRESHOLD_TX_EXCEPTION	128
 
+/*
+ * SRNG IDs index host ring state. Hardware and firmware use the programmed
+ * ring ID only for debugging, not ring operation. When debug tagging is
+ * enabled, destination SRNG entries carry the ID in their last word.
+ */
 enum hal_srng_ring_id {
 	HAL_SRNG_RING_ID_REO2SW0 = 0,
 	HAL_SRNG_RING_ID_REO2SW1,
@@ -120,7 +127,7 @@ enum hal_srng_ring_id {
 	HAL_SRNG_RING_ID_SW2REO3,
 
 	HAL_SRNG_RING_ID_REO_CMD,
-	HAL_SRNG_RING_ID_REO_STATUS,
+	HAL_SRNG_RING_ID_REO_STATUS = 22,
 
 	HAL_SRNG_RING_ID_SW2TCL1 = 24,
 	HAL_SRNG_RING_ID_SW2TCL2,
@@ -133,6 +140,7 @@ enum hal_srng_ring_id {
 	HAL_SRNG_RING_ID_SW2TCL_CMD = 40,
 	HAL_SRNG_RING_ID_SW2TCL1_CMD,
 	HAL_SRNG_RING_ID_TCL_STATUS,
+	HAL_SRNG_RING_ID_TX_EXCEPTION,
 
 	HAL_SRNG_RING_ID_CE0_SRC = 64,
 	HAL_SRNG_RING_ID_CE1_SRC,
@@ -199,6 +207,8 @@ enum hal_srng_ring_id {
 	HAL_SRNG_RING_ID_WBM2SW6_RELEASE,
 	HAL_SRNG_RING_ID_WBM2SW7_RELEASE,
 
+	HAL_SRNG_RING_ID_TQM2SW0_RELEASE = 144,
+
 	HAL_SRNG_RING_ID_UMAC_ID_END = 159,
 
 	/* Common DMAC rings shared by all LMACs */
@@ -334,6 +344,8 @@ enum hal_ring_type {
 	HAL_PPE_RELEASE,
 	HAL_TX_MONITOR_BUF,
 	HAL_TX_MONITOR_DST,
+	HAL_TX_COMPLETION,
+	HAL_TX_EXCEPTION,
 	HAL_MAX_RING_TYPES,
 };
 
diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index ad6f074a1a67..f83e690c1f02 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -145,6 +145,8 @@ struct ath12k_hw_ring_mask {
 	u8 reo_status[ATH12K_EXT_IRQ_GRP_NUM_MAX];
 	u8 host2rxdma[ATH12K_EXT_IRQ_GRP_NUM_MAX];
 	u8 tx_mon_dest[ATH12K_EXT_IRQ_GRP_NUM_MAX];
+	u8 tx_exception[ATH12K_EXT_IRQ_GRP_NUM_MAX];
+	u8 tcl_status[ATH12K_EXT_IRQ_GRP_NUM_MAX];
 };
 
 enum ath12k_m3_fw_loaders {
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index f7c3f3719d19..dd5f988a2b2d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -9,7 +9,7 @@
 #include "hal.h"
 #include "hal_tx.h"
 
-static const struct hal_srng_config hw_srng_config_template[] = {
+static const struct hal_srng_config hw_srng_config_template[HAL_MAX_RING_TYPES] = {
 	/* TODO: max_rings can populated by querying HW capabilities */
 	[HAL_REO_DST] = {
 		.start_ring_id = HAL_SRNG_RING_ID_REO2SW1,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 4e24e30ab45a..2d2362d26cb3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -11,7 +11,7 @@
 #include "hal.h"
 #include "hal_tx.h"
 
-static const struct hal_srng_config hw_srng_config_template[] = {
+static const struct hal_srng_config hw_srng_config_template[HAL_MAX_RING_TYPES] = {
 	/* TODO: max_rings can populated by querying HW capabilities */
 	[HAL_REO_DST] = {
 		.start_ring_id = HAL_SRNG_RING_ID_REO2SW1,
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index c51c014c0fd4..736a767b4025 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -12,12 +12,40 @@
 
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0xf00000
+
+#define HAL_SEQ_WCSS_UMAC_TQM_REG		0x00f08000
+
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00004000
 #define HAL_TCL1_RING_TP			0x00004004
+#define HAL_TCL2_RING_HP			0x00004008
 
 #define HAL_TCL1_RING_TP_OFFSET (HAL_TCL1_RING_TP - HAL_TCL1_RING_HP)
 
+/* TCL CMD ring address */
+#define HAL_TCL_CMD_RING_BASE_LSB		0x00001944
+#define HAL_TCL_CMD_RING_HP			0x00004038
+
+/* TCL STATUS ring address */
+#define HAL_TCL_STATUS_RING_HP			0x00004070
+
+/* TCL2SW1_EXCEPTION_RING */
+#define HAL_TX_EXCEPTION_RING_BASE_LSB		0x00001dec
+#define HAL_TX_EXCEPTION_RING_HP		0x00004080
+
+/* TQM2SW Ring address */
+#define HAL_TQM2SW0_RELEASE_RING_HP		0x00003078
+#define HAL_TQM2SW1_RELEASE_RING_HP		0x00003080
+
+/* TQM2SW R0 release address */
+#define HAL_TQM2SW0_RELEASE_RING_BASE_LSB	0x0000073c
+#define HAL_TQM2SW1_RELEASE_RING_BASE_LSB	0x000007b4
+
+/* Ring size masks */
+#define HAL_TCL_STATUS_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
+#define HAL_TX_EXCEPTION_RING_BASE_MSB_RING_SIZE	GENMASK(15, 0)
+#define HAL_TQM2SW_RELEASE_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
+
 /* REO2SW(x) R2 ring pointers (head/tail) address */
 #define HAL_REO1_RING_HP			0x00003078
 #define HAL_REO1_RING_TP			0x0000307c
@@ -77,6 +105,9 @@
 #define HAL_CE_DST_RING_BASE_MSB_RING_SIZE		0x0000ffff
 #define HAL_CE_DST_STATUS_RING_BASE_MSB_RING_SIZE	0x0000ffff
 
+/* Ring size masks */
+#define HAL_SW2TCL1_RING_BASE_MSB_RING_SIZE		GENMASK(19, 0)
+
 void ath12k_wifi8_hal_init(struct ath12k_base *ab);
 void ath12k_wifi8_hal_ce_dst_setup(struct ath12k_base *ab,
 				   struct hal_srng *srng, int ring_num);
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
index 4bb73687ea65..d3aab326e29f 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
@@ -85,4 +85,116 @@ struct hal_ce_srng_dst_status_desc {
 	__le16 rsvd1;
 } __packed;
 
+struct hal_tcl_data_cmd {
+	struct ath12k_buffer_addr buf_addr_info;
+	__le32 info0;
+	__le16 search_index;
+	__le16 info1;
+	__le32 info2;
+	__le16 info3;
+	__le16 tcl_cmd_number;
+	__le32 info4;
+	__le16 insert_vlan_tci_override_val;
+	__le16 info5;
+} __packed;
+
+struct hal_tcl_gse_cmd {
+	__le32 control_buffer_addr_31_0;
+	__le32 info0;
+	__le16 info1;
+	__le16 rsvd0;
+	__le32 cmd_meta_data_31_0;
+	__le32 cmd_meta_data_63_32;
+	__le32 rsvd1[3];
+} __packed;
+
+struct hal_tcl_status_ring {
+	__le32 info0;
+	__le32 msdu_byte_count;
+	__le32 msdu_timestamp;
+	__le32 cmd_meta_data_31_0;
+	__le32 cmd_meta_data_63_32;
+	__le32 rsvd0;
+	__le16 status_debug_data;
+	__le16 rsvd1;
+	__le32 rsvd2;
+} __packed;
+
+struct hal_tcl_exit_base {
+	struct ath12k_buffer_addr buf_addr_info;
+	__le16 tcl_status_number;
+	__le16 info0;
+	__le32 info1;
+	__le16 l3_type;
+	__le16 rsvd0;
+	__le16 info2;
+	__le16 l4_offset;
+	__le32 ipv6_options_crc;
+	__le16 l4_sport;
+	__le16 l4_dport;
+	__le16 sw_peer_id;
+	__le16 rsvd1;
+	__le32 rsvd2;
+	__le16 window_size;
+	__le16 rsvd3;
+	__le32 toeplitz_hash_2;
+	__le32 toeplitz_hash_4;
+	__le32 flowid_toeplitz_hash_5;
+	__le16 info3;
+	__le16 addrx_ast_hash_idx;
+	u8 addr_x[ETH_ALEN];
+	u8 addr_y[ETH_ALEN];
+	__le16 addry_ast_hash_idx;
+	__le16 info4;
+	__le32 flow_pntr_39_8;
+	__le32 info5;
+	__le32 rsvd4;
+	__le16 meta_data_ase;
+	__le16 meta_data_cce;
+	__le32 cce_rule_ind_31_0;
+	__le32 cce_rule_ind_63_32;
+	__le32 info6;
+	__le32 rsvd5;
+	__le32 info7;
+	__le32 info8;
+	__le32 rsvd6;
+	__le32 host_meta_info_0;
+	__le32 host_meta_info_1;
+	__le32 host_meta_info_2;
+	__le32 host_meta_info_3;
+	__le32 host_meta_info_4;
+	__le32 host_meta_info_5;
+	__le32 host_meta_info_6;
+	__le32 host_meta_info_7;
+	__le32 host_meta_info_8;
+	__le32 host_meta_info_9;
+	__le32 host_meta_info_10;
+	__le32 host_meta_info_11;
+	__le32 host_meta_info_12;
+	__le32 host_meta_info_13;
+	__le32 host_meta_info_14;
+	__le32 host_meta_info_15;
+} __packed;
+
+struct hal_tcl_regular_exit_ring {
+	struct hal_tcl_exit_base tcl_exit_base_info;
+	__le32 header_data[32];
+	__le32 rsvd0[2];
+} __packed;
+
+struct hal_tx_rate_tid_info {
+	__le32 info0;
+} __packed;
+
+struct hal_tqm2sw_completion_ring {
+	struct ath12k_buffer_addr buf_addr_info;
+	__le32 info0;
+	__le32 info1;
+	__le32 info2;
+	struct hal_tx_rate_tid_info rate_stats;
+	__le16 sw_peer_id;
+	__le16 info3;
+	__le32 info4;
+} __packed;
+
 #endif /* ATH12K_WIFI8_HAL_DESC_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index 303e5b810511..788a281582b5 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -6,7 +6,7 @@
 #include "hal_desc.h"
 #include "hal_qcn9575.h"
 
-static const struct hal_srng_config hw_srng_config_template[] = {
+static const struct hal_srng_config hw_srng_config_template[HAL_MAX_RING_TYPES] = {
 	[HAL_CE_SRC] = {
 		.start_ring_id = HAL_SRNG_RING_ID_CE0_SRC,
 		.max_rings = 16,
@@ -31,6 +31,46 @@ static const struct hal_srng_config hw_srng_config_template[] = {
 		.ring_dir = HAL_SRNG_DIR_DST,
 		.max_size = HAL_CE_DST_STATUS_RING_BASE_MSB_RING_SIZE,
 	},
+	[HAL_TCL_DATA] = {
+		.start_ring_id = HAL_SRNG_RING_ID_SW2TCL1,
+		.max_rings = 6,
+		.entry_size = sizeof(struct hal_tcl_data_cmd) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_SW2TCL1_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_TCL_CMD] = {
+		.start_ring_id = HAL_SRNG_RING_ID_SW2TCL_CMD,
+		.max_rings = 1,
+		.entry_size = sizeof(struct hal_tcl_gse_cmd) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_SW2TCL1_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_TCL_STATUS] = {
+		.start_ring_id = HAL_SRNG_RING_ID_TCL_STATUS,
+		.max_rings = 1,
+		.entry_size = sizeof(struct hal_tcl_status_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_DST,
+		.max_size = HAL_TCL_STATUS_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_TX_EXCEPTION] = {
+		.start_ring_id = HAL_SRNG_RING_ID_TX_EXCEPTION,
+		.max_rings = 1,
+		.entry_size = sizeof(struct hal_tcl_regular_exit_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_DST,
+		.max_size = HAL_TX_EXCEPTION_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_TX_COMPLETION] = {
+		.start_ring_id = HAL_SRNG_RING_ID_TQM2SW0_RELEASE,
+		.max_rings = 9,
+		.entry_size = sizeof(struct hal_tqm2sw_completion_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_DST,
+		.max_size = HAL_TQM2SW_RELEASE_RING_BASE_MSB_RING_SIZE,
+	},
 };
 
 const struct ath12k_hw_regs qcn9575_regs = {
@@ -46,6 +86,10 @@ const struct ath12k_hw_regs qcn9575_regs = {
 	.tcl1_ring_msi1_data = 0x0000164c,
 	.tcl1_ring_base_lsb = 0x000015fc,
 	.tcl1_ring_base_msb = 0x00001600,
+	.tcl2_ring_base_lsb = 0x00001674,
+
+	/* TCL STATUS ring address */
+	.tcl_status_ring_base_lsb = 0x00001cfc,
 
 	/* REO DEST ring address */
 	.reo1_ring_base_lsb = 0x00000848,
@@ -86,6 +130,32 @@ static int ath12k_hal_srng_create_config_qcn9575(struct ath12k_hal *hal)
 	if (!hal->srng_config)
 		return -ENOMEM;
 
+	s = &hal->srng_config[HAL_TCL_DATA];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_HP;
+	s->reg_size[0] = HAL_TCL2_RING_BASE_LSB(hal) - HAL_TCL1_RING_BASE_LSB(hal);
+	s->reg_size[1] = HAL_TCL2_RING_HP - HAL_TCL1_RING_HP;
+
+	s = &hal->srng_config[HAL_TCL_STATUS];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) +
+			  HAL_TCL_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_STATUS_RING_HP;
+
+	s = &hal->srng_config[HAL_TCL_CMD];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_CMD_RING_BASE_LSB;
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_CMD_RING_HP;
+
+	s = &hal->srng_config[HAL_TX_EXCEPTION];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TX_EXCEPTION_RING_BASE_LSB;
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TX_EXCEPTION_RING_HP;
+
+	s = &hal->srng_config[HAL_TX_COMPLETION];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TQM_REG + HAL_TQM2SW0_RELEASE_RING_BASE_LSB;
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TQM_REG + HAL_TQM2SW0_RELEASE_RING_HP;
+	s->reg_size[0] = HAL_TQM2SW1_RELEASE_RING_BASE_LSB -
+			 HAL_TQM2SW0_RELEASE_RING_BASE_LSB;
+	s->reg_size[1] = HAL_TQM2SW1_RELEASE_RING_HP - HAL_TQM2SW0_RELEASE_RING_HP;
+
 	s = &hal->srng_config[HAL_CE_SRC];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) + HAL_CE_DST_RING_BASE_LSB;
 	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) + HAL_CE_DST_RING_HP;
