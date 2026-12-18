Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577133;
	b=qiGgXnnTjpXqAL/2C8WZ/cs0gRVbcs+8Ieu3eMxpuxUfgwCtB8uNgazFDbXj7uG4Jc64
	 d3wdxnKHKZydxptkBEwFwqL0nCUVjSLfut4oTKbbsu3Njcl+kRDZVxhVznRBo3NgdPfg2
	 5QZdgAEiKFJ7jO0alyi3NVgwZFXjkd1nUpGPEIti7nvfoFlHbu87Thm/RfW2YbdzAFjYj
	 E0GEL6XdF6Wh7hm8ws83e4eJtr+YJRzLftnh748e8qYn9vS43z73Dp1N6c38+LITpjDyC
	 JnfcHyqpV24DirUECkzRvx93HXClgJCUZrSEts73G6782rXdOVznHE41M6cz73QEEow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nP329mZGOvk9ekGzzp51AnJM3HbEl0fixBZeh3utLSA=;
	b=4TypcPwrf3CGFJtEuWcmsmtOCzIPN5jlHjxvbcqoWviUjl2S9ZcUWuxrlGeiH0uFPD5/
	 7/8BclC8MEVOUufZxQcVdo8jvGkGTs1aV/eczMRtQIMPbPIV1LsBW+NE8fxpwD0lOqk25
	 5XJ6yyd0aiQPNV2E3ny9Z0tXwIQtI2iH8bqX19aEX8te8NsgDh1wNat8gxX3dnKEREuwz
	 zQPnPMVk/P8CgNOaAEas7OGEGHcJDhtf/5kDae0IH8QMb9SJimElINN3sfZYC6LJEH9Vn
	 Razkz0FW9sljcVwXVK/4322+2IzlWc1wyWBz9VSiGOR4D9YbZwlT83FKh+DqnIUFxDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JW6LJRtG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2+aAh3M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA814606A686
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA814606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JW6LJRtG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2+aAh3M
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3boxR4144870
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=nP329mZGOvk
	9ekGzzp51AnJM3HbEl0fixBZeh3utLSA=; b=JW6LJRtG3NNMC5b+8JEEIwIuPR8
	ctskdOZvsNAeJT4RDmWuCMHPnb6EUXVWq8Sg8o9sRqtYjggQieIi5bFH2KG1zNk9
	YoFvSNZdG0eo/L+zqsA0UfK1XlLafLkMw7mqnfpaJstrIw0QdgIBUkuy0hyyWryU
	tAr9BW5rot89pq3VYAzX7RvW3WRlg3OZ9p0+WAdXasgWvEzjvuX2IblI0bLp56Eg
	oFdqHMjGvJS8wfJWus0udVCJaZT1o67iHNygyzzmr7fFSW9YdD+Vljg4Q0dD0Kvj
	EGIp8Tmocpovp+t2Mo8VO3goParCSSxacW/rKw+E2d2jD0ztaJ5cwBUinzg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hab2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:51 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd4a2so2945966c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577131; x=1798181931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nP329mZGOvk9ekGzzp51AnJM3HbEl0fixBZeh3utLSA=;
        b=M2+aAh3M/u0Y6BKpwsr2QBvyC9ruVp2P+HsXbgT2w91Ny0qKdF3syCuK+i4wK+eYW6
         Vctv0BN33NPCTPTKmYf33ABNUo49QlgmFgrufASJJB9+jgkzOoJCimA7ZglczLAQozko
         8Dp156gci+SjZLCd0ECVZOjQLYnTjfsGVsP+4233lHfUSxw0RCVVMPlZRAdrpGr3CbIE
         pqG74U1J60HAV9vfZGvxyaKyaty9sxPQN+1ETKZgb/pLpMRynfgO7siMZFpjyQLWI/QO
         tcwGtwDWZgg2MxUMiB7e7C2wI5Ojuk9CSjdKd9laqynDd9rLmqknHWX7cMxnh774Xhja
         y9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577131; x=1798181931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nP329mZGOvk9ekGzzp51AnJM3HbEl0fixBZeh3utLSA=;
        b=w05kWm3SLp3YgMy6LoE5W5uvz3Lp63perOdk2PKDt4YnlU3MLQJx5Vx16XVgUZYFXZ
         rmHkKTHRA5Fbhs2LohJF0I34BtE1w7j8BvbhoK9bKrcB34zaQPZml4UsmHUqWcO6yKlK
         pQLUFWrqjZgkfOpWXui0XpDF5kPdpG3v5Y3u0WxrmggjCH/zsnpR8/4kduQSVW8k8SbQ
         jmlLSRfEDIO3cn/2YcKR/8HIpdr3WPgYJtNYuRDmyvg2uaaDFMeu+m3JyVXR2amIni0t
         JmqFSJBDOc3/24yTpNlcwPxMu+RSwdTjD4w1cccmqsh6vDTI2Ri133ll28COtbiGL1RS
         MQwA==
