Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593995;
	b=37nBtTC4kvZCDO6v0ebqkTJTmVAPIpF/wh4Ypb8rPh0+aCU84fG5nvKHnAjQBYabCrBZ
	 9AFBviUSrPvX2CWKb1LENRQRxMAZ0WmbZQwOewy2U/uahIFN8KCgEdu18rCWum0ATA0rv
	 nP78kqf35GcVq4P/mzH2yq16ak937ItnFcDvMbg1ZKbK4G9ijyYo00rFm5tXHRW3mSnK5
	 +KTsuQU74t31y1s4ag8sHZKwBUzkrK4JwccruvSZcv64ol5hb+NhbkdALgq3PLQclVvvb
	 mMDIrn2Ourjv0dTwl0yMuiGIKWjSbxJRu+WZ/6OhN2ydf+0wIJB18W/DA5lfvc9sg1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r/5O1rNU2TlSXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=;
	b=PxWKCT76zNKvZACne+kwFt1jjSlgk1FtU2sNHLlzWcZsh2kpcyMTd0gLgumIuD5nsZ1t
	 cHi6DaGMNMVDGQOjdilJ7LnLoGH0zgd0RrrwCksqY+6ydhTjBU0skphhsyQTqEpnk94ls
	 CQ/cn4HgBMitRXhxLBTHAu2qpRuMAPmL3+GQ3gJhMCTTuwNw2bMqtZF6cb+MeXrUD5h3z
	 cjUKaVIkNsuPN7pzGO/KicMfYUvcKXL6j0d9QPY+Hex98SVFIrUqluHANke0VQ+blhPI+
	 3vS7i5AKXyBSSuDwUgJ8kGNvdBUHo6yVgQJKnfMhQwToN1zNyqfJsUbmLJ0qDgbwv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hl/d2nry";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GoIiicGm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C91606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C91606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hl/d2nry;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GoIiicGm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8T92015403
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/5O1rNU2Tl
	SXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=; b=hl/d2nryHX0EC9otG1jDZFmQwqF
	yfQcct7kpIJW6uknizA/JV6fVBtIlTCkMOYvKCpadaPZVyBCrxMKO+30oWNgP/PE
	w1CsvuFzo1FFSDhKfN8CJlF1NzmAnasxjDj8yb98KpOreici6zywjOzQEZfDTOLJ
	mqo7o2RiDMV7DqK/MW1laQ5xVb1+0xZLRek0IgA7yHjv1j2wzFdlpNsByVB9n7xE
	ItCJsdvnSl9qH0b/51UaN5qGr/uPvM58UfdIuno5h/0Jjx4euyWPFIpItSex6neg
	nI3gj2TXqHvyAH1qjiaebukAER11NhJg3H7EU4Y9IYx331xc23UsFpYVHPA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abfdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:53 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1797264eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593993; x=1798198793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/5O1rNU2TlSXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=;
        b=GoIiicGm/7v93fhhPehj6bZfqQA6IvxHTwMabYzKQnpIwMRQ/vbZx/AvxeuEJ3RhVZ
         T3BcPEWNHwzQup3D3uQdLHXVLvtuZUS2fxiC4Zz/MmiAjyx4O1QiPnjT3BH+xoUk2tY0
         Ax+Hkym5vZxFw9UOnbUDoj9sLqvueCYnDfjRb9H9CrLxd6IuED6XeD2mPvY0fiQxOzDp
         ExUTFuUyHTMzhFcCniUWNJAm4b4SX4FnJPPUvv59x0wEHUSX5XFSb5O+ONOhO6YObwdN
         FvOqjODGQgQ335Lz4mqdZdZdWLdfzYHr7QMQ8z/8w9OFPUs9KFyc2NNQnrMIrpoHDIrg
         TPRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593993; x=1798198793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/5O1rNU2TlSXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=;
        b=dK1g5RcH3lXskuQWdfwllCR1DllC+Ovmr7xBD0iOde1biD9iJYuUNai/NhPAUxvzKx
         uzABVYxWQeK02HdYLFseRb31OoukMfBbU6qyoPzg7ANK4h90nRd07b1CgupRxyaql7Ve
         8sMK7n/3Z7n2fDFB6yzNuA8LcZJUQKSwbdxaJzeqQrybT0suVZ++3J4BvYVWODCBTUMe
         5EXwGvbpHKPi2DgXBURWWwKOuaOe4PqaAx1IwApunMgTMHzbx9B6npbmPTKKjkTWxJtI
         SUjP41Y4jn3TgRzi6oNkJcttsmF64hplIKk57PvEmCydl0AX9dWc49g3xdGWVzV0p28H
         oAwA==
