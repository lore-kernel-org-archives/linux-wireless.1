Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009443;
	b=kJehu2Zzdjg0vh9XK3de9iEhR9KmoY4KFVuEExamzbRjHkSXYjoLqMk0VKf9bp7zCrH5
	 2WFjaP8u1kZ65yAWxGIc5kLPSsXlk4KLZNyhU/uRDmfj5SojtDQb0QcwSBL6dtFgl2aui
	 AZm3/8y97Zz/ZvECDEa2a3A6mFfADYmAfCBIB52OOEz8jiouugO8JwF2jjbD0ElwW3N/Y
	 XrfeW0+tqSngZONvczZWYxoQeolSjvG7vKkU0FvKRtD8F4XPlj+wqowj/bQjSbCVxo5t9
	 GXj2w6cVhlciIQdnOvk+qxqB5EXXCOtgVNoi8UTW29TWU8IFLftlH9P9L4xwBpHw57w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
	b=EwayzZk8pc7FmAx3EcXNPfwlpkNtodSmzK+a8SD14/on/H5zrb38kSi+Omv9M8IohGPV
	 ONdC5PD1s1VpJ1lVWASyB6xfnkyIa8NOqVPEuTp0d4jhL29atfFgjrJiU3wJ7qVWQyE38
	 m1+54YD49rshxjr1/LeKptWbKw/hAeaZFrTUWKw+KHuxe/hiHMVhqnENjVOIBMcQ5ymkZ
	 BEIvpOV4oae2523jJU2b1EUDWDpH5p2SoURUa/+2tu+tEXVEJt+Y5GSZSuAgvX27MQ9yQ
	 8CUaoyDsUF2LVeYhH8OCi17sJPORiT4mgJT+Gn8RVW6pLteVC/1rG1Ped+qIEUAcqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cyl8/4fr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhmhnyta;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65F8606A6A6
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A65F8606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cyl8/4fr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhmhnyta
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41C9d1349487
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZiGjkaFmJSa
	byqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=cyl8/4frnMUrWOVplS+I2aMTFj3
	6CCI1CSxE9DopxpQcihiA5Hhrki6fEg2SXLkNHpMKZNONeCSnNZW/xthxEM+NGmH
	ATHOyGGgQzgGXD6+z24r/3Dx8IF1bpEJe+5MGW1RkHaRQXicufMXD2KvrFunsBji
	plxrvm7mVmT2eTxkRrMeKWOr1oSzSnVtsxG6u7WbzWDZVJDCEHgAUEn5yHl2kV75
	BJjmntfeeIdbG6kVqd28S2pFLyX6XRceCkiwnxe+ZI1eaUFWCgAtaqPBkh7a8PP8
	RIb4KwDpFs2RnbRyd+de3s+ygQerEGA01Uttj0UiLmXr5hXg1wCzjdVsT9g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9uag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:54 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7622d0c71so15688545ad.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009434; x=1798614234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=bhmhnytaW2gW1fCvjV0USmT+UNMbvcq8y3yVFP6W9ks5elCcBne9EawnTtYaoMCQJb
         3gyK9DgES3sh9azaEO1+ySySuDZfbRnbLhOp4eSvoqNBK8WCVKVBpDFDIUPdYqXKqilA
         ExHHiaj0RVcjM6v8IUV0R6bnvkPW8Rq2K3OzUp+vtbUcLjMLPMX7cZtq6UcMECBQDNfS
         IziTgN6FcGYsKLwsPTnbblSoJSFvyN2UqnylnbrGIs27hKeIpsBq+7K0FoSBWew3gtv/
         Fyxlby6rHS3kZPypVIeW85KfAziI4siWE0VS/Xx4ZQ9vqqjLy62aPqXAGb66kapV4c3y
         TEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009434; x=1798614234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=0toVK7sN62XiFCjaCbeqTJTDSeFSTJAm8vVzucTQ/0tsvv4Z5dbSs6vfBNI3eMc5Nz
         zVz+7+Pr1n4Kkpkj1Ksp2dn4p4BsPZhL9BpBvAxE0bYUkFAZOXTPk0NFpLudHlIyGSgY
         r7cxAdmKPkhwaYcegQEkrsfup1uWmwl5CnR2toljoZBDRYAu8H2Sv10WsWAA9noh7DV1
         pxjf0sLLKrcOlAGeIM9A5bpGZrwrDqpHPIZV52gRfGYmGzPTmB0bK9csaq5qGYfdYZl7
         9mQVXuYR77cWBV+AU7/3lR8+Uz0WwwXgMVrI5QphtIwzFrp9wJWyeat0FQDGxZ5yRLww
         81Aw==
