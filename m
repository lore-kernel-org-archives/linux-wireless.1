Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593992;
	b=s5KjjNKppGVYcHMRcvJ3yeCuenJw36h3/CcX/0IDhCkHIykxu8heiIk5k1gQxt0F0p5l
	 R8q+PbZw3zv26q53eLg0jrEnxsNnt6lTqr7OyzJA0Fvf4HwepuvUdSHMB1lGNuM4t3oL+
	 Y5QsgcwhVhnnoGMt9jmuPdtTpV9Vt4+/5R4ek6mKOzwyXrfrVmpg91pIRmJwkHPKZNjKa
	 0CTKAqRrjiUELOA3hArN73mcv8Tc8XDmE7FyODMZQ1GvpiNyV9+FQE8A3sRroqwNtjmCj
	 ae1C2PD2kySxd5NPi50w2/seVSU0pVdMxYLAAOf258q4EdM4WsMIsta6A3E0ioqkaKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GmVnD9CiwduuDRns69cAL7xplOEUAMSJKSJ3F3Bskgo=;
	b=iIbftIqbV/R9qj803UJ4L4S6pRqn+DYYNXndJjgG9LMr0CbGpKa0xXWxann6KPl7wy8O
	 VSEApTR+x/YsROhcryJj06Upf/ldB3wXpWNX0BGb6jUU2EU7G1Q30Pdpp9MTVzLS1X9lz
	 jLwd6AKZbCJjWSGGgUyitoE3lKE+bcHyIfopy+7YBvAYfq50TQbrGfWOaAPa5keBpluwt
	 Q/7ttfPCWuhm4978l03yxEnwNR3lKOh9kcukfdZzdLb8uRb1kTNEQTkwTYf/d3AK+Ng0g
	 kakd2KOiqxKI8CKXB9uk3iMhe+vTRv6Rg7Iz0nWVHx6IBjWbSJ1fAvEOK/aQqUWjKYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3XQCpy8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjZKr5K6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5B4606A337
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5B4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3XQCpy8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IjZKr5K6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5ix3189077
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GmVnD9Ciwdu
	uDRns69cAL7xplOEUAMSJKSJ3F3Bskgo=; b=V3XQCpy8Ee0kkqRfXRA05cY5/ZV
	8gJn2tRQf17FFyIbrdBvuzDtC42cBBnzLb8xF3LMpbJoNmrcP0ntmoL4dpN6C69A
	9eepV89m7JDcZZqpXyx+a0wR7TYz63BLuraVPZfwrOgWf/qkHlVAf2r+9tatuGOA
	VcZx9/V9wCrbQejuXUBsxhhjNYGGq104IcWV4aaZdlQRrcnxuzyipkKXE9hyQsjs
	IoB/jty1yVHAUdSXVI9EUy2Ux9n2c0CdYcSD2kBVs8XQBdgXO4Xds2oALhtieYcr
	a3twTFrNOEjVaYVl71GjuA7We/zCTM+Gc76kZrRlRMCdGxNsN4BJ3RpZWFw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3141db-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:51 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a486ff73aso5716091eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593990; x=1798198790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GmVnD9CiwduuDRns69cAL7xplOEUAMSJKSJ3F3Bskgo=;
        b=IjZKr5K6ZBH3YKfToT4ufEblTZJwsBNqX9+0+MwlmJ+n3WhFC6ogurhxObm/ML3tyT
         WxfpihrY7OiRz0Ln9z3Rlb1/4CLTRbIt7oHVOM7DhfXBW7g4iPnxlVvq54+X6etpUdml
         8w+CeIpiUgZLB0/P9YcgeVyWpnZJQ5Lm1P9dJ3+G5qgoGVSXhEXq4aCddC78OLfo2IdK
         X16lhiCkTQx2FuQzwKQ6vKpe+/tNobKjPuXJQyUXdlivAy/uxZxa7TD8YUUAEhqiO/Vu
         DkMHcTZ95sYSv41huEbTb+0PoeSd9bA0cVqadm/XHCnnm5tyCyGWd2hhc1nWeGDYENvG
         2IfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593990; x=1798198790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GmVnD9CiwduuDRns69cAL7xplOEUAMSJKSJ3F3Bskgo=;
        b=1fGSQ6HoLnjMDdl0kWN5gXIFgigkXJd+1Gxjm/Dh+jqyIoEtl5kGNC63UFJjG3Q/1J
         AmB99lIleGvxxMjfZf3mTo8+4lkHF83phAIP+j6ZCtQl9jADZfeOuIZqAZhndgI0Ej62
         I441ZBF9PIm0JPiVEtQm8ntdqJaL3zQRuRLzv1zxvKGUmuUnaJPMQILtdQd6thTYlKbI
         57dHfrvD0h9+N0INgdLRoOe/ZppPTSgJXwBujmuY9KagrNLP8Gr/4iwIkETl9v3VfQrA
         Dl9MuT1V00GbeM8Yggc2WDmiLEvANbO6YU2oXaRsjIe9s2/cPa6i7lDKx4sniu4Z+CQA
         32eQ==
