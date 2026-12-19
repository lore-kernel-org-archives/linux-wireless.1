Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660002;
	b=gJXntFdOXH+Ko1Kq7MadGwZ6hd2OQNeyTkGGlcmXAWURMUfLOKFkhkGHTczDpw5QPKE5
	 QawbzHKP2UTco9GPUWYI/qwUnPScqsZ50Lse+HKGy2zFAxnrQBPVEApeCmDUIsbl1hFNM
	 LQ8UVxoIhQJJPfnyxHCZIzjEIRfnYPLYCeoDPGCJNl11pIpNbuQb0SYtgCef6cK7oDj3m
	 t/K3DC4QLy9/OyPg2boLdMpGHUP0V3VHzpwvWzicU7qHzGCJvQPMz2nL2I+K2r+C64WJ8
	 wSwlRZESv8pzGDpB2NZ6hTxWXgvHk+dwrTerYo5n3OW6K2V42FkPiYDVS/rRJnTSirw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
	b=KIvud2DDLzZV1mU2P97Ih2mPbWHUxSSLAMtl8Jw7jgkW4V3srmMOXCN93ZREbOffX7In
	 Bz0meB2IB1ZXuZjEvZ0s3ZIU/2FClMBjrDYlMxUQ6rUoatLQEibE1qfTB/TMb0oQpMPX+
	 dIgP9YIUe5F3GtJ3CzwNmVBmrWE1uqDsiEUBTaRt7LH8te1uEg7N7WsZtunD2/KXHbugF
	 JxxBJN0KEUyGy5wBQBD9N/MIaOPeBjr/mQsjCJe6xEnpFJGSN3YuijgRYjx1IQ2Om+Ex7
	 /YVpsBTG75rue3oDJNCDrSRmKvY5M1UPXnMCzDOObC19MSmuOYd8o6Z1hgGBY9uCjVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ASKS7yxK;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1BD606A33E
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 06:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F1BD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ASKS7yxK
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c516a192844so388601266b.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 22:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660000; x=1798264800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
        b=ASKS7yxKiO5C8Pab2p/cyP6UyBACZs6vASmzNoZ/ZXCV7qmTqwtc56cus7ipVXxPAs
         VzHpx/gSY13gpzJ4JvuqGO0NR5Hm+8yFrupk93H0swexgI96lui8cy7Q+Ioh5edQ4btW
         lsozxmrz8nzo9vbvIQXhe3bGu3e6hLCjkFmOPBHMvjjlBPVUqCjk4W47ksjC3MSAUJlr
         Sv1qcSXojTHKPWzlC9QanEINroevenv8xJGAA/fYL9n4bF/II2tlHmoNy7uyySJJwjR7
         Cth7+PDcVOEY+P5HzRSDnXt6F5jGkTgMPfVeqh0CM4CdTUD0PE1Qm+MbPrxJkVcFAvVY
         TGYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660000; x=1798264800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
        b=B5j7xVrfp68RXnW/lCcgrf3nmAF5vGSiNQde0yu2uLGvfm0sMuPa5/FDs6Vf/aQtXc
         hkE/L8351YKFINYyBuC5ef1BjeUEi/tIuSN8GVJXwCkdOn1BwnryC/ft/ymANnH0axHy
         yK7qXloKzJEfs96dd6n/wD1Bl8KJvNx6x0vtEXcIc5kn5Pg0s+hvaLy0+IbEF90CsFaW
         vbxST6APKfBa6nOBE3uSSTi51+1bph2y6gtcoX0nGorNCuIEdmdrGXpXIneWZ3L/HUl6
         PvtCRrNPC296lKE4IDuKoGltRldixatAw5FBl/bEh3kz+Jg+LVzFXDe6Pd0Hg5hlwQzD
         /ZTg==
X-Forwarded-Encrypted: i=1; AL+hErFF09Gy3RD7+UKPPsW3CQtiwxUiFu+qjcvM+uhH/UkWWmptQ1ElH/wdtd3v8RNVNZzuTk9zxqDc/HFbLo04Qg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ1s2syck6ME/NVFo8Xen/27VPaYyFsNwsHfdSOXNvA5MPXLVa
	fokD4uy0P2yiL3PE7mBP+bUNUTH667hrZshJgT2wmMGHBB6MBI7OGCrYOCtyg/IjARj/Xafgg6K
	OTU3vqrBR