X-Gm-Message-State: AB4q+uGupztB767YIvQobBPYyRsM1NJ6Q7oCgPjJWtI9M5kVLFmcKkAH
	tfIx22irQHqBMXofXGtnbjbRKyL3JRotE1PszH+vURt7b4ZAGrFqJIryGoUUBCaNiYnelLxiwVV
	Xbb0s6XXMBpohRocessYNFcOXqze7r21mIQ1oVO0eHV+gj9y4F9/3ZnkOR7I0BNbwPGDgFmNbVP
	5WkA==
X-Gm-Gg: AZFdTZeYY/jaQQxit+ui+ih694QiMw8UNbcWwDhlI3tr2Hr4WoMvyWUEBRdI8WcNvmN
	1g1z4xG8PxAV33FtwJbyTf5Id/MdcuEkPgLy/9Uu27tLXpj0I0HJ5TflLaJAJUPIa6XLkWpmtAu
	HHj4z8woImPW40dqBRffTfzwN5+xlFLnkF0C2rsgWKhCTdn0mK07tLjWZ3+93YDuWkYhSnQva7q
	2kWQVf5PZpvX1vP65FL9pcwbtIcy9BQPUKjWVOy5+hMKLr/VC2BCUGlNZJ95F44viOg/SMCPdta
	KpmAE2Tm7q+FemMAi1wbm52BjsDga1Q1G7sZN0POgrM2Dm99D55xxYoNfvIfoimgl5YwhQmFC25
	zYYD2EAyBABjs9tD7dMpRscpyxJn3EJScJKoy537NlTVnMRUmsgTyQ7SiLI2Z06XGgCY3vuMMc8
	5na+z5wy69K887eEZlW1nLhfZutl9Nn2MDLRUsJ4OIRBB1loNwY/e6gr8N4kjndhlECTHjgk4lm
	tZQ
X-Received: by 2002:a05:7300:80d0:b0:386:964d:45d2 with SMTP id 5a478bee46e88-38a725a4b6amr7071600eec.11.1797593992795;
        Fri, 18 Dec 2026 03:39:52 -0800 (PST)
X-Received: by 2002:a05:7300:80d0:b0:386:964d:45d2 with SMTP id 5a478bee46e88-38a725a4b6amr7071553eec.11.1797593991998;
        Fri, 18 Dec 2026 03:39:51 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:51 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 12/15] wifi: ath12k: configure QCN9575 REO error routing
Date: Fri, 18 Dec 2026 17:09:04 +0530
Message-ID: <20261218113907.2492733-13-praneesh.p@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251b89 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=KSsaxRBl7GKXmA-IosoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX0KxzR0UMHc58
 +kZYxB++FNoVDqK6X+v+uWW2ArKeFcosMyVENJHhuHO3Z9WKg0ir/E8hEvwEFKU/LLfaM+4J+fO
 BY8QTYXSwd6lmuVv8PzutP4VqvBc+ng=
X-Proofpoint-GUID: NQG1Y65FOMusZ5CaXkyJAzhk1D6TvL6S
X-Proofpoint-ORIG-GUID: NQG1Y65FOMusZ5CaXkyJAzhk1D6TvL6S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/roSwLYoM98k
 OrverCLkgx3VzEUUSRC6f+ZKbTDyz5S6CFL77uR3BBowUYv/2H++/wGBk1UPak00Us9J01rA+wV
 pFbp0+iqYhufTE3ppjt+FvdUjdqzQ7RLs55rhbJ8nodbQyDEwyCjKvYHyfJJhLgAau/LCDMMrth
 B/H25PTZAxtubmMSgQm1ygOATsVDpt7w/DeRQcdRM4xOPNqlmUHHubFxx7OwAnRY1tQsvo962Er
 iuM3h4x/ThUHCU+apHbsY7oLevHuGCoRSb3OJiNzzFTQKb8NkoOSO91K0jQ8ZM4Sx8b0ehWyY56
 U8xG2kuGz47xy2gl0q+92/dJcGNLsc66jQ2RPbd6WKS9Zgo35AJASR6/m6uxpvugJ5r/Nmw+i03
 WFiuZvvm24QwzTO880xrc2mZTeyYEUkwdYV2YvGRbfQhn/xI1XfkU2DUNPyCchxwLziSHiHM44M
 9rwEVP+j01M8gpyIU2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

QCN9575 uses explicit error destinations for REO and RXDMA errors
instead of normal RDI-based receive routing. Data and management
REO errors use separate destination rings.