X-Gm-Message-State: AB4q+uF4q58DuDM1irkd7m52VbjCWZlmn21Q+70YhifCmWmoAuO0CKgR
	X1M0CP5AXReVXHHmg2tAMBuKCNuaGktYAddiXMx7r95e86761m/cHowPUKEZVgLsucBVjmxpb1+
	iKxSbQWEwh+JgbiyaohmjMCf5vnEmDPiHD7Nb0MY3fGCWQYaMigjSYHTON5Ebtl9dVYzdwLcAi4
	T3Jg==
X-Gm-Gg: AZFdTZey3drqAzYSophLNIq6BrvRBD3y8ok4oN2iZ5keA+F1bjRWNS/9AqvSl2qKCYr
	WDF2O4SoBGhvI9N636BxOExnG0Eua0fOSbRWrMn7rfw6s2aDdFNvb2Znp1+kKRa0AzLjZtQ9xus
	RGsfprGAT9/STYXrusR0HrjzHkxNsfzDDQjSvOQ4xT5LGyNgbjonS69xEOAHBouqtWp1n/LUueZ
	SYIjv4e/R2xvelsT8+I+a9v+PuSRZ+cqjECaB1o/cECxhZ766Xcpjd2KNhSBIV9igByDGQEPeFy
	83ix7gBk+UCPqa91O2g6wvu46UXt8NxOmhMdAiNMZN+X9p+UqQTo+osOqwbPxZ+5yzVuOW2vK5R
	eyct68yv0Ftsf7/p/aelg8uy0AAMJpsjNRCA3ek2Zpfbu29S/AQPXh+QxswwXRVXkeF2KJYbi6H
	z2JOtJFAcN6JQciP3gKzHIvWl3DvGstgeadtibO7fw4Bii8VGpcOkj3Z96Q4E67P27DaBc8rFQT
	iE3
X-Received: by 2002:a05:7300:3082:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-38a7259eaddmr7167547eec.11.1797593990056;
        Fri, 18 Dec 2026 03:39:50 -0800 (PST)
X-Received: by 2002:a05:7300:3082:b0:386:ebc5:4747 with SMTP id 5a478bee46e88-38a7259eaddmr7167499eec.11.1797593989468;
        Fri, 18 Dec 2026 03:39:49 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:48 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 11/15] wifi: ath12k: add QCN9575 REO aging and RDI routing
Date: Fri, 18 Dec 2026 17:09:03 +0530
Message-ID: <20261218113907.2492733-12-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6fWEI32KtX7U
 q9yry+0XwIjcZckccGvuonKhjq904ohKKYz9ljINHCcRxvQrKAWVl4iDPOTu+f7yWeF1roWghpW
 8dSjWQt5lcPhNOGOwUgOVvU/J9Qq0IE=
