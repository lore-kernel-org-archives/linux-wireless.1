Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057532;
	b=rbQ5V1WMtLy3XYNGxA8s0FGQPLcMzI+krdLxxKEzVOpRIVz+LGkIAMmrIEyI3DEa+tI7
	 AT+O+LpaFdMIfbVgn0GpuodEasKFFqj4e0rYTZA0PgkrHm44GBSO/oZ/ioHNAtE7y8gZm
	 yMwZ91HPwATJcNyBo+YNlcizstf179YpinY9J+1pWH2wm9sOo32H+D5bvlMc3Za3uwdlA
	 2d5y8zQjXm/WfzDerQGWE+KXPrp7pYaevP3BVqqMT3jaOZQWA36kXV6c3HkQ+F4EvhZzk
	 /FpwSJpiQ/J2MHTctoIyfSw4YZ0QpWtspNqHtPQc4kJXinB+d7kqzyYQw36cQtXD2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rdgIZHM9qLgCoxlCBNbRVxG9gdB9TLEO25J7vAvlbqg=;
	b=jovUJzATe4q2P07B5KM3VmdUcQLosu7eBNQ+iuU4xgGZKhfx1S7uP926JpK9UNGhE0eZ
	 tU60VQinZZjbfPO7JQ6EPIG9YPgsNq42FCmwo0eTtyeaZ42mmA7SSxf4V5zTyhi5M99zY
	 ZSjygiu5y6akDr1DoqRJw5Nr+ItCNsWyxRAO/JLTjaIZPASIiJUsyIFKKlDho4MrhGdoJ
	 X4AN7vSBNMmiikocWkpHhSQhd9OZ8rzlhYlEXAmUplbZGS4bDruvI3mhmEi20rCleQLge
	 MGl2z9sHi0IIh7dmmWDeuyoCZXZ0W/ekunZS+RuyDB+i/UqxOkp01wvZYqzIMGek2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HR5IcAZ0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S7/Ipl6a";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3B2606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3B2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HR5IcAZ0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S7/Ipl6a
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuQH2696841
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rdgIZHM9qLg
	CoxlCBNbRVxG9gdB9TLEO25J7vAvlbqg=; b=HR5IcAZ0j3GIHfoMqIBn9sIWkcH
	ajE/OmUV9KLiIXIsIM/MwzJxv6TbVJD9nV0wDiXyhudlUzOkslVYy7qeEBnZLmHz
	9fdjdFttF60jnwqd47GSNXoX+w9gkW+Gj6d+Er1dpYgUqhGQuwHJT7vfgf2Wuqqo
	X96u7SrHpdDgZaWYDimPOW/x+GC4U7cmKUdZVOoehRoom83xfwqdVwT0fGTM31SU
	YCBskZs0eqoShDBpQoZTn+QYgUnLyxzShg0rVV8Sigt8Q3FsJ1QhaYneAPyEuGSP
	q5ftroKWrsDtdAQ7K/eJdkNH0aULs3U5G2wfCSptNwwMIuUNPu18q4n2t6Q==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hkp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 16:52:11 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862adf80a1eso10850298a34.2
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057530; x=1796662330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdgIZHM9qLgCoxlCBNbRVxG9gdB9TLEO25J7vAvlbqg=;
        b=S7/Ipl6afMAQB0GT95pE6WEqgEkU9krY7XqisSqTuE3IsAMMQOU2dN+PBT1r7eM3ud
         uAuLQEwDhpPBI4g0AtYKknN/Ge5YiNY3aa/kXUlTcVIdv89ubL+DYmKMgTktHyoeB4I3
         qRrFykFJPNTo5JaTwOI7QhP/PZNs+m/qoQhKadnPd12uVFGL+uuL6jsyygli3Ts68OnI
         xum7S+2ZYBFBbYngW/HiVo/rHu30sbocyrVvJg+rsoSjB4iOgbDL0Yei8wvLyRkNrZwa
         vktPyxMByGLlYRuWL8P5duePsYR8kDbu6T8YbX5oRkmfad7rDZig6rUuPpVwoxmPOsqk
         T70A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057530; x=1796662330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdgIZHM9qLgCoxlCBNbRVxG9gdB9TLEO25J7vAvlbqg=;
        b=gy6flqZhy2I0MDDppJo6GcIVAb96x2DhBDFZyQygLIV28G7qgW5TACTsYrWzJlWZFB
         lGP9RtO4rYVT3leB1xqcBQ5lxFGpXC1BRY34j0BUl30V+mkP6TcIe4PGqNjslGhOqWuT
         NoEMAVNikuDnNJjvVrGZlTcZBBzfFgFPov9DeOvQdCoc3x35YukJ7p2JTreboESapKlJ
         avQ5xz2fAFziWjtU/cDXMs7yNBs0BX0LrHVKbNdTz6arjZQtuME/2W5vpkcDpsV/bZEA
         7rdBycCeOOdqBjtX1bQr9lWod9wdonm94ISPywFUZ73QTtOodHCRn5vfo/MM81tdO4sG
         nWVQ==
