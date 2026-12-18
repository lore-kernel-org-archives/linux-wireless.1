Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594002;
	b=DzpcSXJbfyB5JFy0iQhbtQrZLYgYW/yhPjU6PhEURVZNLF2CWaOnzvNnDFzjtLICuJzk
	 ewXa/XtWkEk50e/l/lQIAsby13Kgt9SyLu6CvCQOFnZOwECpjgrZVYN7D9j3WpJiitkvR
	 V0CzCDf6vMOUU4KdN8sU5ZJFc2/1NakUachYhLaWggLERYpQF8ivKGJAc2z1QvISPyYxK
	 GrBDuCtvmYOdIakpBM81VImExn4+6mCmEQbSe6L2a0vrB8YNCjOwLbAS2i7ojte/D5X6X
	 vVNbrxNDDgjIyD/LKUCIupwnDBePDsyvNJ8DQukyI+JXofOR24TScf4Hte4S+89rwzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2RIixZPEkfj8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=;
	b=lFphI4fiplgWht31PL5GBvYm55TsqaLiQMAwfCvpqs6stsTNQgj0YLzq3LSyK9VJkd2X
	 cSCD3i3ZLHdMi3bhH6PFRRHHxBz4qW5Wv/HcsdqJYgfGXpoPH1XcyrQ8VEkWeaBI18AKL
	 teA/x1UoSuZIUkbwuK74J7YfnvvNsI+9FhSzzX/ogyekULdZUInI55e/UxBzaNhlxp6nN
	 PhJT5/09ABODmyNoZrWme/1Lm7uoYXOvNfWOMwC1Y06zfyLxsoyI1+hmkVzNodwQtL5YI
	 fg1+tlIx0u9m40UE5sloEH1SxPIkmyifx/xqRRMF8amJ2ej1PZU7pgvSaTbaJc85moQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J7Cn6DHz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JD4I9FLq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB63606A336
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB63606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J7Cn6DHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JD4I9FLq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFj43126538
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:40:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2RIixZPEkfj
	8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=; b=J7Cn6DHzT0OoOKers2AMADyEPZA
	1ezH5XwUWy+zhbexbJoUSV5Rjyk3WhZfDkNQmjYtZWVCsePT6/8YmY0hehxsiS4J
	KH8n4WV7msY0QtiNdqjmyCWB6ZlAA6NuQGDLNKCClrtN1XfYw1zcbkegf2MFXldy
	k3Jq6rM1FQ63z17SXAmklU7G1t0j+4hd6tYmg6aBlFzWpGDXn7qsMEf/JgMEInDB
	wqTdV/3dX1FF5pCzp1Lx0GD+Df6GDJhROvi8NONhABtKMyjuVEW33Ep+pmICoMdf
	l0uZEKMKhvA82dtqrHFQcZJilZFFBikXluurxuLl41nRP8XDuQzW+Jqoxxg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea974x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:40:01 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so1818763eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594001; x=1798198801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RIixZPEkfj8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=;
        b=JD4I9FLqhaiAXYjlzaEFPPCNg5TepTOAp/of57T1b6uRAnR681slblMtTD4FQ9LJl/
         2miKBbtkG9mx9QwWyPddfOsUq8OWnaQoKJFIy3jSY0cTf3giUAzaLYEb3taAukfe7I2r
         Z+G3uLiG2m+HdIZ7KKwh91h6xlXT5kfyBVnmpICLbGxarhgK4o369ozF6dvh3pfU0eVf
         nVZcKb9pYu75xiZGqRDhpEDfuw/HOxeEl1JGtdjSWemQfDC3e2hOFa1qnaS1Lxu+iujM
         sjmFnl+EwZRfMBVrjoLOuvN8+//zerL8p1Qrtwi+lym7eTYjvQNHHI180v0BB4hAM+Wk
         yTYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594001; x=1798198801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2RIixZPEkfj8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=;
        b=ssa1iSceHSOEGR1EfW71bCMqVGzDARk/k1rmcFqbTsCxJ7Pp/s5VJxct+lqWCNl6/p
         e8v/fH+tCm7W4AOr4OUmcgflg+B7vPQe5zPaV3tGO35e2J2QpEjF0y+85FVQ+ZNno+lB
         v1FQx31fmf9Cx+/Yk+Kqy26vuEhxoj4yaScJfj2UC5qcLXS5+XSawI52Dn+Hv/hsqvWo
         lY7aMrIThr4Bdxy1FWyjFkOXcZ7SWx3yWHEGiqhD0AwuT56Q+eZJZeniHT6Ofpgw/ZDP
         wfAMZtOyeqSTjFMW/b0rVVMODNwQYWO2EE30/MAyOCQMQQHKPelc7cmF2ebV9Y+TwFEg
         L5cA==
X-Gm-Message-State: AB4q+uGHs/LpF27rbZTHxEjeIVVIOlCflPrTdvcrfPAxBDYcLF+VLm7Z
	RlLkof8hNhEr9a0AUCDnwSRIk0zt2ccuxLtS/Zq3/UPG6n8hEnvkj1ropdGWguzjoREqRuhBTdp
	oQrmrpe/GhqgatO7ykrMrkkiQb4rhnPft9ac/ZTvpJyV7hkxEHXZmxZvknhpLvwPqEq9prabQbC
	LzjA==
