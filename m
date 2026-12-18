Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593972;
	b=iW9MiEUA9zEAMuHlxv3zVnDFzr/zqJLD15D8VryUl1icYz7BC5PsdrndlqSUxNxyYnyt
	 G8LD490+glPXH0gpzHnt8yOsr2He6H80K0iyhQRknkBvUe6tw4utYdQORVzwTu7CONjNR
	 Xd0G9aWQrK5GuXpRsGUnVBuMV/nH8SZbP4NVeMkI9jbs268QP+5kFjt96XBfXH1yPB3Jq
	 sBudWv1nQNnsaqmUnvmN0acrmJq/mhWPT8uVJ4l6oLLyjzE7R7brz/tlSQxXWK2xPiwHW
	 HNcLv7JHMDRVRfDJxDe9dgnN9Kv8tZh8lvKCofzirCITuPTWGB7XnBPRPvVfT7Pma9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9EMVoP+49Su8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=;
	b=cNOePjq7DnH0Xjgm+LsV87onsrYp4QeS9WkhB5HyikuYq8BAI+00kL/DU7YW9k3XstJO
	 KqW14TLrVecbDsxFSdKkW39U+hi4lITi71XakI2JqCSKxaLQ5k+vAZ4P/+lQP6ulDffF4
	 udY/Q9Qj9Tq0rM5GRUZRTTbfbNIgbBrYyEcKTJb4OCCjLC+cY7hk71/Xrf++qKdRLrYwK
	 uS5AEkEt0UeNMrFQg/QqV54re/JNYUWByn5Clv1M9Ct0J/5noKm8qVyhYlVP4/iwuw0sl
	 WyQ07Xg6dX7IkXD9ZrpIs8lwdcWAvzEWQa08gWEW5nrq0f1q14guS2lP9QWKVkPn0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZwCY7c4c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JkcD7DVB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E61606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E61606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZwCY7c4c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JkcD7DVB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7JS479544
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9EMVoP+49Su
	8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=; b=ZwCY7c4cB58M6HbAUzwPeL9/c30
	uupVq0sC8JOtLBvW/wiGzPrkcFKtGNU8HeBx8PnH5GTMNrftnrWH21TqPz0JPk3j
	4BsFLSTt/Ok0dCXog6+J1H4dEO/pkYZZm8/QjzwKDObRZnRR2mcmw4b+8nd6v3Vj
	Efr8rGTU6TCt5+Me2OOLV+GWPyE3E92DnLMKTWx2YZ3r/w1wwtSTfwBnnDgqx0Vl
	QeCZ3kUpZDmtFtVNS+yP8nplMFdv/7ARCgdM1CVjvFPdY2a76RMWk8H5Cdcoz4Nq
	f2Y1b9vJ1PTE9FW+U5/Z0wurDvWTqSWFG5K907+SqkL6/g58d54ooa5O2Wg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbfbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:30 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so2484200eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593969; x=1798198769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EMVoP+49Su8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=;
        b=JkcD7DVB4RCQnRjX+YOW35ZyP7tmc5645TvvaX2qwcLe0wUklTgFiVKceLKwOTg8sB
         q36i/0h6qKyMXssbVurZ1ly48dYB4Gy7zEPoDjcDGTXBNnyep7rX20gvSb5RmsCM9jGN
         1Tv5re+H/wEljjdzr9F8dWL4hZpOtPMqETDnh3IIELFsmDshdVyUk6Wl0wY+kB/wIYjJ
         gQi7IOkO3P5Ws6nW057qzNTtc1TGRDtkkb0PnqzloWwQNljXZWQrbQRjXxyNwStPviEZ
         wWpSU3HnzBuQYTwjjshopzjuDQ4xKu6MKvBg5iUO2mQJGmFZ29s2VOx2BY1rz4RVBan7
         L73g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593969; x=1798198769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EMVoP+49Su8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=;
        b=UzZbzUnjyUq7g404zha7l7oOGOx9e33/vN+QsrbfNMg4zEOliSrg3KuLqlzknRNodB
         9t97XxeZfH4ru5z3KZhtBqkpiCHUe9i/RpX9u+D1CDDa9GIe7SylnTvamulmOaSKvyvM
         hWb9CBxJYPYghwA/Xqjtk447W3A90YelWVr7eeIXNCzDhKfU3Vl2LeOUjIBOfeI4AaHo
         zuOm2Q2ZcFpsD7NWf8IBr7x0iZbm+rmNNp11i/FILFhWPFbN/8aJsuIFDiFZM/JDmN8i
         +EetrUs7YRk5V4BShh3qO46jbKCBUZgSJdlvuGhtPyjidBaTA4ZuRE2lCZ9strq1OrLM
         D0jg==
