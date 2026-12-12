Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042931;
	b=beH1hfJjrACuwf0Qb/zR+l+FbplZabVXpqxk8otvsnPjOW+5jGuYYqHAJE2TFsiO/3XM
	 Q3BpVeeXtfrPSwbg/fsGbRWFmGuCZxddO9WCePvKuJlyJevHLa1idlAukIRAyZiAUryHp
	 17f5O9vd6d4gBA8GlNyX3wBrpEoJedU3l1gQ74dLnRgiSY5ACH5tlKgNZLCUpzcu/+XY/
	 DmYlarXG6Vb9Z9gdykYdFimQQdnKByqlMfO7mjEzZDJ+DVXGbtzgI+4ZuLi/c7wmEAPIV
	 xUhgVSRRpHe/7qXGkd+l1iXEyUTrCLMBykXxAb7X3oyM4mAwqwzLts4H7P/UsyU9loA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQMUmoR6aR8=;
	b=SK1ddLbzpDMYcZ05gMcZ1mv5N4mQtoRm5hfBiZVBkjpfI3rpNj52syvplNyoR5qpdBey
	 JjCCccauj81g4ik7Vt+ZCqAOVUQcHxLeXdU2ZlmsiMZ7b0dDMrakoskNUkrYv9y+mxy+d
	 Tv7o9xCj9l07Vh23Hw2bEDcohs/gb5uoZUe3ldrALcpUoDY6I1ekZ5loEZUONm3X0/hkc
	 4LHjmpIo3PWYRi1iyBpVCh9yXD1F9Cl/ia0RCj6p63qxg3B/UHnjrcNstCPT6F4sesiMq
	 wKLDsVQdVD3h8xZTBX70SjnLKeQVH0cmy0F/Yp9aDDkr1qwk17c7XvqKIVn9ts9QfLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJnAqDHO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOUW1vPB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C661606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 02:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C661606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJnAqDHO;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOUW1vPB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1STV5502710
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 02:35:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQM
	UmoR6aR8=; b=VJnAqDHOhiay2138SQUd8DYRwPFiumyE+yqLVJviWk5LJgOVMiv
	0y5266uuJqJ+OH/uybrWP9KIKIUTvyn1wP4A+asP3340Ex3D7qoQTJT1uOTozFwQ
	bwo9g/3sST+2GYWRCYsTgi+5AfP1ZkePktqXxotMP0QxwfzZZdmZK9AOeKI57mlh
	ipBAROaPGkFhaOXCQ0IYZ7tCP0tYizNJkAMZ+Yu+gCl0LCmlW/jCng7ZGo8CMiZJ
	IXDKl/XwCBFnjJTtgjpVXptfqE+l5np5fnrpIdNJR0reJaBVdQ1KdSCTGkdlnn7a
	WJKQ49jjg+WIAnZSACWGe+dDekSac7ZQTyg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp099k7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 02:35:30 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so9923245ad.3
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 18:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797042929; x=1797647729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQMUmoR6aR8=;
        b=UOUW1vPBS1VrCrJtw0Pi/zgWe8P7+V8bJWE62981tVf8sA9Ar+5nyCrypPMjR5Y3bG
         FV/xw5scvGYxQg6/H+Yq/ImSxImJSse3i3BJXQtZvoJ3ItMJWGKQJJQasTHwcaDpyky4
         UV11hAh/ohr2UIrpenmPXhmUZbqRMH7lZ3VhpKCgmPbsUvKhEg0ZgmL44vnwLw3K5iR3
         0KLZumhzu2baQB65kHgCZoDXf+RqcxVd0M/1i0RCR1ZNTQZHSf8vtJveR/7wwLYrZ6+E
         dc+5ExXTD5ISSVprBkLalm2XsBIJUKUs3FyY0N6OMVr1x/VBZexN+StD8GZ90015z9VQ
         B9XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042929; x=1797647729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQMUmoR6aR8=;
        b=deUzddXqgsOdJ0SsT9CFE+uH/b0EWIUDDgVzsWlbi8LQSi/+nNORVT3f8czyOgEgFZ
         zdNhH64G372axvqC6ixFkiZDvUDYWNvodzo/PDZ1kNGYkn12ye2LcdfNVnqDT41HcuV2
         oU9yAktWxT+aJFyqvDabY00WKD7hDtD5zafDio+MziOXmuTqbDqSoBK5t+sF0yDul3B0
         3xuJhwJdTV36odmrKVpXHE+XeSbk77268+iIWdwXK3fxb+bbd7SaYx4LWaGXc+l3JypP
         5nLwXaq2VZaj8767kakvQ5kkaIsxWLIuFTk8LaPImjchC7Fg622YbAtBAV9QlVeF/K3F
         3+lA==
X-Gm-Message-State: AB4q+uF772sXqtyRXgd1bt7FCb/mMrnoQtHXjjnSFn8RmAtVFnI7czth
	yVJ6bT8FBVWpQjprPB4dgXBU9RfjNJ1+wEjjimps9VM0KSxYL9aYOKgPBZPLJrVYyGOzjml3ViO
	ZbGH0yO0faIqRhRD5HoD8sKW+Va1pP5rpcHUF+DieSNqsNdCF+fUzY4DY9CqvTnaxuFTa/Qxu9W
	OJHg==