X-Gm-Message-State: AB4q+uFRoNrG53Qj9Jl1Yv7K0Mk2k+ipqtcRD5v6k6qo0WTiDTvZCJJZ
	7GaKgVVO2oc5A/o2rsHQWhzUZXB/BLfTO6NxH8sAAWuUs8XsyPCdp+jBOUmV/gRadfPqgYMG9aY
	BKMG/oOBdkpqmoD+L1Z0mMTIWLtEI7/hcpEzajxOZBybnUiUkfhwe6vpUtp8Zx1ec3qZRPg0dVF
	GEDQ==
X-Gm-Gg: AZFdTZeQf5ivjEAVFrQDqqAi2G2z5ntMjVH7WzOsQZ+TZjsrCV1VjJSQL2QIakPaj2c
	SIaC82ZB1+NdIbmBU58pcEwctMKC5A5JBMtVC9w7upOiY+gB+TAzCcTh5mmeYlNGkxP/1JOevCg
	nI9B/6PWbOTsV5SspGAIREAbA/Yn1QxGO4Z1gH0OaEFcWSDJuYebRzOO7+W/zSPbn4A0udThXLS
	wK3XhAPTtJsdliJUM0JDx3v4D4xmTWeWY3MWEMQMke4R/xtp0F6pshHND3Cx0QsPNexXiBtNwDt
	UXZxxQ6pB/aUbq0EfGMNqpA7/6BnqZvUtOFqpJWY1lHAIW56csTEvuy0lFy5Uth/4FPRRSRfP6I
	yKxh4bqwSndpfOo11Tf+Mo7TGh0qlY51lDC2BjEmUnj4uK90LqbUyU8VjDG6CTTn5RaVviOBVbB
	BNPz9PTH2oMx7S9ELKCI5mInltLpg6XOcaY7Xw4wY8sS+RmhVcMRSUSuEtnl7wjJU0PEKOjw3Kv
	dM7Hg==
X-Received: by 2002:a05:701a:cc95:20b0:1b7:7983:6afb with SMTP id a92af1059eb24-1bc0b676cf9mr4179211c88.21.1797577130625;
        Thu, 17 Dec 2026 22:58:50 -0800 (PST)
X-Received: by 2002:a05:701a:cc95:20b0:1b7:7983:6afb with SMTP id a92af1059eb24-1bc0b676cf9mr4179190c88.21.1797577129977;
        Thu, 17 Dec 2026 22:58:49 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:49 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 2/9] wifi: ath12k: move RBM computation into the hardware layer
Date: Fri, 18 Dec 2026 12:28:13 +0530
Message-ID: <20261218065820.2192534-3-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX7e5raui1pb0b
 u8mcE0B6tuIZuBa7WD0eo9Uif2HmviITzozioQu01AV3i/QxLJIeA2B90GLpbBq2APxG8k22vm7
 HxITyWrOKyZwMs2G7KXWlXkZsMeNfJhSScJvMIl7c3YkdQTa1pfyWPc0/DxBBLjqyo6rL+pfZsI
 61lqi/HECtjBoaKmsgMtSsZzdjyMatrrzU5rR49iG9YKNNgo6MUilYxjvuzSlQ/0uqbw7MyaJXk
 TtytOFAWvhjv286hRecjHZplhnqV1RDbu2P4oywGCxHEefyTuG6qEp68Z+qWr88Mmjsy35+4aN0
 cLdIkdg6me2UDm9/gultmt9aO2jUbHlkyMQrIY8NxSSvNt6i/onSanbMtlURFjorj3Pizd0QzyP
 NKHTjJUvivKww1h8VMNcKYhX4A56/6PATnqgX6PH8FJRL0/1uyR4vZFHBGEOB/vDHf06R8GukpG
 E79pSafxNNeMkT3ZAng==
X-Proofpoint-ORIG-GUID: 2tdBYoetXvrtwaGX29iiCDgpNn3LLvL2
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24d9ab cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=lGMb_9sYZsSBz1jBypIA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX6xgBhZfTnBMA
 wtbB3xm94EVBkFKCNFvVxMZmrOD1a/xvGGaFPuzCGKkUAcnK2cAFmSY5fvns4lxZ+MjZaYc3Gpv
 JOwkuEMtl4+2W9I9Shp8MN7UosQKeYw=