X-Gm-Gg: AZFdTZdPCAEVznOQQVVs4gukCm1ww3mR5RRPPRj36AQAF8F+kBm54bLCJrviG15wEFC
	sgh+HA8+mrDYrPTE/LKOxsXnTflbphfUX18skEu2ythQ30tgE3gnveZAceOewOtUi0P3kjaDnCY
	6bWVv3dVdahbBxoQEUacDeTsk6DI2gdt4aVJQvozlaUyEOsFy7gGgUTlj9LssiHyRSlIVq6Rq7n
	9+vKG7QWk9la/Z6jqAVVj/SSTx8f/gttBVD/kJmTmTaUV+yeBaXe8RnmtEWXzAzGE15ypZlcqc7
	P64MnqM4cR3ten++CCuT4wLPWAPM18DnYGdfNUfOAV4XNuw1DwvmkZdbmBWMIEKwZYB5t3AQGkA
	jOeHIObYplAA9a7aT+57lwpQXOgWfpWB7muZCX4uZ0EAJmdtF7hzvmfyDBsqMt3e8/jOxrvG9i4
	cd4ZOpQm+rWzyMQNywJveN1QNnrno9x8waYpEjD5G7I5PTklOeKxKHG5ZN8GLswy7AW00sQkjWZ
	NFF
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr5749656eec.30.1797594000499;
        Fri, 18 Dec 2026 03:40:00 -0800 (PST)
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr5749619eec.30.1797593999861;
        Fri, 18 Dec 2026 03:39:59 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:59 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 15/15] wifi: ath12k: configure QCN9575 datapath interrupts
Date: Fri, 18 Dec 2026 17:09:07 +0530
Message-ID: <20261218113907.2492733-16-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX84fMIT2JsDRf
 7EJFxejrm1uM5bNygJtZG7JT2t4NfWNycVFwHv/VpdHbGky1ttsGIR3b3HSQoCu7yedCw8mxXqx
 8Pw7V6Ztcl93k0BtqBrisbRXe4Hw7lPvk3esGD6I/bH7spU2uFm90U63nLhm9zd31pbddPB+/4W
 8JJ0jcO0PCSATv8gabBQOviEVVsGyf/PbCt3U20eHfDYB3k0uKylop4976153Rad0CS8bdA1RUP
 A1yDoOXkHSST2uf6Xw1tFJdEONhNFItcdsgpdRR/q0cmE5wdFXZ4N62s4X1WpxxmT8l5nrcrRgS
 7eCYTDctipO4/Q3p9waKf7DKTxlhoZr3si0S8J2Wfhe8BTgoSoXTgraT6JXf5r9euwbFo9nEuZ0
 Ddvbv8Lf0JJHkqW9ZuuYOLXNsRgQZQgyd/MSZ7hQGhOs5lj5c9NshnY7LuAp8J2Wb6Lye+8OrI/
 Hvb59SKfUnmb1nLFjsA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251b91 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=UpieCvQjyCnXrLLnHa4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: tigk4ELFD4ycre-c_fWXRZaxEWfoivuP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX0E11s1NVahPD
 P/2yCVyGoAvd6EitfF8BQIDuE61bmLvAEOLt6RwbsB2SXevbDvMglPTh4FmGhp75LQKn+ruFPWg
 CM60DcWK78jDaBhjVe8SH2Mkgud8UMY=
X-Proofpoint-GUID: tigk4ELFD4ycre-c_fWXRZaxEWfoivuP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

QCN9575 uses chipset-specific interrupt grouping for its transmit,
receive, exception and status rings.

Add the QCN9575 ring interrupt masks and extend common PCI IRQ
configuration to include TX exception and TCL status groups.

Map the four configured QCN9575 TX rings to interrupt groups 0-3.
Leave the remaining TX masks zero and omit the unused fifth TX mask.

