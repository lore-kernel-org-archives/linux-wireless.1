Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511415;
	b=c023tOaBRIzi6Zpwhkl7zYidSRpxjv5KljttwNoqsa8H4WL93SfH9cZR3yqWQ0pDyDkx
	 TFcyh2Jpm4uXFmdBi2KM2l50AvWG8u/b3Sobe/TF0T5G8i6EgQDZaWDimaHCk9P6ltnBN
	 9g8Bm8WLlw9x0lrY//PIf70kYh8753riiR98kZX539b1GHtuM/B5JDkyiVOBSDKuK75ju
	 7eZpTSUOE4xbHXgiiXRn1NiOpyckzBQ57CL1PFYhq/2V9cQGcY5Fw/eFRSffj7cjfJbhE
	 LtnpEWJEx0CKNsmyP5Gn0gkFprqnW4kEpKFfKeu1vNlx5LiLefC86rxAjPDJQtAvkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKog0xoiZdw=;
	b=VSA79botwvz1d0i/cJnoPFvSvLfARidtLQib1f+xDFTWd0HrtWMRiZS2DzBGYzeIpAeG
	 OuQkRxIGXqImJg36Q3g2rmOTGzXtpf+7urTgNfuFp+/nJ7xqysgSJc//IEMf8JhRdoayU
	 PKWUosdEHoxKnTLE1Qn4Xwrkin2YdeeBPzKBJFSMVheLLvYJv7AX28X3MZXn9fben9N7G
	 9kV4lTjmkCf6Lk0MT2n/+GsouLBTpVIxvw16YiwzHTttJHOaUTNzyEY9AQgr5slysyegX
	 yGMd9pdhAZwfEh5EXZolcPZyFjs5MoeZRVbBlY3j6zSwYixDi9JJ6h1uSZAGbCKbJYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Fzo/KLTK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PFxyrP46;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3697C606A696
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 12:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3697C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fzo/KLTK;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PFxyrP46
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQki23289896
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 12:43:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKo
	g0xoiZdw=; b=Fzo/KLTKI2X5pFjziyAQ4VrddeW6whu02uwHOO5l3GB+b+UOc3O
	cn1AwCj1tQjrfJCTW74Loy+qKBvXik12L+Cz/jt20KvorjWvcJMDaW1mgFRQZnre
	sm9MB71vEko2sbvta9dilf/PnujvpoY+NqjgJFfRicVvkYQO7Yv3cXdtezh2xQ+F
	/dNRg1u7m3K/My0Rkv+rvvJUUc1gQKk07A7AhTQHVYhk/uPCNFce63jNQHUrQ8+l
	PbvJVB0t7w5oU95bSsbfEK4ktAq4EXIQheo7C1FobD0Udq0MraHNCNM39lR7i+Io
	GjJxXwauzCtAQwDpG23dUpWT7CB+zY4CIIg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yh6u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 12:43:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so7995005ad.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 04:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797511413; x=1798116213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKog0xoiZdw=;
        b=PFxyrP46eG6J/H308mJCpxDX4e0mqlQNF0zJgSbb2T6cxocOl1BJOFtfsx0JH0Vd/R
         UMwhFFXFrZN6EDWU+KwulJ9qKkxUCpHWN7ljL0NDEmQ4miYS8/+b/SlKw6qOqYGgbTOS
         FezPatbf/z3Noq7WEHyXBf0MFzqzc8pnAcP28+7tM5IdDR2rrlTqMFMe8LxOp69Wnx49
         wG2nrUZDBCIoghUuh9v0HVJWENjC4kHhgFlJtpBHWENejEkhD7YpcnJ18ozKNsSbdOrn
         uSot7DK4PsXEvqlja2atzvLNAbZbS5qEcCqbsoXXzIEv7AvxGUmr6kSYZ9IeqHpeEQRQ
         E7vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511413; x=1798116213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKog0xoiZdw=;
        b=MNde/DPHh275fzVkjgif9bci0mQLHUmrg70h02z9CwWSPcqKNdLbrazYB5y2RQpWcs
         sUDAlTsUhqueXiqWI5i8X5I+9oxe2iM0aT6f4fMZAUrw2dK59xcOFr2JSb1EymI5xrKU
         n7+YtCwMC4wfNciYfN9ZL9DBeRLPpyU97Fuy12rl3yG0QuXwRg/ZqMONOF1aJ0YHCWx3
         WXFUgRkFdBJ6xZdpBJPrPbBdAFcpDKKCADR2ipnAvvkx0yi7yvtMxt5Jqzx+j2UZhB1j
         L9I8D9ScfGLqSYJQ9f2A16NPr+vdVYSw6kV7jMMKPPlqv+j+j2kvAa0xKPWQGr5BFmt5
         XfYw==
