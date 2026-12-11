Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953876;
	b=y41zTZv+oCSh6gvIuzQp2sYTnmxJg97OtGeKMiVeGSDH1FygNvdwvd3/SdGdMZIkktzY
	 fZD/PYxI+8ULAR6cGw09Ze0YtPuM90gczPrRleP9Y8Acsc2jOhumreLh5SZOzmn+hJgBS
	 R5Ioa2JdKrsvIRlS1DHaKnUzkWJtscPc2HK+5NhX1Oyb+y9/OL5yhDTAyLHPE3q+0Adyj
	 9CKSe5uX+gltEv3A8CiMk8m6wtRqNq5rNCjW1IAiAG12jL/HdKpB4kR9a4SvS33R50odx
	 zCtphi2IwffjBNEFPV/DaZfxCKMTnISBm/vqtUKfaH7zOKmOnma0HXo3ce0vDktR6QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wIXzN+DSBGzB36H3ITLgTcQGaK+fYtnnVGIQjW8Sqm8=;
	b=b2vQyFeJT6pB4sFHO0vdT1N+hgaVxdnSUyfRP2iKn5xdueSylhtLUFhfoaBUsDkpab60
	 6VXpzaLJCGp3IKQ3Xa6ow3Fy5t9Lhj9NqUl1zemeqSFmcUT45D4ZlorKIh4vqrMVZp+SO
	 mBWsqKS5sOQn9XGaV8jwrxfMjFGWKirgCkNFNECFCn+oHBVntpFKGcHvMrDAimldCsj3l
	 SpPU2KbBTu/luH9MDXIiSi93/5jrpTRaMIvvbTXG5NnlFuSARZgoY8xj1xbo6kQ5LMPvT
	 aatEczWH0oDp9wmri20z8jVbHmREwrom1rJ27Wx8E5yrdTWwRTV5JvDWf1LOo9NBKlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpMDIVRB;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA61D606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA61D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpMDIVRB
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so84041c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953875; x=1797558675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wIXzN+DSBGzB36H3ITLgTcQGaK+fYtnnVGIQjW8Sqm8=;
        b=fpMDIVRBEINm3B8FZ3Vgzk15zo58hppuEF7zeFCwnybFrT2x/IKV3ZxHsZSs4Sb9+b
         5bHZzTJWjvcyZbbnQWl057s6Uh7dIF72uIDb+qi7jxqsjl68kmMGSXEea4ILfcDiltV6
         XZLjgkZq1/JsWUjKTbE7MoxNe2q1UNg2HnA3hmucf3EROpXxYMEmAvNOw0fVQ6rwPeS4
         k0UgzHN6vDk1tExm/jHTY0G1KSGaMmcPjF9OOrqSdst6vjgEM5dvd69pQGubztBS6o4i
         PPwDARagNwydxunKO1XO3yv6ma3I2PK21HCPSz/2506XZFo8GyNjKHir1gmSh3ngHuz9
         W7LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953875; x=1797558675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wIXzN+DSBGzB36H3ITLgTcQGaK+fYtnnVGIQjW8Sqm8=;
        b=T1JOF4tbxtdgvQsXQC1j3wY6XFgj6bGOtQjIGGhOKw2a7BsWhRD/p0d5/uw0kb2mUa
         fCG95PVYvpKdepxcxSjexYsl4UwKWpM8BXfVAnji1DIo/RHeGMMMr7s3c7SLlHuFo8MB
         6uS+/Cppp159todWT703ylPAXiMXWEKeRsTA4V5qfnRU4oGem2J6tpLYXMMY+ivhG/Zo
         t9GnWJNiH//8d/5aLAdbgIL9xCDG2npfOnv3/qyHcHEk/DTPkLYV60eWNwVRERdjX185
         3lmv8jzToJ3jsaQX6ffLaHXPzh4v7XNfHsRqD1nrAxT7F623vudZqSlPImWnZJ4D6Fp2
         w9RA==
