Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577141;
	b=yqt8PqRPun2+NvtrMqyojqh8473fsBhaIDXDYFnsqNMmT4jm8+dxw01umNGJJoP+38iK
	 TiPh+x89/BP07RPHd/7UIytpgYdRiK3PMMtCleDo1Q47FVU/GrHcWhlf5mA/8DJaXJoLc
	 m3JKhvYyCQjTlELr40M9S+VfOqIPay7vNVes4Q6ZwNN3mc6/pH+7qszqJ8eOwr51bNLWC
	 gHOL6BuYUZYQOrYDYXuraGM+Q7P5KNEqbCvgYQkpKcjFcZIudI2XpLyChPEjJA6Hcg6X8
	 KzyKJZs8zytJQ+Pq1YmytwxauqwMetNwa1Ja5VtKab7Ur3y29byg4Bderwigdcu0IiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QPFIwqfGOAbT3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=;
	b=C9nALutN7lRKEwL6vwq732vg9fociT4ojoSNfJRMI9q6lfKtCtOASgoiSIq9TWMaBSUA
	 loqJyXKwkMcDUnlfnMISq5SpJ3NKy39Bifknmt0O+IINFARASSaduUfvynUrMvQHEYink
	 TP5t18e1sEDqWU2QN1vR8mY0EJXETiiDoLYC520rn+ZZnDbTme1olrehp3JgaU8UMvTYb
	 AoCgblosynTIVHFn2s6IXJvvZ0xfRwEl/fop0EiIVXtIRHKPiKKTDmPJ4OPe1sSCKzGSA
	 PVnOODjpMqmJPCuM9yEAJGsJkYLhgEqH7ItXzEo205aMMrNerVQkdMajT9l4Ywz82lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hZ7s/4ak";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MrSMYQQO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A6F606A687
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A6F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZ7s/4ak;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MrSMYQQO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KD2p1692319
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QPFIwqfGOAb
	T3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=; b=hZ7s/4akdT1ZL++jwb7XbyyxvTR
	TdrXag2c/nQGf26hFViGp15T6UYruzi+rZqo6QmqXFrr+y1j/vCsAk6UqbeLnU6I
	rapWBY95I+H8U4ZWLgy8yIliCb/gX7lBhEMEYIihBYGLEHjAmyJSm8tLgiY7NJmK
	J4ia0+PU9gc2E0Zfo9AvfCKpEYUeltKuxLMrJSIvSH09N5i9QHL3LfwgGUfzidLo
	d7dtYh4nCGjwiRjskNtlzqOAD/AWL+tZX2qfrgyVBcv7ICbbuJkl+m9XZ/c+dsPg
	G5HC4ccOa+VyEKancs7dFzQnddRP3A0eg+n1c5vrktjokXj/5zjH66wKsbA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp04fp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:59 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so4918338c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577138; x=1798181938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPFIwqfGOAbT3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=;
        b=MrSMYQQOX1YkkPpAT5bKSKbqasCii/DKBnaRhH7lIaoXc6Z/dBbCarSWNPbn4N6bYf
         16OO+v34XP6KjxexqOO/jsS7KJLSY3XieHb7wD3GlATksGcXGqL0jYCwVBZsq8OOIRCq
         WuoNjSEuM/fqElroe8wq2FNej3FVEBnTk3HepLfXZps6CP9I6uuguyvoroMv8X8Rnqzf
         eG/xe3cnGIzCKLaXT35jC5GORYHAv0SW0izTz5q4VSj/pynSF4gExx5EPmwOnDrcQgpL
         MTOtBZLzChnA2+41loxMyzWIbSrwlrDcg0f5ZsGLEdjfjrbgodVkQdh/71uDcIFaLR1Y
         Y/DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577138; x=1798181938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPFIwqfGOAbT3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=;
        b=gM0U8bRdiKjmEGQC5DnHZ2LN02EB/XspPT2Wqc4GGW8LDoi8imgbn4/mm0iSIv4tGU
         h3aA8Qi/nmic/XHyB7vUiG+FA6Elyipw5yKS5JajAQUcvD2o+UPO+NQmAN/co1KSktTp
         MDWSYCNYQ8pcP8np3up4uT4fN8joNy/wndUmGN8xj7WHvcKgK21nEhSgasdg1bP4aXhA
         mTuiaf1jrCkAf1r+jxYX82FxLziXV57Mne4cFr8ZQ+HYVqs6sliLbRcmYgjug80cDPi0
         PeeznjjlSgIHc2eJ4aNbRUoFLcbWsowgK6lNth25XpYBPio0gO9oLBV44EsLNZoWbmFE
         xYpg==