X-Gm-Message-State: AB4q+uFEOVN+K8V1QsUIUN4lvdMTtzOZei8DBxv1dRMhx1JPJWrsQAtH
	SnHJMgtOSLVp7nxGXx/gRLeClg0z6+BQcdR7tI+yQIZvJteJBFlivzYyCYdF3PKekJv/Z/s4ZsF
	b06oRwiR+O6iKeKsGk00b4aY0zrGlJjzrJSh8ohqGYadxLPhypycQdX1OFm1L2hCFWRnqUQ==
X-Gm-Gg: AZFdTZdk0OOIHOjcRPx99G/D7AwZxCbX32oboxQ8sdk7K7RDXx9yb/1a4OrP4gJ02R0
	4KwUZ54wP4eiqS0g9syS3CebBeMsWKxHCtOFutiRWsWod60l5AOpNrQCMJxN9V8u0eSpZoUCToa
	/UU3eNxLwhp6vuINPM2qhLp9Vf6D4PAM2tpYJeD9pHfZNt0p2iYYHsAw0UrmwngR03f/zON0JsV
	cfNqnDf4aBxVFyZFR+tPfm0snVwkUcjJX/v4l1ZSGRtJGRhN9DZWBnThrE/FSXT7kd6L851ijji
	zZDF6q35/rQH9gmueF4OfpZbhDksOjLn0O3XOjYagBEXze5kSW3dDvcTcKsX8ogg1qAKy2EWWy0
	X4As771qJl2qfsbqSFoiu9eKyEJyDsD5+t9PYJ9qCf6VfB6XH2ZSAHG9E3VvgFdqdcqVmiPnOp0
	nRHT7z4UWIzUYdxoJdBANFZEMHYFCV93e64OcmWZf9mSgQ+RlDyi8mXfSCVrbZC0eNboVjZ1u9+
	tF0670MGGX/AP8RcYxw
X-Received: by 2002:a17:903:41d2:b0:2f4:b3:453b with SMTP id d9443c01a7336-2f53b491247mr26220745ad.36.1797511413390;
        Thu, 17 Dec 2026 04:43:33 -0800 (PST)
X-Received: by 2002:a17:903:41d2:b0:2f4:b3:453b with SMTP id d9443c01a7336-2f53b491247mr26220545ad.36.1797511412881;
        Thu, 17 Dec 2026 04:43:32 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509207c24sm73685975ad.0.2026.12.17.04.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:43:32 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Subject: [PATCH ath-next v2] wifi: ath12k: Avoid unnecessary reference of hw object from ath12k radio object
Date: Thu, 17 Dec 2026 18:13:26 +0530
Message-Id: <20261217124326.4151346-1-karthikeyan.periyasamy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23d8f6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=gav-2vs4RsJB3SQ2oVgA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX6j5clEazSEyj
 BkwEBs04n5BP4x7IJ5lAWq4f7+DS+B3EC5T9wC4wk9vhHpgsHmp9AXCyJGncPDgHcvCJEF4FQ1C
 aZu22skuUcDdDwVCZoW/zl+hlvJR+gY=
X-Proofpoint-ORIG-GUID: TbeA-ok4WgypySRyC19PApmLD5DdiFeu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX9iH5pxq36GVW
 BzE/i7vSsGNBtcSvctUk+4I9BBlSoLbBujBoCdTUffuamCFmImdQhDAoRp95igjauMuAKar+sf/
 NYFVAVFhrRpbfIN8HPscNLt6q0keabA0HVQ8QgMtm8HV69NhnB5qvMqHw/15t8E/e1tYunoLp0G
 I6cpxpgEYyy/BgEPW7b7G8hIu8by41GcB62b4qHHe6C/2+RqNb3WUjbhO4BMFM3AVQSddMqV2/3
 ifKak6+kLVoB9gei3tnBLcFHSIbycOd0eTypBgRUyf5zy+rllPNoE6nK/oSP0pL+k8zYtIo+niM
 J+ZMz/6ZdrpJUwTY1RszhWytBvM5waPd01iybMz/uB4Pm8o6EDgqA131XKn35wIRmC/pY1dNLYF
 /gWuugUSCtwSgKB/A56eMOjLQxgUbPi1FSsTDECX+E1qfv7wUL1cJPkIxz9aqlWvrIGCU0c2A+L
 P6dKbYMnU2F5tEu6h8A==
X-Proofpoint-GUID: TbeA-ok4WgypySRyC19PApmLD5DdiFeu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170050

