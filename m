Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976512;
	b=wcHsByxpujEtdl/uHruo7g9aGq3lYueZ005jf+D+TDCqRnrUksSaBWWaFjRig8/5D07V
	 kpPScWJAg6r83mGE1cQ3hM39p35AOR1TN0A6uHn4uJ5to01sCFZgfiOTUHEwnRWz1ILws
	 hp1K5WGbdHeKBcYWp7ggdsFU3VDls/k7o8eUrNcdGnSC4oj9pLVn/Mw1+CCm1ClCvS5Fk
	 cxeVBagMWFsYI0ZB2HID/2UL8aVDOViLMW0QRCRnHsy01vbYXiu7aGLKh9xXquRomIyg4
	 XZaWz46SGreZ6s8jfRKMuStqWKbszK+0WyR5355Dfc25ZJtfqlRALIhcKxAAqv1D1Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
	b=DXpYpSSRCJ4JtqbqluKsmsJ5hPgmpgelVQdqCE7Nd9KeYKbi9dmhoT3P9ACtct7G9TET
	 kihCpIauq6yzQzxpkKKAgP1yFfKrpL/pW51t0IgpJSGUlKY+jJjONzelc47asZ1mRNCxE
	 igNe+id7TFWViJrSrBVS95Y0NrdH9CKd6F1q0RpIf5ttuXVAZOmkzyJlHExDE9Ey5s10c
	 JpodMNa/239em3BZrovWk+bow5OFkvuVMPYEkThr4twaTOm79lD3frWSomo6DuvnxeXIN
	 QFDdj5TQ71Ewm5/2+JGrGJz5pxZVPfbdZcmOBuj7l+IYFuTyP5sOYzFaXf+077EOK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="g4xd/Eb1";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813B4606A681
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813B4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=g4xd/Eb1
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so1252521a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976511; x=1798581311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
        b=g4xd/Eb1EdzenpLZA/UggH1UGATXId+q8AnEY2llGPUu1ezBpYCRGFysinsZzp4xYs
         ALuWoDAJjCwwA2OqWFvg5pbo8w1T4goOPT9AR5acnNeJefcsM4bWF7eR3aOq1BXDeQJb
         4UQT9LUNf/IltQUiuV1xl3EZTHwk6Qi6+1MaR/oDPVav56I9SL824DrN+v4w55BsK3Zj
         wrt37wENDFRtNxbzYsCNudlaUKXXwlmVXyXVSCzMBscaV/sjNYln/fMkk1NbUYKBbO46
         9E145fWcl5k+p+ypGRLWDCmbVU9e+g1eurdqlu5EQh7kq5+zpBR7/Udvt4v6eFjxpghu
         sLvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976511; x=1798581311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
        b=OjEUpw7WHUr4Zny+s31zZDMXCenw6P9+51KiTiprtv0DjVP7gjYe+ykHzf7Jp8r1j2
         LeWwn9nB9vDEVnDazeC5yKsXioE1JnR+OA5XIgle4B54ayNSbL9O+U8SNzwGwplZ6kZg
         tj08f/i29Wkh9d/odItDZaHhNN77aK5wvJeC477JR4J748aeutdYziOwq50r2mR5+YYF
         56z8AP1EIoIJ7cDHARV9NQjcvR+gl36fGaq/fpvp4C4VFuNtsF7ouINOHlWaubVQaF8d
         7CzeZVOcaVAYEM8LXaXVvRgr+BzFMKR0972PtKn3BqEoc2L+eOCl82sxlu3aunU5vzK9
         RvmA==
X-Forwarded-Encrypted: i=1; AL+hErExvYveE5NTcnw/pMVtxSWerJHBv8KwPGv6jm5PEUmDqX68DXqqMRA2e5knZ0dgVVybfPH9UpwDm0ogscGYpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJLy00EeEONNxHDMKWSwPDRcobAlEt6pYUovnBuZZfsA+Jdmo/
	v7GPk2ln1RuoTaMIzWzbw1c7htYCamqNQZJIr/nCMl+xn+3Np360LP7PRYtX+hCA+Q==
