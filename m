Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028519;
	b=t4mdfOPFAQdTa7kAm1Iu/3bigHmIe3SV7RlWW3qdiwMcSPXSKZehVnHLLEW5632jTP+t
	 iTFWBm8no2eSNp2CPEkANLI3aiA8WUDFB3PmEMnwsW/V7PzHYvhROLAilauetb8WnvCJG
	 MceWWseBpi6dD++29eKxXhoWrGEtQUihYwXR6u3Zs0KNtRe7hyXL0r8EfS0+EuEuhsCDF
	 UQCs4aVTY+VQKooPckO7sMlWFi9/OX2M+cqxVR4ECmTiyK2kvc+n8v/4BoII14N/B8OBY
	 /Co2pAwJgUsTRYIxkvgMKiTElxCjbc1FY2RfeFix0ERSXVnPYRIMkyxtcXjbjC/4zTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
	b=t8RCLJFsUEJc4IOB2GxKEcCVr1Ygm56M9z5TAhV5BklRSHNH7VplX520PhREzIfHzlXn
	 ICgWtsVhEqUnF3LoDEU6NU0iUbY8mF2eFYoSwUEI/SZn3lvmPVuvEY0YnibPXGBSmvt+D
	 ZdCH/1qgVpowK181xrCkTllUYeuv7LeB6iFaL/zeLOQyInRQW7VMNClayZI1mvCqqMV/m
	 10QEIqdL8FHsNtdz5UDXVTitYpgyl40IBcnCO+0ygjEKdYJeZ/SiUiZLXeqD8PinF8oos
	 mMFGc+8TZ9hB0LysM5ASYffKTtGdlPNZqQKzhRyjMKOz9WT3LAeYGOeJ/rqTYzLowRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WvYldoXR;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B494060A383F
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B494060A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WvYldoXR
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso266996066b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028517; x=1798633317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=WvYldoXRc4jml9bJmZqHo7cGCCm5S8EcymSMwUEeBVPZXs6pY+EJPol5UwvLJuB9wC
         nqFaFMnp2rKE4TG+tdrnBVQEQUREQPqbUSHUxHW/+0WCVjgjbGrsoNLMOtHBA21JHSn/
         BYR8978jHwHMGsV6aCN/FdMrse1Az0JiL0BYf9K2Ze8jZkVs3JgKdf2aEFtwy8AhbyOW
         hnYjHJ2hqfISYxm3R3KfmdMxuPCIBbHxP60/27YWdbwoURNCFGjwZaIlSfW3CYSH9D79
         GKHMshns0++T0K/FJTt4gn2Skoj7sH6oQPWz8YtWEctKpqMzpHzDpN9NnUG9OY+80Svj
         q9ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028517; x=1798633317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=V5FJXt3NXy/G6KFTGvIpNTm4cJTAZD2NBydg7z6HaSK0iXlfe0cfSEmO0pSzRwMAS1
         a6kAeipZYMF1i37qOrajVZCilLmIwSUTZztGyoXa9iiSPOwxZYTa9VfKRcRGebxu9Lf1
         fN4WWDU/G9LaOzYAYjjzTpqFuCjtxuWgJpJ3e7xB78TAA7ybCjSaQ92FX+AqH7W3QKtU
         AByuRxlh3U1jTOvxBJLs6gCCAA7VVVm5V5cMTLQryCdI520uyWOGU6jM5Z839Uy9mN40
         ypYKjmk5Iv/hE7KzHdBeBPUwFCwZPuJH1aXJjIuKNEjxuqGf+tT2sMZ9aZrDX0Dh7Xk4
         vVxg==
X-Gm-Message-State: AB4q+uFi/cbU8uPDbqUVdZWpasgKio+BUzqIRrNEiBOnteXYkiD2wPLD
	So5psHIcki6vrZK/L6XPwTWZzD8kkH9fMeizghyKRXlvSP9g8RJO3kQkBekXRhK2iw==
