Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057514;
	b=O5jFtZon+0PJDzA4Q2j120JYyRBNOPl5IG+hepqV8ty0b/IBSc6deJ5sfZ/NRdCiwjDg
	 o0S5z1XLEREDOAj3kBxAAWx2VcoYY62h113LMwC4yEcLUEYSHitDzVbYl1XGBErrfIgXI
	 fpzx8Ro2xqV4+q6m/0gQ3GoF9qUVcrEMeyMSrwCOYcNFHTBCt7cTvRlMyj1l62C42Bipz
	 mnU0G8tdrqbf0xK0uKF1eiTa8I6Lb97f5hkZuJf0vhidlCCMZdXBE7r7vwOoyu3QVhdZ8
	 4MkhMtp4i1BsCfySB5pouQwus92/yAALA2Iz/n6vR7NPi/Ug5B+0Peqk0wSX3rHuoEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dm4VKg0J3RjhvMxit7jzlUa/ZKlygHKE7XqUMQ8Q2D0=;
	b=3irRUVTgJiJFQLJglp900XY8lAtNlKz38jd2fdCVixrjbmwrF1gaNn1OZSIhiYdAGDHA
	 tU+57Gkivb1gqnBkMQ4d/gKweHjPHo30JpP1DEPxhImZZrxbyI0PaNuAF3AD1xLTE19B9
	 NvVvu2dIVptMDbVKqQBgA8li//MTwTL9QLk6cTOfb8TI2H8eQ4w1rbsXNFFhSoxfpzf4k
	 mJ097ZRLlMq/RyCx3LrxHqTQEor6UphLYrcHt6Yr5bHZTOwMKpXxUaExsH/agCZfYTVio
	 Myo8beLQplmG1AhR1h/1XmbAJOkQ/5XvLT8lVYjk3BQtyCT824oACOYIKOhHPOQuKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR1uaVV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoJM47lt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332A4606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332A4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR1uaVV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoJM47lt
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG8EB41251084
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dm4VKg0J3Rj
	hvMxit7jzlUa/ZKlygHKE7XqUMQ8Q2D0=; b=YjR1uaVVjs7mt26Dg/odo0HHjlM
	GoAFHKCfstIHoWj35LXQmgd8IfW3DYizjzs7Do4jdcux+pYBBKEIpmg8a1P9hsWK
	YMGoofmCpRBWXskeZu6lpMe4C9znLkt/uw7VVLw0XtJ1qHM/jPlb+xownXvIGm1G
	cBISj6Zb3iIHbGJibVo2omIoPtGfbE6Sp8f41wUlX2dQy3OXDNtSycdBILwwqrHm
	N3H6rDt6yYnCDS3wjbBzsXD41DaNIkXVQxrRJagARpyoC/5bzromlZDZYoWOLlLN
	43DlSLueouiY8vkqOAr516p1YPCJTg2FUW8DAzXzdhGlXlD9/HvnZ8QzQQQ==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3g5ph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:51:53 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6e1fc036608so5198470eaf.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057512; x=1796662312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm4VKg0J3RjhvMxit7jzlUa/ZKlygHKE7XqUMQ8Q2D0=;
        b=ZoJM47ltxwKon55ipeoiumoK0FO2h27sbC52P4ZIRIyW2WGxWCdyhf/0EUb90Xbngj
         26PD5nznppMrvo+PqhCos0OhOH2RkwtII6XMMkbCuoNYun/ra2CPY28MoDJQjbX3AMKV
         hEv9qE4oRuxwp701RPyIpgufl/At2ec3lPPySrVm17VgZnzfApVnHo+xiezZCFZ7diRT
         Akf2IVE4NxO1pwcIy1+i8CHl6PG7WFoTCkSS+rPK7ip/jMhbPvLP6xYWZb0SzvyL4lb1
         11RWQbWk3zmFgFstqWSiBYj+/IvJilAsYo7Ix4tH4d7O46NXiyTK9TItuuHSSsJFkBsm
         XxUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057512; x=1796662312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dm4VKg0J3RjhvMxit7jzlUa/ZKlygHKE7XqUMQ8Q2D0=;
        b=PWQcaXMOu/M/ruI25bFa+CWfneL5zRYpKahgUne92vym5u/+W6NIqTTItoa8eQIJx8
         uNEwb+i+w8HdDriRTUQMH5uHAH1+mjRRevkOZ4gu/ye6ZwdigwOi6TBuuCSe8KnKzIPl
         KVbgkMxo1Ye2mbjucDo73FtjuwdHd3Eohv9dtknbQNjgS/XFyhTgFNKBVEWifBzVEnLt
         nSOZ4OrZ+JarDLO6bVczzcSGyj0I+sPMLqGCMh6nTRFB8kNXD6vdnqiXS322tA64bvUE
         VrS95RM8seTqFTz8rfVsFm03zMrwCvXR3EKm/y5uK6V6zYQcc72i7o6I0J2qcnZ+gteI
         WMfQ==
