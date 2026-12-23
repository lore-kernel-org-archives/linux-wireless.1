Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028837;
	b=qEK0Kb+ML7h7WGtY1vB9a5g7hgnaTWIUK3JyweeP7ojrfxgpreRU+/u8pEFCI5BEEIgZ
	 tHIAUDaEicNmeqiESIyusOPcyRRp9MBIMGOex0Dso9Kh5Mq/Oo+bzGS746s+Zlht/ZkkB
	 +2LeQa91gQL36VzZHXBcf+4CP/l9gWcedLF4Hd2uQMzLkASFvoaemXeyJt27mpVOLlTL2
	 jnhQeaCyzMYdjAJFpLFDshNQHWwJYmgq35BS+dAnIJTCuXq1xco88BTfHktK695VB9imw
	 BjQfA93b0tp+IKDPjpx3UKrEP2ZJZHOPQoeCGxHP3RzXjENUN/Q3jUSNhFaagAtw7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
	b=Gw6rVILKeNekRMSXsDwFgYIfoC/2RjWHhuTQppzLv6i2zchc/V/iApjQKpaZahAWyl1A
	 S72K+8oQC64v/eZZh9RYG9te5ZoYipxY4mIGnZeI3b8uppDnGZqhYEuF/yXHCz+fHW6/l
	 v74Xim2lutGL2+9U73ZwepQ7rWlp6Ec85lFGMSQLGc4b2RQGP2t4Qo3PUyA/C+ERQGcOu
	 Xr7UHt8CWZz6lBAJB28efOPHWKplHHfXHNJ2d3jtqxGgOyFjsEZmvuQZW4xH+hvFpP/CM
	 WMOSbwk0GrQzCMiz18u+ZUptldT0y9mBapbw5FHq8LJlsN1h5JzFG7jQYSzMWWca+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JPmPxghj;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A436260A263B
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A436260A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JPmPxghj
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5235be7be9so228737466b.2
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028835; x=1798633635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=JPmPxghjnKDVBN0NxuyumjEXotRbZoPnq9Ix1qcfYJFz7ieg5Qal1R0pHf+4PFuVun
         onLda6usERrdRR45m4wHzYDtw6wr/35QE6lG6AhYa8bro845huryMGDr268oIAt3eWIl
         LB7swEyipFtn/q9E0t0FXG8YXe4ukhU7G/8XuZQgW9oshPHa8tm4rsa336nHIS86oP7W
         G8f+4g9F9DXkVymFDwvoONwkaPMaCoKCfXeG+YRsI0OvbGUFO7OuaC/Kso4LGWEt25dd
         mandyYI5rH6dmsu/fKdW0w74ISg3QAfs/x2dgsedKCDj8vCEvbD2yVglx0n2J5DZa9Rm
         9oqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028835; x=1798633635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=SC0D1TykkreFkWIJO4cpfjL7LCMWiofNMNbfaBECg1kwRnMfEcHUNY6mOZ3H/DoCBC
         aTXyZZ3aJ8ICH+uDz1u/g4ZTctL7l0ws+JM9K3z4aGUoiRQ8yL/AQQwFQkPZZNHxUXlh
         Oif/VgFMZi4AAMoX48ELeRJ/IE4y48vyv7v+87hsotrX5nm/bXinpnod+r32PvV6FGxV
         kM5oOmJwLQn0VAhYAohgqUtSTOp4yt75EwKAX0lXBpX5amn6cKPWaA0cdcbpMGoQCuU/
         9Ea6TyGRpFvJAzjgsG4zJf8n57/AGBNKtXoMDYNjS1AqG2e5boTxT+mg5Ke8LLkdXplU
         cbVA==
X-Gm-Message-State: AB4q+uF1a59jz4xRlYYKoN4zCzbcOUy80efyHE/56TDsBEo6LLmsTczg
	IWDG5Ahx7A+5Ft3WlpqrSEu0AEfGUQnYdUsjtQ8S+txiJsg94gHMNPBvrz/1lIkYhw==
X-Gm-Gg: AZFdTZeVYMYUknFQwbGn93zY5VRGxHbEQ3E3fpaxoF88KvmgRlaK7MGnlNxpT/Xi6Sp
	gxP5Wmf8gZsQBUVgHaEL1qsLFgGs2OXJcnhyJRcSgzxzSeFVwH459MjNGSFdvy5gS3Z5GTydmdu
	kmx9VBV9Wgo8A0FYgJh9Y1TkCE3iy2BmhV/1XrGKO5tGuIZnMie0XW5gcPBRVTnwX+N0cBMBLia
	5P1O0yt9WQFbzmRlTHnjy/ZUbX3XXVWoKw0RbN80zZLLh23Ky27K03KnvkYu/qn1MhkxvmfwyMH
	rlDRiMgGY8ksBfFnxtetDxxr4pUd7LKkeNK8cuWbY+oTOpux5mHkyf18oFElXm082iT/MUVw2fE
	zcPLGjEOQuMR4XGo5Ben8ykW+sgP8cCodFkC06mzxm+wiOoiPah8OBy70t9tOVspBC40ySAOFOa
	TnYTmhQHlmqamtFIxF8G6qw2TVoqraCTAce2+PgWdBh3CB5eN36BgLEZdTfnAnPwdbo+0hY51rZ
	rwHwBv5jEOZCZ32U1nGcY2weAP/JOuKEAAU7xXu5X7q6nB9DUqh13AP3nHb5sr0WFXyVG7V3GPR
	WCgR8BP3S5w1goaL07jr9djHRepFA8Jsw+oQ2+9ph3u+g43iBnpDRASR3mxvkVepbiC8THkKOMo
	ZpNQIG7YAfJ2vlaihdFyDeJQRzTwXOoEbB2PfXfH0KR9d8jXNnx8DWxFPWVO5jxtNxpGTxI3ZnM
	EMcavyzt9xPaDNqhnn+epMFPxSK13+bGcddb2wFOg3XPEAfGsLxTvHPly3pB1BzxP3Q1UJg9pOs
	VCu17mY6KiUS3oia85pa0pCrmR0whfIy652FFp7t6ECy/XZmSkBhvMY6iSN9uKpMbCrNREt+kG6
	cuPz07Om8Bc+al7OrfBLdhdPqtkgj0NaFQ==
X-Received: by 2002:a17:907:94c8:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c59ea946c5bmr367565966b.42.1798028835136;
        Wed, 23 Dec 2026 04:27:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:26:59 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

