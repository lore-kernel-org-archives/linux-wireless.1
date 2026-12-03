Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267169;
	b=To0h0A1XgcqRzwygZzbr4/y8DcBehOO/8yejAaPnGjohhpi0MXt6JUk3TmSIT5iO5Ty7
	 xBB9yOEQVpdrpMefEp40JtUmOPB2z7kS1NFyhzO3Hxkd8Pdk1r8l4KmzAZ5KEO2mFY7pD
	 xiODxLSwDvApYbF0k9zQI+jpCU8CyGQeFa/JzRFRcJec0LtXqYqLrUgVkkAxrjsOYu89U
	 JbbL5GMSEm8EAmdc/MXpJiLq97UPDYGD5CYdlnMym56g9tCGU96dkMMuvWcRkZquejGZH
	 2VWQ/ZyOHSagmC8uXjlnZUgXboDsaDsiIOeH5WZxN5w99GNew48uWzbE32mYF6LuHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267169;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCmgcYMZdmA=;
	b=S4aVUfiDkwKTy3ZuqNqeEP8LZoqN+eMLt09EvxCaSR0o9k5+Mv4I2CSszHoslAfy6qgV
	 rIFVAseddKdQQI4QlmSZd0wBP8v5LAeLlWhcA8Nag5dCTy6qrHP9NoM0ldxNvr8kOxwgS
	 kA/jYPMZElS8luUpOfQcA3F912h6uqLwc3RgTMlebI6Cx1Y0qiP9WRcafTgbMcHuhgZnC
	 b3kuOJgQZxnGC53YfUiAXTmngw8eIAzBfX7l8SvvwAkHgwZb3Abx2YI/P3B0EZPl9WFuY
	 wugObuO2ZFiyqZbFvMIC3QLDOl3hdw9xMNs2iIFEAI6XQd+kPvZeOM+cixFhexIub0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y637qxoM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dSURhVBF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EEB606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 03:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y637qxoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dSURhVBF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367ew2626669
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 03:06:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCm
	gcYMZdmA=; b=Y637qxoMpkKfBVJqTBBIQXaSHbcbkaHigV/XgdlVtnk2oO6opWd
	XzrvV3mShASDGB7kk5YIhiPJv7cxbGGD1z9OOylbim6iqnBopRRRyNvisnD7wgv+
	Wc4zUKlEXtDPVem3bXB3GgXV2fq31cVh38uAU/0bWsswmjCPnqjceQ2XxZqa6eFS
	n6ALXCVozR6RwW+SMq9BQ0ebhjPW9Mnt/yUae7hkSnaaNTe3dYG/ouca5TKP/BVy
	9E5ES8McuJqMzx+NPmdU648gAg9cl4GWLmDPebYve+tOJQYXyfm0GAYOAARjThK2
	077/frOQ5wApTarYUHU8YHDVbA8JImIqoFQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjumbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 03:06:06 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so9039293b3a.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 19:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796267166; x=1796871966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCmgcYMZdmA=;
        b=dSURhVBFPcckFb6H0+8OuPJNrugiH/Rr4i09Us30tkJDMiZ46kirbgeFQsdC4N5Wws
         dWG3KJmTNdJh7hxgIHz0F948xIME4uc+wkRiDUuA9n2sH0UaN0yx/6LZFZy5txXeZPB1
         QcvCWygLvmN7xEIr/+llNU19hhos0Rv6xAlDO6A4O4yyERgfsBIT8EEilbX0qBCZhyGG
         XDV0ZLuxJgMxKnrDwWwYTvUAULGWX0PEYZinbZawOXlUzWOcqVALzZAACuzC3l6J3ZZ9
         nHedpiVi5vi1LSZRedxeFeVMctSDUpxOVCEUiE4wnRQScJCBwhxnfTEThJtTQCqK5qhk
         d+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267166; x=1796871966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCmgcYMZdmA=;
        b=gN1oyCiVREJ7oKq1pLo3tmeMb99wkcXGYUR+WZ3k48vGEisDI7blLIFhVWZSWGCmST
         B2ZrauA23d6dB6MvPhUkWk/+7KAbTbHrkvojfLZApK//UmhG41fSAiDIEI7nECfDhFJY
         qaYQCoUJp4WVjqQyNpMUoRApkHcehi09EaQrYKXHr+DqQK3nuFF+n+gTYy870uvSPvT/
         RpAJWtOusqN7+rWwF3ML6u4uavVI46trwwAz8i3X0Oz+1nJVzbbAZGIECSwsrH4MKNsP
         RfnBVOhLSI89nALQ+319E4Ganowy3G1tNBMVztihYoD4Pf6b38wB171mld6xbTk4Gm56
         RljA==
