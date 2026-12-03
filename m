Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272645;
	b=Fhb0yAa5fWB6Ajk3hFpxg7dCGrh6invWDUju7OE5SLZ1uM2wyzjTjRojITQx3mIRvOmY
	 /yNpl885YrhHSREWFLXYQMlchMDezn+tL5TCutqBOywvk+Sncngd4WctIpB4HXTewoRSN
	 RPmF/YNH2kwkR4dufBHj7nU/wHfo+1KELMjaxJU8/v21pz3RtM6+uDCMm6cewklaSBvV1
	 8MA6/ee3VPsc+EvGL+2M3fjz7rk75M8COcWoMqAVEJ4Uc7gBt3wdEG9l4oNs71HstmBhy
	 MlirDJN7wGCs9Q95CjQ3CtSGqLLwW5WjcCUFXghAm7fpigrIwx6YxZftv4XcNKnUW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9zM8QE529GTljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=;
	b=pYeKzkyfeROrnh0ZY6P/3Sx5+jlmkC4QTqUQxr4jI1sVa0lEp6MzajU92SBC64lEWELM
	 70sY5ck37DhKaWFSsj4YYkboe6tWwzUKGNGzhE1cLzxLAGSY6b9n1w0MK+eb48k0O8qnU
	 KbXHRb6+bFC3X5pBISpQQnMzVtIjvcjuGgjHDxHXEjYhmeBl6J+bLtCqsemlA3qW5wKJo
	 NFB7ykrIZu57wNNvrwQvj0F+VPDWbuegjvsH+1lVCPXOiH0NRl1SGDKOhvPsGOq6jJ6kG
	 M9yyf5EHTBpcf4uS05hVRX8GWb3+8oTUYsR8g5xiFEMKq2F33WpIs7sZX44gejxgYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmryQKEE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmf9Lg3j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4066606A333
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4066606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmryQKEE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmf9Lg3j
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3362AZ3563056
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9zM8QE529GT
	ljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=; b=TmryQKEEcq4tMMMdKtTqEPKU13d
	NeA0Pi/rRAzr2/FU3R00syNzjaSVHLsIlPacjRhFZ/qcs+l6f6BLtFy7bBjrRmao
	ChGER6x3mVlfLPUpMPBT1FEuygexC9kAibHTeM3Zr4nyTWhLfGl6ltKR5daRMmR7
	irjYzECYCqSbQ/XmoSCfQutQix3m4Y8NykBs+g+vYqK33Kqmeyjey5dykHiGCciQ
	I6sjI9EkwhcjaC+sQKfmz1gn6moJu7NF8i0JJbH+9n3C1xnigM08jlyRDM6M5eo3
	DuSMxjhEV7ij/mxOQolCEu4H5uYH/yzkJXMroxTCfBOCCK5jNH1TuYa82Wg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3skm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:24 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so4419890eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272643; x=1796877443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zM8QE529GTljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=;
        b=jmf9Lg3j2WqbZBe9dA5sCFSyTS5KEBjElMR4RLsA+2Pex0HunTHijar0c2G1dT4Mtw
         9kE/CMass67kYDy1QFEIB1iMKgcw2Q84eGfUEzwTvrcIYw2WkaZwwULPQQyPD7CnTLVd
         80qV7kjwm1Ll0PdCnAS+Ya6Nj4z1odv9fZ6AcyYFY7hvidi0i81s0z5v8BaVmlrdHZ1m
         0wBOgUg1LcKXmzxAkqYhmtsa52NHvuupbpSC30DLVDlu8whrFOCaO2ASd4AqEF5Chil5
         5wkUMuYgbPR6CR5ivc0dWZrL7TfVFtuCK7TqETZ6OmdrGEGwbOiD0LIm/zyJJgv6DD5x
         laGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272643; x=1796877443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9zM8QE529GTljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=;
        b=yMpojr7SQFrpgvTw1pR2LkOog6cS2/iY+XLCPo/TL9NneEH4wF1o0xF0VMr+rq3tlD
         OZdTOrWBuO8zkuiCBHDy0OElU7bCOU784BceGs3FLAewGinot06U3UTjtpnGM33KmAwY
         yenV355A6yxOyIUgQ/EX6a7zp3PdjbCyeCVi4I56K2GcUOHALKhr2yIHL49F7l7gjzR0
         WhSPTwFoEpqjVojW2ALbQxBtOEKCXQs/aZPrnD/Q80mzSaoY9VcZB5sHz753xGhHUBrN
         j8V3aAX185s4Wan3/l7+S8nQmZpXLAwIhptj8EyWaMYEpxPgCndnICEGdWfBKiDkd5wn
         WMxQ==
