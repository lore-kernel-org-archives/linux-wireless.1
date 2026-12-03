Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272643;
	b=nWUKdQB5+vfM/nGKsc8Yl4M3sV0Gud0143F5i/R+hnNi3kWVSbjKl4kMk2BGLh+9YJ89
	 /jZAeYIsYQwoFaFa3MDqgmGYXz3BD7i77GZmfaIvcELueLlHIF5H2bk41h1TxZWq9aS1v
	 xy0JtZ8m3JvLE+GRv4NH1CBQNXBRjzLeC5PaKTNP41wClT1xVclpElZHZjGOi0x7OrETV
	 75FfSxefyHgetzRs4iuHV//AhAl85fkFNNMX7g6Tsl3idllway8PpNneiFbqV4o4H3OGh
	 SNW9rn9ZjzQhPsypOXi/9c62nYexolv6sDemsvdkxV6JURlhIAdTPxGyCAii+A9PEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B/HxcDU1yUcfACo1O46IG7wxpj0Xwui/RkgYQUFtljo=;
	b=wP8xtcqpnGN7hz7X6iNAV607+5IeUV2wIaBNDE3P3UikWnrDYEMvnFoRbFDefFW6UT3l
	 ORyKjkB/2iMCN8MmFkEG5rn5cwVSEwMnFdo02TEhrdbdmXqAUncRchdvbkcK5DuvWEY9V
	 /8fqRX8u+ZFrzV0Fo1n1c5LI58DHp/4sb9ySf86UodcxJSN1nmX/Wv3q4mvCfme2rD+ze
	 +rU3QgEwqq4FXXPGdUdzAE+FOBHSGaRJRIlOTh0i6FYNChRbgDCU/H13wpOYuHRL03eGf
	 Pq34EEqhnvBx01u7EFKi8cb8OOKqtcS6QkjsvBAiynyn/5uFwmMicRtclJUp6tXKpsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWcJrQw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJQYEo1w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A3E606A333
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A3E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWcJrQw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJQYEo1w
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3366QI893973
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B/HxcDU1yUc
	fACo1O46IG7wxpj0Xwui/RkgYQUFtljo=; b=DWcJrQw7s3qf3aQXDIMNKaOlkv0
	zzC4tANVmCvnMtHidapBndbsyubUAH8xYFQoBfamunoqZ5f6xWWlJeT7XmghW2nU
	Wtbc4ZFG1HN22QaAiQ7zR6oEvdcz1ABEOtnb02m7lrPncRszDF8ZmpsNiEgyXYQx
	rM7a9iyR3b7S3sEFVG2d8kYsbmC5WHbxhqFAe8x7ug8ZcpuQHv/5eIotwXvy+i+X
	/z0rcQpCB9r657wGmnGq6+q9sykymsn+SF4g2diKVC1ZJYApFkh7xq4WpMlARxWy
	mWr/cvAi/pzuPco2VeEnTc2PtkXvAzw3Qj9HjA4xx3JiCQMtyWAQDfnwAqw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ekbrd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so423662eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272641; x=1796877441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B/HxcDU1yUcfACo1O46IG7wxpj0Xwui/RkgYQUFtljo=;
        b=OJQYEo1wLcFDB3i70YivxcnN2aO06VD272kzEi5xLwT0rysmS1+xCBJ+LwfS/tOYHy
         W1SDg6ji16uRh+Vm6tZnBoOsWp0Ukj43x+Cw88ZTD2zFV5MQ8Al32cnXwYaKIUhSWA4X
         VdO8L7Zr8j6H4Ifkr3fDn0n7YluEKWPxiUmYwaI4X9v/+qfkv7zDN1GW+gVNdZ5nYSps
         G/tHb3EOY5iNzHIkpzwqjNKIuvqSAXI2nD1Zz1xGbhVIGGnBYDQis4UDRJmSjn36ZDLn
         PjwB1kjhXD6B9FgHON0R/dAlOjzd+uJYO28X0JyXYQvlOHeK6T4BwOTDH+oiZuNM7sMa
         0qzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272641; x=1796877441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B/HxcDU1yUcfACo1O46IG7wxpj0Xwui/RkgYQUFtljo=;
        b=nDNUo0HFqopiyV8ddM3pYXEZA+sTq+2g5rGOWoheJkVGEoeEHoICUHZuIUOqw3A4u8
         XiWnKcKQ8xMBY3+UJSqeA2/kBB86r+td6+3kV9ThHmrT9jYhcYpJxTX5Ano0VRKuT0En
         KDxMF3Uf9jiJmsWd1l1SueAWiCdwjr5jknITLgzOzBMZ7AKjZ1/mVCdxgAYfoDYhQ+Li
         deRv2o39Hdbt4MiVYKdMVHvfkPN+TR7/ZNV0S0yrUZe8MERz3Ueg+XhVbNHeJzekkSD2
         zVICGIkbZc2JqT5arKMHgT85oOZA0Prh+V+EZ7Dcv8pTQUrEmpfYxD56HCBX8OhqS8h4
         cGKg==