Currently, the ieee80211_hw object (hw) is accessed through the ath12k
radio object (ar). Use the hw pointer already available in some functions
or access it directly through the ath12k hardware object (ah).

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 v2:
  - Updated the commit message

 drivers/net/wireless/ath/ath12k/mac.c      | 23 +++++++++++-----------
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  4 ++--
 drivers/net/wireless/ath/ath12k/wmi.c      |  4 ++--
 3 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d..6585878b9514 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1189,18 +1189,19 @@ static int ath12k_mac_set_kickout(struct ath12k_link_vif *arvif)
 
 void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
 {
+	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
 	struct ath12k_dp_link_peer *peer, *tmp;
 	struct ath12k_base *ab = ar->ab;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct ath12k_link_vif *arvif, *tmp_vif;
-	struct ath12k_dp_hw *dp_hw = &ar->ah->dp_hw;
+	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
 	struct ath12k_dp_peer *dp_peer = NULL;
 	u16 peerid_index;
 	struct list_head peers;
 
 	INIT_LIST_HEAD(&peers);
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	spin_lock_bh(&dp->dp_lock);
 	list_for_each_entry_safe(peer, tmp, &dp->peers, list) {
@@ -4416,10 +4417,10 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 	struct ath12k *ar = arvif->ar;
 	int ret;
 
-	lockdep_assert_wiphy(ah->hw->wiphy);
+	lockdep_assert_wiphy(hw->wiphy);
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
-	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &arvif->bcn_tx_work);
+	wiphy_work_cancel(hw->wiphy, &arvif->bcn_tx_work);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac remove link interface (vdev %d link id %d)",
 		   arvif->vdev_id, arvif->link_id);
@@ -5414,7 +5415,7 @@ void __ath12k_mac_scan_finish(struct ath12k *ar)
 	case ATH12K_SCAN_STARTING:
 		cancel_delayed_work(&ar->scan.timeout);
 		complete_all(&ar->scan.completed);
-		wiphy_work_queue(ar->ah->hw->wiphy, &ar->scan.vdev_clean_wk);
+		wiphy_work_queue(hw->wiphy, &ar->scan.vdev_clean_wk);
 		break;
 	}
 }
@@ -5946,7 +5947,7 @@ static int ath12k_mac_initiate_hw_scan(struct ieee80211_hw *hw,
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac scan started");
 
 	/* Add a margin to account for event/command processing */
-	ieee80211_queue_delayed_work(ath12k_ar_to_hw(ar), &ar->scan.timeout,
+	ieee80211_queue_delayed_work(hw, &ar->scan.timeout,
 				     msecs_to_jiffies(arg->max_scan_time +
 						      ATH12K_MAC_SCAN_TIMEOUT_MSECS));
 
@@ -9307,7 +9308,7 @@ static int __ath12k_set_antenna(struct ath12k *ar, u32 tx_ant, u32 rx_ant)
 	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
 	int ret;
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	if (ath12k_check_chain_mask(ar, tx_ant, true))
 		return -EINVAL;
@@ -9948,7 +9949,7 @@ static int ath12k_mac_start(struct ath12k *ar)
 	int ret;
 
 	lockdep_assert_held(&ah->hw_mutex);
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	dp_params = &ab->profile_param->dp_params;
 
@@ -10210,7 +10211,7 @@ static void ath12k_mac_stop(struct ath12k *ar)
 	int ret;
 
 	lockdep_assert_held(&ah->hw_mutex);
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	ret = ath12k_mac_config_mon_status_default(ar, false);
 	if (ret && (ret != -EOPNOTSUPP))
@@ -10220,7 +10221,7 @@ static void ath12k_mac_stop(struct ath12k *ar)
 	clear_bit(ATH12K_FLAG_CAC_RUNNING, &ar->dev_flags);
 
 	cancel_delayed_work_sync(&ar->scan.timeout);
-	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &ar->scan.vdev_clean_wk);
+	wiphy_work_cancel(ah->hw->wiphy, &ar->scan.vdev_clean_wk);
 	cancel_work_sync(&ar->regd_channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ar->ab->rfkill_work);
@@ -12038,7 +12039,7 @@ ath12k_mac_update_active_vif_chan(struct ath12k *ar,
 	struct ath12k_mac_change_chanctx_arg arg = { .ctx = ctx, .ar = ar };
 	struct ieee80211_hw *hw = ath12k_ar_to_hw(ar);
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(hw->wiphy);
 
 	ieee80211_iterate_active_interfaces_atomic(hw,
 						   IEEE80211_IFACE_ITER_NORMAL,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 05cdb8e88827..fd8f35780b4a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -1218,7 +1218,7 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 		ret = ath12k_wifi7_dp_tx(dp_pdev, arvif, arsta, skb, false, 0, is_mcast);
 		if (unlikely(ret)) {
 			ath12k_warn(ar->ab, "failed to transmit frame %d\n", ret);
-			ieee80211_free_txskb(ar->ah->hw, skb);
+			ieee80211_free_txskb(hw, skb);
 			return;
 		}
 	} else {
@@ -1345,7 +1345,7 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 				dev_kfree_skb_any(msdu_copied);
 			}
 		}
-		ieee80211_free_txskb(ar->ah->hw, skb);
+		ieee80211_free_txskb(hw, skb);
 	}
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index d082d043837f..fbccf0525ef1 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8058,7 +8058,7 @@ static void ath12k_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 		break;
 	}
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    ch_info_ev.freq, idx);
@@ -8141,7 +8141,7 @@ ath12k_pdev_bss_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 
 	ah = ath12k_ar_to_ah(ar);
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(bss_ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(bss_ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "bss chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    bss_ch_info_ev.freq, idx);

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.34.1