X-Proofpoint-GUID: 6fQqeEdJC1uRK-srw5RZU3eOMzsZLYZU
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251b87 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=ual6ExHmNlvVhF2qZ3cA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9dAqtpr/E9ae
 2eugqr6BIwS2oIf2JiZgTCK43tJfQrZ4+VewWDwsyVbORCXsQsTf44MIe8T9wN3zmHiD4eiKwDK
 l8YktG+RXFtNt8eSgmIOT11+EVhAiMbYQ1HBk/NWpaRFQrbyzlhURUlD0PVGJ0EWq5ausVtlL78
 yvR/zV7womsRhluq889x6Iu6Pcw3dtNnzozJuhB9WkIdrpOZZl+M1IoPi0iEMhbMQJqWbn8161v
 GB8Q3rwNUcXZxQCwG4IOVWbU240tPGP/3JKP8slIAZloIw1Yd4dl0xduVhsH6Zf6tD/uMkaVJb+
 kCz852wxbXMI9iFPwt0qqB62kFkWvHaBPlCqq/w+OBjO8305WT/FsuOv79vJKBLX0M5NHwYx6y7
 qMtGnmnNytSt11gHRmK4/9dFiOg6WJVdBYrPV5PikG1fekS4lsWBt7Zd1Z9BWHjpcMyVGTs8ykA
 /OaB5wAWC0RIi8eZSFA==
X-Proofpoint-ORIG-GUID: 6fQqeEdJC1uRK-srw5RZU3eOMzsZLYZU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

QCN9575 uses a programmable Rx Destination Indicator (RDI) table to
route received frames. Each RDI index associates a REO destination
ring with an RX source, allowing separate routing for data and
management traffic.

Initialize firmware-owned RDI entries 14 and 15 with the firmware
destination selector and classify them as FW1 sources. Firmware
overwrites their destination mappings for its internal routing.
Exclude these entries from host data-source RX ring-selection bitmaps.

Route RDI 7 to REO2SW1 as a fallback because this datapath initializes
no REO2SW7 receive ring. Keep its data-source classification so it
uses the host data buffer pool. This fallback shares the regular RX
destination instead of providing a separate high-priority ring.

Add the QCN9575 RDI mapping table and register
ath12k_wifi8_hal_reo_hw_setup() to program its destination selectors.
Enable REO aging and configure the timeout thresholds for each access
category. Enable copying last-buffer information to all MSDU
continuation buffers while preserving the other REO control bits.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.h         |  7 ++
 .../net/wireless/ath/ath12k/wifi8/Makefile    |  1 +
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   | 42 ++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 62 +++++++++++++++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   |  6 ++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.c    | 78 +++++++++++++++++++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.h    | 13 ++++
 7 files changed, 209 insertions(+)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx.h

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 38a44c1e3c3b..dc353854a9f6 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1379,6 +1379,7 @@ struct ath12k_hal {
 	u32 hal_wbm_release_ring_tx_size;
 
 	const struct ath12k_hal_tcl_to_comp_rbm_map *tcl_to_comp_rbm_map;
+	const struct ath12k_hal_rdi_mapping *rdi_mapping;
 };
 
 /* Maps completion ring number and Return Buffer Manager Id per TCL ring */
@@ -1485,6 +1486,11 @@ enum nl80211_he_ru_alloc ath12k_he_ru_tones_to_nl80211_he_ru_alloc(u16 ru_tones)
 	return ret;
 }
 
