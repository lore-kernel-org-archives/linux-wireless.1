Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370593;
	b=tYfZIbZTlwueGhbcX+vCHMiXVxJ/thF/CPC995Xnv17TK+OV/8NQBSz3oKs3mD1oIVZI
	 l55EZFSCe+fL5NzpiQdoST85wl0myeXM48AiuJ31Q/tnryvOtp0k8GJGVpzxNQIpXZ9mD
	 fuMssiFPl1kmFT1ZLBiLTJ+qsLbRVSzdVU4eWymF1GpCRJ7w0B8OaB7cKmOhbG09ztp98
	 IG7+pMmayWTOR/o2wNN0p4ntZ7P6lqyQtVF+Ymzn8PdAM7rC4zQ7xqwHoRFGzpMH/VeEt
	 66fm/iNrE9Q0O/dUnua6Qh1cYCtQng/NqN077aA4P9za6Uf8ikzY5cyp6Eo8ziOnQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KfbLUvpypjB6IC30GXvRTbQaVoYedZeK7nXsHwX0p5U=;
	b=C6Cux9YNxxb5Ly9IHAvvRigxC89nr/nz2YrslSXdtKTUJindw0MGJrAVVlNJXDwX1b5a
	 bCIo5Z+HMTB+cWgIEMSBIfyaqWQTWuBZ+CziBQUgOtAtpQMGQ6V/hgKf6qqhDKX3kREvg
	 noB9RwLRJcIiz7vrh0/7koq30Dv+xJz8RkqD7qsU+E4JrQBmZaV3hKPRG7JdIK5j97YUz
	 quPY3wZes24fjfeu4sbbMPWKe8d3+XRN0TpCSEXpZjfvqTGPJpMBShFuOnZFNbXp502kl
	 xjPSlNTmuhzjwbfJQKGf8+fXIiw68R68oQ44xrhPd7z3RDK3UGo4Y6oX4+g93SF9Gnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0eF2E/XR";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DA0606A33F
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DA0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0eF2E/XR
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f02f04a426so3829275ad.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 23:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370593; x=1796975393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KfbLUvpypjB6IC30GXvRTbQaVoYedZeK7nXsHwX0p5U=;
        b=0eF2E/XRger36G0cMrjxptDEJFQxCpC7GrtxPkznA1/AFmktcWKEnLgYfyQTG6A33n
         kkhH55jcTT40mTlXEWCIKds+v679u5bmImcpBZqEAPOSBoJnQZOPGEbphlOQPRB3FFP1
         7X1ATY9iYZfgecOn00HBRIrZrMG/reNaAk0s0c2yrO3baYMGFj6n6prF9jeHksW6Xjd7
         lhe1sjOxlK334Tyxie5y12lzDghwKlrN7Edddy6qXzOSehgQEgtJxO4UVkYmzKl+DwRD
         Td+Z+WDeUAaY8Kw/G+WECZ5YgmLgZy4jvRxAoIHpz7WnFqFQGzuHHlK/sCbIg4tAOXk7
         J9lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370593; x=1796975393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KfbLUvpypjB6IC30GXvRTbQaVoYedZeK7nXsHwX0p5U=;
        b=TX+SAC54Msk0N1YTI4QiiBV8jljAsr1iKUlHU08yDjvoK/tM9vMN5CWDUgXw/JhwGx
         IOFOnh3zZrXSh6QcuyAbyAlDoOw3+YgT3hygCoX67yIBjyVY4DMw/7J/dKPiabh83zC0
         1/nSP6ODXpMlxv6IvjByHOWevzDc37OlsbYYWg5RWc6rGECP8kMa4QAUhsVPPMhrunhN
         UkeZUFil/h1KtCVx+S31Htv5K88tALUH06grr5s0SD2Ep7QvjUgxFQmJP+/nh0WMj8ud
         62Miuc2bF6a34yUQavA/VorqUcZlwLalkIrFitISQDYU/GLy9CZvR71xMgWCh9AltplN
         +zxQ==
