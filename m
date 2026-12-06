Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575477;
	b=T0d/GQK65o5X7vWcr6UEalo+G5yrbDGkhmoP/Q/TxgKWwu0pfuJrnm6NDNXmYKUSe37+
	 XFvlkT/uumc+RX3+IOmn8a8WX10E4/ZkqODNRJn9I5TW/gkEwGJ2eFfu45u/FeDOJ4GnU
	 WRcjapJaMLZLXlE0XosqoBVKTQ5bXQYGshqYHPyUbjEBHLCDD0Sm55VV4eePmo7a98T8A
	 uoSOd3CI7MlPqcTuHzcmZ4nY0YEaM7mqJn8mqDw9EyyCP+QURZH906ACFJ+4SvlmhAqF/
	 mK4yEeJitf9QkehwrXA7bYG8jattMyukdFqFl0B3vya4xAa22PmCFghS3oC6wUpJIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=;
	b=to+C+yUqsYd59nySBAjGy5Y8gzcMunURIXggzRP+Y7X3TQYAvV+6+NYUmA/AQSGPiM2o
	 pn/tpidmFd3qbIRsBzvX5NlOCrP+/dj1gqTnvjCXiHJzgliy7flILOERV7j4PyK1q2gHr
	 RCmeoKSMBevRtgygr8hQ0UE9/jX19/3VNqwT3jHDkdKVPpDwNJ/5Qj0V1U/7UcsxNTFmI
	 P+a9UEtrfj8s4RXHI25JsQW86IbMu8ObElFoSiW1SUOZCUoIoX/V0AmXAxTbJAGz2jmPB
	 70RsAxm5QWIl5ZQG5dN8keLQhkSYbKsiBl+n/SLUIknYItdoeX9VuDsHR0JH+Ogl2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ct8V1pY0;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1068F60A383C
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 16:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1068F60A383C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ct8V1pY0
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2745359a12.1
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 08:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575475; x=1797180275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=;
        b=Ct8V1pY07y9Rh8iYDvBhz/9DrEjY29YKkUCyhTf7ghIyhrkw29XsxCDZfCATaINQtX
         e5+MvuDBu9a0FFNWFsy+9+kozq6h9gk5hYBNZk5GziM7ogG23X/lMtXyrosK0s9qNIQv
         keR4ApQDMpFhrz7kcm5AeFh9ELxU1VZK4tpc759LVtov2BdJAcscEtdVOo2Ar2pJ3jkK
         BMM01coaFenr1oX8752zPcZBqbUKI95ORDe0VmGUmQqpyDvpbjt2S9POKIU+piITvtXS
         J1yGfB85zZ43MpwL0vcxUxDSyHJro2d89HOf6DuseA4YOxyGVcjkU6NPt8JHyXlQVJYX
         wShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575475; x=1797180275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=;
        b=SVgbJQHGs3zWVhQG5UC6GRsYUMW08pZksY9vL8N39hqDHiTLTI+hvaAI9otpptlYA1
         e3264I+CJLhgq8eqOss1S57KC1ILJUglQ5WLUPssFO1refN0HbdnZy9viHJAFSHDZSjm
         kxeWE2bdS2QPzAgwUxgb/QbIfHqGBLJquHzhBqP3byKDUI4a3sseGTdfTHguX5Q3DB4N
         i3slzNdzxAbL2f4LY8ktnwAM8pnXyWbYj0/Y10GUFNJ5LoNxT5HOyqIh+FGh34Y05nA2
         74jbw8s70RTvRF6L2ua6SSPL09Jy+fU6qGksFNwmW7zpeFMc2hTZmnG5ROn2Xs7lFq0m
         M1ZA==
X-Gm-Message-State: AB4q+uHXXGdagoeJLtrjNWO8be4in4KvlWbOehQTsyaodKqq4XE6kX7H
	Ztawxzao3IAlb82Fr7uV1hZ1wWEVSBG4qXZeo4Iz0HuhMPUWHie6zzIkiyLvFNyRiQ==
