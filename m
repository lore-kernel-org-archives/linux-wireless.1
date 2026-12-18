Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593977;
	b=dHKV+6qXqBQ5GR42GTKI7djukYh0g4PV/TwqErfozhZpHGblAkygsthQA6ec6nlihMbO
	 jDnr+FrSWLmiPlQOE/yf1LyM8KP4WCyyNeTQbl15PjhpZW9gC4Q/Mu3aJcgVTM8z6DlKO
	 FtVs7GdxuAkwgjqpcpLt8T0UbkNvRUumTCBYknl5ARUsWZt9DU2We+0YpbLMCyyoGXhg7
	 Hsd0vvAAJM3qOyP65nKpte04gey9Ne5FPSWhjzQBlUY77Sx/p23J5L2ThhlHf5KMUjfNK
	 FCNtMxMD0STxwNZb5Qmk6WwMBYbnfITjaEg2eGeDK+1vl3wwycnmxdxYZfykzWP0ryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f9TzWvCvvEoaGvRIW0y54c5ZPMJf+QY6ba5v8rZ68PQ=;
	b=PoGVipjrksKS6VQQEQyYyagdNGWu21khOX+m3/E2/+HQnSHH28OzyTJM19QqiX5IiYs7
	 J0hKAYXxzn5yaezsyaFDUP5ew3b5v0+YVpnxIcqM9wtO9KVVG9s/w08Z+q/tE8ag347m+
	 /nep789JWGZMrBtQ9BFBTv9FGZZipfsSwNykano3RjsUjCW/u866oGcX4mYk9QqwSnIBs
	 b+8I5ZJxTvhNMEL5u8sZi2lRlPKuGWdnZcxq2JiWUt6KurkinNpkmF6qks1AuFL8mubL7
	 xJPFnsVzab6qlrAxQLPcnBRyZ+2LgD+5bz47OgScl+yukhWbjYy3wkbkznLdjKtWs7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VDIulVNG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kivSZsdP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB5E606A680
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB5E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VDIulVNG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kivSZsdP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4q9C3006574
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=f9TzWvCvvEo
	aGvRIW0y54c5ZPMJf+QY6ba5v8rZ68PQ=; b=VDIulVNGo/TUjNrYpbLKpkvvc4S
	dJikj/aD50lmnnJHjp3k8sk8nbxvnucerWmS+e8Ijwk19w/j+HhoagT5uPsDymR3
	NHaTpz/eG866rKDtT4ImJMzlU3h6PIDt0E/8LjeX9KJ5wTgDsYodx6DsUsYhWkK2
	irV3jiH3QZ9JauXH3tZBNIcb8O6NkH1Ez9RXMxe6mhCNjdgTkVOS+6H9lJBhawGe
	RityLjINZK77TVVhrqYQaNEXalgeHm7xSjnkLL/XRB3S/SRAkPDKSbwe3ZnYX5QX
	RDTG6N0WckbAXWmw2h8sQDpJ39HffCuUB7jT7eThFI4ZF9o1nR6ApgLjTgw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygb22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so2884494eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593975; x=1798198775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9TzWvCvvEoaGvRIW0y54c5ZPMJf+QY6ba5v8rZ68PQ=;
        b=kivSZsdPwSnmYSJJJRrqYbK9iTVxmftvLmqE9MRfrHFMLSvQd6CMYPT8kNFfsIxQx3
         KrQ8TkWbmoEdMWqh6Aba18VWDDdKPD11a3CX9YlUln5lw1vpJddztCNIV4R9Hl91502H
         dv9SbkBJr7bixp0YN4p24Nye6C2MSE2+Hc6nXjiJrPGqvWQbXQiwoBYYtzLBamzGwS1n
         ehzycO/zWeJQiyH5+AEbczamq45M7N1lxCGAznkUFhZ9Iyr0c+8v90PgPZmSrfUm19ly
         cMclMYtAog5FBXR6GbP6a5E5OczBiSmuw9kJFov7W0fFI3DIlupguOQaaRlf4Mq2A/av
         TcLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593975; x=1798198775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9TzWvCvvEoaGvRIW0y54c5ZPMJf+QY6ba5v8rZ68PQ=;
        b=wjJ0pd1xewtLLLEyR4sBhrzUTHjYcc0KmfhIJ8m+Pq4tZ2vG95U7kcgl+GxDbNWJss
         8T0lhdEUkWm/yPoFw+4eTdcojT65PZq+PkrXkuBvTepW0k9OsXW2e0WB2OceNdudzB57
         j47/x9mP/p8Nb5hDSpSKFvLJ2BZyJNJ1FyL0DkqX97CD9mMNIed5ldY6Krbwfuks4PDx
         Cgfg52i9pJh1+KWeCGru7nvJOksXznOj1AZIzXQzQJLBAGDHSSgm84lCoIq5HeSeaW/y
         U7+bB7PRSIyihjaFdMCpW6HU5I46vkt7ochtB9AAdaZjb9SwFtuBBKTw8JWtHMcMTe2O
         mM0A==
