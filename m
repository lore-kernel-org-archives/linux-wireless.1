Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045602;
	b=gSceGjQz7sIAbOgc7z9u+1BvD+PJSxvLzPplnPANEXNulfcsWlUaNIEflsB8l1Kq/Ukd
	 3PQBt877iOH23VBi0wd02++IL/D5nf8l42YpYNLElXzpuH5lMJZI+nEPsaYqGC/jDFBiU
	 YMjZE0fjc9q6COnkh/vVrToa1sfExxCJKIpkBZ1TsUTwIU1hh9RzbK2PJNom0R8FxV7aR
	 64C9djZ1gC5gAt1SW+Dvf+5uynyjvenYocZ4bPdj87RIlrEx4YXLEKY9ElgicW2RrPgQm
	 V5DuSffMd3X4MBrhsVshCdLy+UyYrsChjv6Xn+3NMWC6vxwh+Zi3qr7nneLyQ4uk7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zXU3NcAu2Q=;
	b=LZq2ftMEjgzeLTMwjitW1I0qs8Ok0KGpN6ynHBlXb5NhfUorZVNdzKOCkgm1/Rv7r3Xv
	 9fd2F6DXEIXlLK7sGHQH9v7cqC3x8VY+xLd/5ORNj3D1OLulyAz+PeShFedcKjCy06kuh
	 TfmRi5blaSlBbqCNPVRc8xHNL+Udp+4RvYEPxXMVsroikYLjs4wR/b2kNk1PsClEH9J7q
	 fsFC0v1eBKl6LoJts2tULHeUKpsYIBv8vfpRww+186PAk+yZlViIrpDb5Q+PHly00kN0J
	 85NKCnrMKaZ2OH+rU55DT/gGjUdakT8apQ/7+hBrlWY68WyOxi88b3MPBINV8w0sMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUnYuEK4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gaz35cpc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF05D606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 03:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF05D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUnYuEK4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gaz35cpc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1SQIt163463
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 03:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zX
	U3NcAu2Q=; b=OUnYuEK4lflv77RInwfKPC45tn89BCOf4RbUK1AQeGrXvLCOULC
	DQDQdxAnzrWUZuUXVQ6H1TdvGGip6+QdDlcgn/IobPPCVlAhW13c/HOnwSjfBcqf
	CwkW6KmqWB+sWD1nbx68K5GgNaKq1CwtkVkW9UQPz+hMPymwfC09AR7Hg40nnIGU
	Wxhj5bCfchRMhLPlGPs7R4pdodN0Ek9TVs9uJ/nO7zzYc29/3MdyTSSl7ssTYQ72
	Hw6C/kK5X3S/MCLC7Iay1FOVtlGZBcNI6cVokQDlc1bzbbMcolRLaduFV5/pfMdg
	ISBUcOQxVi0ToSfji2SAN6PeiSYg+P0N9FA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgnp4ssgx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 03:20:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387568f8f14so1600752eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 19:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797045600; x=1797650400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zXU3NcAu2Q=;
        b=gaz35cpcPzWRQeoS1eGn0bx7k55oZ2KFjimizS6OOMGSjOBbvevfI1SMyXT9ocICQy
         mV4tEzPfFf/tbrqj3JwJYftAtbfQDj1pW3Q9JkPnH99X7shEnEE1Xaj7yxE7fT1PwCaR
         iTk7QdCgCwBFS7ymKkYgIdKxpRHCQAq64T0d3k7+N8c9bUWlZSWEj3yY2/kT3k9LpGV7
         D+p3q+gxof+Kj7NFLmbz9TjEZwkjlUkcZUcVfmBEQRJQY3kCnPJyFCzsrawmGLP0C8dI
         /RUjQ1GHh2Y5GZfujZrhli90KUWth6v7fyoN+EJbZK6MBQ1QS0WsVX2VFtlj/A6Fm531
         H9TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045600; x=1797650400;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zXU3NcAu2Q=;
        b=2Fz7XZOmd71zMeF2ENPqj30zkFdvqBq84hKGssvpXv7mhzrXlCzYY1jZ8xA6aIfZgT
         I7kS02cpxQzNBF895ixgosYmT5NZjszaKhVPkrjg9HzstgBZvTrh2i5jsAwUA2AxvLJN
         u4RoeKojNiieK8Iwp9+hfKktcqJ0Xdw409sRF2ZRgMsWXyEOHznQvtvDhOTj5P22UkGy
         VdnwcSLRKzcjzEY++wwyyoCm++m5hrrSanSlTVm2vPorK65moxY96Wz/q/5vNd0FfTW7
         lRR2EWlXxWCvicVCkRWli9vCtFlojRVSfqdM2hm4vsaHr6vjikn3XGE9wi7VR3KBbWb4
         xNtw==
