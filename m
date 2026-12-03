Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272637;
	b=LUTB6IMh/k6BLSsn/0S6zcUR/ExTY51GWHhrsJMvt+TDJmm1fLVekJRu7KYQiDqkv7yU
	 pjMhXtdIqlqRpqGCKBGYuOCv+rPif7TLq3c9XAvJY9R8rvIs0VDequg6VhnxfOGtvraSx
	 gvdmMXgEDFJfrjQtFPGu4gI9fmWpNtB4eomoU2NtNLyQWHE7v7k+XMdu8zVZPwzhot3qq
	 d0Wya+G57BoLIkVcuf0SXBOrhF2i65+PVTOGZ6iS/BrpztdjFsFL5zrJTO+7rpfRZC5go
	 Jc3y7iwzdlBBmBNEaq90vkpBW5lUkM7U9DqlRi1stkGVFYhNzWHtXuwLahnGg9xMeyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xCfowhG4Kvo+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=;
	b=dFpPYV9Nn1u5on3X+XVwPP1ZK0MZheCYXd+7r9xDG26rUV1O4h/hSCL5DUb1c15CG7r3
	 yA+2FU+FLAdgEok7912Sn+AnErv54xJjNp58PuSQzi8lxRuJKzlsWNGIKNl+66LBXfQv4
	 R0IY6/GzR2BLj4IZARE6+okXe4EedwPjVbX8cTyWX+oqzTdixT1upfkcAdDPK5h2w+bdd
	 37ELYnfIDSZmwWKYv0PrHO3ZuoJJFZDKIJe4Ytz0OFDy3PpbOGTR/vcpvTjBP9zcDzJJ4
	 lMwtgoP2Og9I5yZH0wZYs/4g/AC4n70TbevTwXmvaND/7bf4uIeETr+eCxvf9ouQ5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVZ40B+u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1hHRa5B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78497606A32F
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78497606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVZ40B+u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1hHRa5B
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367iL2982239
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xCfowhG4Kvo
	+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=; b=UVZ40B+u84wcV1ZeI058D0BSgmS
	CiShSA2h015bBXBse+68aQw1vjrzdivdm3SHngs8aeqzPiWXGzIyUdmCUi7bfviC
	CshhI/hvdE9D396hzR2cq3Uinw+7mu0DP4zwb7i9hu8zMzCrs/iEKL2n302nxtZ+
	GDYDL1vyFSokNsk2W3fwxHvE8kCJgpyjHQGzPXbsvMADcxMl880CNgKIE1jOALZs
	XM85V+zRufdgVTZFKkJxp5hhFgtq6vlifhIPsdKcjqpn+Mmp3cXA/MUNGwJTOLDk
	bW1pGeGL7+CRRiQw9+I3u7zO3z74Wu+pSFdbsKjIjbcIYgew9LN2WfO2ZWw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj433xh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:16 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so16470313eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272636; x=1796877436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCfowhG4Kvo+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=;
        b=C1hHRa5BeEO6R+XYM1hgKm3srlN2Cj6NzdeDjpvop5u8Nk8NIgJejvNsdu1FJqreVw
         D8A7sPfnx5dXOIaM2YfxZabaxgGDax3fcEjszyEbNizhIQB8QKrdvtQmdsKIj0ocq7rY
         /LUk7Fvp+OFGYtelI2jmOxyBfN40OuESSmC7rqIibBqD8q/x5HiH9/tiRA6rSnYB1JVE
         OGkh/3mtrLwKkApl7gBzdb636wU01ZLQvvygz+4jjBoEokMUIL5rwSeKFhbZd4/UKdBF
         HU0HQUG+QnEZRgkKIeuZ2BFWc88ia0R7rDcnU/GlVu0cyjRVUAi3FsMi1vavCQR5/GD6
         EJdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272636; x=1796877436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCfowhG4Kvo+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=;
        b=pPfXTJM4hp2wb5MS7utD3vHi6bqUSRqh8NBxeOwpHgaaRVwhxX9GCDgzjhTmrTkeLW
         Hw/MSpdec2ycO1M80g1ZuiYLBMHtvgDBN1VW5Vhu6bfgFxvjfTD7+3mxTj6eZWze1Tw5
         1WjGPEgueRuXoaJz1oJnzuzQwrCaP9xsoh2sP3mtysdHsQjshmCCTwQ+7Izjb4YjY/0C
         T+P1Q5jnFs2GroxjdR7+21ymyiEW8RF1Omgfv5WDe5Ugaaf233BiDRWfeKTTIWaYUMIM
         KQ1qLOxZuij+0WLyLzhOPpKlyxeWG7JsZLXqSP9mzXxFVua7cpL29JWeKOYMt3XmCXSz
         oWMw==
