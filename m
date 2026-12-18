Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593968;
	b=yVGoZV0ZfnyeyRdL9Wm21xU4AvEAij6JKonfVBahUk3bdSY/OrA/vqi6UYoIaLRyD/dz
	 InUNpdZ4HoXMHnafVuJMU99qiQQ27jhciZKAgkPDbWkZxLGCEby5a5CrlQGYrM5apxQAs
	 w8gpqDJmb2sHfi7jlrRTL6sfQ0vr4zkmH+GIG4UVHd1asMhUyTHzZ+DoSyTDVNSLfF1j9
	 uXgQITPhq+tn8IwaO3z8Eofa3JrQSDoMNyVgYtZ0iUTkUMqq8LQuD22C7+fc04rXWJTlD
	 ctH7skN3H1R5evUjvKsjGJPTkQS13IAQEGGS5ytdAiC1m4hMePzVSkz80w5F5I8uMIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgk60qGIUfWhlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=;
	b=zkQK9m+D/FHZ1r+xil+/0xPj4brWbWUMGCpp/KyW9WX8D5f2BKdbiBmbVOWZVLt22qLS
	 LGqiyJWsl6UkhNgU+hus6hQp80I7bhA9U4cUL9W9e6QGJVJ89xz+zsGQiQqwdaE/fDh9z
	 UpaqCGF8AyHFa/mNzFLjpu2A6dqDGOZ4Jqxr6nDius9dG4Cs6xCHyTfuLRZZmVapkzNuZ
	 151bn+itasx+L6pd9M+WyFn4lkokDFM3T8zOjdKNKmXO8epJw5amUkxZh7v90k936H4bi
	 rJdU0knbDGbbjRKaYlhi6bpWK++MmfuCzH76Z2Yp4kGm5Yre3tgpgBYXFP9SoMrXUJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=biEv0Job;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iidb0how;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20030606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20030606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=biEv0Job;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iidb0how
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QF2m1472715
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgk60qGIUfW
	hlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=; b=biEv0JobQyOowUK7nGsUg9WatZB
	BpXsWORZsmkUtyWt6xSxZQTludQdZgzrpU+Ig8uSGqqWZWJQo1Qx9wAlPb6Ayr5o
	BP9qCnKuyQSWIKQzjQIkWR3pKDru47YjMlBR4pL9UFogF+nzZhxpJ8WsBlTgqnHA
	yWDSeFJU48+gNy5xZKNNbwM3/2gT0cXBH6eDdBwZlnHPZz85WxNaZ1CASqnQJNY9
	CYEBLlWAVLYVtxlHDrbwy2Ts5fOvZNhPXJlfBh8ZFuH81QgyBrzYYGreU3amThoy
	BGDsaUn56FDZZMtuCzeuwEFzpreN2JyHsV5VxZv85Wyh1b/HuJOnJx9w4vQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a37y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so639006eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593967; x=1798198767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgk60qGIUfWhlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=;
        b=iidb0how7pqL972Vwr+loEjfT52WhQykIb/OEEvXOlTXtiGEH3vvQcVHDilUQ5Hgg7
         oVR5D/KSxKCLtojMqM5Rugv6cm7o3qhBjuWIA53B+iWs0Yvy7ia5K7QmXOugUaFMUAm3
         dRjH/P4z1bXqpYbelzTIjfs5qD9beM15Q0b2CThL6pTtFzDBsXfgZixW/MAIPnn8A4sx
         pYAt9w7JjimuFre+bMpufTl43rnjoj5qF4UTMtrJX6L7NKd6WYibkA2ZIiKxBpIkrYG2
         9vo59BbuXJQhP0J1MMgp9kJfSqgw4pDG/9qHF9VOQE17K86yi+IThHFVJa4blQy/HRWF
         u1qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593967; x=1798198767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgk60qGIUfWhlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=;
        b=K1KO4WkSUPL8qjcc8f5nvom3kMbvbkenZL6HKSABOfIx6UGhkTJwtmOkVDduIBIpTS
         u1LCu1h5y5Spzm2M4KGE+DGc4rz9pVC8lwZUTAPXr398QAJiDNt6tADQg09uzKSOnvRF
         pla1XAUIdzIfVeH1b/LLMouIIza5prWHMvgqUmhj5tzGqBzcGNTosXWjnS/oSyQ8xmpP
         5VYY/AvD9Tx8/n0OzbNs6wkknsSSQidBiOcIlttQNIEe5LxidsjXpsqcBMPz+V7TBQeZ
         GdYucAOcqV21PMh+46QWAN/cBUqbyOFMiomJl/E+ANdxNxRQAA05zOgSEJesp0e+pcrd
         UOLQ==
