Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207338;
	b=AYuqYMiqBKjWl5nAjIQtoSLurdUCNFc65E7T6EDlR+zWDJLcv/E1dKb7Iu2IMCP6AQsA
	 sXYWPryy6i/3hKqaF+PIfrgWrqMUIkekkCXk5KNm40/bSvEJ+FhmmktH95TVGNYKl1lgx
	 HW8jp7m10aOlHvv+uxmvUrTy27UcpYqWRnRsJst31jOtN85lvWf9T5ympWMPRhlaeuIGo
	 cwePb6WqvscFsxRC/sPV7Cwryl1iuLlw6RD4ATfZCQzRTx/EEieX4nK/5w/I30IKASqYs
	 XOnSUT4Y7wC3FGbanW2/BSS8XPHucSqLVGYiUaltQNm/atbCEFRtY67Z/pUfcd6nxwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=;
	b=qmXb6EaEpo5iufKB3G3CgAgz/ZNwQlsNlFmEnfDf4kVL+Hs62SRCEGyCGENtYemReBZt
	 tXB09BUcFovZbgt2EqHDbOuozMSnEHsEYyhs+lZroJRQ/u1OgHT1RfGKnwChdgrCxqr3t
	 huKPPJUofT27S++2EuIcB5ZJJdJX0A29gwnI74mO7TmM4xkWaPS5y1kfq/U/VOi++6uuu
	 fBB/ej3pTiZAboNNGrv+15T0dAF9+no8TxRqNcf+Rx31dbp1eal+fSgI2KwyTUHwg7igy
	 B8hZgkDP87swO8QXsBYr80rWC4uQwHnLUZxYkLHW0ijlQpU7CrfIRuKNZF/wewPbcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8AxPnUO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By3oie+3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9DC606A331
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9DC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8AxPnUO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By3oie+3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5tH2201528
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:28:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=; b=U8AxPnUOvc1h1ihH
	HC1h51z6ZSaqIS4gmPrQ1KsTISmEQMC7R1rqXa8UhVrVsy62T4Z178UNhyo5sxp0
	zySivciW7+AwmsgVH0hHSfYwtu7lW7scbhmQa1gVPnJkOEAf9qPTxQawEh3KYZYo
	Ss/uHh9PMWXfF1So+OVuL/7ppLk9KcyfcX+ARDj4SKlc4Y5NBQvQsBBJiG7f8yKq
	lIlrAkglGjvtL3jJ5AAbu/cvkubVlHIxULy2qi+6OxA4mkIme8NqeletEvi3KbBt
	Ml5llx+P51K62cBxOvFIcuVz6C1YgwreIYqYM2dds/drtYmIvZVcPnxnc0wtMbMZ
	Dy1JAw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jbm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:28:56 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb869327e7so10192754a12.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207336; x=1796812136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=;
        b=By3oie+3Ibb0DpJR8Bh6PeeJSoABrK6J/fxJMJOgnljrKTSy5VEZ/YVvZzEnVbjlgd
         QHOqBdLhdLWIwAXeanFq9SBImnk5kpv3PbjzQNsl9ZwMOHTzazcK9x/ScHlrlbCaHnHV
         nRdxjaBQb/oH0+9JDLD1d2yabxBilL1jpOHs/cDMrqUjSlY/yOQRPqcPt+RJHyU0m4Xn
         9yxDK2hgLkjVz0hpulkyDuASwgd+mA+MVxTP6UkkYZwwLyLc8I/80mPwTe89OZ5zPDX9
         OTe72BpmmhnnaohcKncur2Hdet5/lb9I/OiwQOKKqMoeVLfeVZ2vPV+sWqiVC94YV6AR
         QC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207336; x=1796812136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khzoLkjzkFjbVbzuke00vr38sk1fWoGcYcDCuE25GRA=;
        b=ky7NTw3kwGL1aepqr+20mO2ADOqramQtfPPBXNO7rcPtwm/hsMvPm8vdXGf403NTS8
         Sl2jv7YF58WCMjRXp1yv6A+6dp/eecp0brMB0ue8qOMtYhX1G+OfgvRPXmrmdqOCCbih
         3B4ywYl6jLUCfMdP4nJprQyelpo4mbuAD1YCbt5E5OlS2q4tZ/R9W7Gyoc5tZFBWDLvO
         bnSgE4uL/5l6wA8qFSjXn/4b9Lng+UTu3cq1BYFpQuPY6eGZ/VShv5ePC67WBqz4aLAZ
         vtIhi17P3LhRuugyr52p6UAExfNe/xpXuG/DtEuq00n9nJcXTeO39/tJvB40aIbIzzLy
         Opyw==
