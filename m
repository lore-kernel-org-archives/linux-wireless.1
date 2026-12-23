Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028832;
	b=p1fOfPDKMbZ1qHDghuWIbMZld8GScSRkWokAaA4hyq1iON7cDoi98yUhvZ4yvxhdcPS8
	 t4TGN/aBubmzgS7AzYlvrG+YgAbhvstVle1qiBVBugCVCJ/s2mvjWdLaZAYVz3i5gSljp
	 yacrPrs0tuHOjx8Vmzugi/xyfYqVUhix7HGsFqMrunUKD6u1gSu+yNT1UduaD1T7bgrH+
	 DjhGAJlYa+/O/W8oBR+mwpvAW6oKPQSRYlzD1xIjykKc44VG6idNFOlNpVcGOfNsktsuo
	 xtFGHcP8G7gGLEuoiqv8UhHBKAI7MHR4zAzhDCVtVKxWi4oRfgkcNTh6pOeQyeK4TRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
	b=S5hUuNBI51RPW19/wGyySHnjeNiB41KNcJjQEBpf7KgLwW4PJpVuab309JDr0y/pxfG6
	 3bhbrxe1BfYnPyztbdSu4MBH5Yl1zJZtDer3F/xO60EEzRSDY6RGOnLzT8M3oe+6N0vgy
	 0Jt+Hy/IFe+n3s+etDYkSCQ5Mu31OOvXUFXA83OXIROeyUBXqZA6ncWUFqS3TVRcNRF2z
	 U0lPWRGco+FjCyDK0BiP+psNAU7XIx2OCMWlmd1uZSACJSaw7kjUYJ/K8qJJtKEc/JzOt
	 KGZeWhSrgbDpy3viyPlhYaRGIEoh1wEVObmNP+mDGW81525ZMtUvZXBN4KqUsmoNPgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Pdy3POMe;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA328606A6AD
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA328606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Pdy3POMe
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5690bc00e9so303419166b.3
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028830; x=1798633630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=Pdy3POMe4dWX2tnhClYSL8Wzqpr73tGcnl0y3tr5gDzQXpE51R1qCOfQU/hy8acRqM
         UoTu5/D7zKJAJbPO4E7eb38eUpu9KBqyiX1B61/12MBDY61rsaSii9paXmw8TK1GheQ7
         Af+iitHdYHu7M560OSRBpchoisCgdGuhE4cEem8/zmtV+/3qKriVoPiBijCdXPAUr6ce
         ZFQJmUsT4ll9GDaQ5FU+ryJRa3bhGWCPxsz6MlRuWmctfnqKZYEmq/m7FYpENSdUSss9
         3AEFxle9eY0M9AzadJB0BbSEzxhIDcZxMhv2DU4zkZ1CcT4TpeVicHvY394sb+gGmQdU
         lJyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028830; x=1798633630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=vgCKAdNHEyh606VMfCEpsjChbnh3WFOoOYdKmYHyeblLbDKJBtxXh5gWbOjF+LxQPQ
         f/OqZMFxFV993YUnZ9/2/v6M6CXE/HocCqABJ35KewhPARI+oUbBX3T5arDezkPkiOYl
         H4PJZjHbHJEJ9iLdAz49mYsSB7ESMMGG9JDIsCP28VNMLcQ8VUPAXDO5qE8brHtguNo4
         8LUx1x/gslkpA62wto464VR5LBUOOa87JQ3XQRLT+aChr22IwbPHEEU8w0ZIMcQM71cN
         evRsd6KgtNxBhHogrsWwETDOc4pv/V5LpsfFZAX1F/KrfP4atlgez3GEOkhu94z05YD4
         t9uA==
X-Gm-Message-State: AB4q+uG0WyJT93Ine3/A8GgmV6K3fFMGEGMoRXSGvJkq9jFmyVLMtQGx
	RRPHDBggzlcLqKwJcVRe9RRMkczcxoAGIKsjcpljMhgyDxu2hbOGvFcUufABiZpL8g==
X-Gm-Gg: AZFdTZf14iFkIJeIp6C+stPrnaGPWWaKIzkTRoSGjo7/+zAyDym9k7U2CMHls0uu5BQ
	XgyXuZxpTbqvKOz3p4lOR44XSgLu+1ESoYGqoaOTEKCbXijujnATWOtpMBsPrNq4NZ1v3IUF4SU
	ibL9xL64AyEZBwCRCteEToCiTEF+vJVQ7HzYW0qi7IZsiGgY8YSFs01pTixVp87S8lePtvVsP8a
	l9djAwXXB1+vobzf/MF5sAA3UolkY5l+uAlGDfzcX5JmYZ02/nf6pANelNn52lZ6mmsH0YkTZMx
	4mpg5xKZTDT5qGE/yUMl5WrPd3c6gHNntFYUwwEQd2wmI+jrjWu+MK1i42L7HK1mcKo74ZA/41/
	+o4AWlP0uWRv9Ysdv1Xev9mRO7Bqx0w1nIL7ql076IO+DWA6V2iGg4aHzE0Oy9Ezh5RxQJZXszD
	oS4xRqKpCgfy+F7MHYihvSPaXvqg6kEclEk4Q9h83TWRYdZIvKfycB/DNAPddvDYpnACUjbV5Kz
	/dTKHxafA6nmI3uW2fpUqG6y4bZRBH/+ok6L/j8dPBcBDJhzFKRXxvKs9uDeHgm2zo837MPixi2
	qRt1CeqojJcsPq7B95ehaW3SIiDOS56cS9Y0yalvj+mRfh0oSBKr2VM3E7LJvMEs1u5RQacCmwO
	LWJQoXtL+bBBVTFgvKdPqgEiRvPnY/xUK1yaKtRhOfWoCatrGqzO+FQLw3y60Nya7zm2jYILzN5
	SEB4VEWCb3bFLMWj3H85rATTY+OYdtwz6ByZRHZjmeCSjpFi4YbUS6GjTrPhebYv3MvPLUmHj9J
	bLAl7NKxARuBLUWDpZDjvfblyqf96DCR0ncd0JEXTY47I4MPE942O/K87h6MEODnoyMTrqkekmo
	zQ7+uCbfvBDklDz+CRfoeTVlrs6peveAtg==
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c59ea80eea6mr382965366b.35.1798028830202;
        Wed, 23 Dec 2026 04:27:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:09 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 05/12] wifi: ath11k: count the last user of a full MU PPDU
Date: Wed, 23 Dec 2026 13:26:55 +0100
Message-ID: <5f32f76f729395140f73956c616b1fd1d13ef057.1798028779.git.julius@bairaktaris.de>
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

ath11k_get_ppdu_user_index() and ath11k_htt_update_ppdu_stats() loop up
to HTT_PPDU_STATS_MAX_USERS - 1 and leave the last of the eight entries
of user_stats[] unused. In a PPDU to eight stations the eighth one gets
no entry: its PPDU statistics are thrown away, and its TX rate and TX
duration miss the PPDU.

Use all entries.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 17623496d968e..c361472fd40a3 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1231,7 +1231,7 @@ static inline int ath11k_get_ppdu_user_index(struct htt_ppdu_stats *ppdu_stats,
 {
 	int i;
 
-	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS - 1; i++) {
+	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS; i++) {
 		if (ppdu_stats->user_stats[i].is_valid_peer_id) {
 			if (peer_id == ppdu_stats->user_stats[i].peer_id)
 				return i;
@@ -1518,7 +1518,7 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 {
 	u8 user;
 
-	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS - 1; user++)
+	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS; user++)
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
-- 
2.53.0

