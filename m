Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577137;
	b=QYl8T7MIxHuNiDG8xtLzXuv5W0RnPiuYQBs6pTNwJSbTH3PwvsyqtD9ezU4UAanpCqK+
	 A3vawgbarjzThnKsMWgpSTaPsMNrTrKfO5ML24KVAJTLh1ccYPu8HuDpGPdoseEhGuyJ2
	 /HYXXWbomjLw+VrTiPeqPPtEObSKZcmqGSaBUVkGVeeorrv2UGXeU3MfwNNrPfqqDUG3o
	 pRUdYxlWBj2VJKYCVEYVsBjrOruyxeygHlNR7vFulbMgE3LUM1xAJCr4h6f9LoG+aiSvH
	 2ZVHpR9TCEieDGEqtuG+mGqXwchDe+DoHJdPbY4plw1I7nIvRd+LmMR91PS+3EbrcBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ty0zPMPGj+B9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=;
	b=gDbBSyvYO0bl5J6LY1cfSdARh2ZM9213yeSLKIUbKxNVLMRJ3fw2Y4uF3gLz4AaRGOWc
	 IL9hRySZDrL/fKhVYbUB3IfO0MzxgSf7gPoYUad4gfepO5tJG6VsJRDvOJNFGmxvg6Tmu
	 8bLdVOwEDvld/VGyGnHpKumltr1jLeNN9hZAh5SEplCtoFIgeordEpeEvaaAwjm4K+yYO
	 ATh6+N/OD8JZSGNcxouQc5D4oPHLHlRXuEY9wLCJE97H4Lchv9H/+PydX5JqvsAfmUc05
	 q6JpOiOFUN9WsLOKyOlCvAPUUA75sUnZf8GqzB1P379SSBJ/YMc3Kj9YKo7wwFi1IQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHxB5gRl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IMBv/RNR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FC1606A683
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FC1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHxB5gRl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IMBv/RNR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bFJV2660763
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Ty0zPMPGj+B
	9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=; b=QHxB5gRlLIpFvPHL/B1BLPvg/Ck
	0OJOal/ilkYxwMpUEM8De8MIed8cHQI/NplCibsRPCxFeupPuZay+MGaeE55Actu
	HDc/FLmyToZvml0ro+EEeK0uAtu+soMQEDWFoK52AfrIa+EGqbZlrP2PZsg6bGwh
	4JNYqxMtRMJl5DdgdEeWzFN2EWSJw3+yR9kqIZVftq/BaTg5gtJld61uSoPG51dc
	o7nz2H/cLObDWwwY57aC6KiCu2PtVqkE6NH7/dbhA2Cn+9CztreVdANqNiyqT/Oi
	FZ4hMC7pdNevMWMjo+95nUnZEDP8qMbYlwFOofevZteQppeWSkEfLZOGJmw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm312wtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:54 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so1172143c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577133; x=1798181933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ty0zPMPGj+B9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=;
        b=IMBv/RNREZgIfEaUl4jRCBgcbOjQB0NveOBfdhiGstYJ7jHqm4JBZNdxgYCtkNztiL
         bM1we7f17qJufNi1falDdAQDIw/fScRFqCrCXYlFfTYR526cJwZxzLbJeUBxaZq7tw33
         B6sWnuQwaPNfdyFLc94/Q2K5B/T+N3VHn9VOscJVDOQbv6IQJjgi0vXQ2O7bguF4sCeJ
         cNTjJmJ17xY4XQiYTIPw6Y2tcJj2DrEAQt9jrMJpucTnp3rHTbT6Aj4X2exoG7XroPOM
         oc697wdL3K1jG6wP63GJa0X3VNZZkZ241mwanGwnDTmSgjbanvqBdaNEBGENgc2+WoTB
         rqTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577133; x=1798181933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ty0zPMPGj+B9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=;
        b=u2/tqiufF/KfDLATE+dVzhq2dpH4AgoxHx/8vF3J6AprHmnd5IiltA2kbn4Zxf6VlN
         d+9kstXn/M3qH36XtMiR9goC8gSF4a5l/X0Z2hwvI9/AqiaGprg1Fw1jTslBt44NeHuJ
         k9GtcIZwcwqv56MH86AgwGShg2Gu/zhw+lexe6gZPUlw446SvgQq25A9S0W0PDFckHXk
         XUuuur5/YchNl+cSl1HWBv2H5F65rsQFq99UtmmLEpOF7u1c+X5WGpEIklQLLtyYPGVI
         5noWKpo9lEXWMj8lRR5Kab85nB3OD6hU4rFBdclfy1+Yr1fOdhiBL/kty3vi7aTCfD2z
         uNEQ==
