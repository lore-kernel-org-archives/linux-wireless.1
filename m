Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207333;
	b=NT6BauEGhzM8GF0EB2CS+fNOfQ/QrfwAJ1uPMS5t3Axm+vEi9gYn1EJzkLNo4fKPQSr7
	 nVTCPbSZC/xssRS0cV5ctGeRNbHTbBW1Pxj1e/k106JOuChXMwAQiFJDbUxPa/UIuw1HB
	 6bEPnccg366OQ4aez5vgU0QwekE1leYD8OSzxmETSm117Erirnd7KWO9GbyvXqIbZ+Y8T
	 gxR7KqPcKNmCTqhAzmNx3RIPFbS857Id9vqRW+dUSKPv/cFbAe6w6y3yJXcXlQdasSP+f
	 WOzpxZakFE6jYwybMlRI8V5jn1maGKTjA9U2rgKpojmbjcU4t2iKDBmqdbfR4HQy2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=;
	b=q3cwgLIHM8Fe78yqOV6Lqzo2VaB1FcYA+NwuEJQaGLe+M+DWYWu8M1KWA6XxOmyJYE5M
	 6AngnlrNExajR9quORoQSFJjR4h239f2CPka6qVRKv0UnMK98482WAzD3pLL6KRIaV+PL
	 NQraiQWxt1yFFFQ16t+L/haQgaFTOxyZkON+vZvWc9Df6+jgONINVxWqmBiZpFDm523MB
	 lHd5WrsNb7PnmZaAruXEBRmKfJCA8P9ZUWwCVFMKoZU3gj51RyX3WICikpYpix5gbCbQ3
	 TOWSemdsGxFMj/DRByXeFJNqigfkgqSf33k6EVquUW67/OX+/JhooOAFIw0n/Quk1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NwNcxlil;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsYtw1qz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A846C606A338
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A846C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NwNcxlil;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsYtw1qz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4O23576202
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=; b=NwNcxlil7Tolc9FI
	QO6JhQQzPmhDuMbvG7CtTRA8Pwexkao2UPiHtSpv4wjIoHw43aMkTaJlvJgHsuOk
	FM9xAdAqF0gSGcAvdjq4u0SR4ko+Ja7Nos80Im4jwGQdm+f8QRKRMMUcBdSSLy2i
	hgwqoZB5o0sGYpdW9+PdAyZLIotjNdmNK/hvVOdUAC5DicWj2DlxNJilMgbe4pdt
	pxLp6wTVxdmn83UtpBgxTwxs22pJ7UZrGuDU3OdiywanNAl7rkwK2w6STcM6Gqjv
	3ilYdYhPRAlbX2mH9XvFLdG2LNqqfrKmG7MDejPnPSWSEZXDnSFxMjDxyP/clHyk
	Os/pNg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3fa0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:28:51 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so8650236b3a.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207331; x=1796812131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=;
        b=dsYtw1qzVtWDR/k9ElnBaSXSOh8i/npHYgqQG/xtRCMa4NcfDsxBtvB4ZkZDPtIWjM
         w0j08CcRITPF40j6GmDk9gHrMZ57kikGLpzVjUI6Yio/2SXzbh8EfI6adXVLIaWqvE6y
         nxjtnhdp6/nLHmy7Oibh2yumBZ7REjjzPAxSyeaOgAVoM3KzJEF/y0cvz4OnrcE+HZcW
         sIDKZ4m9GzkaL4zFrQEXXQ51nDBy+ziSQtF+y118sWVUkOoMgIuWe9SrnbRQ+xZrZ/nU
         VMMFsTcajDdYFdDv0Gpx9eC5UJxBLamRwynN6zeL3RG9xH6Q26/CfMpmSpwo5Um/B8H9
         1hug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207331; x=1796812131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VnYh72yARC7XQQYoR5/UE/5vJH3NClhcWH3nqizIU3A=;
        b=PvbmfB36nppgWFBJY9/5hEg+gAT2Ezw9zb4B05lIx/HNN0vsGJ15Mpy/aacgP+nCbu
         POystmub6sKYxFXUFbNIpr0v+TWdpDccXKO958vT0zacovlRtPpPFmGa6X5unTDPl4t+
         mqm3fF66iTPv4q6ZbWkgKVVhO/EO/QhD2MFUt/AxFW5JOna3OEuLWEWJ5PG/ieYoB5Lt
         K/GSivG5vRttE3RDxaqs5h/N8erTqpjvbQB/mDuE5MXakgNUcACvGSuHPrxawbHirzQz
         CiIOlEr3xeuka2dwtIFLtfR4ZFow86qCAmuVjS8YfZcCwg5yGAEVlZWdQPaZAMVWO1sp
         Z7kw==
