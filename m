Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976518;
	b=kSQWATxzxqDY+l9u2C/WBMXXH4Pq+WEM15E9x5IhLLJ0RPKS9ewHs9cenrEukKN+KdnE
	 QZdR5RM+XufDxuTgICCXpXiNb0gvQYgmK0hhq+1mscOS7cXSej+thZ4jonz90TIAOy0Nv
	 2dqHMQXS5xwZOqC0XkSO0RrE0P/YmI40KrcYipW1BW3wo7Sn/yAd3S+A77ydAWsfjwXIv
	 Hlz3uFm1z+fGTNHwztIMIXALQPCwYQNqyeu2cp22vHe1nB9SJmpzcaX6DyQTOkZc/tEtf
	 1d4QFYKsLYO+WiOCBz/iYnVToFT+Ik/UmM74TtsxjSW/zVvpfBvUllj/65BvCEnorbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
	b=xeHH0QSRkgnl2ABZlkv1ERrTy9x1Z94AQaS8pDRvdQzrHYu07Z2RzEK07cwLbKHjsmfk
	 dkkj7aa4Z+/J3s7A599kp4pg77bdNCPAGjvt6YUQuBjMzLbh0h353TVxRo1tt6OSA6i/H
	 gRtCLj2jRuAy7cnRssjjn1IC0vd86LQOq1mQDnsMLmM+BkrZdsoS3yWaBllMwT2NmAbby
	 e2pyPGv/N9uAmIOF1tW/UcEXG6SsD98+2TctGfrjHcPMs/UYBLhBqinEca15f57uRxhsk
	 uSI2qoMWx6TQk1zkp/tBam6Io1vSP/jDiDlNdsClnp8S/VqtBHUkmsZ1CBK+Vd1Pv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PJdo+Vcr;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02D5606A6A5
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02D5606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PJdo+Vcr
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so1362990a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976516; x=1798581316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
        b=PJdo+Vcr8yDzRbcM+M7Yw4+eWnxPhlYPXPDdwaeDrloO4eropaUbhEgnVfXHnKsiLq
         WMhM7mU8xVAfBZ5aUaBv6eqy7LgjivXLo8v2AH8HVeZD9ZW/6VdVOktQOHsmSIJG2dJ4
         eB8+2WcqsYPfBkF56atKNTvtn+GCWoAvSpf2sm27/n1tPNhdc7Mys9ctbKjYlgaKejSC
         FEjB/h1Mcfyycc/nQnOMhEQuyhZIT+K316Cn0ENtsKRolt//IzsGu6XvXmK8KGwIKmIQ
         4RJR8La7EHE7ADfBwVzjr5IRF5uuVp+8IWijqRmx1hD0A3QSiFmcOHf498FCMv3veQwU
         2SVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976516; x=1798581316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6Nzqv9NS8BKE32LjaIZi6ubHG9sq9Sw4ipQyRiO9MY=;
        b=ha71+ZEutKbNfbf8nQSq9LbG0InGVdBuoyMsS4+6invT94zYW0W7lfZghqmQC/ZUBM
         hOja7uzYtbjDtb3JTxrcmqmwEheNItCJQPs/Tkfw0L7rko0nTSCjv8siu8064c5IiHnJ
         oWVARCM/Hmepopji+GEcrHWFEN7vWQK3bUGOsreAf0HCb/9P7aC76Ib4YiNuCzrE/XAc
         4+XqH5SLh4/c7hmSh9c419FYymFpew8Rw+1qpy1tsQAGngZsYgiYoCkSOUOySus7RpSa
         JiOtBPNU8Er3zTLhtgfUPJ+AmsikgmuL5+Km5IT609rPdQUOsXE3M38kGvZ1d6R0KSd1
         yU/w==
X-Forwarded-Encrypted: i=1; AL+hErEL1p3Jtpp5fFcvoczPF6AKGy/TZw02xqrtTYnUq6vFr4RcO+zm6/4IiBfcu1jHb5/qsnshw79mIlDsBHF3Yg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMrim82CPIZ12t9Dypb8C8cjSvd3Es6xht+YkOZfsXOqlQpGFj
	5npJeqD0j/WMeYVS9OL82NAQCI9UVWc2BPSqwVEr7dU4Gm6uYhlR1FODCKFjXSbudWhleKbd4yp
	RR2TFPc/b
