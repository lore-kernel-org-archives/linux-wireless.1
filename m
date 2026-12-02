Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207345;
	b=Vc7Vb2uPHY5hogM+5alEjKpK7uLpji7HgyPggRdMqMD+om5n+TGDCiUq+JSCW5QlyR7B
	 IvF4ym6k1U0dTHGOcqIFXZM9ZjTbk9gfikruwUSyX9Ez0NAVVmNNEywOrzGhPiHI16AGq
	 9FYii1nWHjPm8s+ZTp5MSMqAkW1cu2MC4Fryx0/2+r9PDgONbOfU3ZCIRxxRA03iHKPMN
	 3kfLLgoNYcNO4oBYfdhKKONmz4vzdOQGUszHHO3I+PSW7WqtQNLkKPEBWyFZVRSVL6wi9
	 ApQOv+u/wXg981ELsPUs3JCN/NAnZGpmFgwnJO1ONzkwTyQ3pgBskz5FCIrnNiTGogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=82FgNZMe4kL3e6shmg9wNnD04SZKNNdh/JGwQKYRp5w=;
	b=qKV2bU/xPAk4THgBlKHcDglOMs86ucFzEd3Fgx1pw6Efj08IcnVq3RyFCjO8rbWQcB32
	 VfaqbzCsgs1ELgi1lKr1qLbdQTzvW2+lW2GG554jon8PGFJ/tx8j3LIfme8WAb763N2A8
	 CVGuUAvNbRlDsSlkhsRpBAMPCgHp0Ug5HHJpBJH5kWlBzrY+h05QCC1p5df1E6c96pBg/
	 l7sPNkFDDvTpY4QrIYbTW4+E3T9IV5KsrD6MIn25v4xBf0MzAo0AnK0Q7Sq6pBXOw6HhX
	 JFSUw2vvJLuQ009wrIlGPsPkLr+5Z4eCJ27i7NKzKHun8JEnYKAGdTRkh/xVnIndYsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOrQmrDj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYeH1zv2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF84606A334
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF84606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOrQmrDj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYeH1zv2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26orri267533
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:29:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	82FgNZMe4kL3e6shmg9wNnD04SZKNNdh/JGwQKYRp5w=; b=YOrQmrDjR4xOkdbR
	t/Rw7Qp9ov6iKOMhgqUKN7SeGiFYTCksQA0zRJNhDPXwPBB9nK3NlSECixKVl9aN
	2G4NOYqF0Tezl7mBYWEj8c/zjzKDLds0nskbfzuammuhkSxxUGEkSmz4Ov4WW0im
	8ros9KdiL+ofyIfFMgZYviHuLQE8jP/7+0K6XmuREjitUL8KUeVrxu0lqxYO/W0S
	4jRVgrURvaJIYYJ0HlHjzlWOrScoO8dsY7YELBURQf53thuIHJaG1Jkr6kZPOQc1
	6PPHwgpqNZi1Q91ACe6uIwbABz+vphCxDL2raWDISSxt7xUGT2n/Umd9mwHVS4xe
	M/rFgQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3guk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:29:03 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb96533adfso7995346a12.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207343; x=1796812143; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82FgNZMe4kL3e6shmg9wNnD04SZKNNdh/JGwQKYRp5w=;
        b=YYeH1zv2L826W1CHL4iCVMAGocS4OBvv2tcbayYRcqGUaJ+bUC11dD0owFdrzh4L1l
         jLvwU1aopD6A3sxzEWYV0cyN68Q1aPYECAut0rISClZfGTpfvk4DXips9LHJy3Ks2cLn
         yeS0O79dVSqZlp37+0oTpdTpbl7a+dFLeuXWAYJ2WHwJbI99Uku3d2A1/LZ+oBPnTnK5
         BCIWBWKmUo9Q7uTer8INz/xwUZ34l15IQ3MVuYdEUfl6CYp8UuuFHI/PPI5gFSKjybQt
         DQKaYxyF2eAMk3eli5cT2pVE1v/9X3UXfrQsX5VmjWld0p4zoBrORI03iyS6HzcEyWI3
         9E5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207343; x=1796812143;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82FgNZMe4kL3e6shmg9wNnD04SZKNNdh/JGwQKYRp5w=;
        b=EMCfIMrkOl9uqw9l5OKhYPlrnlCQQs4jjZLdNSYexg0bmjY/VwL1Pk974RB2ssXYal
         VaPwxzcqRRQvSPz/UoJEcSu4kRbT95pobo6Dmk0H2w/rVa5Re3j9TFgBY0wvbh64p9i+
         SRGz9h/yjV5dD+Ndr5PHbBs1MHbfNsIkxzMH+eFtDrNVoPtXov4eaEar0KZun8umMOzB
         xs1/bgj9CUqi6Hol1je47MVoMcwgVm70yw8RK7IqgWPoK6UtyQOgKagTkPUrdAW57Y7Q
         l+M2nVWIyemOf9YhJQ0exsFVk1Ogc+MeN2Ve5sFcLrVUCVC6Eax1ZKFhwXRpYBhcoZ3A
         Rz3g==
