Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598282;
	b=P3nAdITkTfuvHVEpvQyj6kMiecccvhe1qxUtLKntrRV8iuHExGaNtQwFyNHj/7qy+XeI
	 QSJM8FjUka7KBQucHhyEF14Pf8LjOHHE0quJx1ooTvBMUyRdiHVAb6FxFv++g+FKWQYIb
	 Jg2UuUwNN0cEdyFcwnTbNmBBGhm2p6dF9/WObWcN45bwjQGIyisbGyx8yuRdKDHlVhtH7
	 YGFaCUjWMpgPmUFEMhmRUCGSsh4lZDT7GTEwR+vVHZuEH1Ysgz76NUIci1oQHeLG2aN8b
	 2E3ZGbwq3EDg5PF/j+z3mUMsXACZGcOzjSS2CczFQg0KYA1DhgkpqRsOb2UlZVxaCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
	b=EzjNo5GlUMTKp440ly8EKheaKs507GyBuUa5oPy1TMksJzyJmWJe7oYTyhB86irodJDR
	 /kYsfKfjhtaMEibjqQii2Oi9zu6kHm6qk4Xz0rz9fNcH5kc30vdxp1EJkO7IJc86G8Y/8
	 0UGbAAXVGfHFBLONzNrtsHIclu5iVVI6cHAkUqQTWUUaHzqbXPtY6VDrH1mcFunqGGVcZ
	 vItIJiBA4uXYsX7RkvGc/IcbVu2KHOI/1bCmlEb9cQ24vVxm+/YtvKFjpHYUaTBkA8WUe
	 1dRP0g+L/ZqrH1Nd55gDq5VyiZtzEXRHwDNXWVoMwdo92Xo7r1lTRrGYRS/RN7xjp/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SbykZzKr;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3659606A335
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3659606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SbykZzKr
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c54f99933e8so167775366b.0
        for <linux-wireless@vger.kernel.org>; Sun, 06 Dec 2026 15:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598280; x=1797203080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
        b=SbykZzKrQPc1RDfPm8ew+8dZmOqz5GEGKjUvryKMXyCY5l2IAhe7Iu/Yr/O1pqIqZJ
         MGVPdjdLSXjfILMAuP3StBgMvymWRJ1pwqA5oPAnGR/EaGV8nc2LDHHsB69kGmSrsHL3
         ds4H960XtjhB0SdIHWzid3g/cJ/pWFcUw9AmNLlKFIRujVrpZkFZVxgejocT7qbTHJMg
         ADhrf2qnFiK1Z7e0WcRzd9RETRNrnNORkqCBjXLIpCriIsR7pAH4EOakqT0TBvrjlTqT
         X1ij8yikEMys/PW+aSnxxu70wvp4vw/ZWUlPTkYS1d7rXZD6kyjqTvimTuzOgLIww1mR
         jDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598280; x=1797203080;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
        b=wS4MsCI27PXotKq+tZQcHmceIZk0678BKgKArrGLsfw/l9IxSBwdcTBruu3RjkCirt
         JwUZywlmUvKKXEuQrq/JwTTPqAJ72w6Z74QqkZktHyMajpw240OBlo2toKGtpUy+J01h
         wFJ7UjT1/KykfPftdrVwU77FIVseon0jPhoUrbHTxozEcn1aCCJLjETgTUJNkb3JVJed
         uMz9zVqUt34afAHd5xYG67n9dILy2QXnBevHH1dHOyYIqZS5GiW5NBBd4rpdPiFEUBA5
         Bjcoh7/tYzwpe0svTIlsuEafU2kvUIs3YAs4zuHz76tDA7DcRGCFWftbkdSW744KUCAY
         rw1Q==
X-Forwarded-Encrypted: i=1; AL+hErE0jV2KkDCtphQtAgkcY0p2aHgSRWYd/te14LF4PCi/HFSTPFJ/eN9hW9neLTzUfFI/tPq7Ey7r3+PSR5QL9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1Ip20+ob0OZpD0Rcf602EGDArF1Ge54NfiiGkeNrrE4Z0Lqfu
	g+XxxQMHN6oO6+JbSWoiFpTONGNqvoZ+6Ttmk1ph2ItNssylhjMRGindpqI9Y7LS2Q==
X-Gm-Gg: AZFdTZf9Fkf0n4VyJZLNlFSuY7EXdbw+2hiDHlRhnK3cjrt+SelI2opX1emI+qzc/4f
	cyN927fbsS8lqk2F6J2mrGQnvEZVes+bk4JF5AQZn2ldJNWddmSGvoTPM3BwztSwAhAE3Pg+V6V
	u/McHQTLAQ8fw77zdRDhSNrC7jdVxzsvk2q5YwQZcyc/9IabcJPsiAwrzFpFoFzs9KG/9zA0uLI
	Mruv12SSCsekhb980hs4dGnLoD2rVcHtYcTc8WWufefOFjyBZ3cZCl7cCDgVlX9erlcs+ymamkU
	E6iM2ONfweqbGZ1hD2Ei8mtAltVbUD3rTsYxfUyeI/Zj8HdDteYVaDO77dOJVeE7aGKXZHBZdfU
	wcqDUTaS6psGbia3jb4ibskeg1zNmCbSaXexgPeA/A1NiFxIF51I+LlFLpVe0BGNXxPxIqOiQlf
	QTtp4Rtl6OvFaYmoRNHqBLgmX8q//TQ7ujcoQbOEkVUOtkBet2OAZsCGI988wIDo28KHajZGifv
	VVrI7/JKnncmZuesZshXj0izGz8bAGmCzRPiV9EBJtM+AaHYirZliujkEU5CX32YwkqCDBma3A4
	zmy7Xf/mRz5dgzNOdyvNIdVgYeBAKcsEA0zNfZvVZlAx4LGMt5mZLcYQtfnaSSYX5If5JnWwDh9
	Gt3QkAroGx6tyqGsWVivl7+VJ0qIrcZPCgyxEv1xazzt7vlKzfHkHx0dbzC4agbkF2uFts0PVhP
	USHghasfDKU8Wsk4rMO9rkOR9wvS9XITKN2f78ySQWjRgLXlwuY9ZUbqEJeGq9JQNW//wk9oMkU
	kg5vLS8OlEUg7XgeUFULRjbAYJ0OCgRHJEFCVHrKGiW6UoPEhMFr79VJQfA86vLKXoFtXQHiqcO
	MbjGrbVHqDC5zIebTF4/E70bTQQW6bM6Q6RtHIDVlVo=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id a640c23a62f3a-c5276ec9e81mr442338266b.34.1796598280242;
        Sun, 06 Dec 2026 15:04:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:39 -0800 (PST)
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
Subject: [PATCH ath-next 01/13] wifi: ath11k: free the IRQs requested before a failure in PCI IRQ setup
Date: Mon,  7 Dec 2026 00:04:24 +0100
Message-ID: <20261206230436.620621-2-julius@bairaktaris.de>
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