X-Gm-Message-State: AB4q+uFjr8c8hA0p9/ayRiVxnbbvz10CqQ374DObwcqt02tDqkbS4n2B
	FXHIEHLKwPKevcxV6VshhkyYl/xPtq+RRDm8OCH5gww6gqOVaoZ0+jXcaz8vlB3gMbrwFFVsBCK
	cmASdPTn5j2hyClFhYOr7MwSoaZyxpuOMxj72J4sTn/J/0/o5afkXymq05PLUQKmMAnbNJA==
X-Gm-Gg: AZFdTZdzWba4cZ42r0SWSdhjL0y2luZASexqRixBfsIMXJIrHF/vkB4tXdhm2hhLAGW
	E7snWS/Nicu+Sw2kvfHS/+COEry8yBSH9pdgqJDFcLKQP5que2WxgMiYK0UcfIlX2rTdq++dL0H
	cUl6FNS9EhUld4Go/essCGqe1IholC3swQ1jQcfyRC1/XkWMRwhSPMp0DwPhYMqraDaeA+VFF5H
	mMhTE0rlhFvuI1RvCEjWUh9HLVU/C0HiPSJCo/DSmzsv0eAgXLCQXXP/V5bTDox+mpRhUqIj3Q4
	wfYaTrPXb6LPSssDog6akunQHCbusczCigoA53H01uo3+uma4/0kuEfj/lDe6zH44NDaDegGUSM
	0gDFpjWxOIuG7Yyje63sTkVpnNU79NtRLFrw6sXwXMk77ft78I5OTl4Kur54MTSwkmppGt+0em7
	uliYMGOjF6YKsVmlUFizXnFHYU6GAejmz05HMzYiPcaBUdcP8FmanNYPRQ46FJ9hfNgZA7WI+hb
	0sb
X-Received: by 2002:a05:7300:8c15:b0:376:6aea:ab with SMTP id 5a478bee46e88-38a72215536mr7376739eec.3.1797593974305;
        Fri, 18 Dec 2026 03:39:34 -0800 (PST)
X-Received: by 2002:a05:7300:8c15:b0:376:6aea:ab with SMTP id 5a478bee46e88-38a72215536mr7376705eec.3.1797593973705;
        Fri, 18 Dec 2026 03:39:33 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:33 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 05/15] wifi: ath12k: select memory profiles per architecture