X-Gm-Message-State: APuU4Z8PQ2yc3lajCXsaOz1t2pSER3NNB4Ib4gKTLsoMPMwicYxjvhr6
	sqIqsiAufL9HJoaxZBrFOOvX1hFF2Fx18A/hVSpBiVYrD4xcqXjBJnWc+ujA8e+ae2mV8hAnQhn
	2ymLOuxiSHI/+dGCFtutVhy4csMjVb9+R2MiXNmxBhuphsN6J7shT2ta4l242Gp+PcGELCxn/Y+
	2k
X-Gm-Gg: AZFdTZdY0OqZko9KUOsKo15raQBwoiI/dcgIlqYCSv2CjN1cBMe+8cwC/pXpL9ujpr+
	oqCEWKuPL4qBb0MVEYg8Tnw4zjcoz3Qo6S9DcjiKo0IaD2DTRSdKRipyIQLX+7rKFeBgUilsGtc
	3Iq/hjRhtPkzZCs0UgQD6knUST/vWp3vLhb02PfuNqUfuev/tGsBkiNOuiCJ091fULKsv3CX6B/
	miuE+FehYlfVIQN1DtuINAsDd0m5do7KC90lbLo+IxNSZrGwkzzzgrpUdy0G4DEgbyMQkw0ig0O
	nZYgrvm0NVU29HYUZ2WDZIxM0h/dX+7a8y6UOfO4cF4SS0t3O1ApfdHqzu9tqnP3/ohtR4iNBrL
	kMZ7YwWsGuh5hSQAHCWj5DxQxv3mwcDp2mktIuGuhnGiYtZwot1qGzS8nk0mDnzyLZicA+2Ttwx
	i1YuNol7YBq7zmcTK23vzgk5UdJRFPTskY1kDEgL5iapgdHJ7SxCZ8E7JFPfZtkySy75+Yd18=
X-Received: by 2002:a05:6300:8811:b0:3f9:b4c0:d3bc with SMTP id adf61e73a8af0-4014c94a9dbmr40776261637.24.1796207342815;
        Wed, 02 Dec 2026 02:29:02 -0800 (PST)
X-Received: by 2002:a05:6300:8811:b0:3f9:b4c0:d3bc with SMTP id adf61e73a8af0-4014c94a9dbmr40776245637.24.1796207342191;
        Wed, 02 Dec 2026 02:29:02 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:01 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:08 +0530
Subject: [PATCH wireless-next v5 13/19] wifi: mac80211: add driver_op for
 ST substate changes
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-smd-v5-13-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX1DwHtAyxhC89
 psI3I88EaereN2V9jDVHh/K2RvqLAaxxfhp2Ax/HmhZgZ6QszDk/bNBsqXdDtUSRqs4B53WGKI1
 FCCOU8PyJgpihPrm7Mdva/B4ZVcNc5s=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0ff2ef cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=o6OacqbslGwPGvkRlWEA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: NC_HER5xfnORDG2_HbvODQlzCWG1L2g1
X-Proofpoint-ORIG-GUID: NC_HER5xfnORDG2_HbvODQlzCWG1L2g1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX1t/Zgh+LcMGE
 TaH9ifOSh8DDnKGwpKbhL4nLYCVoWuPao+2+ERwr+Hp0/9PFXc+hw3gAzCu7FdYKsPZVwDYZkmx
 gFb7zrtYfzXDNDqwMaQ3qXChm9lLXmacRbHwZ7t80059drxwexpKotrR9G4BsqS4XfNYFgW8csZ
 lqtAV/vrF0UkdKHJno1ERVaHGHnijomfZn3MVCRl5Qdi0I5dVX8tefJ9eJScyxPWg8NyfxEQZq+
 M+9exCgNekYOrh9avzqj1tLM/TU0aOagpvoQH0sI1ByCU7XwL8c8/IDCQorJDihDFaQvKPmKbIz
 93itjbaW5/SQgSq2tXsaC/232feHqKdLYD0cEZeEfepzz956i5zowO8d6yWMuGRMYOlQHx2bFWR
 UaXHUWUOzmhQcmV/1EFMaE59JK/EhjNEQm9/ZeUZmysK/5vBEteR78eY6uFKXna72YEPTn9BRlQ
 dz4Al/EujWO/gGrQZBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

