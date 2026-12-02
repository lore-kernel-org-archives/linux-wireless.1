Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207342;
	b=D2j3FP42tPNfY3r+e+rJfdkF6Muc1R+6VFlZT7BH+mwkDG0jv+dUiwJeT1Qo4zwmmKy/
	 7KjuJrho+TgkHKlfTPf/OkmdVQgRoJvsU+FSCvJF7rsgXJDs/giNmC6Ntv6C6PBm5XcbV
	 O4hr6ssRlCAUpM7XZiqkba5UaaRRG6h36Ns4aEgcN07NgQ00B1jw1+KIStlwgfwwiH/fk
	 jZBkGB03PxG/CgjR01nKEgWwLyv9tONk2/8GsxDHmzVSSr4M+EsDIvRN5NStKvw9SsX0W
	 XL8ktF1CyTSYNa1ITq5s18v00qwOJXbUHcJ79SZ/fG3g9a3y2FKMjjvDjVkeCuDnmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=;
	b=4C7e6F8qJafdH17f9In/GQdiQBMV3eYaCuFyNaNtZMmVnDNTSjNbbW3UhXqvIS6RBZxc
	 cl8x/g5nxe43Yul2RznBTtDozd+a0kA/muRsbeYWHJlCMXSBjSqEeEfUAty5RizLj1Am+
	 JbyXx4z2OdZp3JmshIMk1kRlLXHMKFwLCsGAZG+iM+2Gd1q4hJxy9VoInw5ajXT8btooL
	 jfnsgRwn9PKjDXdt6ez5iSFMpFb+JzYF6hkzWUMmsYDEDAXspWMifznSNQCpDDvmxHb8s
	 kIvX0eDLuRIvTAx771zzgBPPo16Bqs3ckCHp53kys78ceU5Jx11B4sxKWNCVoyRrXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6Kx8uFy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBG5BzWq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FC5606A68A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03FC5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6Kx8uFy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBG5BzWq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4kq3576196
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:29:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=; b=V6Kx8uFyATbexZuv
	0vwEOZedZkjy1CYJz0qPwsASiWdBLsFPNuFQcvcKfHoSoZKUD0kGXBMYaavRuCWj
	CGV4OWqhikyhcJ/TurWV7l1I9EdJ1oHo+Nlmx8WAAB+8BiCZFLjm84345D92xjTd
	3EeULAicg5TpomRE7hCSKGL+E78Y79fjgFuOn8Okls12/bCih2m3cO+7aDn/bT2O
	B3xiOb0cIrXJjC4nHvqMosnLesQfXV/Nlmh+Dr9nxthSmYHQgHnlO1EiZ8bIUYU+
	Yb2n0oiP1h15ANea9OvpM2SHq62t09V7pjFOUHb6GFZeqJHlv7Otvo/l+MRBX7ll
	syQl/Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3fag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:29:01 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd97f89731so7672915a12.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207340; x=1796812140; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=;
        b=gBG5BzWq3p57sIrOU6n+Wmu+lFf+RBWsqEpssuWuhU9soHfEgQT8iCixM4Ac5Axxvx
         MLDIT7Qeap+OPD0UP0ZFQSoUeskSG0PdT82Dkuk067LCPTcpDhkcymCjDGxJLmR9V5Xf
         /rqSLAmlXGCr0UPGjr+P6ntkqDul3ycX38JAilwBeCiWQ8tKF7OLiRCLzB1hMKwJ+0QY
         IuzT67h3wT28voBxhIcCNRfg2nIyHvMyGam9Z5W5I6KOc/SkdicRGpAumByFdsBUc1kC
         k47yxvA1lb9KOduObDa2TQ1RB9cBRhFMqq6+DwafEe0GrRCfoQmcPF+mhhtU2mIA3x3s
         6M/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207340; x=1796812140;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=;
        b=jiL0eATxbGFkg9RR+C1Oz+YPrEfx4La4l3pmCZL+yQnhNr25MVadZOkMX87E+Ucc0T
         GVmQFWpBdlppE8rUnWy6srfM5Q5bJGZxeBQEHLVt4JQS6w9+ILz9Vm0d3TMYALTP2Tfj
         iYGZ5KTmyHB3HW1+TsZ8O8iSBbHrSbmgQM+nj70zMiP4TcPhb/OiDmwbxg3OztKZOtD3
         tC7ILaFWvKn0IDpE/uxvcNFsqRIVVfm634fERZkV/1FF7qYLaS3Gku5YwwVc4MESywvr
         QvO39jEg+ZogPmrCOan0JNe2nX8KILTUpSEt4wZGIv7/WVRHqP6DieYoj7y2mo1G9hxQ
         9FbA==