X-Gm-Message-State: APuU4Z+TyNJSN33aZkvSihGvMBf1vB/tk1+LM75TMsf9PZdb8+cZOMPv
	/uGD/1AQzsiXe4/Ix+UHw4ElKYEhMRIaIINL6lLC6GzAvOF4EqOZgy/mD56otvp791lcB8VQK8k
	zyYta8Q6UbUL0rmUXqSOJFfwFd+lj2R8MN8K3M1xmDqqsbdeVUH+3emnW0Mz+Fn8EBTeCSw==
X-Gm-Gg: AZFdTZdEW0R3Rz+EPC9Bzj7nvm4AZx6cz00NRrekVBGLLVmx5oZi5QjIlWo57MJq3gn
	L1a1am6N6lMx6c66iwgs8XRY33JFARFcoYJP5XpG61SHqQ518YWpK7Flxy+POEk6UiIc96KxwOb
	RM/8H6JCbYdjcIOffk0+FbmOXZdW71RhgEvBTFhsf3OGswOFE0NPTH/SbNOxedvFZtmFlEJAJJU
	pVtPmiUj1GY9Qhpjb3dKpvJk323S/TXfUlbiICCTfdxI/GJSwAASBYloOTFGHQ5l6Kj9WhKD8xL
	QXvXLCbs+PyfWAv+LGvoBXUuHtnAoEUIaF5SFaM8fAGPmYERbABeKB9x/CG4K7HQZP+Kmt9hQdL
	YUrvu2cxS4XsKS9AFDePKKA74jaqZ9pSA4YIEh3FOGaQCBIL6mIMm48sLm/uN/+dsG+f9HFgl60
	XpBH9evWBABMw=
X-Received: by 2002:a05:6820:809:b0:703:27e0:354 with SMTP id 006d021491bc7-71b3954bedbmr25754713eaf.66.1796057512204;
        Mon, 30 Nov 2026 08:51:52 -0800 (PST)
X-Received: by 2002:a05:6820:809:b0:703:27e0:354 with SMTP id 006d021491bc7-71b3954bedbmr25754688eaf.66.1796057511752;
        Mon, 30 Nov 2026 08:51:51 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:51:51 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 09/21] wifi: nl80211: add NDP offload capability advertisement
Date: Mon, 30 Nov 2026 22:20:56 +0530
Message-Id: <20261130165108.3137042-10-shivani.baranwal@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
References: <20261130165108.3137042-1-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 6EWkWkW_BoXbkonlw32QiW-vz94O9-LT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX1twpPJ3WFsIn
 dFdpHiQCkAxWAxbJHJtUtGqJyT1EdEr8tOVA8UCQkVgjYaS6+vYFat09M8OUtCzZXq1+/9g2vqY
 02rImvoSQ4Xyl89ce+Py+n2SA17mBx9OORZsvCN2pRPPE5claLSOzIJuynzON1P4yV5tfqOG73k
 Uw6IJeRIONlEUSCXLWt/TJtiMKGVjzc0yZhgT6FmqdyOioLh2jOSKkeTHAabm35E1Swa2NqjA3T
 6EZQrebgU58+HS5Enyete0oV5Zj7LZ+X2nF5oSYs+Zza2Fme5gc37V36GW5meJecLWSVCU9669l
 8NELiFh9ouq1rn4Ljsh5/lCvFwu8zNhSPmsJ9tq4FyDh6hD5sZx17iORg9Gz24ZRVzzVEnQhVtw
 X5lG0fyYGEbWyY109tnAxGxFjwpGut+dnNeMXlkZPZL58wyJ2MXSX+FHdtMyMWi/qCroLRsuXFF
 FwakqU+Z1irky+laprQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXwNNxK+5dvbc4
 WKAWRkR3Ph5UC6VJT9IbEMf9eh5XjAoVyh/eEMALgALDM7uD7kDE3hnR/g2ZutNgZhrKq96x6/C
 wzuCOkk6xMb5PdxM7GT6pmTg5Ll3an0=
