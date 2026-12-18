Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593985;
	b=pLlfNLW84OaHp/qo2j8qcmeHq1dLK3uE7vMLE/xHrMgmkgSkTWUChJkYeK/YZG9ymd5X
	 0xT6qZYWyBCwG7wzg5/7UaseOTjYOGT/DArHgtWYB6//rkZG2vSIBYIJU+79gK9QHdWSq
	 4feGruj8h4dzulCNtTpbuHY8ipTQRq3/dlTzHCq5EdhL7+wkVAXEAMoAUT084pP0I4eUC
	 9jF6sKqMYRX+qfN9vmtCZehx0HR3QVOqk3kjvhBYM7sNOk9qp66ECag72jx1xrS4JMefm
	 T1m+zjdHsCda3waErzKTdPnlLjBMt6sYzkT1+jJi+Hvonh4/eIJTz9keBj/3u68PpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593985;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yt1stfcjAz1O4Yf7q7dwQR9CVQQpqZHd/dLuErxdW7I=;
	b=li3V1NW+F3yl5Zt98Dhci+Ed3hGPgwj9COE+Js7RXh192fqfgEhsS/C46J/89ddgNsl5
	 qAP/iPxnxfAAHipkMRUzmeZHzPzx0GdIr4USO1x64wtYoCJ1IXin4NFcvzZo/IouRGYa/
	 iGV72AAjwR9+pxsbmkAXpTrFPcVefBiN5j0fq1goPUe3eW2tL3NMbF+vO4PMFpA1VM6wq
	 jttRWnES9GN0iS9X46wWtrtfeFSgIFle5Y33lrnR0XcD9xFST1LA/G8IleaTXtYle3BW0
	 u+pOWAqz+fIOjDYIMTowrxuMA27wvlS203yjBMcPgjhqXFY2m4bM0sRBLIEWF1aWuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=icNjyK34;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4i+mLtK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05898606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05898606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=icNjyK34;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4i+mLtK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QAhN2015587
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yt1stfcjAz1
	O4Yf7q7dwQR9CVQQpqZHd/dLuErxdW7I=; b=icNjyK34kJAlznp8egEmfQoFt+n
	nl+f5SAzTLDEDgjI8JOV5T3e9FkXaIH2zoAXqHZBL+jF/0hijpGXLYQePXxxr0aS
	vm8DnkfQxxTbLhUXiP2CQx1gvdqfl9QhBrkTSVzePJZm1K7SnPrZInglfduQn31u
	l81GRHHtw8yurC3yNoxVWiEuuJz+lAEP+BxbmAMT+UY7GS5GE1GtyNCl8Hp5sr5O
	XqxFk1MG+aUNmuOQHX6+TMJ1fsCet56f/qld528oaUFpbUCdFj6/16Z8DZe1esve
	mme3ushcYO3a7eaVlUZ5PDUKIZZABna7H3lQdHaJ/JZNfnTfMeQpWgRsSwA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abfbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:43 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so2484489eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593983; x=1798198783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yt1stfcjAz1O4Yf7q7dwQR9CVQQpqZHd/dLuErxdW7I=;
        b=T4i+mLtKktgMjFYrUDmJvplpgubgaK/U0wZTUgUAR3HkexvpEtMbnnNSCXe2BE3bhC
         wS7U899dD7Ucaz9m2i9i7ajKtc4HhQ9XFUc1Z7t4ajlW2ZEzTw0HRJ/AK2dsdeHTacUn
         r/m4sCDKbuFFSz2cAMotdh0nh//AvYdrjEuiBapbda3LJk/O14Sd/nNreDLuncLw1A7P
         /aszQ9IN1J68H/gSNrg8PBMTAgdjd3qTSDQjVJMvTj9Hm2OK1R/IO2+dLMhJrdEpuG1V
         DgoNhQ396iyKywUsYPf4AeOmcb4RYg1FGEou3L8psqE3vLM8vSyld/wW0eTmj5WqpjFF
         k16g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593983; x=1798198783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yt1stfcjAz1O4Yf7q7dwQR9CVQQpqZHd/dLuErxdW7I=;
        b=EtERV1enb0r9pZaFVFGwYRbtPhIJiZYxOT2Q0QREwa1sYrezPqW0jfjaezDWMXJRoq
         nar+Rz/NPL/1W36WnpidPXiIiNI2/BhnDO/NHXiJOSq//KrXBBZpJPVTpl/xPjZTI2n6
         FDWkWoCcYsdENsvbXJOcRSTCMbDE3OuuLQ9w2DwLOq3xhgLzKgFokkTo5vXbaxZJ9SaY
         WoTzeUIgRofNadw8zYQ3VEYJDdJmQc6NWDjfgUZ12AvZkqaexZWJpbwrvTmWzqp2ApSP
         vLLw8vzlFwofiaqI75R1lGd3KMyyNQ3bd2zB1bLEcjrNieZwDI4ag/bDDsPsposRXVSW
         OIvQ==
