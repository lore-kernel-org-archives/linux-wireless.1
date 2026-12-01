Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145955;
	b=Le2CUQeWOsBO+ZZdp0k4sMsmtujiQe28oMrs2GXGBa+3Cp+DrnFOI8rEWojpMTFxtAdF
	 GLpsKmY588ptXz7QQ3QzRzaFVKv09JB9CNNOlc8zygoqd6IPP/0ryQANYXfBEQE/YuNio
	 xIoinIAa15Ut2SxWWCj7Mv2RW01Re4/sR+iHfr0Z909RnkNiaTgUR6HLLj7or3mKzusEP
	 pxgqH9sDvxOTIGAIiku+GA7mg9mS8Bz3yIMBf8I4QuXaSTDNzWC1Q3eKPZeJMIaX9UVGK
	 jPrz6owBZ8WkZY46vLbRxYNR74oHnQrUPmeE6K/VL866aqbTnwIrcavWTqSiIfLQ3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBEOfnFPv+o=;
	b=MrbXz/JNcKiC/wPUzJ1niVJwQfWOn62Fb8l4DjrnOuo8JW6tIxAcVWLRm3j0POHqDeK4
	 6K/982sc2lDQ9s/ldwm9LAHWb57jf+lAa6HdPC7NOvZDi90VJk6O48NnvoN6X43psPG1h
	 r/CNuggQkJ3dPiPEqIDm5HjejItvWsuhNgrZb0ctyC7f9NxcWwIuQAmpFfReXpuLnYxbJ
	 +Y30swQycK4X2eSDCpSk11DF+yMXRC9O3eylXFaRKLf6GLrJMawOn1JlJIHLbrYKtHB8j
	 ZCo4iKVxAFnQ5F/8YkywzgBzhqSPi/JyfdwNsIZKe29qrlS9e4ypNtyyavXR4NvCHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WoX98as+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PQOcnRpZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B9D606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 17:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B9D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WoX98as+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PQOcnRpZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6irc2347385
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 17:25:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBE
	OfnFPv+o=; b=WoX98as+IyRPQ3Seda4ELVVBXvvi6+vMr9DDCm9Za6z6PSOlkdG
	FV+EZRgTROk+U1Ze2noxoTd2WCAM+zWRZefbuuQvz3TsOXjSOgLsVvrDVBUivwD5
	9My3x99Gt9YB8E1e0nMWYRh5yTzTJR/gHpdeu8t68t0fQ1/9YFN+FHhU2zNxyamp
	1sdSgbtT4h338sK2kITVV9f7dWR+flqa7gujyA0ak724nuuSD32IM1rBYoiIal9b
	h2Gr2iEv2m+1m4TOtjvbqMOFc3j7N4KD29z1yNAJ+ksI1LbV//SjDnVRlTAEc1el
	AnywSFmLzSwezfBGwkwRPRCGBbR5zkwV0NA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjq8g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 17:25:54 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-14373747468so11519605c88.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 09:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145954; x=1796750754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBEOfnFPv+o=;
        b=PQOcnRpZq7/9Qut/TDgqbxyeCv25j4OP1hyS+sWzOOlerSkZ+yILsJti2RJhdLV/yT
         W4jGqs04xIxeWHl09wHzc45TwAbbdpMNV3r/UdHqj/XDRsYlxoopYC2xxK9arAxdnrFa
         oo6dboPMSxiOrfrr0ZLdj9Fh6ZuW4tfllOUpxzjWVLHe5MGvzlbPtGRtQKZzTt4w89wQ
         50iEgPeLz7GX1asE8e3NqO/bY02g6a7ZBm++XVdR+pLsQE7/7v2Wyzo7pDemxbHQ+5ei
         DZS4DJL/lark3B4CDiUPi081Q3j1LO5G9g+ubyrNWKQwR2Lq73QfsVANHn8u+9bC2xNF
         9pgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145954; x=1796750754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBEOfnFPv+o=;
        b=vYoG028X34AwbPDubMkKThrirSs+yGkKyZLd0tmvr5hng+lgrWST1C5KvnedX4Hgpt
         xEI1xvhxLXJ3oc14trC6vt1OMLFhEqVjghYEyrh+ZwYx/gs2YG8oga0t80ebZJi+sTDU
         mc5bBbeZBWZJI+O3tQJ5xt5D6bZLFhZmqTHe2ImzG5YlNZXqDirJE5X2chA6+A2GZchr
         gqLUFn6VBvFBhFeWmfAt5bcbPDS6F7EpjgXnQehOgEhMF7lz6FeBL2qoeRmo+VD9gJog
         3P1eT3JYCiZfvQIeJUQmNV1f0c64ZpeHO6TH8pdYF5ienU5DmUulheaZYmsWeHZfEyL7
         +wlg==