X-Gm-Message-State: AB4q+uH4VKokt2HZB7i/Sk22rkHSBxtd0cYFXxSI4Ro2BLNXb/DjJLLA
	AbkKpcKnMYVXEIhrIGPJMysnmZllmZ1Drgb3DRH5zkphGS1ApPgWJ1vb3KV1pdXSmVHlJ7c1E2b
	l/vifJQ+aMjWVROZ8DAJNIX8rtoG3VDXB2/a86ywfTkq80debZ0eGoLdfeyFkuxuKzZ6DEA==
X-Gm-Gg: AZFdTZdl7W0syiHjW9r0igALs55C3nlKY08xMsVUxc0fYCWERnGkZwZu681efMLfA7o
	X4SzXAdyEE3feGA3QhsRGL21kcv+1WDyRBptfYUbLgC+DMRbf+uQltqwoChcELWq71wkgbRXe75
	rtULre/lvGb8TfCZs3u46btxWnPq8Pjn48SxVCWS3vL1W/shZ8KiFukFtH66MbzHeGPjRoatJLM
	rVK0OGsg8h3V6fHAKFuewxVmMMR0cUo2fWMltxqSw2mr9j2tZGjhaGF5Kr6MJGM2rtM0FZ9rZtE
	dj0HItlu/IKMPSBVERnJO2jE3ADQNxl+F7TijtPbnyv5ZZZs1nwQryrLvDxZyEsMRsRsBf0f8Ku
	QSzA11E70QMvx0Sfy64KlrbHX1wmSaSmdTNiVIiavpMcwTvnjhFFrS1pPvTWbF4TdVOqfFwiOmm
	sP6ezpmkyKmw5loRL1QoWI0Qq5ebaLfv/zODaSxRnzmzF4aANSfsbQkwADekLEu7NyttguYtCCE
	AGj
X-Received: by 2002:a05:7300:2148:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a725f654emr6917743eec.10.1797593969002;
        Fri, 18 Dec 2026 03:39:29 -0800 (PST)
X-Received: by 2002:a05:7300:2148:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a725f654emr6917710eec.10.1797593968349;
        Fri, 18 Dec 2026 03:39:28 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:27 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 03/15] wifi: ath12k: share REO cookie-conversion setup
Date: Fri, 18 Dec 2026 17:08:55 +0530
Message-ID: <20261218113907.2492733-4-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+jK3210Y9KrV
 HP7/aQFyRI/Vb47zuSpLpLH0kDGUErhuFcqrvabVPwVYloBIomP6+n4bDOqOGNINoVFOrSBMFK3
 puAPiVh2+a8HA6JyAuje+173BxZcb0yg1VvYBKh96cjQ2FEIZzLV570gGDltoVNc7ONMF471GLR
 vBHnEpztW7zG+6HvpVsL/DRhUZo1avv2ec4biUFzvjXNI50lGds/Bvus7SqFV9USd1RjddeHtch
 6xt5y32n5QTjWxWPJgaRjVEDnir/iHg0cavLsA7Z0aPHGp+mYtHV5aIVwJ5q2OPJ51oT9sPUJY4
 jH/+47oGn+QN4O89pDE+2fiI9P7RuY2ea/4WGOru4x/0OZ7Y8fZhA8Xn5EZ1TrrTmFOYkJmS79G
 ElfqedCAZYbu1PEMQsgDDoaD1CPLxJleSnr3p8lLNAReztYnoRYksdX9EMA5oGvZKlAvkSDZ+p6
 PgBX8kFPfOpXNFwtz8A==
X-Proofpoint-ORIG-GUID: WUZCNSPNOpa7NYEnye8hmE3LrsEtQFPO
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251b72 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=E8H-gKHIX_j5Qly0TWsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/qaoeOKjQfPC
 sADlqwW3rqx5j1q1jxBcAR93ubpyDi/svbgAfVZXADclaO70G1qcCS5Es1YsZnMTxY5dUYTtMeP
 cOExCdfDf0XvyWeBPC+0fJob8S1JZkI=
X-Proofpoint-GUID: WUZCNSPNOpa7NYEnye8hmE3LrsEtQFPO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

Wi-Fi 7 and QCN9575 use the same REO cookie-conversion programming
sequence with different register bases. Keeping this sequence in the
Wi-Fi 7 HAL prevents reuse by the QCN9575 HAL.