When ath11k_pcic_ext_irq_config() cannot get or request the IRQ of a
DP group, it frees the dummy netdevs of the groups set up so far but
not the IRQs it requested for them, and the NAPI it added stays
registered until free_netdev(). ath11k_pcic_config_irq() returns the
error without freeing the CE IRQs, and it returns a failure of the CE
loop the same way. Both callers, ath11k_pci_probe() and
ath11k_ahb_probe() for a hybrid bus device, then skip
ath11k_pcic_free_irq() on their error path, so the handlers stay
attached to the interrupt lines after the probe has failed.

Unwind what was set up, as commit 8ab38bbac022 ("wifi: ath11k: fix
resource leak on error in ext IRQ setup") did for the AHB IRQ setup:
free the IRQs and the NAPI of the failing group and of the groups
before it, with the IRQ count of the failing group cut to the IRQs it
requested, and the CE IRQs requested before a CE or DP failure.

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d4ecb90b3857 ("ath11k: enable DP interrupt setup for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pcic.c | 36 +++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..b13858432c774 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -332,17 +332,33 @@ static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
 	}
 }
 
-void ath11k_pcic_free_irq(struct ath11k_base *ab)
+static void ath11k_pcic_free_ext_irq_grp(struct ath11k_base *ab,
+					 struct ath11k_ext_irq_grp *irq_grp)
+{
+	int j;
+
+	for (j = 0; j < irq_grp->num_irq; j++)
+		free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
+
+	netif_napi_del(&irq_grp->napi);
+	free_netdev(irq_grp->napi_ndev);
+}
+
+static void ath11k_pcic_free_ce_irqs(struct ath11k_base *ab, int max_idx)
 {
 	int i, irq_idx;
 
-	for (i = 0; i < ab->hw_params.ce_count; i++) {
+	for (i = 0; i < max_idx; i++) {
 		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR)
 			continue;
 		irq_idx = ATH11K_PCI_IRQ_CE0_OFFSET + i;
 		free_irq(ab->irq_num[irq_idx], &ab->ce.ce_pipe[i]);
 	}
+}
 
+void ath11k_pcic_free_irq(struct ath11k_base *ab)
+{
+	ath11k_pcic_free_ce_irqs(ab, ab->hw_params.ce_count);
 	ath11k_pcic_free_ext_irq(ab);
 }
 EXPORT_SYMBOL(ath11k_pcic_free_irq);
@@ -636,9 +652,11 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 			if (ret) {
 				ath11k_err(ab, "failed request irq %d: %d\n",
 					   vector, ret);
+				/* only the IRQs before this one are requested */
+				irq_grp->num_irq = j;
 				for (n = 0; n <= i; n++) {
 					irq_grp = &ab->ext_irq_grp[n];
-					free_netdev(irq_grp->napi_ndev);
+					ath11k_pcic_free_ext_irq_grp(ab, irq_grp);
 				}
 				return ret;
 			}
@@ -649,11 +667,12 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 	return 0;
 fail_irq:
 	/* i ->napi_ndev was properly allocated. Free it also */
+	irq_grp->num_irq = j;
 	i += 1;
 fail_allocate:
 	for (n = 0; n < i; n++) {
 		irq_grp = &ab->ext_irq_grp[n];
-		free_netdev(irq_grp->napi_ndev);
+		ath11k_pcic_free_ext_irq_grp(ab, irq_grp);
 	}
 	return ret;
 }
@@ -684,8 +703,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 
 		msi_data = (msi_data_idx % msi_data_count) + msi_irq_start;
 		irq = ath11k_pcic_get_msi_irq(ab, msi_data);
-		if (irq < 0)
+		if (irq < 0) {
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return irq;
+		}
 
 		ce_pipe = &ab->ce.ce_pipe[i];
 
@@ -698,6 +719,7 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 		if (ret) {
 			ath11k_err(ab, "failed to request irq %d: %d\n",
 				   irq_idx, ret);
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return ret;
 		}
 
@@ -708,8 +730,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 	}
 
 	ret = ath11k_pcic_ext_irq_config(ab);
-	if (ret)
+	if (ret) {
+		ath11k_pcic_free_ce_irqs(ab, ab->hw_params.ce_count);
 		return ret;
+	}
 
 	return 0;
 }
-- 
2.53.0