X-Gm-Message-State: APuU4Z9gUfZRhWHyfMU6MYvryK+e+c0V4Og+t0sESmOxbqYwVDYAJEpr
	5JA3HnAyt6qz8mAWb3+6DaFKs3y/eWwTnTF7B2KRfgCgWBdshYlLlzaFmTmolRM3odJ/J1RUhCq
	QCErPO/RJpULN5vDV3xOVcbbMlb1mj0tphhbVgUJslVtFtBY+AH/dtNvIY4qHG5cv4+WH6HG9QF
	CD
X-Gm-Gg: AZFdTZeGGtXQ27AxUtGb6GykxN4NoOU6YyaVmUMoWlGK6fCFOOPD9qzym/wnKp7vZCL
	zFmhtm9+nLEdQ8xjhOdysbWFyvGhzWk+zaAIYE2fKAL0+EEzjGinA+a5DcW9Sfc3H7F+szijzkh
	2wWT22wOFyRHG3K6Yz2yP3nyQyhY0EgCpBqVhJP7Bz1gRuwBPcgs0aizpC+EeLfeNAE5WiLVNh1
	6kAF3DMGZZ7iHFsf8kJROiGWzLb4Ki626DS1gEX0KPoJ3sYZ+QcqoOJjF6ODmPTxwydW1s4O2DV
	FH6uZFP4u9DFrz0f0mkfKUR1k3MPjn8Bj7fif0z2UvivHnAQQ6lG98QapbkHHF4PABnNFkR9cv6
	ZbRdAtSFOzpSkh1v/IjTVtkkgshEf/TRcQ/bjwyrhbISwY+TlQc8PfzI0PbauQluQfWqOWp7i+L
	wtu738kkOCeFZkCkib0ZHD/ZweRZ//ucI+OZWjV8nCWW4KJuFIThOM15l0+puBvCsWcvB0yVg=
X-Received: by 2002:a05:6a21:1b81:b0:40a:4b8e:b986 with SMTP id adf61e73a8af0-40a4b8ec937mr25021564637.5.1796207335802;
        Wed, 02 Dec 2026 02:28:55 -0800 (PST)
X-Received: by 2002:a05:6a21:1b81:b0:40a:4b8e:b986 with SMTP id adf61e73a8af0-40a4b8ec937mr25021538637.5.1796207335301;
        Wed, 02 Dec 2026 02:28:55 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:54 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:05 +0530
Subject: [PATCH wireless-next v5 10/19] wifi: nl80211/cfg80211: add support
 for querying ST context for target AP MLD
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
Message-Id: <20261202-smd-v5-10-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0ff2e9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=qMtX5CwnT_YAnxR0yXwA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: g-o88AZGNRBeSPWg2mCyV5-jlO43xgni
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX4qTgxJIuxrg5
 EA++wOptE/Mw+9diVYbbKfTeVHmJqyd5ZVtEouBb9x2BIBWaxOQB3sN09FHxlO1XjD6dwZNKXqa
 BNSqGR/hyVWwD2wPh4wC7eanyHHsRNA=