X-Gm-Message-State: AB4q+uGih8IRmX8VO0Lq/GmsFY5Hrn2nxtkwR55+eIsI7cBCb124gwDJ
	6087VCtYdTlkSxYxoLP3CyZo8hNInDTIfu4dyLmzXHfBZ1UVtwtHhOusfxcRfmXwZUp/r8zyFYd
	qveSAys7TuIPRNAlj8UTgagmKFSHUuKpC9Sw/8Cr3yOZKIoVdX2KPFpz0lPJCDFcwj2X5j80ZOm
	D0XQ==
X-Gm-Gg: AZFdTZdPwvktj39y+FGYPSsQ2oucTQ/QcY7ttncBNuWloyvbUTEzhuSXrH/2v49bZmC
	o9Y39+Rnd5gqvwOdk6j7YT01HXcVICKytKkoLHQRxgaubvw2rPgP3m4aP3/vn4Z1hddKYpgKU6y
	97YmU2J9Y7JmoAhflVvNYohpwj9j60Cy8lfd+zaxo9f5vz+voylf6HGFhu5fu7iroMIZJip3uq6
	m8iAZjvnFe4crcuTf6HOGRfznZK+hd/0j5R/pm8DpxPjtAQswVYV/zjLBu/pe2ql1NA7SDjAqe/
	xNhfDYSB0JeFqFZL1ECt7TuPSgMJ1cnXEV4TbTmSXv5GWr5idCvWWETgZni+QAvqym203z1fpM3
	6tjkTJ5jzfZizjvHfZcOPgngEnB9zNsCTyAnNsLGyOVw3RSFUk65JFXYqX0ivFllJyXvwbQXz6+
	uINbg+D7703ptbGcCjTI+zu+N98VV2RmC2+xCtkt3ASCcn184t0R6VRZYMEUzC7KHAklU1nUT89
	SLM
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr9535028eec.8.1797593966458;
        Fri, 18 Dec 2026 03:39:26 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr9535001eec.8.1797593965746;
        Fri, 18 Dec 2026 03:39:25 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:25 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 02/15] wifi: ath12k: move register-table accessors to common HAL
Date: Fri, 18 Dec 2026 17:08:54 +0530
Message-ID: <20261218113907.2492733-3-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXzuZ65KhPFFcc
 PZ1gKDrGHN/RHfINN/tfeQU+ee2lZOys8Fi4W1S6ceVlh+1I7DpoLi4iNg/iYuggo+0rSpZT7+D
 1rXCUo5nDp9hXK01WNRfmktO0VQfzus81tXOEVFWd8MmQVKHZjYO/BAFAbVQLswrGBbuvdxw5rb
 wkW6IWDxpnTmjcu8rBHiMCQLtCqUClIUjyf9s3EdAqRl/Emzn0rQNq/gCHv95EFswX4rm5RGo5L
 pP1KGMwGLBrgfLfpYteBI7+tnEPvItH9KTijWelKOv+dzuXi5SwP0VHMCOKO5EJdpAjvBiNqNcs
 VsW46OhZG/N8YmPWlSDTRhiThDrMK+DaxhxC1yV4UhhT1zaugOgNkCR6pTi1eLVtJO+/MThr7QF
 oClU5CqONIOeHMHne8ag7tKCBMiVgzc2TPr+cmEzIqS0C2F+OI1f6mOlagClvBnl8gwA4CjXNnU
 T6aIH/DNxWvjiAKWuwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/ZbrRT1w7bzi
 UtX0M0hPzCe74X44Tb+BdKroaj2OmouDOZy86cW/f+yM8wdDim2BsLry/uSKazK9wXbYAeThQ4O
 HvoJv1tFBBojWMsDlB2l//UFTd0n0To=
