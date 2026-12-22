Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976515;
	b=O+x3ojS4TFD8I+iitbbURKt0bHw/KLJ7kJp7EGyQXN7SPhsZN168UIhHZZIgjUyB2XPl
	 QclmIiUVL+VWBksoVteOUxX8nUh+2+mFPxgp36s8qZ77HpZYlCfSYrL0AqAz9mw4NEp7c
	 9SD/M6sb1nUU3JuT+1/Dx6V4aFAUguKLJABePWQU7gw4A1mHIR0LKKtXfuhVnKN9BB/YO
	 zhaAjhxhN3e6eXbD+M1esJDFp0zE8NK184NKyW/HylMWei3Crgg2nyrilQCCpsfD7Xzz1
	 9iFCWY4sIPBlGYTjI4tUsPfKWjCdxQSuQR2Nw8HUx4fcHl8PKb75zv1wE7+2oUWUFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
	b=CJvMHu6bgAPOBiBpG39VvIph0aJGp4keYeueYeAmATZ6PrU9GlnVXGd1COGJ+TwPelUF
	 TxUlu2FnR/TH2Nh5A2fjsR80BDmsToB6YND4q5Ks1dBO8X4Bj3Zzj2ADQ2G1F9yNE3wBU
	 eNq6It24vI4Pz3pcqo/Y+mTfurYxQnynateen+K4bDuzDOzvtG1qGZj2f1/B88cXntmyN
	 2eVszLvldyQU95KHecnU22cl/WNHtfA9lUgMEYldWlyF5u/aGQoMqgnA+7WsEjg8U9vKx
	 K8rceVko/C0m5VZyUV2Qcw66jKrw9G02ypBzKpxwsSbvI6TGo8S373zXjz1+HygzoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xYzgf0Hl;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED06606A338
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED06606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xYzgf0Hl
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso769566a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976514; x=1798581314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
        b=xYzgf0HlIShZHrA3u7TVQ+jSMpMXuSlFwBDRhiclfkyEI++lxPc0Bx2Z4rwdMQ1Rc+
         Vb6jEgYv1SXWHeDDP0I8HdkoNEKlHVVIKZIirDCH7MhBa/bGFKtkg2UzXxcyNx3p4il3
         pH1TIbGf0gVaHSxd70fHe02LT8Jgs2/VjigZuepCmIoZ/9PnlsEFQ/kV7r0iy0PP3HCj
         0imRBame1duiYVEXoa66grwVhF7llR2C0ZsffAsmuQRlZ0uMBTSPm5F3JFBMhWbXoYd6
         YZLAaGqvitqDmehcxtu/eQ1/WruY/EmiTFnBk+JUXjJuAVcLT/XHZKJZjMdQKC+5PKQs
         zJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976514; x=1798581314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSK1AQC3qnoseQ3wM0uPdCxvgNa5q0I9yawaW0tHXME=;
        b=CUf6BiYBM8kQSOknuzlUiq/dAmZOewtvMU93P5rQazyf+DiE37I43L5XM0/9HjMEm+
         WC9cVhs0Fss04ZhAP8fZkXvKSbnqDwyqFfuzM+Cyo87pcautJFZ9V8mV+i1NxwXfASwx
         pHVyO8Qpb6yuRN5bdPL3Msh8i35Sjb8WVlTiZFC2GuN7x+y+l+KuUrAeveqo59tCclo9
         i3KJg4GiOcTbrbh4LdxSBH+m5Prkjbno4qJHjnBqkorcUqu8RqjdLENmpMUA7nJjC3S1
         NEApQ3XX655SswEfDHHsEwiWAeCIQMTJ3GLwBFtOy35kBbH+Mwhv1ZFrf+4YUSdGryuM
         R9Cw==
X-Forwarded-Encrypted: i=1; AL+hErFHlOiJiqrrjOW5aZ1CSgZHWYvETpf/NQlfj0+m/IYtdTHMCpAp0y4qwSSev+S1SLViwoedpGVW12jztKSAUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEogAku3ZsZNCI+qTBVWP0avNRZ+CQ78msuMmlczP8Lf74KDv/e
	eknDW31/9pu0o/dPygu9dnioNvMQbUUUjBQjlmqQXP/XTLFYAeXNs1a2juaZFBF60g==