X-Gm-Message-State: APuU4Z/5EjJtGXjcPUW5rzXpn5lnLVfXIGP/GAnBKRa6tUY09ud6LO7X
	2nsNvHeV8vAt+syRoU3LAULoJzAtN9P37vBKppHZDe29pMfbdYRwMGkD7XDtJ86XJPPFYaUU+L8
	mlAzByjCEGBhvkGolba9+kJtUENXTbYQMON97+vcF+qBluc0tNJgO2sWxPwVVXR4ajVBwGA==
X-Gm-Gg: AZFdTZfUq5eo+bjjfpUF+dmzAtK4gVlUQ6dwwG8JPZhkZx1tUTC0TqKU0R+OXU25m8b
	iUncTqr8DtvL7t3oJukO5B/iyuNYYJBJkcj2zmTspAiZb9uCYy2KztvhVZQSfvvHiB1bTe6mvCT
	TM5Q1FOgksX3uYUz2Xzdex0RMTacsFs3BFcRulRX3PnJFpr4M0e9NOjRzIKv4qKuZ/FM4X5hGWi
	plLPwQpfqVA66rGmUGbHynhKvn0AsxiJwymCZ+knAgRtnO34/+UllPStJ0kqynDTQX4yRDg5/hq
	vPMenO014nBExBU2DtTEY+Pu8Qqz+ONsefR7ipCO7B2UjjuwpmpGBZAfVkm9AhpTwxSvkN0kzhd
	We3aYZZ3/naKiS/WfbPwtpPYpyDbk+UzBJJzzPe16wfW2BxYr3605jTpwQBuk324YlAOCVJmt0E
	2Qw4HH+eLe5bFn6DsWxVySc3M4ru/RU0LJryzKTpk21iL9UcLvhElAN12IONX0nOFvDNe8mWd3+
	QXnI2GLtpA=
X-Received: by 2002:a05:6a00:419b:b0:881:c881:96e8 with SMTP id d2e1a72fcca58-8c87c388455mr42504588b3a.23.1796267166061;
        Wed, 02 Dec 2026 19:06:06 -0800 (PST)
X-Received: by 2002:a05:6a00:419b:b0:881:c881:96e8 with SMTP id d2e1a72fcca58-8c87c388455mr42504565b3a.23.1796267165519;
        Wed, 02 Dec 2026 19:06:05 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e457d1sm22410617b3a.30.2026.12.02.19.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:06:05 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the HAL object
Date: Thu,  3 Dec 2026 08:36:01 +0530
Message-Id: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: WRpYBiCsNp8shxrm0yYWVJlgK1PCSmHf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMSBTYWx0ZWRfX/nUKLtN5Rirt
 HZnSbVkDWxP91qs5pJFDvsN50R+7dKZ0eCXYQvsHIZpNyUes1lxuetOdNhs+WrbNBGuYMg9z6MN
 nGm7l7L/ozn6CFoGNCDv2Biur0OY+Dg=
X-Proofpoint-GUID: WRpYBiCsNp8shxrm0yYWVJlgK1PCSmHf
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10dc9e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Qe8NbZ0aHHEnm21GvkMA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMSBTYWx0ZWRfX3Fc2hP2WMO9e
 0XwVFq3ITljdGRS7Oz6I0ZyCt3U4ciqHDYilcZgaYg8B7M59xIRhw9SYvNbAAGdfDstas6zdPkt
 0/vpO+xEyI6ElkpY8Q6tyTF+L41wlcs2VhoU7c66K2vPLa2JB+43HtGOAEPY3vq7k5XFex2GLTz
 4nHPKbk/OA40totRxLwMZgsMJk2cVg9oHaxAuLrFkAVFSz/D7jOpgy4Vl6dbQVRLTjlTwk6kebh
 8epFHHD2EJ4EolXVT7XGKalFDmAHJOHPm184qaXp8Va+1phNLdxMFXamZBjNzdj47SO2HWTXsIv
 axKDrudo3QXVrZcEPSmiLCGetMtZSozqgbCARZdFJBPaW6dr3axuldJtsYiXrD85YlKaiDy7Yuc
 MC3dEGGzdDj+Zi0Xo5rWTzE9dCTZ08V4AkYYVgpnD9rwqSAdRQbiL3wqNKubjF45WYNYASGE/fR
 K6mWy1oJIv5pTEFF1KQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030011

Currently, the 'dev' pointer is stored in the HAL object, but this
is redundant because the HAL object is part of the 'ab' device handle,
which already contains a reference to 'dev'. Remove the duplicate
'dev' pointer from the HAL object and update any 'hal->dev' accesses
to use the reference in 'ab' instead. Also, pass the device handle
'ab' to ath12k_warn() rather than the HAL object.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 v2:
  - changed the wifi8 references
  - Rebased

 drivers/net/wireless/ath/ath12k/hal.c       | 14 ++++++++------
 drivers/net/wireless/ath/ath12k/hal.h       |  1 -
 drivers/net/wireless/ath/ath12k/wifi7/hal.c |  7 +++++--
 drivers/net/wireless/ath/ath12k/wifi8/hal.c |  3 ++-
 4 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 8dafbe44df38..4563a3a1a120 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -153,10 +153,11 @@ ath12k_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
 
 static int ath12k_hal_alloc_cont_rdp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	size = sizeof(u32) * HAL_SRNG_RING_ID_MAX;
