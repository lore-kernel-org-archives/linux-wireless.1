Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051338;
	b=2MG6phetjQA3Cm16e+7z2SNT2a0HcdzHNPY37KWyhd9XuEvfSPuN6Eh1jw7mGUL6saNR
	 x+McYLJxcb6wqmIJKGKPCn1qho45TD3njgUAo0ijN1yrrbrwdz86sXGKeq+zTEF0SzyGt
	 Oza3C2Gx2CuadR7eYe0aATilTRE9pqmjRY/k2guvJiOYH+1BjWkOorrE64gvuNGXmtXn3
	 S0KN/n5PcofIFIyxV8nFp6TDBe+1/UdhAomJxO60HxqgsW6vwwqaNP2ywVbvNfJ1IdYtl
	 F6IRNTUsBPUG8cK+9po6b02nyw5PTAodsh18buqtVDEsbwylNTImJHjxts2wBJhyCEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
	b=BVLrnDuDLAweRUAFt4bJCj1sTCglfRLcigdht5g5aqRRyIEU8u2J3S38OKRsFX4diG4+
	 wEinpUOGooTIRvdp7A6hoE+TIEC8ZcPbHMhkRIGLG0Lo01DXzN8r1y6gf2pB1QMIXZiqC
	 SGU4htlaecvgzm9Ix7b60i7QzwZjeMREIw4kcFhc/mXUZ9u64//x24bubObIsdxmjTko1
	 ICcjADbBs0QALCMm8K9yEDtyFNef+1k99p2RTSdShbdO8MBBm1ksNvs2WcApC8ce3VyLa
	 miSAEtpHrl8g0BhMKPG44WmLlxAMsF1iexit04J9AnCZeejSs3PT++GS67ftDuwVhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hjLlGxb/";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1121606A330
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1121606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjLlGxb/
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05bc71e01so9692065ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051337; x=1797656137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=hjLlGxb/lcRxQHJQ/HXjbrvVqS/1Ibut8K8heG3WPIIBCP4nG5QScDesi+oyty5Loy
         vCW8KOngKH7l4TfGnJMYuxgoDrViE85xzxKXL7z0KW9GiXAUdxfsKxlF3c5loWoobnMT
         wRWFK3T9Yj3DPDs7Xcv/38Y/zMa4DonX7MFrm+CEoCQO4WgRJCIvwRsgKANz7WD+7E8F
         iWpqDAPwVBddbDsHja+vM7QETCdKs9B8F8g1KsTEWDd9kDSShBjRkCnV4ndAQsobbd9W
         ZkIIDfgaqap3a+2iCQApIZWcR2UMoEQloSWDZLaIuk0AHElvFrBsEiT/yzUPWNmbmXzV
         ApeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051337; x=1797656137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=31JCABIBA8WCz1zYHN2VS7RJhrQjK+fEqhAiPbSkX4A=;
        b=mTgxK7E6n0I+/SRkt0/7EimP5jQErkUnkFDIRmJ195vjN/eP93m55ixIDe0puCLT0J
         Q/CDKpDoQyGPiY2MbRidWfIN+Zw2s5BlPQ1LKpKVqrb4a/WfwdrLYoAR80csV3DSiYdn
         qw7vSk+flR3a0BW3SLOoVLNUyLdLHYzgFLdcSMHi6dQeHMr9l0UVhUBz4ja8CsSTqWf+
         ugal96/Cgdx68nhV5IAjJXMHDO7NbYfNU49+lxyoVe8AlXbOgDNh92b+65dywfh9pfJC
         7qrSlnsV3RN4ziJD4ht4ptINecLnPz5Wyunpj6KRaYFLp4W3+vtKSgwBaqwc5VNtJOHC
         rY3A==
X-Forwarded-Encrypted: i=1; AL+hErFiSaSGMCHe/jyUuneE1rPQKllFRyC+JKVVoiyhJJJVwC+n/ZgN3i6wJ9E5gdPcS0aIAPXsrJggdWn3tR+Tsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHC0+EHVBpBSR9LhaT0ENN1zgajkZdWWPXhJvOPi/A+6J/O7yjj
	Q9FUMJL+40YJASbVQHpIWyXZRPkbFcPr0XlkpBHCoonbH6gTYv63XdoKaBrInQ==
X-Gm-Gg: AZFdTZeo3+n2FXCpcAFBfliiI2FnjQaIPT3o10psnPx2B+t4D01n7YyfbEPobcwpFm9
	gybWezDTQxD4Iu94xFAT8iGNET+DiguY3TXo40wXR7PSOpRTt0Zl/1VgxAwn7viBDAJ0Olv/AqD
	IjMh5IOU5mRiH7g26XpU20EUXJzz9ULj5K3AJOKZr+S8rywPeYgLgU5WrEl6JNBiq7/1TbBOVrW
	WDiOAXsybOTWelamDmDTkhSiRe9Kc8L7+/Ez70kNZpGbiDOXugCp45/xkRohnBPHTvk4FVSl0ju
	BnOc8BciF0EUlD7x8+vBSjzgGKCcFYY6fU+zAurxsfoVsjGnHCtkuMMGQecYB7s3Q69R8OiVVEB
	hwknLSbtyJ0h/xnyblWXRIiQkQM6+YLxmqrYy06Y5mLWBjfeDF1CxL47APWutOxDndltQiRs1oI
	/2R5vM9YDtyqNsvZgnF83lmf0yeaHHwIVth6CsvQUCyYMnYu9hGFk+ayXEuzW+kMeTPB3P0t/1B
	DfBE+WQ1DYsN6VlLKZye8gDrvw0Rgk7QNfd50k2xpA6z7fE/ZrkZ7HWVtt0tck5FdVK6WwtPGCI
	eSrFJYWBAgcrjJV6+mnGP4NR95j0EDpHl1LwwV8Nmzj0OPjwwdVbJYkm/g0pAz8TKtY8PC8BFw4
	V6rKXWSY7AbJsOgjbXsDcrgdjCUMFaeW5wHTfiZJ/oU+JSPISIplMbku8iKpBA9n1a69bREXBLp
	w7MCQA5G9tnOyoUqsv84da+gmguWcqvtyAsjJzThLIVxGJNMdeK6vN3W1nXzc=
X-Received: by 2002:a17:902:e882:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f4a970c92fmr14265ad.60.1797051337035;
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 01/10] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Fri, 11 Dec 2026 20:55:18 -0800
Message-ID: <20261212045527.1437149-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
their WCID and marks them for block ack reordering. mt76 reorders them
before mac80211 sees the flag, so a sequence number from a corrupted
frame moves the reorder window and makes the good frames after it look
old.

Don't look up the station for frames with a bad FCS, and don't mark
frames without a station for reordering. Clear status->wcid for them
explicitly: on PCIe, mt76_dma_rx_process() stores the DMA descriptor
info at the start of skb->cb, where status->wcid lives.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: aee5b8cf2477 ("mt76: implement A-MPDU rx reordering in the driver code")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..619b9afd160b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,20 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
-	wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
-	sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
-	status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	/*
+	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
+	 * interfaces. Keep them away from the station and its block ack
+	 * reordering: a sequence number from a corrupted frame moves the
+	 * reorder window and makes the good frames after it look old.
+	 * status->wcid must still be cleared: on PCIe, the start of skb->cb
+	 * holds the DMA descriptor info that mt76_dma_rx_process() put there.
+	 */
+	status->wcid = NULL;
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +858,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1