Date: Fri, 18 Dec 2026 17:08:57 +0530
Message-ID: <20261218113907.2492733-6-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: 6CMFWgiNuZLcjAvAI7CHB8XKdfwnGvqC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXwbkddTVbQ9Me
 aCYup7S4bTFF4IZchILUXwapvwJHD4sz81YabxazecLuagDFD+6lNT8XYhR2cL2zgqaTGCGdpRl
 DIvtD8Ckj6m5jXQISAdWQcL5kefhuBUzR6ceeNBpbkTY6UyWtmxMxQN3lgbyheS/C3bShbXGOmt
 K6kzgDceijh6ZsN1OlrNZTd2HJ3S3FxRvxb6a/oHgOk1wi4unoBnYUlTRBaaB7yj/98INLHDSjA
 krdvIohoHntqcHcQK0eapWKID63xOOgv5/uTezDveuK1MXd8W1NU9NzIexdy/mu3tCof7KwEkm+
 dXkwblfjI5nfPWCyE32LGRLYYmrK7n5IApgJ3fFVu5wKa6iIgzqF43DZ9k8LLuFrmS+40IqP7fU
 RWAMhL9sruus8CIrOartjw9U8TcYGEJOowGMgOFPcAqRMZnBaLrBVoiWhf2Z2rqDVSwiJXZNT+G
 AOWkMB4I5MrR5L90btA==
X-Proofpoint-ORIG-GUID: 6CMFWgiNuZLcjAvAI7CHB8XKdfwnGvqC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2Lmo6JdqPvh5
 JOOeUuA2YmYDpQ8yvpr3pL9uMpZRLd2Ezxm27TEzRI8nCYRuq39pQCfPMOYZds56r40N9Wjn/VB
 1AF1Be1vFZ+Klp7Y3Qi/OwllSSIO5ss=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b251b77 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=qjQFmN4qNCLoZwcxxe8A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

The common memory-profile table uses Wi-Fi 7 datapath sizing.
QCN9575 requires a larger RX descriptor pool to support its WBM
buffers, so it needs a separate profile.

Provide memory-profile tables through architecture initialization
and select the profile in ath12k_core_pre_init(), rejecting memory
modes unsupported by the selected table. Preserve the existing Wi-Fi 7
profiles and add a QCN9575 default profile with the larger RX descriptor
pool. Select this default profile during Wi-Fi 8 PCI probe.