X-Gm-Message-State: APuU4Z+Gugy6SkVmO6rH0wL5QGTrkxgJS5HMS3jXuAc/tnKIcqccjD7l
	9sNXRQBseXMz7KHc0TC7QOoQnUrCiL1yzTeIUpLEQ/QCWILSgwuyFTDBndeyZDHa0zdM9dBfSmG
	XlE+cgEo/2JOMdnM8Gt6bIVi4vw/AcNifUdGu8+CtLDGGQ9Ah9OLPg9DTydPNAcUUooOY
X-Gm-Gg: AZFdTZc85X2HtVsE1BSjNjT8lC5lwB/IerOR3XBW2qQqq9xRLfkn1894eSKIZDWtoAz
	R9kar76cow7r9Ti5HPrNGEGaKmNBgdQ6Fy6qPWZp699u1aJLyT2zCCBmVIAZ3If/c3aQKxLOBQz
	QZ9HwzrTKbFrSr9kFMRPLiRePLrmN2Z3c6qi9DJ2hfTdZHTqH2/PVwhHnf57ZjVH6t3/iSG8v0g
	MyjrGL9wOS0UwLQhXhTcGJQm2n10yPZK1TESesgn1rgBD6YaXXQwzwTo3dVeQMsvofEzpGPpNwO
	s0TKt1f3JPAkvW8bHBfCiqbE9nn+U7cof3h66u/G1zpo2sklKLKYO0g0D4LI/bDLdXr5Isc4GCr
	nPl8GBmmbchwf2wxJUEoFQUxapcxUVuIGU0so0GdKDQCn/3PG6eqKcORBtXFhMLoXg7IMQpedsf
	5LNVVaIcPeEa/H1Kbix9nDAOVLrCM9mye6p6fVfJ+Xr7qei3c8r2MS6jZmPkZw+CYGvbSmRZI=
X-Received: by 2002:a05:6a20:4324:b0:3e2:3392:53e7 with SMTP id adf61e73a8af0-40146120271mr48901825637.0.1796207331068;
        Wed, 02 Dec 2026 02:28:51 -0800 (PST)
X-Received: by 2002:a05:6a20:4324:b0:3e2:3392:53e7 with SMTP id adf61e73a8af0-40146120271mr48901804637.0.1796207330598;
        Wed, 02 Dec 2026 02:28:50 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:50 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:03 +0530
