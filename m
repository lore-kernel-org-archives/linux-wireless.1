Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207352;
	b=1vk+xHSFWEhy80ae5gqIQRPPhwN69u+RXCDpKGhUpDfXzZ91qh9z55BPJ8FiklvopAL6
	 bewKvrHGax0QTHszLZXZjuJM2Q9rKkl7G4hwbuY91zIkzFBD2WXGUNqBbvF9PdYFyW7u3
	 htNL4oRIO9JRd6boZvwGChppkrbNvvQnNrzohA/VbfMyFUzsiB7ldd2g7TFVqepKGANXa
	 FUljLSKuudcFQ40Q3s2Ocrd4196F9iH+Ejp5oPihYzosaqLb5lwKwPXYN5WVPipSsguyZ
	 GP+J38bspSM4DBCy+KQXc2m9qeU4RdZjDkjMmeWtnMufWrgfQoW2RzU8TZTZGHqf0Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qxv7CNZSwhvE8LlGH64ALmwyZuASIv8eUUKq+KUzF9Y=;
	b=MiGAGv0V1edhr1USITgBjh7H8Ehbz+IbdiBqM1lOFfo2mq0oH5kexaSS4GsvByx3vgNX
	 Vsmbp38abaWO6E5n0xT3U0vsoXrzPLw2xQP7A56dHtPQ0n4nTjTSGvG11BwKGkZCRxnTx
	 nSa0jdWFWio/RLq06V81Ern1PTQb4zKroyTfJRdfadZ9FQH+WT7y+BSiRTW7DhDPBudV+
	 9BF6FrCQVDnZhLJzr+EXXxMa7QTxCPNbkQ7di9D+9VzPFoYjrughaKgVCx33wVdXRTEdH
	 kgEDIfHd1nRuqM7xKoFUyAA17DdubGbhnuVse0ZXCR5fDA2UM0hcnnU5Ynqlh0vAOxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Q+M3/4wu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjAmAfWp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A12606A33F
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 10:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A12606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q+M3/4wu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjAmAfWp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9Jm018889
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 10:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qxv7CNZSwhvE8LlGH64ALmwyZuASIv8eUUKq+KUzF9Y=; b=Q+M3/4wuBEitjBGO
	Xr+VIYgPdFOgFLL68Ze+f07b/QtQ5EpvLem0OZlxb8JdmDabfNKxm1FG5Yrjj4h9
	ND7OKNBNwKraaXBhTbEaZHJN1ZQ3PnfcIREwmqitBh+tOaf78NCEVAtdFZdaKhX/
	Bp91H6FzPDPLAWcWE+NlKTdvhozN2uAysiOk6a4JT0+ukVL5N57ayOPqojdpMwDe
	13HzW26TLVILePkDr81Qx0P11FOhhMcpK84XHfUBMLpHGWGnF2+BT1YE5Ycl5ypV
	B19U+Cn4dlM+kx0TFzvi++15FkPGe/+Pgy+otQXxg5qgV3YOHbZDFN99qRrJvvxM
	mP7LIw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b298-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 10:29:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0688a43d3so9673282b3a.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 02:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207350; x=1796812150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxv7CNZSwhvE8LlGH64ALmwyZuASIv8eUUKq+KUzF9Y=;
        b=DjAmAfWpItb1+8HjQKrCRfEQxzYeoOOWjDqvsbbdceprVUV/kv862dZYJmvpShOBaZ
         yFHiZ+Iyi9ctC1vWvCgwTeV0Aibb2NizKQNBzWkZEouqHzvvy8G9BLZSTgPbwmMYqMvs
         ZDvtF6c8GyQ6bBvmJQ24KzLku8jrLEHGYwi8NWhHpkxsq6yVXl4xl/9+b6l26H8k+JoG
         GlNrxscLshI2YHGwSTVnU8aucg5LSosH5h2mNjpkWwvU/s3a9C08NXJUmJPySTzPtKn8
         yN0E1Mxck28FYnEj//Gv10YqKNQVWsg7tTQBQLJVclr5YTBJGBsytOP/n9Sqjvb4l8XM
         VihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207350; x=1796812150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxv7CNZSwhvE8LlGH64ALmwyZuASIv8eUUKq+KUzF9Y=;
        b=BpPp9gbsT3bLq5l9gsW7v3FvG0Q/wBm0Z9dWGbdnl29a/bU7ooTgZg1REknCcwTi52
         TGXukm3DS2AE9Uhu7xkAqHnQBJCOiCHW7QGgAPwsIBKy6lIUmCBKB75DgqBRt6x6fsZm
         in1fN9w7e5iCfrcz+BySNfqaUjC1ADAJ6ReJUziaivYva9mktR9l0JAhKMrxfjOW333k
         hXFG561qZPoGH9rUWJzkyuN/YNOVPg+u8Nan3YdY/pz5vMNhZRZUFNVskWqYCsiRrw8y
         O4FuoPWB1aUQlRG69IjBcoK2DAyFMcDPiRuDHi0QzRgY6UaGIPOmZjAyQQ/kvTUddQE9
         ITcQ==