X-Gm-Message-State: AB4q+uGUDeRCI/7zlDBRbtHMM96BPpoB+426cyusqd5vH5bAyzohdS3X
	3vFof36QCQhJ5iLeS4LDx+yvdJY0Q8m1Bi7/qm4ZetLT0foWbWaoNCWPFaA1zvxrarv1QHhLsPt
	ZY7q3wYwXxhRb/155IMMvOrKo+PdQuWSwo0fvkc5B/PKSDiMSOTDKIbpqIsf2yna3Y2s5jg==
X-Gm-Gg: AZFdTZfMuvg1Q8J6I99LTkaxUb2mWAdzAJzvPEvMvaY1aaLU7QMhpnEAJemEqLDf+DG
	pw+TX1mgXxDdpQh7cvg7smAPMN5TCy7BFJYUitKzi/V9uoGDYgxQQgIQigxXUCPVM59OJeab4zT
	KufqfxFDz/bRu9uQHPaw8bzevWlyKKDf3eR+p5yLUtc/xkDVA52TdDE6T7fhuf7UagnjJ2GMR02
	g5bxhCu5XqAsSbHM1r4X+QjyOxea8a4XAk8QFk1RX1fhOp/mOTVc+UVbd23EdN+P8z6z9afyYKJ
	H+O5X8wVRmxRRRhm6/DtqQ0HKevfd3efz4J6BSj+mnJi89BpbRjJGE8ZP/ym3t+CqLQUNGQ94FW
	geZTNMfbRM5opS+tinga0x4tHHO4AOF8SRcJiP5/FIr/zJlqccMGQvpXtTA5IFVBIWVtVeccKBI
	50q5m+Lz2c5Zm6m79mx+Vihl5m8g0vUuLpjbd+QMY6SXhexl0=
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id d9443c01a7336-2f772372536mr44569265ad.53.1798009433393;
        Tue, 22 Dec 2026 23:03:53 -0800 (PST)
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id d9443c01a7336-2f772372536mr44568945ad.53.1798009432837;
        Tue, 22 Dec 2026 23:03:52 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:52 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/7] wifi: ath11k: track CAC per-vif and scope radar event by chanctx
Date: Wed, 23 Dec 2026 15:03:36 +0800
Message-Id: <20261223070339.2177493-5-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: JB5hEMRAEIio15nUd_A3axw4yum9nZs5
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b725a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=n_33hBtnXxt0KsiDOsMA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: JB5hEMRAEIio15nUd_A3axw4yum9nZs5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX4xfJZbX30O2C
 XdAXMuWlQvycY6V0Cewpz8DVRvq37Ntqjsg2zgk9h7gwvTWcTXxj0AiH3ck5uvu+m046+ZvzdwQ
 zWuMlCI1Wv6E4liN+uK/HgrM8LmXTck=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXxGtuzHd1aBcX
 ZVG8u2VFRhxCXsnkbBJzCgQexTWKURquet9HKxIm3VYLmydHL1GE+LvMNGwwUkQ+ELjqF3XDeoR
 0C1S/mBw31w9ydBRTsLaUBysoWq4MOY/IUOq7KEwrp4yEYXmaz2ltcWaUBVT7GTdm/EdaW/Qw8Z
 TJmxz/TOSo8jbz8SSpvmkgjpHxv8TzJDsQmQ9kagIqh4WtClMfqs7SYnwD0KQz9H2DV1QnrIH+G
 eHaBbneeQwJPkwKh2RAxsxz1MjYInkR09h5kQRGZCOhRwEqox3CdUwdwYPLeAkNJvZX8/xQ2tNO
 o1tGIf7G8Dc1K8vvtzg8lvR/S6zySPdkkiCucAZ4sqf/MQLZllXBKUFCakH1b8O7UHsp0lmOVJD
 1SZ2QnMcGiSWf0JcTNtz1Q7gfyqmX6VCJd7dGhnVMgUwgYjbw7rWoGtZgTbRMmd+D3vcLPeb0GR
 8Jce47nY2pAFLVPZZBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

When a DFS AP runs CAC, ath11k suppresses RX traffic across the entire
radio. This blocks a concurrent non-DFS AP on another channel. Stopping
an unrelated interface can also clear CAC suppression before the check
completes. Radar notifications are likewise sent to all channel
contexts, disrupting APs on unaffected channels.

Associate CAC state with the AP performing it and retain its operating
channel. Starting or stopping another interface must not alter that
state. Keep CAC ownership tied to the AP's start and stop lifetime,
including failed stop attempts. This provides the channel information
needed to suppress RX traffic on the CAC channel without blocking the
concurrent AP.