During ST, a non-AP MLD moves through sub-states 4a, 4b, and 4c that
impose different frame-filtering rules on the AP MLD.

Add a new driver op that mac80211 calls on each sub-state transition.
This lets drivers perform the necessary hardware queue and filtering
adjustments at each phase of ST.

Valid driver transitions:
  NONE      -> PREPARED  (ST preparation completed at the target AP MLD)
  NONE      -> EXECUTING (ST execution in progress at the current AP MLD)
  EXECUTING -> DL_DRAIN  (DL drain period started at the current AP MLD)

Suggested-by: Rohan Dutta <drohan@qti.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/mac80211.h    | 24 +++++++++++++++++
 net/mac80211/cfg.c        | 24 +++++++++++++++++
 net/mac80211/driver-ops.c | 18 +++++++++++++
 net/mac80211/driver-ops.h |  5 ++++
 net/mac80211/sta_info.c   | 67 +++++++++++++++++++++++++++++++++++++++++++++++
 net/mac80211/sta_info.h   |  7 +++++
 net/mac80211/trace.h      | 28 ++++++++++++++++++++
 7 files changed, 173 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 5d9b11842420..63de0df466dd 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -4097,6 +4097,24 @@ struct ieee80211_prep_tx_info {
 	int link_id;
 };
 
+/**
+ * enum ieee80211_sta_st_state - SMD Transition sub-state
+ *
+ * Tracks the 802.11bn SMD Transition sub-state (IEEE P802.11bn/D2.0, Aug 2026,
+ * subclause 11.3.1) for a specific (non-AP MLD, AP MLD) association.
+ *
+ * @IEEE80211_STA_ST_NONE:  Plain State 4. No sub-state active.
+ * @IEEE80211_STA_ST_PREPARED:  State 4a. STA prepared at the target AP MLD
+ * @IEEE80211_STA_ST_EXECUTING:  State 4b. ST execution active at the current AP MLD
+ * @IEEE80211_STA_ST_DL_DRAIN: State 4c. DL draining period at the current AP MLD
+ */
+enum ieee80211_sta_st_state {
+	IEEE80211_STA_ST_NONE,
+	IEEE80211_STA_ST_PREPARED,
+	IEEE80211_STA_ST_EXECUTING,
+	IEEE80211_STA_ST_DL_DRAIN,
+};
+
 /**
  * struct ieee80211_ops - callbacks from mac80211 to the driver
  *
@@ -4779,6 +4797,8 @@ struct ieee80211_prep_tx_info {
  * @set_eml_op_mode: Configure eMLSR/eMLMR operation mode in the underlay
  *	driver according to the parameter received in the EML Operating mode
  *	notification frame.
+ * @sta_notify_st: Notifies low level driver about IEEE 802.11bn ST substate
+ *	transition of a station. The callback can sleep.
  */
 struct ieee80211_ops {
 	void (*tx)(struct ieee80211_hw *hw,
@@ -5192,6 +5212,10 @@ struct ieee80211_ops {
 			       struct ieee80211_vif *vif,
 			       struct ieee80211_sta *sta,
 			       struct ieee80211_eml_params *eml_params);
+	void (*sta_notify_st)(struct ieee80211_hw *hw,
+			      struct ieee80211_vif *vif,
+			      struct ieee80211_sta *sta,
+			      enum ieee80211_sta_st_state state);
 };
 
 /**
diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index f05192a52fbb..0a4ba00c962e 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2709,7 +2709,9 @@ static int sta_apply_st_state_flags(struct sta_info *sta,
 	u32 st_state_mask = BIT(NL80211_STA_FLAG_ST_PREPARED) |
 			    BIT(NL80211_STA_FLAG_ST_EXECUTING) |
 			    BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
+	enum ieee80211_sta_st_state new_ss;
 	u32 st_flags;
+	int err;
 
 	if (!(mask & st_state_mask))
 		return 0;
@@ -2726,6 +2728,22 @@ static int sta_apply_st_state_flags(struct sta_info *sta,
 	    (st_executing || st_dl_drain))
 		return -EINVAL;
 
+	if (st_prepared)
+		new_ss = IEEE80211_STA_ST_PREPARED;
+	else if (st_executing)
+		new_ss = IEEE80211_STA_ST_EXECUTING;
+	else if (st_dl_drain)
+		new_ss = IEEE80211_STA_ST_DL_DRAIN;
+	else
+		new_ss = IEEE80211_STA_ST_NONE;
+
+	if (new_ss == sta->st_state)
+		return 0;
+
+	err = sta_info_move_st_state(sta, new_ss);
+	if (err)
+		return err;
+
 	if (st_prepared) {
 		set_sta_flag(sta, WLAN_STA_ST_PREPARED);
 		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
@@ -3034,6 +3052,12 @@ static int ieee80211_add_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	 */
 	if (!err && sdata->vif.type == NL80211_IFTYPE_NAN_DATA)
 		ieee80211_nan_update_ndi_carrier(sta->sdata);
+
+	if (!err && sta->sta.smd_sta &&
+	    sta->st_state != IEEE80211_STA_ST_NONE)
+		drv_sta_notify_st(sta->local, sta->sdata, &sta->sta,
+				  sta->st_state);
+
 	return err;
 }
 
