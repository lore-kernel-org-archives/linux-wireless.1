Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598284;
	b=4VGm4n8aa1cykALn04kSo4eCHaiwrqS3c4QnLyainIE1H5fbrIOgBdERWte8NI+TNLPY
	 qVliwwMSlIqthopPZ5Q5pxcYIx2hOVoNYxLvygL0ZVIQNK+RXfiZbT26V6q1YW7tfhuCs
	 ENr7qv5zhR+DM+uKQfvid0K0ILVKhpA1iPR4wLYqHYQcIT5Mro+hdZVvY40j3VzBjAnss
	 7bV1c36++O7yLHFabfjnduMFfl9n/f3QyLyfu7TC4PhUukdKrTRIo0yxZmmDTYKauQEYT
	 zPuYk2NdT39mbd80P4TivrBdnaNxUWclSdv+s56VbGLMidhcME1PAoOHvIN6dd9bcHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
	b=TKqpY2XKVt1hlgoEfRerkAnFjJkuORJ1FAt+fEK/z50yAxJ4i++0VEtvZJiSZ8qK7KVq
	 X7ZKYj5yZL7hOdoiiNEK+kbLgOvB4Jv6RYZ/KJqH8I8sSxZlNcpNi8dunegdqwKvcTbPS
	 9qCjbACLDF/TBrTdmgWApJsLoxBWAzVXMc5ghblB2EJB5A93u90+TePMoxpbt7U2PG229
	 HrLvm76ZxN/kmgQY6ddwsxUc9QAzs6Mr2+3dfz9fYHIwcv5g1FVEX0ky+dtqjNS175NLK
	 yKXuz5Ymr2U785DU5lcM9JHm7RQV7wA/lalrwaDB++gYoqV29B8tkG6aHHY2qXMy5dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ObDAd31+;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC92606A6AC
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC92606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ObDAd31+
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55435ba668so142716366b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598283; x=1797203083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=ObDAd31+RQBW7UUH68u9YYIgcjkRqVOEsOJ7VHkA00sdzbWMr6eLtMwtQHJtpj9r1O
         U38xS6jh5Yf/9lTkgZDcuzcxD/sVKd+u2zsfJHzmkyRoDMvAzKxofHdhFCRn/p2z0q8s
         hlA3/jw0RAx/whOEL9xcYnqx4yCwE3ngEZ//S26cm6jO+YfbR1md+Ir7ymlqivnrVI9D
         YpHQTT25xbQ5Z3JeqflW12lxL1ofV2I0/VD+y1wM3nYoMep3sWRZybmRhNwLkZmzRQP1
         8S5zDl9Bd1/2l4C4iHdcMlY9JDhwyJQnh82Ktg37uqsI/edgwbSc78okPWaGI+nrt4kd
         egfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598283; x=1797203083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=B/9UZKIFP2jdACmiidVLd5OPf77IFKTR+CIAHUUkLRnEam3dcq1hVFNok28yQW6Ui1
         mb1sKcbqMwKVMmXhsOlJDeoprfn0OsG5aFFTQiRbUz60yXyJpUcw9DYRFM/XJ7oyirHh
         5WznKaeSoT/bJmn0YyyoUruX9K8+OVUG5bYFzUB3vIkPo1BoaaWM7ukij2vRAc6xyxC1
         yPAQqK0GoemGXBK0yYSs7cuw/ydc4TrRUb3rd7JDWLIoRXoSl0u0dAiMtBsTFyedn+AO
         zuIqhJn9F2LjWrN8uonaTQNWKVjOkiKiZ7+CDwPSXtQBqq/9oMvDkyqKI2EmiDgmsmOS
         4Lwg==
X-Forwarded-Encrypted: i=1; AL+hErFtK25f9786JCJ8dYL8UKTF3ef8Cm9kQ2Qjdfvu/rmlIFrWwakGcLLX/bkI6fjcFmjjcSkZVVWyS9J0Tf8D/g==@vger.kernel.org
X-Gm-Message-State: APuU4Z85DQnBvddp6jZqgKq+JQaP04R4ww8ScI9QZiDYKkVVpJG0i4se
	0LBFmw0TeuGq/4s4xskQvPsafVJtJ3NJwEODDIt81l9VvUn3kW8oX7E4CbsGN807+w==
