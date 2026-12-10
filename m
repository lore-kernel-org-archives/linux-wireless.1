Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919144;
	b=HSagiN6Dmt1vhgrHgeOEyc6MDmLA7r17vZj+vhaQZ6AXg/fNy+VIG1NCeQeYRgd6frF+
	 a+Mrzok5kpnu6MyBKQjhBVZPSNfz/nYDScI58YTu0bZy49QWWjE6KkO7/ZtH5z1/Ri1+8
	 naHGHxsmwPtZyRjsUe1ZBy0l1vhJ0dHnk1USG9A1nMdMyTwQ4BzvC+hp7s1+MJmRShgnb
	 7qGHZ4oT+25LnWNG7MDIFeRK4J94MFQGFVljAh3xe2/z4KYpLbvKKJ5LNeyqHpMl9ui45
	 LQspZCAhsbXdiNCZwxDTBf5NCNPxfAlETRpyeZO5wpORsaiuxNSKrdMPxW2Y+RSk7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TOkA/hkQ2n4Qmc1/PKtovC0b7a8WqA055QrSJwuCf2k=;
	b=dejHf1AXOxbf9dUKOglCmwDwkhw9vTKHPYLj+3Z03392oMp3mWN/7fgbnlohf6s+3Lgo
	 AuwwACKk0pqwcv7wZgX78+RR2A7ukFhV7nPEwTLw8D0Z9O4BSWfHw+2oqCw742h4HgT6o
	 e7uScDecJZxu7mcJ5fhqrMppjhKoNtdElAXVcBqt4mSYVbUSWqJsnjXlEwa6fD8ivqsjx
	 AEXkj8NIxqapskKsEKm8H7OEmyFpyutFdqdAE17XrYQKb8J6jNy1zaJfXBERafOzw9xz+
	 Wq+9wrwvI7KBdlsDrL+AxFqXc0kPkaahS2lvCBPKLsNkiVMYWosipp4xKO4cmEV/4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ0tyu0u;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B97606A32F
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B97606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ0tyu0u
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14781545e9.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919142; x=1797523942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TOkA/hkQ2n4Qmc1/PKtovC0b7a8WqA055QrSJwuCf2k=;
        b=gJ0tyu0uSG65ETZZ43e1f22ojSqFLudsMYD3j7T/4pB1YT2nokIK8oSDp3RIeSNA4z
         pIoxS569BPa3X4yQRmyv/1i3ZVBbuZgw1u1FOaga2Sr98VLHByGwRGb97LyuwoqDeVyW
         mn5gHydGv2lMHwwZlOP40NNSYfdKCy0apsGTbc0I4ybbQlF94S0AF3xOi3btE7EQFNnZ
         xsDlDORyaAVUJctvK3a6WmLiWxDTs34ZSx8RJttW/7LCDfhUgSmdxdpnpndckzoIWxxR
         4+/UoIpXdm8n1HgeN/+1EsI+jqnT7NLvnR00UacfmekyfyuJHBR/YsRdx2NY4d+0OUv6
         plkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919142; x=1797523942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TOkA/hkQ2n4Qmc1/PKtovC0b7a8WqA055QrSJwuCf2k=;
        b=tzRAQpLZrrFtut3LsEy+T2CtiNF72biGZfacEUsnD3g1OXFiNpVxxM5Cd9mUy6n6Bk
         JvCFqH74rS/38p8CpMqOsJeRhkAQAkGyfX0tUkRDN/Ww4hMqEmtwOK3PDyU561U9c3zg
         EXYOQmO/cVE9mbD9T+LyQRGKECJQbb6wBK3vVxFXI13ySfotXsFOc4bbKthGuO22dMEv
         VQZVejeT77fXbrtJtR2zJ+Cih8YW2+8qg4jH2ePYphR3/0NyilhnrgQq73JBZwT+hVWi
         hpjgKrX+ytFzK3WQyBhlm4IRCPlXnocRU1HGqsUJtRnRwzrk5uAtGVjuD1QaqKPQ1SIZ
         gRMA==