Deliver radar notifications to the interfaces using the radar-enabled
channel context. Keep the global notification as a fallback when no such
context exists.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h |  4 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 50 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 +++++++++++++--
 3 files changed, 71 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 145b8905cfa9..1c394de8b365 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,9 +395,11 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	bool cac_running;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
+	struct cfg80211_chan_def ap_chandef;
 	u32 aid;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
@@ -691,6 +693,8 @@ struct ath11k {
 	} mac;
 
 	unsigned long dev_flags;
+	u32 cac_freq;
+	u32 cac_center_freq1;
 	unsigned int filter_flags;
 	unsigned long monitor_flags;
 	u32 min_tx_power;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 1a237adaa37d..cdd0b4a1d931 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6758,6 +6758,33 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
+{
+	const struct cfg80211_chan_def *cac_chandef;
+	struct ath11k_vif *arvif;
+	u32 cac_center_freq1 = 0;
+	u32 cac_freq = 0;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->cac_running)
+			continue;
+
+		cac_chandef = &arvif->ap_chandef;
+		cac_freq = cac_chandef->chan->center_freq;
+		cac_center_freq1 = cac_chandef->center_freq1;
+		break;
+	}
+
+	WRITE_ONCE(ar->cac_freq, cac_freq);
+	WRITE_ONCE(ar->cac_center_freq1, cac_center_freq1);
+	if (cac_freq)
+		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	else
+		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+}
+
 static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 {
 	struct ath11k *ar = hw->priv;
@@ -6773,7 +6800,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 		ath11k_err(ar->ab, "failed to clear rx_filter for monitor status ring: (%d)\n",
 			   ret);
 
-	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
 	ar->state = ATH11K_STATE_OFF;
 	mutex_unlock(&ar->conf_mutex);
 
@@ -7664,6 +7690,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	if (!restart)
 		ar->num_started_vdevs++;
 
+	if (arvif->vdev_type == WMI_VDEV_TYPE_AP)
+		arvif->ap_chandef = *chandef;
+	else
+		memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
+
 	ath11k_dbg(ab, ATH11K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
 
@@ -7673,9 +7704,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	 * during CAC.
 	 */
 	/* TODO Set the flag for other interface types as required */
-	if (arvif->vdev_type == WMI_VDEV_TYPE_AP && ctx->radar_enabled &&
-	    cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef)) {
-		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	arvif->cac_running = arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+			     ctx->radar_enabled &&
+			     cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef);
+	ath11k_mac_recalc_cac_state(ar);
+	if (arvif->cac_running) {
 		dfs_cac_time = cfg80211_chandef_dfs_cac_time(ar->hw->wiphy,
 							     chandef);
 		ath11k_dbg(ab, ATH11K_DBG_MAC,
@@ -7720,15 +7753,16 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 	ar->num_started_vdevs--;
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "vdev %pM stopped, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
+	memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+err:
+	if (arvif->cac_running) {
+		arvif->cac_running = false;
+		ath11k_mac_recalc_cac_state(ar);
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "CAC Stopped for vdev %d\n",
 			   arvif->vdev_id);
 	}
 
-	return 0;
-err:
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 38c91b92ad6b..3c423bbaa574 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8449,9 +8449,21 @@ ath11k_wmi_pdev_csa_switch_count_status_event(struct ath11k_base *ab,
 	kfree(tb);
 }
 
+static void
+ath11k_wmi_radar_chanctx_iter(struct ieee80211_hw *hw,
+			      struct ieee80211_chanctx_conf *conf,
+			      void *data)
+{
+	struct ieee80211_chanctx_conf **radar_conf = data;
+
+	if (conf->radar_enabled && !*radar_conf)
+		*radar_conf = conf;
+}
+
 static void
 ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff *skb)
 {
+	struct ieee80211_chanctx_conf *radar_conf = NULL;
 	const void **tb;
 	const struct wmi_pdev_radar_ev *ev;
 	struct ath11k *ar;
@@ -8491,10 +8503,20 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	ath11k_dbg(ar->ab, ATH11K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
-	if (ar->dfs_block_radar_events)
+	if (ar->dfs_block_radar_events) {
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
-	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		goto exit;
+	}
+
+	ieee80211_iter_chan_contexts_atomic(ar->hw,
+					    ath11k_wmi_radar_chanctx_iter,
+					    &radar_conf);
+	if (!radar_conf)
+		ath11k_warn(ab,
+			    "radar event freq %u has no radar-enabled chanctx, falling back to global radar notification\n",
+			    ev->chan_freq);
+
+	ieee80211_radar_detected(ar->hw, radar_conf);
 
 exit:
 	rcu_read_unlock();
-- 
2.25.1

