Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660005;
	b=clwXd8QWNN5VupEm0jgtpmICFTgLbLrKlbXyJhfhAyOdPs/RbMuz2d5k2Dsc/8wBL9vm
	 gIArkd0TXAMImxtW7r9ddZFp7ouS8gCM/Xc91o8j65E59MuuA5hsAZWilnN0vqab/BAzY
	 jv7pfkxZ69oh8CvfclwSdqw6TzCichyO2ABP2lcZ61Wxa2tNfop8VYYfGsY1Q1UI3TcFK
	 r2ayS8KG0S2nQBoUQQ+BYezgRsBIFpr8lfX7a36uiA8S1Ps0QqeIadQmQdfzZDdT2Rjlz
	 lFdhnWqXhWo5yaeYFt4V/afnNw97ezlkBL3tRVNUqkfLdtfE7I24NRMNN6ZwtUGFBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
	b=N26lyLZiIs4NsZumkVVaA3mVcU6PPGwErUuXiS3pbp2X+6kwRFzhaqylISqNPHVVDejn
	 9MmdZKCYdx32ei2rzeKPtphSh/nUxoxsm/sHLrej6lmuNjw7ps5JZSJadezZaqIKpPiyk
	 0EAOp1DX15BCNTulDWXbYMXO/l5Tu/2SBOxj17Ei+ZbbEqaYZnHdg9khmvRZxzv4ypgPX
	 oNQTHoiUroecllEXqruJFOlpVredwsh2VBuF6p6y9oJy8+ovaQCJOLczwVCKrTy78M9dp
	 zC+07ATJuotLh76trcBB91JmW4oqFXmhK5XGOZ4HDc32Xiqg6l1nIRQK9O3FwYbrL5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=htCskmzT;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0D1606A333
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0D1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=htCskmzT
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598f0c533fso103515266b.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660003; x=1798264803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
        b=htCskmzT7gzwGCzWavWF/8/vgR3Ozsw20kBoACSgH5VY3lkie5fPamPl/il/Hzsb7o
         u7t04r6+88JWzRZ8VbY6tDID1aLQu9kKxscAiEYuD9xsGk7punSmJkmV9VKDzivdsjdQ
         mSZ0TAau3sWzZ2R63l8XfLz2kChnq11VBG672FkrvrSP9AWCgRoXqBkIgOg2ByjSwz3J
         vRwZO/euohtYC5cpG3Lkg6mE3H0KJwr0vd947gAtBTUhVKfVOc0WTTrQ0oN0/vA6FEzg
         3HvFc0B64X8reCBjW5dJUqye5pj5RyIJNkL/Upn7vDcax6JTAV650IGWlVSV9jY5g7pt
         9tZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660003; x=1798264803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
        b=URfbq4rQKw3qbpohrIzrWVXwZEzbIKAlxUhI9Lv+JUKoka6pUcdXisoM1x+JtJj0It
         m9+QZnqd+dMgnnFAfLmqZpHEM5BSRtvJ6+321HR2FH5WNNm90YZ1P3T7k6x1LS6G0jQo
         X9lwStERdxCyzbI/ncb+/5j//D2oeItHgj3BopXUaf4E/FXw4PBKL8KW/a5A+3rPNAqz
         BTKdxuTT2g/Fp43peqIt7b/QLuAmGSX13y4AZmi6iG1lNaBZ2nedbWqdYYOQXZwGM1zE
         ya2aypXUKFaajHXCOxPlzEl3z52pnBCXRdm0jBhpQFNp/tg959idr/CIg1/oh/Rq9KEF
         9ylQ==
X-Forwarded-Encrypted: i=1; AL+hErGvzO+DFzTkzd65mT7VnCNAMYW/O2XUUxW/YeSOIC2HkDAfvX8w7du5x1xEQq2UWX3vzoRdWIg/ZO7Hu+em+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJC/XuGMD7FPeHLwb79/v6wk7jTqWIcqlDNAqaGAN1IkqfqLys
	FJj6v2SMpeNK+2y0Lx3Xdk6N441FQlZKhyyEHzp82zL/zqwKtlt98rFCISRkA0JDNw==
X-Gm-Gg: AZFdTZcvMpgRPXNdhRIOgv4s+meTuoaDif54/IoP82bZ9w46TfI0kmNYd81ihV5/FyP
	OuY4PxSivcxpdntA2wRDLENw/El+oWFECLGLZEGzQACQKG56DZ5sQl2+twm0YG2Esa2Mlc3TRw5
	TQSMg6bmrj1YifgPCNZmtAFWubdqWp255BsT9O0q/NqxZOmrneGeI3m4EOYyWJM6jZ5LEB6VhIJ
	lj1wUA3AgqQ1tPQ/CVcKyKf0MUM9Ob4kdRnOJ2Eps+v+kkq6goGnkxlDvGJ71LqpQFMZVyV20xL
	RzVVFmv9wvxHpAEigRdGp+CB5CRSK6vIhBjBfCB1Um0tZ1LpV7JZU8o7l8MC7G2/nlG4X4LqZ37
	InEpt/PzgnW/ryESJI9Y25ptiMB8yguB3ldO3ykMt1z7eF4+a1e8VXUr3J9RkBuKGloDoXUiF2d
	pudbPMF2hLaO8QZk1gk1qFzZFb5Q3rODulgbXWnJHJYmtCuhs627W/Ul8K1U/cayZNtgAivrcHA
	DTtgZ6haqRY3buwfJ2yXUW+vCRyl5FzsjixPq3QcjT0D8VtrCuWSbN1zG+0mUHK7mELnzo0iDS6
	RoL42hZQQP1aUYuR83Nxl/rMl2Y8wH5T8gdX89PRA7JmOWDUVmRFmGOA0FpOHBgb3RhxX2UL9XE
	GxJEYoYAy2Jk0bqW620aIITxD/7ABIvoaI9xobl9tYUNTQDDloyyBSAUn1xvv/MYWe+If++u9Y2
	GwT+8fzcu9GSwtit81YJmO3bPyBPbDOwyRujICogs4c2DiYByMI+XwTRjDWGkN05n/hiYRuVZNZ
	H+wTulJ+ltkoXbwrRHPv+Z2EZPOTWi9AxjRaQHopoXW1iZDIxGOQK7UxZYcJz5nMffZI4mthEK4
	Q0EvZ/mzIbi9G3MNNoouFi3fzay6ETsHzQ==
X-Received: by 2002:a17:907:2d22:b0:c54:9fc0:dfdc with SMTP id a640c23a62f3a-c599c6595b6mr31628366b.16.1797660003160;
        Fri, 18 Dec 2026 22:00:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:02 -0800 (PST)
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
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 03/15] wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
Date: Sat, 19 Dec 2026 06:59:44 +0100
Message-ID: <20261219055956.3803827-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d455e805de70 ("wifi: ath11k: rearrange IRQ enable/disable in reset path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: Fixes now 7f4beda2ba03 and d455e805de70, as ath11k_ahb_stop()
    deleted the timer from the start (Sashiko). No code change.

 drivers/net/wireless/ath/ath11k/ahb.c | 1 -
 drivers/net/wireless/ath/ath11k/ce.c  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 39505072072c4..ee4a30a66e3df 100644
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