X-Proofpoint-ORIG-GUID: g-o88AZGNRBeSPWg2mCyV5-jlO43xgni
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX/Bs3ic1N/tks
 moIGWntMf/tASujFCd7Z+eHh5mWdQytfmUrLFVReZpk9YaJA9Sto8rnB1jKPyls+jGRtq2CdVFt
 X1cNpnZaxsVFvQ4tn/ufp1SfgpdNzEeg3astbWGiA6YUtkODg+d7lOBbEm9xfmzKLvqYh0xoBi/
 dazU1hTGZIQy7MSC4Smyr/ev9hjjOBNz3DwtuHCsY5b3F1QF3FhCOyik4G5FuUL6VFgAeq8WO6K
 uawle7WHhX/qH/bSOvp9Gq1wOcXB/zZVaoo6waKrAmWBVnfTDn8cQb8XIfPkR4/vnWFEUqKHrfK
 73RjPFT2G9kjVbdSkEQesiMfjgoj1wV4tjl6E+sx2+099gxQBq3hFCl467BVBpog96xVtQo19ol
 aJnoE0i6/ICakRhNTq0lqbJMwiWjeAW0Cz7Yu1JPR2Kf7tyHvtUmQ5BZQK7NZTPJ0cQG9eOjgYB
 2aX8bj9q/tNujh6cK2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

During ST, the non-AP MLD that has been prepared with a target AP MLD
may send the ST Execution frame directly to the target AP MLD. In such
scenarios, the target AP MLD should pull the context from the current
AP MLD to program TX and RX queues.