X-Gm-Gg: AZFdTZchn3mGMnncOiBqmwRxziMlL5FLzf1odG3nG74y6AMmlkYoBKbxD/JH+IjWeBv
	LprvW6fTf8rZ18tKd8VlPtAwkPaSbB6lNaJh+OnLWYLrYwTbFL+LN6ujo0XSVe68TyzgdcDTHyG
	g59/R8x9gibI4UckSDf8+vmpzgj6kk/TT3lV6huy4cbkAPCWskxSuFv1EH74izdxqoheVOc4+iH
	M36XtHHQhqKVTg7ykwvlDnFpenFJgSUdPZ2g43X+hbY8LpJDxlgYcqaEmxwxzbo2VlJZRi9p4Ji
	CN367zi6HloDQzcWnfTQzHPUDh4EpmENNfvYJ61T0mbf1vCfjTyCeBVVoPZNdsDuNl1kR67XunA
	lrXQ9oPZY2NCwrhBhDS43b1PJbVAL5TaPivuF3av9xYssN1xCelyBOM/A+PXbqov3mHDUMGh0ui
	bG1rL/h7XgzzTRFeEgSNFS2Kpu8MaZVcCiR0umlUCA4VHfkMp180YymQKoPObauVYPMIhTZZxcN
	Twb2YC45Woz8ITPaiHHko0H+SZuNBknj/ucLVbbb9DkFXeKnNuRSfGH2rpw2Ktn7fexnSH2wFIq
	62rlUe0ebwqRFyTV1f4lqipiGqyViShLSHnfNoYo+fGcXCm1QuNZq1H+NLmIWkFeB5On4Jo5BoO
	QdhTh99xaFMm5CsROVIKBGZ7m/FeTaxkY8kAUqqj3SM9rWe9oARlcBA6XCRFyxVjLGjMyp/JUm2
	ozH/Ztw/upIZE7Xd5ePFyJebBIHyrxUIbMj043ew4FmKdwTGMMRckaUP5UPXro3zD/mao8q2GY3
	jACZvGlVfmQi4qahuCgbBDoGkE7qJZQbXb1XPVWeFSe/nE2VxIfHkNKV1zDRp9kP10QTThkFRMp
	5drZ2kUS6Qvb1mdHbvE5gJEFHc5vDA8uKQ==
X-Received: by 2002:a17:907:9624:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c599c7a5b3emr24863466b.48.1797659999506;
        Fri, 18 Dec 2026 21:59:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:59:59 -0800 (PST)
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
Subject: [PATCH ath-next v2 01/15] wifi: ath11k: free the IRQs requested before a failure in PCI IRQ setup
Date: Sat, 19 Dec 2026 06:59:42 +0100
Message-ID: <20261219055956.3803827-2-julius@bairaktaris.de>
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

When ath11k_pcic_ext_irq_config() cannot get or request the IRQ of a DP
group, it frees the dummy netdevs of the groups set up so far but not
the IRQs it requested for them, and the NAPI it added stays registered
until free_netdev(). ath11k_pcic_config_irq() returns the error without
freeing the CE IRQs, and it returns a failure of the CE loop the same
way. Both callers, ath11k_pci_probe() and ath11k_ahb_probe() for a
hybrid bus device, then skip ath11k_pcic_free_irq() on their error path,
so the handlers stay attached to the interrupt lines after the probe has
failed.

