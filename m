Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593990;
	b=0z3SoznoQqOE/gXi/Gvy6IAJO4Ys/tMBEEXFUzKxQZr63u56g+cE93VLY1oJ/QYZ6ZPg
	 EiNNQXMi+1z6l3vzxzfq9gh8AmMlb6w9F6MC+nkR2uXq9KlH3KD79SESkSSEADCDvPvJr
	 tU38q6k1bsstBnvH/LJEN80QdijQLUHD6xyKG7jGsl6UaSacR3m6LdMVqQ1veS0ow3VBU
	 RrTdzTn/WDNuLfQMV6AaG/gOQsVkf1JzFcIqEDFFYACLdZr0qRDOGNw9/yWTbzkcAuIGf
	 fGKmD3ECuHKAEwwQFVBdeZjP0BgbmrjJT6Ex8VNmsdUViI7FckOUtwiaO6Z4CPuutzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8TktD4sGpBGBTf+VO8roJkte1SySYNp5oBlFjEOmDMI=;
	b=g7P7GGFemeFErgjSwhIOJmF1vbWuVPsHDUxnNKp2leAK8bX5BbOwb/L/eyUYid5BgVmN
	 4KSDTqR3L8jt/Jq/WwREt7QnYbCUelo5k3oAWcI0KiKVPUdnusnS6emNCeEK+4m5Ob0Lh
	 EHF2179JAkncLw2A+Xh1I9KrTFFU/gVVvQbzLh0HThF4nT887Nla8ecY4hHDCYn9J+Gl8
	 5YfMlDu9LkLMaIj2PeIzpU+0KlBEQkcW/mkOsDxA3l940rI6YpueMur8VUfumDdC5sI95
	 UK8XHSHtcZI02WSgYewcxVjy0/a0PYdjt2jvhewwbUOCR2Qo5GoCHoiHGz+EJqGbX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4BduTBV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cp7hs+1t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7569606A336
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7569606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4BduTBV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cp7hs+1t
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8px2015400
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8TktD4sGpBG
	BTf+VO8roJkte1SySYNp5oBlFjEOmDMI=; b=I4BduTBVrpbFrLXUdU7MWDT4sqC
	u7lV/LHEOgWL69qVQyL3g79HSmuWFCAUXsxfIpv8mk3/6W+3UlMK6y8AqBU1vSbc
	oKWMiz6s7jN7jUTHHpXpDhUR2/+02ev3dX6qgVt1rrD5BLBlERJdoMRt9bRvPfxR
	58U7IxSv5zRDjlXjmzobYHgcwZARWsnDyhhS019lU6h+f0UQo/RkB9NNyr9v1jr/
	0HidZZmDRgl8xiLexAq+UANEx2YpCtmWJHFIhD3bg1+rJvSibE9I+9acfvbE1fb2
	Dn4jierwUYblcr/yaNHWTyubXXt719E/BDcr7VvKX4LR/FyXGCMYiiSBjuQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abfcc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1797225eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593988; x=1798198788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8TktD4sGpBGBTf+VO8roJkte1SySYNp5oBlFjEOmDMI=;
        b=cp7hs+1t0YtqAdIKDw6vlJu6ZWpwFuVI9LcF8IB16h4Sml7jY28daIW3BC/kqPZJBS
         75K+Y6yaTKXYeHhataK1WdcoQxnWMfaxjm28xBgFY1E0aYC36uKJ+L/UhKGw/LO9fbUE
         ETH0FqVd8JfK7g5ksSZXS8zggB8dZ0SuqV1Po91fwYrCc2X1gkXSvgGqALOmJvC/phvC
         c7+KneGC/Jh65MytDOUXg+RIvLH3AcTUu+8Wt1qBD0SpDvVIKRb8Z53cqCo0fYmZk9kR
         h8Avw4AjJ9pUoTE+QPG0qt+ed4+35GlUtgiLdnzupPP/X2CJV7uLNS/RpJ6VsjyhaeIX
         gAyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593988; x=1798198788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8TktD4sGpBGBTf+VO8roJkte1SySYNp5oBlFjEOmDMI=;
        b=UVVoLmn/NVEsjhRMDy5AKAJn5aKEMAI2hNsPKcPKCK1So50VHD7GOmMuCKOm+xsp6n
         27cPKA0RXZTiHubdLDZN/OxUJ/zc8TCyXr6aqKTENkZ13M2wQR1RQX8OA1TfWA5+biq7
         M/ZJO704Uwmt0oBhIkcwm7WjGauu02LQ9/TbzUibASuSWIEqgEwcM5FFOuYIKT+PCTie
         iK13Ai5UsoiBFzPTLEX03c3aqpBjMsUaqiQwRNc6MwRa3oOv2p4105yq0io7LFKxDXL5
         nDYtivGYbyLaF+epMkF78nDnjMbBER9EBZ/hDtzoqPjWcpC0T/QQ8h9Qeq7SaGJ1JVpT
         Lj8w==
