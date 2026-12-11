Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953872;
	b=v5k5Pb+wGGNlPDhX6boYthUdyAOzYhnlNT8BFtFsIG9GltIF0J+3h3t150MVIqgGw6l+
	 Vlur50sObm5VRZX6YyUJKjmIBflQJRCS+9j5jKA4QXVN7CFa4r+GO+RGoTI2bVm3ApF5e
	 8yG1Gq8VA5lJP5S8vjwx0QI0DKfMIbkmvtSlbSGaxzt+BIu92tOZXWOZdT0SO1lYvI7MV
	 DlxIwIE6hb8pCfpwGv/8FTqpb3gKoOt7aLG3uw70gVz9u4sInCxfoyG7cNHBlErKpnpff
	 Los7ledncp8FVLIdt0XVrskYhiNoIEYpVQJc9Hcs1KE8CTYHQQGiLXp9fQtKXFOqs9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZnXAwgV4C26LKZKErylHZhTN88AB/JHL3urjgirCodg=;
	b=Etkhc/kz2tiFOE9UD/rccznwRVTlFJtTXmn1Dr8gnkM4wqTbgiumOaeYNc87NQLtJ5a5
	 Tl2k2iUShc7g1f1e01KYdLub7AScJY99L1sxWSoU2dUU3k/1oyBTCi5Tz0TgrQWDLjkNY
	 HewywHAQsBvHhzXZ3s8WDsCK6xcfCc6mEWi6JNOfz9azkTgzyWdLTAUIGGVGkfDJ9/VHc
	 84gmz31QYJ4nUWdOZeje19xHtR1VIlT8QWIo+OQMTMnrnSfWO3uCXHszyg4MhriB5qXIG
	 HMAML93LAhMsAi5l0DJythoJ9jD3W4y2piLnpbSi37SqyhjWnxoEJVInDarv+jUhTmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFXa670h;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C59606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C59606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFXa670h
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so824660c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953871; x=1797558671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZnXAwgV4C26LKZKErylHZhTN88AB/JHL3urjgirCodg=;
        b=BFXa670hwa2YOWveZwR7aBDvNnvhfPyXbLYGAwxO70e30WX+O+3QzR3RMLlXnsiDWI
         WNOl650StUc9d2mFqMXJg5iF9ipon7RH5UEGMFLi96zsGMuSeh5OoQVfIwsxcJZ5gbKM
         POvPmvBAWgDGFlVx10LQqVSYT2s8GjzFJE0pwgN56GsHwHo4ejK50Oz6WRLWqr6eGtEB
         MNbxKVNzHS9pRVDQzSxDo9idqFW+lvxDn/iG4aF1CWkYds04FuLXN2WMCrGZjZtqf3xd
         CpGgZMESpxjynshoV+4yZMvp0b8pOJM86ckAB55MI0yUoXJYsFK/wpTUMOkHR6nInyEV
         LJ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953871; x=1797558671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZnXAwgV4C26LKZKErylHZhTN88AB/JHL3urjgirCodg=;
        b=k/Mx5/2Be93YCcjX7/sk2lFfk09yEYZSS+kGAgoaPQJwS6PcO7YW3hW0K/K6o+opqw
         n99oF1RbIi9Y51L2vDv1QM7nvLSzhMBUhAVI+eu6CGYyhHdd4e8gJyesDXj5FondFetG
         97etH/pBKI5eukHT0a4i0r/O2XjJYZiguUcLShBeAkn6t7PcbAVZJjiUJh5OUHLpgsR+
         pUjEsNblRR+GvHORzO7xaB7KUxKnTM079ayf850qC4pNchxmiuxOGyNuRBmiwuyJYKZC
         PjZBSEiUbMJ2BdoWCie/JIuTyBkdeNwjHheB42RXmBqdBph3k6WV46O1guW/+sRs4eI+
         qn5g==