X-Forwarded-Encrypted: i=1; AL+hErGdANXWA0AOmE0BgkMAdLa2MHDf/qaKfFVbC/6z5fGu8DwbTn+yxX4TbuIXFI2R4OVeFXdmsV9PW2UrNcXauA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ykCZbLV0/Qk60o3wlrWCYZQf3sgrt4gmQa0C7PfMO4byad4P1
	OgUNg5p6pK+P+gFx90ZXvPcPZs/9zDSq9yqd6+LqGToulSjOd8Li+HFq
X-Gm-Gg: AZFdTZcJs+nQcsuH9pROvG5QEc3VjIdk/tfYJyZIzmO+X81t7irFvcwmcHKXWCkX22U
	h2a8I74DCJNGQzTVaqt1n+twqM4hQkpVQK3TQ+OY3Qzw65b+I8rzv6+Pc2KxsZwxXq7OJkHIcCz
	hRKxD/FB1ajZ0CrMSmERDBr6XHPc7aLkHmR0rdiEZEn1JcZtPqWAbOyiwl6HSbjgAkTb2uPYQzt
	7+REGMjuXThvtssA/4kmd2KCAgd064CkUcawMFNdxtrNICpCnYcNLMuqeB+iQuIyCiRcUrFkVQV
	o5dC8xy2QIVtIRoVMF4gAhRp/MPAcXyoYTFJTtvjmMrzBSOQIMBFPJS0aYidAWUx36jhSguBe5W
	YKSQ8Fwl/96yKZwS22mrsd44/dMsvSVlC/BG0MHDWLc27gavBDJcyLE+VJGUjudrgfEdO6i5WFB
	KuzvF1G9SSQw/LE4Jn5oqwTP91BO6fwzkAzCi/T8zb1nj1yp4bXJ8gqtwdWyP6L4giQ7ai5eLCA
	mVRk5RWACklKBzzWyLQhiB0oJxhTC0Mw9SI2I9u/yaonb3Us72GyO3wMT2+ncTSC/jNiGpdFiKQ
	QN7Q7bHTdqzhdtafVF+nLtWIa4/2JxIDrWw=
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr121596355e9.30.1796919142180;
        Thu, 10 Dec 2026 08:12:22 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v5 6/9] wifi: rtl8xxxu: warn about an invalid 8188e TX report only in station mode
Date: Thu, 10 Dec 2026 17:12:11 +0100
Message-ID: <20261210161214.3325378-7-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210161214.3325378-1-mehmet.fide@gmail.com>
References: <20261210161214.3325378-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

In AP mode mac id 0 is the broadcast and multicast mac id, and a TX
report has no valid item for it whenever no such frame was sent in the
report period. rtl8188e_handle_ra_tx_report2() then warns about it
about once a second.

Warn about the invalid item 0 only in station mode, where mac id 0 is
the AP.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v5: new

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index d18f29301f22..bea516e49211 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1740,11 +1740,14 @@ void rtl8188e_handle_ra_tx_report2(struct rtl8xxxu_priv *priv, struct sk_buff *s
 		.macid_valid = ((u64)_rx_desc[5] << 32) | _rx_desc[4],
 		.min_rpt_time = 0x927c,
 	};
+	bool sta_mode;
 
 	dev_dbg(dev, "%s: len: %d items: %d\n", __func__, tx_rpt_len,
 		tx_rpt.items);
 
-	if (tx_rpt.items && !(tx_rpt.macid_valid & BIT(0)))
+	sta_mode = !priv->vifs[0] ||
+		   priv->vifs[0]->type == NL80211_IFTYPE_STATION;
+	if (sta_mode && tx_rpt.items && !(tx_rpt.macid_valid & BIT(0)))
 		dev_warn(dev, "%s: TX report item 0 not valid\n", __func__);
 
 	ieee80211_iterate_stations_atomic(priv->hw,
-- 
2.56.0