X-Gm-Message-State: AB4q+uHeZk1kNRaT92qR8d92xT1Q0HP06la6BMTPXo3u32xvSPyJNNKf
	9heYZC+TR0ds2ng436LnQNCmZxsdmtVmrOeCn3gOFOS4+ZT2/D14yb1moY0SjJCSgeGLLoRA9xf
	txxvTqvAWwEvd2TpZul3Xj1Nja8fllqyEKo75ZOZDR35hP9lpxmCIorOirLxJ+0ow9n+2J8L/mE
	zGRQ==
X-Gm-Gg: AZFdTZfKnnSo2bq+ebNv7Vh/6x5nqMWto6XUo3iVbLcl/OdcpU2ybQuy+PNq/GJ9e8E
	emqR7SErEz1XcoTr88w4Kn2WIVHxVRis7hoLBPcCKt05UNyx0i80DJHGF8sQPDaHNIFmKyXue0e
	FO/xVoQyH9Y03bQWmXsdGOir91CFZYa6w066Oqv7syFQHGjxkTLd9gi/t8urxiuOeiDZNX3sM/C
	cKPDA/7K8r4516KC/ZSDyO83DmazuH+BStVV+ILv8jLIgf4NOOKrJGLsb+cvlnbK++1jD/KV3IW
	affB+a/Mfy2rDA8wQzY2Vi+4IhXgj7qznrAVUGEnop30NhZVJ4RR7O9/pV3+WmX86Eud14Zd50D
	aEfwAe3y0sRh0c8BmOUYjHXOSSJv7Mnu99AQ5l1K7SnWfH6gA1IrOoD9DO6I32eh4JAzoF9JdTr
	ZrLh76Yu0R/GKk63Dl5wkpm9Z4x36fNT9ubLgG5aw9e9El11OsExOsST4JuEfCHoa6W6k/1+bZY
	k7j
X-Received: by 2002:a05:7300:bb0a:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a726021famr7229052eec.22.1797593987492;
        Fri, 18 Dec 2026 03:39:47 -0800 (PST)
X-Received: by 2002:a05:7300:bb0a:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a726021famr7229011eec.22.1797593986845;
        Fri, 18 Dec 2026 03:39:46 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:46 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 10/15] wifi: ath12k: add QCN9575 cookie and descriptor HAL operations
Date: Fri, 18 Dec 2026 17:09:02 +0530
Message-ID: <20261218113907.2492733-11-praneesh.p@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251b84 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=t2dKXyrxn0FRRF7a5L4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9NecR2vsrd73
 b6uLDYV19GKOPhGwuChGz/nFhVJ/nFkDODTLl6Dh6oxfLaNkQHnGujf+1DM8dHqtf+RBMukQAQ8
 bfuJleEJ2c2QgObYXiEa67OEO45hL20=