X-Gm-Message-State: APuU4Z+r5U4IlYHDVoEzvQlzDVaRCsTo2K2wbAXnIn9hpbxJOIzAV+97
	JHI66oI0K/U1EzVzK0dMTi1a70md5xqLN5jGvh5TmLl8lPrLjwfpOFUBwxXFgq/QRWzQ7PdpDhP
	FnQEbqpqmwTJvCjWyLhmjSwc8pRSZWgDpYHir+Jv9GO6hRAfoGC8vcpjxMkkce0rx1pwYQyYSSJ
	U7
X-Gm-Gg: AZFdTZdbG8uADMY/BT/AM8QHD3ZYbMdDZRFihW7cdBMXw9TKl8/frTWta3mQJLRfrNz
	/hzE+kgiD5ZOLb1hJp/BJXSVOICotxeKW0ePe9YuDeqg847Kw21uAxUhOlLoJUBDWEfZX3YiOat
	q5zQJUAk/Yb9BQRH9yBIyB+eWpQ4J+K1M/07HcYIYmZT/tGzboSquUueJrCq+VTewtah2L3ZfjX
	QbESR2jL79P2w1QYimw4ztvqwDTqIpVPUiiHY3kX5+b9+/FDhYwyyYwr7Sf9WVO99S7XusP23me
	b9pbvrcLn6tWe5mOJswKZGdKkktpFO+mS1eq58a03ZM4iK9v15JXxjD0qnEIBQsBM2TaAV4RYEk
	dzaog0RikWeE2IPwDBNUv0XRA1d/V4UNdM6UBYFgiZqdnyiUcddjBLr7go/Pr4DBwC4nKQHh3tu
	dzVJrk2lMGp4iucNW2m5K9rQFq32zl/ew956U4YO41MIvEQlnLYbXO7bbIA7FLUCoHTfxBQyE=
X-Received: by 2002:a05:6a21:7988:b0:3fa:84a8:fade with SMTP id adf61e73a8af0-4014e4535e5mr32673251637.49.1796207349668;
        Wed, 02 Dec 2026 02:29:09 -0800 (PST)
X-Received: by 2002:a05:6a21:7988:b0:3fa:84a8:fade with SMTP id adf61e73a8af0-4014e4535e5mr32673236637.49.1796207349157;
        Wed, 02 Dec 2026 02:29:09 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:08 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:11 +0530