X-Gm-Gg: AZFdTZcMyi7moDuy9qUjaZ8iOKO4vRA40BRxvEwh/XnN/U6692UnaVnopY9yftdc7pW
	nZ3LJHP3TDK3ZrPwrgTLRSz7eB+i1+PtjxUNW10A8rZSZapPf7RrzCCogLs6OODomzGebZKRlF8
	RoXKEX7TTV4taBKXlrvbPnH3uFJXfBrTuA9iaRwMR74pIYtBxv1gWiItBNbMJxlQrqun+quYFm5
	j6a112dGzK/9lXBqvfuL1tH5qXH42s4UkIBgIacv14KCwz+LgT5lpOnnUXhHUgGGJUAZmoPKj7L
	FxLE/EbyFhMm1Zzr6VxiZKOPv81UXT6VsS4oFDkRnN8F9L25Xk9xt7UyKDWh0fsCkJYrBdB4cFZ
	li19AwJFWfpb4m6yrD9/ocE4zyxpYoR4TWhxDQDE2S/2mq2CLd3r1uMIrh8YM0VL4r/2aMG460q
	Uio4V3LgcBnFERA2m2eQ3To5kWN9mc4k+mVpkp3th/XzhIMWo4iaKyJ72duZZwT4G6eNU1stzwx
	hJfual+WfPzTr5FOFfKBj7Qm5mxRxofZxpfW4H7AHL20btu4WivZr/DpS9i2kbGfcp2bSXg8yVr
	OoYvXG/xMtKBHWVAQTJD3KJ/ynU7/Yks2gvaVRAe582QzvlfY6xlNTf6POiPXztG4sGGbrCBIJ5
	xwmEwHmt+2IsomuO5zyN0o9oeDO+WJY00Le1k55w3Pa8IvC9HeFNzBDB11/9/rvfeyPD/serD5v
	VltL+j5Bwiatb0VhL6wFVLsnMrZJ4w/BSIix3iMnWrhm/GGcOj/jlSak/30dy8NdvvWMGjOVp36
	oaqfRUjbnzvcygN6BuOM8c5nuu0KpH4wygt9hiADFVNOklpzsDyyH8MaJY1ijQHlAlpdGv1Mh7E
	Xn8dZHKpEWMMEMna7X6mHKMdHMpiIezv
X-Received: by 2002:a05:6402:11ce:b0:6b6:ef7f:600d with SMTP id 4fb4d7f45d1cf-6d2ff8cb660mr2157372a12.21.1797976516078;
        Tue, 22 Dec 2026 13:55:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:15 -0800 (PST)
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
Subject: [PATCH ath-next v5 09/15] wifi: ath11k: release the QMI handle when the QMI service init fails
Date: Tue, 22 Dec 2026 22:54:51 +0100
Message-ID: <20261222215457.2646267-10-julius@bairaktaris.de>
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

ath11k_qmi_init_service() returns an error without releasing the QMI
handle it initialised when alloc_ordered_workqueue() or qmi_add_lookup()
fails. Its caller ath11k_core_soc_create() does not call
ath11k_qmi_deinit_service() in that case, so the handle's socket,
workqueue and receive buffer are leaked.

Release the handle on both error paths.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index aee32aec8732b..3ce7c4e5c51c2 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3334,7 +3334,8 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 	ab->qmi.event_wq = alloc_ordered_workqueue("ath11k_qmi_driver_event", 0);
 	if (!ab->qmi.event_wq) {
 		ath11k_err(ab, "failed to allocate workqueue\n");
-		return -EFAULT;
+		ret = -EFAULT;
+		goto err_release_handle;
 	}
 
 	INIT_LIST_HEAD(&ab->qmi.event_list);
@@ -3347,9 +3348,14 @@ int ath11k_qmi_init_service(struct ath11k_base *ab)
 	if (ret < 0) {
 		ath11k_warn(ab, "failed to add qmi lookup: %d\n", ret);
 		destroy_workqueue(ab->qmi.event_wq);
-		return ret;
+		goto err_release_handle;
 	}
 
+	return ret;
+
+err_release_handle:
+	qmi_handle_release(&ab->qmi.handle);
+
 	return ret;
 }
 
-- 
2.53.0