X-Gm-Message-State: APuU4Z9WTE+rAPocgdshF8/zmN/e2U3loI1XEnunR7D35gzYDCKSkVTh
	sXLYSfsFtpb2HPa8Zs907FgQMgDQK+F/yVMczqnndR/44l15zBprK+nqg5a/QOn999StX1SVJUN
	Q5NOUGVmbcmEBeK8/WpPrEEll/KL8bbr9l7VIp1KQGPKGnLkRch9hwiV6TLybd+uN2t+IQA==
X-Gm-Gg: AZFdTZfjJtAb7D/3xis7UKdOASywphARhofTWRiFqkl6olWv5IZ0SzrOjACNW2BrYPA
	Rl13cN99RHIyG2w0C9yKt1RR7p5gVeXPUPkM7yaohpceZ+67qXwhZ4fB/3W2rxcbeLBwoDi2YIe
	p5asELTVb4d5WVyDsdt1UZAdvBRRyUDNQ/4CiDiTll0VCqlqi8YOHQvY8mqkWd0mdXOZsurxbjA
	VQX274IX/17ZKQeeFuSv2kaOEza6DtYYKvfOH5PKr5/zCbscxE2+dpmvT/Ghextj1cFGpbslAkP
	PWvRKLUsLQaNzvfMf2eyS7pG2D+M4dLb+/XQZTFmBVu1GdchuBQM9s5nkYjNLgVAxZ0s08iXWQE
	JOwgxNC2QRLCx8BuVS3nS6iZ/pptk0qwkE5NTjVtrX/jzIDIwEzrDmTtK+OmDjOVE4XBI8zUr8x
	+vLq/omnswP5+FkSZKqv9DVtvXPolzXAgtqxr9y6S2YMxsZ1h4PIDR4/OGBUqybpsA1cjZhee/M
	2cnv3A=
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr29725932eec.25.1796272635842;
        Wed, 02 Dec 2026 20:37:15 -0800 (PST)
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr29725920eec.25.1796272635266;
        Wed, 02 Dec 2026 20:37:15 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:14 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 02/10] wifi: ath12k: update peer index translation and ML peer ID allocation
Date: Thu,  3 Dec 2026 10:06:57 +0530
Message-Id: <20261203043705.2936613-3-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX3JXbtkrcdSKp
 Mt4LRh6mktWaTNUXVIzbuAx9EdfsZto3/EPMt3LfOaItFLP0s0597rukgsQ5Fn8G/aBJIILdR+O
 qe56T4Nvi5TsIokVPalALz55ia7Vjskqd34OcnB1ILgVNnbNfvh6NclNONVI86cReE18fDi5S9X
 BjtrTIGi0Qd6Vkp3k4ceX+AqWapx09ojiLaDv9WPxQyM2bayAoYCeZOvbLfAth9euvMsatxP0i6
 /HeXi3AXEFYDZtumXg6vnqRAqqOEAMVJc9mPxllfIAKZiSvFuksklJbh/AAJG+iigfszbnmOulD
 2Btk7+lcaiuwXwnhPnD3JSgRAfcfoMwNZcF4eCJUfGAfGxnZ/e5rZjAfi3br5PG2E+3gGv1zI89
 bhcdKZqbnP2V0m5Ff38zZzaG3WML0e41sFtBHpP1QimxxfC8phrrXMLG6UigbZq86MTxphD9sOn
 RteuaBkauxeVgMU4jTw==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b10f1fc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=27RFWaoUESOnitTKfpsA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX2d+4pilS566o
 upJ3A6LRm9hgkK+J4mSZb1wJ5JECcYrWPOgsirVmboOtfEyBNds0oypRhR/rvLGClLzxcsaNaTs
 wnDpEdzFYuE1qT4ivxae3A0xXEjFD14=
