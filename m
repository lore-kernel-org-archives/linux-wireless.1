Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057544;
	b=YDyC6j2nmhytd3h4isRmZOoiHkjD15rp/7tqivtJHSEpnJKGtQQaE5hJwyb8anVbcYtg
	 zE7WQp/HqXnod6DI5CkchkXU29+Ogsu6sKf/Tgmb3wOM6m+RjIYFEdnG5W3/+8TaKqZrc
	 7Gh1R18YYGwq3hueqLtrkPcc1+PKIG+xKvRdh6x+D5W4t8iGXK9iIKdcL2me/rXs7ik6k
	 WANSJtgLXZzKK8KkciToWPkSG8kmRYbu3Y69jgKv0rZBGlcYS4KepqYbzK4yiOYE1i/Fb
	 kgNVYeMgTVMCRI+v/N4Kf25eS/ft2IeCHRWtabjtP920nTD2W/OGigNUuOHNL4tGDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5LOyrhywIa5IIoe2daRGyMcL0BHnJVjBKWoT3Ze4riM=;
	b=3LZHHnYbjQYmIQFpkam0gM96ihPcBIZKCbKhQ9i5Oawbq6QMitpM+vP9k/WbCLSd9UWv
	 p7y85Ow0/Y8sdQ8A5m8LN42l6FvAtyHX934enqN5KNJYnFplmZ3tkDnwOGkRFnBVPpFNz
	 DBaavEKm8+18ZM+HD6uSbb5Cjm3Two9D1GeKv+LtIbhZg/t2+Cmif61aKWbShMxXpxWSq
	 D7DKi0TkDOtkB2GNCsmq+ka3qFg2xmT0fT/Hm+RLJtgyPdC2NsppMKDqqFlNsvEDk/Nal
	 TmKouPbKjLG7Yfbt15RkRgFgZkbCGikqc4ibHR+MxE67C4NVf7xyNLBOa+y843AR0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YJHtG6kG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MYmDRmhB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA9E606A333
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA9E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YJHtG6kG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MYmDRmhB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk1o43851786
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5LOyrhywIa5
	IIoe2daRGyMcL0BHnJVjBKWoT3Ze4riM=; b=YJHtG6kGdjBHtQYb6cTM7+80ETf
	CVnLpqiJ9m5oOtNquM/5oqHrqhtW5VlNJ38dRsrCPLPotjmmbg6PaGJpCVaRJWMF
	lHKXuoZkTarlfblGOgtuybM8UV+iMU2bXZ1hSdvd+sEWGrbdtUii50RAdxIZPnmM
	hC2qJYnxP6CB3TwbzgCJgZ5TpHeNpH8nWY7XD+WKrhKEsBcuBhyySmjrTJqImKQC
	96etdZDtXthjvZfYCUrC8cVTIr7jP889ErQX3g87fZhjRnPclI3rswB4FjSu6sGE
	UTWlnADFNv/5uor3YKsh55TGzwKVl6evQlH9pXj8gPSGmmoNEeOSTd1es0A==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpjs1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:22 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862bdb93612so12548028a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057542; x=1796662342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LOyrhywIa5IIoe2daRGyMcL0BHnJVjBKWoT3Ze4riM=;
        b=MYmDRmhB7NUAMpq59kKEpK8FEY+C1OSjks1EkZMiHQwHwta0/uLUgnNVGAovGUa+rj
         Erpd96B13xlvuVl8tB8GFm0h/VYHIvAQeFNdDN4DSbPvEiaXFq9g/tJFzd2dZtCnMMfa
         H/gNFqw5M9HOLr5DD64jZY7eRfBYQrNZL4nRphpz4dIlratG8xQI5MwJIXRLbGpj+Aax
         LSv6l823MuPmVMx9FecZm7+Use1Jjb4ES+/OoVkdTe6MwyDgkybBQQyhcAHz8M4CF0Qh
         FCr/p1IZMhKcze4EAmc1PvZbsaRa6DS2RZvIPyKpyHSZTAtgF36KvL4h8Pq/YSLMBp+6
         pFZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057542; x=1796662342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LOyrhywIa5IIoe2daRGyMcL0BHnJVjBKWoT3Ze4riM=;
        b=WjvLjp82ir4i/+CvI1PCz5Uv7U7kkKn1L/b1BDNVciE+b6AmvxG3hw8YYpFEhBmW7E
         Z9WvqZGni4a/QCC1WFnjYyf4yjhdjA4ruRwcruBdshLCHsRGmT/0nz0U4gkp0G7uGQ7/
         p5k96F6AGhdn2oO6gWzByQ3NSAF1xLYL0D4nJwTLr570kT5u5cCYS8gKKwagDpYZ+hkQ
         n0XH9ciIaow5dfuSYaMtK1pC4U71cHsvTKCVUdKQRMQX0D3AOX9CQNP1FfZNUrrYqQJB
         nBErV9/hO+nI4dJubGiZ+5ndSUAnPpVoUo+IOOS8uthm9M01YSR3uGhfSeN9+xt2luh7
         wpDw==