+struct ath12k_hal_rdi_mapping {
+	u8 rd;
+	u8 source;
+};
+
 /*
  * dscp_tid_map - Default DSCP-TID mapping
  * =================
@@ -1508,6 +1514,7 @@ struct ath12k_hw_version_map {
 	const struct hal_ops *hal_ops;
 	u32 hal_desc_sz;
 	const struct ath12k_hal_tcl_to_comp_rbm_map *tcl_to_comp_rbm_map;
+	const struct ath12k_hal_rdi_mapping *rdi_mapping;
 	const struct ath12k_hw_hal_params *hal_params;
 	const struct ath12k_hw_regs *hw_regs;
 };
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/Makefile b/drivers/net/wireless/ath/ath12k/wifi8/Makefile
index 989e640c7b41..52ae9053d8e2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/Makefile
+++ b/drivers/net/wireless/ath/ath12k/wifi8/Makefile
@@ -4,6 +4,7 @@ ath12k_wifi8-y += ce.o \
 		  core.o \
 		  hal.o \
 		  hal_qcn9575.o \
+		  hal_rx.o \
 		  hw.o \
 		  mhi.o \
 		  pci.o \
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index d21ff6ee0544..f3278e2f804f 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -10,11 +10,52 @@
 #include "hal_desc.h"
 #include "hal_qcn9575.h"
 
+static const struct ath12k_hal_rdi_mapping qcn9575_rdi_mapping[HAL_WIFI8_RDI_MAP_SIZE] = {
+	{ DESTINATION_RING_CTRL_SW0,    SOURCE_RING_CTRL_DATA },    /* 0 - DP ERR */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 1 - DP REO1 */
+	{ DESTINATION_RING_CTRL_SW2,    SOURCE_RING_CTRL_DATA },    /* 2 - DP REO2 */
+	{ DESTINATION_RING_CTRL_SW3,    SOURCE_RING_CTRL_DATA },    /* 3 - DP REO3 */
+	{ DESTINATION_RING_CTRL_SW4,    SOURCE_RING_CTRL_DATA },    /* 4 - DP REO4 */
+	{ DESTINATION_RING_CTRL_SW5,    SOURCE_RING_CTRL_DATA },    /* 5 - DP REO5 */
+	{ DESTINATION_RING_CTRL_SW6,    SOURCE_RING_CTRL_DATA },    /* 6 - DP REO6 */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },  /* 7 - DP HP fallback */
+	{ DESTINATION_RING_CTRL_SW8,    SOURCE_RING_CTRL_MGMT },    /* 8 - MGMT ERR */
+	{ DESTINATION_RING_CTRL_SW9,    SOURCE_RING_CTRL_MGMT },    /* 9 - MGMT RX */
+	{ DESTINATION_RING_CTRL_SW11,   SOURCE_RING_CTRL_MGMT },    /* 10 - MGMT HP */
+	{ DESTINATION_RING_CTRL_RSVD_1, SOURCE_RING_CTRL_UNUSED_1 }, /* 11 - Reserved */
+	{ DESTINATION_RING_CTRL_RSVD_2, SOURCE_RING_CTRL_UNUSED_1 }, /* 12 - Reserved */
+	{ DESTINATION_RING_CTRL_RSVD_3, SOURCE_RING_CTRL_UNUSED_1 }, /* 13 - Reserved */
+
+	/*
+	 * Firmware owns RDI 14 and 15 and overwrites their destination
+	 * mappings for its internal routing.
+	 */
+	{ DESTINATION_RING_CTRL_FW, SOURCE_RING_CTRL_FW1 },  /* 14 - Firmware-owned */
+	{ DESTINATION_RING_CTRL_FW, SOURCE_RING_CTRL_FW1 },  /* 15 - Firmware-owned */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 16 */
+	{ DESTINATION_RING_CTRL_SW2,    SOURCE_RING_CTRL_DATA },    /* 17 */
+	{ DESTINATION_RING_CTRL_SW3,    SOURCE_RING_CTRL_DATA },    /* 18 */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 19 */
+	{ DESTINATION_RING_CTRL_SW2,    SOURCE_RING_CTRL_DATA },    /* 20 */
+	{ DESTINATION_RING_CTRL_SW3,    SOURCE_RING_CTRL_DATA },    /* 21 */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 22 */
+	{ DESTINATION_RING_CTRL_SW2,    SOURCE_RING_CTRL_DATA },    /* 23 */
+	{ DESTINATION_RING_CTRL_SW3,    SOURCE_RING_CTRL_DATA },    /* 24 */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 25 */
+	{ DESTINATION_RING_CTRL_SW2,    SOURCE_RING_CTRL_DATA },    /* 26 */
+	{ DESTINATION_RING_CTRL_SW3,    SOURCE_RING_CTRL_DATA },    /* 27 */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 28 */
+	{ DESTINATION_RING_CTRL_SW2,    SOURCE_RING_CTRL_DATA },    /* 29 */
+	{ DESTINATION_RING_CTRL_SW3,    SOURCE_RING_CTRL_DATA },    /* 30 */
+	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 31 */
+};
+
 static const struct ath12k_hw_version_map ath12k_wifi8_hw_ver_map[] = {
 	[ATH12K_HW_QCN9575_HW20] = {
 		.hw_regs = &qcn9575_regs,
 		.hal_ops = &hal_qcn9575_ops,
 		.hal_params = &qcn9575_hal_params,
+		.rdi_mapping = qcn9575_rdi_mapping,
 	},
 };
 