X-Proofpoint-GUID: -x9d-bowABljM8qp6HP7o1jJcBj_PRtl
X-Proofpoint-ORIG-GUID: -x9d-bowABljM8qp6HP7o1jJcBj_PRtl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030018

In Wi-Fi 7, peer ID assignment is split: the host allocates ML peer IDs
locally (and marks them with ATH12K_PEER_ML_ID_VALID), while firmware
assigns link peer IDs for non-ML and link peers and notifies the host
via the HTT_T2H Peer MAP event. The host must wait for this event before
the dp_peer RCU table entry can be published. The two ID spaces are at
different granularities (hw vs device), requiring a device-ID-based
shift when computing the RCU table index for link/non-ML peers.

Wi-Fi 8 moves to a fully host-managed global peer ID model. A single
unified ID space covers both ML and non-ML peers, and the host assigns
the sw_peer_id before sending the WMI peer create command. HTT Peer
MAP and MLO Peer MAP events are removed; there is no async firmware response
for peer ID assignment. This simplifies the peer create path and
eliminates the HTT event wait.

Introduce a global_peer_id_supported flag on ath12k_dp to distinguish
the two models. Move the peer index to RCU table index translation into
a common inline helper ath12k_dp_peer_get_peerid_index() in dp.h: when
global peer ID is supported the index is the peer_id directly; otherwise
the existing device-ID shift applies.

Also refactor ath12k_peer_ml_alloc() to accept the dp pointer and return
an error code. On devices with global peer IDs, it sets the peer_id to
ATH12K_MLO_PEER_ID_INVALID (the dp layer assigns the real ID during peer
creation) and returns 0. On devices where firmware assigns the ML peer
ID, it sets ATH12K_MLO_PEER_ID_PENDING. On host-allocating Wi-Fi 7
devices it allocates from the bitmap as before.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h     |  4 ---
 drivers/net/wireless/ath/ath12k/dp.h       | 13 +++++++++
 drivers/net/wireless/ath/ath12k/dp_peer.c  | 17 ------------
 drivers/net/wireless/ath/ath12k/dp_peer.h  | 27 ++++++++++++++++---
 drivers/net/wireless/ath/ath12k/mac.c      | 21 +++++----------
 drivers/net/wireless/ath/ath12k/peer.c     | 31 +++++++++++++++++++---
 drivers/net/wireless/ath/ath12k/peer.h     |  2 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp.c |  1 +
 8 files changed, 73 insertions(+), 43 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 56b509841126..5b9a247b8c40 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -69,10 +69,6 @@
 #define ATH12K_INVALID_GROUP_ID  0xFF
 #define ATH12K_INVALID_DEVICE_ID 0xFF
 
-#define ATH12K_MAX_MLO_PEERS            256
-#define ATH12K_MLO_PEER_ID_INVALID      0xFFFF
-#define ATH12K_MLO_PEER_ID_PENDING      0xFFFE
-
 #define ATH12K_INVALID_RSSI_FULL -1
 #define ATH12K_INVALID_RSSI_EMPTY -128
 
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index d7a1ecd7cb0b..f439f43ed302 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -284,6 +284,12 @@ struct ath12k_pdev_dp {
 #define DP_REO_QREF_NUM		GENMASK(31, 16)
 #define DP_MAX_PEER_ID		2047
 
+#define ATH12K_MAX_MLO_PEERS            256
+#define ATH12K_MLO_PEER_ID_INVALID      0xFFFF
+#define ATH12K_MLO_PEER_ID_PENDING      0xFFFE
+
+#define ATH12K_PEER_ML_ID_VALID  BIT(13)
+
 /* Total size of the LUT is based on 2K peers, each having reference
  * for 17tids, note each entry is of type ath12k_reo_queue_ref
  * hence total size is 2048 * 17 * 8 = 278528
@@ -531,6 +537,13 @@ struct ath12k_dp {
 	struct ath12k_hw_group *ag;
 	u8 device_id;
 
+	/*
+	 * When enabled, the device uses a single peer id allocator
+	 * common for ML and non ML peer in host instead of separate
+	 * ml peer id at host and firmware allocated link peer id/non ML peer ID
+	 */
+	bool global_peer_id_supported;
+
 	/* Lock for protection of peers and rhead_peer_addr */
 	spinlock_t dp_lock;
 
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index dc3da9e6d38a..7e45aef396a2 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -458,23 +458,6 @@ ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw,
 }
 EXPORT_SYMBOL(ath12k_dp_peer_create_find);
 