X-Gm-Message-State: AB4q+uFjB7upe91LPe6RXmDU7edTxPK1nr7I6GMVYESf9ee/xdpjIy+9
	Pi9q4yWljwPbcOn86XuuKIQfr8a8BrZjYWPhaDv+wGcx1uoedXLCFd+cDfr/ojAS6TFE18swCRi
	V6iX3+qzIxOo/mdoOHhQWoUyHNNKN9ceEDu49rWb6+jnw3fpBg5ocoJd7EwCcnYrBL3XllA==
X-Gm-Gg: AZFdTZeBkeoPpJSa5P6XPVAtycVQyNkkYn0XgY4SnKb1bT90iAyUQ+8BLIwArLglcBr
	Igotj3FJ4GPPskkOYS/YqYzqWoIscs85COWG25K74ifeIUGPPX5Or5AQfK9u6YR/Mkc+oF0ERDe
	0R43jg5dokWFWoaum236BYxn9QrengiCRL8IqC2h/kwLwD+92sD2ZX3Mmtze6bDOMTnB2v3hBFS
	QlIkqDbJXmU4xMKPURRI8rnXqVGE67IqU4u1R5UoZ9dAcAkDRwkXNIxSXPtb9meUlRkxy0n/OBL
	zdilqYim3Z6u9qlNXeEZyviBD1rWT/ovd9Jg5X9cm/u2unEVKmspK0xxjZ/0kMH+37UBlyjt+hg
	AmaOus8+2MwdSkNX4HUagDGPPNFU8MFOEw9idRKq1Iws+PwtDcHVwHdbeX8sAo7InDeXQ1z8wxO
	QPH+0ydHzMx912v3X7wSjjMbUV1ragDrx7bDZxEcKJMOYvX2WsWec3d0vKdFS224ilEI3Q3zgra
	qL7AQ==
X-Received: by 2002:a05:701a:6946:20b0:1b7:ef66:feca with SMTP id a92af1059eb24-1bc09e42396mr3926196c88.7.1797577133133;
        Thu, 17 Dec 2026 22:58:53 -0800 (PST)
X-Received: by 2002:a05:701a:6946:20b0:1b7:ef66:feca with SMTP id a92af1059eb24-1bc09e42396mr3926178c88.7.1797577132514;
        Thu, 17 Dec 2026 22:58:52 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:51 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 3/9] wifi: ath12k: make link descriptor geometry configurable per chipset
Date: Fri, 18 Dec 2026 12:28:14 +0530
Message-ID: <20261218065820.2192534-4-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX3HF0ptmcD29d
 MQAQmVMZIxUzs/t5aTgiz/tWd4YkrlreFqLQiBmNGKhcyZT8Ov8W18zBvQxnvh6IEbRiiauqTk+
 Ddtv5uI3z1v2A6lhZoH8w55BpIWDUec=
X-Proofpoint-GUID: PsFMyK8LnTqrKSJJpL8_S356objvrykU
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24d9ae cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=zsRKbSVwQThwMyUiejsA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX2rXbYa+n9ZUh
 afo1PrvrDQ6wwJVarBNVbtZe6iPl8gRIrll6OfnUMNAZZfc1Ltmn3Q0C+pKoNfqynU5xf1oAFxs
 DMkC9mPah/d/Jjcr07apY079dpFm87TdCX1iDpimlm+WUpupuzF/ZubqbEEGYQI06dxT7RZb0Av
 WyYFhqPhWYRP+Uy6IFERGgvZKKEjHJqcYuQBlKMyxd9wBg+9drQ+umeZJlMe62Ejmcgzf2HX3C9
 vpawq+jzjSFGOEexIgNlMyf6QhU/B/I8ZdCB2ZEcEQyYrl5iVaNTq26JgVuD5NGqHX4IG+1f3l3
 mznMd67R35Co0WGJeggCLGHFk88zJxUUGlplLulUKo1qX73+CdCMDr0IaAbXGntWfsTjCDp/Wd6
 AE6YP39Yuuv6fF3okC1K1OzCDMavGFP5jRLOhKaqqs/JeX5RRdrtK5Za78t8cfc9DhbvHjBH8bw
 vk5/95niuaotGnS+dkA==