X-Gm-Gg: AZFdTZc+PLuKmP8f3FamUyN+qFrnVFWMBAo629FOk7dhF++cyAMvGVUn9MnA6JgSp5p
	u58KbiX1XfHbLNn9fwi+z8h/+bsT30GtcB7AeEtAwAL68y3Sk4Q8pVtaSzp8sm5cz4ouG2Sqmf0
	5X2xeO6YYYKSHYX2yqTcO3KkWPB95qyrwWnN4gfzfE0sSkMC75trJ3q1FJfjL7BNgrCsXZleLhd
	FgDcE0YlJBpHtPBf2sAMd1IQxsoEnm3bbn/mImXDlRz7ryURLdQkPsSq5wiRfj9tzWo9Rj1CVbT
	rJ+AITogd9uDcFqY9GTXT7OIo8cnXoGz8c0sdcTmZLJyv/aBuYjC20s0rCZ3p15EOJNBM/4gjuS
	043174PgRrx8nmF4j72g9Xipqfv49rg0t32i/LkuyGm1rQF04AXUYa1QTRbKgriM2KXZi2H0EJX
	mdEOl6A2S+Ry0zEHZEy2LDOhSHg3AxRaGfO88hMhOsx01tTRzOgRcyPEAlODNm2x/putzSWNGNm
	by6vM8f67ZF5WFd2JMiTJ1Q0ulcIqbAia1blukHeJVFJIUyDKEqs5tuShDUFL3vKfKzx7QLGlcc
	ik/hb1hPDp9xg6KoXKNgtA6Fw23gxeWmTAHO81PcYHV5hKDhzhbLbJSK3Mg7J4G3VMH0QjVGbnJ
	2+v/q5G2UhWakAUvmYpjNFnZZAUXh0X1YiSW1FWjEXt9JkJ4wZqWtPCAOEn7NTXxoUQremKTbF8
	5ZqNRttX6/myIzuN/qpbqoqp+vYakQUXbpFmYg68Zhe6xq+wodWn/6ldss+mEV/XfUmXsGmyp8H
	Sc+47Bin9YdHOGVeHFG2pOm9w39SjSjSu/3dfSLZgouEPG5wn4bEOJF0f6hk8QknGbNH6c8V8sG
	zgYVMh3zTJGv3IXdhE8SKjE2eUHB7nddMg==
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr344842166b.21.1798028516951;
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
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
Subject: [PATCH ath-next 01/12] wifi: ath11k: check the payload length of HTT statistics messages
Date: Wed, 23 Dec 2026 13:21:41 +0100
Message-ID: <3de3404986ca10a3634fd6363bf04fbb8f5ff92d.1798009677.git.julius@bairaktaris.de>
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

ath11k_htt_pull_ppdu_stats() and ath11k_debugfs_htt_ext_stats_handler()
take the length of the TLVs from the header of the message and parse as
many bytes. Nothing compares it with the size of the message, so a wrong
length from the firmware makes them read past the end of the skb.

Drop such a message. The PPDU statistics need room for four bytes more
than the message has: for a control frame, such as a block ack request,
the firmware of the IPQ8074 counts the header of the TLV twice. The frame
itself is complete.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 8 +++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c             | 7 +++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 731f3ca867111..26a7fde8da8d0 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4578,6 +4578,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
+	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
+	if (struct_size(msg, data, len) > skb->len) {
+		ath11k_warn(ab, "invalid length %u for HTT stats in a message of %u bytes\n",
+			    len, skb->len);
+		return;
+	}
+
 	stats_req = ar->debug.htt_stats.stats_req;
 	if (!stats_req)
 		return;
@@ -4590,7 +4597,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 
 	spin_unlock_bh(&ar->debug.htt_stats.lock);
 
-	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
 				     stats_req);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..17623496d968e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1568,6 +1568,13 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 
 	msg = (struct ath11k_htt_ppdu_stats_msg *)skb->data;
 	len = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PAYLOAD_SIZE, msg->info);
+	/* The firmware counts the header of a TLV with a control frame twice */
+	if (struct_size(msg, data, len) > skb->len + sizeof(struct htt_tlv)) {
+		ath11k_warn(ab, "invalid length %u for HTT PPDU stats in a message of %u bytes\n",
+			    len, skb->len);
+		return -EINVAL;
+	}
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, msg->info);
 	ppdu_id = msg->ppdu_id;
 
-- 
2.53.0