X-Gm-Message-State: AB4q+uGRz1Mv+Pfo6aPwMYO0sxmarMnP66seDICMEk3FgFm4BVlH75P/
	mm3MrDwDYsY/iKaXHFzHlBUywOnuLpL1KuPzOloXlME/BNWfsiLycnEOnAwjmSbMgB+WUVsLbKY
	mpxOTmXK34i17MH519b+fGZ8jhuqDaAbrdM8IB8LV2Bx25GqYrgguyAcdfElswTxFWiW5lEHh9y
	IDVQ==
X-Gm-Gg: AZFdTZfTCAn+MDB9z0GdeaKdKtUj4KnITolBX6ZiIKYfYGU1Cvjq7Y6nZN95YneZqJP
	sRoPE5e9bdiQ41Ck13NHQM/AeMcHBLCyrpYsvuhIN0Gc0zu8xt+/5YKNM3OTc1BavH0V57tkVyb
	4mvbIevgBmcEpr7g5Ajid5X4xd8KD49bq+Zq+t2OUc2TisEPc2PohthjwK5NkcAijJ7XNGz7+Ga
	XrIWJixdyWPn88NKfe7Q3uvYzx5yX2dKa9alp/4Wjq5jd+6OVM1HVkJyUAYHNz5HWJ5OYPPV+EY
	z13xkaINW1YWn98ci1oc/KV+pA785N8kQrfux06J+UCvIXpepcPAbuA9ccRUmYAVYF9YijxeTIx
	t00us2P5na3+w8QeezdY2+PEeDODmb3liT6vsmmjGhfi2gEptDe5DfaIGxzIDSJyEf2hCXFxBgJ
	xErKb0wFleEP9SoublJFc1Yy4yNWZv8SmIXCZrxRa2o29h+JYb54TNDrBRtnJ3L/q+veHHyAKPZ
	ahZ
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr6168460eec.25.1797593982321;
        Fri, 18 Dec 2026 03:39:42 -0800 (PST)
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr6168424eec.25.1797593981595;
        Fri, 18 Dec 2026 03:39:41 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:41 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 08/15] wifi: ath12k: configure QCN9575 WBM rings and descriptor geometry
Date: Fri, 18 Dec 2026 17:09:00 +0530
Message-ID: <20261218113907.2492733-9-praneesh.p@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251b7f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=YHsRvwzfVWpDUVutKikA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX52x2CxJUrRFD
 eMNc0mC/zdNyOMqFBYUhsQA1tvlG1XtmuZIvItZLeSqxsOAzhX+2e5LC6Yb5wZw4Y3UIV2AImAx
 WSfhXoozvEvFHFuia5l6xpDPt+1Tlj0=