X-Gm-Gg: AZFdTZdOrV+tvWw6DLpI+Ri4kR+pJQJzoKrl5Mbrvm7BbrU1gEmjDPKRvGbd5ZXXuxW
	JS0lPAqHPDRAWPsyEKpmrXRHcXl7MBTAIlMN1Zr6rJdmWhbzAyACWVPM/hDJqlDV19h+/ggqSF7
	J3Q0gRJ2mabx+tWPTGOPE/qHti0T0gB0hJSZ7LKWEfNLfRk4ef+ilj4RXvfxGphhvNOf03xnKXG
	v8iLI4E7mL5bvJSfktqaPuEmOlN4DbfQ7viON5+K3SfQTxD/b6GBYD22OaAu6rydoT/h6L5lPti
	kqRPFcChOW29a26ynYNJXsc77qlwcKR65+6pXFdvFXuQ4sOV5nBQwQ3Fp5bABPhQqMvVwOisygh
	icjzVrAlOIzVnZlTHFqPpxeapgR3D3d6CFniOWuy+nvWPDXu6xs32svwSfm8b0AMFxCuYcj8J5W
	GeLpoVJ4U7FMgfNanizYcQpdUAPk0UqPuvNgF8FcAy+IL8fRQwcKuiD5fCSyBNGpqcK3taofChy
	btv/RnqZ+KgKbCp4EJ5VudQh5pHUH4bd/QEcyT7DO48k3kH8WXymXgI3Rf1ifGH22ewPOMr1jV8
	XMmUyzBvnjN/DISEkpMQE8USrlfqcbg2zDwZQgJ4BJLWyfBIASN1LSlmSgEcaB+Dnw83JyJb1R1
	zWPrpLJBDn7wmnJ4jekyXwiqVnaRKqbzQ3c4B8auB6o0uk5oWEaZ6AdtFiLCkFePcvTf/kJGCLi
	0EuHzWP+nK7LyHyKiqYroskTf1yVlTprOdZwxFcNA9gxw//avbTABdYC+FaKdgvEitxHg494uiL
	0EAnY6UiPTEcmfoObXn2bhUx5mcP2GTIFQdeZndjUewqzyjW/X6yTA/X4drOOpN+Qa6poVWGNOq
	4xsD/niCahDBGevEHWS7ZApr00L0DQU=
X-Received: by 2002:a05:6402:4598:b0:6cf:bb9b:a1b5 with SMTP id 4fb4d7f45d1cf-6d2ff5e4a7dmr2083833a12.21.1797976513881;
        Tue, 22 Dec 2026 13:55:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:12 -0800 (PST)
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
Subject: [PATCH ath-next v5 07/15] wifi: ath11k: depend on RPMSG instead of selecting it
Date: Tue, 22 Dec 2026 22:54:49 +0100
Message-ID: <20261222215457.2646267-8-julius@bairaktaris.de>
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

Commit 32ec8488d75d ("wifi: ath11k: fix sporadic WLAN initialization
failures") made ATH11K_AHB select RPMSG, QRTR and QRTR_SMD. Selecting
RPMSG makes it impossible for ATH11K_AHB to depend on
QCOM_RPROC_COMMON, which is needed to use the remoteproc SSR notifier
when ath11k_ahb is built in. Adding that dependency gives a recursive
dependency error:

  symbol RPMSG is selected by ATH11K_AHB
  symbol ATH11K_AHB depends on QCOM_RPROC_COMMON
  symbol QCOM_RPROC_COMMON is selected by QCOM_Q6V5_ADSP
  symbol QCOM_Q6V5_ADSP depends on QCOM_SYSMON
  symbol QCOM_SYSMON depends on RPMSG

RPMSG has no prompt and is selected by the rpmsg bus drivers (GLINK,
SMD, virtio). ath11k_ahb needs one of these transports anyway, so it
can depend on RPMSG like QRTR_SMD and QCOM_SYSMON do. QRTR and QRTR_SMD
are still selected.

Signed-off-by: Florian Maurer <fmaurer@disroot.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/Kconfig b/drivers/net/wireless/ath/ath11k/Kconfig
index 99f625b82fe1d..2b608d4ed2638 100644
--- a/drivers/net/wireless/ath/ath11k/Kconfig
+++ b/drivers/net/wireless/ath/ath11k/Kconfig
@@ -13,7 +13,7 @@ config ATH11K_AHB
 	tristate "Atheros ath11k AHB support"
 	depends on ATH11K
 	depends on REMOTEPROC
-	select RPMSG
+	depends on RPMSG
 	select QRTR
 	select QRTR_SMD
 	help
-- 
2.53.0

