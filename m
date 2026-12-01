Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107986;
	b=KLqVaM9NQOiGFUxXLzrTkXSqkCX1wvEo0YqdAye1/J7exCSS9OeI4Ynpo8DTgaKe1wlJ
	 v4hJIhVdYY2bSQeOpGUcM5Qzgwmpf4etTQdAMcgSzcJBuLXKfRXSZYttJ0Pb7sJn6lt6J
	 APu/Reg7Oq38ozX/i23GbsTCRFziHNbpVLBkNIYupFnozCw0B445tzPi7Bbq7IalK0WjR
	 twTXxj7fYHKchXfAyvNq9pFC7DzSNmVp1/C6pGuLiOgAiu7Onr0Fsm5t5fIkmuVLPpEPc
	 FxbaVxB3Y4FCy6TwQO7le50CrqgdBn34bH6Rcd62PAge9du9NHzClTwgbeMlXAwoUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107986;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=sLFIU+rLFVYeiIudSvg/fhlam7h5Js61izGl+nzETVg=;
	b=B/IMB9N0QZ2g4tVzbo5BVCQRMi1AaiA5rY4Kws3AeHV3ayMzkMmWTglLi8RyBwn7ZDbE
	 gFrcBFBfcwzDRnAjtJ6trRVV8uG9N9l0Yk6eg8/KLSs+E0vR370kyyENE9Ba1lCxLN66e
	 RYew5DwteoRPLXsif1v+hdDh6x7BsA8ftwwXgOPHLm2Oh9+NjmfGhzz6yBCSBsRk7o7ZM
	 xU15+mzDANzMBJ5ndQ0dtwzoN+payH3JUmabH5Q1cAOkZ5yqRoQQwABoWqNYIs1GNDXPq
	 PWjBZytC4oQB17dQ3nN3ZrGLmjNPLx7QIsHWwENQEjSxu0wRIDkPMPmMaMqyxeTMHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WE4U0Sqc;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C398606A687
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 06:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C398606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WE4U0Sqc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sL
	FIU+rLFVYeiIudSvg/fhlam7h5Js61izGl+nzETVg=; b=WE4U0SqcaQHme5hv1J
	1Mu8NqNddAarp//A4W7AFOQMXmv547nT64hQuUoDSQsSTozgmfyw9ybuozrTBL3O
	q900KksNRhJMdZNIo16jGjWaq/g9wXsyrTDStVnq003WAGPbT2vR9HKQmP9IEFHw
	6zyrQwd/pIHRBq3B5zM+P9WC8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnn2Bwbg5r89soLQ--.50508S3;
	Tue, 01 Dec 2026 14:51:35 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: loic.poulain@oss.qualcomm.com,
	andersson@kernel.org,
	kvalo@qca.qualcomm.com
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v2 1/2] wifi: wcn36xx: fix reference leaks in wcn36xx_platform_get_resources()
Date: Tue,  1 Dec 2026 14:51:16 +0800
Message-Id: <20261201065117.3097669-2-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201065117.3097669-1-fuwh1120@163.com>
References: <20261201065117.3097669-1-fuwh1120@163.com>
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
X-CM-TRANSID:_____wDnn2Bwbg5r89soLQ--.50508S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5ur4kAry5Kw4xtry7ZFb_yoW8Aw1kpr
	Z7K3yFkry09rWIqr4xKF4Uu3s3ua10yrZ2grWvyws5Z3Z8XFn5trn8Xa4UZr1UtFW8XayU
	Aa12yF4UXa43ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UhZ2hUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RcXtmsObncxxAAA3S

wcn36xx_platform_get_resources() acquires two SMEM state handles. If
acquiring the second handle fails, the first reference is leaked. Failures
when looking up or mapping the MMIO resources also leave both state
references held.

Release the successfully acquired handles on these error paths.

Found by code inspection.

Fixes: f303a9311065 ("wcn36xx: Transition driver to SMD client")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index ad8a4bd910d2..fa3e86f442a6 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -1502,13 +1502,15 @@ static int wcn36xx_platform_get_resources(struct wcn36xx *wcn,
 			"tx-rings-empty", &wcn->tx_rings_empty_state_bit);
 	if (IS_ERR(wcn->tx_rings_empty_state)) {
 		wcn36xx_err("failed to get tx-rings-empty state\n");
-		return PTR_ERR(wcn->tx_rings_empty_state);
+		ret = PTR_ERR(wcn->tx_rings_empty_state);
+		goto put_enable_handle;
 	}
 
 	mmio_node = of_parse_phandle(pdev->dev.parent->of_node, "qcom,mmio", 0);
 	if (!mmio_node) {
 		wcn36xx_err("failed to acquire qcom,mmio reference\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto put_empty_handle;
 	}
 
 	wcn->is_pronto = !!of_device_is_compatible(mmio_node, "qcom,pronto");
@@ -1552,6 +1554,10 @@ unmap_ccu:
 	iounmap(wcn->ccu_base);
 put_mmio_node:
 	of_node_put(mmio_node);
+put_empty_handle:
+	qcom_smem_state_put(wcn->tx_rings_empty_state);
+put_enable_handle:
+	qcom_smem_state_put(wcn->tx_enable_state);
 	return ret;
 }
 
-- 
2.25.1