X-Gm-Message-State: AB4q+uG1V5yZwh5UNGbU9HbFD8Z+SIFyx5SZauBiQHNS8MP6w1kyIZOZ
	A2AZrpwAUzcB5yh3ESm9cK2pbJuJvn2EPSZHsli7CSOpHZasfik5zaTdddS1GLEsjYRt6lLZnPA
	0RbhiWRTDeyonpixJxGyUEM79sM6DBjrtP4bvZQNw6tV65nH/eE5M98INGYBEmm46MiiZeA==
X-Gm-Gg: AZFdTZep7kFwd6S15/RWCtef21xzEvEl9ElNMCojYqRCqkoMDmTO6kVm38KL7dLKDgh
	+qOe3xlmV/T/9edXFkJq9rkMN6eP2jll5pOYIfp9beqrYppEzh1cnv0mOav+anut04rAxnvei9D
	GABgCdpczlnUN7hYm70s8iKh+KlXLnGc5Pya2yGSVgNHq0GYxgIoVYBrvjaTdC5NELayQv+LdR1
	V2ykArIptKGk0/ni80qGbFIHqk0ojO2qKlE2VYHkIg3IwTR+eBOjwIDMq3ecBxsBULph9nogmWp
	ZwPSI6m7zeze8oX+YD3uXjcDrZ8m47ghUNiE9hG9JYipsmRtLGRZMQl7XgF752pGqaUj7geC3OW
	pn8Wqdh4BqwOnZu9v0QrKrQazk9USKE5PWA3VuvKQK9w7EJ1yCBMpTMlP1Ygcgaw05vWsvMDTWc
	J6jhOA5Bm1CN4cN2yHvxYTfIwma9JJyM3BZmZnpX4bUTISSv+nytrFWPYupadsNiPCoLK/2ETR6
	EiZ1g==
X-Received: by 2002:a05:701a:cc9b:10b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1bc0c204207mr4320551c88.31.1797577138268;
        Thu, 17 Dec 2026 22:58:58 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:10b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1bc0c204207mr4320523c88.31.1797577137642;
        Thu, 17 Dec 2026 22:58:57 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:57 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 5/9] wifi: ath12k: rename TCL to completion ring mapping
Date: Fri, 18 Dec 2026 12:28:16 +0530
Message-ID: <20261218065820.2192534-6-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: b99lU85SvxOiurY532-SuW8e2h1Ft8qh
X-Proofpoint-ORIG-GUID: b99lU85SvxOiurY532-SuW8e2h1Ft8qh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX+ZKKJI8q75dX
 /UZkoHdxcgaLFMp8GKxK8mxnU3SSj26r4bzEBXQMBIjuyLWcKVR4VRpkbt4QkJO+ABOsAtMNwv5
 ow6OVxSFC3DWRL4u8lstbZ6/lYI3g2baPrfOBlMecaylj4agjjzyy9/ngIZ9mns7NnpjouAi5+A
 gsvEtGMUGCTNA3XVqB7R7HiMhPys3cLJCi4CJnO36FBqTcMPrkoO1SlnHJf7DAe3yunicZXFwJ2
 x6X62jQCMIaN3lHho8w9XWX/hPBNnutVaRECWEkZSKet94HXpzWKgINRruHGMov+p8n3Ay6U5zO
 wxqpA7curvqYyKeuuN9SkQgHvZ1R/HjyF9NEV28BuWl1Tj+vHYcxqobEqQ3bAGdmPKzG1Pea42y
 tNDwkeSQKsvmigyRWbS2a5tJsSPGDsR1CAYEDlm+5jpK/i1zL8Svp8hLsflWyhHMT058zKoJ970
 x5SCMiz2PaDku+o92+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX8DBf2ictnECJ
 kPkLM5D/HlxLLaA7NMC7/CHSSjUKgdRZxEvP8iQmXenj1syqrLDHE0s/Z/KZMPQxiZE1zC9Xnp0
 45BCa5L2MkLSYqyznNHDNdAF461+33s=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d9b3 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=1i5QM5SVVVyT4VOo3vUA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

The shared TCL mapping associates each TCL ring with a TX completion
ring and an RBM ID. Wi-Fi 7 uses WBM2SW rings for TX completions, while
Wi-Fi 8 uses TQM2SW rings, making the mapping's WBM-based naming
inaccurate for the Wi-Fi 8 completion path.