X-Gm-Message-State: AB4q+uFez7GETpzozxd/5v4cVkK28MLjwPvvVmTZooh0WT9fpN/wkSDq
	9Nry0g4rjuBWSCW0UJJV9elA2sVBRQRa9jq8jeuRPqEXKnMPU/40X89gzNL1+wvc7s65F3duZC4
	WUW4DSULNiSyE/g5OGaTbFwy78wFPEn6QbCv8W9JlCSwgp8JfLV0V7qCDdB6YUqjVnC055iliQz
	8OnQ==
X-Gm-Gg: AZFdTZfWeleIQwO3FC+tj0CwRABLPSX18T3yIP4NLZhg032fioG7gqOJSZldZRQ8an/
	Mwh6RG5mYGHS8m0XwPDG+i1xVAIR6Stlk5B5lz0BvPbXmJnP045pZ9Q5Pryu6ILFbApaioRsumN
	Wfpzcf2my8+kHHXKCBLkHmyL3OGiJdDZur3fa315jXNwmjBhbBTf5j9TzMpnTuGbuBrUA82gHyD
	rDHaGf9jVV0YDRwZWxCAwYl0EjulmtgjGFGdCUJKnAGw1mYmilZ3EhawP7dV6ntE8pCyb2nO9cw
	IxCe8GYKvrJR/2jaJN/8fnosXMvuqbvKUwJ/StqUzFS7RWBvThuymFPxjdfPDe1bNQ+WdCqG/dx
	74fHIU43PLMHLr09ftRdGL1ItbEQ+pJ2dWVUWip6wzpbwEksjVC5TA72DOoPyWDZlBMXDeyI0fV
	v9gX+TCUGGe0SSidS7ARe9bcv1GaVFxXeeKo0L1cv2XhFHF9TWrivFpMkyvr+p0r8vMjQGOltOb
	UDDFiNgx25GXkQrkFBy
X-Received: by 2002:a05:693c:3114:b0:386:ea31:7123 with SMTP id 5a478bee46e88-389e3652d09mr4367184eec.25.1797045599940;
        Fri, 11 Dec 2026 19:19:59 -0800 (PST)
X-Received: by 2002:a05:693c:3114:b0:386:ea31:7123 with SMTP id 5a478bee46e88-389e3652d09mr4367163eec.25.1797045599308;
        Fri, 11 Dec 2026 19:19:59 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm3066998eec.15.2026.12.11.19.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:19:58 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next] wifi: ath12k: Avoid direct reference with ath12k_ar_to_hw()
Date: Sat, 12 Dec 2026 08:49:52 +0530
Message-Id: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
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
X-Proofpoint-GUID: rGHRbFVpORvc5ClhyxVwJwPsvUiYZX1U
X-Authority-Analysis: v=2.4 cv=borZl0ai c=1 sm=1 tr=0 ts=6b1cbd60 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=M-f3o1XtfdH5ZpcSxd4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMiBTYWx0ZWRfXz9ytrtRJ/mGv
 rgI0IPjs/lHWvDElRLwq95oJsZErmG2WnyqO7Kheh4zsI33+TBed5QzM7GTUDhG6BFanja1ehwi
 N6JlUw/WTka9xoonYwYkaWln5r3cyms=
X-Proofpoint-ORIG-GUID: rGHRbFVpORvc5ClhyxVwJwPsvUiYZX1U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMiBTYWx0ZWRfX6/igHBvjF7Dl
 7/YCaoZFKmyXhcwFwVoH9o+Y60Bi8SRF3cNyqYnyfKgY7gQil6itRAtYl05c2CgnH7cfJDn6AQq
 y5JXUdjef4//KrrswRut4NXpauPLq8X563vZMMG3FBszsho9CT9fQM92nf02n756ojC/41IPI1Z
 Km0Nn+acff+SbjDgOqmMDJ5Wwne/EZVFvhMHvztA3vhSy0T4eUH05k6GM/6rGnnwc2o9ywd4ufC
 XmwBm4J/GDoxQsL+snDMjcgPxUt6IPxiDB5IAdOc42inTE2lIfxaqrcbuzWU/ovf7vtfziXJugn
 Ue9quyBDhAvqCI//K8QTTLUZ2kxErzgYnP7Gn+osR8P1BHdr+G4jphjj7OCCcTZLLp3rxTIp0gY
 aWP5yFi9XwEL3SkOcNECkc5aR1h68Vp0DZgUzQwCcOYNHf/KQG14dbHEF1jmznegqEVNzqrpz/P
 Fh68UQRxRcTm9RLxwAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120012