Unwind what was set up, as commit 8ab38bbac022 ("wifi: ath11k: fix
resource leak on error in ext IRQ setup") did for the AHB IRQ setup:
free the IRQs and the NAPI of the failing group and of the groups before
it, with the IRQ count of the failing group cut to the IRQs it
requested, and the CE IRQs requested before a CE or DP failure.

With a single MSI vector, ath11k_pci_probe() sets the affinity hint of
that vector before the IRQs are requested, and __free_irq() warns when
it frees an IRQ whose hint is still set. Apply the CPU0 affinity before
the IRQs are requested and set the hint once they are. As
irq_set_affinity_and_hint() did, go on when the MSI controller cannot
set the affinity: the vector then cannot move to another CPU either.

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d4ecb90b3857 ("ath11k: enable DP interrupt setup for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: set the affinity hint only after the IRQs are requested, as
    __free_irq() warns on an IRQ whose hint is set; reuse one helper to
    free a DP group (Sashiko). An affinity failure no longer fails probe.

 drivers/net/wireless/ath/ath11k/pci.c  | 27 ++++++++------
 drivers/net/wireless/ath/ath11k/pcic.c | 50 ++++++++++++++++----------
 2 files changed, 48 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f36176..2668472fda192 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -943,7 +943,7 @@ static int ath11k_pci_set_irq_affinity_hint(struct ath11k_pci *ab_pci,
 	if (test_bit(ATH11K_FLAG_MULTI_MSI_VECTORS, &ab_pci->ab->dev_flags))
 		return 0;
 
-	return irq_set_affinity_and_hint(ab_pci->pdev->irq, m);
+	return irq_update_affinity_hint(ab_pci->pdev->irq, m);
 }
 
 static int ath11k_pci_probe(struct pci_dev *pdev,
@@ -1096,16 +1096,20 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err_pci_disable_msi;
 
-	ret = ath11k_pci_set_irq_affinity_hint(ab_pci, cpumask_of(0));
-	if (ret) {
-		ath11k_err(ab, "failed to set irq affinity %d\n", ret);
-		goto err_pci_disable_msi;
-	}
+	/* The single MSI vector goes to CPU0 before request_irq(), see
+	 * ath11k_pci_config_msi_data() below. Its affinity hint is set once
+	 * the IRQs are requested, as __free_irq() in their unwind wants none.
+	 * As with irq_set_affinity_and_hint() before, an MSI controller that
+	 * cannot set the affinity fails this, and the vector stays where it
+	 * is: it cannot move to another CPU either.
+	 */
+	if (!test_bit(ATH11K_FLAG_MULTI_MSI_VECTORS, &ab->dev_flags))
+		irq_set_affinity(pdev->irq, cpumask_of(0));
 
 	ret = ath11k_mhi_register(ab_pci);
 	if (ret) {
 		ath11k_err(ab, "failed to register mhi: %d\n", ret);
-		goto err_irq_affinity_cleanup;
+		goto err_pci_disable_msi;
 	}
 
 	ret = ath11k_hal_srng_init(ab);
@@ -1126,6 +1130,12 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 		goto err_ce_free;
 	}
 
+	ret = ath11k_pci_set_irq_affinity_hint(ab_pci, cpumask_of(0));
+	if (ret) {
+		ath11k_err(ab, "failed to set irq affinity hint %d\n", ret);
+		goto err_free_irq;
+	}
+
 	/* kernel may allocate a dummy vector before request_irq and
 	 * then allocate a real vector when request_irq is called.
 	 * So get msi_data here again to avoid spurious interrupt
@@ -1159,9 +1169,6 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 err_mhi_unregister:
 	ath11k_mhi_unregister(ab_pci);
 
-err_irq_affinity_cleanup:
-	ath11k_pci_set_irq_affinity_hint(ab_pci, NULL);
-
 err_pci_disable_msi:
 	ath11k_pci_free_msi(ab_pci);
 
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..b3f6bb5d24e67 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -317,32 +317,41 @@ void ath11k_pcic_get_ce_msi_idx(struct ath11k_base *ab, u32 ce_id, u32 *msi_idx)
 }
 EXPORT_SYMBOL(ath11k_pcic_get_ce_msi_idx);
 
-static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
+static void ath11k_pcic_free_ext_irq_grp(struct ath11k_base *ab,
+					 struct ath11k_ext_irq_grp *irq_grp)
 {
-	int i, j;
+	int j;
 
-	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
-		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
+	for (j = 0; j < irq_grp->num_irq; j++)
+		free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
 
-		for (j = 0; j < irq_grp->num_irq; j++)
-			free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
+	netif_napi_del(&irq_grp->napi);
+	free_netdev(irq_grp->napi_ndev);
+}
 
-		netif_napi_del(&irq_grp->napi);
-		free_netdev(irq_grp->napi_ndev);
-	}
+static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
+{
+	int i;
+
+	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++)
+		ath11k_pcic_free_ext_irq_grp(ab, &ab->ext_irq_grp[i]);
 }
 
-void ath11k_pcic_free_irq(struct ath11k_base *ab)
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
@@ -636,11 +645,7 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 			if (ret) {
 				ath11k_err(ab, "failed request irq %d: %d\n",
 					   vector, ret);
-				for (n = 0; n <= i; n++) {
-					irq_grp = &ab->ext_irq_grp[n];
-					free_netdev(irq_grp->napi_ndev);
-				}
-				return ret;
+				goto fail_irq;
 			}
 		}
 		ath11k_pcic_ext_grp_disable(irq_grp);
@@ -649,11 +654,13 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 	return 0;
 fail_irq:
 	/* i ->napi_ndev was properly allocated. Free it also */
+	/* the IRQs from j on are not requested */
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
@@ -684,8 +691,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 
 		msi_data = (msi_data_idx % msi_data_count) + msi_irq_start;
 		irq = ath11k_pcic_get_msi_irq(ab, msi_data);
-		if (irq < 0)
+		if (irq < 0) {
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return irq;
+		}
 
 		ce_pipe = &ab->ce.ce_pipe[i];
 
@@ -698,6 +707,7 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 		if (ret) {
 			ath11k_err(ab, "failed to request irq %d: %d\n",
 				   irq_idx, ret);
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return ret;
 		}
 
@@ -708,8 +718,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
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

