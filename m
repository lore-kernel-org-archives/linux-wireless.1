Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577142;
	b=s0piGOnovloajFI9nXtiWPPJZTtH94vuPmVcKXYXTN7nyDehIx8Oi2DWnYCEZzRpnGYt
	 G6QoN0Z80HVDtoSZoCsHIs5b+m+AkyeZBTU3lllHSMBkDPgzuf38lF1DSg+0W1TDhIH5Z
	 2GYoVyt8HT4RBUfSVN76xqQsbpjf+61hjmrYGFgGRVNR7y3NsCRpxDddpMA/7hXxYP8lk
	 0oFfjbci17m2vOxByWYPv338UuMr8fQl/a3EbV0nTObzsiHg3Kv7osLHtkiATJuyp5ARB
	 IU1Kq+aNN5blOZcX/K7wUoxWNEV8RZ0yxaEWm9UJCP4OGuLAEFOT4OaUQ3++7Nl9Djw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jfsooecj2aanuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=;
	b=wW4aEy/tlRpsPbM14OIwO4/TiVpLY4Yu9bE3h5Clo9u+5shHWU2MT9cGpA4CxK626fmC
	 rYvPS07SXH9cO2dTjQTBJ1ad0RwBT6ENhGrRQKs7gDveRcKQj6MTOrL+1yus265HuHEQZ
	 b02EF7mOuHv4tiXcaa/f4Q9SI42lLkNH2tZ7TufcGD9gmxEeXhthaiFXlWQAOuE4T0A8t
	 1KgWiE6lSqpRW6oVL6xsX49rXSxOl/riplYebyTyHZRtGglHqMTe8grG0rxwvdfy7MWw/
	 iDE3E36BbZDbH2umj0v2aNWJz/1wF+XD4Vgzed38jS1ATnlWraJ29dYnf5Z+/va+CJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LClfkQdT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gp2ewBGF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB74606A68F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB74606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LClfkQdT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gp2ewBGF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6L1UK1693948
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Jfsooecj2aa
	nuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=; b=LClfkQdTlW36JSrac6rs8RVVarT
	gnEOtvZkc4vGNReE1Vnwq4j3gKcUoKwwynOMUoclwE8eQycXiQwiAvD0CLJ38Ksu
	0BZmOJ5DzaRvg5jO+bIzs3JLNac9zyjSOwI7siDg17KVDOMY5t3/T8k5SnEDaOLP
	TH4B//86ZUyGIiyW1eidAdGJO1/FIgs1eeKeFBsx+ovIJXywsoR+cGhCUXZe8RRG
	r7dGETRyqqFcoi84ZoWr14WPNR3sruGzLPmTllxPFw4wrqiilA41NMdubSsmllor
	Rm6nkIzdu97iYV+TEnXtUQwSdz6nwUtIU5n0RuHdHtxCCTLpIRoAFXPO7/g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp04ff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:56 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so4610853c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577136; x=1798181936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jfsooecj2aanuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=;
        b=Gp2ewBGFyoTEpCo1v12ONZ70ECI+6GMkVSyioFCb6QBa/CQi69EGotcGpP5eYEztS3
         AVnAKPLDBzAquGpHQ5FLst7Loa1HZCtTQ7EOxmTTgGGJ6+vn7tveDnnZ8OWsYyf6ymQv
         J7gfuj3S2D71uc3VwgxwINT+DP9Iz7UdU2H1zC+5n+uUHhG2DRISkabSs4hi1iztgGkR
         oZeUg4Io4wrW13LxmvFbjfcvQKM5NdP2yE1/swqiqERKmrfaUzQzeJmYUyarNnltE8Ry
         3SQWjoFqJQuzdLiRmSBpq7oaUZL3Qm21Fc9i3OmNtCWkDRqnguo9APmQQ3Sa0exkLPF+
         tLMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577136; x=1798181936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jfsooecj2aanuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=;
        b=ac+r/r3dB/m3boWE/HllbtRPG3bUFY79XgFrnznMRgznp6q10WsKevV9G4OgKOL9w3
         D4+7cnmHI2WhemPRE8bB7YyU/82K2GL6WIwl/PrBvmyAfoAddpxHqj0cCNGfcqLUjYY/
         snLOtDvfJjHouNnkR1ayv+Ff8+FZdZ4nUJ2ijcklTynrgz6uAoPN7mzNouzT+MwBdXdl
         XlzZKIvI9J3K/PWXDwBtnykz0CofBrZ+8lbfs40jChuoKK916JL/TVg/ZZaFIC7KLX2+
         aQWqjZqehIDQYxdM8M/HlknsDEx3kpN+20XKgRZ8O6AYOOH21FUIlxBmv6t32JkHrK5g
         er8w==
