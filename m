Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028827;
	b=h2aTvi+MXfCIKh0/yK3ZBZB5w4r9aEuxbhG5mE/4/UCuuXBp98s5TzUInOxzknP4KyQU
	 O1RpM2ym4DOzU0yixTPbm7rcAo+EA+zREfojDeapUvZ9Qf3BuUkSXpK3elnnraL6+iXAH
	 0fcBO54n9z8tjHeLnsOgOLhUxY515Fbz9jY52FDAbnjGKYpbPPGJMBLxa5uRbi2E8evGN
	 2/4W4CbfQZElMN/G7Vle9itTTquUjMCZiAi3PaOc/T6nbAAOuQacVJqokkz0Xq/nQrgO7
	 RQ8gbJw5/7lVGrdm7je5GJEN1O7IzOcXeRw/YjBS0KDG1PywO1/aOAAlWOdUEWOUq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
	b=0mPEF4YT0ymgYb1OfX6xCNN/UuTdBPGFMkWRVw4GN/em3PhiHAnxeqYSRy9Hec8eGd71
	 toguWxLSv9shpaF66CQYdsjjHN26XBf2sdzo5wcfUsEh0CVhAOBPmyL77Psxw0xDaki38
	 AjcoOpVz5aDD6E+wik4tZXed5maqDYxbSDP8WjSw2z6VCbNT8xlIbMxWAXuAis/eDydJp
	 pY7XzoXHIKOa7efekSLoo+tRQCY1C/gRf8XBGkxnydhM2LRRjAkwCtrwyS2mR7sEx1fhy
	 gwf9IS5AjyrANk9OTyStyU7YEkGnGCm97MgHoB1+8tQ98jcGnrCoTXo4Ixg663T9dhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iLhJsNyY;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF97E606A680
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF97E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iLhJsNyY
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ca0025c1so295014066b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028825; x=1798633625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=iLhJsNyY2EEQPxNNPhKaQ8XyYw0RbZPsAMJoMfdzMH1sXpWLaK54vGeKn0XOZG4yTJ
         G79y1A4AfOwodjJsS4H0W8b2ataMHuglS6NhS7fE0mH84XRbFLQGNA7ZRsENih9k+9vf
         koiwNh9puGopPHBqu51g8Vav/xA3wN/iI3Mt9NpCkEi35TBhVqP9/EZ0d5J51yWjdUL7
         Ea21ut8dEN/+4QwbDi6In84/styqVdwJ6iha6Tu6RRS6pVF6UCmJFmeinah0Hx6bs5Pf
         XhSo+mQUXpAJH/x5+7G/tJBSdvOsY/tSIXUYuv5h/g7QsX4JZEJxvASQWJ289g086sqe
         AbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028825; x=1798633625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=v0SOjcAjj1eCjhPF5a9rG4zT6vM8R7msQNiElqN+yDZuys/X2qgEFOpf3J2tbsDitp
         CeuoAzto3KlhSJHvamwUocmqyi2Psy2jBGtcnEZT/sv4vWI/Ea78hg31078De2GXLfN1
         LnLvUUvsiJ26BzFPWZn8lxTRY8H8wzTpSLLMjAD0JCMEIKUnbtdZ8D82yduOExsu3kYb
         ++7Nb+96urjPXpzMlcvKn5k//XBi7iSZNxwYk9E3pnrLXuKv/rzvX8FrIC8fcM2a6DR0
         fkTdIqDO3PwR0waMokxYPt67hAvAm4Nv5Pl1s/IHz8XX6O7O4X/TQHv2KImgWHVdqCiO
         OCAg==
X-Gm-Message-State: AB4q+uH/GVu/rlinTN1zUPWOlVF2Yo9fTacvaSNcPh5Rd2lngPCiNJzq
	r/cAQ3yyB6hkL76C3Tf+TsnU+QSx5KdQr25Ftv6BW6TJP/ZgOM375icdFtgVHhd31Q==
X-Gm-Gg: AZFdTZd4QPKIjqfrLIvygGoJh1dwiiPNbvVAACrhDPWFQ7otZAh7i3YODvwDZ773deH
	DNFzrvwzofrqvT+7466/thGJaxA9SVoubTYHKaWArRjBWYQZs5rycpXJ/qbC2Pa5VTc+ftgRD/n
	x23zWbo9Pechvkfx62GAOKNzCj/HEW+LY+iKJ3RAdkQY4LejfpRIdtv7gAr1P+kpc7RX1CWy9JM
	LvAdc9/T58DGcJu0BsmDvZTkcaeKSWTXpbDYYqfkwxwKqQz3xLW89ky4Djlg5ULSFWDyX9Yrtin
	SqWVYY9MZjVHKq+omL3gT4C5Bn6stiufQ1iaaHGaIGN0gx5MW2iDZtCuVhwQNgNbHaTFjxAH4rr
	+7HH5gspKh1uj83bpHDyWGhqeiCvE7Ox52SThZ08utcRd95ZS5zsg2n3jrYxqF6DQ8MuJ2SRP+5
	i59EGe8VwoUQwBlQ1kqSduFmoaqjrS5xbiQJE27Mvn1kx+TMwe4zEaeIHY3V7NBhB6LkILnLn0C
	RGm1y8FzdwqwkDWvW1q5EpYDqKnJcLlwb7V/F4TmtSa4Pz6KVdDMD8uopsIWHWyeCWqdjDPzOo/
	Rf5rq0tTkDkPBsZ3KNimsO6LEgNyXlgwQpsj5zzXNZlmPQ6OCXCPfnKLXK1N3RaPLdhOV88GHBR
	xpfKwjJlhABGora8d9bbq77haKC5aDqquy9X+KTyaIU7TI4J3cN3xSscNlSSkYO2nIcrx4GYlLY
	Ai/EFaW/eNCdkVUf5uUQmeU5vV+ZnIO0gBOF7mz9JFpBS38vh/JaKSX28vqLuzlYZrmxVqFDR4y
	NYFdMwhCO6iQeDaN55opTX7RymYZOxQf/lS0YXTz8zl+wUAl+DcDvP7v2WKE1KTD1XAE17TPfJo
	+3gCO5oKJPmHUW/xGOw8wOd/OdE9nVhscA==
X-Received: by 2002:a17:907:60ce:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c59ea7d3b79mr377966866b.17.1798028825107;
        Wed, 23 Dec 2026 04:27:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:04 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 01/12] wifi: ath11k: check the payload length of HTT statistics messages
Date: Wed, 23 Dec 2026 13:26:51 +0100
Message-ID: <3de3404986ca10a3634fd6363bf04fbb8f5ff92d.1798028779.git.julius@bairaktaris.de>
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