X-Proofpoint-ORIG-GUID: 8BHhm3OaBv05BO0z8NTAlEi4kK-ugmZf
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251b6f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=mHTJEncLIhPrJFQOezYA:9 a=7MSmUm1ia6U5tcmn:21 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 8BHhm3OaBv05BO0z8NTAlEi4kK-ugmZf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

Wi-Fi 7 and Wi-Fi 8 define accessors for the same hardware
register table in separate headers. This duplicates the runtime
selection already provided by ath12k_hw_regs.

Move all register-table accessors from the generation headers to
the common HAL header, including the existing Wi-Fi 7 accessors.
Move the identical TCL offset helpers that depend only on these
accessors as well. Preserve their expressions and argument
evaluation. Register-table values and callers are unchanged.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.h       |  99 ++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal.h | 139 --------------------
 drivers/net/wireless/ath/ath12k/wifi8/hal.h |  67 ----------
 3 files changed, 99 insertions(+), 206 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 63d662153b66..3434093ca4ab 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1188,6 +1188,105 @@ struct ath12k_hw_regs {
 	u32 unified_fw_board_id_reg;
 };
 
+/* Accessors for the hardware register table. */
+
+/* CE registers */
+#define HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal)	((hal)->regs->umac_ce0_src_reg_base)
+#define HAL_SEQ_WCSS_UMAC_CE0_DST_REG(hal)	((hal)->regs->umac_ce0_dest_reg_base)
+#define HAL_SEQ_WCSS_UMAC_CE1_SRC_REG(hal)	((hal)->regs->umac_ce1_src_reg_base)
+#define HAL_SEQ_WCSS_UMAC_CE1_DST_REG(hal)	((hal)->regs->umac_ce1_dest_reg_base)
+
+/* TCL registers */
+#define HAL_TCL1_RING_BASE_LSB(hal)		((hal)->regs->tcl1_ring_base_lsb)
+#define HAL_TCL1_RING_BASE_MSB(hal)		((hal)->regs->tcl1_ring_base_msb)
+#define HAL_TCL1_RING_ID(hal)			((hal)->regs->tcl1_ring_id)
+#define HAL_TCL1_RING_MISC(hal)			((hal)->regs->tcl1_ring_misc)
+#define HAL_TCL1_RING_TP_ADDR_LSB(hal)		((hal)->regs->tcl1_ring_tp_addr_lsb)
+#define HAL_TCL1_RING_TP_ADDR_MSB(hal)		((hal)->regs->tcl1_ring_tp_addr_msb)
+#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(hal) \
+	((hal)->regs->tcl1_ring_consumer_int_setup_ix0)
+#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(hal) \
+	((hal)->regs->tcl1_ring_consumer_int_setup_ix1)
+#define HAL_TCL1_RING_MSI1_BASE_LSB(hal)	((hal)->regs->tcl1_ring_msi1_base_lsb)
+#define HAL_TCL1_RING_MSI1_BASE_MSB(hal)	((hal)->regs->tcl1_ring_msi1_base_msb)
+#define HAL_TCL1_RING_MSI1_DATA(hal)		((hal)->regs->tcl1_ring_msi1_data)
+#define HAL_TCL2_RING_BASE_LSB(hal)		((hal)->regs->tcl2_ring_base_lsb)
+#define HAL_TCL_RING_BASE_LSB(hal)		((hal)->regs->tcl_ring_base_lsb)
+#define HAL_TCL1_RING_MSI1_BASE_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MSI1_BASE_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_MSI1_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MSI1_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_MSI1_DATA_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MSI1_DATA(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_ID_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_ID(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_CONSR_INT_SETUP_IX0_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_CONSR_INT_SETUP_IX1_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_TP_ADDR_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_TP_ADDR_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_TP_ADDR_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_TP_ADDR_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_MISC_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MISC(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL_STATUS_RING_BASE_LSB(hal)	((hal)->regs->tcl_status_ring_base_lsb)
+
+/* REO registers */
+#define HAL_REO1_MISC_CTRL_ADDR(hal)		((hal)->regs->reo1_misc_ctrl_addr)
+#define HAL_REO1_QDESC_ADDR(hal)		((hal)->regs->reo1_qdesc_addr)
+#define HAL_REO1_QDESC_MAX_PEERID(hal)		((hal)->regs->reo1_qdesc_max_peerid)
+#define HAL_REO1_SW_COOKIE_CFG0(hal)		((hal)->regs->reo1_sw_cookie_cfg0)
+#define HAL_REO1_SW_COOKIE_CFG1(hal)		((hal)->regs->reo1_sw_cookie_cfg1)
+#define HAL_REO1_QDESC_LUT_BASE0(hal)		((hal)->regs->reo1_qdesc_lut_base0)
+#define HAL_REO1_QDESC_LUT_BASE1(hal)		((hal)->regs->reo1_qdesc_lut_base1)
+#define HAL_REO1_RING_BASE_LSB(hal)		((hal)->regs->reo1_ring_base_lsb)
+#define HAL_REO1_RING_BASE_MSB(hal)		((hal)->regs->reo1_ring_base_msb)
+#define HAL_REO1_RING_ID(hal)			((hal)->regs->reo1_ring_id)
+#define HAL_REO1_RING_MISC(hal)			((hal)->regs->reo1_ring_misc)
+#define HAL_REO1_RING_HP_ADDR_LSB(hal)		((hal)->regs->reo1_ring_hp_addr_lsb)
+#define HAL_REO1_RING_HP_ADDR_MSB(hal)		((hal)->regs->reo1_ring_hp_addr_msb)
+#define HAL_REO1_RING_PRODUCER_INT_SETUP(hal) ((hal)->regs->reo1_ring_producer_int_setup)
+#define HAL_REO1_RING_MSI1_BASE_LSB(hal)	((hal)->regs->reo1_ring_msi1_base_lsb)
+#define HAL_REO1_RING_MSI1_BASE_MSB(hal)	((hal)->regs->reo1_ring_msi1_base_msb)
+#define HAL_REO1_RING_MSI1_DATA(hal)		((hal)->regs->reo1_ring_msi1_data)
+#define HAL_REO2_RING_BASE_LSB(hal)		((hal)->regs->reo2_ring_base)
+#define HAL_REO1_AGING_THRESH_IX_0(hal)		((hal)->regs->reo1_aging_thres_ix0)
+#define HAL_REO1_AGING_THRESH_IX_1(hal)		((hal)->regs->reo1_aging_thres_ix1)
+#define HAL_REO1_AGING_THRESH_IX_2(hal)		((hal)->regs->reo1_aging_thres_ix2)
+#define HAL_REO1_AGING_THRESH_IX_3(hal)		((hal)->regs->reo1_aging_thres_ix3)
+#define HAL_REO_SW0_RING_BASE_LSB(hal)		((hal)->regs->reo2_sw0_ring_base)
+#define HAL_REO_CMD_RING_BASE_LSB(hal)		((hal)->regs->reo_cmd_ring_base)
+#define HAL_SW2REO_RING_BASE_LSB(hal)		((hal)->regs->sw2reo_ring_base)
+#define HAL_SW2REO1_RING_BASE_LSB(hal)		((hal)->regs->sw2reo1_ring_base)
+#define HAL_REO_STATUS_RING_BASE_LSB(hal)	((hal)->regs->reo_status_ring_base)
+
+/* WBM registers */
+#define HAL_WBM_PPE_RELEASE_RING_BASE_LSB(hal)	((hal)->regs->ppe_rel_ring_base)
+#define HAL_WBM_IDLE_LINK_RING_BASE_LSB(hal)	((hal)->regs->wbm_idle_ring_base_lsb)
+#define HAL_WBM_IDLE_LINK_RING_MISC_ADDR(hal)	((hal)->regs->wbm_idle_ring_misc_addr)
+#define HAL_WBM_R0_IDLE_LIST_CONTROL_ADDR(hal)	((hal)->regs->wbm_r0_idle_list_cntl_addr)
+#define HAL_WBM_R0_IDLE_LIST_SIZE_ADDR(hal)	((hal)->regs->wbm_r0_idle_list_size_addr)
+#define HAL_WBM_SCATTERED_RING_BASE_LSB(hal)	((hal)->regs->wbm_scattered_ring_base_lsb)
+#define HAL_WBM_SCATTERED_RING_BASE_MSB(hal)	((hal)->regs->wbm_scattered_ring_base_msb)
+#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX0(hal) \
+	((hal)->regs->wbm_scattered_desc_head_info_ix0)
+#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX1(hal) \
+	((hal)->regs->wbm_scattered_desc_head_info_ix1)
+#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX0(hal) \
+	((hal)->regs->wbm_scattered_desc_tail_info_ix0)
+#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX1(hal) \
+	((hal)->regs->wbm_scattered_desc_tail_info_ix1)
+#define HAL_WBM_SCATTERED_DESC_PTR_HP_ADDR(hal) \
+	((hal)->regs->wbm_scattered_desc_ptr_hp_addr)
+#define HAL_WBM_SW_RELEASE_RING_BASE_LSB(hal) ((hal)->regs->wbm_sw_release_ring_base_lsb)
+#define HAL_WBM_SW1_RELEASE_RING_BASE_LSB(hal) \
+	((hal)->regs->wbm_sw1_release_ring_base_lsb)
+#define HAL_WBM0_RELEASE_RING_BASE_LSB(hal)	((hal)->regs->wbm0_release_ring_base_lsb)
+#define HAL_WBM1_RELEASE_RING_BASE_LSB(hal)	((hal)->regs->wbm1_release_ring_base_lsb)
+
 /* HAL context to be used to access SRNG APIs (currently used by data path
  * and transport (CE) modules)
  */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index eb0755ad3a73..4764fb4144d6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -27,14 +27,6 @@
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0x00a00000
 #define HAL_SEQ_WCSS_UMAC_REO_REG		0x00a38000
 #define HAL_SEQ_WCSS_UMAC_TCL_REG		0x00a44000