X-Gm-Message-State: AB4q+uFCMIfD0lJiJcoInydzXBiIT5tlhe+1wPUXlNjlr6P6V3g0HBOd
	V7V0MVk/M0WZ9p1f7H+0Ti/6Q43DYPF4tf4nZZbnIbasOYcWHSVAabBxT7TdCUVLVXQFOmG/40H
	92HtI6anWGXFCAd5QleeqWPjzhWHrPHasfkeXln5RJge33kJ6u8YOBmz7Wg95D71QqFmkMw==
X-Gm-Gg: AZFdTZePqWImPgjGSxYc87LABB3Mh6nF5QkzA1GR00+M9+8D+hCdwqcc3H++POx27QI
	9rdljjxm3Gh7c2urfMqohtj8hgrnUPwqoKT3juv2vW6NGwRLYrgORsBjokRZTQQ+wBmm2T+rTgM
	0GS/gsRGcGfCtIG3MGME2OPUjmD3RO+DA7ebY0qkV1daPKjwJfW9rEvsOf01jZlgxVHo9fMN+8c
	3UHaAEqby15Vxnx1hmPtO7gLGSu0inylEOi2eedt7XMdpruL7tlsnyA5iajOM3hht7OwACqTRnK
	f283NFEoH1XpWOnVMyiUI3u9PVsigTfo3ezQYU2Stto6hoe1/Yzt+34FCWgzREj2j4Q/1HeVtad
	ePkXtlLVeLO4oVH5iko6BgN2T8l26wXT8yX3MnK7NoLjV5fyD1qgDEWpeDk1LunyoXtVgoloZ3c
	6gf5glW5fCkPGe/v3dWTfqFSYMpw+sndr2fw829JUfBTL/RsNk0u/+qv4MLSb0r/blaXhRZtR3Z
	s7tng==
X-Received: by 2002:a05:701a:cbd0:20b0:1bb:4f7f:1c7b with SMTP id a92af1059eb24-1bc0c4e5d16mr4235635c88.29.1797577135712;
        Thu, 17 Dec 2026 22:58:55 -0800 (PST)
X-Received: by 2002:a05:701a:cbd0:20b0:1bb:4f7f:1c7b with SMTP id a92af1059eb24-1bc0c4e5d16mr4235618c88.29.1797577135145;
        Thu, 17 Dec 2026 22:58:55 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:54 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 4/9] wifi: ath12k: move REO hash routing configuration to arch-specific code