Currently, the ieee80211_hw object (hw) is accessed with multiple direct
references from the ath12k radio object (ar). Use the existing
ath12k_ar_to_hw() helper to avoid these multiple direct references.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/debugfs.c  |  4 ++--
 drivers/net/wireless/ath/ath12k/dp.c       |  2 +-
 drivers/net/wireless/ath/ath12k/mac.c      |  9 +++++----
 drivers/net/wireless/ath/ath12k/testmode.c |  6 +++---
 drivers/net/wireless/ath/ath12k/thermal.c  | 11 +++++++----
 drivers/net/wireless/ath/ath12k/wow.c      |  3 ++-
 6 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs.c b/drivers/net/wireless/ath/ath12k/debugfs.c
index 12791e267d1a..091983e6c094 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs.c
@@ -1589,9 +1589,9 @@ void ath12k_debugfs_fw_stats_register(struct ath12k *ar)
 
 void ath12k_debugfs_register(struct ath12k *ar)
 {
+	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
+	struct ieee80211_hw *hw = ah->hw;
 	struct ath12k_base *ab = ar->ab;
-	struct ieee80211_hw *hw = ar->ah->hw;
-	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
 	struct dentry *ath12k_fs;
 	char buf[100] = {};
 	char pdev_name[5];
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index d49576d29da9..930149af79eb 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -885,7 +885,7 @@ int ath12k_dp_pdev_alloc(struct ath12k_base *ab)
 
 		dp_pdev = &ar->dp;
 
-		dp_pdev->hw = ar->ah->hw;
+		dp_pdev->hw = ath12k_ar_to_hw(ar);
 		dp_pdev->dp = dp;
 		dp_pdev->hw_link_id = ar->hw_link_id;
 		dp_pdev->dp_hw = &ar->ah->dp_hw;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162a..f197e2d020d5 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7294,12 +7294,13 @@ static int ath12k_mac_station_remove(struct ath12k *ar,
 				     struct ath12k_link_sta *arsta)
 {
 	struct ieee80211_sta *sta = ath12k_ahsta_to_sta(arsta->ahsta);
+	struct wiphy *wiphy = ath12k_ar_to_hw(ar)->wiphy;
 	struct ath12k_vif *ahvif = arvif->ahvif;
 	int ret = 0;
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(wiphy);
 
-	wiphy_work_cancel(ar->ah->hw->wiphy, &arsta->update_wk);
+	wiphy_work_cancel(wiphy, &arsta->update_wk);
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_STA) {
 		ath12k_bss_disassoc(ar, arvif);
@@ -12249,7 +12250,7 @@ static void ath12k_mac_get_psd_channel(struct ath12k *ar,
 	 * struct ieee80211_channel of it and get the max_reg_power.
 	 */
 	*center_freq = *start_freq + i * step_freq;
-	*temp_chan = ieee80211_get_channel(ar->ah->hw->wiphy, *center_freq);
+	*temp_chan = ieee80211_get_channel(ath12k_ar_to_hw(ar)->wiphy, *center_freq);
 	*tx_power = (*temp_chan)->max_reg_power;
 }
 
@@ -12280,7 +12281,7 @@ static void ath12k_mac_get_eirp_power(struct ath12k *ar,
 	if (i != 0)
 		*center_freq += 10;
 
-	*temp_chan = ieee80211_get_channel(ar->ah->hw->wiphy, *center_freq);
+	*temp_chan = ieee80211_get_channel(ath12k_ar_to_hw(ar)->wiphy, *center_freq);
 	*tx_power = (*temp_chan)->max_reg_power;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/testmode.c b/drivers/net/wireless/ath/ath12k/testmode.c
index 05a65970c862..7c4516c1df83 100644
--- a/drivers/net/wireless/ath/ath12k/testmode.c
+++ b/drivers/net/wireless/ath/ath12k/testmode.c
@@ -62,7 +62,7 @@ void ath12k_tm_wmi_event_unsegmented(struct ath12k_base *ab, u32 cmd_id,
 
 	spin_lock_bh(&ar->data_lock);
 
-	nl_skb = cfg80211_testmode_alloc_event_skb(ar->ah->hw->wiphy,
+	nl_skb = cfg80211_testmode_alloc_event_skb(ath12k_ar_to_hw(ar)->wiphy,
 						   2 * nla_total_size(sizeof(u32)) +
 						   nla_total_size(skb->len),
 						   GFP_ATOMIC);
@@ -151,7 +151,7 @@ void ath12k_tm_process_event(struct ath12k_base *ab, u32 cmd_id,
 		   data_pos, ftm_msg->seg_hdr.len);
 
 	spin_lock_bh(&ar->data_lock);
-	nl_skb = cfg80211_testmode_alloc_event_skb(ar->ah->hw->wiphy,
+	nl_skb = cfg80211_testmode_alloc_event_skb(ath12k_ar_to_hw(ar)->wiphy,
 						   2 * nla_total_size(sizeof(u32)) +
 						   nla_total_size(data_pos),
 						   GFP_ATOMIC);
@@ -186,7 +186,7 @@ static int ath12k_tm_cmd_get_version(struct ath12k *ar, struct nlattr *tb[])
 		   ATH_TESTMODE_VERSION_MINOR);
 
 	spin_lock_bh(&ar->data_lock);
-	skb = cfg80211_testmode_alloc_reply_skb(ar->ah->hw->wiphy,
+	skb = cfg80211_testmode_alloc_reply_skb(ath12k_ar_to_hw(ar)->wiphy,
 						2 * nla_total_size(sizeof(u32)));
 	spin_unlock_bh(&ar->data_lock);
 
diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac1..5876e7453063 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -199,6 +199,7 @@ ATTRIBUTE_GROUPS(ath12k_hwmon);
 
 static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 {
+	struct wiphy *wiphy;
 	char pdev_name[20];
 	struct ath12k *ar;
 	int ret;
@@ -221,7 +222,9 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
 
-	ret = sysfs_create_link(&ar->ah->hw->wiphy->dev.kobj,
+	wiphy = ath12k_ar_to_hw(ar)->wiphy;
+
+	ret = sysfs_create_link(&wiphy->dev.kobj,
 				&ar->thermal.cdev->device.kobj, pdev_name);
 	if (ret) {
 		ath12k_err(ab, "failed to create cooling device symlink: %d\n",
@@ -230,7 +233,7 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 	}
 
 	ar->thermal.hwmon_dev =
-		hwmon_device_register_with_groups(&ar->ah->hw->wiphy->dev,
+		hwmon_device_register_with_groups(&wiphy->dev,
 						  "ath12k_hwmon", ar,
 						  ath12k_hwmon_groups);
 	if (IS_ERR(ar->thermal.hwmon_dev)) {
@@ -244,7 +247,7 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 	return 0;
 
 remove_sysfs:
-	sysfs_remove_link(&ar->ah->hw->wiphy->dev.kobj, pdev_name);
+	sysfs_remove_link(&wiphy->dev.kobj, pdev_name);
 unregister_cdev:
 	thermal_cooling_device_unregister(ar->thermal.cdev);
 	ar->thermal.cdev = NULL;
@@ -265,7 +268,7 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
-	sysfs_remove_link(&ar->ah->hw->wiphy->dev.kobj, pdev_name);
+	sysfs_remove_link(&ath12k_ar_to_hw(ar)->wiphy->dev.kobj, pdev_name);
 
 	thermal_cooling_device_unregister(ar->thermal.cdev);
 	ar->thermal.cdev = NULL;
diff --git a/drivers/net/wireless/ath/ath12k/wow.c b/drivers/net/wireless/ath/ath12k/wow.c
index d8789104d886..afcf1a4862bf 100644
--- a/drivers/net/wireless/ath/ath12k/wow.c
+++ b/drivers/net/wireless/ath/ath12k/wow.c
@@ -1040,7 +1040,8 @@ int ath12k_wow_init(struct ath12k *ar)
 
 	ar->wow.max_num_patterns = ATH12K_WOW_PATTERNS;
 	ar->wow.wowlan_support.n_patterns = ar->wow.max_num_patterns;
-	ar->ah->hw->wiphy->wowlan = &ar->wow.wowlan_support;
+
+	ath12k_ar_to_hw(ar)->wiphy->wowlan = &ar->wow.wowlan_support;
 
 	device_set_wakeup_capable(ar->ab->dev, true);
 

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.34.1