Subject: [PATCH wireless-next v5 08/19] wifi: nl80211/cfg80211: pack ST
 dynamic context along with frame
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
Message-Id: <20261202-smd-v5-8-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0ff2e3 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=vjvB7QJ96f-jR8mT8NUA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: r2oq05ON9nbAMhS6u3_Tx8zzx95wjl6g
X-Proofpoint-ORIG-GUID: r2oq05ON9nbAMhS6u3_Tx8zzx95wjl6g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX5ArGbECT8pUQ
 J1gQzr9jm1MFPFpMTAO/ADbFgKV476cu1ZcVOIhpY457kBt22QWMUfzyoF5bxzy7RZenCKh8mGi
 uA+km4Gfcq5pOOnd3vJMsUbVRrSD2f8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX8Ceghm5iJlSg
 mtN1H/q6z1n1GGNgx/6MyXQiN6y1XFnLTnJ1MhnYD3+NhuTJDLosKxYvuofiG6p2Q8948AkYzZu
 RHInQVf46nrIz2c6KGrleghZqWBLx1K3nwjg9UHem56vv/KE0h0deLJ6dmD7Yq8DGQPfjm39Slq
 NldOg+uDtXmu6pInExmN7igPGarwAJbZP8wU8yUggMZsIQ/kaB81IIb47Dk4Gl9TPVLhhp4pvxz
 5TC1cHX6ovtkhdTi2lk+vcmxfT7ptC/UxKsIzUQzL6z1r0oGvocMTEo37KI0CnfusKV9Z/LW1pp
 pbrnOfYwZCcYdNlhzIE7QwKfCiNVKWCfqlXqAVXDW7LlbrXpsdImXBQRzhnQ4u7esTu8Gwdt/re
 6Mstq7WVEeNortmuBLRwCcukicHYWxsfCTm1iyr4LtziwYnOQzf9+REaQ7+kLn33Njnc5wF4TMx
 Ab5QLgRL0NpNznVr+hg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

While packing the received management frame in nl80211_send_mgmt() to
send to userspace, nest the ST dynamic context along with the frame
message. This shall be used by userspace to transport the context to the
target AP MLD for programming the dynamic state of the STA session for
seamless roaming as part of ST.