X-Gm-Message-State: APuU4Z/SbjRsLJ5Sz+mPCOb13nMFvQHEFdcOWlZy1Pb1odfCZMF1zsqa
	H9bVhr0hVV4lknRiaClRORGm01/BR10NqxdMB6ODmbmPoPuzRqRwQ37QFGdVrnGJCyIwTyuDF6j
	rlS+XLoA0vGaCWn0ZQO+tCJ9/SHY+BBW4agdrQsUzq8bc3VQG+TZLOIb6OpMpuOrpGITcsw==
X-Gm-Gg: AZFdTZdvuaehRNhDkj0XwN7fc0wVo2qWxVG29Edm+ipXFWATk4iIYgbt7FnpDOJk+7m
	KKsoSj/Ds7fFF9rItRI2SOtAenOsaDE+BBrEV51DADgkLqitT25ixLGUGbfjJ1AkCGgWhcJx2M8
	jKU/b/z0dxmUuRR6BZu3N+vp6Ht2yTXNHfKQsWAqYk7WIeY0QebFirBLjst23XSPyU5iCd6n0wz
	d+3gBiJsHYgzTxYsxauZjVzVwKfxCx/TaHH5PiptVXlDT5ZRMic0rFii36TsrS3kkNcP3Xbmrq4
	OnBX1g+yNPcoCNMJ7chJRWDsIqNzt0ubEXqFQLhlivX4YZ0x+Z6/EI8vm7YwDwJxkQmPH/41asY
	drt5jkQoEMp9PRO3KH1Vfz5/xv2Y3PNJfh1Q136stA0ACBy1F60B/n6YvzKvjnXbA8Uw7iUw0+P
	hCxwOzsBOCYbW8/DgqxJLp9WSt+yJWjBgm2mB4c3UdG/D+6C44tOC7XsRXGEsOf0pDZrs9WixGF
	CUA1Go=
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id 5a478bee46e88-386b5660d73mr34336803eec.16.1796272643360;
        Wed, 02 Dec 2026 20:37:23 -0800 (PST)
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id 5a478bee46e88-386b5660d73mr34336786eec.16.1796272642752;
        Wed, 02 Dec 2026 20:37:22 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:22 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 05/10] wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
Date: Thu,  3 Dec 2026 10:07:00 +0530
Message-Id: <20261203043705.2936613-6-sriram.ramachandran@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10f204 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=YA6X_OU7rsPsqiNx:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FLTPFA4NZUrSp4GuYgEA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXzXWEWPUoSVOr
 mzne3DO64DeA3PgT1KVrrSVskuLeRR+L/GdUTZJxOaNPEVnkRAx30aoXC7nJqGuqnsk7K7oYC5h
 tBZxRDYj+KqRl+uKdOTRIdu7S8ZhVaY=