diff --git a/net/mac80211/driver-ops.c b/net/mac80211/driver-ops.c
index 0e854b0974de..6ad3ecba4ea7 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -745,3 +745,21 @@ void drv_flush_sta(struct ieee80211_local *local,
 		ieee80211_flush_queues(local, sdata, false);
 	trace_drv_return_void(local);
 }
+
+void drv_sta_notify_st(struct ieee80211_local *local,
+		       struct ieee80211_sub_if_data *sdata,
+		       struct ieee80211_sta *sta,
+		       enum ieee80211_sta_st_state state)
+{
+	might_sleep();
+	lockdep_assert_wiphy(local->hw.wiphy);
+
+	sdata = get_bss_sdata(sdata);
+	if (!check_sdata_in_driver(sdata))
+		return;
+
+	trace_drv_sta_notify_st(local, sdata, sta, state);
+	if (local->ops->sta_notify_st)
+		local->ops->sta_notify_st(&local->hw, &sdata->vif, sta, state);
+	trace_drv_return_void(local);
+}
diff --git a/net/mac80211/driver-ops.h b/net/mac80211/driver-ops.h
index 0edaaab7ac52..8b35f3f89f78 100644
--- a/net/mac80211/driver-ops.h
+++ b/net/mac80211/driver-ops.h
@@ -1788,4 +1788,9 @@ drv_nan_peer_sched_changed(struct ieee80211_local *local,
 	return ret;
 }
 