Rename the mapping structure, tables and ring-number field to use comp
for completion. Update all users and preserve the ring numbers, RBM IDs
and runtime behavior.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/ahb.c           |  2 +-
 drivers/net/wireless/ath/ath12k/dp.c            | 12 ++++++------
 drivers/net/wireless/ath/ath12k/hal.h           | 10 +++++-----
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c   |  2 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c     | 17 +++++++++--------
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 12 ++++++------
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.h |  4 ++--
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 10 +++++-----
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.h |  4 ++--
 9 files changed, 37 insertions(+), 36 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index 8a3919675134..1c566eb74b9d 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -662,7 +662,7 @@ static int ath12k_ahb_config_ext_irq(struct ath12k_base *ab)
 
 		for (j = 0; j < DP_TCL_NUM_RING_MAX; j++) {
 			if (ring_mask->tx[i] &
-			    BIT(ab->hal.tcl_to_wbm_rbm_map[j].wbm_ring_num) &&
+			    BIT(ab->hal.tcl_to_comp_rbm_map[j].comp_ring_num) &&
 			    num_irq < ATH12K_EXT_IRQ_NUM_MAX) {
 				irq_grp->irqs[num_irq++] =
 					wbm2host_tx_completions_ring1 - j;
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index b9b04dc10873..25f6362f06dd 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -130,7 +130,7 @@ static int ath12k_dp_srng_find_ring_in_mask(int ring_num, const u8 *grp_mask)
 static int ath12k_dp_srng_calculate_msi_group(struct ath12k_base *ab,
 					      enum hal_ring_type type, int ring_num)
 {
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *map;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *map;
 	const u8 *grp_mask;
 	int i;
 
@@ -140,9 +140,9 @@ static int ath12k_dp_srng_calculate_msi_group(struct ath12k_base *ab,
 			grp_mask = &ab->hw_params->ring_mask->rx_wbm_rel[0];
 			ring_num = 0;
 		} else {
-			map = ab->hal.tcl_to_wbm_rbm_map;
+			map = ab->hal.tcl_to_comp_rbm_map;
 			for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-				if (ring_num == map[i].wbm_ring_num) {
+				if (ring_num == map[i].comp_ring_num) {
 					ring_num = i;
 					break;
 				}
@@ -450,8 +450,8 @@ static void ath12k_dp_srng_common_cleanup(struct ath12k_base *ab)
 static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *map;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *map;
 	struct hal_srng *srng;
 	int i, ret, tx_comp_ring_num;
 
@@ -465,8 +465,8 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 	}
 
 	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		map = ab->hal.tcl_to_wbm_rbm_map;
-		tx_comp_ring_num = map[i].wbm_ring_num;
+		map = ab->hal.tcl_to_comp_rbm_map;
+		tx_comp_ring_num = map[i].comp_ring_num;
 
 		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_data_ring,
 					   HAL_TCL_DATA, i, 0,
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 042672a80cc8..63d662153b66 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1226,12 +1226,12 @@ struct ath12k_hal {
 	u32 hal_desc_sz;
 	u32 hal_wbm_release_ring_tx_size;
 
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *tcl_to_wbm_rbm_map;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *tcl_to_comp_rbm_map;
 };
 
-/* Maps WBM ring number and Return Buffer Manager Id per TCL ring */
-struct ath12k_hal_tcl_to_wbm_rbm_map  {
-	u8 wbm_ring_num;
+/* Maps completion ring number and Return Buffer Manager Id per TCL ring */
+struct ath12k_hal_tcl_to_comp_rbm_map  {
+	u8 comp_ring_num;
 	u8 rbm_id;
 };
 
@@ -1336,7 +1336,7 @@ enum nl80211_he_ru_alloc ath12k_he_ru_tones_to_nl80211_he_ru_alloc(u16 ru_tones)
 struct ath12k_hw_version_map {
 	const struct hal_ops *hal_ops;
 	u32 hal_desc_sz;
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *tcl_to_wbm_rbm_map;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *tcl_to_comp_rbm_map;
 	const struct ath12k_hw_hal_params *hal_params;
 	const struct ath12k_hw_regs *hw_regs;
 };
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd39..15d24c998242 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -162,7 +162,7 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	ti.ring_id = ring_selector % dp->hw_params->max_tx_ring;
 
 	ring_map |= BIT(ti.ring_id);
-	ti.rbm_id = hal->tcl_to_wbm_rbm_map[ti.ring_id].rbm_id;
+	ti.rbm_id = hal->tcl_to_comp_rbm_map[ti.ring_id].rbm_id;
 
 	tx_ring = &dp->tx_ring[ti.ring_id];
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index 9801f31acd44..3a44fa3b651e 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -18,49 +18,49 @@ static const struct ath12k_hw_version_map ath12k_wifi7_hw_ver_map[] = {
 	[ATH12K_HW_QCN9274_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_qcn9274,
 		.hw_regs = &qcn9274_v1_regs,
 	},
 	[ATH12K_HW_QCN9274_HW20] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_qcn9274,
 		.hw_regs = &qcn9274_v2_regs,
 	},
 	[ATH12K_HW_WCN7850_HW20] = {
 		.hal_ops = &hal_wcn7850_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_wcn7850),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_wcn7850,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_wcn7850,
 		.hal_params = &ath12k_hw_hal_params_wcn7850,
 		.hw_regs = &wcn7850_regs,
 	},
 	[ATH12K_HW_IPQ5332_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_ipq5332,
 		.hw_regs = &ipq5332_regs,
 	},
 	[ATH12K_HW_QCC2072_HW10] = {
 		.hal_ops = &hal_qcc2072_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcc2072),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_wcn7850,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_wcn7850,
 		.hal_params = &ath12k_hw_hal_params_wcn7850,
 		.hw_regs = &qcc2072_regs,
 	},
 	[ATH12K_HW_IPQ5424_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_ipq5332,
 		.hw_regs = &ipq5424_regs,
 	},
 	[ATH12K_HW_QCN6432_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_ipq5332,
 		.hw_regs = &qcn6432_regs,
 	},
@@ -74,7 +74,8 @@ int ath12k_wifi7_hal_init(struct ath12k_base *ab)
 
 	hal->ops = ath12k_wifi7_hw_ver_map[ab->hw_rev].hal_ops;
 	hal->hal_desc_sz = ath12k_wifi7_hw_ver_map[ab->hw_rev].hal_desc_sz;
-	hal->tcl_to_wbm_rbm_map = ath12k_wifi7_hw_ver_map[ab->hw_rev].tcl_to_wbm_rbm_map;
+	hal->tcl_to_comp_rbm_map =
+		ath12k_wifi7_hw_ver_map[ab->hw_rev].tcl_to_comp_rbm_map;
 	hal->regs = ath12k_wifi7_hw_ver_map[ab->hw_rev].hw_regs;
 	hal->hal_params = ath12k_wifi7_hw_ver_map[ab->hw_rev].hal_params;
 	hal->hal_wbm_release_ring_tx_size = sizeof(struct hal_wbm_release_ring_tx);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 9c4f9dd1d3ae..9678d805d3e0 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -1195,22 +1195,22 @@ static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
 	return 0;
 }
 
-const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX] = {
+const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX] = {
 	{
-		.wbm_ring_num = 0,
+		.comp_ring_num = 0,
 		.rbm_id = HAL_RX_BUF_RBM_SW0_BM,
 	},
 	{
-		.wbm_ring_num = 1,
+		.comp_ring_num = 1,
 		.rbm_id = HAL_RX_BUF_RBM_SW1_BM,
 	},
 	{
-		.wbm_ring_num = 2,
+		.comp_ring_num = 2,
 		.rbm_id = HAL_RX_BUF_RBM_SW2_BM,
 	},
 	{
-		.wbm_ring_num = 4,
+		.comp_ring_num = 4,
 		.rbm_id = HAL_RX_BUF_RBM_SW4_BM,
 	},
 };
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
index c92d127746bd..9988386d33cd 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
@@ -38,8 +38,8 @@ extern const struct ath12k_hw_regs qcn9274_v2_regs;
 extern const struct ath12k_hw_regs ipq5332_regs;
 extern const struct ath12k_hw_regs ipq5424_regs;
 extern const struct ath12k_hw_regs qcn6432_regs;
-extern const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX];
+extern const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX];
 extern const struct ath12k_hw_hal_params ath12k_hw_hal_params_qcn9274;
 extern const struct ath12k_hw_hal_params ath12k_hw_hal_params_ipq5332;
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 6fcf3b4071e8..4fea79c57437 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -775,18 +775,18 @@ static u16 ath12k_hal_reo_status_dec_tlv_hdr_wcn7850(void *tlv, void **desc)
 	return tag;
 }
 
-const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX] = {
+const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX] = {
 	{
-		.wbm_ring_num = 0,
+		.comp_ring_num = 0,
 		.rbm_id = HAL_RX_BUF_RBM_SW0_BM,
 	},
 	{
-		.wbm_ring_num = 2,
+		.comp_ring_num = 2,
 		.rbm_id = HAL_RX_BUF_RBM_SW2_BM,
 	},
 	{
-		.wbm_ring_num = 4,
+		.comp_ring_num = 4,
 		.rbm_id = HAL_RX_BUF_RBM_SW4_BM,
 	},
 };
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
index 6895474b98a8..2352cf9281ec 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
@@ -30,8 +30,8 @@
 
 extern const struct hal_ops hal_wcn7850_ops;
 extern const struct ath12k_hw_regs wcn7850_regs;
-extern const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX];
+extern const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX];
 extern const struct ath12k_hw_hal_params ath12k_hw_hal_params_wcn7850;
 
 u8 ath12k_hal_rx_desc_get_l3_pad_bytes_wcn7850(struct hal_rx_desc *desc);