Move REO cookie-conversion setup into ath12k_hal_reo_cc_config() and
obtain the register base and offsets from the chipset register table.
Update ath12k_wifi7_hal_cc_config() to use the common helper and
populate the register bases for both hardware generations. This
preserves Wi-Fi 7 behavior and prepares the common setup for QCN9575.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.c         | 23 ++++++++++++++++
 drivers/net/wireless/ath/ath12k/hal.h         | 10 +++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   | 26 +++++--------------
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  7 -----
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   | 26 ++++++++++++-------
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  8 +++---
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   | 22 +++++++++-------
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   |  1 +
 9 files changed, 74 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 9b9936f6cf0d..780007dca1c6 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -150,6 +150,29 @@ void ath12k_hal_rx_reo_ent_buf_paddr_get(struct ath12k_hal *hal, void *rx_desc,
 					   pp_buf_addr, rbm, msdu_cnt);
 }
 
+void ath12k_hal_reo_cc_config(struct ath12k_base *ab)
+{
+	u32 cmem_base = ab->qmi.dev_mem[ATH12K_QMI_DEVMEM_CMEM_INDEX].start;
+	struct ath12k_hal *hal = &ab->hal;
+	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG(hal);
+	u32 val = 0;
+
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG0(hal), cmem_base);
+
+	val |= u32_encode_bits(ATH12K_CMEM_ADDR_MSB,
+			       HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB) |
+		u32_encode_bits(ATH12K_CC_PPT_MSB,
+				HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB) |
+		u32_encode_bits(ATH12K_CC_SPT_MSB,
+				HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB) |
+		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ALIGN) |
+		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ENABLE) |
+		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE);
+
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG1(hal), val);
+}
+EXPORT_SYMBOL(ath12k_hal_reo_cc_config);
+
 void ath12k_hal_cc_config(struct ath12k_base *ab)
 {
 	ab->hal.ops->cc_config(ab);
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 3434093ca4ab..4bd023dcfa00 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -27,6 +27,13 @@ struct ath12k_base;
 #define HAL_RX_MAX_MPDU		256
 #define HAL_RX_NUM_WORDS_PER_PPDU_BITMAP	(HAL_RX_MAX_MPDU >> 5)
 
+#define HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB	GENMASK(7, 0)
+#define HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB		GENMASK(12, 8)
+#define HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB		GENMASK(17, 13)
+#define HAL_REO1_SW_COOKIE_CFG_ALIGN			BIT(18)
+#define HAL_REO1_SW_COOKIE_CFG_ENABLE			BIT(19)
+#define HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE		BIT(20)
+
 #define HAL_DSCP_TID_TBL_SIZE			24
 
 #define EHT_MAX_USER_INFO	4
@@ -1154,6 +1161,7 @@ struct ath12k_hw_regs {
 
 	u32 reo2_ring_base;
 	u32 reo1_misc_ctrl_addr;
+	u32 reo_seq_wcss_umac_reg;
 	u32 reo1_sw_cookie_cfg0;
 	u32 reo1_sw_cookie_cfg1;
 	u32 reo1_qdesc_lut_base0;
@@ -1235,6 +1243,7 @@ struct ath12k_hw_regs {
 #define HAL_TCL_STATUS_RING_BASE_LSB(hal)	((hal)->regs->tcl_status_ring_base_lsb)
 
 /* REO registers */
+#define HAL_SEQ_WCSS_UMAC_REO_REG(hal)	((hal)->regs->reo_seq_wcss_umac_reg)
 #define HAL_REO1_MISC_CTRL_ADDR(hal)		((hal)->regs->reo1_misc_ctrl_addr)
 #define HAL_REO1_QDESC_ADDR(hal)		((hal)->regs->reo1_qdesc_addr)
 #define HAL_REO1_QDESC_MAX_PEERID(hal)		((hal)->regs->reo1_qdesc_max_peerid)
@@ -1620,6 +1629,7 @@ void ath12k_hal_rx_buf_addr_info_get(struct ath12k_hal *hal,
 				     struct ath12k_buffer_addr *binfo,
 				     dma_addr_t *paddr, u32 *msdu_cookies,
 				     u8 *rbm);
+void ath12k_hal_reo_cc_config(struct ath12k_base *ab);
 void ath12k_hal_cc_config(struct ath12k_base *ab);
 void ath12k_hal_rx_msdu_list_get(struct ath12k_hal *hal, struct ath12k *ar,
 				 void *link_desc, void *msdu_list,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index 3a44fa3b651e..ee4a5d173ceb 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -629,10 +629,10 @@ void ath12k_wifi7_hal_reoq_lut_addr_read_enable(struct ath12k_base *ab)
 {
 	struct ath12k_hal *hal = &ab->hal;
 
-	u32 val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	u32 val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 				    HAL_REO1_QDESC_ADDR(hal));
 
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_QDESC_ADDR(hal),
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_QDESC_ADDR(hal),
 			   val | HAL_REO_QDESC_ADDR_READ_LUT_ENABLE);
 }
 
@@ -640,28 +640,28 @@ void ath12k_wifi7_hal_reoq_lut_set_max_peerid(struct ath12k_base *ab)
 {
 	struct ath12k_hal *hal = &ab->hal;
 
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_QDESC_MAX_PEERID(hal),
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			   HAL_REO1_QDESC_MAX_PEERID(hal),
 			   HAL_REO_QDESC_MAX_PEERID);
 }
 
 void ath12k_wifi7_hal_write_reoq_lut_addr(struct ath12k_base *ab,
 					  dma_addr_t paddr)
 {
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
 			   HAL_REO1_QDESC_LUT_BASE0(&ab->hal), paddr);
 }
 
 void ath12k_wifi7_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab,
 					     dma_addr_t paddr)
 {
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
 			   HAL_REO1_QDESC_LUT_BASE1(&ab->hal), paddr);
 }
 
 void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 {
 	u32 cmem_base = ab->qmi.dev_mem[ATH12K_QMI_DEVMEM_CMEM_INDEX].start;
-	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG;
 	u32 wbm_base = HAL_SEQ_WCSS_UMAC_WBM_REG;
 	u32 val = 0;
 	struct ath12k_hal *hal = &ab->hal;
@@ -669,19 +669,7 @@ void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 	if (ath12k_ftm_mode)
 		return;
 
-	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG0(hal), cmem_base);
-
-	val |= u32_encode_bits(ATH12K_CMEM_ADDR_MSB,
-			       HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB) |
-		u32_encode_bits(ATH12K_CC_PPT_MSB,
-				HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB) |
-		u32_encode_bits(ATH12K_CC_SPT_MSB,
-				HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB) |
-		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ALIGN) |
-		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ENABLE) |
-		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE);
-
-	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG1(hal), val);
+	ath12k_hal_reo_cc_config(ab);
 
 	/* Enable HW CC for WBM */
 	ath12k_hif_write32(ab, wbm_base + HAL_WBM_SW_COOKIE_CFG0, cmem_base);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index 4764fb4144d6..73112e30704c 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -25,7 +25,6 @@
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_CMEM_OFFSET		0x00100000
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0x00a00000
-#define HAL_SEQ_WCSS_UMAC_REO_REG		0x00a38000
 #define HAL_SEQ_WCSS_UMAC_TCL_REG		0x00a44000
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00a34000
 