X-Gm-Message-State: APuU4Z+IhbtXLguSLU0bmMlVL+EX+ssHynWT71wor9hvce8cuA69ofxF
	Q6n1Dy2Qk9wIi5VVr9T7d6v9wTFsuG1PxeCzI+yYzeT8sSZtSNGx8DDuDdJPtbO3u5Ct2v6LRfd
	x+ijFBt1+k1eRQcQd2rEg2RpqBt0czWkoY/g0Y/cytR9PO7GysDkj9v9OhYhaKL3r3rhLbA==
X-Gm-Gg: AZFdTZdKDAFQOASlPMU8hFpNUlK5USLVR42l72xH0W8DPdVYSaW3Q746EuDfrKweHil
	D68hEekn2gqC4/gIU9yCSE9WyvHF0PqSUQv2tBUE7M/ILw8dWwDu/GY9muhXFDodRNju1Lrxk7h
	NncLAfUhdlUm8deZ1K0z7XNF0wa0R3hieDpYdXtu/UlTk96Gwik+UZl1/VhWy6vVGlGzXYUm9vt
	swTN1ESaJa5ib8D8cHQPHdlbP2n2mg3C13ZkZ8KR6qmgjEocAR0jlTVgXJP+I88Z67XY9jIC1xd
	v7IS2izIJUumdRuFHhJeT5bf4kbVhNJ9YzSKvgvGFn1yx6X4daDimXyDKZ+otRkqRfSlqyc3Jzp
	ttkPKijpDyBB27VJuGaWRAV2A77/6/A606H8vlCBmWXM8JYJqj/1z9RYvJzAcsesW2SzCm+iaLr
	uaRifwA4oa1nM=
X-Received: by 2002:a05:6830:b16:b0:862:bb95:4148 with SMTP id 46e09a7af769-863092cf283mr24537663a34.33.1796057542090;
        Mon, 30 Nov 2026 08:52:22 -0800 (PST)
X-Received: by 2002:a05:6830:b16:b0:862:bb95:4148 with SMTP id 46e09a7af769-863092cf283mr24537645a34.33.1796057541706;
        Mon, 30 Nov 2026 08:52:21 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:21 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 19/21] wifi: nl80211/cfg80211: select the 5 GHz NAN channel for IC
Date: Mon, 30 Nov 2026 22:21:06 +0530
Message-Id: <20261130165108.3137042-20-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: tJ-eN_Bop6B-W4Mn6Y1jmmrbRLbIhdUW
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0da9c6 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=lCFahssyvdblv_5ugMgA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX/nDB5ROCy6rd
 aekPozYjgllTzArWWcXKdJT9f+Kx/n6q9BTEuX6pg8KeC7UjFtsJpgyDvSOy8dlrdFG+zg287iS
 nrwpOjg2+L+L4RVOjBDQHn/vKazFm2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX5H5K3EKH/lAJ
 63Rg0HZj0BATqt6/l0T/HsRRmS0+xo8r7ovKpgs0DmlY4RSH3H2lsQsGKyzHxzQu+3DY2OfwHqC
 PVdk6CDpJJVx2nzbYqyVN1ctC4AWK4STBa1rXjQyv4hfZ6PFJsxDA0Pv2HH9MlZeFjuSPurPmzu
 ELn3ItKaY2VlaqBU8teIpMT/bvIIEfg2NzDSgfVH0MEtahBWbAkj+rEdCGgpcV8vdDLLCYQFfee
 b34WL5bcXwEUlEIkpgKwoOTEXjaelBfRlDqquHd+StMhAjqmSSgxHBy/jVXoCL0zL97n/WGBtYB
 l/JTyzkDxFUYgvTA91fcQ5p03pIfMH485Lc1aHrNzCzhg0uGzTmag+1YkEpqLP7xWP3jspBy/OL
 Ms6NjEmyogcvl8OwJIeE3ZGAE40uLfAa2LkJbjvqzKb1GeXfQh0KVqdQ0CCLN6iJk2M/GRutRDw
 l36WCcfJUdWQijcTk3g==