X-Gm-Message-State: APuU4Z//HyVmlnPHqlKzGro1Q7oSTXQgG/1jzUTfya1k+RaRNFQY2pUo
	sN51Ti3BwR34n9tLx8cB8PFlKuPXhpsooYomhtvMtdSgm7nKo5Yte6dzaaJCv7d5V0rCi/9qCHX
	irUBOwONMV4FMQB/2s3Q+Nn84TQJqlOUOnU2V7X7UGYi7shr5kuiN1Hqhh7cxLdjpDPxyOFx0Fo
	X6
X-Gm-Gg: AZFdTZf1/HROEolZqWypOHBxHbvLDzeXw9Y7/Sw73mTIaxIxra8sqJ2w77w7erRDYhU
	sTmY9y1+R37fDxs1rm8cfep/bZMF4CrF6WxaZ7bs2D/wxTf03K2+LN4IzVgvvUbCOdaLaaE0X2u
	QyjPI8yBM9T1NrONrCyvXGjB8mBZOz9sbPxgmZ77JzBjckue5vPojAZTPLU3KxNGKNe8aH8X7Fe
	w9jyLUFeWLmf/sDvKHRBbXDjK9eB79MDT2K5l0S4Os3UbYOLY+BCm6fWmMJKHNuSMCwGKrv+XE+
	0yObwKYPet/VP5qtfIFSSidiN73m05KQranmGBqUfxKGPyswb/meNjP4fOOtc3nn7FAmjMxcGGI
	jgWgdFdOF43+03qrH4DeFm73btGVLbyJFJbfuBl53aNRYtR4Gny/Dz3WTaXFdnABlVn2sRo6DDS
	a9C7wccBD+xuTA5WUz5PMMTxVgNNziP1LNs4MwP8zL99DO3g7W4i6iBULd5zTRz1inGx/U/bo=
X-Received: by 2002:a05:6a20:7d9b:b0:3fa:12b9:862a with SMTP id adf61e73a8af0-400aae3c1bfmr9519429637.6.1796207340436;
        Wed, 02 Dec 2026 02:29:00 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9b:b0:3fa:12b9:862a with SMTP id adf61e73a8af0-400aae3c1bfmr9519417637.6.1796207339911;
        Wed, 02 Dec 2026 02:28:59 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:59 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:07 +0530
Subject: [PATCH wireless-next v5 12/19] wifi: mac80211: apply SMD
 indication and ST sub-states to STA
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
Message-Id: <20261202-smd-v5-12-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0ff2ed cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=As728ePMIqCEVjJVE-IA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: h5q5KGMhBCs8Ac9XH0xZfmKD0guwijyP
X-Proofpoint-ORIG-GUID: h5q5KGMhBCs8Ac9XH0xZfmKD0guwijyP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX5G6l+ovH9GKz
 WIcEZV+M6IoYOu91Y592PJJBoiWIM/L49TCW3TmTzcWGOBWSJSUVTkNvUIkM/a867JbpbQJdxgU
 yHA2/SiW8yFhmb5B8GRhx6FSEZ8VVC0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX9m+VOF7lBYhz
 YvbFON0f7mQT/gENrx3my683NFMtpQj+TOXRkVzjvNWc68TOdtlstSHEqTA//3uXWsj3O0PNBzD
 RB03x9HuAgKkC+hLzi1I/G39nfHYAX5TFEEuK5y7AfeosMfQk5295g86ny1Ju/UkAnK2R4FsYoa
 sQQ5dSe/KhPFNClQl9/ycmd5IpeGWIICrT6ogj4Fpr109jtA/MLj8ERf6Pm9vir7jQIduvV8PRY
 s/O+pBWv04IAsY6edAgdyk2iQ5Q2NWAmfV7xLZgIENbooo+oVIPARXcDiJsAUdb+oTCpjROXbiL
 6klBaa4DMq649mD+kVCwPK43Cl+zRq779PVNxTMrB3plWvWwxG0xFvirmh1LETHvQ74CFjhUrst
 aVo7eMEDK8Sso5pvbi5kHn2U1KJUnPk0qJBUnCfFTqXCD4JP9AEc4qPWVPByev97ngSdSKNsdxm
 42rg2UlRenNSSy85hxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

When userspace marks the non-AP MLD as SMD, mark it in mac80211 so that
SMD operations are properly routed and handled in the drivers. Such a
STA, while roaming from the current AP MLD to the target AP MLD, moves
through the new ST sub-states. Capture these state transitions to track
the station roaming.

These are transient sub-states of WLAN_STA_AUTHORIZED with the SMD-ME.
The station remains authenticated, associated, and RSNA-established
throughout. These sub-states, though, are tracked with the MLD state
machine itself. At most one of the three may be set at a time; mutual
exclusion is enforced in sta_apply_st_state_flags().