X-Proofpoint-GUID: 6EWkWkW_BoXbkonlw32QiW-vz94O9-LT
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0da9a9 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=bYXroO-CYqovnl4j7UQA:9 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Advertise whether a device performs the complete NAN Data Path setup and
teardown handshake with its peer, including security negotiation. The
device assigns NDP IDs for locally initiated sessions, manages NDI peer
stations, and derives, installs, and removes PTKs and, when requested,
the GTK.

An offloaded device negotiates NDLs for its NDPs within the local NAN
schedule configured by userspace. This includes NDC and immutable
schedules and their updates, while honoring per-NDP QoS requirements.
Userspace continues to configure the local schedule and non-evacuable
channels. The device manages peer schedules, so reject only
NL80211_CMD_NAN_SET_PEER_SCHED for devices with this capability.

Expose the capability through the NAN capabilities response so userspace
can determine whether the device supports the NAN NDP commands and
notifications. Secure NDPs additionally require SECURE_NAN.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 33 +++++++++++++++++++++++++++++++--
 include/uapi/linux/nl80211.h | 31 +++++++++++++++++++++++++++++++
 net/wireless/nl80211.c       | 10 ++++++++++
 3 files changed, 72 insertions(+), 2 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 4689d8d15c42..47939950e30c 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -5355,7 +5355,8 @@ struct mgmt_frame_regs {
  *	in which each entry maps each time slot to the channel on which the
  *	radio should operate on. If the chandef of a NAN channel is not
  *	changed, the channel entry must also remain unchanged. It is the
- *	driver's responsibility to verify this.
+ *	driver's responsibility to verify this. For offloaded NDPs, the device
+ *	negotiates each NDL within this user-configured local schedule.
  * @nan_set_peer_sched: configure the peer schedule for NAN. The schedule
  *	consists of an array of %cfg80211_nan_channel and the schedule itself,
  *	in which each entry maps each time slot to a channel on which the
@@ -5363,12 +5364,16 @@ struct mgmt_frame_regs {
  *	information such as committed DW, etc. When updating an existing peer
  *	schedule, the full new schedule is provided - partial updates are not
  *	supported, and the new schedule completely replaces the previous one.
+ *	Not supported when %WIPHY_NAN_FLAGS_OFFLOAD_NDP is set; the device
+ *	learns and manages peer schedules for offloaded NDPs.
  *
  * @nan_set_non_evac_channels: set the list of local schedule channels that
  *	must not be evacuated for concurrent operations. The provided list
  *	replaces the previous set; channels of the current schedule that are
  *	not included become evacuable again. All provided channels are
- *	guaranteed by cfg80211 to belong to the current local schedule.
+ *	guaranteed by cfg80211 to belong to the current local schedule. For
+ *	offloaded NDPs, userspace configures these channels for the device to
+ *	consider while negotiating NDL schedules.
  *
  * @set_multicast_to_unicast: configure multicast to unicast conversion for BSS
  *
@@ -6486,12 +6491,36 @@ struct wiphy_radio {
  * @WIPHY_NAN_FLAGS_OFFLOAD_RANGING: Firmware supports fully offloaded NAN
  *	ranging procedure, including ranging session setup, update, and
  *	termination, FTM protocol and procedure, and ranging report.
+ * @WIPHY_NAN_FLAGS_OFFLOAD_NDP: Device offloads the complete NDP setup and
+ *	teardown handshake with its peer, including NDP Request/Response/Confirm
+ *	and security handshakes. Within the local NAN schedule configured by
+ *	userspace, the device negotiates NDLs for offloaded NDPs, including NDC,
+ *	immutable schedules, and schedule updates, honoring NDP QoS
+ *	requirements. Userspace continues to configure the local schedule with
+ *	%NL80211_CMD_NAN_SET_LOCAL_SCHED and its non-evacuable channels with
+ *	%NL80211_CMD_NAN_SET_NON_EVAC_CHANNELS. The device learns and manages
+ *	peer NAN schedules; userspace must not set them with
+ *	%NL80211_CMD_NAN_SET_PEER_SCHED. The device assigns NDP IDs for locally
+ *	initiated NDPs, derives, installs, and removes PTKs and, when requested,
+ *	GTKs. The device creates and removes NDI peer stations for offloaded
+ *	NDPs. NDP offload is supported on all bands in
+ *	&wiphy.nan_supported_bands. The device supplies the band-specific
+ *	capabilities, such as the HE 6 GHz band and EHT capabilities, and the
+ *	regulatory information in the frames it builds. The driver implements
+ *	the &cfg80211_ops.nan_ndp_initiate, &cfg80211_ops.nan_ndp_respond, and
+ *	&cfg80211_ops.nan_ndp_terminate callbacks. It supports
+ *	%NL80211_CMD_NAN_NDP_INITIATE, %NL80211_CMD_NAN_NDP_RESPOND, and
+ *	%NL80211_CMD_NAN_NDP_TERMINATE, and reports peer requests, setup status,
+ *	and termination with cfg80211_nan_ndp_request(),
+ *	cfg80211_nan_ndp_status(), and cfg80211_nan_ndp_terminated(). Secure
+ *	NDPs require %NL80211_EXT_FEATURE_SECURE_NAN.
  */
 enum wiphy_nan_flags {
 	WIPHY_NAN_FLAGS_CONFIGURABLE_SYNC = BIT(0),
 	WIPHY_NAN_FLAGS_USERSPACE_DE   = BIT(1),
 	WIPHY_NAN_FLAGS_INSTANT_COMM = BIT(2),
 	WIPHY_NAN_FLAGS_OFFLOAD_RANGING = BIT(3),
+	WIPHY_NAN_FLAGS_OFFLOAD_NDP = BIT(4),
 };
 
 /**
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 56ed7e2c12ed..894754addd93 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1455,6 +1455,8 @@
  *	channels that remain in the new schedule keep their marking, channels
  *	that are removed simply lose it, and newly added channels are
  *	evacuable by default.
+ *	For offloaded NDPs, the device negotiates NDL schedules within this
+ *	user-configured local schedule.
  * @NL80211_CMD_NAN_SCHED_UPDATE_DONE: Event sent to user space to notify that
  *	a deferred local NAN schedule update (requested with
  *	%NL80211_CMD_NAN_SET_LOCAL_SCHED and %NL80211_ATTR_NAN_SCHED_DEFERRED)
@@ -1462,6 +1464,8 @@
  *	indicates that the update was successful.
  * @NL80211_CMD_NAN_SET_PEER_SCHED: Set the peer NAN schedule. NAN
  *	must be operational (%NL80211_CMD_START_NAN was executed).
+ *	Not supported when %NL80211_NAN_CAPA_OFFLOAD_NDP is advertised; the
+ *	device learns and manages peer schedules for offloaded NDPs.
  *	Required attributes: %NL80211_ATTR_MAC (peer NMI address) and
  *	%NL80211_ATTR_NAN_COMMITTED_DW.
  *	Optionally, the full schedule can be provided by including all of:
@@ -1523,6 +1527,8 @@
  *	keep their non-evacuable marking, removed channels lose it, and newly
  *	added channels are evacuable by default; issue this command again to
  *	change the non-evacuable set.
+ *	For offloaded NDPs, userspace configures non-evacuable channels for the
+ *	device to consider while negotiating NDL schedules.
  * @NL80211_CMD_UPDATE_BEACON: Update the beacon and other templates of an AP
  *	interface, but only that. Same attributes as %NL80211_CMD_SET_BEACON,
  *	%NL80211_ATTR_BEACON_HEAD and %NL80211_ATTR_BEACON_TAIL are required,
@@ -9347,6 +9353,30 @@ enum nl80211_s1g_short_beacon_attrs {
  *	fully offloaded NAN ranging procedure, including ranging session setup,
  *	update, and termination, FTM protocol and procedure, and ranging
  *	reports.
+ * @NL80211_NAN_CAPA_OFFLOAD_NDP: flag attribute. The device performs the
+ *	complete NAN Data Path setup and teardown handshake with the peer,
+ *	including NDP Request/Response/Confirm and the security handshake.
+ *	Within the local NAN schedule configured by userspace, the device
+ *	negotiates NDLs for offloaded NDPs, including NDC, immutable schedules,
+ *	and schedule updates, honoring NDP QoS requirements. Userspace continues
+ *	to configure the local schedule with %NL80211_CMD_NAN_SET_LOCAL_SCHED
+ *	and its non-evacuable channels with
+ *	%NL80211_CMD_NAN_SET_NON_EVAC_CHANNELS. The device learns and manages
+ *	peer NAN schedules; userspace must not set them with
+ *	%NL80211_CMD_NAN_SET_PEER_SCHED. The device assigns NDP IDs for locally
+ *	initiated NDPs and derives, installs, and removes data path keys (PTK
+ *	and, when requested, GTK). The device creates and removes NDI peer
+ *	stations for offloaded NDPs. Userspace must not add those NDI peer
+ *	stations or their keys. NDP offload is supported on every band that the
+ *	device reports for NAN in %NL80211_ATTR_BANDS. The device supplies the
+ *	band-specific capabilities, such as the HE 6 GHz band and EHT
+ *	capabilities, and the regulatory information in the frames it builds.
+ *	The device supports %NL80211_CMD_NAN_NDP_INITIATE,
+ *	%NL80211_CMD_NAN_NDP_RESPOND, and %NL80211_CMD_NAN_NDP_TERMINATE, and
+ *	reports peer requests, setup status, and termination with
+ *	%NL80211_CMD_NAN_NDP_INITIATE, %NL80211_CMD_NAN_NDP_STATUS, and
+ *	%NL80211_CMD_NAN_NDP_TERMINATE. Secure NDPs additionally require
+ *	%NL80211_EXT_FEATURE_SECURE_NAN.
  * @__NL80211_NAN_CAPABILITIES_LAST: Internal
  * @NL80211_NAN_CAPABILITIES_MAX: Highest NAN capability attribute.
  */
@@ -9362,6 +9392,7 @@ enum nl80211_nan_capabilities {
 	NL80211_NAN_CAPA_PHY,
 	NL80211_NAN_CAPA_INSTANT_COMM,
 	NL80211_NAN_CAPA_OFFLOAD_RANGING,
+	NL80211_NAN_CAPA_OFFLOAD_NDP,
 	/* keep last */
 	__NL80211_NAN_CAPABILITIES_LAST,
 	NL80211_NAN_CAPABILITIES_MAX = __NL80211_NAN_CAPABILITIES_LAST - 1,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 7f069c0908d8..8c7ee9be0df3 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -3224,6 +3224,10 @@ static int nl80211_put_nan_capa(struct wiphy *wiphy, struct sk_buff *msg)
 	    nla_put_flag(msg, NL80211_NAN_CAPA_OFFLOAD_RANGING))
 		goto fail;
 
+	if ((wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_OFFLOAD_NDP) &&
+	    nla_put_flag(msg, NL80211_NAN_CAPA_OFFLOAD_NDP))
+		goto fail;
+
 	if (nla_put_u8(msg, NL80211_NAN_CAPA_OP_MODE,
 		       wiphy->nan_capa.op_mode) ||
 	    nla_put_u8(msg, NL80211_NAN_CAPA_NUM_ANTENNAS,
@@ -18363,6 +18367,12 @@ static int nl80211_nan_set_peer_sched(struct sk_buff *skb,
 	if (wdev->iftype != NL80211_IFTYPE_NAN)
 		return -EOPNOTSUPP;
 
+	if (rdev->wiphy.nan_capa.flags & WIPHY_NAN_FLAGS_OFFLOAD_NDP) {
+		NL_SET_ERR_MSG(info->extack,
+			       "Peer NAN schedule is managed by the device with NDP offload");
+		return -EOPNOTSUPP;
+	}
+
 	if (!info->attrs[NL80211_ATTR_MAC] ||
 	    !info->attrs[NL80211_ATTR_NAN_COMMITTED_DW]) {
 		NL_SET_ERR_MSG(info->extack,
-- 
2.34.1