X-Gm-Message-State: APuU4Z+X4tz4pYq73unOWqSGK6b0SwZqx7gp3WU4RlW/R2F2dUlBlOc5
	v/QBnDFA/FYSsbOow0tk6TGe2SgtgGXesiAn2To5mUTMnGuwxQtdK4l9h2L9iA==
X-Gm-Gg: AZFdTZdIV2+G5V4O1sDb3n8bk5m842xtWcDx9vbyPmU2fHJuJI9RUBmWQpyOcEowKqw
	VY0Ki+hZCMBVZ05toKKWtjB0T92tVkZrMkhtfqRDikmRbR/axxzxH55uy6f6VRhaC7Ned4VMRAR
	wM3CXN4J7bxyF1pZYibjRWDHVKdw51ycugMcgUEHfCaY0O4gLY4wfTBCjPX22LHCDSp06CMb5Pd
	WeGNGp+oaJUhgOBENFldpYWTgPd3OY/K4jcWyqPOpc26MM1JROcPSBKe+bP65iMwWeVwFO8at6T
	WCdRtwZIoArxkkg71bookZKpzDr2SWeEUyP2Ab4MVir+260cwb4BLwPcF8ssp6gp/lJ1Uw5G7JO
	BR94XFvBaTnkef1bFZKxRQyEboM1voIUeOJdng3UBRqGmtVAJxoRKNAD3osT72TG62ItWDXJUuU
	xYok+y00+5lPPAlMOOLvdjiKteWB+gapQIa/iV2XROqUHTzILgyA7MLkXsoRnOsK2qhrktduaOx
	ImvM+FGeuNJVdYLmL82RGw/1+2XtZt7gOD2CXjJ/fKyUdhmAPMvsO7x5Vak5EnJU05wgVw2goHN
	Xz1CbJPUa7rtdRSWgScsWn2etQ42Xs2ch4s2XjgBVCPcN98cnoRhFg==
X-Received: by 2002:a17:903:9cf:b0:2ef:dc24:c71f with SMTP id d9443c01a7336-2f1ba22acfcmr10966895ad.56.1796370592528;
        Thu, 03 Dec 2026 23:49:52 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412ccsm6994345ad.49.2026.12.03.23.49.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:52 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 2/4] wifi: rtw89: pci: validate hardware index of BD ring
Date: Fri,  4 Dec 2026 15:49:42 +0800
Message-Id: <20261204074944.2942452-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
References: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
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

The hardware index of a BD ring has 12 bits, but a ring has 256
entries. With an index of 512 or more (4095 for a read of 0xffffffff),
a failed release can leave the RX write pointer outside the ring. On
chips without rx_ring_eq_is_full, the next poll reads rx_ring->buf[]
out of bounds.

Ignore an index outside the ring.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: e3ec7017f6a2 ("rtw89: add Realtek 802.11ax driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
I used an LLM to help write the harness and this patch.

v3: No change.
v2: Add Acked-by.

 drivers/net/wireless/realtek/rtw89/pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/pci.c b/drivers/net/wireless/realtek/rtw89/pci.c
index 51851d2bee7c..df6f5f099390 100644
--- a/drivers/net/wireless/realtek/rtw89/pci.c
+++ b/drivers/net/wireless/realtek/rtw89/pci.c
@@ -70,6 +70,12 @@ static u32 rtw89_pci_dma_recalc(struct rtw89_dev *rtwdev,
 	len = bd_ring->len;
 
 	cur_rp = FIELD_GET(TXBD_HW_IDX_MASK, cur_idx);
+	if (unlikely(cur_rp >= len)) {
+		rtw89_debug(rtwdev, RTW89_DBG_UNEXP,
+			    "invalid BD ring idx=0x%08x, len=%u\n", cur_idx, len);
+		return 0;
+	}
+
 	if (tx) {
 		cnt = cur_rp >= rp ? cur_rp - rp : len - (rp - cur_rp);
 	} else {
-- 
2.34.1