X-Proofpoint-ORIG-GUID: ExtybDiGWVMghuSyEvC9SBzXakY2T2mP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX3i1pdxgVizyV
 4Zkfffz9I6zehw+i0tnIJutz/nmmjUuSTdmI5iy/Cp4DyIkSidHsUeYzDDmV7Wuypwr0LNvgkGe
 Ng/mBVrzMuoWsSJpGaQRrN5rV1CNjfkKXHZp/1Bj1RU3TkYuj9JaqhV25PUPXh7LnHRxqAmSGDX
 JwjOmzwHobEHDYkjLyxDWDtJTV0qLRSPBi5WZ0VlawaYnvgX01Gb6XKFn28dboaUGVVfJqLJ5Oe
 00CRIlvvRNJTWOhx87+wVUxff3j1NY10aB1kuKgkniHqGo3v8G2XInR09sMm6UDvbaVuppPKSi9
 q07PSzSMYLj4z8zH0idOt561MVLEyt8g4DUJz7IQyGkg5bpkTKUIZC4TUm3FqJtAkIjQXR1Kj3M
 fYqDQJphIr051k8EPc8B4hXx+241t5S9dZZK8mP+yji9NYH0QTeKFr0Yf/lCBYeKeMvyS/5qH5+
 sk5zz5Swaw4HOzI7jyA==
X-Proofpoint-GUID: ExtybDiGWVMghuSyEvC9SBzXakY2T2mP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

On devices with global_peer_id_supported enabled, the host allocates
peer_id and sta_id from local bitmaps before issuing WMI peer
create. Extend the WMI peer create command to carry these
host-allocated IDs so firmware can use them directly.

peer_id (sw_peer_id in firmware) is the sw peer identifier.
It covers all peer types including remote peers, self peers,
with additional bubble space to handle simultaneous
create/delete races.

sta_id (hw_peer_id in firmware) is the hardware station index
allocated exclusively for actual remote peers and its usage in
firmware.

Add sta_id to ath12k_dp_peer_create_params and ath12k_dp_peer.
Add peer_id and sta_id accessor helpers to retrieve the values
from the dp_peer table by address and sta object. These accessor
apis are planned to be used only in station association path where
a valid sta object is available.
Pass the allocated IDs into the WMI peer create command when
valid.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h        |  2 ++
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |  5 ++++
 drivers/net/wireless/ath/ath12k/dp_peer.c     | 30 +++++++++++++++++++
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  3 +-
 drivers/net/wireless/ath/ath12k/mac.c         | 19 ++++++++++--
 .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c         | 13 ++++++--
 drivers/net/wireless/ath/ath12k/wmi.h         |  7 +++++
 8 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index e1602236c3c1..796d78f84bb6 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -69,6 +69,8 @@
 #define ATH12K_INVALID_GROUP_ID  0xFF
 #define ATH12K_INVALID_DEVICE_ID 0xFF
 
+#define ATH12K_STA_ID_INVALID		0xFFFF
+
 #define ATH12K_INVALID_RSSI_FULL -1
 #define ATH12K_INVALID_RSSI_EMPTY -128
 
diff --git a/drivers/net/wireless/ath/ath12k/dp_cmn.h b/drivers/net/wireless/ath/ath12k/dp_cmn.h
index 317da91ea92a..8be1d92e1b65 100644
--- a/drivers/net/wireless/ath/ath12k/dp_cmn.h
+++ b/drivers/net/wireless/ath/ath12k/dp_cmn.h
@@ -83,6 +83,7 @@ struct ath12k_dp_peer_create_params {
 	struct ieee80211_sta *sta;
 	bool is_mlo;
 	u16 peer_id;
+	u16 sta_id;
 	bool ucast_ra_only;
 };
 
@@ -117,4 +118,8 @@ void
 ath12k_dp_link_peer_get_sta_rate_info_stats(struct ath12k_dp *dp, const u8 *addr,
 					    struct ath12k_dp_link_peer_rate_info *info);
 void ath12k_dp_link_peer_reset_rx_stats(struct ath12k_dp *dp, const u8 *addr);