-#define HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) \
-	((hal)->regs->umac_ce0_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE0_DST_REG(hal) \
-	((hal)->regs->umac_ce0_dest_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_SRC_REG(hal) \
-	((hal)->regs->umac_ce1_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_DST_REG(hal) \
-	((hal)->regs->umac_ce1_dest_reg_base)
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00a34000
 
 #define HAL_TCL_SW_CONFIG_BANK_ADDR		0x00a4408c
@@ -43,53 +35,6 @@
 #define HAL_TCL1_RING_CMN_CTRL_REG		0x00000020
 #define HAL_TCL1_RING_DSCP_TID_MAP		0x00000240
 
-#define HAL_TCL1_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_base_lsb)
-#define HAL_TCL1_RING_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_base_msb)
-#define HAL_TCL1_RING_ID(hal)		((hal)->regs->tcl1_ring_id)
-#define HAL_TCL1_RING_MISC(hal) \
-	((hal)->regs->tcl1_ring_misc)
-#define HAL_TCL1_RING_TP_ADDR_LSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_lsb)
-#define HAL_TCL1_RING_TP_ADDR_MSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_msb)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix0)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix1)
-#define HAL_TCL1_RING_MSI1_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_lsb)
-#define HAL_TCL1_RING_MSI1_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_msb)
-#define HAL_TCL1_RING_MSI1_DATA(hal) \
-	((hal)->regs->tcl1_ring_msi1_data)
-#define HAL_TCL2_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl2_ring_base_lsb)
-#define HAL_TCL_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl_ring_base_lsb)
-
-#define HAL_TCL1_RING_MSI1_BASE_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_BASE_MSB_OFFSET(hal)	({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_DATA_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_DATA(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_ID_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_ID(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX0_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX1_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MISC_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MISC(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00002000
 #define HAL_TCL1_RING_TP			0x00002004
@@ -100,8 +45,6 @@
 		(HAL_TCL1_RING_TP - HAL_TCL1_RING_HP)
 
 /* TCL STATUS ring address */
-#define HAL_TCL_STATUS_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl_status_ring_base_lsb)
 #define HAL_TCL_STATUS_RING_HP			0x00002048
 
 /* PPE2TCL1 Ring address */
@@ -109,43 +52,14 @@
 #define HAL_TCL_PPE2TCL1_RING_HP		0x00002038
 
 /* WBM PPE Release Ring address */
-#define HAL_WBM_PPE_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->ppe_rel_ring_base)
 #define HAL_WBM_PPE_RELEASE_RING_HP		0x00003020
 
 /* REO2SW(x) R0 ring configuration address */
 #define HAL_REO1_GEN_ENABLE			0x00000000
-#define HAL_REO1_MISC_CTRL_ADDR(hal) \
-	((hal)->regs->reo1_misc_ctrl_addr)
 #define HAL_REO1_DEST_RING_CTRL_IX_0		0x00000004
 #define HAL_REO1_DEST_RING_CTRL_IX_1		0x00000008
 #define HAL_REO1_DEST_RING_CTRL_IX_2		0x0000000c
 #define HAL_REO1_DEST_RING_CTRL_IX_3		0x00000010
-#define HAL_REO1_QDESC_ADDR(hal)		((hal)->regs->reo1_qdesc_addr)
-#define HAL_REO1_QDESC_MAX_PEERID(hal)	((hal)->regs->reo1_qdesc_max_peerid)
-#define HAL_REO1_SW_COOKIE_CFG0(hal)	((hal)->regs->reo1_sw_cookie_cfg0)
-#define HAL_REO1_SW_COOKIE_CFG1(hal)	((hal)->regs->reo1_sw_cookie_cfg1)
-#define HAL_REO1_QDESC_LUT_BASE0(hal)	((hal)->regs->reo1_qdesc_lut_base0)
-#define HAL_REO1_QDESC_LUT_BASE1(hal)	((hal)->regs->reo1_qdesc_lut_base1)
-#define HAL_REO1_RING_BASE_LSB(hal)	((hal)->regs->reo1_ring_base_lsb)
-#define HAL_REO1_RING_BASE_MSB(hal)	((hal)->regs->reo1_ring_base_msb)
-#define HAL_REO1_RING_ID(hal)		((hal)->regs->reo1_ring_id)
-#define HAL_REO1_RING_MISC(hal)		((hal)->regs->reo1_ring_misc)
-#define HAL_REO1_RING_HP_ADDR_LSB(hal)	((hal)->regs->reo1_ring_hp_addr_lsb)
-#define HAL_REO1_RING_HP_ADDR_MSB(hal)	((hal)->regs->reo1_ring_hp_addr_msb)
-#define HAL_REO1_RING_PRODUCER_INT_SETUP(hal) \
-	((hal)->regs->reo1_ring_producer_int_setup)
-#define HAL_REO1_RING_MSI1_BASE_LSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_lsb)
-#define HAL_REO1_RING_MSI1_BASE_MSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_msb)
-#define HAL_REO1_RING_MSI1_DATA(hal)	((hal)->regs->reo1_ring_msi1_data)
-#define HAL_REO2_RING_BASE_LSB(hal)	((hal)->regs->reo2_ring_base)
-#define HAL_REO1_AGING_THRESH_IX_0(hal)	((hal)->regs->reo1_aging_thres_ix0)
-#define HAL_REO1_AGING_THRESH_IX_1(hal)	((hal)->regs->reo1_aging_thres_ix1)
-#define HAL_REO1_AGING_THRESH_IX_2(hal)	((hal)->regs->reo1_aging_thres_ix2)
-#define HAL_REO1_AGING_THRESH_IX_3(hal)	((hal)->regs->reo1_aging_thres_ix3)
-
 /* REO2SW(x) R2 ring pointers (head/tail) address */
 #define HAL_REO1_RING_HP			0x00003048
 #define HAL_REO1_RING_TP			0x0000304c
@@ -153,26 +67,12 @@
 
 #define HAL_REO1_RING_TP_OFFSET			(HAL_REO1_RING_TP - HAL_REO1_RING_HP)
 
-/* REO2SW0 ring configuration address */
-#define HAL_REO_SW0_RING_BASE_LSB(hal) \
-	((hal)->regs->reo2_sw0_ring_base)
-
 /* REO2SW0 R2 ring pointer (head/tail) address */
 #define HAL_REO_SW0_RING_HP			0x00003088
 
-/* REO CMD R0 address */
-#define HAL_REO_CMD_RING_BASE_LSB(hal) \
-	((hal)->regs->reo_cmd_ring_base)
-
 /* REO CMD R2 address */
 #define HAL_REO_CMD_HP				0x00003020
 
-/* SW2REO R0 address */
-#define	HAL_SW2REO_RING_BASE_LSB(hal) \
-	((hal)->regs->sw2reo_ring_base)
-#define HAL_SW2REO1_RING_BASE_LSB(hal) \
-	((hal)->regs->sw2reo1_ring_base)
-
 /* SW2REO R2 address */
 #define HAL_SW2REO_RING_HP			0x00003028
 #define HAL_SW2REO1_RING_HP			0x00003030
@@ -188,54 +88,15 @@
 #define HAL_CE_DST_STATUS_RING_HP		0x00000408
 
 /* REO status address */
-#define HAL_REO_STATUS_RING_BASE_LSB(hal) \
-	((hal)->regs->reo_status_ring_base)
 #define HAL_REO_STATUS_HP			0x000030a8
 
-/* WBM Idle R0 address */
-#define HAL_WBM_IDLE_LINK_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_idle_ring_base_lsb)
-#define HAL_WBM_IDLE_LINK_RING_MISC_ADDR(hal) \
-	((hal)->regs->wbm_idle_ring_misc_addr)
-#define HAL_WBM_R0_IDLE_LIST_CONTROL_ADDR(hal) \
-	((hal)->regs->wbm_r0_idle_list_cntl_addr)
-#define HAL_WBM_R0_IDLE_LIST_SIZE_ADDR(hal) \
-	((hal)->regs->wbm_r0_idle_list_size_addr)
-#define HAL_WBM_SCATTERED_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_scattered_ring_base_lsb)
-#define HAL_WBM_SCATTERED_RING_BASE_MSB(hal) \
-	((hal)->regs->wbm_scattered_ring_base_msb)
-#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX0(hal) \
-	((hal)->regs->wbm_scattered_desc_head_info_ix0)
-#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX1(hal) \
-	((hal)->regs->wbm_scattered_desc_head_info_ix1)
-#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX0(hal) \
-	((hal)->regs->wbm_scattered_desc_tail_info_ix0)
-#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX1(hal) \
-	((hal)->regs->wbm_scattered_desc_tail_info_ix1)
-#define HAL_WBM_SCATTERED_DESC_PTR_HP_ADDR(hal) \
-	((hal)->regs->wbm_scattered_desc_ptr_hp_addr)
-
 /* WBM Idle R2 address */
 #define HAL_WBM_IDLE_LINK_RING_HP		0x000030b8
 
-/* SW2WBM R0 release address */
-#define HAL_WBM_SW_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_sw_release_ring_base_lsb)
-#define HAL_WBM_SW1_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_sw1_release_ring_base_lsb)
-
 /* SW2WBM R2 release address */
 #define HAL_WBM_SW_RELEASE_RING_HP		0x00003010
 #define HAL_WBM_SW1_RELEASE_RING_HP		0x00003018
 
-/* WBM2SW R0 release address */
-#define HAL_WBM0_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm0_release_ring_base_lsb)
-
-#define HAL_WBM1_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm1_release_ring_base_lsb)
-
 /* WBM2SW R2 release address */
 #define HAL_WBM0_RELEASE_RING_HP		0x000030c8
 #define HAL_WBM1_RELEASE_RING_HP		0x000030d0
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index 89fa9a7f3fd9..c51c014c0fd4 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -12,79 +12,12 @@
 
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0xf00000
-#define HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) \
-	((hal)->regs->umac_ce0_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE0_DST_REG(hal) \
-	((hal)->regs->umac_ce0_dest_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_SRC_REG(hal) \
-	((hal)->regs->umac_ce1_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_DST_REG(hal) \
-	((hal)->regs->umac_ce1_dest_reg_base)
-
-#define HAL_TCL1_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_base_lsb)
-#define HAL_TCL1_RING_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_base_msb)
-#define HAL_TCL1_RING_ID(hal)		((hal)->regs->tcl1_ring_id)
-#define HAL_TCL1_RING_MISC(hal) \
-	((hal)->regs->tcl1_ring_misc)
-#define HAL_TCL1_RING_TP_ADDR_LSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_lsb)
-#define HAL_TCL1_RING_TP_ADDR_MSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_msb)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix0)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix1)
-#define HAL_TCL1_RING_MSI1_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_lsb)
-#define HAL_TCL1_RING_MSI1_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_msb)
-#define HAL_TCL1_RING_MSI1_DATA(hal) \
-	((hal)->regs->tcl1_ring_msi1_data)
-
-#define HAL_TCL1_RING_MSI1_BASE_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_BASE_MSB_OFFSET(hal)	({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_DATA_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_DATA(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_ID_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_ID(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX0_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX1_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MISC_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MISC(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00004000
 #define HAL_TCL1_RING_TP			0x00004004
 
 #define HAL_TCL1_RING_TP_OFFSET (HAL_TCL1_RING_TP - HAL_TCL1_RING_HP)
 
-/* REO2SW(x) R0 ring configuration address */
-#define HAL_REO1_RING_BASE_LSB(hal)	((hal)->regs->reo1_ring_base_lsb)
-#define HAL_REO1_RING_BASE_MSB(hal)	((hal)->regs->reo1_ring_base_msb)
-#define HAL_REO1_RING_ID(hal)		((hal)->regs->reo1_ring_id)
-#define HAL_REO1_RING_MISC(hal)		((hal)->regs->reo1_ring_misc)
-#define HAL_REO1_RING_HP_ADDR_LSB(hal)	((hal)->regs->reo1_ring_hp_addr_lsb)
-#define HAL_REO1_RING_HP_ADDR_MSB(hal)	((hal)->regs->reo1_ring_hp_addr_msb)
-#define HAL_REO1_RING_PRODUCER_INT_SETUP(hal) \
-	((hal)->regs->reo1_ring_producer_int_setup)
-#define HAL_REO1_RING_MSI1_BASE_LSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_lsb)
-#define HAL_REO1_RING_MSI1_BASE_MSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_msb)
-#define HAL_REO1_RING_MSI1_DATA(hal)	((hal)->regs->reo1_ring_msi1_data)
-
 /* REO2SW(x) R2 ring pointers (head/tail) address */
 #define HAL_REO1_RING_HP			0x00003078
 #define HAL_REO1_RING_TP			0x0000307c