X-Proofpoint-GUID: 2tdBYoetXvrtwaGX29iiCDgpNn3LLvL2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027

The common data path caches the idle-link buffer manager and passes
RX buffer-manager values to descriptor helpers. These values depend on
the hardware generation, so common code has to know Wi-Fi 7 details.

Select the idle-link buffer manager in the Wi-Fi 7 HAL and read the RX
buffer manager inside the descriptor helper. Remove the common cache
and callback, and keep explicit manager selection for direct-buffer
rings.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dbring.c      |  2 +-
 drivers/net/wireless/ath/ath12k/dp.c          |  9 +--
 drivers/net/wireless/ath/ath12k/dp.h          |  1 -
 drivers/net/wireless/ath/ath12k/dp_mon.c      |  4 +-
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  4 +-
 drivers/net/wireless/ath/ath12k/hal.c         | 23 ++++----
 drivers/net/wireless/ath/ath12k/hal.h         | 56 ++++---------------
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    | 12 ++--
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  6 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   | 12 ++--
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  8 +--
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  1 -
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  1 -
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    | 34 +++++++++++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  1 -
 15 files changed, 83 insertions(+), 91 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dbring.c b/drivers/net/wireless/ath/ath12k/dbring.c
index ae3413419787..11a9eff39910 100644
--- a/drivers/net/wireless/ath/ath12k/dbring.c
+++ b/drivers/net/wireless/ath/ath12k/dbring.c
@@ -54,7 +54,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
 	cookie = u32_encode_bits(ar->pdev_idx, DP_RXDMA_BUF_COOKIE_PDEV_ID) |
 		 u32_encode_bits(buf_id, DP_RXDMA_BUF_COOKIE_BUF_ID);
 