X-Gm-Message-State: APuU4Z9YYNgiCeL3K5waqFSeOnjjm+eu+NXKucGFGmYTOYbhAc43YWcn
	K1ncpyp8SQF4x/jGVpHL8yGjsqNO/xWU5w0/D1kk/u3T+/NI0fdGVIfD13Vb2nCtpPo+PZeP/EM
	m6Y8cz/mbxEAkLNP8WcEP02UJfBUh6rc1vtwLkAyBNRqFglmVGiuUiF+Q+/hPG8cevFAsZQ==
X-Gm-Gg: AZFdTZdjZ16N3WHmie1/JlyVfmNPNTYvV3ZKx6AHcnGfKgahWO1at/p2rIYqbMd60NH
	UyiTvzdIRaciedbUbZSfA8eiYhvtHRhLJXoy9HaRri5d3+8sX6lEjL8lnfyJP5qK/bQDPdkHmy8
	cLifEBi8PVkvy/Q/mSE7nheEPdEBDFq1LQE582BnJ35rR6cMzRRFgEiL0UF7smLTjtsTPdoI+QF
	gd5AbEbHpm9WYqppdIj+g/f3teaGK3WysO8NMxcYD9G67YSaJ99wvtZ1Mhz+IAjdzTFc80fQiHN
	cYsgDDrl+vwzd9Or7pj/u24OUH5OSN8RIr7Izgb+bnFyt9k02ed/+WDN8YlybkmQp7Vf0D+Vdt6
	Yfjh9f5g4DzLcuGCqCJf2cez4vJSK/lxmdtiQzhYqAw0541+MPvo58LbyUSWY2I3GFW5vsc1U76
	5sLYPtIYpnyh4=
X-Received: by 2002:a05:6830:681c:b0:861:56d1:a00c with SMTP id 46e09a7af769-863152c5999mr36912081a34.1.1796057530545;
        Mon, 30 Nov 2026 08:52:10 -0800 (PST)
X-Received: by 2002:a05:6830:681c:b0:861:56d1:a00c with SMTP id 46e09a7af769-863152c5999mr36912041a34.1.1796057530060;
        Mon, 30 Nov 2026 08:52:10 -0800 (PST)
Received: from hu-shivbara-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dd6besm23729317a34.11.2026.11.30.08.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:52:09 -0800 (PST)
From: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, kavita.kavita@oss.qualcomm.com,
        vamsin@qti.qualcomm.com, vganneva@qti.qualcomm.com
Subject: [PATCH wireless-next v5 15/21] wifi: nl80211/cfg80211: add support for NDP terminated indication
Date: Mon, 30 Nov 2026 22:21:02 +0530
Message-Id: <20261130165108.3137042-16-shivani.baranwal@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX/Vb/JQHhMGkp
 //WeZPo+cDAmSm3JVlc0LOCfbk7qEBYERLN1g/9axo30HZzx3FQ9ToZ8d4stjiExyDpGeoYu/TZ
 MhznZkvwEKwsv2Xpq1+oJdnqWRaF7N4=