-/*
- * Index of ath12k_dp_peer for MLO client is same as peer id of ath12k_dp_peer,
- * while for ath12k_dp_link_peer(mlo and non-mlo) and ath12k_dp_peer for
- * Non-MLO client it is derived as ((DEVICE_ID << 10) | (10 bits of peer id)).
- *
- * This is done because ml_peer_id and peer_id_table are at hw granularity,
- * while link_peer_id is at device granularity, hence in order to avoid
- * conflict this approach is followed.
- */
-#define ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT        10
-
-u16 ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
-{
-	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id :
-		((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
-}
-
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev,
 						     u16 peer_id)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 5357b812959d..3ef0d7f3465b 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -10,6 +10,7 @@
 #include "dp_rx.h"
 
 #define ATH12K_DP_PEER_ID_INVALID              0x3FFF
+#define ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT  10
 
 struct ppdu_user_delayba {
 	u16 sw_peer_id;
@@ -21,8 +22,6 @@ struct ppdu_user_delayba {
 	u32 resp_rate_flags;
 };
 
-#define ATH12K_PEER_ML_ID_VALID         BIT(13)
-
 struct ath12k_rx_peer_rate_stats {
 	u64 ht_mcs_count[HAL_RX_MAX_MCS_HT + 1];
 	u64 vht_mcs_count[HAL_RX_MAX_MCS_VHT + 1];
@@ -189,7 +188,6 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *dp_hw,
 							   u8 *addr,
 							   struct ieee80211_sta *sta);
-u16 ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id);
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev,
 						     u16 peer_id);
 struct ath12k_dp_link_peer *
@@ -218,4 +216,27 @@ void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
 				   struct ath12k_dp_peer *dp_peer);
 void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 				      struct ath12k_dp_peer *dp_peer);
