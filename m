Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994869;
	b=ReTM05vLKggQKAUzjdbkV7pEXkqpc0ZawsyPAfhBoXR75r5Mw22vX7a/qdkmfQZ0Kai3
	 h20IyJT48Qq3s1KcvPMyoFBK1A9scWzfc9NtXlXfYuNa1lb9G7lUfRe4bxM0WmLOGAkZx
	 oPdhyXCLveToUcpvGVRIQGy3fgaleaa0zKmGJlnJpYj6y9NuPTxLPEVa20CdweBiKWdx/
	 S3Ib3O2tAhaJRErDGjpAWG9tklDrLGTWbHM3y+7vJaN4fI6PXKwFJuAn/1T7riB3ptkGy
	 xrMGddX/l1LrcH4KYbtogY1yNaFhp1ApJUbAh2yrKDy0JYJaXDgiUv3DkX4T+/YjlmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
	b=RvQ6X9bQPYhYc2Xl93fmhEPGrDv8yp6JgwX3K14pi3bXirZkmz9ezpKZTsuwjzieH+BS
	 mh6+Ip7ZxcZZwRkph4qQWLoln5NQ4/bSSXNxWh8asUYieFrAWXCkayYQL394DGeH/RXDH
	 gxzWbo25q5PJ15+mm+KXi1/Bjv6OJJ+LE3iTcY0+sSdZPHee0HW162FiptFJphjZUYrSm
	 pTycen3GRPnv3DrWl+Yifrxi58GSxKTiEWPHvQOf9pEnYaCz2u0U74336DCKIYtAg0flt
	 LGy3T6Xfxrk1snAMn960XGHQKXtR4LjXgymhjMAwVrGGAuv5506byMo25f6WCoTuyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H1CPWsve;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623DD60A2623
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 03:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623DD60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H1CPWsve
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso173650766b.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 19:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994868; x=1798599668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
        b=H1CPWsveuywZgHrhK+IH94lcwOQDGK+V9yJV1Wbweo8aK6+LBjDz1YG+s+6tfDoihZ
         MKDGVmup2rpYnpD+IvtjU0HPMUjZXLNo1FE47alyDUzV20bNPIDpqotOMJqhDz5te6H4
         MEYlHVvH6AA5tWF7rT6PfADr70yf7ubaNtgbWTD7yuJMpSW6/yZT2xnRdh0tYQxeuTTl
         XvwF4EBoMFfvL558VEWiAfzRiDj3ubFc/XXVgFLSxWBfUPXjBe9Zv+6IPRZyT5AbYv+9
         lf94io6IoDofBgSueB9gGTI1drA4Om7E0MKsF6FZ4jwrKYbUVgON98bKFMLWyAdVhtMl
         I+Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994868; x=1798599668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CNyBMHJKullzpW4MqTwI76o13ynx3s0jwAf7EU0zDl8=;
        b=EovOszhfXTYNMRB+g2Q8SmH+oTrxWBSICgt8W+rA/jyrxQK3g6spM5NI1RdONoRvSf
         RgKfOfAK15IXUzEY3zT+oD023qmxDFYf6A+cwl3IMA9QrHtf+VAUmM0+iMXrtk6lsvC+
         gG6/hu6oAw+cbYWgdWtJW1/bBWQTPcqRJKxxEvJg+M7OH8LFl12m0GYKYy8lTt3rPqxE
         im6s8RIuvGZ2NDqBMQPPtGQ0GatJX1kxBU4IyItxLb6Gui43/SBVu7yqLCge2x5/Bkod
         KsXyKBh3LVqkius44jz7UZznjaIiOET51s54mzEDSubcZYrNjV51YHcc8B3WAnoldtQi
         Q5Cw==
X-Gm-Message-State: AB4q+uHpqMn41hkUzxpzGFiRu7mZp2hngEFvwPsb1JiHZwcgsva4q9FB
	1kLzvWAU1UJa4XaLEduZerMfMIOR4H+1Axc3imnSMXvadwo26kzol/pYZn5edlYQBw==