Extend ath12k_wifi8_hal_reo_hw_setup() to route REO data errors,
fragment and BAR errors, and RXDMA errors to REO2SW6. Route management
REO errors to REO2SW8. Enable descriptor delinking and return-buffer
manager overrides for error handling, and disable cookie conversion
on REO2SW0 and the management rings.

Program the separate SW5 fragment and BAR error-destination fields in
IX1 so all five regular receive destinations route these errors to
REO2SW6.

Keep REO MSDU fetch optimization and MSDU link sharing disabled as part
of the QCN9575 datapath configuration. These controls affect receive
processing in addition to error routing; preserve the other MISC_CFG_1
bits when programming them.

Program the contiguous error-destination fields through a shared helper
using field_prep() for the runtime mask. Keep the mixed data and
management mappings explicit, preserving the register read/write order
and destination values.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 61 ++++++++++++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.c    | 96 +++++++++++++++++++
 2 files changed, 157 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index bab41c565499..460588bb5360 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -97,6 +97,8 @@
 
 /* REO DEST RING CTRL AP IX registers */
 #define HAL_REO1_GEN_ENABLE				0x00000000
+#define HAL_REO_ERROR_CODE_REO_DELINK		0x00001bd0
+#define HAL_REO_ERROR_CODE_RBM_OVERRIDE		0x00001bd4
 #define HAL_REO1_DEST_RING_CTRL_AP_IX_0		0x00001be0
 #define HAL_REO1_DEST_RING_CTRL_AP_IX_1		0x00001be4
 #define HAL_REO1_DEST_RING_CTRL_AP_IX_2		0x00001be8
@@ -107,6 +109,65 @@
 #define HAL_REO_IX_FIELD_WIDTH			5
 #define HAL_REO_NUM_RDI_ENTRIES			32
 
+#define HAL_REO_RXDMA_ERROR_CODE_REO_DELINK	0x00001c54
+#define HAL_REO_RXDMA_ERROR_CODE_RBM_OVERRIDE	0x00001c58
+#define HAL_BAR_REO_ERROR_CODE_DELINK		0x00001df4
+#define HAL_REO_RXDMA_ERROR_CODE_ALL		GENMASK(21, 0)
+#define HAL_REO_ERROR_CODE_ALL			GENMASK(15, 0)
+
+#define HAL_REO1_MISC_CFG_1				0x0000190c
+#define HAL_REO1_MISC_CFG_1_REO_ERR_DELINK_ENABLE	BIT(3)
+#define HAL_REO1_MISC_CFG_1_RXDMA_ERR_DELINK_ENABLE	BIT(4)
+#define HAL_REO1_MISC_CFG_1_REO_MSDU_FETCH_OPTIMIZE	BIT(1)
+#define HAL_REO1_MISC_CFG_1_REO_MSDU_LINK_SHARING_EN	BIT(10)
+
+#define HAL_REO1_COOKIE_CONV_EN_RING			0x00001910
+#define HAL_REO1_COOKIE_CONV_REO2SW0_EN			BIT(0)
+#define HAL_REO1_COOKIE_CONV_REO2SW8_EN			BIT(8)
+#define HAL_REO1_COOKIE_CONV_REO2SW9_EN			BIT(9)
+#define HAL_REO1_COOKIE_CONV_REO2SW11_EN		BIT(20)
+
+/* REO error ring config for destinations */
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX0			0x00001c84
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR		GENMASK(4, 0)
+
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX1			0x00001c88
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR		GENMASK(4, 0)
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW6_ERR		GENMASK(9, 5)
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW8_ERR		GENMASK(19, 15)
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW9_ERR		GENMASK(24, 20)
+
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX2			0x00001c8c
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW11_ERR		GENMASK(24, 20)
+
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX0		0x00001de8
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR	GENMASK(4, 0)
+
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX1		0x00001dec
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR	GENMASK(4, 0)
+
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX0		0x00001df8
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR	GENMASK(4, 0)
+
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX1		0x00001dfc
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR	GENMASK(4, 0)
+
+/* REO RXDMA error destination mapping */
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX0	0x00001c5c
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_0		GENMASK(4, 0)
+
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX1	0x00001c60
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_6		GENMASK(4, 0)
+
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX2	0x00001c64
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_12	GENMASK(4, 0)
+
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX3	0x00001c68
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_18	GENMASK(4, 0)
+
+#define HAL_REO1_MISC_CFG_2				0x00001c7c
+#define HAL_REO1_MISC_CFG_2_BAR_REO_ERR_DELINK_ENABLE	BIT(12)
+
 /* REO CMD R2 address */
 #define HAL_REO_CMD_HP				0x00003020
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
index a5b6497139de..9828411dcdb4 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
@@ -30,6 +30,23 @@ static void ath12k_wifi8_reo_dest_ring_ctrl_setup(struct ath12k_base *ab,
 	ath12k_hif_write32(ab, reo_base + reg_addr, hash_map);
 }
 