X-Proofpoint-ORIG-GUID: Oj6N_Zn_uinivJr6Ax6voOD3QPEFHeeK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXzwKzTym3e/JG
 C4WtwvDMcp/GCJrE5Xd4HkXYCt8owYhzys67cByBjtNOTzjhAamU/kAC6uP6ovlQQqy7UpRW5ii
 5fjj7dmmvvQuD1C2k+f/AXcL3P1SMyabC9g5uPH7AIScjiYMwRLQ49it2Fm+N4gJdYUpRY2Noel
 XlblLkPV4JwNNH79CvSGwDYBKk1hoyZuhX5aSCpTjpBBHco2SvpOTOLcsJfsOuy4oxgcnuUk0l1
 0J9TjJ8BfNcbsF037hJ++LG9s0FOaPYa24qD8TZuG84Uwpe8SQJZB1zwxzua2MvxbqmfeiTTBAY
 PPp6TNaOvLbDNoqb7evGCVmZUMoUqSoaLhm+vLr0j00SiQjfZpueR11n4dilWlgx5i9FiD9YObj
 YUUWZu62GmfhXwIBC/C3iL6EBW+PR2lZGMHFdGq/fCGTS0aCQQdesb+H+bGBe2/LsYZnzKyE1AH
 WnGMWThFRA9OJhIedUg==
X-Proofpoint-GUID: Oj6N_Zn_uinivJr6Ax6voOD3QPEFHeeK
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0da9bb cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=f4PFuTGElJADBdKDeLsA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

Use NL80211_CMD_NAN_NDP_TERMINATE to notify userspace when an NDP is
terminated. Include the NDP identity and reason, and add the
LOCALLY_GENERATED output flag to distinguish locally initiated
termination from peer-initiated termination.

Add the termination parameter and cfg80211 notification function,
validate and trace the event, and deliver it to the NAN owner or
multicast group.

Signed-off-by: Shivani Baranwal <shivani.baranwal@oss.qualcomm.com>
---
 include/net/cfg80211.h       | 36 +++++++++++++++++++++++
 include/uapi/linux/nl80211.h | 16 +++++++++--
 net/wireless/nl80211.c       | 56 ++++++++++++++++++++++++++++++++++++
 net/wireless/trace.h         | 29 +++++++++++++++++++
 4 files changed, 135 insertions(+), 2 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 93a69f2a8db9..e1ed02e5b371 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4587,6 +4587,25 @@ struct cfg80211_nan_ndp_status_params {
 	u8 transport_protocol;
 };
 