X-Gm-Gg: AZFdTZeiGIDO+WcF7KSF3qPqTiclOtcIJMxtaCMt8CwClz61fhvQCVS7V3ZenYrTXMd
	T4Zzb/OqiPtb1ocLRDy0+1vAYZv9vMxIwBuJ1Ovl0aZ72HSSfHTw2TUTuRsVW1YSYGmg7+qLyn3
	7/144NNjaHCgXkuUgQwO9R2w73wdamxRAlFCRbdrnaRrM1Bby3PqkJVggoca7e5Mo6E6YFWuYdd
	CIbx+pPS260tPaLdTtZV9SMj9rZ0ltO3t79VcJmkQWqJgoHXfWo1BGjbp4i7C4R/wk8DN/i0Nct
	XJk+guBh94nzCHPXArm8gm1XKz5OzlKFCWj0GkpTdP7/3cuR6SYrzsiAF/b0maTuwwO6q2ymOsV
	hZUYNY1QNjEurEMcR90Ybg6ltIk2RW8WqfWyPzaCdIWGXYXFzJYv3E6oSqj6pqeXLtC09nqkmSV
	zYVUl/FF08dMC1L/FDz7wAKSpWViYXqAP/LEvYa7GjuLeaa4I6tmmD0xZf5/1ZcwAL7fypdVcIT
	+QqFyCXJA2f67kve5it4zPiZilPMNqlZsDHE5YwBHcsRXijpmCbPo4yjeb98oebWlWySPclWCcY
	018Ix6COG81gHCmAqh2Fs+Z7f6uPUnz2wWPo2P89duWnRIYk8W0D+Umv5llzrbOItki4PiUX5dI
	GV/Y2T4z0SMQ2cXjKDAltkCGX1WVYuy6S1yXbvVsUMMRmlH91NeossNg+nfoWDwm+bVlDI/pnXM
	lnnbhbC9z1Ao0Zybc3wuRC94uGfUpzO8VnLhfG0ZpBZ72qqZTuE3QMiZZq6mYRPW47lha6repoT
	Dx/Rnj+Gu+QTHanAN/OBMQuASaXXHMzFhLyTAW3lWgj0i7ZHc0rclFdjodD4gwht3cOvfyeD7HO
	llyNprJ6+JrKeEII4zfvDV9S18LKy9FNhg==
X-Received: by 2002:a17:907:3f28:b0:c59:9748:a2c1 with SMTP id a640c23a62f3a-c59ea8016c7mr275220166b.10.1797994867721;
        Tue, 22 Dec 2026 19:01:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:07 -0800 (PST)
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
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 07/15] wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
Date: Wed, 23 Dec 2026 04:00:41 +0100
Message-ID: <0c84e5196a0bf90ee5cf4b9c3c922f50bf6f03e7.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_process_rx() returns early when a reap completed no MSDU. The
buffers it took are then not replaced, and those of an MSDU the device has
not finished writing stay on the on-stack list and leak.

Process and refill whatever was taken.
ath11k_dp_rx_process_received_packets() returns at once for an empty list,
and frees an MSDU whose last buffer is missing.

Fixes: a1775e732eb9 ("ath11k: avoid additional access to ath11k_hal_srng_dst_num_free")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b1d39120b428f..acda84752218f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2878,9 +2878,6 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 	spin_unlock_bh(&srng->lock);
 
-	if (unlikely(!total_msdu_reaped))
-		goto exit;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		if (!num_buffs_reaped[i])
 			continue;
@@ -2893,7 +2890,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		ath11k_dp_rxbufs_replenish(ab, i, rx_ring, num_buffs_reaped[i],
 					   ab->hw_params.hal_params->rx_buf_rbm);
 	}
-exit:
+
 	return total_msdu_reaped;
 }
 
-- 
2.53.0