Rename enum ath12k_qmi_mem_mode to ath12k_mem_mode and move its
definition from qmi.h to core.h, since memory-profile selection is now
handled by the core and architecture code. Rename its constants from
ATH12K_QMI_MEMORY_MODE_* to ATH12K_MEM_MODE_* while preserving their
numeric values.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c      | 48 +++++----------------
 drivers/net/wireless/ath/ath12k/core.h      | 16 ++++++-
 drivers/net/wireless/ath/ath12k/qmi.h       |  5 ---
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c |  2 +-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c  | 35 +++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/pci.c |  4 +-
 drivers/net/wireless/ath/ath12k/wifi8/hw.c  | 20 +++++++++
 drivers/net/wireless/ath/ath12k/wifi8/pci.c |  2 +-
 8 files changed, 83 insertions(+), 49 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index e3f0bcf87b92..a714782b3c1a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -41,40 +41,6 @@ static struct list_head ath12k_hw_group_list = LIST_HEAD_INIT(ath12k_hw_group_li
 
 static DEFINE_MUTEX(ath12k_hw_group_mutex);
 
-static const struct
-ath12k_mem_profile_based_param ath12k_mem_profile_based_param[] = {
-[ATH12K_QMI_MEMORY_MODE_DEFAULT] = {
-		.num_vdevs = 17,
-		.max_client_single = ATH12K_MAX_CLIENTS,
-		.max_client_dbs = 128,
-		.max_client_dbs_sbs = 128,
-		.dp_params = {
-			.tx_comp_ring_size = 32768,
-			.rxdma_monitor_buf_ring_size = 4096,
-			.rxdma_monitor_dst_ring_size = 8192,
-			.num_pool_tx_desc = 32768,
-			.rx_desc_count = 12288,
-			.rx_release_ring_size = 16384,
-			.rxdma_buf_ring_size = 8192,
-		},
-	},
-[ATH12K_QMI_MEMORY_MODE_LOW_512_M] = {
-		.num_vdevs = 9,
-		.max_client_single = 128,
-		.max_client_dbs = 64,
-		.max_client_dbs_sbs = 64,
-		.dp_params = {
-			.tx_comp_ring_size = 16384,
-			.rxdma_monitor_buf_ring_size = 256,
-			.rxdma_monitor_dst_ring_size = 512,
-			.num_pool_tx_desc = 16384,
-			.rx_desc_count = 6144,
-			.rx_release_ring_size = 8192,
-			.rxdma_buf_ring_size = 4096,
-		},
-	},
-};
-
 /*
  * On these machines the OS cannot control the WCN7850 hardware rfkill
  * input, which reads as "radio off", so hardware rfkill must stay
@@ -1911,7 +1877,7 @@ static void ath12k_core_reset(struct work_struct *work)
 	mutex_unlock(&ag->mutex);
 }
 
-enum ath12k_qmi_mem_mode ath12k_core_get_memory_mode(struct ath12k_base *ab)
+enum ath12k_mem_mode ath12k_core_get_memory_mode(struct ath12k_base *ab)
 {
 	unsigned long total_ram;
 	struct sysinfo si;
@@ -1920,9 +1886,9 @@ enum ath12k_qmi_mem_mode ath12k_core_get_memory_mode(struct ath12k_base *ab)
 	total_ram = si.totalram * si.mem_unit;
 
 	if (total_ram < SZ_512M)
-		return ATH12K_QMI_MEMORY_MODE_LOW_512_M;
+		return ATH12K_MEM_MODE_LOW_512M;
 
-	return ATH12K_QMI_MEMORY_MODE_DEFAULT;
+	return ATH12K_MEM_MODE_DEFAULT;
 }
 EXPORT_SYMBOL(ath12k_core_get_memory_mode);
 
@@ -1930,7 +1896,13 @@ int ath12k_core_pre_init(struct ath12k_base *ab)
 {
 	const struct ath12k_mem_profile_based_param *param;
 
-	param = &ath12k_mem_profile_based_param[ab->target_mem_mode];
+	if (ab->target_mem_mode >= ab->num_mem_profiles) {
+		ath12k_err(ab, "invalid target_mem_mode %u (%u profiles)\n",
+			   ab->target_mem_mode, ab->num_mem_profiles);
+		return -EINVAL;
+	}
+
+	param = &ab->mem_profiles[ab->target_mem_mode];
 	ab->profile_param = param;
 	ath12k_fw_map(ab);
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index df428954e4d6..522e87dbcc81 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -966,6 +966,16 @@ struct ath12k_mem_profile_based_param {
 	struct ath12k_dp_profile_params dp_params;
 };
 
+/*
+ * Generic memory mode indices returned by ath12k_core_get_memory_mode().
+ * Each arch-specific profile table places entries for its supported modes
+ * at these indices so the common helper can address any table.
+ */
+enum ath12k_mem_mode {
+	ATH12K_MEM_MODE_DEFAULT = 0,
+	ATH12K_MEM_MODE_LOW_512M = 1,
+};
+
 enum ath12k_device_family {
 	ATH12K_DEVICE_FAMILY_START,
 	ATH12K_DEVICE_FAMILY_WIFI7 = ATH12K_DEVICE_FAMILY_START,
@@ -1176,7 +1186,9 @@ struct ath12k_base {
 	struct ath12k_reg_freq reg_freq_5ghz;
 	struct ath12k_reg_freq reg_freq_6ghz;
 	const struct ath12k_mem_profile_based_param *profile_param;
-	enum ath12k_qmi_mem_mode target_mem_mode;
+	const struct ath12k_mem_profile_based_param *mem_profiles;
+	u32 num_mem_profiles;
+	enum ath12k_mem_mode target_mem_mode;
 
 	/* FIXME: Define this field in a ag equivalent object available
 	 * during the initial phase of probe later.
@@ -1323,7 +1335,7 @@ void ath12k_fw_stats_init(struct ath12k *ar);
 void ath12k_fw_stats_bcn_free(struct list_head *head);
 void ath12k_fw_stats_free(struct ath12k_fw_stats *stats);
 void ath12k_fw_stats_reset(struct ath12k *ar);
-enum ath12k_qmi_mem_mode ath12k_core_get_memory_mode(struct ath12k_base *ab);
+enum ath12k_mem_mode ath12k_core_get_memory_mode(struct ath12k_base *ab);
 
 static inline const char *ath12k_scan_state_str(enum ath12k_scan_state state)
 {
diff --git a/drivers/net/wireless/ath/ath12k/qmi.h b/drivers/net/wireless/ath/ath12k/qmi.h
index 438ab92802bf..644aa023b943 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.h
+++ b/drivers/net/wireless/ath/ath12k/qmi.h
@@ -642,11 +642,6 @@ struct qmi_wlanfw_wlan_ini_resp_msg_v01 {
 	struct qmi_response_type_v01 resp;
 };
 
-enum ath12k_qmi_mem_mode {
-	ATH12K_QMI_MEMORY_MODE_DEFAULT = 0,
-	ATH12K_QMI_MEMORY_MODE_LOW_512_M,
-};
-
 enum ath12k_qmi_firmware_mode {
 	/* the default mode, standard 802.11 functionality */
 	ATH12K_QMI_FIRMWARE_MODE_NORMAL,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/ahb.c b/drivers/net/wireless/ath/ath12k/wifi7/ahb.c
index 8552f403864e..e7619ee0a593 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/ahb.c
@@ -93,7 +93,7 @@ static int ath12k_wifi7_ahb_probe(struct platform_device *pdev)
 		return -EOPNOTSUPP;
 
 	ab_ahb->window_reg_addr = WINDOW_REG_ADDRESS;
-	ab->target_mem_mode = ATH12K_QMI_MEMORY_MODE_DEFAULT;
+	ab->target_mem_mode = ATH12K_MEM_MODE_DEFAULT;
 	ab->hw_rev = desc->hw_rev;
 	ab->hif.ops = desc->ops;
 	ab_ahb->scm_auth_enabled = desc->auth_enabled;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index df4378cfd627..4435d160f3b3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -1411,6 +1411,39 @@ static const struct ieee80211_ops ath12k_ops_wifi7 = {
 #endif
 };
 
+static const struct ath12k_mem_profile_based_param ath12k_wifi7_mem_profiles[] = {
+	[ATH12K_MEM_MODE_DEFAULT] = {
+		.num_vdevs = 17,
+		.max_client_single = ATH12K_MAX_CLIENTS,
+		.max_client_dbs = 128,
+		.max_client_dbs_sbs = 128,
+		.dp_params = {
+			.tx_comp_ring_size = 32768,
+			.rxdma_monitor_buf_ring_size = 4096,
+			.rxdma_monitor_dst_ring_size = 8192,
+			.num_pool_tx_desc = 32768,
+			.rx_desc_count = 12288,
+			.rx_release_ring_size = 16384,
+			.rxdma_buf_ring_size = 8192,
+		},
+	},
+	[ATH12K_MEM_MODE_LOW_512M] = {
+		.num_vdevs = 9,
+		.max_client_single = 128,
+		.max_client_dbs = 64,
+		.max_client_dbs_sbs = 64,
+		.dp_params = {
+			.tx_comp_ring_size = 16384,
+			.rxdma_monitor_buf_ring_size = 256,
+			.rxdma_monitor_dst_ring_size = 512,
+			.num_pool_tx_desc = 16384,
+			.rx_desc_count = 6144,
+			.rx_release_ring_size = 8192,
+			.rxdma_buf_ring_size = 4096,
+		},
+	},
+};
+
 int ath12k_wifi7_hw_init(struct ath12k_base *ab)
 {
 	const struct ath12k_hw_params *hw_params = NULL;
@@ -1431,6 +1464,8 @@ int ath12k_wifi7_hw_init(struct ath12k_base *ab)
 
 	ab->hw_params = hw_params;
 	ab->ath12k_ops = &ath12k_ops_wifi7;
+	ab->mem_profiles = ath12k_wifi7_mem_profiles;
+	ab->num_mem_profiles = ARRAY_SIZE(ath12k_wifi7_mem_profiles);
 
 	ath12k_wifi7_hal_init(ab);
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/pci.c b/drivers/net/wireless/ath/ath12k/wifi7/pci.c
index 6dc674e045be..3d12ede42043 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/pci.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/pci.c
@@ -127,7 +127,7 @@ static int ath12k_wifi7_pci_probe(struct pci_dev *pdev,
 		ab_pci->window_reg_addr = WINDOW_REG_ADDRESS;
 		ath12k_wifi7_pci_read_hw_version(ab, &soc_hw_version_major,
 						 &soc_hw_version_minor);
-		ab->target_mem_mode = ATH12K_QMI_MEMORY_MODE_DEFAULT;
+		ab->target_mem_mode = ATH12K_MEM_MODE_DEFAULT;
 		switch (soc_hw_version_major) {
 		case ATH12K_PCI_W7_SOC_HW_VERSION_2:
 			ab->hw_rev = ATH12K_HW_WCN7850_HW20;
@@ -145,7 +145,7 @@ static int ath12k_wifi7_pci_probe(struct pci_dev *pdev,
 		ab->static_window_map = false;
 		ab_pci->pci_ops = &ath12k_wifi7_pci_ops_wcn7850;
 		ab_pci->window_reg_addr = WINDOW_REG_ADDRESS_QCC2072;
-		ab->target_mem_mode = ATH12K_QMI_MEMORY_MODE_DEFAULT;
+		ab->target_mem_mode = ATH12K_MEM_MODE_DEFAULT;
 		/* there is only one version till now */
 		ab->hw_rev = ATH12K_HW_QCC2072_HW10;
 		break;
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hw.c b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
index 30188f4fae02..8c683c6a1e9c 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
@@ -221,6 +221,24 @@ static const struct ieee80211_ops ath12k_ops_wifi8 = {
 #endif
 };
 
+static const struct ath12k_mem_profile_based_param ath12k_wifi8_mem_profiles[] = {
+	[ATH12K_MEM_MODE_DEFAULT] = {
+		.num_vdevs = 17,
+		.max_client_single = 512,
+		.max_client_dbs = 128,
+		.max_client_dbs_sbs = 128,
+		.dp_params = {
+			.tx_comp_ring_size = 32768,
+			.rxdma_monitor_buf_ring_size = 4096,
+			.rxdma_monitor_dst_ring_size = 8192,
+			.num_pool_tx_desc = 32768,
+			.rx_desc_count = 24576,
+			.rx_release_ring_size = 16384,
+			.rxdma_buf_ring_size = 8192,
+		},
+	},
+};
+
 int ath12k_wifi8_hw_init(struct ath12k_base *ab)
 {
 	const struct ath12k_hw_params *hw_params = NULL;
@@ -241,6 +259,8 @@ int ath12k_wifi8_hw_init(struct ath12k_base *ab)
 
 	ab->hw_params = hw_params;
 	ab->ath12k_ops = &ath12k_ops_wifi8;
+	ab->mem_profiles = ath12k_wifi8_mem_profiles;
+	ab->num_mem_profiles = ARRAY_SIZE(ath12k_wifi8_mem_profiles);
 
 	ath12k_wifi8_hal_init(ab);
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/pci.c b/drivers/net/wireless/ath/ath12k/wifi8/pci.c
index fd0489f8333f..44335b66f65c 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/pci.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/pci.c
@@ -51,7 +51,7 @@ static int ath12k_wifi8_pci_probe(struct pci_dev *pdev,
 		ab_pci->pci_ops = &ath12k_wifi8_pci_ops_qcn9575;
 		ab_pci->window_reg_addr = WINDOW_REG_ADDRESS;
 		ab->hw_rev = ATH12K_HW_QCN9575_HW20;
-		ab->target_mem_mode = ath12k_core_get_memory_mode(ab);
+		ab->target_mem_mode = ATH12K_MEM_MODE_DEFAULT;
 		break;
 
 	default:
