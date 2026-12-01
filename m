Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107947;
	b=mg6Wu9wmqRCEC88Wh0YG+SiilZopyMEhLA3BAjWrF9g+cFwQYf29ut17LQTIbvAiMd34
	 9oXQ3I0TTm8YECyS7NMV8oEWENPvcFAAyicT4mWs4wNw1QfdnJxShf9RaUwxeSCyVILxW
	 7rGJeKJAQMO0uyVGycagw/LsH/cL1Fp4gk5fI8AIuR7rgemExMWyCPPwRxvOgRYG/Hh9O
	 Y5Q+sQRkSHP4Dzn9itrSN+/NqR+7wG8T5cscyibNZNR7IJ/a9b/mxwRzE24AVeFeVgSzj
	 Buc1q1jLRJZ/SvC4DISAAHhR5QTEFEFwmHOV7TB/T2f7A2Iq9f1F2baMjYa6jYwI7UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107947;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=pR5I4J3ZKVaasl+glPE0WlvblkhSEGHHFf9RIRcwqNk=;
	b=iVr0dmwIxLKHTYgc54XRCVGtlHGxtbEnjciXE4fZvqr2XAHI4Sn6Bsc2GPLvpWjG6c2r
	 0Ayo3kETwJ04KQaB0KL4TDUi5bUq7LVWwkRSKthQQTr0NbcmSTMuWszGy0RSp3itjso7Q
	 QMoFZpx8wgZi00OjKXTN4UnxgNQwptfN6O2S/mDiPVsy8PJPSz1zbVBbCQ/TDiNKmX5US
	 Coqru3gtvxLfeGIOhNhOUk3jTFuZOCzVYexzZdh9r7Z5e4U9BAznMYvsZrV/jz7SUKU6e
	 g/7KwugdxoFs66Rny/+/7pJ+V19UO46rCiBGemGjpixhX8AR5L/k1HqhumXOMxY+opg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ks808cyG;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46721606A68A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 06:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46721606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ks808cyG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pR
	5I4J3ZKVaasl+glPE0WlvblkhSEGHHFf9RIRcwqNk=; b=ks808cyGM+XGh/OGFM
	S3zfwvFVfYapm3L6R5I11ULBeijv2Ld5GVvkpXnOMR6KtcmxO1A2KIxU+HnEf7Zm
	7YA0SKWULwFCtbiMtULU3Fcryxk9DnhX7x9EbN1f6VqfGCqBlEEZCtJu0xIjs6QA
	McXa+tmcqS2GN3kSe7vzweleo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnn2Bwbg5r89soLQ--.50508S4;
	Tue, 01 Dec 2026 14:51:37 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: loic.poulain@oss.qualcomm.com,
	andersson@kernel.org,
	kvalo@qca.qualcomm.com
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH v2 2/2] wifi: wcn36xx: drop SMEM state references on registration failure
Date: Tue,  1 Dec 2026 14:51:17 +0800
Message-Id: <20261201065117.3097669-3-fuwh1120@163.com>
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
X-CM-TRANSID:_____wDnn2Bwbg5r89soLQ--.50508S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFyDJF13Gry5trW5Kw4xtFb_yoW8KF17pr
	Z7K3yrKr18CF4DGr4xKa1DWFyfCa10y3sF9rZ7t3sxZ3Z8XF9Yyr95Ja4qvrZxtFW0q3Wa
	vF1UtF4DuasrZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ui_-9UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hkYt2sObnkrPwAA3+

wcn36xx_platform_get_resources() acquires two SMEM state handles, but the
probe error path only unmaps the MMIO resources when
ieee80211_register_hw() fails. This leaks both state references.

Introduce wcn36xx_platform_release_resources() to release the state handles
and MMIO mappings together, and use it in the probe error path and removal.

Fixes: f303a9311065 ("wcn36xx: Transition driver to SMD client")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
Changes in v2:
- Introduce wcn36xx_platform_release_resources() and use it in probe
  error handling and removal, as suggested by Loic. Thanks, Loic!
- Update the commit message.
---
 drivers/net/wireless/ath/wcn36xx/main.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index fa3e86f442a6..9d0408a0b25b 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -1561,6 +1561,14 @@ put_enable_handle:
 	return ret;
 }
 
+static void wcn36xx_platform_release_resources(struct wcn36xx *wcn)
+{
+	iounmap(wcn->dxe_base);
+	iounmap(wcn->ccu_base);
+	qcom_smem_state_put(wcn->tx_rings_empty_state);
+	qcom_smem_state_put(wcn->tx_enable_state);
+}
+
 static int wcn36xx_probe(struct platform_device *pdev)
 {
 	struct ieee80211_hw *hw;
@@ -1634,13 +1642,12 @@ static int wcn36xx_probe(struct platform_device *pdev)
 	wcn36xx_init_ieee80211(wcn);
 	ret = ieee80211_register_hw(wcn->hw);
 	if (ret)
-		goto out_unmap;
+		goto out_free_res;
 
 	return 0;
 
-out_unmap:
-	iounmap(wcn->ccu_base);
-	iounmap(wcn->dxe_base);
+out_free_res:
+	wcn36xx_platform_release_resources(wcn);
 out_destroy_ept:
 	rpmsg_destroy_ept(wcn->smd_channel);
 out_wq:
@@ -1659,14 +1666,10 @@ static void wcn36xx_remove(struct platform_device *pdev)
 
 	ieee80211_unregister_hw(hw);
 
-	qcom_smem_state_put(wcn->tx_enable_state);
-	qcom_smem_state_put(wcn->tx_rings_empty_state);
+	wcn36xx_platform_release_resources(wcn);
 
 	rpmsg_destroy_ept(wcn->smd_channel);
 
-	iounmap(wcn->dxe_base);
-	iounmap(wcn->ccu_base);
-
 	__skb_queue_purge(&wcn->amsdu);
 
 	mutex_destroy(&wcn->hal_mutex);
-- 
2.25.1

