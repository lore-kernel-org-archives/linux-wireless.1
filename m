Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028527;
	b=ykJb7Jvuib0Ict4K61na62cihTe9unwDl/NK/NFYMrTp+UdE7G2j3jalxe8TsOUvm7b+
	 5JUqIy2hhTt90maRhHSdTj2ng7GOP4QOjHyAHQNn9B5AHAdBGdLN7tVpwgZqBHk2Qmu60
	 IXWgiXuHg+3U098XkRn1kwSYE/BRjaTJEzU5VCy0lDAgVlwKbGL3IxuRTsD8LJTWGjRL0
	 TL7fTEL32/WRVry1V52HM1n2jPSsUidfRvEOZpl9q/MEyPj1dvwMG4Ry5KUKkvNLZ0N5Q
	 3HrC1wNBBcb3zEGOxOk4PcxaU5sOyKCmaOeQUdGELwFWdz/KojjUZxfIcUuDcfqO4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
	b=wZiStEXo6b42+0DFV4Ua0TBnwZ83Rc10lgh7PG3/5V006bDtP1GXxOOgpVaUFI9+4QoG
	 hZUzWBEpw30PbYr4jRls0FynhseN6ZW/9pGwVTnPW/ivmIHzkYfLKANsx6RRZr6nxBGpc
	 LKWho/+mW+v4RS5/R6E6ynfvffGALHtasirITkEiKXinCBUufPhhNqd3KPkI1F3CxvyC2
	 MSYRHjmKBsDS0XHnU96xisbZHX5OAAk3j2l7TojpDxjatwIrBWcmX7/E8VrHDhW0lvW3e
	 U5/6SMNfC1K4pTe/2XqWxT47krmexRKIxqb6d5/vj4wU6d4g6UeZoasiZt+6Th6XnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zhtpP2ei;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A817606CC1B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A817606CC1B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zhtpP2ei
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59a1620ef2so296883866b.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028526; x=1798633326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=zhtpP2eiDzRb8Ee9mQnUgwbjRZAeuybVZPzogYyB6I7mSVvWFOEbO1lnqjqBLjhcJz
         KmDmVDFfF5bo8uwRgdTSIbaR1blIp9WTI7bSbRWzjUMFK8GORBsbLTTBqWygWvTtxaK4
         pSGys5fbX4XmM5UcE4kJBi6uknlTApVW7L3w0r00c35BBS208BHdNZfy8mHd7LU+BKt1
         yCXy7Ecj+qM9OIZKkPJW+SLnhHHkGZjWKQYcBswDzVkC7FAFp0XiQxx2dI2B9+YEwXBM
         AzzSmsCBKJYDxtIE1/ESvfU2b6eXyXNlyYRU+t3kvlPKQrSmK/TE3QVx7ClcxvKxbDn5
         88ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028526; x=1798633326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=nGG4Cn1LhSGofm0Y5pNBCuEhPs50erR82xKrUaRAThERh8qDvB8O3MmThX9ueHRUBG
         QMkxHBQLnQfs5kcApwcsP17t3oR9NyKH3Wn2qCWDjUaRr78KlBvGaZ5D5Kyn5lWpVN3p
         NEPF2GFlinWFOAM5ug1kGOUc5oqQs4/cpIjPzd9NCyCiZppYcSohS9jzNaDmp4MzgvbA
         H1DXoqR1UQ4fEIVW5HeofpBmRSMx7EyCG8ywXX00Cvy8NxLhjhr4e0jkCw+C4yEqMlnH
         7X7JEOJbL+SP9UZdB0xi5KqH2a7lIdNUQe2VpZ6tZ5Z40GQxYJoZUQSaXig/O6LN6CPW
         aibw==
X-Gm-Message-State: AB4q+uHfhKGHsAgPqfsL1ZeHAkF/iJ48juLdwF0WQS4fvuybn9e72RPY
	lLttw7q20x6C+CbvCCmSGEBwD9dnCT+3V4QIZgY4gT5/BBNwIGHaZtvcYr6MjsnNzg==