@@ -28,6 +69,7 @@ void ath12k_wifi8_hal_init(struct ath12k_base *ab)
 	hal->regs = ath12k_wifi8_hw_ver_map[hw_rev].hw_regs;
 	hal->ops = ath12k_wifi8_hw_ver_map[hw_rev].hal_ops;
 	hal->hal_params = ath12k_wifi8_hw_ver_map[hw_rev].hal_params;
+	hal->rdi_mapping = ath12k_wifi8_hw_ver_map[hw_rev].rdi_mapping;
 }
 
 static unsigned int ath12k_wifi8_hal_reo1_ring_id_offset(struct ath12k_hal *hal)
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index 565d039b9651..bab41c565499 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -9,6 +9,7 @@
 #include "../core.h"
 #include "../hal.h"
 #include "hal_desc.h"
+#include "hal_rx.h"
 
 #define HAL_LINK_DESC_NUM_ENTRIES		32
 #define HAL_LINK_DESC_ENTRY_SIZE_BYTES		8
@@ -94,6 +95,18 @@
 
 #define HAL_REO1_RING_TP_OFFSET			(HAL_REO1_RING_TP - HAL_REO1_RING_HP)
 
+/* REO DEST RING CTRL AP IX registers */
+#define HAL_REO1_GEN_ENABLE				0x00000000
+#define HAL_REO1_DEST_RING_CTRL_AP_IX_0		0x00001be0
+#define HAL_REO1_DEST_RING_CTRL_AP_IX_1		0x00001be4
+#define HAL_REO1_DEST_RING_CTRL_AP_IX_2		0x00001be8
+#define HAL_REO1_DEST_RING_CTRL_AP_IX_3		0x00001bec
+#define HAL_REO1_DEST_RING_CTRL_AP_IX_4		0x00001bf0
+#define HAL_REO1_DEST_RING_CTRL_AP_IX_5		0x00001bf4
+
+#define HAL_REO_IX_FIELD_WIDTH			5
+#define HAL_REO_NUM_RDI_ENTRIES			32
+
 /* REO CMD R2 address */
 #define HAL_REO_CMD_HP				0x00003020
 
@@ -174,7 +187,10 @@
 #define HAL_REO1_RING_PRDR_INT_SETUP_BATCH_COUNTER_THOLD GENMASK(14, 0)
 #define HAL_REO1_RING_MSI1_BASE_MSB_MSI1_ENABLE		BIT(8)
 #define HAL_REO1_RING_MSI1_BASE_MSB_ADDR		GENMASK(7, 0)
+#define HAL_REO1_MISC_CTL_LAST_BUF_INFO_COPY_EN		BIT(5)
 
+#define HAL_REO1_GEN_ENABLE_AGING_LIST_ENABLE		BIT(2)
+#define HAL_REO1_GEN_ENABLE_AGING_FLUSH_ENABLE		BIT(3)
 #define HAL_REO_REO2SW1_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
 #define HAL_REO_REO2SW6_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
 #define HAL_REO_SW2REO_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
@@ -200,6 +216,12 @@
 #define HAL_WBM_IDLE_BUF_RING_MAX_SIZE			GENMASK(19, 0)
 #define HAL_WBM_BUF_RING_MAX_SIZE			GENMASK(19, 0)
 