X-Proofpoint-GUID: t_ChFpNDfv59UAW_ux3kLMyoCIz9u1xz
X-Proofpoint-ORIG-GUID: t_ChFpNDfv59UAW_ux3kLMyoCIz9u1xz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6K0uhxu8Fhe3
 BzYpG9NQqLLcg3PgOQfxI1cMt5OXM+8bFgMvewD4z51D+ts2aF5uw63DgFPG2jV7W5n88I1h4jR
 +6rxav/jR9uOrPZX7bN/8tDfhge26yp5IAyaYncaPAgNMIR4lW3V/pdRqTaknPDrydNbkHJeiMf
 laXT1QpbhPkuOzZCNO5cbKxMu9BHQzCUGXFmUMxYVQDGWvn857DKH7EB+IRH/VIOXg9Pmon7Q/3
 80Mbc8mwjpJX7e1yuiLlUAI5+ESEm98l4OS8Y//0mm8y9LEUWJpn0TLV+3jJw+wweREncrcU4pJ
 mMI23m+8F+/pJS1T2jDEpEw5CkPfOh7fasM0i85hDIMruzRzxvG3aeGtZUcNee9V+k6Huz1J8rA
 +m9w95IgBLEMxSAaWq/m4TYBnGvaBlNQk4jGwO/nXOSVUffCVWfnoH/E0jJaD+0NF+FfziIPo1o
 ejBKjeGyCWLoAeQz8hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

QCN9575 datapath initialization requires REO and TQM hardware cookie
conversion, link-descriptor return-manager selection, REO command-ring
initialization and transmit bank programming.

Add the REO cookie and queue-lookup register offsets, configure TQM cookie
conversion, and implement TCL bank programming. Register the QCN9575 HAL
operations using the shared REO cookie-conversion and 64-bit command-ring
helpers.

Return link descriptors to the CUMAC idle list regardless of the selected
CUMAC device ID. Rename the Wi-Fi 8 return-manager selector to describe
this ownership while preserving its encoded value.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   | 58 +++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 42 ++++++++++++--
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   | 15 +++++
 3 files changed, 111 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index f83793acd795..d21ff6ee0544 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -3,6 +3,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 #include "../debug.h"
+#include "../dp.h"
 #include "../hal.h"
 #include "../hif.h"
 #include "hal.h"
@@ -436,3 +437,60 @@ u32 ath12k_wifi8_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc
 
 	return len;
 }