X-Forwarded-Encrypted: i=1; AL+hErGvzlJTOKhG7JMhzQHec6nOyOoRURNV6Rl9rfVszjDT0lLaoRZoIL96FRlyyNnU+w1Y6fdc2q1eKnUINCUb4Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8oJKU7pLz85IKHyUwswazU5fckSyMqb1rjpwHCwl5f3AjcfD9K
	m9uajL8EpNUVcUWIOM9YhPijYs70/swAJFTausGz52SHZIi7WvNAC5SJ
X-Gm-Gg: AZFdTZf0Hm8odBFBpuJ/HDM0W/ZhtV76XHqsXcmwNdoNdW5O6lN9i4A7VrrobadWTOo
	6txf7rblU+dQ57SdTFqr0gVvSCUBVB1JGrh03nYT0RcTgiow+iapskeakogmV4o08+6F7FHpTJw
	QM+EPjF5lU18CWK2tJeIL3skGpjB2ZxzZlGv6PEZyjDn3vJ3bVX7gtjRgC5de1pMKFBn9TrNK8E
	97+Jn1mhuzpcVFBKChuQre270iP7f1URtpjwXsOR77L8iwaxd0puWqyBwW3DbKqpEj9ZgdM9Vve
	Ja/ICpKOqcCt5Xb9ZvhrEUWDdFj74RlKl9RlAaFxryVaxRoxGSKZ223CV+jBqRhavkbzyJ50ts7
	/GuegiqPKgQPHZpGuRYbJ601K/VFL28p1560ITgvYepzKtBguvgQId7F/105+uhJW5jdl3WBvWU
	rTrD+Sui2nsPlYTT9Bvu6D5BG8XokOC0Pz1qEOTOyY6/j8PpEUY3ePLD/Pd9xiOdy/g5zVw8gYY
	f7HILteka48oOqeD64T5FwyiR1sPiyz2slWPqKpCcwXyihxA0pMyUEskHIKbHsuyDQLZvI24SD9
	fc3hYH4Uw4tRU9Xu2NoZvmmEANpSnPknccdK
X-Received: by 2002:a05:701b:418f:20b0:185:b157:f271 with SMTP id a92af1059eb24-1b614eed82amr1152833c88.23.1796953871441;
        Thu, 10 Dec 2026 17:51:11 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:11 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 2/3] wifi: mt76: mt7996: encode disabled RTS threshold properly in MCU command
Date: Thu, 10 Dec 2026 17:51:00 -0800
Message-ID: <20261211015101.2961031-3-yyh94306@gmail.com>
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

In mac80211/cfg80211, an RTS threshold of U32_MAX ((u32)-1) disables
RTS/CTS. mt7996_mcu_set_rts_thresh() forwarded len_thresh = U32_MAX
while keeping pkt_thresh = 0x2. Because the hardware packet-count
trigger remains active at 2 MPDUs, RTS/CTS stays enabled for every
A-MPDU of 2 or more MPDUs even when userspace explicitly sets
`rts off`.

When val == U32_MAX, pass MediaTek's firmware disable values
(len_thresh = 0xffffff and pkt_thresh = 0xff, which program the
23-bit length and 6-bit packet-count fields of BNx_WF_AGG_TOP_PCR1
to their disabled all-ones state 0x3f7fffff on MT7996). Leave finite
threshold values unchanged.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107db..ffe6bbe1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -5870,8 +5870,8 @@ int mt7996_mcu_set_rts_thresh(struct mt7996_phy *phy, u32 val)
 		.band_idx = phy->mt76->band_idx,
 		.tag = cpu_to_le16(UNI_BAND_CONFIG_RTS_THRESHOLD),
 		.len = cpu_to_le16(sizeof(req) - 4),
-		.len_thresh = cpu_to_le32(val),
-		.pkt_thresh = cpu_to_le32(0x2),
+		.len_thresh = cpu_to_le32(val == U32_MAX ? 0xffffff : val),
+		.pkt_thresh = cpu_to_le32(val == U32_MAX ? 0xff : 0x2),
 	};
 
 	return mt76_mcu_send_msg(&phy->dev->mt76, MCU_WM_UNI_CMD(BAND_CONFIG),
-- 
2.43.0