Move the shared TX, RX, RX error and REO status ring masks into the
common hardware header, including the additional RX ring mask. Reuse
these definitions in both generations while retaining their ring-group
mappings and mask values.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hw.h       | 14 ++++++
 drivers/net/wireless/ath/ath12k/pci.c      |  4 +-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c | 15 -------
 drivers/net/wireless/ath/ath12k/wifi8/hw.c | 51 +++++++++++++++++++++-
 4 files changed, 67 insertions(+), 17 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index e74dd25d3455..b3b78a8bb542 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -128,6 +128,20 @@ enum ath12k_bus {
 
 #define ATH12K_EXT_IRQ_GRP_NUM_MAX 12
 
+#define ATH12K_TX_RING_MASK_0		0x1
+#define ATH12K_TX_RING_MASK_1		0x2
+#define ATH12K_TX_RING_MASK_2		0x4
+#define ATH12K_TX_RING_MASK_3		0x8
+
+#define ATH12K_RX_RING_MASK_0		0x1
+#define ATH12K_RX_RING_MASK_1		0x2
+#define ATH12K_RX_RING_MASK_2		0x4
+#define ATH12K_RX_RING_MASK_3		0x8
+#define ATH12K_RX_RING_MASK_4		0x10
+
+#define ATH12K_RX_ERR_RING_MASK_0	0x1
+#define ATH12K_REO_STATUS_RING_MASK_0	0x1
+
 struct hal_rx_desc;
 struct hal_reo_dest_ring;
 struct ath12k_dp;
diff --git a/drivers/net/wireless/ath/ath12k/pci.c b/drivers/net/wireless/ath/ath12k/pci.c
index d238603f6075..bb8497f28d96 100644
--- a/drivers/net/wireless/ath/ath12k/pci.c
+++ b/drivers/net/wireless/ath/ath12k/pci.c
@@ -607,7 +607,9 @@ static int ath12k_pci_ext_irq_config(struct ath12k_base *ab)
 		    ab->hw_params->ring_mask->reo_status[i] ||
 		    ab->hw_params->ring_mask->host2rxdma[i] ||
 		    ab->hw_params->ring_mask->rx_mon_dest[i] ||
-		    ab->hw_params->ring_mask->rx_mon_status[i]) {
+		    ab->hw_params->ring_mask->rx_mon_status[i] ||
+		    ab->hw_params->ring_mask->tx_exception[i] ||
+		    ab->hw_params->ring_mask->tcl_status[i]) {
 			num_irq = 1;
 		}
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 4435d160f3b3..562426afc279 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -181,23 +181,8 @@ static const struct ath12k_hw_ops qcc2072_ops = {
 	.is_frame_link_agnostic = ath12k_wifi7_is_frame_link_agnostic_wcn7850,
 };
 
-#define ATH12K_TX_RING_MASK_0 0x1
-#define ATH12K_TX_RING_MASK_1 0x2
-#define ATH12K_TX_RING_MASK_2 0x4
-#define ATH12K_TX_RING_MASK_3 0x8
-#define ATH12K_TX_RING_MASK_4 0x10
-
-#define ATH12K_RX_RING_MASK_0 0x1
-#define ATH12K_RX_RING_MASK_1 0x2
-#define ATH12K_RX_RING_MASK_2 0x4
-#define ATH12K_RX_RING_MASK_3 0x8
-
-#define ATH12K_RX_ERR_RING_MASK_0 0x1
-
 #define ATH12K_RX_WBM_REL_RING_MASK_0 0x1
 
-#define ATH12K_REO_STATUS_RING_MASK_0 0x1
-
 #define ATH12K_HOST2RXDMA_RING_MASK_0 0x1
 
 #define ATH12K_RX_MON_RING_MASK_0 0x1
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hw.c b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
index 77506ad3cc24..4f6fbde887c2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
@@ -22,6 +22,9 @@
 #include "mhi.h"
 #include "wmi.h"
 
+#define ATH12K_TX_EXCEPTION_RING_MASK_0 0x1
+#define ATH12K_TCL_STATUS_RING_MASK_0	0x1
+
 static u8 ath12k_wifi8_hw_qcn9575_mac_from_pdev_id(int pdev_idx)
 {
 	return pdev_idx;
@@ -59,6 +62,52 @@ static const struct ath12k_hw_ops qcn9575_ops = {
 	.rxdma_ring_sel_config = ath12k_wifi8_dp_rxdma_ring_sel_config_qcn9575,
 };
 
+static const struct ath12k_hw_ring_mask ath12k_wifi8_hw_ring_mask_qcn9575 = {
+	.tx = {
+		ATH12K_TX_RING_MASK_0,
+		ATH12K_TX_RING_MASK_1,
+		ATH12K_TX_RING_MASK_2,
+		ATH12K_TX_RING_MASK_3,
+	},
+
+	.rx = {
+		0, 0, 0, 0,
+		ATH12K_RX_RING_MASK_0,
+		ATH12K_RX_RING_MASK_1,
+		ATH12K_RX_RING_MASK_2,
+		ATH12K_RX_RING_MASK_3,
+		0, 0,
+		ATH12K_RX_RING_MASK_4,
+	},
+
+	.tx_exception = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		ATH12K_TX_EXCEPTION_RING_MASK_0,
+	},
+
+	.rx_err = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0,
+		ATH12K_RX_ERR_RING_MASK_0,
+	},
+
+	.reo_status = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0,
+		ATH12K_REO_STATUS_RING_MASK_0,
+	},
+
+	.tcl_status = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0,
+		ATH12K_TCL_STATUS_RING_MASK_0,
+	},
+};
+
 static const struct ath12k_hw_params ath12k_wifi8_hw_params[] = {
 	{
 		.name = "qcn9575 hw2.0",
@@ -79,7 +128,7 @@ static const struct ath12k_hw_params ath12k_wifi8_hw_params[] = {
 		.internal_sleep_clock = false,
 
 		.hw_ops = &qcn9575_ops,
-		.ring_mask = NULL,
+		.ring_mask = &ath12k_wifi8_hw_ring_mask_qcn9575,
 
 		.host_ce_config = ath12k_wifi8_host_ce_config_qcn9575,
 		.ce_count = 16,