+
+void ath12k_wifi8_hal_cc_config(struct ath12k_base *ab)
+{
+	u32 cmem_base = ab->qmi.dev_mem[ATH12K_QMI_DEVMEM_CMEM_INDEX].start;
+	u32 tqm2sw_cc_enable1 = HAL_TQM_SW_CC_CFG_TQM2SW0_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW1_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW2_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW3_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW4_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW5_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW6_EN;
+	u32 tqm2sw_cc_enable2 = HAL_TQM_SW_CC_CFG2_TQM2SW7_EN |
+			       HAL_TQM_SW_CC_CFG2_TQM2SW8_EN;
+	u32 tqm_base = HAL_SEQ_WCSS_UMAC_TQM_REG;
+	u32 val;
+
+	if (ath12k_ftm_mode)
+		return;
+
+	ath12k_hal_reo_cc_config(ab);
+
+	/* Enable HW CC for TQM */
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_COOKIE_CFG0, cmem_base);
+
+	val = u32_encode_bits(ATH12K_CMEM_ADDR_MSB,
+			      HAL_TQM_SW_COOKIE_CFG1_CMEM_BASE_ADDR_MSB) |
+	      u32_encode_bits(ATH12K_CC_PPT_MSB,
+			      HAL_TQM_SW_COOKIE_CFG1_COOKIE_PPT_MSB) |
+	      u32_encode_bits(ATH12K_CC_SPT_MSB,
+			      HAL_TQM_SW_COOKIE_CFG1_COOKIE_SPT_MSB) |
+	      u32_encode_bits(1, HAL_TQM_SW_COOKIE_CFG1_ALIGN);
+
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_COOKIE_CFG1, val);
+
+	/* Enable conversion complete indication */
+	val = ath12k_hif_read32(ab, tqm_base + HAL_TQM_TX_COMPLETION_MISC_CFG);
+	val |= u32_encode_bits(1, HAL_TQM_TX_COMPLETION_MISC_CFG_RELEASE_PATH_EN) |
+	       u32_encode_bits(1, HAL_TQM_TX_COMPLETION_MISC_CFG_ERR_PATH_EN) |
+	       u32_encode_bits(1, HAL_TQM_TX_COMPLETION_MISC_CFG_CONV_IND_EN);
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_TX_COMPLETION_MISC_CFG, val);
+
+	val = ath12k_hif_read32(ab, tqm_base + HAL_TQM_SW_CC_CFG);
+	val |= u32_encode_bits(1, HAL_TQM_SW_CC_CFG_GLOBAL_EN) |
+	       tqm2sw_cc_enable1;
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_CC_CFG, val);
+
+	val = ath12k_hif_read32(ab, tqm_base + HAL_TQM_SW_CC_CFG2);
+	val |= tqm2sw_cc_enable2;
+
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_CC_CFG2, val);
+}
+
+void ath12k_wifi8_hal_tx_configure_bank_register(struct ath12k_base *ab,
+						 u32 bank_config, u8 bank_id)
+{
+	ath12k_hif_write32(ab, HAL_TCL_SW_CONFIG_BANK_ADDR + 4 * bank_id, bank_config);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index 6bbc0f54e60e..565d039b9651 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -25,6 +25,8 @@
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00f04000
 #define HAL_SEQ_WCSS_UMAC_TQM_REG		0x00f08000
 
+#define HAL_TCL_SW_CONFIG_BANK_ADDR		0x00f130e0
+
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00004000
 #define HAL_TCL1_RING_TP			0x00004004
@@ -51,6 +53,34 @@
 #define HAL_TQM2SW0_RELEASE_RING_BASE_LSB	0x0000073c
 #define HAL_TQM2SW1_RELEASE_RING_BASE_LSB	0x000007b4
 
+/* TQM cookie config */
+#define HAL_TQM_SW_CC_CFG					0x00001220
+#define HAL_TQM_SW_CC_CFG_TQM2SW0_EN				BIT(1)
+#define HAL_TQM_SW_CC_CFG_TQM2SW1_EN				BIT(2)
+#define HAL_TQM_SW_CC_CFG_TQM2SW2_EN				BIT(3)
+#define HAL_TQM_SW_CC_CFG_TQM2SW3_EN				BIT(4)
+#define HAL_TQM_SW_CC_CFG_TQM2SW4_EN				BIT(5)
+#define HAL_TQM_SW_CC_CFG_TQM2SW5_EN				BIT(6)
+#define HAL_TQM_SW_CC_CFG_TQM2SW6_EN				BIT(7)
+#define HAL_TQM_SW_CC_CFG_GLOBAL_EN				BIT(8)
+
+#define HAL_TQM_SW_CC_CFG2					0x00001224
+#define HAL_TQM_SW_CC_CFG2_TQM2SW7_EN				BIT(0)
+#define HAL_TQM_SW_CC_CFG2_TQM2SW8_EN				BIT(1)
+
+#define HAL_TQM_TX_COMPLETION_MISC_CFG				0x00001310
+#define HAL_TQM_TX_COMPLETION_MISC_CFG_RELEASE_PATH_EN		BIT(0)
+#define HAL_TQM_TX_COMPLETION_MISC_CFG_ERR_PATH_EN		BIT(1)
+#define HAL_TQM_TX_COMPLETION_MISC_CFG_CONV_IND_EN		BIT(3)
+
+#define HAL_TQM_SW_COOKIE_CFG0					0x00001314
+
+#define HAL_TQM_SW_COOKIE_CFG1					0x00001318
+#define HAL_TQM_SW_COOKIE_CFG1_CMEM_BASE_ADDR_MSB		GENMASK(7, 0)
+#define HAL_TQM_SW_COOKIE_CFG1_COOKIE_PPT_MSB			GENMASK(12, 8)
+#define HAL_TQM_SW_COOKIE_CFG1_COOKIE_SPT_MSB			GENMASK(17, 13)
+#define HAL_TQM_SW_COOKIE_CFG1_ALIGN				BIT(18)
+
 /* Ring size masks */
 #define HAL_TCL_STATUS_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
 #define HAL_TX_EXCEPTION_RING_BASE_MSB_RING_SIZE	GENMASK(15, 0)
@@ -144,6 +174,7 @@
 #define HAL_REO1_RING_PRDR_INT_SETUP_BATCH_COUNTER_THOLD GENMASK(14, 0)
 #define HAL_REO1_RING_MSI1_BASE_MSB_MSI1_ENABLE		BIT(8)
 #define HAL_REO1_RING_MSI1_BASE_MSB_ADDR		GENMASK(7, 0)
+
 #define HAL_REO_REO2SW1_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
 #define HAL_REO_REO2SW6_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
 #define HAL_REO_SW2REO_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
@@ -173,9 +204,8 @@
  * enum hal_wifi8_rx_buf_return_buf_manager - manager for returned rx buffers
  *
  * @HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST: Buffer returned to WBM idle buffer list
- * @HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST: Descriptor returned to WBM idle
- *	descriptor list, where the device 0 WBM is chosen in case of a
- *	multi-device config
+ * @HAL_RX_BUF_RBM_WBM_IDLE_DESC_LIST: Descriptor returned to the CUMAC WBM
+ *	idle descriptor list, independent of the selected CUMAC device ID
  * @HAL_RX_BUF_RBM_FW_CHIP1_BM: Buffer returned to chip 1 FW
  * @HAL_RX_BUF_RBM_FW_CHIP2_BM: Buffer returned to chip 2 FW
  * @HAL_RX_BUF_RBM_FW_CHIP0_BM: Buffer returned to chip 0 FW
@@ -198,7 +228,7 @@
  */
 enum hal_wifi8_rx_buf_return_buf_manager {
 	HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST,
-	HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST,
+	HAL_RX_BUF_RBM_WBM_IDLE_DESC_LIST,
 	HAL_RX_BUF_RBM_FW_CHIP1_BM,
 	HAL_RX_BUF_RBM_FW_CHIP2_BM,
 	HAL_RX_BUF_RBM_FW_CHIP0_BM,
@@ -238,4 +268,8 @@ void ath12k_wifi8_hal_ce_dst_set_desc(struct hal_ce_srng_dest_desc *desc,
 u32
 ath12k_wifi8_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc *desc);
 
+void ath12k_wifi8_hal_cc_config(struct ath12k_base *ab);
+void ath12k_wifi8_hal_tx_configure_bank_register(struct ath12k_base *ab, u32 bank_config,
+						 u8 bank_id);
+
 #endif /* ATH12K_WIFI8_HAL_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index 9ab8d9d0cd68..f5c3da39fac2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -183,6 +183,12 @@ const struct ath12k_hw_regs qcn9575_regs = {
 
 	/* REO DEST ring address */
 	.reo2_ring_base = 0x000008c0,
+	.reo1_sw_cookie_cfg0 = 0x0000006c,
+	.reo1_sw_cookie_cfg1 = 0x00000070,
+	.reo1_qdesc_lut_base0 = 0x00000074,
+	.reo1_qdesc_lut_base1 = 0x00000078,
+	.reo1_qdesc_addr = 0x0000007c,
+	.reo1_qdesc_max_peerid = 0x00000088,
 	.reo1_ring_base_lsb = 0x00000848,
 	.reo1_ring_base_msb = 0x0000084c,
 	.reo1_ring_id = 0x00000850,
@@ -339,6 +345,11 @@ static int ath12k_hal_srng_create_config_qcn9575(struct ath12k_hal *hal)
 	return 0;
 }
 
+static u8 ath12k_wifi8_hal_get_idle_link_rbm(struct ath12k_hal *hal)
+{
+	return HAL_RX_BUF_RBM_WBM_IDLE_DESC_LIST;
+}
+
 const struct hal_ops hal_qcn9575_ops = {
 	.create_srng_config = ath12k_hal_srng_create_config_qcn9575,
 	.ce_dst_setup = ath12k_wifi8_hal_ce_dst_setup,
@@ -351,6 +362,10 @@ const struct hal_ops hal_qcn9575_ops = {
 	.ce_src_set_desc = ath12k_wifi8_hal_ce_src_set_desc,
 	.ce_dst_set_desc = ath12k_wifi8_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi8_hal_ce_dst_status_get_length,
+	.cc_config = ath12k_wifi8_hal_cc_config,
+	.get_idle_link_rbm = ath12k_wifi8_hal_get_idle_link_rbm,
+	.reo_init_cmd_ring = ath12k_hal_reo_init_cmd_ring_tlv64,
+	.tx_configure_bank_register = ath12k_wifi8_hal_tx_configure_bank_register,
 };
 
 const struct ath12k_hw_hal_params qcn9575_hal_params = {