X-Gm-Gg: AZFdTZfkQMzpl4juPnNNAmH8c4LjbUf7iWohrYopY7OEBmYIr6ujexr1ixd5aFWRgOq
	kECNMOolOAOiCByLV3tk5kZnSOoOv3B2YdOEGZnwkK7j1mAxIp6ynzHAvj0xspkO49HxRMkPfP+
	CqcqnFnJ7jKOc4Zp6taqYxSju8IhO0lzXRCFY47iRp8S/+48Og14F9eY7t+lUOctW5HtAN8TQBn
	VJDIQa1xZiii+ixor95xg2nZ0K1xc5ko4n8WjlWq46fRohMS95+lq63SPmb/QEGWeIpugCfuk2e
	x71IxMIhfikGC69w1+k4z4DvbfBGDq6RoxVnxL4J1TGIDI/pVxLUZv/ebMLcft6EPRDrg1cillG
	uXqLj9hrsxrU2N19sLqWtlu/HnAom/LAqudhR/lOtinAtiDOaUg5XEEqkrhNRKg8BYc7KRwJ5Fd
	GlQmpW0AXy9af7wZDY27XBHwQLAgwMH+RdLzuf86mkCucMZSOCO/0g6rb0kAXhz6+juQKlyfPO9
	lHrOUOvQQoWOaBZQr6AApTdKsFVyJaRWcF9kYgCjBz/cezs2HkBaJDmNXX4u85VaNCZh06CeCTs
	b6KZZOzhNbmOkBMRJpI2WXECkj2d1tr0r6OjloRUuqJVs1Z5HxjqO1FaSIQ3AF7Ik78/oNoDqTJ
	/nWUSonG4x8Zyufy/l6FJA37phbGD5bYOumiLOYz412dVctNqPqjHJ+licitmZ3Dr/nC7thlGX6
	R9SBhZpS229aT7nMwD+mrv1emNfSiAs9+lwHdia/xMRELslgqbmALGvQWNGoN39A74t1/dtBaTF
	knxhmysInf9yp/t1Q3z9KOy+pH6bgYsmLqp8kvGZ2/4F1gvDzRh+l4WVR5Q7ZRWLefOYxZZaOnv
	ViQzsbOCfuiVKefnpMA1M1KralQWbPw=
X-Received: by 2002:a05:6402:e02:b0:6d2:398c:34d1 with SMTP id 4fb4d7f45d1cf-6d2ff4ef84emr2044860a12.16.1797976511044;
        Tue, 22 Dec 2026 13:55:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:10 -0800 (PST)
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
Subject: [PATCH ath-next v5 06/15] wifi: ath11k: don't disable ext IRQs twice
Date: Tue, 22 Dec 2026 22:54:48 +0100
Message-ID: <20261222215457.2646267-7-julius@bairaktaris.de>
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

From: Florian Maurer <fmaurer@disroot.org>

ath11k_core_reconfigure_on_crash() disables the IRQs at the start of
every firmware recovery and ath11k_core_qmi_firmware_ready() enables
them again at its end. If a recovery fails, they stay disabled. The
next recovery disables them again, so the disable depth of the ext
IRQs goes to two and the single enable_irq() leaves them masked. The
DP rings would then not be serviced after an otherwise successful
recovery.

This is the same kind of imbalance as the one fixed for suspend/resume
by commit e56c9d429ba0 ("wifi: ath11k: fix unbalanced IRQ enable/disable
during suspend/resume"), but caused by a failed recovery.

NAPI already handles this: it is only disabled if it is enabled. The
ext IRQs are only enabled together with NAPI, so only disable them if
NAPI is enabled as well. The pcic ext IRQ code has the same pattern, so
change it there too. The PCI CE IRQs (ath11k_pcic_ce_irqs_disable())
can have the same imbalance after a failed recovery; they are not
changed here. The AHB CE IRQs are not affected, as they are enabled
and disabled through register bits without a disable depth.

On IPQ8074 (AHB) this shows up when a failed recovery (forced with a
test patch) is followed by another firmware crash: the recovery reports
success, but TX completions stop, TX fails with "failed to transmit
frame -12" and the firmware asserts again repeatedly. With this change
the same sequence recovered 3 out of 3 times.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: f7a74e131d3f ("wifi: ath11k: disable interrupts during firmware crash recovery")
Signed-off-by: Florian Maurer <fmaurer@disroot.org>
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c  | 4 ++--
 drivers/net/wireless/ath/ath11k/pcic.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..3ff7d5f27f5ea 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -235,9 +235,9 @@ static void __ath11k_ahb_ext_irq_disable(struct ath11k_base *ab)
 	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
 		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
 
-		ath11k_ahb_ext_grp_disable(irq_grp);
-
+		/* The IRQs are only enabled together with NAPI */
 		if (irq_grp->napi_enabled) {
+			ath11k_ahb_ext_grp_disable(irq_grp);
 			napi_synchronize(&irq_grp->napi);
 			napi_disable(&irq_grp->napi);
 			irq_grp->napi_enabled = false;
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..2e7dfa8388b01 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -455,9 +455,9 @@ static void __ath11k_pcic_ext_irq_disable(struct ath11k_base *ab)
 	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
 		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
 
-		ath11k_pcic_ext_grp_disable(irq_grp);
-
+		/* The IRQs are only enabled together with NAPI */
 		if (irq_grp->napi_enabled) {
+			ath11k_pcic_ext_grp_disable(irq_grp);
 			napi_synchronize(&irq_grp->napi);
 			napi_disable(&irq_grp->napi);
 			irq_grp->napi_enabled = false;
-- 
2.53.0

