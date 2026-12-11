Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953837;
	b=IDSEp2uyOuZQeJ5OYUzu3AM6UCa4Gxh9IdfjGM3BFtG4946Hju2acV2x/LY/3ugWOr91
	 vtYeAWlcOvzDawMgzV9pnWbyrNneNkAtpYrji2uvl4VTQ8Aj+P0Yc95r6oJmYt9+WFcIx
	 itQ+bv2gT7Uyx1lxuZ1/sxnOVf3a8DN6rEX/Iljbcp5Tt5gJN5EXW7eWHraPwzHkgS6Z0
	 13HlOwx/kqBYYjeCultWnsB2qAE4oWqVr0KIDpOmDOeYjhimvwVRejgTWqmXQR38s2dWd
	 Swuo383iMy9M2LJtCg3G4e+CVdJqQe3cr2g0TOAvOxnUVQqrPOXfsee95ZxLcRyw95g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zmuMjnO3qSxuUzxeD2wJPdEtqQIMNY0jeyKOzvgesqo=;
	b=XuCCnnuMsOrUjpl9IjlwuIKr9pkgB6x0KfVHxcianwV5oHdA8Brl8GrAv0FdBPVtz1xA
	 bQzVdg6cdyAfUZ4hmhfYG/mLRybMJdxyiye0eAriR6VYWj/FrTtLuUCk9ik9J443ASvr7
	 POZsSp4VQUCKcAnbADT8N5S/1jEiXrgEbwrjPvucXri9apEpjJigh3YXnphVZkawU3eA/
	 n4dMLF05yY81916oBLAMaP5ex4GWamuKqJhE/oDux0AmJ2pd3kNbG6Yp7c6akaUW2MWZk
	 0tvCwm4CCq78stBzz22kg5eLlaKWAqNPW4M6VKccLDAnHSYjydiSZnTa+Gk3Q9I+/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0VoX7jD;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C5D606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C5D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y0VoX7jD
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so1195293c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953836; x=1797558636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmuMjnO3qSxuUzxeD2wJPdEtqQIMNY0jeyKOzvgesqo=;
        b=Y0VoX7jDIsDqztb5vcQYjMuMvhI+RBb6xMbxrUR5oMjbCKUVwbhbStVLzIwo4uGyeL
         CmJ2m5erNn2hCP17yQoCbjvuzhxZlT43+WuNmxiF6hJ0INwXI2+fjr/Fjzx3K2HBAkeC
         TzYmZLKCYMHsigNKU+gytsMqBm7GVDFOR3XABO56XpsiQYfhqpocGVV7sfecrojT9riE
         y0GgJHjf+JOHnsmj47Bzj38H4aMGArW2MoE+c0sGYpwWjI06NPa8jtaw+jIPXJx2pjEI
         suQKIxYpTFjfdDhVsNSk4Q9M7b66SSOlR6kmzZidmawUeZVFcGx3v1RAwFqMAALuKRNa
         DdPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953836; x=1797558636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmuMjnO3qSxuUzxeD2wJPdEtqQIMNY0jeyKOzvgesqo=;
        b=uY6/LLX5tH8fNubY9XVLfv1sPZRom1Hy2iRB8v3KaN11n+VdLZdjc8EyTvl9afT5oa
         xxHxB8qtGAvquSAVroJRZhClJ8q5cWQV2EdJlqiXOI3Wi6qgpvyCb/L4blLcnAv204vr
         4HADLwPdKlalsX12KiForsOCqj7olj1GJkChO/K+DG8u2rIjMs9eYsmzfgsy217EMCCo
         EbzjQKz87EzO0GpygbT6J+qiamrsRNRM5Yg6fOC40leVvVvVwFqGm4udhNUVqfHud0BV
         NULGWujDWyvNMoS8BXvZOH1jLXO/P7tOTwPzOi62NjwgVQW8TrRSmn01fgK4YTDaDjk3
         o7og==
X-Forwarded-Encrypted: i=1; AL+hErHxABf06YL8/Qq/18ubR/fKPi4v1NBSlhEfOUlzL2V+LOVvjXKjcGw1XmCa5KuF8stJAupR3u5tALqevP2ASQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8OQ2p8B6zCekx+Maaeq51pODIS7xSCGDbJX3dnFEQ9hNA3pka1
	mYImtz3t2PMf0HrgJsElPuocSSz+8ecftBupu8P3LTsNuFzuRZbJmvKR
X-Gm-Gg: AZFdTZcOlcQpUL+X7waFigvYvB4jxWtiecwSfh5izsMRj+zWYbPFZP8uKEiOYboZprA
	+QMxxWq/Y1MXX6BUs48D+Q9KmeBso4eA5q9X9CA/Zu15lHn+ZxhU770pTBCtwWorTyEM5/Fn2Cr
	q3xkNShX8SQzOkwMZUkmRWeelisqGeUPLg/QwjQRUQ2KsE5nJYWPp9oD0gOnkrrIYie/BfPan1G
	OwECYuYksK5wtzJyF5S7SKSYZBRdUHim6nn9zbqYlJZ5N6U2GEcizIsswXq/9zvALVfyoIjEuzL
	hK6oYIK0sDvP1w86vbH/3V556yJ9gf6ser+2qtSS8/fVRjLDuy/uQtZBw1SLj7oq/OOrQ7ai74a
	TFvjFWchyFFSQJ+kTg77vaMuwcQkAPPAr3P78Fs2YZwdBWMI36ePdkdacJIq1cnowDCJY7c+ljw
	XvyIdv8H6QX5Ty+qsVljVtM2KRWVPvbJB4yGz9yadyARCHoMJX9QzJX3IOtxx9D7H6nkkdA7/Ka
	jw7X13yCzvPozTmUTOo7/2ng4WTOchLlQEwXpwCEQ7wd+jcbOZbaC2dCF49ms9GKVDiPRcmvTaC
	JjLujo4ig+4B52vg29+EcGCq1WiEeCuosGb2
X-Received: by 2002:a05:7023:c9c2:20b0:1b5:f556:f17e with SMTP id a92af1059eb24-1b614d92090mr1099970c88.1.1796953836177;
        Thu, 10 Dec 2026 17:50:36 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c098ecsm398941c88.7.2026.12.10.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:35 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: dma: reject TX frames exceeding NPU descriptor length field
Date: Thu, 10 Dec 2026 17:50:31 -0800
Message-ID: <20261211015031.2960071-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

NPU TX descriptors encode the buffer length in a 13-bit field
(NPU_TX_DMA_DESC_LEN_MASK, max 8191 bytes). Larger frames silently
truncate in FIELD_PREP(), corrupting the transmitted length.

mt76_dma_tx_queue_skb() already linearizes NPU skbs via skb_linearize()
earlier in the function, so after mt76_insert_hdr_pad() skb_headlen(skb)
equals skb->len. Reject frames whose padded skb->len exceeds
FIELD_MAX(NPU_TX_DMA_DESC_LEN_MASK) with -EMSGSIZE before DMA mapping
when NPU offload is active.

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 6 ++++++
 1 file changed, 6 insertions(+)
diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f39..3091400c 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -703,6 +703,12 @@ mt76_dma_tx_queue_skb(struct mt76_phy *phy, struct mt76_queue *q,
 	if (dev->drv->drv_flags & MT_DRV_TX_ALIGNED4_SKBS)
 		mt76_insert_hdr_pad(skb);
 
+	if (mt76_npu_device_active(dev) &&
+	    skb->len > FIELD_MAX(NPU_TX_DMA_DESC_LEN_MASK)) {
+		ret = -EMSGSIZE;
+		goto free;
+	}
+
 	len = skb_headlen(skb);
 	addr = dma_map_single(dev->dma_dev, skb->data, len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(dev->dma_dev, addr)))
-- 
2.43.0