Signed-off-by: Sidhanta Sahu <sidhanta.sahu@oss.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/mac80211.h     |  2 ++
 net/mac80211/cfg.c         | 54 ++++++++++++++++++++++++++++++++++++++++++++++
 net/mac80211/debugfs_sta.c |  3 +++
 net/mac80211/sta_info.h    |  8 +++++++
 4 files changed, 67 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eb..5d9b11842420 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -2738,6 +2738,7 @@ struct ieee80211_link_sta {
  * @nan_sched: NAN peer schedule for this station. Valid only for NMI stations.
  * @ext_mld_capa_ops: the MLD's extended MLD capabilities and operations
  *	NOTE: currently only tracked for AP STAs
+ * @smd_sta: STA has negotiated SMD
  */
 struct ieee80211_sta {
 	u8 addr[ETH_ALEN] __aligned(2);
@@ -2768,6 +2769,7 @@ struct ieee80211_sta {
 	u16 active_links;
 	u16 ext_mld_capa_ops;
 	bool epp_peer;
+	bool smd_sta;
 	struct ieee80211_link_sta deflink;
 	struct ieee80211_link_sta __rcu *link[IEEE80211_MLD_MAX_NUM_LINKS];
 
diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9e47360ee8f5..f05192a52fbb 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2702,6 +2702,52 @@ static int sta_link_apply_parameters(struct ieee80211_local *local,
 	return 0;
 }
 
+static int sta_apply_st_state_flags(struct sta_info *sta,
+				    u32 mask, u32 set)
+{
+	bool st_prepared, st_executing, st_dl_drain;
+	u32 st_state_mask = BIT(NL80211_STA_FLAG_ST_PREPARED) |
+			    BIT(NL80211_STA_FLAG_ST_EXECUTING) |
+			    BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
+	u32 st_flags;
+
+	if (!(mask & st_state_mask))
+		return 0;
+
+	st_flags = mask & st_state_mask & set;
+	if (hweight32(st_flags) > 1)
+		return -EINVAL;
+
+	st_prepared = st_flags & BIT(NL80211_STA_FLAG_ST_PREPARED);
+	st_executing = st_flags & BIT(NL80211_STA_FLAG_ST_EXECUTING);
+	st_dl_drain = st_flags & BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
+
+	if (!test_sta_flag(sta, WLAN_STA_AUTHORIZED) &&
+	    (st_executing || st_dl_drain))
+		return -EINVAL;
+
+	if (st_prepared) {
+		set_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+		clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+	} else if (st_executing) {
+		set_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+		clear_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+	} else if (st_dl_drain) {
+		set_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+		clear_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+	} else {
+		/* all flags revert back to none being set */
+		clear_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+		clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+	}
+
+	return 0;
+}
+
 static int sta_apply_parameters(struct ieee80211_local *local,
 				struct sta_info *sta,
 				struct station_parameters *params)
@@ -2886,6 +2932,12 @@ static int sta_apply_parameters(struct ieee80211_local *local,
 	if (params->link_sta_params.mld_mac)
 		sta->sta.mlo = true;
 
+	if (sta->sta.smd_sta) {
+		ret = sta_apply_st_state_flags(sta, mask, set);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 
@@ -2953,6 +3005,8 @@ static int ieee80211_add_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	if (params->sta_flags_set & BIT(NL80211_STA_FLAG_TDLS_PEER))
 		sta->sta.tdls = true;
 
+	sta->sta.smd_sta = params->smd_sta;
+
 	/* Though the mutex is not needed here (since the station is not
 	 * visible yet), sta_apply_parameters (and inner functions) require
 	 * the mutex due to other paths.
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d6..342b190ea6bb 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -78,6 +78,9 @@ static const char * const sta_flag_names[] = {
 	FLAG(PS_DELIVER),
 	FLAG(USES_ENCRYPTION),
 	FLAG(DECAP_OFFLOAD),
+	FLAG(ST_PREPARED),
+	FLAG(ST_EXECUTING),
+	FLAG(ST_DL_DRAIN),
 #undef FLAG
 };
 
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index 5fda4771eee3..da0babb15aaf 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -72,6 +72,11 @@
  * @WLAN_STA_USES_ENCRYPTION: This station was configured for encryption,
  *	so drop all packets without a key later.
  * @WLAN_STA_DECAP_OFFLOAD: This station uses rx decap offload
+ * @WLAN_STA_ST_PREPARED: this SMD station is prepared at the target AP MLD.
+ * @WLAN_STA_ST_EXECUTING: this SMD station has started execution at
+ *	the current AP MLD.
+ * @WLAN_STA_ST_DL_DRAIN: this SMD station has started draining at
+ *	the current AP MLD.
  *
  * @NUM_WLAN_STA_FLAGS: number of defined flags
  */
@@ -104,6 +109,9 @@ enum ieee80211_sta_info_flags {
 	WLAN_STA_PS_DELIVER,
 	WLAN_STA_USES_ENCRYPTION,
 	WLAN_STA_DECAP_OFFLOAD,
+	WLAN_STA_ST_PREPARED,
+	WLAN_STA_ST_EXECUTING,
+	WLAN_STA_ST_DL_DRAIN,
 
 	NUM_WLAN_STA_FLAGS,
 };

-- 
2.34.1