X-Gm-Gg: AZFdTZf9xQW2mBmAU+4o9Ro7XPP9qFGvRek7K8a00tJTVS3UeV+DdN3BDAArofvB1TU
	BfgRI+R2p+YOFlrVGrKW2fCJ4vxobWhzGb6Jo/Q+sUI9zLo+JnnqDFPXWlSXiEzOkMHRWgBQPi9
	hcdlIotCRfb1Uqf5uYvfoYRTG5bCgCNsEbyHFmin8r2U3n9xwslgA36ivZNsRvfW2Q3iETVhtle
	SJlJB5bhXKM/3o5+Sgtz+WwMdXXlzQ99HcsNb1VHRMUxvDaPzl6WOxWK7WwgQR8953kSDNFEx1O
	hkjumvGv6+iPLKebsItj6y8wPzafnYhsJmTkkbVjA2F5WQEb6xJ0Q6S2fEFk1a+uX9sQoI/5vJt
	U17Hy4dWabJEOV5Gm2VJFYEJJMRuKQZRK24zJaKM8AqnXNVzRqCR1OT+2xK5P3T9siZPoaYMqpV
	koIdhRA11SVA/KxdsvpU/+MkKvLPVQ937mvw5cUqYCtQSUJ4c0bRmiMgI8AmNvrH0RIsaGFdnFO
	KbitbBaVEYljY6u+1X8cwiEd5xVQE/FmowmNI8whtwiGWQjHBcZrfnP+hah9xnp8+pzHRJQwTMf
	fOf+q2r3VTRjUkS7+AKtSuBcL39Duy0Dyo17M/pYCyN6QT324JiuYvKw9QocqaJw9yKiOCI120F
	UYALzi5uVwInwn9IA9Ma5qH/s8J94c9YxSIBf07Afboze0zQPbZRRSIdEeYyY/7boSEcUGZU1K9
	5CtA7oqDWYY5a9msViy64+osP9o1HzPjrl6FRwtxSUnQdH9jXiHAi1eECFuarR6Obha/Tezvppj
	z6kkSeynktpfJWI/ezELjz7oJNDsSJzBwFGembBaVdHBpMHkxBWJgquu1FEVI9yG4L9bSPPojfj
	H5qnQ+Ehf1E/U8ENIk651XoE88jc9s4v+vxzAUK1WAg=
X-Received: by 2002:a17:907:7b99:b0:c52:6163:7068 with SMTP id a640c23a62f3a-c5262542f2fmr468507566b.33.1796598282860;
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 03/13] wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
Date: Mon,  7 Dec 2026 00:04:26 +0100
Message-ID: <20261206230436.620621-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_ce_rx_post_buf() and ath11k_ce_recv_process_cb() arm
rx_replenish_retry when a receive buffer cannot be allocated or DMA
mapped for a CE pipe, and the timer posts again from
ath11k_ce_rx_post_buf(). ath11k_ahb_stop() deletes the timer before
ath11k_ce_cleanup_pipes(), but ath11k_pcic_stop(), the hif stop of PCI
devices and of WCN6750, and ath11k_core_reconfigure_on_crash() do not.
A timer armed before either then maps and posts new receive buffers to
the rings that ath11k_ce_rx_pipe_cleanup() empties without the ce_lock
the timer posts under, and on PCI removal it can fire after
ath11k_core_free() has freed the ath11k_base that holds it.

Delete the timer in ath11k_ce_cleanup_pipes(), for all three callers,
instead of in ath11k_ahb_stop() alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c | 1 -
 drivers/net/wireless/ath/ath11k/ce.c  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..5dd2b2e7b29ec 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -402,7 +402,6 @@ static void ath11k_ahb_ce_irq_disable_sync(struct ath11k_base *ab)
 static void ath11k_ahb_stop(struct ath11k_base *ab)
 {
 	ath11k_ahb_ce_irq_disable_sync(ab);
-	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_cleanup_pipes(ab);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/ce.c b/drivers/net/wireless/ath/ath11k/ce.c
index 1e08b0970b148..c0655a55a8261 100644
--- a/drivers/net/wireless/ath/ath11k/ce.c
+++ b/drivers/net/wireless/ath/ath11k/ce.c
@@ -866,6 +866,7 @@ void ath11k_ce_cleanup_pipes(struct ath11k_base *ab)
 	struct ath11k_ce_pipe *pipe;
 	int pipe_num;
 
+	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_stop_shadow_timers(ab);
 
 	for (pipe_num = 0; pipe_num < ab->hw_params.ce_count; pipe_num++) {
-- 
2.53.0