X-Gm-Gg: AZFdTZdxXb8YS8gTEq4wLA9CSFqmG2dAi8DmyZw6FgwGZVSSbua8cYM0srTagMpXPor
	Nuqp+7WTSZgZ1lekODYPKtrue7NINvYth4PLXoc1yCh2ZC94MHhN5aU9atPh6a9PoKBmwZ1ykL4
	BZfzw7/hCfbGSA1kQcVAwsUzeiwUz0RVPo4i/4RmkabpJJQMR4qA1C9w/uNF0KOFF57Tc36yUpF
	9heXwCxOXVrbAknEoB58c6l3xIfIfd8zPaBhkCZnq4i6exAyhhb/ZMPaJcPZmYCf4LfaUmgRBpU
	kiW9YOozEqcaq8p9dX6xTgH54Wa8qjIPNQjVZG2m291JMXa7RR9VMngauspB/cPuHzJT7mgYaox
	dIHrkIxdglC20/JdNIy+hSBYya7/mB8X9Go+cpm/0GCWrUYEkamuq93A3Xup12YBLuWQGRectPQ
	P94pnjyOVhXoysnaIvgUdHN6Cb3UjVkYeK6RGm/P2qiLOAgF5dk9p/A2DIwYJwEjSAnfvDKRamr
	Soeh9XTwfxE7WwRq8ixzDlEHB9XOidiKp+zJateCicvu0v7wujUauLXETmP4G4k1I6Frk4G6fvQ
	lU5mi/Z0wzSamS41DeS6GCKow0w/a0jZepByLupHebPYDvgNSrV0fn0c5VKD0SK4540oYbPJFgx
	UF8LmPPveHtX2zOMD7KKF9SgTXsO1LlY+0CYllMsEGYYntTsaq03JFS6qhkytfytM5JfsZt2SMU
	4BbNZZyvrbbL0U+FbnNyqxkDbnUvOB/T1SXJ5HL+eh8QqBwkHLWMUUxpW61ZxrMlm3Xrh3rBQE5
	iJa50RT8G3bHIKTd3H4ZvUSV91U+P23OWwUawHYU8LQ/MVSa0zKWmex3mEmSSr+0SkEmNJqDt3M
	XnmlbAIerZJYnusl7x/kYOm/ITFN4r+HdesV1Z92JPI=
X-Received: by 2002:a05:6402:4447:b0:6ba:889a:1d61 with SMTP id 4fb4d7f45d1cf-6bcc1f2fa16mr3827270a12.20.1796575475504;
        Sun, 06 Dec 2026 08:44:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 14/14] wifi: ath11k: set up the monitor reap timer on every target
Date: Sun,  6 Dec 2026 17:44:12 +0100
Message-ID: <20261206164412.2654357-15-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

ath11k_dp_rx_pdev_srng_alloc() sets up ab->mon_reap_timer only
when hw_params.rxdma1_enable is false, where the timer reaps the monitor
status ring. ath11k_dp_pdev_free() deletes it with timer_delete_sync()
on every target, so on IPQ8074, IPQ6018, IPQ5018 and QCN9074 every
teardown deletes a timer that was never initialised; with
CONFIG_DEBUG_OBJECTS_TIMERS that is reported as an object that is not
known. ath11k_dp_rx_pktlog_start() arms the timer on every target,
where ath11k_dp_tx_htt_monitor_mode_ring_config() and
ath11k_mac_config_mon_status_default() arm it only without rxdma1.

Set the timer up at the start of ath11k_dp_rx_pdev_srng_alloc(), before
the rxdma1_enable test and before a failed ring setup can send
ath11k_dp_pdev_alloc() to ath11k_dp_pdev_free(), and arm it in
ath11k_dp_rx_pktlog_start() only without rxdma1, as the other two
places do. On targets with rxdma1 the monitor rings are reaped from the
interrupt handler, and the timer stays unarmed.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 4f2fd68ca4771..cdc7754a65f95 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -586,6 +586,13 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	int i;
 	int ret;
 
+	/* The mon status buffer reap timer runs only when rxdma1_enable is
+	 * false (QCA6390), but ath11k_dp_pdev_free() deletes it on every
+	 * target and after a failed ring setup, so set it up on every target
+	 * before the first ring.
+	 */
+	timer_setup(&ar->ab->mon_reap_timer, ath11k_dp_service_mon_ring, 0);
+
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rx_refill_buf_ring.refill_buf_ring,
 				   HAL_RXDMA_BUF, 0,
@@ -635,14 +642,9 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	/* if rxdma1_enable is false, then it doesn't need
 	 * to setup rxdam_mon_buf_ring, rxdma_mon_dst_ring
 	 * and rxdma_mon_desc_ring.
-	 * init reap timer for QCA6390.
 	 */
-	if (!ar->ab->hw_params.rxdma1_enable) {
-		//init mon status buffer reap timer
-		timer_setup(&ar->ab->mon_reap_timer,
-			    ath11k_dp_service_mon_ring, 0);
+	if (!ar->ab->hw_params.rxdma1_enable)
 		return 0;
-	}
 
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rxdma_mon_buf_ring.refill_buf_ring,
@@ -5931,8 +5933,9 @@ int ath11k_dp_rx_pdev_mon_detach(struct ath11k *ar)
 int ath11k_dp_rx_pktlog_start(struct ath11k_base *ab)
 {
 	/* start reap timer */
-	mod_timer(&ab->mon_reap_timer,
-		  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
+	if (!ab->hw_params.rxdma1_enable)
+		mod_timer(&ab->mon_reap_timer,
+			  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
 
 	return 0;
 }
-- 
2.53.0