X-Gm-Message-State: APuU4Z9txH0q+PeQUEH4IUgcZcj6NAucHtxa1UWHby7fuIuvVLKwYHMg
	uKWPPpYKn3l6Ur7SqYRw1U9VLyuaIejfEwULUOnHjqqlhJpq1dJ4DRewAue/upiQE+BIGQSSmyU
	XE7TMFXxZfOZdC6bJPUredbicM1p1/DP/J2o8hvPo0VjqxWSbuWY4qjhybqFVCP37TiZWmgH4py
	+LVA==
X-Gm-Gg: AZFdTZdPORuxXVdqpLywyLPlQBw3NGNy7eHxkOrIyXOI/vwXipJ4ATOmlXNNCBG917B
	n91yOiuNbrt/cQVyJatWogERMm+XVYtmyyt/4m3st+E1egoS0TNmP+zmPAyqbr10rPXIQWmw8EV
	ZQ/MqUHZ0zDMOoh26xqDD/8OjI02bPC9PBZ/RV4KG29zOBX+en5yoErqlS+Adrm7SNrfBYZY4nl
	91bO1KjmAo5zO1HHR7l80zUH5HCO+I6JlH7BGuZk9She4NsWualbRs4mMljbFqAGkY1fYKq+9rB
	ZvYOYAm6lTvLPAwnzANW18zTu3Tka9CIo7Tbb9N9BGX22Qhpc/2uBKcUYq3czVmWXj2EupUkCKa
	fcAP3LodaWY7O/uuUJT4roWAweYREOlfJslViBroKosJJdOh8Kia1yy07tKprp72KbAiIEGQlGk
	k70VB84Y+P5QFrxBUhSF/RZYNyP9mHB50EseOiWXov1not51EDvqF5aSaepwcRpJYarGjqo7V+n
	nqittY=
X-Received: by 2002:a05:7300:8812:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38742cf7d31mr936305eec.7.1796272640793;
        Wed, 02 Dec 2026 20:37:20 -0800 (PST)
X-Received: by 2002:a05:7300:8812:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38742cf7d31mr936284eec.7.1796272640179;
        Wed, 02 Dec 2026 20:37:20 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:19 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 04/10] wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