Subject: [PATCH wireless-next v5 16/19] wifi: mac80211: handle UHR Link
 Reconfiguration frame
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
Message-Id: <20261202-smd-v5-16-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX1EVPuLH4EgVu
 fJQtCJT/kiCnw5fZMdNvX15Z3MhdXiYMzlNYuxlgwvInBLLYqVRFxVo6S6teBdg0lRR/wVnBAEk
 Cbu0nqO0X4OBpchxWlLXIiWcNEjOkmURiBpxvl9DE65kEuTgLtRv0XCGEllykXSdGu5+8lEnWpD
 O+yBJAIjZ9vETHMYM2mIHP9yqslrtoE8eIyudw/6ELNHNNDReWZ5L+31ue1ZvMuG+YrqUk8DIAz
 Pvx41d0HycVeicqroMW35ucCKlQJLJnQu4PgTC820g2w2IkSP6oxbnAmQIMUB8jgnZzLPQkmj4w
 +blnc1vjNlkJvzhkfueCVo46mP0WcR4dOstlMaxP1Bo1pWTCy+9mZ8ur4opl3WhnUqNz8DXlntG
 2GeuchwP1VLEMLLeuPnVpUsYj0+CmtHWjZQfy0pi1J7N5hKsvnswS+MsyWp6iGphAU8PWap4Msy
 luY5CAwmX8cuzQfdbQw==
X-Proofpoint-GUID: QWssA0OQArw3y679glDN2NIVuWf5fg3R
X-Proofpoint-ORIG-GUID: QWssA0OQArw3y679glDN2NIVuWf5fg3R
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0ff2f6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=mmNMiK8mH_XHg-uE2pIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX0WC1BjzCA4Rx
 Jn1Wo0kiPxYi7q4tTMhxRBY4w/TLTfsvnYom8oXGK1TaNMtNgo05zSBqlW37EnzmKrGO9expnr7
 7LIZJSEhevon610p8BTXdMXQWXP8O6c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

A UHR Link Reconfiguration Request frame (ST Preparation or Execution)
triggers SMD Transition on the current AP MLD. Userspace needs reporting
of the STA's dynamic context along with such frames so that the same can
be transported to the target AP MLD for setting up the STA TX and RX
queues.