X-Proofpoint-GUID: eamAfQIuWmlgt4MW9svZmmMkVa81rv-6
X-Proofpoint-ORIG-GUID: eamAfQIuWmlgt4MW9svZmmMkVa81rv-6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX5ZhLhWQ4P0Cq
 GHXb9b6rKSOWAoLdYAPthS/0UV2HC08U5R0pToobjV0D+814QnuwmIkJlABC6+ueDT5Mg81x64f
 3aH8A/hPQHEvGJKHMQJcDePnTEa7HJnJDO1Mi5yqvBlVs/Z7s4XIe/103uBJPgEFK3CqjHoVJ7m
 5g/TDvfquhf8Mba67pnovxA3dxsmJQtzXEybXLZn7RHgO78ls7pp+pu8iuoWNY8xOJE2nPpjAOo
 lJrIaf1IooioU6PsqOPYPHul2MIHH7g7lWoSG73GHnIbStiPNjcqPQN6Nq8QWUjKvkECk/IbiCu
 wt5ABQtM9bH/sBJ6yqFelN+c3bB+lSWsMp4oekHo9ohkAsNRidi9HWyVxYIq2R37o8izAqaSyQQ
 4ABvGbrZd6Aa2up5QCeT/UsX7W1Da6UfePwtkQaXc7yYd3xCeH1PjKchJxcoOBA+378JntUCmVN
 kCkQlYzQv87LjK+eWCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

QCN9575 needs WBM idle-link, release and receive-buffer rings to
initialize the shared resources used by the central UMAC datapath.
Its HAL configuration does not yet describe these rings or provide
the chipset parameters needed to size link-descriptor allocations.

Add the WBM ring configuration, register definitions and descriptor
layouts, and extend common SRNG setup to accept the new buffer ring
types. Supply link-descriptor geometry, the RX buffer return manager
and the DSCP-to-TID table limit through the QCN9575 HAL parameters so
common datapath setup can use the chipset-specific values.

Use the common software-release register accessor, storing its
offset in the QCN9575 register table.

