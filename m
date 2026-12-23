Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028524;
	b=GX0MbRfSzuwi9zg03LCiMIEzYHXKBFSLlMKsylVvtrbBt6kMZ6Ti3JSHNjnNK1ZAO9vh
	 GXw7E/fKDvs6yQeD7vKuqHGeyvZdmhxElsyQybwFbfI+puMw5uYRg2dLy8tThPYRb0sjt
	 Qp4xbJawd8wyr184Jwk4JIP3tOobBdr8R3IOLVhdW1dnREvRBDE+NDkMSs48nHAc99m1U
	 YIUwJ1ZruzSpEcYGMaSFcb4QQOTwr/x8n3HAYBulwjt63tYz2Ui6/5UqD76bmSaa0Pkw+
	 3J7CARcyaHyZ+GyZ15OL30CyZOvYq7XJ3J5Krp8b6WrHXWkfccbfUKxov7BsK50yMiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
	b=UzmLVEqFCqWnfFnlEOv2CPNSnCbkjvd6evKxsxt/9pr7ulDsbAODcWvAVcqKc3KwDUI3
	 2wLcleuLjev21sd5f8u7GEyhqk9iKivXXLvqxdLqTBWmOP6882M/ZetE/1T8lrDOmOqry
	 dOmEDDutH6KdcQOFQ9NTH1aBIvOscLCymuN7/t4/l0IxcRBuvbbxzhqlVvtmgPpum+0iW
	 zFscxWIMT3W8k8KcAZtM8WS/OZadJ04ywAIZq4IstJc2s0PbIsr5+ODM4e+etlaDHAY5o
	 Vx72SBzlDpxVubWOx2/qFYbIZH5HvErDIRz/kWhifZi/HEBmRVg/XR2LoQK6pUJKt9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y7j37dup;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20456606B428
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20456606B428
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y7j37dup
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566cf8359cso297091866b.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 04:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028522; x=1798633322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=Y7j37dup4IgWorSpeJLaIF/Dk6QC5/My7LushRkaJaMOJGAPHByriY3J88gb5eEbjx
         ko/P/K1z1aHrK6fGl5g2iiIz4MPzyxHA4oC50sGShyNQVcvJ99CC8O+0rGWAZc92UOhV
         lPCL4tmRDeocc2r7S8eQWhcoODDTztUFZlf20r315wnIHiNcyAhf2T9BQYF+4HrYf6jT
         qnhbjznGXyZtKP/IfNO/MmDTUrGcUP6rF5uZjpZU7ALOT3swItVqcIpDijz8PExYBrMZ
         /TiNWEWBvsaOLSkYYDa5NSJbc/M//jpSmzzzxiVcWOQ9gLoQS7i9UZwCzbeUJkxtv/Ju
         y9JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028522; x=1798633322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=EH8xpJQfDDBbqPYEpoTfG39iAExwyWkx7vFfWwNWDkKmHIzWt6yzfgOwf7+j19GsnY
         kqzg1CdOdI1PCL/P84c5vThXV04SfWPvAa8adfnB8Lz/7l7PIuEu0IljtoCCim3cfDvz
         7OVpZz+FgfzXG3kWya4ZbIA8kr/xVZTis03pwu9agQZjJERe8ws02/PteNiMHdmwGUDW
         FNMxydfBxjQ/J4qJvILywO7er/lWT0LWpKAZk4DnBTctNJ3vxGT414YgmAvg/1AsLndJ
         /JnAhZn/SXcpSc/7ReSxgfFXt7BgPjlRc7V7nUMOupYEbtYQzgY668cpv0bTYxLlHjI1
         Y9mQ==
X-Gm-Message-State: AB4q+uGI/pZFMwOc0Nq3C8uEZQT0Dtru+gclipR5zYtQhBr8k2sm4i27
	KKONzWGXq/QO0V8eoP8P2ZX3FxVNcHXmfc+iPQgsssUr+Ur0OyhIpFMNTtcwsFB/uA==
X-Gm-Gg: AZFdTZc0mTKvP1oH/Ky79erO3GxBRICNG0JeJLaEVLoMWdERco+Jros/oVh1eSDrlHC
	ejKI7zziWv+XYG7XXIcXF6p9IsxZYNfoWAxyY+ark7b6GwSuPDgmke67w4sTC+fV1ydTVrar2m0
	r1hMMFc81kcowiG7QSjwK83ln+A88hqD/m4Hs8opj6ZV1buDCMQjPamUDd5wTDiyzJv1Qi9K9Ym
	PbPetv4aDM5scQo2a2/rRz2uhm2DGUrIaTLPQrKC6ib7QAXgDXg1EZ8rzycnB7H+d0ar7dZf+c1
	wX8gyY+7zQRbhPmlyH4jVfZ6LuV5DoLpRSB5koKEW7eyOBUdlsxTNqmYy3SUuRRaEjeIU4n7fJw
	uH+mIWdXhc/Iaxn8k1vipmhPUWSXKQkxkXPMFAGrc4U7EBJUan3fZOVURC+BWUL2u32Em7E7WPV
	QEktAWQJJb3hxqOmkmX8h5rQt/CoZsb5I1BWaX8FTUMV3tJJBMvlNtBqyKgwkmp+11oOCd97vFZ
	xHt7oBjMQWMAyXPs72zRsamSPGQeIPIxqkPNDf8rJad+/Hi7Waf/QXyYNa27x4bDtVmEifShANT
	SXoiDBV4Woss7BwfYP6NHEnjrFWBqPgAYuB1mQFStwAAHWg4sG/4ew1lpNxZKcUpr6Da1+bVr3H
	vqhcvXzGu0FFxaV6yiAC+7D67IV6jwLSGTJr4/yrzAkTXOJ5nbbcogMCGMvcGWeEmI67Po62EVY
	Yir/Agjer+TxPq+jbK+GjnsMlK/7JQc4XbyWA95a+OfIv8QpDGzog9MMjiibEl4qNgaW6GeDzlM
	lEPmuvZAnS74RItX2wm7meJONiIRRnvfinhKmQSOvc+0GveNfoxT9J6Sa0TRUSVJ0ogbAMFMaOl
	jaTGqMRubQn9VA0b5JEgrUoajk8X7p1zig==
X-Received: by 2002:a17:907:3e07:b0:c59:9fd6:4c7b with SMTP id a640c23a62f3a-c59ea8258c2mr366077966b.42.1798028522545;
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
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
Subject: [PATCH ath-next 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:21:46 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798009677.git.julius@bairaktaris.de>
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

htt_stats_reset accepts types 32 and 37, but shifts a 32-bit one by the
type. On arm64 the shift count wraps, so a reset of the PHY counters
(37) clears the pdev error counters (5) instead.

The firmware takes the types from 32 on in the second mask, set it
there. WLAN.HK.2.12-01460 for IPQ8074 keeps the PHY counters even then.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 018902d7cafcc..1c1a98763537a 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4867,7 +4867,11 @@ static ssize_t ath11k_write_htt_stats_reset(struct file *file,
 
 	mutex_lock(&ar->conf_mutex);
 	cfg_params.cfg0 = HTT_STAT_DEFAULT_RESET_START_OFFSET;
-	cfg_params.cfg1 = 1 << (cfg_params.cfg0 + type);
+	/* cfg1 selects types 0 to 31, cfg2 types 32 to 63 */
+	if (type < 32)
+		cfg_params.cfg1 = BIT(type);
+	else
+		cfg_params.cfg2 = BIT(type - 32);
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar,
 						 ATH11K_DBG_HTT_EXT_STATS_RESET,
 						 &cfg_params,
-- 
2.53.0