-	ath12k_hal_rx_buf_addr_info_set(&ab->hal, desc, paddr, cookie, 0);
+	ath12k_hal_rx_buf_addr_info_set_mgr(&ab->hal, desc, paddr, cookie, 0);
 
 	ath12k_hal_srng_access_end(ab, srng);
 
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 442765315ac1..a8ef7b21c88b 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -588,7 +588,6 @@ static int ath12k_dp_scatter_idle_link_desc_setup(struct ath12k_base *ab,
 	int i;
 	int ret = 0;
 	u32 end_offset, cookie;
-	enum hal_rx_buf_return_buf_manager rbm = dp->idle_link_rbm;
 
 	n_entries_per_buf = HAL_WBM_IDLE_SCATTER_BUF_SIZE /
 		ath12k_hal_srng_get_entrysize(ab, HAL_WBM_IDLE_LINK);
@@ -620,7 +619,7 @@ static int ath12k_dp_scatter_idle_link_desc_setup(struct ath12k_base *ab,
 		while (n_entries) {
 			cookie = DP_LINK_DESC_COOKIE_SET(n_entries, i);
 			ath12k_hal_set_link_desc_addr(dp->hal, scatter_buf, cookie,
-						      paddr, rbm);
+						      paddr);
 			n_entries--;
 			paddr += HAL_LINK_DESC_SIZE;
 			if (rem_entries) {
@@ -767,7 +766,6 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 	u32 paddr;
 	int i, ret;
 	u32 cookie;
-	enum hal_rx_buf_return_buf_manager rbm = dp->idle_link_rbm;
 
 	tot_mem_sz = n_link_desc * HAL_LINK_DESC_SIZE;
 	tot_mem_sz += HAL_LINK_DESC_ALIGN;
@@ -827,8 +825,7 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 		while (n_entries &&
 		       (desc = ath12k_hal_srng_src_get_next_entry(ab, srng))) {
 			cookie = DP_LINK_DESC_COOKIE_SET(n_entries, i);
-			ath12k_hal_set_link_desc_addr(dp->hal, desc, cookie, paddr,
-						      rbm);
+			ath12k_hal_set_link_desc_addr(dp->hal, desc, cookie, paddr);
 			n_entries--;
 			paddr += HAL_LINK_DESC_SIZE;
 		}
@@ -1556,8 +1553,6 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 	mutex_init(&dp->link_peer_rhash_tbl_lock);
 
 	dp->reo_cmd_cache_flush_count = 0;
-	dp->idle_link_rbm =
-			ath12k_hal_get_idle_link_rbm(&ab->hal, ab->device_id);
 
 	ret = ath12k_dp_link_peer_rhash_tbl_init(dp);
 	if (ret) {
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 440e8835921e..7a16aa74d624 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -476,7 +476,6 @@ struct ath12k_dp {
 	u8 htt_tgt_ver_major;
 	u8 htt_tgt_ver_minor;
 	struct dp_link_desc_bank link_desc_banks[DP_LINK_DESC_BANKS_MAX];
-	enum hal_rx_buf_return_buf_manager idle_link_rbm;
 	struct dp_srng wbm_idle_ring;
 	struct dp_srng wbm_desc_rel_ring;
 	struct dp_srng reo_reinject_ring;
diff --git a/drivers/net/wireless/ath/ath12k/dp_mon.c b/drivers/net/wireless/ath/ath12k/dp_mon.c
index ae14e118fe36..ba9085afecee 100644
--- a/drivers/net/wireless/ath/ath12k/dp_mon.c
+++ b/drivers/net/wireless/ath/ath12k/dp_mon.c
@@ -662,8 +662,6 @@ int ath12k_dp_mon_status_bufs_replenish(struct ath12k_base *ab,
 					struct dp_rxdma_mon_ring *rx_ring,
 					int req_entries)
 {
-	enum hal_rx_buf_return_buf_manager mgr =
-		ab->hal.hal_params->rx_buf_rbm;
 	int num_free, num_remain, buf_id;
 	struct ath12k_buffer_addr *desc;
 	struct hal_srng *srng;
@@ -720,7 +718,7 @@ int ath12k_dp_mon_status_bufs_replenish(struct ath12k_base *ab,
 
 		num_remain--;
 
-		ath12k_hal_rx_buf_addr_info_set(&ab->hal, desc, paddr, cookie, mgr);
+		ath12k_hal_rx_buf_addr_info_set(&ab->hal, desc, paddr, cookie);
 	}
 
 	ath12k_hal_srng_access_end(ab, srng);
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 564087a2bd3c..ba1f10e24557 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -83,7 +83,6 @@ int ath12k_dp_rx_bufs_replenish(struct ath12k_dp *dp,
 	u32 cookie;
 	dma_addr_t paddr;
 	struct ath12k_rx_desc_info *rx_desc;
-	enum hal_rx_buf_return_buf_manager mgr = dp->hal->hal_params->rx_buf_rbm;
 
 	req_entries = min(req_entries, rx_ring->bufs_max);
 
@@ -150,8 +149,7 @@ int ath12k_dp_rx_bufs_replenish(struct ath12k_dp *dp,
 
 		num_remain--;
 
-		ath12k_hal_rx_buf_addr_info_set(dp->hal, desc, paddr, cookie,
-						mgr);
+		ath12k_hal_rx_buf_addr_info_set(dp->hal, desc, paddr, cookie);
 	}
 
 	goto out;
diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 4563a3a1a120..db5a42a91c92 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -107,12 +107,21 @@ void ath12k_hal_reo_shared_qaddr_cache_clear(struct ath12k_base *ab)
 }
 EXPORT_SYMBOL(ath12k_hal_reo_shared_qaddr_cache_clear);
 
+void ath12k_hal_rx_buf_addr_info_set_mgr(struct ath12k_hal *hal,
+					 struct ath12k_buffer_addr *binfo,
+					 dma_addr_t paddr, u32 cookie, u8 manager)
+{
+	hal->ops->rx_buf_addr_info_set(binfo, paddr, cookie, manager);
+}
+
 void ath12k_hal_rx_buf_addr_info_set(struct ath12k_hal *hal,
 				     struct ath12k_buffer_addr *binfo,
-				     dma_addr_t paddr, u32 cookie, u8 manager)
+				     dma_addr_t paddr, u32 cookie)
 {
-	hal->ops->rx_buf_addr_info_set(binfo, paddr, cookie, manager);
+	hal->ops->rx_buf_addr_info_set(binfo, paddr, cookie,
+				       hal->hal_params->rx_buf_rbm);
 }
+EXPORT_SYMBOL(ath12k_hal_rx_buf_addr_info_set);
 
 void ath12k_hal_rx_buf_addr_info_get(struct ath12k_hal *hal,
 				     struct ath12k_buffer_addr *binfo,
@@ -145,12 +154,6 @@ void ath12k_hal_cc_config(struct ath12k_base *ab)
 	ab->hal.ops->cc_config(ab);
 }
 
-enum hal_rx_buf_return_buf_manager
-ath12k_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
-{
-	return hal->ops->get_idle_link_rbm(hal, device_id);
-}
-
 static int ath12k_hal_alloc_cont_rdp(struct ath12k_hal *hal)
 {
 	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
@@ -314,9 +317,9 @@ u32 ath12k_hal_ce_dst_status_get_length(struct ath12k_hal *hal,
 
 void ath12k_hal_set_link_desc_addr(struct ath12k_hal *hal,
 				   struct hal_wbm_link_desc *desc, u32 cookie,
-				   dma_addr_t paddr, int rbm)
+				   dma_addr_t paddr)
 {
-	hal->ops->set_link_desc_addr(desc, cookie, paddr, rbm);
+	hal->ops->set_link_desc_addr(hal, desc, cookie, paddr);
 }
 
 void *ath12k_hal_srng_dst_peek(struct ath12k_base *ab, struct hal_srng *srng)
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb5..3219a6d403d0 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -793,7 +793,7 @@ struct ath12k_buffer_addr {
  *		returned after the frame has been processed. It is used by WBM
  *		for routing purposes.
  *
- *		Values are defined in enum %HAL_RX_BUF_RBM_
+ *		Values are hardware generation specific u8 RBM identifiers
  *
  * sw_buffer_cookie
  *		Cookie field exclusively used by SW. HW ignores the contents,
@@ -1054,41 +1054,6 @@ struct hal_srng_config {
 	u32 max_size;
 };
 
-/**
- * enum hal_rx_buf_return_buf_manager - manager for returned rx buffers
- *
- * @HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST: Buffer returned to WBM idle buffer list
- * @HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST: Descriptor returned to WBM idle
- *	descriptor list, where the device 0 WBM is chosen in case of a multi-device config
- * @HAL_RX_BUF_RBM_WBM_DEV1_IDLE_DESC_LIST: Descriptor returned to WBM idle
- *	descriptor list, where the device 1 WBM is chosen in case of a multi-device config
- * @HAL_RX_BUF_RBM_WBM_DEV2_IDLE_DESC_LIST: Descriptor returned to WBM idle
- *	descriptor list, where the device 2 WBM is chosen in case of a multi-device config
- * @HAL_RX_BUF_RBM_FW_BM: Buffer returned to FW
- * @HAL_RX_BUF_RBM_SW0_BM: For ring 0 -- returned to host
- * @HAL_RX_BUF_RBM_SW1_BM: For ring 1 -- returned to host
- * @HAL_RX_BUF_RBM_SW2_BM: For ring 2 -- returned to host
- * @HAL_RX_BUF_RBM_SW3_BM: For ring 3 -- returned to host
- * @HAL_RX_BUF_RBM_SW4_BM: For ring 4 -- returned to host
- * @HAL_RX_BUF_RBM_SW5_BM: For ring 5 -- returned to host
- * @HAL_RX_BUF_RBM_SW6_BM: For ring 6 -- returned to host
- */
-
-enum hal_rx_buf_return_buf_manager {
-	HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST,
-	HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST,
-	HAL_RX_BUF_RBM_WBM_DEV1_IDLE_DESC_LIST,
-	HAL_RX_BUF_RBM_WBM_DEV2_IDLE_DESC_LIST,
-	HAL_RX_BUF_RBM_FW_BM,
-	HAL_RX_BUF_RBM_SW0_BM,
-	HAL_RX_BUF_RBM_SW1_BM,
-	HAL_RX_BUF_RBM_SW2_BM,
-	HAL_RX_BUF_RBM_SW3_BM,
-	HAL_RX_BUF_RBM_SW4_BM,
-	HAL_RX_BUF_RBM_SW5_BM,
-	HAL_RX_BUF_RBM_SW6_BM,
-};
-
 struct ath12k_hal_reo_cmd {
 	u32 addr_lo;
 	u32 flag;
@@ -1135,7 +1100,7 @@ struct hal_reo_status_header {
 };
 
 struct ath12k_hw_hal_params {
-	enum hal_rx_buf_return_buf_manager rx_buf_rbm;
+	u8 rx_buf_rbm;
 	u32 wbm2sw_cc_enable;
 };
 
@@ -1417,9 +1382,9 @@ struct hal_ops {
 	void (*ce_dst_set_desc)(struct hal_ce_srng_dest_desc *desc,
 				dma_addr_t paddr);
 	u32 (*ce_dst_status_get_length)(struct hal_ce_srng_dst_status_desc *desc);
-	void (*set_link_desc_addr)(struct hal_wbm_link_desc *desc, u32 cookie,
-				   dma_addr_t paddr,
-				   enum hal_rx_buf_return_buf_manager rbm);
+	void (*set_link_desc_addr)(struct ath12k_hal *hal,
+				   struct hal_wbm_link_desc *desc, u32 cookie,
+				   dma_addr_t paddr);
 	void (*tx_set_dscp_tid_map)(struct ath12k_base *ab, int id);
 	void (*tx_configure_bank_register)(struct ath12k_base *ab,
 					   u32 bank_config, u8 bank_id);
@@ -1442,8 +1407,6 @@ struct hal_ops {
 				     dma_addr_t *paddr, u32 *msdu_cookies,
 				     u8 *rbm);
 	void (*cc_config)(struct ath12k_base *ab);
-	enum hal_rx_buf_return_buf_manager
-		(*get_idle_link_rbm)(struct ath12k_hal *hal, u8 device_id);
 	void (*rx_msdu_list_get)(struct ath12k *ar,
 				 void *link_desc,
 				 void *msdu_list,
@@ -1531,7 +1494,7 @@ void ath12k_hal_srng_shadow_update_hp_tp(struct ath12k_base *ab,
 void ath12k_hal_reo_shared_qaddr_cache_clear(struct ath12k_base *ab);
 void ath12k_hal_set_link_desc_addr(struct ath12k_hal *hal,
 				   struct hal_wbm_link_desc *desc, u32 cookie,
-				   dma_addr_t paddr, int rbm);
+				   dma_addr_t paddr);
 void ath12k_hal_setup_link_idle_list(struct ath12k_base *ab,
 				     struct hal_wbm_idle_scatter_list *sbuf,
 				     u32 nsbufs, u32 tot_link_desc,
@@ -1549,16 +1512,17 @@ void
 ath12k_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr);
 void ath12k_hal_reo_init_cmd_ring(struct ath12k_base *ab, struct hal_srng *srng);
 void ath12k_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map);
+void ath12k_hal_rx_buf_addr_info_set_mgr(struct ath12k_hal *hal,
+					 struct ath12k_buffer_addr *binfo,
+					 dma_addr_t paddr, u32 cookie, u8 manager);
 void ath12k_hal_rx_buf_addr_info_set(struct ath12k_hal *hal,
 				     struct ath12k_buffer_addr *binfo,
-				     dma_addr_t paddr, u32 cookie, u8 manager);
+				     dma_addr_t paddr, u32 cookie);
 void ath12k_hal_rx_buf_addr_info_get(struct ath12k_hal *hal,
 				     struct ath12k_buffer_addr *binfo,
 				     dma_addr_t *paddr, u32 *msdu_cookies,
 				     u8 *rbm);
 void ath12k_hal_cc_config(struct ath12k_base *ab);
-enum hal_rx_buf_return_buf_manager
-ath12k_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id);
 void ath12k_hal_rx_msdu_list_get(struct ath12k_hal *hal, struct ath12k *ar,
 				 void *link_desc, void *msdu_list,
 				 u16 *num_msdus);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
index c6477ea4f915..8415ac0fdee1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
@@ -3046,7 +3046,6 @@ static int
 ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath12k_base *ab, int mac_id,
 					int *budget, struct sk_buff_head *skb_list)
 {
-	const struct ath12k_hw_hal_params *hal_params;
 	int buf_id, srng_id, num_buffs_reaped = 0;
 	enum dp_mon_status_buf_state reap_status;
 	struct dp_rxdma_mon_ring *rx_ring;
@@ -3163,13 +3162,12 @@ ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath12k_base *ab, int mac_id,
 move_next:
 		skb = ath12k_dp_rx_alloc_mon_status_buf(ab, rx_ring,
 							&buf_id);
-		hal_params = ab->hal.hal_params;
 
 		if (!skb) {
 			ath12k_warn(ab, "failed to alloc buffer for status ring\n");
-			ath12k_wifi7_hal_rx_buf_addr_info_set(rx_mon_status_desc,
-							      0, 0,
-							      hal_params->rx_buf_rbm);
+			ath12k_hal_rx_buf_addr_info_set(&ab->hal,
+							rx_mon_status_desc,
+							0, 0);
 			num_buffs_reaped++;
 			break;
 		}
@@ -3178,8 +3176,8 @@ ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath12k_base *ab, int mac_id,
 		cookie = u32_encode_bits(mac_id, DP_RXDMA_BUF_COOKIE_PDEV_ID) |
 			 u32_encode_bits(buf_id, DP_RXDMA_BUF_COOKIE_BUF_ID);
 
-		ath12k_wifi7_hal_rx_buf_addr_info_set(rx_mon_status_desc, rxcb->paddr,
-						      cookie, hal_params->rx_buf_rbm);
+		ath12k_hal_rx_buf_addr_info_set(&ab->hal, rx_mon_status_desc,
+						rxcb->paddr, cookie);
 		ath12k_hal_srng_src_get_next_entry(ab, srng);
 		num_buffs_reaped++;
 	}
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 9f6eb5c64498..c7ef797b4ff2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -5,6 +5,7 @@
  */
 
 #include "dp_rx.h"
+#include "hal.h"
 #include "../dp_peer.h"
 #include "../dp_tx.h"
 #include "../peer.h"
@@ -898,7 +899,8 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject(struct ath12k_dp *dp,
 	u32 cookie, hal_rx_desc_sz, dest_ring_info0, queue_addr_hi;
 	int ret;
 	struct ath12k_rx_desc_info *desc_info;
-	enum hal_rx_buf_return_buf_manager idle_link_rbm = dp->idle_link_rbm;
+	enum hal_rx_buf_return_buf_manager idle_link_rbm =
+		ath12k_wifi7_hal_get_idle_link_rbm(hal);
 	u8 dst_ind;
 
 	hal_rx_desc_sz = hal->hal_desc_sz;
@@ -1538,7 +1540,7 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp *dp, struct napi_struct *nap
 			       (paddr - link_desc_banks[desc_bank].paddr);
 		ath12k_wifi7_hal_rx_msdu_link_info_get(link_desc_va, &num_msdus,
 						       msdu_cookies, &rbm);
-		if (rbm != partner_dp->idle_link_rbm &&
+		if (rbm != ath12k_wifi7_hal_get_idle_link_rbm(partner_dp->hal) &&
 		    rbm != HAL_RX_BUF_RBM_SW3_BM &&
 		    rbm != partner_dp->hal->hal_params->rx_buf_rbm) {
 			act = HAL_WBM_REL_BM_ACT_REL_MSDU;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index 868b14d17758..9801f31acd44 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -482,10 +482,13 @@ void ath12k_wifi7_hal_ce_dst_set_desc(struct hal_ce_srng_dest_desc *desc,
 				 HAL_CE_DEST_DESC_ADDR_INFO_ADDR_HI);
 }
 
-void ath12k_wifi7_hal_set_link_desc_addr(struct hal_wbm_link_desc *desc,
-					 u32 cookie, dma_addr_t paddr,
-					 enum hal_rx_buf_return_buf_manager rbm)
+void ath12k_wifi7_hal_set_link_desc_addr(struct ath12k_hal *hal,
+					 struct hal_wbm_link_desc *desc,
+					 u32 cookie, dma_addr_t paddr)
 {
+	enum hal_rx_buf_return_buf_manager rbm =
+		ath12k_wifi7_hal_get_idle_link_rbm(hal);
+
 	desc->buf_addr_info.info0 = le32_encode_bits((paddr & HAL_ADDR_LSB_REG_MASK),
 						     BUFFER_ADDR_INFO0_ADDR);
 	desc->buf_addr_info.info1 =
@@ -709,9 +712,10 @@ void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 }
 
 enum hal_rx_buf_return_buf_manager
-ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
+ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal)
 {
 	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
+	u8 device_id = ab->device_id;
 
 	switch (device_id) {
 	case 0:
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index fe880b0befcb..949d67fe2030 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -528,16 +528,16 @@ int ath12k_wifi7_hal_srng_get_ring_id(struct ath12k_hal *hal,
 u32 ath12k_wifi7_hal_ce_get_desc_size(enum hal_ce_desc type);
 void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab);
 enum hal_rx_buf_return_buf_manager
-ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id);
+ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal);
 void ath12k_wifi7_hal_ce_src_set_desc(struct hal_ce_srng_src_desc *desc,
 				      dma_addr_t paddr,
 				      u32 len, u32 id, u8 byte_swap_data);
 void ath12k_wifi7_hal_ce_dst_set_desc(struct hal_ce_srng_dest_desc *desc,
 				      dma_addr_t paddr);
 void
-ath12k_wifi7_hal_set_link_desc_addr(struct hal_wbm_link_desc *desc,
-				    u32 cookie, dma_addr_t paddr,
-				    enum hal_rx_buf_return_buf_manager rbm);
+ath12k_wifi7_hal_set_link_desc_addr(struct ath12k_hal *hal,
+				    struct hal_wbm_link_desc *desc,
+				    u32 cookie, dma_addr_t paddr);
 u32
 ath12k_wifi7_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc *desc);
 void
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d9..14940965921d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -497,7 +497,6 @@ const struct hal_ops hal_qcc2072_ops = {
 	.rx_buf_addr_info_set = ath12k_wifi7_hal_rx_buf_addr_info_set,
 	.rx_buf_addr_info_get = ath12k_wifi7_hal_rx_buf_addr_info_get,
 	.cc_config = ath12k_wifi7_hal_cc_config,
-	.get_idle_link_rbm = ath12k_wifi7_hal_get_idle_link_rbm,
 	.rx_msdu_list_get = ath12k_wifi7_hal_rx_msdu_list_get,
 	.rx_reo_ent_buf_paddr_get = ath12k_wifi7_hal_rx_reo_ent_buf_paddr_get,
 	.reo_cmd_enc_tlv_hdr = ath12k_hal_encode_tlv32_hdr,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0..1645cc3e5c9d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -1240,7 +1240,6 @@ const struct hal_ops hal_qcn9274_ops = {
 	.rx_buf_addr_info_set = ath12k_wifi7_hal_rx_buf_addr_info_set,
 	.rx_buf_addr_info_get = ath12k_wifi7_hal_rx_buf_addr_info_get,
 	.cc_config = ath12k_wifi7_hal_cc_config,
-	.get_idle_link_rbm = ath12k_wifi7_hal_get_idle_link_rbm,
 	.rx_msdu_list_get = ath12k_wifi7_hal_rx_msdu_list_get,
 	.rx_reo_ent_buf_paddr_get = ath12k_wifi7_hal_rx_reo_ent_buf_paddr_get,
 	.reo_cmd_enc_tlv_hdr = ath12k_hal_encode_tlv64_hdr,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
index 3d7694c22774..852735f0f0d1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
@@ -9,6 +9,40 @@
 
 #include "hal_desc.h"
 
+/**
+ * enum hal_rx_buf_return_buf_manager - manager for returned rx buffers
+ *
+ * @HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST: Buffer returned to WBM idle buffer list
+ * @HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST: Descriptor returned to WBM idle
+ *	descriptor list, where the device 0 WBM is chosen in case of a multi-device config
+ * @HAL_RX_BUF_RBM_WBM_DEV1_IDLE_DESC_LIST: Descriptor returned to WBM idle
+ *	descriptor list, where the device 1 WBM is chosen in case of a multi-device config
+ * @HAL_RX_BUF_RBM_WBM_DEV2_IDLE_DESC_LIST: Descriptor returned to WBM idle
+ *	descriptor list, where the device 2 WBM is chosen in case of a multi-device config
+ * @HAL_RX_BUF_RBM_FW_BM: Buffer returned to firmware
+ * @HAL_RX_BUF_RBM_SW0_BM: For ring 0 -- returned to host
+ * @HAL_RX_BUF_RBM_SW1_BM: For ring 1 -- returned to host
+ * @HAL_RX_BUF_RBM_SW2_BM: For ring 2 -- returned to host
+ * @HAL_RX_BUF_RBM_SW3_BM: For ring 3 -- returned to host
+ * @HAL_RX_BUF_RBM_SW4_BM: For ring 4 -- returned to host
+ * @HAL_RX_BUF_RBM_SW5_BM: For ring 5 -- returned to host
+ * @HAL_RX_BUF_RBM_SW6_BM: For ring 6 -- returned to host
+ */
+enum hal_rx_buf_return_buf_manager {
+	HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST,
+	HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST,
+	HAL_RX_BUF_RBM_WBM_DEV1_IDLE_DESC_LIST,
+	HAL_RX_BUF_RBM_WBM_DEV2_IDLE_DESC_LIST,
+	HAL_RX_BUF_RBM_FW_BM,
+	HAL_RX_BUF_RBM_SW0_BM,
+	HAL_RX_BUF_RBM_SW1_BM,
+	HAL_RX_BUF_RBM_SW2_BM,
+	HAL_RX_BUF_RBM_SW3_BM,
+	HAL_RX_BUF_RBM_SW4_BM,
+	HAL_RX_BUF_RBM_SW5_BM,
+	HAL_RX_BUF_RBM_SW6_BM,
+};
+
 struct hal_reo_status;
 
 struct hal_rx_wbm_rel_info {
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b..3aac7fd5c02a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -837,7 +837,6 @@ const struct hal_ops hal_wcn7850_ops = {
 	.rx_buf_addr_info_set = ath12k_wifi7_hal_rx_buf_addr_info_set,
 	.rx_buf_addr_info_get = ath12k_wifi7_hal_rx_buf_addr_info_get,
 	.cc_config = ath12k_wifi7_hal_cc_config,
-	.get_idle_link_rbm = ath12k_wifi7_hal_get_idle_link_rbm,
 	.rx_msdu_list_get = ath12k_wifi7_hal_rx_msdu_list_get,
 	.rx_reo_ent_buf_paddr_get = ath12k_wifi7_hal_rx_reo_ent_buf_paddr_get,
 	.reo_cmd_enc_tlv_hdr = ath12k_hal_encode_tlv64_hdr,