Assign WBM buffer ring IDs 44-47 and the idle-buffer ring ID 48.
These free ranges preserve the existing TCL command and status IDs
40-42 instead of renumbering the Wi-Fi 7 rings.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c          |  4 +
 drivers/net/wireless/ath/ath12k/hal.h         |  5 ++
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   |  7 +-
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 79 +++++++++++++++++
 .../net/wireless/ath/ath12k/wifi8/hal_desc.h  | 10 +++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   | 85 +++++++++++++++++++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.h   | 17 ++++
 7 files changed, 205 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index f89621155041..8d8e452a5791 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -238,6 +238,8 @@ static int ath12k_dp_srng_calculate_msi_group(struct ath12k_base *ab,
 	case HAL_TCL_CMD:
 	case HAL_REO_CMD:
 	case HAL_SW2WBM_RELEASE:
+	case HAL_WBM_BUF:
+	case HAL_WBM_IDLE_BUF:
 	case HAL_WBM_IDLE_LINK:
 	case HAL_REO_REINJECT:
 	case HAL_CE_SRC:
@@ -370,6 +372,8 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 	case HAL_TCL_STATUS:
 	case HAL_WBM_IDLE_LINK:
 	case HAL_SW2WBM_RELEASE:
+	case HAL_WBM_BUF:
+	case HAL_WBM_IDLE_BUF:
 	case HAL_RXDMA_DST:
 	case HAL_RXDMA_MONITOR_DST:
 	case HAL_RXDMA_MONITOR_DESC:
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 25b57e2418dd..aea2fa004176 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -142,6 +142,9 @@ enum hal_srng_ring_id {
 	HAL_SRNG_RING_ID_TCL_STATUS,
 	HAL_SRNG_RING_ID_TX_EXCEPTION,
 
+	HAL_SRNG_RING_ID_WBM_BUF1 = 44,
+	HAL_SRNG_RING_ID_WBM_IDLE_BUF0 = 48,
+
 	HAL_SRNG_RING_ID_CE0_SRC = 64,
 	HAL_SRNG_RING_ID_CE1_SRC,
 	HAL_SRNG_RING_ID_CE2_SRC,
@@ -346,6 +349,8 @@ enum hal_ring_type {
 	HAL_TX_MONITOR_DST,
 	HAL_TX_COMPLETION,
 	HAL_TX_EXCEPTION,
+	HAL_WBM_BUF,
+	HAL_WBM_IDLE_BUF,
 	HAL_MAX_RING_TYPES,
 };
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index 216c036c4e2f..f83793acd795 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -13,17 +13,20 @@ static const struct ath12k_hw_version_map ath12k_wifi8_hw_ver_map[] = {
 	[ATH12K_HW_QCN9575_HW20] = {
 		.hw_regs = &qcn9575_regs,
 		.hal_ops = &hal_qcn9575_ops,
+		.hal_params = &qcn9575_hal_params,
 	},
 };
 
 void ath12k_wifi8_hal_init(struct ath12k_base *ab)
 {
+	enum ath12k_hw_rev hw_rev = ab->hw_rev;
 	struct ath12k_hal *hal = &ab->hal;
 
 	memset(hal, 0, sizeof(*hal));
 
-	hal->regs = ath12k_wifi8_hw_ver_map[ab->hw_rev].hw_regs;
-	hal->ops = ath12k_wifi8_hw_ver_map[ab->hw_rev].hal_ops;
+	hal->regs = ath12k_wifi8_hw_ver_map[hw_rev].hw_regs;
+	hal->ops = ath12k_wifi8_hw_ver_map[hw_rev].hal_ops;
+	hal->hal_params = ath12k_wifi8_hw_ver_map[hw_rev].hal_params;
 }
 
 static unsigned int ath12k_wifi8_hal_reo1_ring_id_offset(struct ath12k_hal *hal)
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index b311224a6075..6bbc0f54e60e 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -10,9 +10,19 @@
 #include "../hal.h"
 #include "hal_desc.h"
 
+#define HAL_LINK_DESC_NUM_ENTRIES		32
+#define HAL_LINK_DESC_ENTRY_SIZE_BYTES		8
+#define HAL_LINK_DESC_SIZE	(HAL_LINK_DESC_NUM_ENTRIES * \
+				 HAL_LINK_DESC_ENTRY_SIZE_BYTES)
+#define HAL_NUM_MPDUS_PER_LINK_DESC		12
+#define HAL_NUM_TX_MSDUS_PER_LINK_DESC		11
+#define HAL_NUM_RX_MSDUS_PER_LINK_DESC		11
+#define HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC	30
+
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0xf00000
 
+#define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00f04000
 #define HAL_SEQ_WCSS_UMAC_TQM_REG		0x00f08000
 
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
@@ -70,10 +80,30 @@
 /* REO status address */
 #define HAL_REO_STATUS_HP			0x00003128
 
+/* WBM Idle R2 address */
+#define HAL_WBM_IDLE_LINK_RING_HP		0x00003040
+
+/* SW2WBM R0 release address */
+#define HAL_WBM_FW_RELEASE_RING_BASE_LSB	0x000002c4
+
+/* SW2WBM R2 release address */
+#define HAL_WBM_SW_RELEASE_RING_HP		0x00003010
+#define HAL_WBM_FW_RELEASE_RING_HP		0x00003018
+
 /* REO2SW6 exception ring registers */
 #define HAL_REO2SW6_RING_BASE_LSB	0x00000aa0
 #define HAL_REO2SW6_RING_HP		0x000030a0
 
+/* SW2WBM buf ring */
+#define HAL_WBM_SW2WBM_BUFF_RELEASE1_RING_BASE_LSB	0x00001c38
+#define HAL_WBM_SW2WBM_BUFF_RELEASE2_RING_BASE_LSB	0x00001cb0
+#define HAL_WBM_SW2WBM_BUFF_RELEASE1_RING_HP		0x00003188
+#define HAL_WBM_SW2WBM_BUFF_RELEASE2_RING_HP		0x00003190
+
+/* WBM idle buf pool */
+#define HAL_WBM_SW_IDLE_BUF_RING_LSB	0x000020e8
+#define HAL_WBM_SW_IDLE_BUF_RING_HP	0x000031d8
+
 /* CE ring R0 address */
 #define HAL_CE_DST_RING_BASE_LSB		0x00000000
 #define HAL_CE_DST_STATUS_RING_BASE_LSB		0x00000058
@@ -134,6 +164,55 @@
 
 /* Ring size masks */
 #define HAL_SW2TCL1_RING_BASE_MSB_RING_SIZE		GENMASK(19, 0)
+#define HAL_WBM_IDLE_LINK_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
+#define HAL_SW2WBM_RELEASE_RING_BASE_MSB_RING_SIZE	GENMASK(15, 0)
+#define HAL_WBM_IDLE_BUF_RING_MAX_SIZE			GENMASK(19, 0)
+#define HAL_WBM_BUF_RING_MAX_SIZE			GENMASK(19, 0)
+
+/**
+ * enum hal_wifi8_rx_buf_return_buf_manager - manager for returned rx buffers
+ *
+ * @HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST: Buffer returned to WBM idle buffer list
+ * @HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST: Descriptor returned to WBM idle
+ *	descriptor list, where the device 0 WBM is chosen in case of a
+ *	multi-device config
+ * @HAL_RX_BUF_RBM_FW_CHIP1_BM: Buffer returned to chip 1 FW
+ * @HAL_RX_BUF_RBM_FW_CHIP2_BM: Buffer returned to chip 2 FW
+ * @HAL_RX_BUF_RBM_FW_CHIP0_BM: Buffer returned to chip 0 FW
+ * @HAL_RX_BUF_RBM_SW0_BM: Buffer returned to SW ring 0
+ * @HAL_RX_BUF_RBM_SW1_BM: Buffer returned to SW ring 1
+ * @HAL_RX_BUF_RBM_SW2_BM: Buffer returned to SW ring 2
+ * @HAL_RX_BUF_RBM_SW3_BM: Buffer returned to SW ring 3
+ * @HAL_RX_BUF_RBM_SW4_BM: Buffer returned to SW ring 4
+ * @HAL_RX_BUF_RBM_SW5_BM: Buffer returned to SW ring 5
+ * @HAL_RX_BUF_RBM_SW6_BM: Buffer returned to SW ring 6
+ * @HAL_RX_BUF_RBM_FW_CHIP3_BM: Buffer returned to chip 3 FW
+ * @HAL_RX_BUF_RBM_SW7_BM: Buffer returned to SW ring 7
+ * @HAL_RX_BUF_RBM_FW_CHIP4_BM: Buffer returned to chip 4 FW
+ *
+ * Indicates to which buffer manager the buffer, MSDU_EXTENSION descriptor,
+ * or link descriptor being pointed to shall be returned after the frame
+ * has been processed. It is used by WBM for routing purposes.
+ *
+ * <legal 0-14>
+ */
+enum hal_wifi8_rx_buf_return_buf_manager {
+	HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST,
+	HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST,
+	HAL_RX_BUF_RBM_FW_CHIP1_BM,
+	HAL_RX_BUF_RBM_FW_CHIP2_BM,
+	HAL_RX_BUF_RBM_FW_CHIP0_BM,
+	HAL_RX_BUF_RBM_SW0_BM,
+	HAL_RX_BUF_RBM_SW1_BM,
+	HAL_RX_BUF_RBM_SW2_BM,
+	HAL_RX_BUF_RBM_SW3_BM,
+	HAL_RX_BUF_RBM_SW4_BM,
+	HAL_RX_BUF_RBM_SW5_BM,
+	HAL_RX_BUF_RBM_SW6_BM,
+	HAL_RX_BUF_RBM_FW_CHIP3_BM,
+	HAL_RX_BUF_RBM_SW7_BM,
+	HAL_RX_BUF_RBM_FW_CHIP4_BM,
+};
 
 void ath12k_wifi8_hal_init(struct ath12k_base *ab);
 void ath12k_wifi8_hal_ce_dst_setup(struct ath12k_base *ab,
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
index 1f1b8ec0db2b..3a9654412295 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
@@ -378,6 +378,16 @@ struct hal_tcl_regular_exit_ring {
 	__le32 rsvd0[2];
 } __packed;
 
+struct hal_wbm_release_ring {
+	struct ath12k_buffer_addr buf_addr_info;
+	__le32 info0;
+	__le32 rsvd1;
+} __packed;
+
+struct hal_wbm_buffer_ring {
+	struct ath12k_buffer_addr buf_addr_info;
+} __packed;
+
 struct hal_tx_rate_tid_info {
 	__le32 info0;
 } __packed;
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index 5233a5e13051..9ab8d9d0cd68 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -105,6 +105,38 @@ static const struct hal_srng_config hw_srng_config_template[HAL_MAX_RING_TYPES]
 		.ring_dir = HAL_SRNG_DIR_DST,
 		.max_size = HAL_TX_EXCEPTION_RING_BASE_MSB_RING_SIZE,
 	},
+	[HAL_WBM_IDLE_LINK] = {
+		.start_ring_id = HAL_SRNG_RING_ID_WBM_IDLE_LINK,
+		.max_rings = 1,
+		.entry_size = sizeof(struct hal_wbm_link_desc) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_WBM_IDLE_LINK_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_SW2WBM_RELEASE] = {
+		.start_ring_id = HAL_SRNG_RING_ID_WBM_SW0_RELEASE,
+		.max_rings = 2,
+		.entry_size = sizeof(struct hal_wbm_release_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_SW2WBM_RELEASE_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_WBM_BUF] = {
+		.start_ring_id = HAL_SRNG_RING_ID_WBM_BUF1,
+		.max_rings = 4,
+		.entry_size = sizeof(struct hal_wbm_buffer_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_WBM_BUF_RING_MAX_SIZE,
+	},
+	[HAL_WBM_IDLE_BUF] = {
+		.start_ring_id = HAL_SRNG_RING_ID_WBM_IDLE_BUF0,
+		.max_rings = 1,
+		.entry_size = sizeof(struct hal_wbm_buffer_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_WBM_IDLE_BUF_RING_MAX_SIZE,
+	},
 	[HAL_TX_COMPLETION] = {
 		.start_ring_id = HAL_SRNG_RING_ID_TQM2SW0_RELEASE,
 		.max_rings = 9,
@@ -133,6 +165,22 @@ const struct ath12k_hw_regs qcn9575_regs = {
 	/* TCL STATUS ring address */
 	.tcl_status_ring_base_lsb = 0x00001cfc,
 
+	/* WBM idle link ring address */
+	.wbm_idle_ring_base_lsb = 0x0000051c,
+	.wbm_idle_ring_misc_addr = 0x0000052c,
+	.wbm_r0_idle_list_cntl_addr = 0x00000130,
+	.wbm_r0_idle_list_size_addr = 0x00000134,
+	.wbm_scattered_ring_base_lsb = 0x00000138,
+	.wbm_scattered_ring_base_msb = 0x0000013c,
+	.wbm_scattered_desc_head_info_ix0 = 0x00000140,
+	.wbm_scattered_desc_head_info_ix1 = 0x00000144,
+	.wbm_scattered_desc_tail_info_ix0 = 0x00000148,
+	.wbm_scattered_desc_tail_info_ix1 = 0x0000014c,
+	.wbm_scattered_desc_ptr_hp_addr = 0x00000150,
+
+	/* WBM software release ring address */
+	.wbm_sw_release_ring_base_lsb = 0x0000024c,
+
 	/* REO DEST ring address */
 	.reo2_ring_base = 0x000008c0,
 	.reo1_ring_base_lsb = 0x00000848,
@@ -229,6 +277,19 @@ static int ath12k_hal_srng_create_config_qcn9575(struct ath12k_hal *hal)
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TX_EXCEPTION_RING_BASE_LSB;
 	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TX_EXCEPTION_RING_HP;
 
+	s = &hal->srng_config[HAL_WBM_IDLE_LINK];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_WBM_REG +
+			  HAL_WBM_IDLE_LINK_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_WBM_REG + HAL_WBM_IDLE_LINK_RING_HP;
+
+	s = &hal->srng_config[HAL_SW2WBM_RELEASE];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_WBM_REG +
+			  HAL_WBM_SW_RELEASE_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_WBM_REG + HAL_WBM_SW_RELEASE_RING_HP;
+	s->reg_size[0] = HAL_WBM_FW_RELEASE_RING_BASE_LSB -
+			 HAL_WBM_SW_RELEASE_RING_BASE_LSB(hal);
+	s->reg_size[1] = HAL_WBM_FW_RELEASE_RING_HP - HAL_WBM_SW_RELEASE_RING_HP;
+
 	s = &hal->srng_config[HAL_TX_COMPLETION];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TQM_REG + HAL_TQM2SW0_RELEASE_RING_BASE_LSB;
 	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TQM_REG + HAL_TQM2SW0_RELEASE_RING_HP;
@@ -236,6 +297,20 @@ static int ath12k_hal_srng_create_config_qcn9575(struct ath12k_hal *hal)
 			 HAL_TQM2SW0_RELEASE_RING_BASE_LSB;
 	s->reg_size[1] = HAL_TQM2SW1_RELEASE_RING_HP - HAL_TQM2SW0_RELEASE_RING_HP;
 
+	s = &hal->srng_config[HAL_WBM_BUF];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_WBM_REG +
+			  HAL_WBM_SW2WBM_BUFF_RELEASE1_RING_BASE_LSB;
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_WBM_REG +
+			  HAL_WBM_SW2WBM_BUFF_RELEASE1_RING_HP;
+	s->reg_size[0] = HAL_WBM_SW2WBM_BUFF_RELEASE2_RING_BASE_LSB -
+			 HAL_WBM_SW2WBM_BUFF_RELEASE1_RING_BASE_LSB;
+	s->reg_size[1] = HAL_WBM_SW2WBM_BUFF_RELEASE2_RING_HP -
+			 HAL_WBM_SW2WBM_BUFF_RELEASE1_RING_HP;
+
+	s = &hal->srng_config[HAL_WBM_IDLE_BUF];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_WBM_REG + HAL_WBM_SW_IDLE_BUF_RING_LSB;
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_WBM_REG + HAL_WBM_SW_IDLE_BUF_RING_HP;
+
 	s = &hal->srng_config[HAL_CE_SRC];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) + HAL_CE_DST_RING_BASE_LSB;
 	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) + HAL_CE_DST_RING_HP;
@@ -277,3 +352,13 @@ const struct hal_ops hal_qcn9575_ops = {
 	.ce_dst_set_desc = ath12k_wifi8_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi8_hal_ce_dst_status_get_length,
 };
+
+const struct ath12k_hw_hal_params qcn9575_hal_params = {
+	.rx_buf_rbm = HAL_RX_BUF_RBM_SW5_BM,
+	.link_desc_size = HAL_LINK_DESC_SIZE,
+	.num_mpdus_per_link_desc = HAL_NUM_MPDUS_PER_LINK_DESC,
+	.num_tx_msdus_per_link_desc = HAL_NUM_TX_MSDUS_PER_LINK_DESC,
+	.num_rx_msdus_per_link_desc = HAL_NUM_RX_MSDUS_PER_LINK_DESC,
+	.num_mpdu_links_per_queue_desc = HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC,
+	.dscp_tid_map_tbl_max_entries = HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX,
+};
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
index 5e10843962c1..ad90c89a09ef 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
@@ -9,7 +9,24 @@
 #include "../hal.h"
 #include "hal.h"
 
+/*
+ * Each DSCP-to-TID mapping table maps all 64 DSCP values (0-63) to a
+ * 3-bit TID:
+ *
+ *     64 DSCP values x 3 bits = 192 bits = 24 bytes
+ *
+ * Each TCL DSCP-to-TID map register is 32 bits (4 bytes):
+ *
+ *     24 bytes per table / 4 bytes per register = 6 registers per table
+ *
+ * QCN9575 provides 768 DSCP-to-TID map registers (n = 0..767):
+ *
+ *     QCN9575: 768 registers / 6 registers per table = 128 tables
+ */
+#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX	128
+
 extern const struct hal_ops hal_qcn9575_ops;
 extern const struct ath12k_hw_regs qcn9575_regs;
+extern const struct ath12k_hw_hal_params qcn9575_hal_params;
 
 #endif /* ATH12K_WIFI8_HAL_QCN9575_H */
