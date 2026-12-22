Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976520;
	b=pEwtUshQtKeexORwFsiHaQixXma/6QyPRg8TlNWH5vYfk9p42YymvuJm5t5pYPF9woSl
	 FVqGR7dAGEsqityUo1wXiVMizglr+5Hx0uuwMdT9QmD8R3w0EY2Xiz8OdMLR1I5RwDdTd
	 KAj6bls10wccrDbja6puvKvLHT8ezHkI1x2gQDxOMCIxvscgzu5PagDU5neYF3L8GrZOW
	 +oJ51UNh2oCf2MjZDM4aSkhp8Izfn2xfv4gimx68IV9M4IgcRtYX8XGcWrZ4lcyWCUX5G
	 FzIDlaMYDpBDu1vsxSC50T1uO7COP4zBvkpPxaEdEppSuNq7ZOvZuTyB2iOJH8RDWqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
	b=IalsmPMwXLtBsWr473faCGJVndT6r4fa9f5mfzuSmT1uveq6maKGu9WIgFPAI3Yq4/6+
	 boGnCbQ+q9METrKAuab+llFPRpAulbURej4+EjJO/t9PBiKOH+bhUHRRwjA5DQjQYd0jA
	 zYSegX345zq6s4ijg3FfsYPlYVyJalWg/voacReywVV/eZrPPep4UrTKvc7gjZtBcknRu
	 eK+Qt2YpCu2F6w7VjHIT/l1orZ94dkMYZgaSHwIb0MQmSvgptAxFLxasA9InDyTBKxDsv
	 wFooBsqC6mA7ow7u4/eIc2hXp3Qkd2+kieQdpHqO9wT9qE5r922KTBzo/pvGKXhb1Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s0QA3fXQ;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB7D606A68F
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB7D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s0QA3fXQ
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso1422357a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976518; x=1798581318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
        b=s0QA3fXQ08vD17d/+xeM/c1eKKkf9F+EhOn485O8qMbp0lawPcGY5+yZ4cCVsqKBCz
         XQZYVygtGSHJHalRFMEXxBwf8lwstloDbF73XTSgOfTw+dy1KUMfAjrrw6lucOFoMu0f
         oGirQnA5P8xc8lmKDWmPjmwIi+y+2j4dkkQXpdW8LqpgCMBNnfh4Q5IQ69bH3NRkeQr+
         ANBS3IMNHvA6jO0SrOMpfvGAj9mgieYdQKSj3P4pbSzoKTj+ZlTOLsbjnHypQX94XHyf
         nlngM3bV7h3gM6XCShLwpAVGgzRIp3m4Dt35UQgoYj9vHCYVSwzgBkLsypGFpjt3WAP8
         A2YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976518; x=1798581318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
        b=c6N4/W4qk9/5AYNXyHTvjcmZkvOoAL4EbYNWU5TH4Gin1pbOpLJJ8yFY3QDJ/1MtlE
         3Mjqj8Z4TIDUKqARQRBMQ2JgygH/eH4qV6QtlD/cMShw7uH5IGhujBmjMvMrDsSOB3SC
         UH8BDuoQn0oI4m+SbJ/lzzOKVdc+sRlz0P9aca+qAq2SrJN68pirOCgDkGlrUS2/KmIF
         bHuynsIqO0fhQzOfBvsl6J4HAp8viYSX9MI2S1cKjAU6gHB5oPTjF7Wb6VPvqFftmz5x
         XQv7NjIecuYBpxxp5W0t1ypIr/e+4h07xNrKsiC68LgFMwZuWKZCyzL4InuUPq1wq0E+
         XxAQ==
X-Forwarded-Encrypted: i=1; AL+hErFaggTnxDt5Ye+5ine9KEqreFhey/S0XrF2esk2jGBDxTT62/d3oHWr1PN6mnRO0zmV89sM1BTez71bIkEM/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHthgFAG9vqZc3Z/9kJfSsvqcgsEZm7flww+rKAOeMZCA4DdR4u
	3ei1aKz0ODHUQ+KOVU3Bj2WpSTF0IaAE4Vs6mRDv698MRihSoqeOvLRUE9cwsfEpjQ==