+/**
+ * struct cfg80211_nan_ndp_terminated_params - NAN NDP terminated event
+ *
+ * @peer_nmi: peer NMI address
+ * @ndp_id: NDP ID
+ * @init_ndi: initiator NDI MAC address
+ * @reason: Wi-Fi Aware reason code for termination
+ * @locally_generated: if true, teardown was initiated or detected locally
+ *	(userspace or device) rather than by a peer termination request.
+ *	Includes NDI down/removal, NAN stop, and peer loss.
+ */
+struct cfg80211_nan_ndp_terminated_params {
+	const u8 *peer_nmi;
+	u8 ndp_id;
+	const u8 *init_ndi;
+	u8 reason;
+	bool locally_generated;
+};
+
 /**
  * enum cfg80211_nan_conf_changes - indicates changed fields in NAN
  * configuration
@@ -11782,6 +11801,23 @@ cfg80211_nan_ndp_status(struct wireless_dev *wdev,
 			const struct cfg80211_nan_ndp_status_params *params,
 			gfp_t gfp);
 
+/**
+ * cfg80211_nan_ndp_terminated - notify userspace that an NDP was terminated
+ * @wdev: the wireless device reporting the event
+ * @params: NDP termination parameters
+ * @gfp: allocation flags
+ *
+ * Notify userspace that a NAN Data Path was torn down. Call exactly once for
+ * each established NDP, including teardown due to NDI down/removal, NAN stop,
+ * or peer loss. Only valid when %WIPHY_NAN_FLAGS_OFFLOAD_NDP is set.
+ * The locally_generated field is true when teardown was initiated or detected
+ * locally (userspace or device), and false when the peer initiated it.
+ */
+void
+cfg80211_nan_ndp_terminated(struct wireless_dev *wdev,
+			    const struct cfg80211_nan_ndp_terminated_params *params,
+			    gfp_t gfp);
+
 /**
  * cfg80211_incumbent_signal_notify - Notify userspace of incumbent signal detection
  * @wiphy: the wiphy to use
diff --git a/include/uapi/linux/nl80211.h b/include/uapi/linux/nl80211.h
index 69654a365f83..16326b62e581 100644
--- a/include/uapi/linux/nl80211.h
+++ b/include/uapi/linux/nl80211.h
@@ -1612,7 +1612,13 @@
  *	nested with %NL80211_NAN_NDP_ATTR_ID, %NL80211_NAN_NDP_ATTR_INIT_NDI and
  *	optionally %NL80211_NAN_NDP_ATTR_REASON. The command reply acknowledges
  *	the request; teardown completion is reported asynchronously by the
- *	termination notification.
+ *	termination notification. This command is also used as a notification
+ *	when an NDP is terminated. The notification carries %NL80211_ATTR_MAC
+ *	and %NL80211_ATTR_NAN_NDP with %NL80211_NAN_NDP_ATTR_ID,
+ *	%NL80211_NAN_NDP_ATTR_INIT_NDI, %NL80211_NAN_NDP_ATTR_REASON, and, when
+ *	applicable, %NL80211_NAN_NDP_ATTR_LOCALLY_GENERATED. Exactly one
+ *	notification is sent for each established NDP that terminates, including
+ *	teardown due to NDI down/removal, NAN stop, or peer loss.
  * @NL80211_CMD_NAN_NDP_STATUS: Notification-only event sent to userspace on the
  *	initiator and responder sides when NDP setup finishes, successfully or
  *	not. It carries %NL80211_ATTR_MAC and %NL80211_ATTR_NAN_NDP, including
@@ -8246,7 +8252,12 @@ enum nl80211_nan_conf_attributes {
  *	reason code (%NL80211_ATTR_REASON_CODE). Used for rejection with
  *	%NL80211_CMD_NAN_NDP_RESPOND, setup failure with
  *	%NL80211_CMD_NAN_NDP_STATUS, or termination with
- *	%NL80211_CMD_NAN_NDP_TERMINATE.
+ *	%NL80211_CMD_NAN_NDP_TERMINATE, including its termination notification.
+ * @NL80211_NAN_NDP_ATTR_LOCALLY_GENERATED: output-only flag, present in the
+ *	termination notification when teardown was initiated or detected locally
+ *	(by userspace or the device), rather than by a peer termination request.
+ *	This includes teardown on NDI down/removal, NAN stop, and peer loss; the
+ *	flag is absent when the peer initiated termination.
  * @__NL80211_NAN_NDP_ATTR_LAST: Internal.
  * @NL80211_NAN_NDP_ATTR_MAX: Highest NDP attribute.
  */