X-Gm-Gg: AZFdTZfp/2EZUYOqpSSt3JaSdzmuDEMQcsWjXwolKLbGhyBIYU6J69UYBEkGPcRWCTz
	yEMjyrcQm59B2YQudrM8OPMxOGSV9YtFY4zN+bghR8wG/LwZYsPGm8EgwtiDdDk2OreHh8A/4wx
	M7iKMSL89neD46jFpSeTrnNbTt1j2WL5XTfantfNZ5ZpytQtgtpcUJPj3EN0bQqGks2ceKCddbO
	r71HqYoSw9LrVqdNgv8YzesqzKUhdQjPcC5wDAEMu1LhJ+Zrotbf1CCmozNEMiZz7qWqqFbRyv0
	jq9qibptS/5vRlvkHTOrYxAUOY5rBF+JyZnt1OtCIWLvcY4k9xwfWpolyci628fsT71Ubc0xvyb
	ZyVPQGXw0i2N8919umMl5BMZ+KsV4tJOVse8vK+BwU7SQ6EP6T+5WMicOpM/4Z8Dmz+LdWgNz+U
	3jcWL1hmOXdYWf/MlB6aWGyEwE+54vdnWsZPj8jOqkCbM1UoyqlFGzyW/MnYlNzsK7lu8bP5t0o
	/kwTr5fjEwPel6Ug5FrKA==
X-Received: by 2002:a17:903:19c6:b0:2ed:630:40ad with SMTP id d9443c01a7336-2f49f519154mr4214375ad.19.1797042929378;
        Fri, 11 Dec 2026 18:35:29 -0800 (PST)
X-Received: by 2002:a17:903:19c6:b0:2ed:630:40ad with SMTP id d9443c01a7336-2f49f519154mr4214255ad.19.1797042928921;
        Fri, 11 Dec 2026 18:35:28 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b045esm29184345ad.69.2026.12.11.18.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:35:28 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw object from ath12k radio object
Date: Sat, 12 Dec 2026 08:05:21 +0530
Message-Id: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: j_RW2iam5RLZ9bnb3YswMVxwiCGmmX5Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAwOSBTYWx0ZWRfX2qe4cshUfnab
 uXB2HxpGQaXS1XuxS6GoEJV837oMbbSYBjimyhtYj9iFe0IJi7IDhVuDXB30AhjEURUAx09qp9+
 WNb+3m4adB/7AP0i+mgJWdLg0+SWuWFV/4PoHydP/qePvh7nw2w14M8PK5SxxuCNcMhPErE4obN
 WHDSK/sUohbydEeVpdhPTyTQgM+Pt0LIFTeH7rSeJhG3q0XCOIZl++zglcV0QBNknETYVXX7RxH
 WCh3RZUhr9RQjuTo9v9O7w1x+BqmgyUju8zXOXwWI4tg2kI2XZPPqyegCjUd60C3DOOuBwRG9OA
 yHSl0tg3MI859fkdkRJ2tEOFJ/hy3CYEfCagPMYkz0Xzg/TZlBjKSeop+q8zhYzPvtWKKVij0AA
 Q6Iy8PYn6MRjDtu0alMijjdxtVZ5o3FaMQxH6034BFpTgM6zb5ucGxsPxJg3jx4Tpi+HGl8Rqzv
 /LfmKEHFmhyrdN+00Zw==
X-Proofpoint-GUID: j_RW2iam5RLZ9bnb3YswMVxwiCGmmX5Z
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1cb2f2 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=gav-2vs4RsJB3SQ2oVgA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAwOSBTYWx0ZWRfXw46nmfpgAa00
 fWZFGLd8yLEtKTWeObkwSZg28OjvjhYHFEAuxO3nOfJisunChLGJ5W7aq70Sd/einmIoOH9xorM
 Utt9H/Mai45FaNUy2i0QhEZxQLypTVs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120009

Currently, the ieee80211_hw object (hw) is accessed through the ath12k
radio object (ar). Avoid this unnecessary access, as hw is already
available in this function.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c      | 23 +++++++++++-----------
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  4 ++--
 drivers/net/wireless/ath/ath12k/wmi.c      |  4 ++--
 3 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162a..5520079cba5d 100644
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
@@ -12037,7 +12038,7 @@ ath12k_mac_update_active_vif_chan(struct ath12k *ar,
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
index 561b76b5b6cc..0ca512964b37 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8043,7 +8043,7 @@ static void ath12k_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 		break;
 	}
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    ch_info_ev.freq, idx);
@@ -8126,7 +8126,7 @@ ath12k_pdev_bss_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 
 	ah = ath12k_ar_to_ah(ar);
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(bss_ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(bss_ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "bss chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    bss_ch_info_ev.freq, idx);

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.34.1