X-Proofpoint-ORIG-GUID: PsFMyK8LnTqrKSJJpL8_S356objvrykU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027

Common DP code uses fixed Wi-Fi 7 link descriptor geometry and programs
32 DSCP-to-TID tables on every chipset. The fixed geometry cannot
represent other hardware generations, and the table count ignores
chipset-specific limits.

Move descriptor geometry and DSCP table counts into ath12k_hw_hal_params
and use them in common DP setup. Preserve the Wi-Fi 7 descriptor values
and correct the programmed table counts to 48 for QCN9274, 24 for
IPQ5332 and 8 for WCN7850. Keep the Wi-Fi 7 constants in its headers.

The existing HAL parameter sharing also applies the 24-table limit to
IPQ5424 and QCN6432, which reuse ath12k_hw_hal_params_ipq5332, and the
8-table limit to QCC2072, which reuses ath12k_hw_hal_params_wcn7850.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c          | 23 ++++++++++---------
 drivers/net/wireless/ath/ath12k/hal.h         | 13 +++++------
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  6 +++++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   | 12 ++++++++++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   | 19 +++++++++++++++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  6 +++++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   | 17 ++++++++++++++
 7 files changed, 78 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index a8ef7b21c88b..b7fb1a4b8002 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -576,6 +576,7 @@ static int ath12k_dp_scatter_idle_link_desc_setup(struct ath12k_base *ab,
 						  u32 n_link_desc,
 						  u32 last_bank_sz)
 {
+	u16 link_desc_size = ab->hal.hal_params->link_desc_size;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct dp_link_desc_bank *link_desc_banks = dp->link_desc_banks;
 	struct hal_wbm_idle_scatter_list *slist = dp->scatter_list;
@@ -614,14 +615,14 @@ static int ath12k_dp_scatter_idle_link_desc_setup(struct ath12k_base *ab,
 		align_bytes = link_desc_banks[i].vaddr -
 			      link_desc_banks[i].vaddr_unaligned;
 		n_entries = (DP_LINK_DESC_ALLOC_SIZE_THRESH - align_bytes) /
-			     HAL_LINK_DESC_SIZE;
+			     link_desc_size;
 		paddr = link_desc_banks[i].paddr;
 		while (n_entries) {
 			cookie = DP_LINK_DESC_COOKIE_SET(n_entries, i);
 			ath12k_hal_set_link_desc_addr(dp->hal, scatter_buf, cookie,
 						      paddr);
 			n_entries--;
-			paddr += HAL_LINK_DESC_SIZE;
+			paddr += link_desc_size;
 			if (rem_entries) {
 				rem_entries--;
 				scatter_buf++;
@@ -726,18 +727,18 @@ static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 	int ret = 0;
 
 	n_mpdu_link_desc = (DP_NUM_TIDS_MAX * DP_AVG_MPDUS_PER_TID_MAX) /
-			   HAL_NUM_MPDUS_PER_LINK_DESC;
+			    ab->hal.hal_params->num_mpdus_per_link_desc;
 
 	n_mpdu_queue_desc = n_mpdu_link_desc /
-			    HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC;
+			    ab->hal.hal_params->num_mpdu_links_per_queue_desc;
 
 	n_tx_msdu_link_desc = (DP_NUM_TIDS_MAX * DP_AVG_FLOWS_PER_TID *
 			       DP_AVG_MSDUS_PER_FLOW) /
-			      HAL_NUM_TX_MSDUS_PER_LINK_DESC;
+			       ab->hal.hal_params->num_tx_msdus_per_link_desc;
 
 	n_rx_msdu_link_desc = (DP_NUM_TIDS_MAX * DP_AVG_MPDUS_PER_TID_MAX *
 			       DP_AVG_MSDUS_PER_MPDU) /
-			      HAL_NUM_RX_MSDUS_PER_LINK_DESC;
+			       ab->hal.hal_params->num_rx_msdus_per_link_desc;
 
 	*n_link_desc = n_mpdu_link_desc + n_mpdu_queue_desc +
 		      n_tx_msdu_link_desc + n_rx_msdu_link_desc;
@@ -758,6 +759,7 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
 			      struct hal_srng *srng, u32 n_link_desc)
 {
+	u16 link_desc_size = ab->hal.hal_params->link_desc_size;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	u32 tot_mem_sz;
 	u32 n_link_desc_bank, last_bank_sz;
@@ -767,7 +769,7 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 	int i, ret;
 	u32 cookie;
 
-	tot_mem_sz = n_link_desc * HAL_LINK_DESC_SIZE;
+	tot_mem_sz = n_link_desc * link_desc_size;
 	tot_mem_sz += HAL_LINK_DESC_ALIGN;
 
 	if (tot_mem_sz <= DP_LINK_DESC_ALLOC_SIZE_THRESH) {
@@ -819,15 +821,14 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 	for (i = 0; i < n_link_desc_bank; i++) {
 		align_bytes = link_desc_banks[i].vaddr -
 			      link_desc_banks[i].vaddr_unaligned;
-		n_entries = (link_desc_banks[i].size - align_bytes) /
-			    HAL_LINK_DESC_SIZE;
+		n_entries = (link_desc_banks[i].size - align_bytes) / link_desc_size;
 		paddr = link_desc_banks[i].paddr;
 		while (n_entries &&
 		       (desc = ath12k_hal_srng_src_get_next_entry(ab, srng))) {
 			cookie = DP_LINK_DESC_COOKIE_SET(n_entries, i);
 			ath12k_hal_set_link_desc_addr(dp->hal, desc, cookie, paddr);
 			n_entries--;
-			paddr += HAL_LINK_DESC_SIZE;
+			paddr += link_desc_size;
 		}
 	}
 
@@ -1613,7 +1614,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 		}
 	}
 
-	for (i = 0; i < HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX; i++)
+	for (i = 0; i < ab->hal.hal_params->dscp_tid_map_tbl_max_entries; i++)
 		ath12k_hal_tx_set_dscp_tid_map(ab, i);
 
 	ret = ath12k_dp_rx_alloc(ab);
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 3219a6d403d0..9ed204727f41 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -27,8 +27,6 @@ struct ath12k_base;
 #define HAL_RX_MAX_MPDU		256
 #define HAL_RX_NUM_WORDS_PER_PPDU_BITMAP	(HAL_RX_MAX_MPDU >> 5)
 
-/* TODO: 16 entries per radio times MAX_VAPS_SUPPORTED */
-#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX	32
 #define HAL_DSCP_TID_TBL_SIZE			24
 
 #define EHT_MAX_USER_INFO	4
@@ -42,12 +40,7 @@ struct ath12k_base;
 
 #define HAL_CE_REMAP_REG_BASE	(ab->ce_remap_base_addr)
 
-#define HAL_LINK_DESC_SIZE			(32 << 2)
 #define HAL_LINK_DESC_ALIGN			128
-#define HAL_NUM_MPDUS_PER_LINK_DESC		6
-#define HAL_NUM_TX_MSDUS_PER_LINK_DESC		7
-#define HAL_NUM_RX_MSDUS_PER_LINK_DESC		6
-#define HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC	12
 #define HAL_MAX_AVAIL_BLK_RES			3
 
 #define HAL_RING_BASE_ALIGN	8
@@ -1102,6 +1095,12 @@ struct hal_reo_status_header {
 struct ath12k_hw_hal_params {
 	u8 rx_buf_rbm;
 	u32 wbm2sw_cc_enable;
+	u16 link_desc_size;
+	u16 num_mpdus_per_link_desc;
+	u16 num_mpdu_links_per_queue_desc;
+	u16 num_tx_msdus_per_link_desc;
+	u16 num_rx_msdus_per_link_desc;
+	u16 dscp_tid_map_tbl_max_entries;
 };
 
 #define ATH12K_HW_REG_UNDEFINED	0xdeadbeaf
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index 949d67fe2030..eb0755ad3a73 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -14,6 +14,12 @@
 #include "hal_rx.h"
 #include "hal_rx_desc.h"
 
+#define HAL_LINK_DESC_SIZE			(32 << 2)
+#define HAL_NUM_MPDUS_PER_LINK_DESC		6
+#define HAL_NUM_TX_MSDUS_PER_LINK_DESC		7
+#define HAL_NUM_RX_MSDUS_PER_LINK_DESC		6
+#define HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC	12
+
 #define HAL_REO_QDESC_MAX_PEERID		8191
 
 /* WCSS Relative address */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 1645cc3e5c9d..9c4f9dd1d3ae 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -1062,6 +1062,12 @@ const struct ath12k_hw_hal_params ath12k_hw_hal_params_qcn9274 = {
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW2_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW3_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW4_EN,
+	.link_desc_size = HAL_LINK_DESC_SIZE,
+	.num_mpdus_per_link_desc = HAL_NUM_MPDUS_PER_LINK_DESC,
+	.num_tx_msdus_per_link_desc = HAL_NUM_TX_MSDUS_PER_LINK_DESC,
+	.num_rx_msdus_per_link_desc = HAL_NUM_RX_MSDUS_PER_LINK_DESC,
+	.num_mpdu_links_per_queue_desc = HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC,
+	.dscp_tid_map_tbl_max_entries = HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_QCN9274,
 };
 
 const struct ath12k_hw_hal_params ath12k_hw_hal_params_ipq5332 = {
@@ -1071,6 +1077,12 @@ const struct ath12k_hw_hal_params ath12k_hw_hal_params_ipq5332 = {
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW2_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW3_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW4_EN,
+	.link_desc_size = HAL_LINK_DESC_SIZE,
+	.num_mpdus_per_link_desc = HAL_NUM_MPDUS_PER_LINK_DESC,
+	.num_tx_msdus_per_link_desc = HAL_NUM_TX_MSDUS_PER_LINK_DESC,
+	.num_rx_msdus_per_link_desc = HAL_NUM_RX_MSDUS_PER_LINK_DESC,
+	.num_mpdu_links_per_queue_desc = HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC,
+	.dscp_tid_map_tbl_max_entries = HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_IPQ5332,
 };
 
 static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
index b9c2b97105fe..c92d127746bd 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
@@ -13,6 +13,25 @@
 #include "hal_rx.h"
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
+ * QCN9274 provides 288 map registers (n = 0..287), while IPQ5332 provides
+ * 144 map registers (n = 0..143):
+ *
+ *     QCN9274: 288 registers / 6 registers per table = 48 tables
+ *     IPQ5332: 144 registers / 6 registers per table = 24 tables
+ */
+#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_QCN9274	48
+#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_IPQ5332	24
+
 extern const struct hal_ops hal_qcn9274_ops;
 extern const struct ath12k_hw_regs qcn9274_v1_regs;
 extern const struct ath12k_hw_regs qcn9274_v2_regs;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 3aac7fd5c02a..6fcf3b4071e8 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -797,6 +797,12 @@ const struct ath12k_hw_hal_params ath12k_hw_hal_params_wcn7850 = {
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW2_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW3_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW4_EN,
+	.link_desc_size = HAL_LINK_DESC_SIZE,
+	.num_mpdus_per_link_desc = HAL_NUM_MPDUS_PER_LINK_DESC,
+	.num_tx_msdus_per_link_desc = HAL_NUM_TX_MSDUS_PER_LINK_DESC,
+	.num_rx_msdus_per_link_desc = HAL_NUM_RX_MSDUS_PER_LINK_DESC,
+	.num_mpdu_links_per_queue_desc = HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC,
+	.dscp_tid_map_tbl_max_entries = HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_WCN7850,
 };
 
 const struct hal_ops hal_wcn7850_ops = {
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
index 3fa919352686..6895474b98a8 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
@@ -11,6 +11,23 @@
 #include "hal_rx.h"
 #include "hal.h"
 
+/*
+ * WCN7850 supports 8 DSCP-to-TID mapping tables.
+ *
+ * One table maps all 64 DSCP values (0-63) to a 3-bit TID:
+ *
+ *     64 DSCP values x 3 bits = 192 bits = 24 bytes
+ *
+ * Each TCL DSCP-to-TID map register is 32 bits (4 bytes):
+ *
+ *     24 bytes per table / 4 bytes per register = 6 registers per table
+ *
+ * WCN7850 provides 48 DSCP-to-TID map registers (n = 0..47):
+ *
+ *     48 registers / 6 registers per table = 8 tables
+ */
+#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_WCN7850	8
+
 extern const struct hal_ops hal_wcn7850_ops;
 extern const struct ath12k_hw_regs wcn7850_regs;
 extern const struct ath12k_hal_tcl_to_wbm_rbm_map