-	hal->rdp.vaddr = dma_alloc_coherent(hal->dev, size, &hal->rdp.paddr,
+	hal->rdp.vaddr = dma_alloc_coherent(ab->dev, size, &hal->rdp.paddr,
 					    GFP_KERNEL);
 	if (!hal->rdp.vaddr)
 		return -ENOMEM;
@@ -166,23 +167,25 @@ static int ath12k_hal_alloc_cont_rdp(struct ath12k_hal *hal)
 
 static void ath12k_hal_free_cont_rdp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	if (!hal->rdp.vaddr)
 		return;
 
 	size = sizeof(u32) * HAL_SRNG_RING_ID_MAX;
-	dma_free_coherent(hal->dev, size,
+	dma_free_coherent(ab->dev, size,
 			  hal->rdp.vaddr, hal->rdp.paddr);
 	hal->rdp.vaddr = NULL;
 }
 
 static int ath12k_hal_alloc_cont_wrp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	size = sizeof(u32) * (HAL_SRNG_NUM_PMAC_RINGS + HAL_SRNG_NUM_DMAC_RINGS);
-	hal->wrp.vaddr = dma_alloc_coherent(hal->dev, size, &hal->wrp.paddr,
+	hal->wrp.vaddr = dma_alloc_coherent(ab->dev, size, &hal->wrp.paddr,
 					    GFP_KERNEL);
 	if (!hal->wrp.vaddr)
 		return -ENOMEM;
@@ -192,13 +195,14 @@ static int ath12k_hal_alloc_cont_wrp(struct ath12k_hal *hal)
 
 static void ath12k_hal_free_cont_wrp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	if (!hal->wrp.vaddr)
 		return;
 
 	size = sizeof(u32) * (HAL_SRNG_NUM_PMAC_RINGS + HAL_SRNG_NUM_DMAC_RINGS);
-	dma_free_coherent(hal->dev, size,
+	dma_free_coherent(ab->dev, size,
 			  hal->wrp.vaddr, hal->wrp.paddr);
 	hal->wrp.vaddr = NULL;
 }
@@ -740,8 +744,6 @@ int ath12k_hal_srng_init(struct ath12k_base *ab)
 	if (ret)
 		goto err_hal;
 
-	hal->dev = ab->dev;
-
 	ret = ath12k_hal_alloc_cont_rdp(hal);
 	if (ret)
 		goto err_free_config;
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index b30a8039b2ec..89742b2e8fb5 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1247,7 +1247,6 @@ struct ath12k_hal {
 		dma_addr_t paddr;
 	} wrp;
 
-	struct device *dev;
 	const struct hal_ops *ops;
 	const struct ath12k_hw_regs *regs;
 	const struct ath12k_hw_hal_params *hal_params;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index 7c468159085f..868b14d17758 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -361,11 +361,12 @@ int ath12k_wifi7_hal_srng_get_ring_id(struct ath12k_hal *hal,
 				      enum hal_ring_type type,
 				      int ring_num, int mac_id)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	struct hal_srng_config *srng_config = &hal->srng_config[type];
 	int ring_id;
 
 	if (ring_num >= srng_config->max_rings) {
-		ath12k_warn(hal, "invalid ring number :%d\n", ring_num);
+		ath12k_warn(ab, "invalid ring number: %d\n", ring_num);
 		return -EINVAL;
 	}
 
@@ -710,6 +711,8 @@ void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 enum hal_rx_buf_return_buf_manager
 ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
+
 	switch (device_id) {
 	case 0:
 		return HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST;
@@ -718,7 +721,7 @@ ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
 	case 2:
 		return HAL_RX_BUF_RBM_WBM_DEV2_IDLE_DESC_LIST;
 	default:
-		ath12k_warn(hal,
+		ath12k_warn(ab,
 			    "invalid %d device id, so choose default rbm\n",
 			    device_id);
 		WARN_ON(1);
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index fb5402119ad6..216c036c4e2f 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -307,11 +307,12 @@ int ath12k_wifi8_hal_srng_get_ring_id(struct ath12k_hal *hal,
 				      enum hal_ring_type type,
 				      int ring_num, int mac_id)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	struct hal_srng_config *srng_config = &hal->srng_config[type];
 	int ring_id;
 
 	if (ring_num >= srng_config->max_rings) {
-		dev_warn(hal->dev, "invalid ring number: %d\n", ring_num);
+		ath12k_warn(ab, "invalid ring number: %d\n", ring_num);
 		return -EINVAL;
 	}
 

base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.34.1