+/* Destination fields are contiguous and HAL_REO_IX_FIELD_WIDTH bits wide. */
+static void ath12k_wifi8_hal_reo_err_dest(struct ath12k_base *ab,
+					  u32 reg, u32 mask,
+					  unsigned int num_fields, u8 dest)
+{
+	u32 reg_addr = HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) + reg;
+	u32 val = ath12k_hif_read32(ab, reg_addr);
+	u32 i;
+
+	for (i = 0; i < num_fields; i++) {
+		val = (val & ~mask) | field_prep(mask, dest);
+		mask <<= HAL_REO_IX_FIELD_WIDTH;
+	}
+
+	ath12k_hif_write32(ab, reg_addr, val);
+}
+
 void ath12k_wifi8_hal_reo_hw_setup(struct ath12k_base *ab)
 {
 	u32 stride = sizeof(u32) * BITS_PER_BYTE / HAL_REO_IX_FIELD_WIDTH;
@@ -75,4 +92,83 @@ void ath12k_wifi8_hal_reo_hw_setup(struct ath12k_base *ab)
 		ath12k_wifi8_reo_dest_ring_ctrl_setup(ab, start, end,
 						      ix_regs[j]);
 	}
+
+	/* Override ring selection for error packets instead of using RDI */
+	ath12k_hif_write32(ab, reo_base + HAL_REO_RXDMA_ERROR_CODE_RBM_OVERRIDE,
+			   HAL_REO_RXDMA_ERROR_CODE_ALL);
+	ath12k_hif_write32(ab, reo_base + HAL_REO_ERROR_CODE_RBM_OVERRIDE,
+			   HAL_REO_ERROR_CODE_ALL);
+
+	/* Enable delinking for error packets */
+	ath12k_hif_write32(ab, reo_base + HAL_REO_RXDMA_ERROR_CODE_REO_DELINK,
+			   HAL_REO_RXDMA_ERROR_CODE_ALL);
+	ath12k_hif_write32(ab, reo_base + HAL_REO_ERROR_CODE_REO_DELINK,
+			   HAL_REO_ERROR_CODE_ALL);
+	ath12k_hif_write32(ab, reo_base + HAL_BAR_REO_ERROR_CODE_DELINK,
+			   HAL_REO_ERROR_CODE_ALL);
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_MISC_CFG_1);
+	val |= u32_encode_bits(1, HAL_REO1_MISC_CFG_1_REO_ERR_DELINK_ENABLE);
+	val |= u32_encode_bits(1, HAL_REO1_MISC_CFG_1_RXDMA_ERR_DELINK_ENABLE);
+	val &= ~HAL_REO1_MISC_CFG_1_REO_MSDU_FETCH_OPTIMIZE;
+	val &= ~HAL_REO1_MISC_CFG_1_REO_MSDU_LINK_SHARING_EN;
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_MISC_CFG_1, val);
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_MISC_CFG_2);
+	val |= u32_encode_bits(1, HAL_REO1_MISC_CFG_2_BAR_REO_ERR_DELINK_ENABLE);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_MISC_CFG_2, val);
+
+	/* disable cookie conversion for mgmt and REO2SW0 rings */
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_COOKIE_CONV_EN_RING);
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW0_EN;
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW8_EN;
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW9_EN;
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW11_EN;
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_COOKIE_CONV_EN_RING, val);
+
+	/* Route data errors to REO2SW6 and management errors to REO2SW8. */
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX1);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW6,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW6,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW6_ERR);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW8,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW8_ERR);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW8,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW9_ERR);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX1, val);
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX2);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW8,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW11_ERR);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX2, val);
+
+	/* Route the uniform REO, fragment, BAR and RXDMA error groups to REO2SW6. */
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX0,
+				      HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR,
+				      5, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX0,
+				      HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR,
+				      5, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX1,
+				      HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR,
+				      1, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX0,
+				      HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR,
+				      5, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX1,
+				      HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR,
+				      1, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX0,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_0,
+				      6, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX1,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_6,
+				      6, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX2,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_12,
+				      6, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX3,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_18,
+				      4, DESTINATION_RING_CTRL_SW6);
 }