Suggested-by: Jouni Malinen <jouni.malinen@oss.qualcomm.com>
Co-developed-by: Aditya Sathish <asathish@qti.qualcomm.com>
Signed-off-by: Aditya Sathish <asathish@qti.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/cfg80211.h |  13 ++++
 net/wireless/nl80211.c | 191 ++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 203 insertions(+), 1 deletion(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 8df01cc53274..ade029268548 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -4926,6 +4926,17 @@ struct mgmt_frame_regs {
 	u32 global_mcast_stypes, interface_mcast_stypes;
 };
 
+/**
+ * struct cfg80211_smd_transition_info - SMD Transition info
+ *
+ * @ctx: Dynamic context to be transferred as part of ST
+ * @type: Type of ST indication
+ */
+struct cfg80211_smd_transition_info {
+	struct ieee80211_st_ctx *ctx;
+	enum nl80211_st_ctx_type type;
+};
+
 /**
  * struct cfg80211_ops - backend description for wireless configuration
  *
@@ -9740,6 +9751,7 @@ void cfg80211_conn_failed(struct net_device *dev, const u8 *mac_addr,
  * @rx_tstamp: Hardware timestamp of frame RX in nanoseconds
  * @ack_tstamp: Hardware timestamp of ack TX in nanoseconds
  * @no_sta: set if no station is known for the frame (relevant for MLD)
+ * @st_info: SMD Transition data
  */
 struct cfg80211_rx_info {
 	int freq;
@@ -9752,6 +9764,7 @@ struct cfg80211_rx_info {
 	u64 rx_tstamp;
 	u64 ack_tstamp;
 	bool no_sta;
+	struct cfg80211_smd_transition_info st_info;
 };
 
 /**
diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 3e51ce0155d3..bf81d67f42ac 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -20234,6 +20234,191 @@ static int nl80211_abandon_st(struct sk_buff *skb, struct genl_info *info)
 			       info->attrs[NL80211_ATTR_LOCAL_STATE_CHANGE]);
 }
 
+static int
+nl80211_put_st_ctx_ba_params(struct sk_buff *msg, unsigned long tid_bmap,
+			     const struct ieee80211_st_ctx_ba *ba_tids,
+			     bool dl)
+{
+	struct nlattr *ctx_ba;
+	u8 tid;
+
+	ctx_ba = nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_BA_PARAMS);
+	if (!ctx_ba)
+		return -ENOBUFS;
+
+	for_each_set_bit(tid, &tid_bmap, IEEE80211_ST_CTX_NUM_TIDS) {
+		const struct ieee80211_st_ctx_ba *ba = &ba_tids[tid];
+		struct nlattr *tid_ba = nla_nest_start(msg, tid + 1);
+
+		if (!tid_ba)
+			goto nla_fail;
+
+		if (nla_put_u16(msg, NL80211_ST_CTX_BA_ATTR_BUFF_SIZE,
+				ba->buffer_size) ||
+		    nla_put_u8(msg, NL80211_ST_CTX_BA_ATTR_POLICY,
+			       ba->ba_policy) ||
+		    (ba->amsdu_supported &&
+		     nla_put_flag(msg,
+				  NL80211_ST_CTX_BA_ATTR_AMSDU_SUPPORT)) ||
+		    nla_put_u16(msg, NL80211_ST_CTX_BA_ATTR_TIMEOUT,
+				ba->timeout) ||
+		    (ba->ext_no_frag &&
+		     nla_put_flag(msg, NL80211_ST_CTX_BA_ATTR_EXT_NO_FRAG)) ||
+		    nla_put_u8(msg, NL80211_ST_CTX_BA_ATTR_EXT_FRAG_LEVEL,
+			       ba->extfrag_level) ||
+		    (dl && nla_put_u16(msg, NL80211_ST_CTX_BA_ATTR_WINSTARTO,
+				       ba->winstarto))) {
+			nla_nest_cancel(msg, tid_ba);
+			goto nla_fail;
+		}
+
+		nla_nest_end(msg, tid_ba);
+	}
+
+	nla_nest_end(msg, ctx_ba);
+	return 0;
+
+nla_fail:
+	return -ENOBUFS;
+}
+
+static int nl80211_put_st_ctx(struct sk_buff *msg,
+			      struct cfg80211_smd_transition_info *st_info)
+{
+	unsigned long dl_tid_bmap, ul_tid_bmap;
+	const struct ieee80211_st_ctx *ctx;
+	struct nlattr *st_ctx, *dl, *ul;
+
+	/* ST Type */
+	if (nla_put_u8(msg, NL80211_ATTR_ST_CTX_TYPE, st_info->type))
+		goto nla_fail;
+
+	st_ctx = nla_nest_start(msg, NL80211_ATTR_ST_CTX);
+	if (!st_ctx)
+		goto nla_fail;
+
+	ctx = st_info->ctx;
+
+	/* Build DL context */
+	dl_tid_bmap = ctx->dl.valid_tid_bmap;
+
+	dl = nla_nest_start(msg, NL80211_ST_CTX_ATTR_DL);
+	if (!dl)
+		goto nla_fail;
+
+	if (!ctx->no_dl_sn_transfer) {
+		struct nlattr *dl_sn =
+			nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_SN);
+		u8 tid;
+
+		if (!dl_sn)
+			goto nla_fail;
+
+		for_each_set_bit(tid, &dl_tid_bmap,
+				 IEEE80211_ST_CTX_NUM_TIDS) {
+			struct nlattr *tid_sn = nla_nest_start(msg, tid + 1);
+
+			if (!tid_sn ||
+			    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_SN_PER_TID,
+					ctx->dl.sn[tid]))
+				goto nla_fail;
+
+			nla_nest_end(msg, tid_sn);
+		}
+		nla_nest_end(msg, dl_sn);
+	}
+
+	if (ctx->pn_valid &&
+	    nla_put(msg, NL80211_ST_CTX_INFO_ATTR_DL_PN,
+		    IEEE80211_CCMP_PN_LEN, ctx->dl.pn))
+		goto nla_fail;
+
+	if (ctx->ba_params_valid &&
+	    nl80211_put_st_ctx_ba_params(msg, dl_tid_bmap, ctx->dl.ba, true))
+		goto nla_fail;
+
+	if (!ctx->no_dl_sn_transfer && ctx->mgmt_tid_valid &&
+	    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_MGMT_SN, ctx->dl.mgmt_sn))
+		goto nla_fail;
+
+	nla_nest_end(msg, dl);
+
+	/* Build UL context */
+	ul_tid_bmap = ctx->ul.valid_tid_bmap;
+
+	ul = nla_nest_start(msg, NL80211_ST_CTX_ATTR_UL);
+	if (!ul)
+		goto nla_fail;
+
+	if (!ctx->no_ul_sn_transfer) {
+		struct nlattr *ul_sn =
+			nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_SN);
+		u8 tid;
+
+		if (!ul_sn)
+			goto nla_fail;
+
+		for_each_set_bit(tid, &ul_tid_bmap,
+				 IEEE80211_ST_CTX_NUM_TIDS) {
+			struct nlattr *tid_sn = nla_nest_start(msg, tid + 1);
+
+			if (!tid_sn ||
+			    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_SN_PER_TID,
+					ctx->ul.sn[tid]))
+				goto nla_fail;
+
+			nla_nest_end(msg, tid_sn);
+		}
+		nla_nest_end(msg, ul_sn);
+	}
+
+	if (ctx->pn_valid) {
+		struct nlattr *ul_pn =
+			nla_nest_start(msg, NL80211_ST_CTX_INFO_ATTR_UL_PN);
+		u8 tid;
+
+		if (!ul_pn)
+			goto nla_fail;
+
+		for_each_set_bit(tid, &ul_tid_bmap,
+				 IEEE80211_ST_CTX_NUM_TIDS) {
+			struct nlattr *tid_pn = nla_nest_start(msg, tid + 1);
+
+			if (!tid_pn ||
+			    nla_put(msg, NL80211_ST_CTX_INFO_ATTR_UL_PN_PER_TID,
+				    IEEE80211_CCMP_PN_LEN, ctx->ul.pn[tid]))
+				goto nla_fail;
+			nla_nest_end(msg, tid_pn);
+		}
+		nla_nest_end(msg, ul_pn);
+	}
+
+	if (ctx->ba_params_valid &&
+	    nl80211_put_st_ctx_ba_params(msg, ul_tid_bmap, ctx->ul.ba, false))
+		goto nla_fail;
+
+	if (ctx->mgmt_tid_valid) {
+		if (!ctx->no_ul_sn_transfer &&
+		    nla_put_u16(msg, NL80211_ST_CTX_INFO_ATTR_MGMT_SN,
+				ctx->ul.mgmt_sn))
+			goto nla_fail;
+
+		if (ctx->pn_valid &&
+		    nla_put(msg, NL80211_ST_CTX_INFO_ATTR_UL_MGMT_PN,
+			    IEEE80211_CCMP_PN_LEN, ctx->ul.mgmt_pn))
+			goto nla_fail;
+	}
+
+	nla_nest_end(msg, ul);
+
+	nla_nest_end(msg, st_ctx);
+
+	return 0;
+
+nla_fail:
+	return -ENOBUFS;
+}
+
 #define NL80211_FLAG_NEED_WIPHY		0x01
 #define NL80211_FLAG_NEED_NETDEV	0x02
 #define NL80211_FLAG_NEED_RTNL		0x04
@@ -23157,7 +23342,7 @@ int nl80211_send_mgmt(struct cfg80211_registered_device *rdev,
 	struct sk_buff *msg;
 	void *hdr;
 
-	msg = nlmsg_new(100 + info->len, gfp);
+	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, gfp);
 	if (!msg)
 		return -ENOMEM;
 
@@ -23193,6 +23378,10 @@ int nl80211_send_mgmt(struct cfg80211_registered_device *rdev,
 	     nla_put_flag(msg, NL80211_ATTR_FRAME_NO_STA)))
 		goto nla_put_failure;
 
+	if (info->st_info.ctx &&
+	    nl80211_put_st_ctx(msg, &info->st_info))
+		goto nla_put_failure;
+
 	genlmsg_end(msg, hdr);
 
 	return genlmsg_unicast(wiphy_net(&rdev->wiphy), msg, nlportid);

-- 
2.34.1