+u16 ath12k_dp_peer_get_peer_id(struct ath12k_dp_hw *dp_hw,
+			       struct ieee80211_sta *sta);
+u16 ath12k_dp_peer_get_sta_id(struct ath12k_dp_hw *dp_hw,
+			      struct ieee80211_sta *sta);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index 79fc8416a59f..e945e4fc7b59 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -541,6 +541,36 @@ static void ath12k_dp_peer_free_logical_link_id(struct ath12k_dp *dp,
 	dp_peer->free_slot_map |= BIT(peer->drv_link_id);
 }
 
+u16 ath12k_dp_peer_get_peer_id(struct ath12k_dp_hw *dp_hw,
+			       struct ieee80211_sta *sta)
+{
+	u16 peer_id = ATH12K_MLO_PEER_ID_INVALID;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, sta->addr, sta);
+	if (dp_peer)
+		peer_id = dp_peer->peer_id;
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	return peer_id;
+}
+
+u16 ath12k_dp_peer_get_sta_id(struct ath12k_dp_hw *dp_hw,
+			      struct ieee80211_sta *sta)
+{
+	u16 sta_id = ATH12K_STA_ID_INVALID;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, sta->addr, sta);
+	if (dp_peer)
+		sta_id = dp_peer->sta_id;
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	return sta_id;
+}
+
 int ath12k_dp_link_peer_assign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
 			       u8 vdev_id, struct ieee80211_sta *sta, u8 *addr,
 			       u8 link_id, u32 hw_link_id)
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 3ef0d7f3465b..f43c3337aa37 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -134,7 +134,8 @@ struct ath12k_dp_peer {
 
 	u8 mcast_keyidx;
 	bool ucast_ra_only;
-	int peer_id;
+	u16 peer_id;
+	u16 sta_id;
 	struct ieee80211_sta *sta;
 
 	/*
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index d61dd251eeef..a2cdcfd485e9 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -3570,7 +3570,9 @@ static void ath12k_peer_assoc_h_mlo(struct ath12k_link_sta *arsta,
 	/*
 	 * Only chips that allocate the MLD peer ID on the host send a valid
 	 * ml_peer_id in WMI_PEER_ASSOC_CMDID. For chips where the firmware
-	 * picks the ID, leave peer_id_valid false to avoid unexpected issues.
+	 * picks the ID, leave peer_id_valid false to avoid unexpected issue.
+	 * On devices that use a single host-allocated peer ID, ml_peer_id is
+	 * not applicable and peer_id_valid is also left false.
 	 */
 	ml->peer_id_valid = ah->host_alloc_ml_id;
 	ml->logical_link_idx_valid = true;
@@ -7249,6 +7251,12 @@ static int ath12k_mac_station_add(struct ath12k *ar,
 	peer_param.peer_addr = arsta->addr;
 	peer_param.peer_type = WMI_PEER_TYPE_DEFAULT;
 	peer_param.ml_enabled = sta->mlo;
+	peer_param.peer_id = ATH12K_MLO_PEER_ID_INVALID;
+	peer_param.sta_id = ATH12K_STA_ID_INVALID;
+	if (ab->dp->global_peer_id_supported) {
+		peer_param.peer_id = ath12k_dp_peer_get_peer_id(&ar->ah->dp_hw, sta);
+		peer_param.sta_id = ath12k_dp_peer_get_sta_id(&ar->ah->dp_hw, sta);
+	}
 
 	ret = ath12k_peer_create(ar, arvif, sta, &peer_param);
 	if (ret) {
@@ -10495,13 +10503,16 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 	struct ath12k_wmi_vdev_create_arg vdev_arg = {};
 	struct ath12k_wmi_peer_create_arg peer_param = {};
 	struct ieee80211_bss_conf *link_conf = NULL;
+	struct ath12k_dp_peer_create_params params = {
+		.peer_id = ATH12K_MLO_PEER_ID_INVALID,
+		.sta_id = ATH12K_STA_ID_INVALID,
+	};
+	struct ath12k_dp_link_vif *dp_link_vif = NULL;
 	u32 param_id, param_value;
 	u16 nss;
 	int i;
 	int ret, vdev_id;
 	u8 link_id;
-	struct ath12k_dp_link_vif *dp_link_vif = NULL;
-	struct ath12k_dp_peer_create_params params = {};
 	bool dp_peer_created = false;
 
 	lockdep_assert_wiphy(hw->wiphy);
@@ -10608,6 +10619,8 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 		peer_param.vdev_id = arvif->vdev_id;
 		peer_param.peer_addr = arvif->bssid;
 		peer_param.peer_type = WMI_PEER_TYPE_DEFAULT;
+		peer_param.peer_id = params.peer_id;
+		peer_param.sta_id = params.sta_id;
 		ret = ath12k_peer_create(ar, arvif, NULL, &peer_param);
 		if (ret) {
 			ath12k_warn(ab, "failed to vdev %d create peer for AP: %d\n",
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
index 73034ae7d0cd..c2636e87b4c2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
@@ -40,6 +40,7 @@ int ath12k_wifi7_dp_peer_create(struct ath12k_hw *ah,
 	 * assigned at the time of link peer creation
 	 */
 	dp_peer->peer_id = params->is_mlo ? params->peer_id : ATH12K_DP_PEER_ID_INVALID;
+	dp_peer->sta_id = ATH12K_STA_ID_INVALID;
 	dp_peer->ucast_ra_only = params->ucast_ra_only;
 
 	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 76f93a4f14b1..b51137193e1d 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -1368,6 +1368,14 @@ int ath12k_wmi_send_peer_create_cmd(struct ath12k *ar,
 	cmd->peer_type = cpu_to_le32(arg->peer_type);
 	cmd->vdev_id = cpu_to_le32(arg->vdev_id);
 
+	if (arg->peer_id != ATH12K_MLO_PEER_ID_INVALID)
+		cmd->peer_id = cpu_to_le32(arg->peer_id);
+
+	if (arg->sta_id != ATH12K_STA_ID_INVALID) {
+		cmd->flags = cpu_to_le32(ATH12K_WMI_PEER_CREATE_FLAG_STA_ID_VALID);
+		cmd->sta_id = cpu_to_le32(arg->sta_id);
+	}
+
 	ptr = skb->data + sizeof(*cmd);
 	tlv = ptr;
 	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT,
@@ -1383,8 +1391,9 @@ int ath12k_wmi_send_peer_create_cmd(struct ath12k *ar,
 	ptr += sizeof(*ml_param);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_WMI,
-		   "WMI peer create vdev_id %d peer_addr %pM ml_flags 0x%x\n",
-		   arg->vdev_id, arg->peer_addr, ml_param->flags);
+		   "WMI peer create vdev_id %d peer_addr %pM ml_flags 0x%x peer_id %d sta_id %d\n",
+		   arg->vdev_id, arg->peer_addr, ml_param->flags,
+		   arg->peer_id, arg->sta_id);
 
 	ret = ath12k_wmi_cmd_send(wmi, skb, WMI_PEER_CREATE_CMDID);
 	if (ret) {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index ab39c33ef61a..513974b3b4eb 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -3197,6 +3197,8 @@ struct ath12k_wmi_peer_create_arg {
 	u32 peer_type;
 	u32 vdev_id;
 	bool ml_enabled;
+	u32 peer_id;
+	u32 sta_id;
 };
 
 struct wmi_peer_create_mlo_params {
@@ -3304,11 +3306,16 @@ enum wmi_peer_type {
 	WMI_PEER_TYPE_TDLS = 2,
 };
 
+#define ATH12K_WMI_PEER_CREATE_FLAG_STA_ID_VALID	BIT(0)
+
 struct wmi_peer_create_cmd {
 	__le32 tlv_header;
 	__le32 vdev_id;
 	struct ath12k_wmi_mac_addr_params peer_macaddr;
 	__le32 peer_type;
+	__le32 flags;
+	__le32 peer_id;
+	__le32 sta_id;
 } __packed;
 
 struct wmi_peer_delete_cmd {
-- 
2.34.1