X-Gm-Message-State: APuU4Z+Z1t0M9tTTQ4p5A56Y4NnrDw/gbLzR4SpcBHGfgNFUgJ2ZYAeW
	NTQA3QiDQw38O5Ivz4hofImWbQZIWL1ZHE3oxMZecKVmcIaVgJdaPeKaO2i9F0nXnWDXvbdmVIz
	bT7GKnciKvzz2UbVZmsc9LlRp5E9c9Cwdj/D9qceC1McgJVjyi3mliliAH+QIFpaFsNYEd2hvPc
	lh1w==
X-Gm-Gg: AZFdTZea7s7dxrptXKzjxyi5AQrVQh+Nbic0G68DiJRRTbafRqRTSb9Zh70sE2NTno8
	3tXrywOXMNhXy2waaoEUC5G6XFTz4BHnTQMRXN9qvL8eU2tkD81Ps1URqB/rfItOqgpkxrQxeXJ
	SV7EdNEvUiyGs+hCWo8IBPeqp7LmI6MSDpH23W2d2ySIUHnJocszK71hzT3LBOfJdB6hUTGulSc
	k8/uCApmCoUT3hmC48NyPk1N7J0UgnN3aYwVcnt9gg/T5u1gFdrkCdGQRukQTiTfaDO9R14/CUK
	n10V3uvH9APGkzQ4CMQfh5wlVFSYOIWWdBqL5t/b6QjZs8g8Dik/jg6quo0bVGiU3gDt8/iM+jZ
	MC+Bt9U0vGBpa/SKROIjbW3bGOS76sACupksAACyKRU6tGGceyX+ghp6bK+AxgwW/ydi5L2vTkR
	Hslbw7G1KLjbJ5+wQP5EEK0EIUU6USuLDyQiMbADtOZl+smJIbtnCPd3dMv4lAzIW1HOI9fbRzy
	8i63Cy2yQ==
X-Received: by 2002:a05:7022:f516:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5567b4783mr30281621c88.4.1796145953758;
        Tue, 01 Dec 2026 09:25:53 -0800 (PST)
X-Received: by 2002:a05:7022:f516:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5567b4783mr30281601c88.4.1796145953100;
        Tue, 01 Dec 2026 09:25:53 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm46114790eec.4.2026.12.01.09.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:25:52 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next] wifi: ath12k: Avoid using dev inside the HAL object
Date: Tue,  1 Dec 2026 22:55:47 +0530
Message-Id: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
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
X-Proofpoint-GUID: GOXzcV43KkyD_pO9Gb5eav83GtFiXFd_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX5Cq06iOE0maL
 +y/LdbydxyuFWQWw24ec7aImyzV2PQmsIsEVradP3DiIh52nS9s3+fk8UZ+lvDWbFFtsMZKHgyG
 ierwlu5B8t1on8HJEVXoQ6CczbYH6NRz9KN3Ox6FYlM0NX/RhGXWh3YojFvEmPetkQXLb715Dg3
 Ch8coOIpposKeOVUoriYBXYbldwA3/2KFDmXXs4O0jr458yrqzpWbdHdUAvdHS6pcU9IHtJoLSK
 r6Mvhw9Tr7qf9H+/sJAjBg9uxS4H98RxOqDHHj5ve0rNjrcRQE7Rcay7xyAp8yXFPV/QmUvBz5j
 kn6qluSAqYm/SEH8ZFl10Nr2MoCbblk8j8fLkKSSMuvGGk4JjxUV6mcMTbXpwlzsDEvYoOrJy7u
 tNoBwXNeL4LJJ3SzNNJu2lh0j2NXXntbIj3I5FFO9EH1bryFS8Pn6I4h60H//ZaKSYxSzRSlwqz
 gHINlnxPYUnGPwmwYNA==
X-Proofpoint-ORIG-GUID: GOXzcV43KkyD_pO9Gb5eav83GtFiXFd_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX5pRdrKvszaCd
 o16y0FffmQAP53rDTyZFQv8OkaQvmlsqpGLG8ni/DDZvlVjnGs1pIJUTFODQnWxhhvlEFaU5wbb
 QRTAJZNDdFQ/Q0EH4vLUITjggL2gdYQ=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f0322 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=nLMV9VCmVyrb_LDdGG4A:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Currently, the 'dev' pointer is stored in the HAL object, but this
is redundant because the HAL object is part of the 'ab' device handle,
which already contains a reference to 'dev'. Remove the duplicate
'dev' pointer from the HAL object and update any 'hal->dev' accesses
to use the reference in 'ab' instead. Also, pass the device handle
'ab' to ath12k_warn() rather than the HAL object.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.c       | 14 ++++++++------
 drivers/net/wireless/ath/ath12k/hal.h       |  1 -
 drivers/net/wireless/ath/ath12k/wifi7/hal.c |  7 +++++--
 3 files changed, 13 insertions(+), 9 deletions(-)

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
index 343e1636b4cc..6b26e1e22254 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1237,7 +1237,6 @@ struct ath12k_hal {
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

base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.34.1