Date: Fri, 18 Dec 2026 12:28:15 +0530
Message-ID: <20261218065820.2192534-5-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: KnEAOqUzBM2dOurusFfxqOehiv6sMzQ8
X-Proofpoint-ORIG-GUID: KnEAOqUzBM2dOurusFfxqOehiv6sMzQ8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX7VrUOUb8f2G2
 qa091wIPqtzJs72hdD9fGUZwWiWHI/gMl/WanqcERwDKkmExe4fBqB2K4DIPPib00ZARMWWARRT
 rOKR1eTI/Rj0xZHz08vpzul18gzMSOUpjNg1Dp2HP+jlaeXcVXTnNawtANe2kMbVcTx9hMjq3TS
 s6CbBAnAAtTYQ2kLkZ1DwW7e98XyI6rJiGe6wloOz/EFTw8ga6zR5rgSC85X7ehJU93EuDMVTDH
 k5eLY2i07EjTiMQCEAfejVZoNnwSYEOn1vFBp/eIJT+KiowyJ8Xwxezbes/kBpjqRsHbW6kSBx4
 r1H/8gAKpgBqOW/L9W0D5CT6xVC0CvDobkjPDrgmHQGjxfRlXo54l53Z4RXP1nCi1d6xmOsundG
 ZyD0s6KyYVvT9P6n2c0v/TzGyKahhf2GByMpWVzV+o2WwMXi8fmzASYzTo9/AGKbF1KXbXRy5so
 MdHm89k9HWNzMfy0tAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX6hRJYlx1YCDr
 iLBcT8cwDV3cRYMkGpZ7YUOgaGFBL+nWJ6ZXGPJVG0RT/xYJGmioF+vtPmBonBhTmzN0KAKiOXL
 HVWFj9CaYgLC9fGdL5kybkqUuiDmR8w=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d9b0 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=V4I3hBcDK2jQQ74dRAsA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

Common DP setup computes the Wi-Fi 7 REO hash routing map and passes it
to HAL. This makes a hardware-specific routing decision in common code.

Move the mapping calculation into the Wi-Fi 7 HAL so each hardware
generation can configure its own REO routing. Preserve the existing
Wi-Fi 7 destination-ring mapping.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c          | 18 +--------------
 drivers/net/wireless/ath/ath12k/hal.c         |  4 ++--
 drivers/net/wireless/ath/ath12k/hal.h         |  4 ++--
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    | 22 ++++++++++++++++---
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  2 +-
 5 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index b7fb1a4b8002..b9b04dc10873 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -454,7 +454,6 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 	const struct ath12k_hal_tcl_to_wbm_rbm_map *map;
 	struct hal_srng *srng;
 	int i, ret, tx_comp_ring_num;
-	u32 ring_hash_map;
 
 	ret = ath12k_dp_srng_setup(ab, &dp->wbm_desc_rel_ring,
 				   HAL_SW2WBM_RELEASE, 0, 0,
@@ -529,22 +528,7 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 		goto err;
 	}
 
-	/* When hash based routing of rx packet is enabled, 32 entries to map
-	 * the hash values to the ring will be configured. Each hash entry uses
-	 * four bits to map to a particular ring. The ring mapping will be
-	 * 0:TCL, 1:SW1, 2:SW2, 3:SW3, 4:SW4, 5:Release, 6:FW and 7:SW5
-	 * 8:SW6, 9:SW7, 10:SW8, 11:Not used.
-	 */
-	ring_hash_map = HAL_HASH_ROUTING_RING_SW1 |
-			HAL_HASH_ROUTING_RING_SW2 << 4 |
-			HAL_HASH_ROUTING_RING_SW3 << 8 |
-			HAL_HASH_ROUTING_RING_SW4 << 12 |
-			HAL_HASH_ROUTING_RING_SW1 << 16 |
-			HAL_HASH_ROUTING_RING_SW2 << 20 |
-			HAL_HASH_ROUTING_RING_SW3 << 24 |
-			HAL_HASH_ROUTING_RING_SW4 << 28;
-
-	ath12k_hal_reo_hw_setup(ab, ring_hash_map);
+	ath12k_hal_reo_hw_setup(ab);
 
 	return 0;
 
diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index db5a42a91c92..2a97fe4c05ed 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -91,9 +91,9 @@ void ath12k_hal_setup_link_idle_list(struct ath12k_base *ab,
 					      end_offset);
 }
 