@@ -8271,6 +8282,7 @@ enum nl80211_nan_ndp_attributes {
 	NL80211_NAN_NDP_ATTR_QOS_MAX_LATENCY,
 	NL80211_NAN_NDP_ATTR_ACCEPT,
 	NL80211_NAN_NDP_ATTR_REASON,
+	NL80211_NAN_NDP_ATTR_LOCALLY_GENERATED,
 
 	/* keep last */
 	__NL80211_NAN_NDP_ATTR_LAST,
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 580252bb001c..9d557e16aec8 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -19170,6 +19170,62 @@ cfg80211_nan_ndp_status(struct wireless_dev *wdev,
 }
 EXPORT_SYMBOL(cfg80211_nan_ndp_status);
 
+void
+cfg80211_nan_ndp_terminated(struct wireless_dev *wdev,
+			    const struct cfg80211_nan_ndp_terminated_params *params,
+			    gfp_t gfp)
+{
+	struct wiphy *wiphy = wdev->wiphy;
+	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
+	struct nlattr *ndp_attr;
+	struct sk_buff *msg;
+	void *hdr;
+
+	if (WARN_ON_ONCE(!params->peer_nmi || !params->init_ndi ||
+			 !params->ndp_id ||
+			 wdev->iftype != NL80211_IFTYPE_NAN ||
+			 !(wiphy->nan_capa.flags &
+			   WIPHY_NAN_FLAGS_OFFLOAD_NDP)))
+		return;
+
+	trace_cfg80211_nan_ndp_terminated(wiphy, wdev, params);
+
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, gfp);
+	if (!msg)
+		return;
+
+	hdr = nl80211hdr_put(msg, 0, 0, 0, NL80211_CMD_NAN_NDP_TERMINATE);
+	if (!hdr)
+		goto nla_put_failure;
+
+	if (nla_put_u32(msg, NL80211_ATTR_WIPHY, rdev->wiphy_idx) ||
+	    nla_put_u64_64bit(msg, NL80211_ATTR_WDEV, wdev_id(wdev),
+			      NL80211_ATTR_PAD) ||
+	    nla_put(msg, NL80211_ATTR_MAC, ETH_ALEN, params->peer_nmi))
+		goto nla_put_failure;
+
+	ndp_attr = nla_nest_start_noflag(msg, NL80211_ATTR_NAN_NDP);
+	if (!ndp_attr)
+		goto nla_put_failure;
+
+	if (nla_put_u8(msg, NL80211_NAN_NDP_ATTR_ID, params->ndp_id) ||
+	    nla_put(msg, NL80211_NAN_NDP_ATTR_INIT_NDI, ETH_ALEN,
+		    params->init_ndi) ||
+	    nla_put_u8(msg, NL80211_NAN_NDP_ATTR_REASON, params->reason) ||
+	    (params->locally_generated &&
+	     nla_put_flag(msg, NL80211_NAN_NDP_ATTR_LOCALLY_GENERATED)))
+		goto nla_put_failure;
+
+	nla_nest_end(msg, ndp_attr);
+	genlmsg_end(msg, hdr);
+	nl80211_send_nan_ndp_event(wdev, msg, gfp);
+	return;
+
+nla_put_failure:
+	nlmsg_free(msg);
+}
+EXPORT_SYMBOL(cfg80211_nan_ndp_terminated);
+
 static bool nl80211_nan_is_sched_empty(struct cfg80211_nan_local_sched *sched)
 {
 	if (!sched->n_channels)
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 1b41af59d40e..71488140a9ad 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -4846,6 +4846,35 @@ TRACE_EVENT(cfg80211_nan_ndp_status,
 #undef CFG_NDP_STATUS_FMT_2
 #undef CFG_NDP_STATUS_FMT_3
 
+TRACE_EVENT(cfg80211_nan_ndp_terminated,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev,
+		 const struct cfg80211_nan_ndp_terminated_params *params),
+	TP_ARGS(wiphy, wdev, params),
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		__array(u8, peer_nmi, ETH_ALEN)
+		__field(u8, ndp_id)
+		__array(u8, init_ndi, ETH_ALEN)
+		__field(u8, reason)
+		__field(bool, locally_generated)
+	),
+	TP_fast_assign(
+		WIPHY_ASSIGN;
+		WDEV_ASSIGN;
+		memcpy(__entry->peer_nmi, params->peer_nmi, ETH_ALEN);
+		__entry->ndp_id = params->ndp_id;
+		memcpy(__entry->init_ndi, params->init_ndi, ETH_ALEN);
+		__entry->reason = params->reason;
+		__entry->locally_generated = params->locally_generated;
+	),
+	TP_printk(WIPHY_PR_FMT ", " WDEV_PR_FMT
+		  ", peer_nmi: %pM, ndp_id: %u, init_ndi: %pM, reason: %u, locally_generated: %d",
+		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->peer_nmi,
+		  __entry->ndp_id, __entry->init_ndi, __entry->reason,
+		  __entry->locally_generated)
+);
+
 TRACE_EVENT(cfg80211_incumbent_signal_notify,
 	TP_PROTO(struct wiphy *wiphy,
 		 const struct cfg80211_chan_def *chandef,
-- 
2.34.1