X-Forwarded-Encrypted: i=1; AL+hErFmFarFSq5QiFGe+RxKCAcJg7bVX0iO1DqvrpCEpMZffPkhZFcqhhKPErMqVpBQVWCDl89BHM2UyPdFsSvvOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/n97ps4w2kZKXnJNUe8JA53p7IaJdsGb7vKpvpjKLOdRasqIzF
	BbGq+c/JBF36yx1lAw/tjgMU7zuGeoorlv6luVmQgY6TxjBFOWIPUVD/
X-Gm-Gg: AZFdTZeFFCtsHeNZlySvo2j3vBmm2N66oxErs++gqZlPrdluuA9w4iSe9v51yncXKJW
	9LThuCXTJcMGdmV9ALtwjtB/t6BhJbBWQFMPrFxgiGYcN1o7nW34KgQWK8EbxWGiwOMiBQu9ymM
	xKq9rMbX56OgyzxqWuVQVvLuafEJZGEMwFokd5Fwyw+5mYnr5blVhu72UmSAEcw58xJ24BRBz1t
	py+rcATmlZbdbpdjoAtm/UMw7OMyxHK4hghoF9IHT/zgpf9eHbxjb9eQ1qgfkJMM7OpsbUkFADw
	hX9DK2TN/lbQpPdXvVimoh1QDJq8HESKNgVRDh4ICPKWLJpESBIJP8idwB0d5OC3qt9UiBArUcl
	26bywjpcfVW9f9ytKHANUhKTJ/zjQ+EgAEMb3/lnGePM5iHzfDWLPbHpUiTu0fY6AfHJcgCKwPl
	7mlWv4Wel+0kD/GRxbmWkgdbzokxvohehnCO4mz5yMo/LT5i5K+xgAJ6zvXaIebO/y10IhCmZS3
	S6fIVfG2dG9FILbPDNvIa6aARp7CO5E8T7xJWs+VD4/B8jQ9sibE0Njk7MECeJKv1NVCKG/FLRX
	C8aHjhe7rkNRHiHSppanbFpLxSstyTX9wgum
X-Received: by 2002:a05:7023:c9c7:20b0:1b2:6d4d:9d8a with SMTP id a92af1059eb24-1b618be48c4mr150980c88.2.1796953874976;
        Thu, 10 Dec 2026 17:51:14 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:14 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 3/3] wifi: mt76: mt7996: preserve configured RTS threshold on radio start
Date: Thu, 10 Dec 2026 17:51:01 -0800
Message-ID: <20261211015101.2961031-4-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015101.2961031-1-yyh94306@gmail.com>
References: <20261211015101.2961031-1-yyh94306@gmail.com>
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

mt7996_run() unconditionally writes a hardcoded RTS threshold of 0x92b
when starting a radio, overwriting any per-radio or wiphy RTS threshold
previously configured via cfg80211 (including the default U32_MAX
disabled state) on interface bring-up and after a full chip reset.

Program the radio's configured wiphy->radio_cfg[i].rts_threshold (or
wiphy->rts_threshold if not matched) in mt7996_run().

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...s/net/wireless/mediatek/mt76/mt7996/main.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index f45d8bb9..e8f7830a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -7,6 +7,19 @@
 #include "mcu.h"
 #include "mac.h"
 
+static u32 mt7996_phy_rts_threshold(struct mt7996_phy *phy)
+{
+	struct wiphy *wiphy = phy->mt76->hw->wiphy;
+	struct mt7996_dev *dev = phy->dev;
+	int i;
+
+	for (i = 0; i < wiphy->n_radio; i++)
+		if (dev->radio_phy[i] == phy)
+			return wiphy->radio_cfg[i].rts_threshold;
+
+	return wiphy->rts_threshold;
+}
+
 int mt7996_run(struct mt7996_phy *phy)
 {
 	struct mt7996_dev *dev = phy->dev;
@@ -14,7 +27,7 @@ int mt7996_run(struct mt7996_phy *phy)
 
 	mt7996_mac_enable_nf(dev, phy->mt76->band_idx);
 
-	ret = mt7996_mcu_set_rts_thresh(phy, 0x92b);
+	ret = mt7996_mcu_set_rts_thresh(phy, mt7996_phy_rts_threshold(phy));
 	if (ret)
 		return ret;
 
-- 
2.43.0