X-Proofpoint-GUID: tJ-eN_Bop6B-W4Mn6Y1jmmrbRLbIhdUW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Wi-Fi Aware v4.0 specifies that Instant Communication (IC) uses the
5 GHz NAN discovery channel when the intended peer is known to support
5 GHz; otherwise it uses the 2.4 GHz discovery channel. The NAN band
configurations already provide these discovery channels.

Add optional NL80211_NAN_CONF_INSTANT_COMM_5GHZ to select the configured
5 GHz channel for IC. Without the flag, IC uses the 2.4 GHz channel. The
flag requires IC to be enabled and a 5 GHz NAN channel to be available
after band defaults are applied. Its use is independent of Discovery
Engine offload.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       |  3 +++
 include/uapi/linux/nl80211.h | 10 +++++++++-
 net/mac80211/cfg.c           |  1 +
 net/wireless/nl80211.c       | 13 +++++++++++++
 net/wireless/trace.h         | 18 ++++++++++++++----
 5 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index f056eea67a0d..ac87ab226638 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4249,6 +4249,8 @@ struct cfg80211_nan_band_config {
  *	notifications.
  * @instant_comm: if true, start Instant Communication (IC) as defined in
  *	Chapter 13 of the Wi-Fi Aware Specification v4.0.
+ * @instant_comm_5ghz: if true, use the configured 5 GHz NAN discovery channel
+ *	for Instant Communication; otherwise use the 2.4 GHz discovery channel.
  * @pairing_setup: if true, enable NAN pairing setup.
  * @pairing_npk_caching: if true, enable NPK/NIK caching.
  * @band_cfgs: array of band specific configurations, indexed by
@@ -4267,6 +4269,7 @@ struct cfg80211_nan_conf {
 	u8 discovery_beacon_interval;
 	bool enable_dw_notification;
 	bool instant_comm;
+	bool instant_comm_5ghz;
 	bool pairing_setup;
 	bool pairing_npk_caching;
 	struct cfg80211_nan_band_config band_cfgs[NUM_NL80211_BANDS];
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 2ab8f0c0bd1d..5281fef9e5f0 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -8191,7 +8191,9 @@ enum nl80211_nan_band_conf_attributes {
  *	start Instant Communication (IC) as defined in Chapter 13 of the
  *	Wi-Fi Aware Specification v4.0.
  *	%NL80211_NAN_CONF_DISCOVERY_BEACON_INTERVAL must be set as well.
- *	This is a flag attribute.
+ *	If %NL80211_NAN_CONF_INSTANT_COMM_5GHZ is set, IC uses the configured
+ *	5 GHz NAN discovery channel; otherwise it uses the 2.4 GHz discovery
+ *	channel. This is a flag attribute.
  * @NL80211_NAN_CONF_PAIRING_SETUP: flag attribute. Enables NAN pairing setup
  *	and is advertised as "Pairing Setup Enabled" in the DCEA. Only valid for
  *	devices that offload the NAN Discovery Engine (i.e. without
@@ -8202,6 +8204,11 @@ enum nl80211_nan_band_conf_attributes {
  *	valid for devices that offload the NAN Discovery Engine (i.e. without
  *	%NL80211_NAN_CAPA_USERSPACE_DE) and requires
  *	%NL80211_EXT_FEATURE_SECURE_NAN.
+ * @NL80211_NAN_CONF_INSTANT_COMM_5GHZ: optional flag, valid only together with
+ *	%NL80211_NAN_CONF_INSTANT_COMM and when a 5 GHz NAN band configuration
+ *	provides a discovery channel. When set, IC uses that 5 GHz channel;
+ *	otherwise IC uses the 2.4 GHz NAN discovery channel. Wi-Fi Aware v4.0
+ *	uses 5 GHz when the intended peer is known to support it.
  * @NUM_NL80211_NAN_CONF_ATTR: Internal.
  * @NL80211_NAN_CONF_ATTR_MAX: Highest NAN configuration attribute.
  *
@@ -8220,6 +8227,7 @@ enum nl80211_nan_conf_attributes {
 	NL80211_NAN_CONF_INSTANT_COMM,
 	NL80211_NAN_CONF_PAIRING_SETUP,
 	NL80211_NAN_CONF_PAIRING_NPK_CACHING,
+	NL80211_NAN_CONF_INSTANT_COMM_5GHZ,
 
 	/* keep last */
 	NUM_NL80211_NAN_CONF_ATTR,
diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9e47360ee8f5..ed5955c94d5b 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -369,6 +369,7 @@ static int ieee80211_nan_conf_copy(struct cfg80211_nan_conf *dst,
 			src->discovery_beacon_interval;
 		dst->enable_dw_notification = src->enable_dw_notification;
 		dst->instant_comm = src->instant_comm;
+		dst->instant_comm_5ghz = src->instant_comm_5ghz;
 		memcpy(&dst->band_cfgs, &src->band_cfgs,
 		       sizeof(dst->band_cfgs));
 
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index a4e86c420ef4..9002b68fc630 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -914,6 +914,7 @@ nl80211_nan_conf_policy[NL80211_NAN_CONF_ATTR_MAX + 1] = {
 	[NL80211_NAN_CONF_INSTANT_COMM] = { .type = NLA_FLAG },
 	[NL80211_NAN_CONF_PAIRING_SETUP] = { .type = NLA_FLAG },
 	[NL80211_NAN_CONF_PAIRING_NPK_CACHING] = { .type = NLA_FLAG },
+	[NL80211_NAN_CONF_INSTANT_COMM_5GHZ] = { .type = NLA_FLAG },
 };
 
 static const struct netlink_range_validation nl80211_punct_bitmap_range = {
@@ -17401,6 +17402,9 @@ static int nl80211_parse_nan_conf(struct wiphy *wiphy,
 			nla_get_flag(attrs[NL80211_NAN_CONF_NOTIFY_DW]);
 
 	conf->instant_comm = nla_get_flag(attrs[NL80211_NAN_CONF_INSTANT_COMM]);
+	conf->instant_comm_5ghz =
+		nla_get_flag(attrs[NL80211_NAN_CONF_INSTANT_COMM_5GHZ]);
+
 	if (conf->instant_comm) {
 		if (!(wiphy->nan_capa.flags & WIPHY_NAN_FLAGS_INSTANT_COMM)) {
 			NL_SET_ERR_MSG_ATTR(info->extack,
@@ -17458,6 +17462,15 @@ static int nl80211_parse_nan_conf(struct wiphy *wiphy,
 		}
 	}
 
+	if (conf->instant_comm_5ghz &&
+	    (!conf->instant_comm ||
+	     !conf->band_cfgs[NL80211_BAND_5GHZ].chan)) {
+		NL_SET_ERR_MSG_ATTR(info->extack,
+				    attrs[NL80211_NAN_CONF_INSTANT_COMM_5GHZ],
+				    "5 GHz Instant Communication requires IC and a 5 GHz NAN channel");
+		return -EINVAL;
+	}
+
 	if (changed_flags)
 		*changed_flags = changed;
 
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index a1e6af3d77ba..405b232508f0 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -2387,17 +2387,22 @@ TRACE_EVENT(rdev_start_nan,
 		WDEV_ENTRY
 		__field(u8, master_pref)
 		__field(u8, bands)
+		__field(u8, instant_comm)
+		__field(u8, instant_comm_5ghz)
 	),
 	TP_fast_assign(
 		WIPHY_ASSIGN;
 		WDEV_ASSIGN;
 		__entry->master_pref = conf->master_pref;
 		__entry->bands = conf->bands;
+		__entry->instant_comm = conf->instant_comm;
+		__entry->instant_comm_5ghz = conf->instant_comm_5ghz;
 	),
 	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
-		  ", master preference: %u, bands: 0x%0x",
+		  ", master preference: %u, bands: 0x%0x, IC: %u, IC 5 GHz: %u",
 		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->master_pref,
-		  __entry->bands)
+		  __entry->bands, __entry->instant_comm,
+		  __entry->instant_comm_5ghz)
 );
 
 TRACE_EVENT(rdev_nan_change_conf,
@@ -2409,6 +2414,8 @@ TRACE_EVENT(rdev_nan_change_conf,
 		WDEV_ENTRY
 		__field(u8, master_pref)
 		__field(u8, bands)
+		__field(u8, instant_comm)
+		__field(u8, instant_comm_5ghz)
 		__field(u32, changes)
 	),
 	TP_fast_assign(
@@ -2416,12 +2423,15 @@ TRACE_EVENT(rdev_nan_change_conf,
 		WDEV_ASSIGN;
 		__entry->master_pref = conf->master_pref;
 		__entry->bands = conf->bands;
+		__entry->instant_comm = conf->instant_comm;
+		__entry->instant_comm_5ghz = conf->instant_comm_5ghz;
 		__entry->changes = changes;
 	),
 	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
-		  ", master preference: %u, bands: 0x%0x, changes: %x",
+		  ", master preference: %u, bands: 0x%0x, IC: %u, IC 5 GHz: %u, changes: %x",
 		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->master_pref,
-		  __entry->bands, __entry->changes)
+		  __entry->bands, __entry->instant_comm,
+		  __entry->instant_comm_5ghz, __entry->changes)
 );
 
 DEFINE_EVENT(wiphy_wdev_evt, rdev_stop_nan,
-- 
2.34.1