Date: Thu,  3 Dec 2026 10:06:59 +0530
Message-Id: <20261203043705.2936613-5-sriram.ramachandran@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX7x8EsCkL0wBB
 WBhZkkYghH4byGh0kEFQTLg/xeIMQeHvG+qT3m+soz1wM3JvaySWba9WqLd3phCvCg+NbZeXowq
 CZdafJSMd8UPUDjOZzFdqF+pyRS2MT4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX1vqljXBOSR0z
 mARKn72qFGvryzQInSANBC4f6b7YMPapPltCxDTgxQQfH7TG4BPNdw+C1ad4gV8vC5YmT9ZJpHG
 InjuJ/nyXo0X76mU28utqdOPv8hkZYvdX0y3eIuPNlHHcuAYnn90D0DOu0aTWjtQLSX4xMjjekH
 CKvGYJt9JzCikXkw5Ux7yBotxnlei1IigArjVtLbhetA9HOCO0GoU1EMh6UdaNp9soE/73UkBVb
 eJkDU6Vi5XMcuz6t0+TPDjtkANofBfaZct8UvlbOXfgYLYqdb9lH4K6+7G5n7CTdMINpCpQFwps
 kyLjrc54ongJQrh2HKEueoTI1SL1wgX2sUgpItzWK4V1ySjUcWxHAxaINSFRMI44804XqkV5Om+
 wL1m4s59qopx6isDxFIEdUhIvRglhqdkOxqwinzK0mCIvRCvxcYNmoCQuNqzEIyQxgapHSGzB4f
 KIHQElsOTEUejxdt8Yw==
X-Proofpoint-GUID: P_xrptJnNV-Xn6IJlhISHuKkKTtkFZO4
X-Proofpoint-ORIG-GUID: P_xrptJnNV-Xn6IJlhISHuKkKTtkFZO4
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b10f201 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=MLhnoK1rgViGvFeMoKUA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1011 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030018

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

Using ATH12K_MLO_PEER_ID_INVALID as a sentinel to check whether a
station is MLO is fragile since ml_peer_id can remain unset on
Wi-Fi 8 devices as it uses a global peer id mechanism and hence
ATH12K_MLO_PEER_ID_INVALID check becomes unreliable to check if
ahsta is a ML peer or not.

Introduce an explicit ml_ready flag in ath12k_sta and set it once
ml_peer_id has been initialized. On chips that use host_alloc_ml_id,
ml_peer_id holds the host-allocated ID; on chips where firmware assigns
the ML peer ID, ml_peer_id is set to ATH12K_MLO_PEER_ID_PENDING and
on Wi-Fi 8 devices that use a global peer ID, ml_peer_id is set to
ATH12K_MLO_PEER_ID_INVALID as no ML peer ID allocation is needed.
Replace the ml_peer_id invalid sentinel checks with this flag.

Also, since the Wi-Fi 8 firmware doesn't support peer map events for link peer
id allocation and expect to use this global peer id allocated at host,
the dp peer uses this common peer id, leaving the link peer id to be
unused/invalid. Hence, add a common guard for RCU table updates in
dp_link_peer_assign/unassign with an ATH12K_MLO_PEER_ID_INVALID check.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h    |  1 +
 drivers/net/wireless/ath/ath12k/dp_peer.c | 23 ++++++++++-------------
 drivers/net/wireless/ath/ath12k/mac.c     | 17 +++++++++--------
 drivers/net/wireless/ath/ath12k/peer.c    |  1 +
 4 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index ffe686f95864..e1602236c3c1 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -535,6 +535,7 @@ struct ath12k_sta {
 	u16 links_map;
 	u8 assoc_link_id;
 	u16 ml_peer_id;
+	bool ml_ready;
 	u16 free_logical_link_idx_map;
 
 	enum ieee80211_sta_state state;
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index 7e45aef396a2..79fc8416a59f 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -570,13 +570,6 @@ int ath12k_dp_link_peer_assign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
 		goto err_dp_peer;
 	}
 