X-Gm-Gg: AZFdTZek8BW+Q1AUiMEBC0XjzqmNWCc23K/xnsVC2vpOs56WJxoUEHf6hEbedVmBCEK
	/lQy286b4cY5sgjAoA0X0PnBd6bW0hm2FzO5JkLF1cCpmDhviMdpUKZQFcDqnKnHPcfTAxz2mjY
	sCGvgK3YMIw/jvBVAFeZ8EP5NhHAwgvvAewu3cekFGPWRZ0bnYH757ZOy84FZcpN7Z2LGa+9MQe
	kiT8PKHWqK2y4Ux6qzIHk/5Zs/4XpZJ2thYL+yOmtXDWcxrxG0Y/tfD3GFBibzpXqHBP0J42BZQ
	qpNwuwBamGb8osQRetn6DKszZVd04rDIKBB1Tao3JS4Rt5AmVW4IpbdqBTn8uIl0rJL9NE3BCPo
	ccDrE3KZRNE1QM42vI+UVXZw+rFOI+YCCrzEVt7UPI4ZKIhVTHUpLcJsSsfaaigZnL3RyjjtsFs
	bZPnuQAvGOSkzQejdgEQftcxjHB2k6vA8vR2CP3tjHLfEiTELnMnmeS07/TbwDiqfGdH2eJQYXI
	m4kbbH9B2nq+xJa0UZFSchT2kmwmX5Xil/Vc9UE2b5d/G3VhdXC/P5AQP//bBwsXjsRBG5cS0cF
	iDtiw89vSJ7hcQ2Y3h0+CGcTKv7ZFSOmvaYlmN/h0KCuDSEuIDgrL0XRsKEiUavQd4V+nvhtpGC
	hHhmjEgqC5hjD39PnkAeGXFKdedOdi1hugPb8kHQ7xP1Fe1iakFo3rT7YFacNWuNN5MOVCOX4K+
	zmtsh/L7FFiyn/cc+9zwxzUUS15H4W4vfBDbQEU68QLp1WHeZKLibbb7z0981ARNcR8Cv7gG1ro
	yIt7+Ppp3y/SWO0gj9Y8cmFknJ6c398gm5m6Tzq7D3UI3KeHA/9RvLxAyX88vlehgCCgYG1MLnv
	+tgj36H0yuKAcwhrgOFD6kQv7Rmfrdsy4A==
X-Received: by 2002:a17:907:7b9d:b0:c55:fcb3:abd0 with SMTP id a640c23a62f3a-c59ea7f8d0dmr379385966b.27.1798028525944;
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:21:49 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

An HTT packet log message is a 4-byte HTT header and then the packet log
header with the log. ath11k_htt_pktlog() looks for the packet log header
at the start of the message. What it takes for the size of the log is
the number of missed entries, so the trace event usually has no data.
When entries were missed it has that many bytes, which can be more than
the message holds.

Trace all that follows the HTT header, as ath10k does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs.h | 10 ----------
 drivers/net/wireless/ath/ath11k/dp_rx.c   |  6 ++++--
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..d0b0b53c28ddb 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -88,16 +88,6 @@ struct debug_htt_stats_req {
 	u8 buf[];
 };
 
-struct ath_pktlog_hdr {
-	u16 flags;
-	u16 missed_cnt;
-	u16 log_type;
-	u16 size;
-	u32 timestamp;
-	u32 type_specific_data;
-	u8 payload[];
-};
-
 #define ATH11K_HTT_PEER_STATS_RESET BIT(16)
 
 #define ATH11K_HTT_STATS_BUF_SIZE (1024 * 512)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c361472fd40a3..d3d812408b9cf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1616,10 +1616,12 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct htt_pktlog_msg *data = (struct htt_pktlog_msg *)skb->data;
-	struct ath_pktlog_hdr *hdr = (struct ath_pktlog_hdr *)data;
 	struct ath11k *ar;
 	u8 pdev_id;
 
+	if (skb->len < sizeof(*data))
+		return;
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, data->hdr);
 
 	rcu_read_lock();
@@ -1630,7 +1632,7 @@ static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 		goto out;
 	}
 
-	trace_ath11k_htt_pktlog(ar, data->payload, hdr->size,
+	trace_ath11k_htt_pktlog(ar, data->payload, skb->len - sizeof(*data),
 				ar->ab->pktlog_defs_checksum);
 
 out:
-- 
2.53.0