X-Gm-Gg: AZFdTZf0fjSf/UOuMoNy3IR+IH0XyUD4Jjzr4znCzeIvveOt+3/jf2QfHpaP2XOUbNe
	MczMEaYKadJ8Ho4or/d16F14OOwTYEsg8oQXY2Kium1XNdrd34TEGRIGKIAVPJMObtm6uy1oOc4
	hBcoCa9kbxlEfEKvjqkqk5at7Rnss6+4RrMx6Xb7qh/bWGkrE1rPrFt+ckaEHRhPLBckzA9oTJ5
	fFzk5qur3b0kCzFn/DPNkojlKHFEUU4kgtqXeWVC9H9UbzJCgzGyff7NYOeRGhNTwDoi6Z3xfVA
	rRTATfy6pa1UKSZrrU7j3bZdxcn6B3Imm3D9+71nJusBW531Pkrs41L4TL9lmmZeWKKio4b6Gf6
	Uo09SnBQS1EQHBhEYdu+e6w/hKN2gZRK2AlAbg5kue8z8v0Wzk3jAgtUhexjywTxPrGlnElAGFg
	dAjU+l28mO/vTlZpqjYBrWJBMJHINLu0eTkd/A/c3M+pkZi+5qphMXVST2gaLWcp/gjyUD+82dp
	fjSSR4l0lGcr1zdUOvWTcVF8gKX5bmUAeKFTrJaUDlov0jvx/+KFMcK4KPTd9puEaQu8Nvo8ISe
	naFEapxA2GXPnUJ62rCT+joY87a1ISdKTBRQhgKYWTOoy/O6gR2fQZHdMdyEqTFnvFcXe2OkWdP
	JKylnX0SP1WONQiboJ97Rn4PoEGqJEqAQsxogDilhxMjYV26gS9Nrd2E2NsWcFOTr/6YwCDDPeJ
	kMWRlNX3aUmudjGwQqx0DldM2yrwPEslGgnb8S8qhx8p684/7MSVoOsVRhbr3qkO7fAfHYNVA9l
	i96W78QaOIj1bC1H1w+dtnoByDawWik0yPjDy7g8eH/b15IhdHrL+oahd0OLqx1o26UEqKkS96k
	29QvTceg4v8tiApGNov1jKhZjJ28iXw=
X-Received: by 2002:a05:6402:2105:b0:6d3:1e46:d8fa with SMTP id 4fb4d7f45d1cf-6d31e46dc12mr1950970a12.13.1797976518636;
        Tue, 22 Dec 2026 13:55:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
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
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 10/15] wifi: ath11k: ahb: configure the IRQs before the firmware is booted
Date: Tue, 22 Dec 2026 22:54:52 +0100
Message-ID: <20261222215457.2646267-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_ahb_probe() calls ath11k_ahb_config_irq() after ath11k_core_init(),
which has already initialised the QMI client, created the debugfs
directory, registered the PM notifier and booted the remote processor.
When the IRQ configuration fails, the error path only unregisters the
SSR notifier and frees the CE pipes and the resources below them, then
frees ab: the firmware keeps running and the QMI client, whose callbacks
post events into ab->qmi, the debugfs files and the PM notifier stay
behind.

The order was swapped by commit 166e22b38aa3 ("ath11k: ahb: call
ath11k_core_init() before irq configuration") because the ext IRQ setup
needs hw_params.max_radios. hw_params is now set in
ath11k_core_pre_init(), which ath11k_ahb_probe() calls before it maps
the resources, so configure the IRQs before ath11k_core_init() again,
as ath11k_pci_probe() does, and free them when ath11k_core_init() fails.
Nothing can fail after the firmware is booted then. The SSR notifier is
now registered after the IRQ setup, which it disables on a shutdown, and
unregistered in the new err_free_irq path.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 166e22b38aa3 ("ath11k: ahb: call ath11k_core_init() before irq configuration")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 893a3270394e6..736fd368f8c66 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -1285,26 +1285,29 @@ static int ath11k_ahb_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_ce_free;
 
-	ath11k_ahb_register_ssr_notifier(ab);
-
-	ret = ath11k_core_init(ab);
+	ret = ath11k_ahb_config_irq(ab);
 	if (ret) {
-		ath11k_err(ab, "failed to init core: %d\n", ret);
+		ath11k_err(ab, "failed to configure irq: %d\n", ret);
 		goto err_ce_free;
 	}
 
-	ret = ath11k_ahb_config_irq(ab);
+	ath11k_ahb_register_ssr_notifier(ab);
+
+	ret = ath11k_core_init(ab);
 	if (ret) {
-		ath11k_err(ab, "failed to configure irq: %d\n", ret);
-		goto err_ce_free;
+		ath11k_err(ab, "failed to init core: %d\n", ret);
+		goto err_free_irq;
 	}
 
 	ath11k_qmi_fwreset_from_cold_boot(ab);
 
 	return 0;
 
-err_ce_free:
+err_free_irq:
 	ath11k_ahb_unregister_ssr_notifier(ab);
+	ath11k_ahb_free_irq(ab);
+
+err_ce_free:
 	ath11k_ce_free_pipes(ab);
 
 err_hal_srng_deinit:
-- 
2.53.0