-	/*
-	 * Set peer_id in dp_peer for non-mlo client, peer_id for mlo client is
-	 * set during dp_peer create
-	 */
-	if (!dp_peer->is_mlo)
-		dp_peer->peer_id = peer->peer_id;
-
 	peer->dp_peer = dp_peer;
 
 	/*
@@ -590,12 +583,15 @@ int ath12k_dp_link_peer_assign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
 		dp_peer->link_id_map[peer->drv_link_id] = link_id;
 	}
 
-	peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
+	if (peer->peer_id != ATH12K_MLO_PEER_ID_INVALID) {
+		if (!dp_peer->is_mlo)
+			dp_peer->peer_id = peer->peer_id;
+		peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
+		rcu_assign_pointer(dp_hw->dp_peers[peerid_index], dp_peer);
+	}
 
 	rcu_assign_pointer(dp_peer->link_peers[peer->link_id], peer);
 
-	rcu_assign_pointer(dp_hw->dp_peers[peerid_index], dp_peer);
-
 	spin_unlock_bh(&dp_hw->peer_lock);
 
 	if (dp->hw_params->support_hw_link_id) {
@@ -658,11 +654,12 @@ void ath12k_dp_link_peer_unassign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_
 
 	ath12k_dp_peer_free_logical_link_id(dp, peer);
 
-	peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
-
 	rcu_assign_pointer(dp_peer->link_peers[peer->link_id], NULL);
 
-	rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+	if (peer->peer_id != ATH12K_MLO_PEER_ID_INVALID) {
+		peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
+		rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+	}
 
 	spin_unlock_bh(&dp_hw->peer_lock);
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index f494684d7eaf..d61dd251eeef 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1241,9 +1241,13 @@ void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
 		spin_lock_bh(&dp_hw->peer_lock);
 		dp_peer = peer->dp_peer;
 		if (dp_peer) {
-			peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
 			rcu_assign_pointer(dp_peer->link_peers[peer->link_id], NULL);
-			rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+			if (peer->peer_id != ATH12K_MLO_PEER_ID_INVALID) {
+				peerid_index =
+					ath12k_dp_peer_get_peerid_index(dp,
+									peer->peer_id);
+				rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+			}
 		}
 		spin_unlock_bh(&dp_hw->peer_lock);
 
@@ -3555,11 +3559,7 @@ static void ath12k_peer_assoc_h_mlo(struct ath12k_link_sta *arsta,
 	u8 link_id;
 	int i;
 
-	if (!sta->mlo)
-		return;
-
-	if (ah->host_alloc_ml_id &&
-	    ahsta->ml_peer_id == ATH12K_MLO_PEER_ID_INVALID)
+	if (!sta->mlo || !ahsta->ml_ready)
 		return;
 
 	ml->enabled = true;
@@ -7869,6 +7869,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			}
 
 			ahsta->ml_peer_id = dp_params.peer_id;
+			ahsta->ml_ready = true;
 			dp_params.is_mlo = true;
 		}
 
@@ -8262,7 +8263,7 @@ int ath12k_mac_op_change_sta_links(struct ieee80211_hw *hw,
 	if (new_links < old_links)
 		return 0;
 
-	if (ahsta->ml_peer_id == ATH12K_MLO_PEER_ID_INVALID) {
+	if (!ahsta->ml_ready) {
 		ath12k_hw_warn(ah, "unable to add link for ml sta %pM", sta->addr);
 		return -EINVAL;
 	}
diff --git a/drivers/net/wireless/ath/ath12k/peer.c b/drivers/net/wireless/ath/ath12k/peer.c
index 982c62a208a3..b11a7c38def6 100644
--- a/drivers/net/wireless/ath/ath12k/peer.c
+++ b/drivers/net/wireless/ath/ath12k/peer.c
@@ -411,6 +411,7 @@ void ath12k_peer_ml_free(struct ath12k_hw *ah, struct ath12k_sta *ahsta)
 		clear_bit(ahsta->ml_peer_id & ~ATH12K_PEER_ML_ID_VALID,
 			  ah->free_ml_peer_id_map);
 	ahsta->ml_peer_id = ATH12K_MLO_PEER_ID_INVALID;
+	ahsta->ml_ready = false;
 }
 
 int ath12k_peer_mlo_link_peers_delete(struct ath12k_vif *ahvif, struct ath12k_sta *ahsta)
-- 
2.34.1