Reserve a field in ieee80211_rx_status that enables drivers to attach
the STA's dynamic context to the corresponding frame. Since the maximum
possible context can grow too big, attach the pointer to the context to
the frame. Add handling for UHR ST Preparation and Execution Request
frames so that the associated context is propagated through cfg80211 and
nl80211 for userspace reporting.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/mac80211.h     | 10 +++++++++-
 net/mac80211/ieee80211_i.h |  2 ++
 net/mac80211/rx.c          | 36 ++++++++++++++++++++++++++++++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 63de0df466dd..be8406bb0d73 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1733,6 +1733,10 @@ enum mac80211_rx_encoding {
  * @ack_tx_hwtstamp: Hardware timestamp for the ack TX in nanoseconds. Only
  *	needed for Timing measurement and Fine timing measurement action frames.
  *	Only reported by devices that have timestamping enabled.
+ * @st_ctx: Pointer to IEEE P802.11bn SMD Transition context information.
+ *	Only needed for ST Preparation Request and ST Execution Request action
+ *	frames. The pointer will be consumed by mac80211; must be kmalloc-ed.
+ *	Indicated by @st_ctx_valid.
  * @device_timestamp: arbitrary timestamp for the device, mac80211 doesn't use
  *	it but can store it and pass it back to the driver for synchronisation
  * @band: the active band when this frame was received
@@ -1774,12 +1778,15 @@ enum mac80211_rx_encoding {
  *	mac80211 internally, it uses @freq set by the driver to identify the
  *	correct link per vif. Set to %IEEE80211_LINK_UNSPECIFIED for non-MLD
  *	or if link information is not applicable.
+ * @st_ctx_valid: if @st_ctx has a valid pointer to the ST context. This flag
+ *	is used only for ST Preparation or ST Execution Request frames.
  */
 struct ieee80211_rx_status {
 	u64 mactime;
 	union {
 		u64 boottime_ns;
 		ktime_t ack_tx_hwtstamp;
+		struct ieee80211_st_ctx *st_ctx;
 	};
 	u32 device_timestamp;
 	u32 ampdu_reference;
@@ -1813,7 +1820,8 @@ struct ieee80211_rx_status {
 	u8 chains;
 	s8 chain_signal[IEEE80211_MAX_CHAINS];
 	u8 zero_length_psdu_type;
-	u8 link_id:4;
+	u8 link_id:4,
+	   st_ctx_valid:1;
 };
 
 static_assert(sizeof(struct ieee80211_rx_status) <= sizeof_field(struct sk_buff, cb));
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index a74b1e711733..e77eebb62886 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -279,6 +279,8 @@ struct ieee80211_rx_data {
 	};
 
 	u8 link_addrs[3 * ETH_ALEN];
+
+	struct ieee80211_st_ctx *st_ctx;
 };
 
 struct ieee80211_csa_settings {
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index d7d662c9ccd5..c2f1a30d5c12 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -4006,6 +4006,22 @@ ieee80211_rx_h_action(struct ieee80211_rx_data *rx)
 	return RX_QUEUED;
 }
 
+static void
+ieee80211_rx_h_userspace_mgmt_st_req_frame(struct cfg80211_rx_info *info,
+					   struct ieee80211_rx_data *rx)
+{
+	struct ieee80211_mgmt *mgmt = (void *)info->buf;
+	u8 type;
+
+	if (!rx->st_ctx)
+		return;
+
+	type = mgmt->u.action.uhr_link_reconf_req.type;
+
+	info->st_info.type = type;
+	info->st_info.ctx = rx->st_ctx;
+}
+
 static ieee80211_rx_result debug_noinline
 ieee80211_rx_h_userspace_mgmt(struct ieee80211_rx_data *rx)
 {
@@ -4017,6 +4033,7 @@ ieee80211_rx_h_userspace_mgmt(struct ieee80211_rx_data *rx)
 		.link_id = rx->link_id,
 		.have_link_id = rx->link_id >= 0,
 		.no_sta = !rx->sta,
+		.st_info.ctx = NULL,
 	};
 
 	/* skip known-bad action frames and return them in the next handler */
@@ -4038,6 +4055,9 @@ ieee80211_rx_h_userspace_mgmt(struct ieee80211_rx_data *rx)
 	    ieee80211_is_ftm(rx->skb)) {
 		info.rx_tstamp = ktime_to_ns(skb_hwtstamps(rx->skb)->hwtstamp);
 		info.ack_tstamp = ktime_to_ns(status->ack_tx_hwtstamp);
+	} else if (ieee80211_is_st_prep_req(rx->skb) ||
+		   ieee80211_is_st_exec_req(rx->skb)) {
+		ieee80211_rx_h_userspace_mgmt_st_req_frame(&info, rx);
 	}
 
 	if (cfg80211_rx_mgmt_ext(&rx->sdata->wdev, &info)) {
@@ -5687,10 +5707,18 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 	struct ieee80211_supported_band *sband;
 	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+	struct ieee80211_st_ctx *st_ctx = NULL;
 	struct ieee80211_rx_data rx = {};
 
 	WARN_ON_ONCE(softirq_count() == 0);
 
+	/* cache the pointer to free it later */
+	if (status->st_ctx_valid) {
+		st_ctx = status->st_ctx;
+		status->st_ctx = NULL;
+		status->st_ctx_valid = false;
+	}
+
 	if (WARN_ON(status->band >= NUM_NL80211_BANDS))
 		goto drop;
 
@@ -5822,6 +5850,12 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 
 	kcov_remote_start_common(skb_get_kcov_handle(skb));
 
+	rx.st_ctx = st_ctx;
+
+	if (WARN_ONCE((status->flag & RX_FLAG_8023) && rx.st_ctx,
+		      "802.3 packet but with IEEE P802.11bn ST context"))
+		goto drop;
+
 	/*
 	 * Frames with failed FCS/PLCP checksum are not returned,
 	 * all other frames are returned without radiotap header
@@ -5841,10 +5875,12 @@ void ieee80211_rx_list(struct ieee80211_hw *hw,
 			__ieee80211_rx_handle_packet(hw, link_pubsta, skb,
 						     list, &rx);
 	}
+	kfree(st_ctx);
 
 	kcov_remote_stop();
 	return;
  drop:
+	kfree(st_ctx);
 	kfree_skb(skb);
 }
 EXPORT_SYMBOL(ieee80211_rx_list);

-- 
2.34.1