+
+/*
+ * When global_peer_id is supported, the index is same as the peer_id and no
+ * specific ml peer id or peer index per device is used.
+ *
+ * In other cases,
+ * Index of ath12k_dp_peer for MLO client is same as peer id of ath12k_dp_peer,
+ * while for ath12k_dp_link_peer(mlo and non-mlo) and ath12k_dp_peer for
+ * Non-MLO client it is derived as ((DEVICE_ID << 10) | (10 bits of peer id)).
+ *
+ * This is done because ml_peer_id and peer_id_table are at hw granularity,
+ * while link_peer_id is at device granularity, hence in order to avoid
+ * conflict this approach is followed.
+ */
+static inline u16
+ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
+{
+	if (dp->global_peer_id_supported)
+		return peer_id;
+
+	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id
+		: ((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
+}
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 4850fb6a77f5..3baf317e375c 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7860,23 +7860,16 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		/* ML sta */
 		if (sta->mlo && !ahsta->links_map &&
 		    (hweight16(sta->valid_links) == 1)) {
-			if (ah->host_alloc_ml_id) {
-				ahsta->ml_peer_id = ath12k_peer_ml_alloc(ah);
-				if (ahsta->ml_peer_id == ATH12K_MLO_PEER_ID_INVALID) {
-					ath12k_hw_warn(ah, "unable to allocate ML peer id for sta %pM",
-						       sta->addr);
-					goto exit;
-				}
-			} else {
-				/*
-				 * firmware allocates the ML peer ID and notifies
-				 * the host via HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP
-				 */
-				ahsta->ml_peer_id = ATH12K_MLO_PEER_ID_PENDING;
+			ret = ath12k_peer_ml_alloc(ah, dp,
+						   &dp_params.peer_id);
+			if (ret) {
+				ath12k_hw_warn(ah, "unable to allocate ML peer id for sta %pM",
+					       sta->addr);
+				goto exit;
 			}
 
+			ahsta->ml_peer_id = dp_params.peer_id;
 			dp_params.is_mlo = true;
-			dp_params.peer_id = ahsta->ml_peer_id;
 		}
 
 		dp_params.sta = sta;
diff --git a/drivers/net/wireless/ath/ath12k/peer.c b/drivers/net/wireless/ath/ath12k/peer.c
index 0e894408e97f..a989981dd72c 100644
--- a/drivers/net/wireless/ath/ath12k/peer.c
+++ b/drivers/net/wireless/ath/ath12k/peer.c
@@ -327,12 +327,32 @@ int ath12k_peer_create(struct ath12k *ar, struct ath12k_link_vif *arvif,
 	return ret;
 }
 
-u16 ath12k_peer_ml_alloc(struct ath12k_hw *ah)
+int ath12k_peer_ml_alloc(struct ath12k_hw *ah, struct ath12k_dp *dp, u16 *peer_id)
 {
 	u16 ml_peer_id;
 
 	lockdep_assert_wiphy(ah->hw->wiphy);
 
+	/*
+	 * On devices that use globally unique peer IDs the peer ID is allocated
+	 * at host and is used as a common id to represent ML peer and its link peers
+	 * for MLO cases or just as the link peer id for non ML cases.
+	 */
+	if (dp->global_peer_id_supported) {
+		*peer_id = ATH12K_MLO_PEER_ID_INVALID;
+		return 0;
+	}
+
+	if (!ah->host_alloc_ml_id) {
+		/*
+		 * On devices where firmware assigns the ML peer ID, defer the
+		 * RCU table publish to the HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP
+		 * handler.
+		 */
+		*peer_id = ATH12K_MLO_PEER_ID_PENDING;
+		return 0;
+	}
+
 	for (ml_peer_id = 0; ml_peer_id < ATH12K_MAX_MLO_PEERS; ml_peer_id++) {
 		if (test_bit(ml_peer_id, ah->free_ml_peer_id_map))
 			continue;
@@ -341,10 +361,13 @@ u16 ath12k_peer_ml_alloc(struct ath12k_hw *ah)
 		break;
 	}
 
-	if (ml_peer_id == ATH12K_MAX_MLO_PEERS)
-		return ATH12K_MLO_PEER_ID_INVALID;
+	if (ml_peer_id == ATH12K_MAX_MLO_PEERS) {
+		*peer_id = ATH12K_MLO_PEER_ID_INVALID;
+		return -ENOMEM;
+	}
 
-	return ml_peer_id | ATH12K_PEER_ML_ID_VALID;
+	*peer_id = ml_peer_id | ATH12K_PEER_ML_ID_VALID;
+	return 0;
 }
 
 void ath12k_peer_ml_free(struct ath12k_hw *ah, struct ath12k_sta *ahsta)
diff --git a/drivers/net/wireless/ath/ath12k/peer.h b/drivers/net/wireless/ath/ath12k/peer.h
index 3f4ac17b9aa6..c08f1e4d800d 100644
--- a/drivers/net/wireless/ath/ath12k/peer.h
+++ b/drivers/net/wireless/ath/ath12k/peer.h
@@ -35,6 +35,6 @@ void ath12k_link_sta_rhash_delete(struct ath12k_base *ab, struct ath12k_link_sta
 int ath12k_link_sta_rhash_add(struct ath12k_base *ab, struct ath12k_link_sta *arsta);
 struct ath12k_link_sta *ath12k_link_sta_find_by_addr(struct ath12k_base *ab,
 						     const u8 *addr);
-u16 ath12k_peer_ml_alloc(struct ath12k_hw *ah);
+int ath12k_peer_ml_alloc(struct ath12k_hw *ah, struct ath12k_dp *dp, u16 *peer_id);
 void ath12k_peer_ml_free(struct ath12k_hw *ah, struct ath12k_sta *ahsta);
 #endif /* _PEER_H_ */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index b8b915884c7f..fbdcb5bf05ab 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -174,6 +174,7 @@ struct ath12k_dp *ath12k_wifi7_dp_device_alloc(struct ath12k_base *ab)
 	dp->hal = &ab->hal;
 
 	dp->ops = &ath12k_wifi7_dp_arch_ops;
+	dp->global_peer_id_supported = false;
 
 	return dp;
 }
-- 
2.34.1