-void ath12k_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map)
+void ath12k_hal_reo_hw_setup(struct ath12k_base *ab)
 {
-	ab->hal.ops->reo_hw_setup(ab, ring_hash_map);
+	ab->hal.ops->reo_hw_setup(ab);
 }
 
 void ath12k_hal_reo_init_cmd_ring(struct ath12k_base *ab, struct hal_srng *srng)
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 9ed204727f41..042672a80cc8 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1399,7 +1399,7 @@ struct hal_ops {
 	void (*reo_init_cmd_ring)(struct ath12k_base *ab,
 				  struct hal_srng *srng);
 	void (*reo_shared_qaddr_cache_clear)(struct ath12k_base *ab);
-	void (*reo_hw_setup)(struct ath12k_base *ab, u32 ring_hash_map);
+	void (*reo_hw_setup)(struct ath12k_base *ab);
 	void (*rx_buf_addr_info_set)(struct ath12k_buffer_addr *binfo,
 				     dma_addr_t paddr, u32 cookie, u8 manager);
 	void (*rx_buf_addr_info_get)(struct ath12k_buffer_addr *binfo,
@@ -1510,7 +1510,7 @@ void ath12k_hal_write_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr);
 void
 ath12k_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr);
 void ath12k_hal_reo_init_cmd_ring(struct ath12k_base *ab, struct hal_srng *srng);
-void ath12k_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map);
+void ath12k_hal_reo_hw_setup(struct ath12k_base *ab);
 void ath12k_hal_rx_buf_addr_info_set_mgr(struct ath12k_hal *hal,
 					 struct ath12k_buffer_addr *binfo,
 					 dma_addr_t paddr, u32 cookie, u8 manager);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
index 60e7a36097f1..f6c9e1b10531 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
@@ -918,11 +918,11 @@ void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 	}
 }
 
-void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map)
+void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab)
 {
-	struct ath12k_hal *hal = &ab->hal;
-
 	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG;
+	struct ath12k_hal *hal = &ab->hal;
+	u32 ring_hash_map;
 	u32 val;
 
 	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_GEN_ENABLE);
@@ -950,6 +950,22 @@ void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map)
 	ath12k_hif_write32(ab, reo_base + HAL_REO1_AGING_THRESH_IX_3(hal),
 			   HAL_DEFAULT_VO_REO_TIMEOUT_USEC);
 
+	/*
+	 * When hash based routing of rx packet is enabled, 32 entries to map
+	 * the hash values to the ring will be configured. Each hash entry uses
+	 * four bits to map to a particular ring. The ring mapping will be
+	 * 0:TCL, 1:SW1, 2:SW2, 3:SW3, 4:SW4, 5:Release, 6:FW and 7:SW5
+	 * 8:SW6, 9:SW7, 10:SW8, 11:Not used.
+	 */
+	ring_hash_map = HAL_HASH_ROUTING_RING_SW1 |
+			HAL_HASH_ROUTING_RING_SW2 << 4 |
+			HAL_HASH_ROUTING_RING_SW3 << 8 |
+			HAL_HASH_ROUTING_RING_SW4 << 12 |
+			HAL_HASH_ROUTING_RING_SW1 << 16 |
+			HAL_HASH_ROUTING_RING_SW2 << 20 |
+			HAL_HASH_ROUTING_RING_SW3 << 24 |
+			HAL_HASH_ROUTING_RING_SW4 << 28;
+
 	ath12k_hif_write32(ab, reo_base + HAL_REO1_DEST_RING_CTRL_IX_2,
 			   ring_hash_map);
 	ath12k_hif_write32(ab, reo_base + HAL_REO1_DEST_RING_CTRL_IX_3,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
index 852735f0f0d1..c04719827d3d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
@@ -895,7 +895,7 @@ void ath12k_wifi7_hal_reo_init_cmd_ring_tlv64(struct ath12k_base *ab,
 void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 					      struct hal_srng *srng);
 void ath12k_wifi7_hal_reo_shared_qaddr_cache_clear(struct ath12k_base *ab);
-void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map);
+void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab);
 void ath12k_wifi7_hal_reo_qdesc_setup(struct hal_rx_reo_queue *qdesc,
 				      int tid, u32 ba_window_size,
 				      u32 start_seq, enum hal_pn_type type);