@@ -165,12 +164,6 @@
 #define HAL_REO1_MISC_CTL_BAR_DST_RING			GENMASK(24, 21)
 #define HAL_REO1_GEN_ENABLE_AGING_LIST_ENABLE		BIT(2)
 #define HAL_REO1_GEN_ENABLE_AGING_FLUSH_ENABLE		BIT(3)
-#define HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB	GENMASK(7, 0)
-#define HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB		GENMASK(12, 8)
-#define HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB		GENMASK(17, 13)
-#define HAL_REO1_SW_COOKIE_CFG_ALIGN			BIT(18)
-#define HAL_REO1_SW_COOKIE_CFG_ENABLE			BIT(19)
-#define HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE		BIT(20)
 #define HAL_REO_QDESC_ADDR_READ_LUT_ENABLE		BIT(7)
 #define HAL_REO_QDESC_ADDR_READ_CLEAR_QDESC_ARRAY	BIT(6)
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index 14940965921d..2f6f50f1a72b 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -94,6 +94,7 @@ const struct ath12k_hw_regs qcc2072_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e65304,
 
 	.qrtr_node_id = 0x1e03300,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 static void ath12k_hal_rx_desc_set_msdu_len_qcc2072(struct hal_rx_desc *desc, u16 len)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 9678d805d3e0..d2885a0f815b 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -299,6 +299,7 @@ const struct ath12k_hw_regs qcn9274_v1_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e38338,
 
 	.qrtr_node_id = 0x1e03164,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 const struct ath12k_hw_regs qcn9274_v2_regs = {
@@ -394,6 +395,7 @@ const struct ath12k_hw_regs qcn9274_v2_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e38338,
 
 	.qrtr_node_id = 0x1e03164,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 const struct ath12k_hw_regs ipq5332_regs = {
@@ -482,6 +484,7 @@ const struct ath12k_hw_regs ipq5332_regs = {
 		HAL_IPQ5332_CE_WFSS_REG_BASE,
 	.umac_ce1_dest_reg_base = 0x00743000 -
 		HAL_IPQ5332_CE_WFSS_REG_BASE,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 const struct ath12k_hw_regs ipq5424_regs = {
@@ -504,6 +507,7 @@ const struct ath12k_hw_regs ipq5424_regs = {
 	.tcl_status_ring_base_lsb = 0x00000d48,
 
 	/* REO DEST ring address */
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 	.reo2_ring_base = 0x00000578,
 	.reo1_misc_ctrl_addr = 0x00000b9c,
 	.reo1_sw_cookie_cfg0 = 0x0000006c,
@@ -592,6 +596,7 @@ const struct ath12k_hw_regs qcn6432_regs = {
 	.tcl_status_ring_base_lsb = 0x00000d48,
 
 	/* REO DEST ring address */
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 	.reo2_ring_base = 0x00000578,
 	.reo1_misc_ctrl_addr = 0x00000b9c,
 	.reo1_sw_cookie_cfg0 = 0x0000006c,
@@ -1096,28 +1101,29 @@ static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
 		return -ENOMEM;
 
 	s = &hal->srng_config[HAL_REO_DST];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_HP;
 	s->reg_size[0] = HAL_REO2_RING_BASE_LSB(hal) - HAL_REO1_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_REO2_RING_HP - HAL_REO1_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_EXCEPTION];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_REINJECT];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_HP;
 	s->reg_size[0] = HAL_SW2REO1_RING_BASE_LSB(hal) - HAL_SW2REO_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_SW2REO1_RING_HP - HAL_SW2REO_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_CMD];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_HP;
 
 	s = &hal->srng_config[HAL_REO_STATUS];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			  HAL_REO_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_STATUS_HP;
 
 	s = &hal->srng_config[HAL_TCL_DATA];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL1_RING_BASE_LSB(hal);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
index f6c9e1b10531..e405290b4c81 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
@@ -920,7 +920,7 @@ void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 
 void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab)
 {
-	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG;
+	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal);
 	struct ath12k_hal *hal = &ab->hal;
 	u32 ring_hash_map;
 	u32 val;
@@ -979,14 +979,14 @@ void ath12k_wifi7_hal_reo_shared_qaddr_cache_clear(struct ath12k_base *ab)
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 
 	lockdep_assert_held(&dp->dp_lock);
-	val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 				HAL_REO1_QDESC_ADDR(hal));
 
 	val |= u32_encode_bits(1, HAL_REO_QDESC_ADDR_READ_CLEAR_QDESC_ARRAY);
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 			   HAL_REO1_QDESC_ADDR(hal), val);
 
 	val &= ~HAL_REO_QDESC_ADDR_READ_CLEAR_QDESC_ARRAY;
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 			   HAL_REO1_QDESC_ADDR(hal), val);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 4fea79c57437..d20bce5c5f21 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -259,6 +259,7 @@ const struct ath12k_hw_regs wcn7850_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e40304,
 
 	.qrtr_node_id = 0x1e03164,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 static inline
@@ -653,27 +654,28 @@ int ath12k_hal_srng_create_config_wcn7850(struct ath12k_hal *hal)
 		return -ENOMEM;
 
 	s = &hal->srng_config[HAL_REO_DST];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_HP;
 	s->reg_size[0] = HAL_REO2_RING_BASE_LSB(hal) - HAL_REO1_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_REO2_RING_HP - HAL_REO1_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_EXCEPTION];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_REINJECT];
 	s->max_rings = 1;
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_CMD];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_HP;
 
 	s = &hal->srng_config[HAL_REO_STATUS];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			  HAL_REO_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_STATUS_HP;
 
 	s = &hal->srng_config[HAL_TCL_DATA];
 	s->max_rings = 5;
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index 92ea24634100..fb6c9f757486 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -68,6 +68,7 @@ const struct ath12k_hw_regs qcn9575_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e38438,
 
 	.qrtr_node_id = 0x01e03300,
+	.reo_seq_wcss_umac_reg = 0x00f22000,
 	.unified_fw_board_id_reg = 0x1e03304,
 };
 
