Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953870;
	b=oLlQIXO1gEBoYD/Vg77Axk1glKK4qYyBCe81unQR/zcFM8oIU+oSjf1hfjJVlrZd8WV0
	 WYOjDyUsPNEm0tjUy1q+KNY7UsRvJ3G/NVWC2RnZ+2vUhtnAMBc38Vco2QXF1NmMfgILe
	 yQ9NIjQk9LG+xF3QkkW6QTeAgy3RZDTRgMzmFTjKAhMo46ksxuT2Op+0xwYR/JtDvDsMm
	 R3y0DAInc3z/g6J0sgAaAqH45akQfifr0ma9ylM0IGh4LzL189+DohvkAJ1x3rA5xJV73
	 wbHj6m6Rv65AJB80kYNzHBPOBDZKZxUZ7KE14CWdCc8n8YzpvcihI7I/kMcGKdyOfvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EKSVkRxjFzV+QdADalSPdnrbxxC7IbRevR+UCFk3D88=;
	b=ECwYRUUnofheOEj2Dt0os+cNCbT/X83A+EN1wQlRooA3sSPhbZ3opdgv7sgJF5P0jq91
	 q0p+BH4j2+rxAw5ImXx431lcQGH+b8+dzfkK0RUuGRHlO0J0r+wGBj31ZufBijyZW9VwT
	 bRKTD39WgfO1nIBwlMr6c5n2M1jDmg0Wne+aN6I7S0b3xN6A1uJ4SgErhDT+stwSjkthv
	 eSqsi7nCoPYyE2OArB57KFi3vvt0PQC/xZagbztrYCuDVAgmtxeE1JbamjJIMNUA3fgrS
	 wfzNHgJ4aHiR/PzoB6wMEHhq47G2WU9gEr1YthubOtNiYpYwyemKrP3Xg8qSyg4RDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp6Y5Tf1;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D02606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp6Y5Tf1
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so551055eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953869; x=1797558669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKSVkRxjFzV+QdADalSPdnrbxxC7IbRevR+UCFk3D88=;
        b=Kp6Y5Tf1dvvuJAbqoK76KpXhUQSavAMI8zM/HsOr0W4vv5Y3EnwRSeF/bBTHIgLNUE
         OZl5fY1+5St/g93kmFxA5CvlQMLpvrYmZmccD1zfrncFjkS2oNZWZ6F2ggTk2nbWfr+e
         blOw/bW2b1i3UaEuRcEZszVy38Aj/7n/TySvk2rJzkwKY6rMkyumDxb3jDLH7GGPqyLJ
         KNWD52eMDDDSRJ89eJZEW/lbCMA3yzwfvaVlK3NydDAZ9Z4535DqOtv0c0ddwWthx78g
         zx4tqcBF1KeaQSPXqP07CEotocI+JQDMk95N5qCKPWIdd7R1vlwvZQZbzO43KOdceiKR
         eb1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953869; x=1797558669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EKSVkRxjFzV+QdADalSPdnrbxxC7IbRevR+UCFk3D88=;
        b=BMEGcSbW97DlfOM+hE3y4cB4c5dR3zUeM8XkUsE1ETSfbuWTwkeC9+gJPuaioVRY5g
         l4FBVH6kxn46csjNzkcis2mR66ZG2gBHYquFQrlJtyQ1UIHi91Ruql4QLsBwhDymOO4r
         foaD+KA/nCxiDE5i9I9PEuzGckCHkMPKMG2dMGj/yFYuATWqfnh/HOzsU2zV7j+Tj4Ej
         TdMC+Ss9ZUrUzNyU3NlpgtY9sf/WoiBGi2iJw/2x6/h8285kvOhKOLiYRcGCyjvonipd
         R1cXVFMuxVGBYh4y343YCndEPBzhvB2EF2wYeKCPWTXnFbUzEvZT/1LRL5ptN0CbMx/P
         wdsg==
X-Forwarded-Encrypted: i=1; AL+hErHRLE3av9JXj0cQA68MuwcQHHc9tPcQYGQqfXUM6fijfJ2ZciJ1I2tmwKxCNxaQ1M3uxb9ItbHmAxcw8a0s9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHy3kkltJr/U2kdT97QnBRxnzxRRBZZnOQEpGS9FrNqmHzarvLH
	OYpiHlkYHZFOii5xwGUTmxdzNqjtgfYq3WP08FITW+0AcZFgGCppnUJX
X-Gm-Gg: AZFdTZfvSH4zf0kM2cY6P4qtWcPlH/RdNJ4cC0cM29yGeQMokzVH7eNy5bXMT8AbVTL
	1B3Z8WfosVVA6cSUlVZTQ2DO2nNuCJy2Dk4gmgGA+OMW7E0KGfGMGEPmDOM0WpX67F+9+i/dST6
	Ti8UNnMFSIB1Kk33gS64E6bagBPOihUhiy2b1zaWf1Axfld766DUgHiU/ZkiQ4udCv5BpioSdUD
	KrInMkWJg7fOnCxKeZq0zPpEoAXmerkEQpLeQLlj3VfDfk9E0RYTkyvaetjBWxaVuVN2o/NjN+e
	Dyz6swf1oSgv5KwwooPDLeJYWZBoMYkPzkXLeIqCTigKUKYzYSoxJuJiP0ryPXQb5hq+s67JTzt
	Z4UtADwyGLL+43OnfwGJkk7a6vM60jLnjGpx7s+HlKIO6M51Ec7gl7+512P748UtqNYCIG11j1M
	VpjSty8Xt5gXDMMVw9lyumAPphtyuFjdXGJaoA4A8bks8ZzYiqe0XrQRBIXLQ3e9gQ3a2CZjQwD
	xrwbi/+OZwTwHR6bdzb5EyNou4kcQv9B4mYzy654LZuuhCR2OAPdaWFe8rchuUSVs590ivAc4F8
	rV0tW1636DYtVfzA6KC5PXDIFlqX+sO7MZ27
X-Received: by 2002:a05:7300:7254:b0:387:235e:da0a with SMTP id 5a478bee46e88-389e3683f3cmr1165406eec.22.1796953868644;
        Thu, 10 Dec 2026 17:51:08 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:08 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 1/3] wifi: mt76: mt7996: scope RTS threshold updates by radio_idx
Date: Thu, 10 Dec 2026 17:50:59 -0800
Message-ID: <20261211015101.2961031-2-yyh94306@gmail.com>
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

mt7996_set_rts_threshold() ignored its radio_idx parameter and updated
every radio on the wiphy even when userspace requested a single radio.

Apply the RTS threshold only to the selected radio when radio_idx >= 0,
leaving the radio_idx == -1 broadcast path unchanged.

Fixes: b74947b4f6ff ("wifi: cfg80211/mac80211: Add support to get radio index")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...s/net/wireless/mediatek/mt76/mt7996/main.c | 3 +++
 1 file changed, 3 insertions(+)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 3ab9b537..f45d8bb9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -2280,6 +2280,9 @@ static int mt7996_set_rts_threshold(struct ieee80211_hw *hw, int radio_idx,
 	for (i = 0; i < hw->wiphy->n_radio; i++) {
 		struct mt7996_phy *phy = dev->radio_phy[i];
 
+		if (radio_idx >= 0 && i != radio_idx)
+			continue;
+
 		ret = mt7996_mcu_set_rts_thresh(phy, val);
 		if (ret)
 			break;
-- 
2.43.0