Add nl80211 support to handle NL80211_CMD_GET_ST_CTX, which is sent by
userspace of the current AP MLD on behalf of the target AP MLD. This
command carries the context type to indicate to the drivers which context
needs to be collected. Once the collection is complete, the context is
sent back to userspace as an asynchronous multicast event using
NL80211_CMD_ST_CTX_EVENT with full context data carried in
NL80211_ATTR_ST_CTX.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h  | 20 +++++++++++++
 net/wireless/nl80211.c  | 77 +++++++++++++++++++++++++++++++++++++++++++++++--
 net/wireless/nl80211.h  |  3 ++
 net/wireless/rdev-ops.h | 14 +++++++++
 net/wireless/trace.h    | 26 +++++++++++++++++
 5 files changed, 138 insertions(+), 2 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 5269719c8d15..f07b7064dcb1 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -5411,6 +5411,7 @@ struct cfg80211_smd_transition_info {
  * @set_st_ctx: Set ST context data for the non-AP MLD. @st_info->ctx is freed
  *	immediately after this call returns; drivers must copy @st_info->ctx
  *	if asynchronous processing is required.
+ * @get_st_ctx: Get ST context data for the non-AP MLD.
  */
 struct cfg80211_ops {
 	int	(*suspend)(struct wiphy *wiphy, struct cfg80211_wowlan *wow);
@@ -5818,6 +5819,8 @@ struct cfg80211_ops {
 	int	(*set_st_ctx)(struct wiphy *wiphy, struct wireless_dev *wdev,
 			      const u8 *addr,
 			      struct cfg80211_smd_transition_info *st_info);
+	int	(*get_st_ctx)(struct wiphy *wiphy, struct wireless_dev *wdev,
+			      const u8 *addr, enum nl80211_st_ctx_type type);
 };
 
 /*
@@ -11522,4 +11525,21 @@ struct ieee80211_st_ctx {
 	} ul;
 };
 
+/**
+ * cfg80211_notify_get_st_ctx_done - deliver async GET_ST_CTX result to
+ *	userspace
+ * @wdev: wireless device that handled the request
+ * @sta_addr: non-AP MLD address the context was collected for
+ * @st_info: SMD Transition Info (set @st_info->ctx to NULL to indicate
+ *	failure)
+ *
+ * Sends a multicast %NL80211_CMD_ST_CTX_EVENT reply to userspace (MLME group).
+ *
+ * Return: None
+ */
+void
+cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
+				const u8 *sta_addr,
+				struct cfg80211_smd_transition_info *st_info);
+
 #endif /* __NET_CFG80211_H */
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index f76198cc0e84..ae54b96bc573 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -20282,8 +20282,8 @@ nl80211_put_st_ctx_ba_params(struct sk_buff *msg, unsigned long tid_bmap,
 	return -ENOBUFS;
 }
 
-static int nl80211_put_st_ctx(struct sk_buff *msg,
-			      struct cfg80211_smd_transition_info *st_info)
+int nl80211_put_st_ctx(struct sk_buff *msg,
+		       struct cfg80211_smd_transition_info *st_info)
 {
 	unsigned long dl_tid_bmap, ul_tid_bmap;
 	const struct ieee80211_st_ctx *ctx;
@@ -21166,6 +21166,36 @@ static int nl80211_set_st_ctx(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
+static int nl80211_get_st_ctx(struct sk_buff *skb, struct genl_info *info)
+{
+	struct cfg80211_registered_device *rdev = info->user_ptr[0];
+	struct net_device *dev = info->user_ptr[1];
+	struct wireless_dev *wdev = dev->ieee80211_ptr;
+	enum nl80211_st_ctx_type type;
+	const u8 *addr = NULL;
+	int err;
+
+	if (!rdev->ops->get_st_ctx)
+		return -EOPNOTSUPP;
+
+	if (wdev->iftype != NL80211_IFTYPE_AP &&
+	    wdev->iftype != NL80211_IFTYPE_AP_VLAN)
+		return -EINVAL;
+
+	if (!info->attrs[NL80211_ATTR_MLD_ADDR] ||
+	    !info->attrs[NL80211_ATTR_ST_CTX_TYPE]) {
+		GENL_SET_ERR_MSG(info, "required attributes are missing");
+		return -EINVAL;
+	}
+
+	addr = nla_data(info->attrs[NL80211_ATTR_MLD_ADDR]);
+	type = nla_get_u8(info->attrs[NL80211_ATTR_ST_CTX_TYPE]);
+
+	err = rdev_get_st_ctx(rdev, wdev, addr, type);
+
+	return err;
+}
+
 #define SELECTOR(__sel, name, value) \
 	((__sel) == (value)) ? NL80211_IFL_SEL_##name :
 int __missing_selector(void);
@@ -22108,6 +22138,12 @@ static const struct genl_small_ops nl80211_small_ops[] = {
 		.internal_flags = IFLAGS(NL80211_FLAG_NEED_NETDEV_UP |
 					 NL80211_FLAG_CLEAR_SKB),
 	},
+	{
+		.cmd = NL80211_CMD_GET_ST_CTX,
+		.doit = nl80211_get_st_ctx,
+		.flags = GENL_UNS_ADMIN_PERM,
+		.internal_flags = IFLAGS(NL80211_FLAG_NEED_NETDEV_UP),
+	},
 };
 
 static struct genl_family nl80211_fam __ro_after_init = {
@@ -25304,6 +25340,43 @@ void cfg80211_nan_channel_evac(struct wireless_dev *wdev,
 }
 EXPORT_SYMBOL(cfg80211_nan_channel_evac);
 
+void
+cfg80211_notify_get_st_ctx_done(struct wireless_dev *wdev,
+				const u8 *sta_addr,
+				struct cfg80211_smd_transition_info *st_info)
+{
+	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wdev->wiphy);
+	struct net_device *dev = wdev->netdev;
+	struct sk_buff *msg;
+	void *hdr;
+
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_ATOMIC);
+	if (!msg)
+		return;
+
+	hdr = nl80211hdr_put(msg, 0, 0, 0, NL80211_CMD_ST_CTX_EVENT);
+	if (!hdr)
+		goto nla_put_failure;
+
+	if (nla_put_u32(msg, NL80211_ATTR_WIPHY, rdev->wiphy_idx) ||
+	    nla_put_u32(msg, NL80211_ATTR_IFINDEX, dev->ifindex) ||
+	    nla_put(msg, NL80211_ATTR_MLD_ADDR, ETH_ALEN, sta_addr))
+		goto nla_put_failure;
+
+	if (st_info->ctx && nl80211_put_st_ctx(msg, st_info))
+		goto nla_put_failure;
+
+	genlmsg_end(msg, hdr);
+
+	genlmsg_multicast_netns(&nl80211_fam, wiphy_net(&rdev->wiphy), msg, 0,
+				NL80211_MCGRP_MLME, GFP_ATOMIC);
+	return;
+
+nla_put_failure:
+	nlmsg_free(msg);
+}
+EXPORT_SYMBOL(cfg80211_notify_get_st_ctx_done);
+
 /* initialisation/exit functions */
 
 int __init nl80211_init(void)
diff --git a/net/wireless/nl80211.h b/net/wireless/nl80211.h
index 1e75b38ad88d..075988f03d51 100644
--- a/net/wireless/nl80211.h
+++ b/net/wireless/nl80211.h
@@ -140,4 +140,7 @@ void nl80211_st_execution_response(struct cfg80211_registered_device *rdev,
 void nl80211_st_done(struct cfg80211_registered_device *rdev,
 		     struct net_device *dev);
 
+int nl80211_put_st_ctx(struct sk_buff *msg,
+		       struct cfg80211_smd_transition_info *st_info);
+
 #endif /* __NET_WIRELESS_NL80211_H */
diff --git a/net/wireless/rdev-ops.h b/net/wireless/rdev-ops.h
index 824b606479db..eb555e0c0d6a 100644
--- a/net/wireless/rdev-ops.h
+++ b/net/wireless/rdev-ops.h
@@ -1769,4 +1769,18 @@ static inline int rdev_set_st_ctx(struct cfg80211_registered_device *rdev,
 	return ret;
 }
 
+static inline int rdev_get_st_ctx(struct cfg80211_registered_device *rdev,
+				  struct wireless_dev *wdev, const u8 *addr,
+				  enum nl80211_st_ctx_type type)
+{
+	int ret = -EOPNOTSUPP;
+
+	trace_rdev_get_st_ctx(&rdev->wiphy, wdev, addr, type);
+	if (rdev->ops->get_st_ctx)
+		ret = rdev->ops->get_st_ctx(&rdev->wiphy, wdev, addr, type);
+	trace_rdev_return_int(&rdev->wiphy, ret);
+
+	return ret;
+}
+
 #endif /* __CFG80211_RDEV_OPS */
diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 7806a2edb26f..fbd8068edb93 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -4736,6 +4736,32 @@ TRACE_EVENT(rdev_set_st_ctx,
 		  __entry->dl_tid_bitmap, __entry->ul_tid_bitmap
 	)
 );
+
+TRACE_EVENT(rdev_get_st_ctx,
+	TP_PROTO(struct wiphy *wiphy, struct wireless_dev *wdev, const u8 *addr,
+		 enum nl80211_st_ctx_type type),
+
+	TP_ARGS(wiphy, wdev, addr, type),
+
+	TP_STRUCT__entry(
+		WIPHY_ENTRY
+		WDEV_ENTRY
+		MAC_ENTRY(sta_addr)
+		__field(u8, st_type)
+	),
+
+	TP_fast_assign(
+		WIPHY_ASSIGN;
+		WDEV_ASSIGN;
+		MAC_ASSIGN(sta_addr, addr);
+		__entry->st_type = type;
+	),
+
+	TP_printk(WIPHY_PR_FMT  ", " WDEV_PR_FMT
+		  ", sta=%pM, ST type=%u",
+		  WIPHY_PR_ARG, WDEV_PR_ARG, __entry->sta_addr,
+		  __entry->st_type)
+);
 #endif /* !__RDEV_OPS_TRACE || TRACE_HEADER_MULTI_READ */
 
 #undef TRACE_INCLUDE_PATH

-- 
2.34.1