+/* REO routing and aging */
+#define HAL_WIFI8_RDI_MAP_SIZE		32
+
+#define HAL_DEFAULT_BE_BK_VI_REO_TIMEOUT_USEC	(100 * 1000)
+#define HAL_DEFAULT_VO_REO_TIMEOUT_USEC		(40 * 1000)
+
 /**
  * enum hal_wifi8_rx_buf_return_buf_manager - manager for returned rx buffers
  *
@@ -244,6 +266,46 @@ enum hal_wifi8_rx_buf_return_buf_manager {
 	HAL_RX_BUF_RBM_FW_CHIP4_BM,
 };
 
+/*
+ * Rx Destination Indicator (RDI) indexes the QCN9575 receive routing table.
+ * Each entry pairs a REO destination-ring selector with an RX source
+ * selector. Destinations are programmed in HAL_REO1_DEST_RING_CTRL_AP_IX_*
+ * registers; sources group RDI indexes into bitmaps for HTT RX ring
+ * configuration.
+ *
+ * These enums encode selectors, not RDI indexes. For example, RDI 8 maps
+ * to SW8 and the management source.
+ */
+enum rdi_based_destination_ring_selection {
+	DESTINATION_RING_CTRL_SW0,
+	DESTINATION_RING_CTRL_SW1,
+	DESTINATION_RING_CTRL_SW2,
+	DESTINATION_RING_CTRL_SW3,
+	DESTINATION_RING_CTRL_SW4,
+	DESTINATION_RING_CTRL_RELEASE,
+	DESTINATION_RING_CTRL_FW,
+	DESTINATION_RING_CTRL_SW5,
+	DESTINATION_RING_CTRL_SW6,
+	DESTINATION_RING_CTRL_SW7,
+	DESTINATION_RING_CTRL_SW8,
+	DESTINATION_RING_CTRL_SW9,
+	DESTINATION_RING_CTRL_RSVD_1,
+	DESTINATION_RING_CTRL_RSVD_2,
+	DESTINATION_RING_CTRL_RSVD_3,
+	DESTINATION_RING_CTRL_FW_MGMT,
+	DESTINATION_RING_CTRL_SW10,
+	DESTINATION_RING_CTRL_SW11,
+};
+
+enum rdi_based_source_ring_selection {
+	SOURCE_RING_CTRL_DATA,
+	SOURCE_RING_CTRL_FW1,
+	SOURCE_RING_CTRL_UNUSED_1,
+	SOURCE_RING_CTRL_UNUSED_2,
+	SOURCE_RING_CTRL_MGMT,
+	SOURCE_RING_CTRL_FW2,
+};
+
 void ath12k_wifi8_hal_init(struct ath12k_base *ab);
 void ath12k_wifi8_hal_ce_dst_setup(struct ath12k_base *ab,
 				   struct hal_srng *srng, int ring_num);
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index f5c3da39fac2..ff6f61f6d65a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -183,6 +183,7 @@ const struct ath12k_hw_regs qcn9575_regs = {
 
 	/* REO DEST ring address */
 	.reo2_ring_base = 0x000008c0,
+	.reo1_misc_ctrl_addr = 0x0000198c,
 	.reo1_sw_cookie_cfg0 = 0x0000006c,
 	.reo1_sw_cookie_cfg1 = 0x00000070,
 	.reo1_qdesc_lut_base0 = 0x00000074,
@@ -199,6 +200,10 @@ const struct ath12k_hw_regs qcn9575_regs = {
 	.reo1_ring_msi1_base_lsb = 0x00000890,
 	.reo1_ring_msi1_base_msb = 0x00000894,
 	.reo1_ring_msi1_data = 0x00000898,
+	.reo1_aging_thres_ix0 = 0x00001918,
+	.reo1_aging_thres_ix1 = 0x0000191c,
+	.reo1_aging_thres_ix2 = 0x00001920,
+	.reo1_aging_thres_ix3 = 0x00001924,
 
 	/* REO Reinject ring address */
 	.sw2reo_ring_base = 0x00000344,
@@ -366,6 +371,7 @@ const struct hal_ops hal_qcn9575_ops = {
 	.get_idle_link_rbm = ath12k_wifi8_hal_get_idle_link_rbm,
 	.reo_init_cmd_ring = ath12k_hal_reo_init_cmd_ring_tlv64,
 	.tx_configure_bank_register = ath12k_wifi8_hal_tx_configure_bank_register,
+	.reo_hw_setup = ath12k_wifi8_hal_reo_hw_setup,
 };
 
 const struct ath12k_hw_hal_params qcn9575_hal_params = {
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
new file mode 100644
index 000000000000..a5b6497139de
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: BSD-3-Clause-Clear
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "../debug.h"
+#include "../hif.h"
+#include "hal.h"
+#include "hal_rx.h"
+
+static void ath12k_wifi8_reo_dest_ring_ctrl_setup(struct ath12k_base *ab,
+						  u32 start, u32 end, u32 reg_addr)
+{
+	const struct ath12k_hal_rdi_mapping *rdi_mapping;
+	struct ath12k_hal *hal;
+	u32 reo_base;
+	u32 hash_map;
+	u8 shift;
+	u8 i;
+
+	hal = &ab->hal;
+	rdi_mapping = hal->rdi_mapping;
+	reo_base = HAL_SEQ_WCSS_UMAC_REO_REG(hal);
+	hash_map = 0;
+	shift = 0;
+
+	for (i = start; i <= end; i++, shift += HAL_REO_IX_FIELD_WIDTH)
+		hash_map |= rdi_mapping[i].rd << shift;
+
+	ath12k_hif_write32(ab, reo_base + reg_addr, hash_map);
+}
+
+void ath12k_wifi8_hal_reo_hw_setup(struct ath12k_base *ab)
+{
+	u32 stride = sizeof(u32) * BITS_PER_BYTE / HAL_REO_IX_FIELD_WIDTH;
+	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal);
+	struct ath12k_hal *hal = &ab->hal;
+	static const u32 ix_regs[] = {
+		HAL_REO1_DEST_RING_CTRL_AP_IX_0,
+		HAL_REO1_DEST_RING_CTRL_AP_IX_1,
+		HAL_REO1_DEST_RING_CTRL_AP_IX_2,
+		HAL_REO1_DEST_RING_CTRL_AP_IX_3,
+		HAL_REO1_DEST_RING_CTRL_AP_IX_4,
+		HAL_REO1_DEST_RING_CTRL_AP_IX_5,
+	};
+	u32 start, end, val;
+	int j;
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_GEN_ENABLE);
+
+	val |= u32_encode_bits(1, HAL_REO1_GEN_ENABLE_AGING_LIST_ENABLE) |
+	       u32_encode_bits(1, HAL_REO1_GEN_ENABLE_AGING_FLUSH_ENABLE);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_GEN_ENABLE, val);
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_MISC_CTRL_ADDR(hal));
+
+	/* Copy last-buffer information to all MSDU continuation buffers. */
+	val |= HAL_REO1_MISC_CTL_LAST_BUF_INFO_COPY_EN;
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_MISC_CTRL_ADDR(hal), val);
+
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_AGING_THRESH_IX_0(hal),
+			   HAL_DEFAULT_BE_BK_VI_REO_TIMEOUT_USEC);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_AGING_THRESH_IX_1(hal),
+			   HAL_DEFAULT_BE_BK_VI_REO_TIMEOUT_USEC);
+
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_AGING_THRESH_IX_2(hal),
+			   HAL_DEFAULT_BE_BK_VI_REO_TIMEOUT_USEC);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_AGING_THRESH_IX_3(hal),
+			   HAL_DEFAULT_VO_REO_TIMEOUT_USEC);
+
+	for (j = 0; j < ARRAY_SIZE(ix_regs); j++) {
+		start = j * stride;
+		end = min_t(u32, start + stride - 1,
+			    HAL_REO_NUM_RDI_ENTRIES - 1);
+		ath12k_wifi8_reo_dest_ring_ctrl_setup(ab, start, end,
+						      ix_regs[j]);
+	}
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.h
new file mode 100644
index 000000000000..e764d9a1f221
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_WIFI8_HAL_RX_H
+#define ATH12K_WIFI8_HAL_RX_H
+
+struct ath12k_base;
+
+void ath12k_wifi8_hal_reo_hw_setup(struct ath12k_base *ab);
+
+#endif /* ATH12K_WIFI8_HAL_RX_H */