+void drv_sta_notify_st(struct ieee80211_local *local,
+		       struct ieee80211_sub_if_data *sdata,
+		       struct ieee80211_sta *sta,
+		       enum ieee80211_sta_st_state state);
+
 #endif /* __MAC80211_DRIVER_OPS */
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index e2ff3a242bb3..e337cff214f5 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -730,6 +730,7 @@ __sta_info_alloc(struct ieee80211_sub_if_data *sdata,
 	ieee80211_init_frag_cache(&sta->frags);
 
 	sta->sta_state = IEEE80211_STA_NONE;
+	sta->st_state = IEEE80211_STA_ST_NONE;
 
 	if (sdata->vif.type == NL80211_IFTYPE_MESH_POINT)
 		sta->amsdu_mesh_control = -1;
@@ -1640,6 +1641,14 @@ static int _sta_info_move_state(struct sta_info *sta,
 		WARN_ONCE(err,
 			  "Driver is not allowed to fail if the sta_state is transitioning down the list: %d\n",
 			  err);
+
+		/* revert ST sub-states if STA has transitioned down */
+		if (sta->sta.smd_sta &&
+		    ((new_state == IEEE80211_STA_AUTH &&
+		      sta->sta_state == IEEE80211_STA_ASSOC) ||
+		     (new_state == IEEE80211_STA_ASSOC &&
+		      sta->sta_state == IEEE80211_STA_AUTHORIZED)))
+			sta_info_reset_st_state(sta);
 	}
 
 	sta->sta_state = new_state;
@@ -4108,3 +4117,61 @@ bool ieee80211_link_sta_update_rc_bw(struct ieee80211_link_data *link,
 
 	return true;
 }
+
+int sta_info_move_st_state(struct sta_info *sta,
+			   enum ieee80211_sta_st_state new_ss)
+{
+	enum ieee80211_sta_st_state old_ss = sta->st_state;
+	struct ieee80211_local *local = sta->local;
+
+	might_sleep();
+
+	if (old_ss == new_ss)
+		return 0;
+
+	switch (new_ss) {
+	case IEEE80211_STA_ST_NONE:
+		if (old_ss != IEEE80211_STA_ST_PREPARED &&
+		    old_ss != IEEE80211_STA_ST_EXECUTING &&
+		    old_ss != IEEE80211_STA_ST_DL_DRAIN)
+			return -EINVAL;
+		break;
+	case IEEE80211_STA_ST_EXECUTING:
+		if (old_ss != IEEE80211_STA_ST_NONE)
+			return -EINVAL;
+		break;
+	case IEEE80211_STA_ST_DL_DRAIN:
+		if (old_ss != IEEE80211_STA_ST_EXECUTING)
+			return -EINVAL;
+		break;
+	case IEEE80211_STA_ST_PREPARED:
+		if (old_ss != IEEE80211_STA_ST_NONE)
+			return -EINVAL;
+		break;
+	default:
+		sdata_err(sta->sdata, "invalid st state %d", new_ss);
+		return -EINVAL;
+	}
+
+	sta_dbg(sta->sdata, "moving STA %pM ST state %u -> %u\n",
+		sta->sta.addr, old_ss, new_ss);
+
+	if (test_sta_flag(sta, WLAN_STA_INSERTED))
+		drv_sta_notify_st(local, sta->sdata, &sta->sta, new_ss);
+
+	sta->st_state = new_ss;
+
+	return 0;
+}
+
+void sta_info_reset_st_state(struct sta_info *sta)
+{
+	if (sta->st_state == IEEE80211_STA_ST_NONE)
+		return;
+
+	clear_sta_flag(sta, WLAN_STA_ST_PREPARED);
+	clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+	clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+
+	sta->st_state = IEEE80211_STA_ST_NONE;
+}
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index da0babb15aaf..2c842fddf285 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -728,6 +728,7 @@ struct ieee80211_sta_removed_link_stats {
  *	would be assigned to link[link_id] where link_id is the id assigned
  *	by the AP.
  * @rem_link_stats: accumulated removed link stats
+ * @st_state: Sub-state for STAs in ST
  */
 struct sta_info {
 	/* General information, mostly static */
@@ -804,6 +805,8 @@ struct sta_info {
 	struct link_sta_info __rcu *link[IEEE80211_MLD_MAX_NUM_LINKS];
 	struct ieee80211_sta_removed_link_stats rem_link_stats;
 
+	enum ieee80211_sta_st_state st_state;
+
 	/* keep last! */
 	struct ieee80211_sta sta;
 };
@@ -1200,4 +1203,8 @@ static inline u32 sta_stats_encode_rate(struct ieee80211_rx_status *s)
 	return r;
 }
 
+int sta_info_move_st_state(struct sta_info *sta,
+			   enum ieee80211_sta_st_state new_ss);
+void sta_info_reset_st_state(struct sta_info *sta);
+
 #endif /* STA_INFO_H */
diff --git a/net/mac80211/trace.h b/net/mac80211/trace.h
index f34d079f3d38..00464c6f3ae7 100644
--- a/net/mac80211/trace.h
+++ b/net/mac80211/trace.h
@@ -3426,6 +3426,34 @@ TRACE_EVENT(drv_nan_peer_sched_changed,
 	)
 );
 
+TRACE_EVENT(drv_sta_notify_st,
+	TP_PROTO(struct ieee80211_local *local,
+		 struct ieee80211_sub_if_data *sdata,
+		 struct ieee80211_sta *sta,
+		 enum ieee80211_sta_st_state state),
+
+	TP_ARGS(local, sdata, sta, state),
+
+	TP_STRUCT__entry(
+		LOCAL_ENTRY
+		VIF_ENTRY
+		STA_ENTRY
+		__field(u32, state)
+	),
+
+	TP_fast_assign(
+		LOCAL_ASSIGN;
+		VIF_ASSIGN;
+		STA_ASSIGN;
+		__entry->state = state;
+	),
+
+	TP_printk(
+		LOCAL_PR_FMT VIF_PR_FMT STA_PR_FMT " st_state: %d",
+		LOCAL_PR_ARG, VIF_PR_ARG, STA_PR_ARG, __entry->state
+	)
+);
+
 #endif /* !__MAC80211_DRIVER_TRACE || TRACE_HEADER_MULTI_READ */
 
 #undef TRACE_INCLUDE_PATH

-- 
2.34.1

