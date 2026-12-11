Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953832;
	b=ulkbCrZ86MOIimevftGgTbavg73VYzilyAY7O8QfpNboW8gyD8CJvYu+6B2CqFg7jeKx
	 kghrs06KDtL+03rr3zAixWEqiY2YqKgc+6H6JBRwpo90Ll/DY1is4qLeyT1CXoUxKUiee
	 kOp9TrOsBxupMRO5OqkjoPnCGPNfcpx4Bxw/mJB4k5kHDrihIuLI0dq+bDESwCdzHlfo4
	 8bNNA7qoNBQeJuNf7PxlD185DJ7/d3mtqp07SHc2xq0KnpH52gmPZwQpekl3Ot4eM0SFE
	 1XmsIo6jEc5mqMZp4zg7yef0G8OFZ1r2nJ53u0IxMJ9JrwwcHQnX1v1vTWjRemLbjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PmIEjQaOSu9nf3hGKIEXnvXrv7C3CfqQZ7CBe9WhBbo=;
	b=uuUIubRI/bdMTcZe1uSnhYkrRXw7DUdOhbL8m4gxx/AQaKMbICnRv3kkLo+YZT/aKtAX
	 xeaVVwKHVh80fMElhXaA2yypvMtBJRKBZHe4YHwTXL8stCip32DoTrQmKRKkoQ3IlbGJf
	 EOSasHaVbJyACMqQI1vwoQ8031zvqOQFYmyYcL1yC5B2d2tl3w3rlsWdblSIv/cas5e1h
	 hU9oqc9+jgN29Xp91AWwcfvs6zOPqrBcGcpTqIFCSJxVGDIHBfIivfHtm0AeV9cmR6uIg
	 mnl7+I4MMvfgrWZWDEbHSIix/rfVqk+i3gM1LHlDtk/wPOG45AA6jrcIlm1LG1flNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iONft55p;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDC4606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iONft55p
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso720424eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953831; x=1797558631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PmIEjQaOSu9nf3hGKIEXnvXrv7C3CfqQZ7CBe9WhBbo=;
        b=iONft55pL4s50D4T7pn4in33vsZvdb2YgMr/giT1r+AxlQzN9Wx+KjNEwLBnXaB/VJ
         BzyvyAd244RALj/BnITSiVo5zjIu3Bj1IYOavziQYALx/WIZjJLBh3TYSfo1xqjoHq8/
         /v6XLWQHZW/92IcEBFaGlYcZYZHz7/9zLCyA27NEpNnXzBkSgRv2Plrliq+lJF4wSGii
         scc76kYg27Ko/R6L+l5GOutTwszZ/rePm+XTe8fBFHn3yelSsPwBUhtRO7PasykuBJML
         ODy9nwHKODiHgKkgOCRo+rraBui6+JujqffghrAKzcgPG7bKSX/tGal+jj3w1BWw1XeW
         OFwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953831; x=1797558631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PmIEjQaOSu9nf3hGKIEXnvXrv7C3CfqQZ7CBe9WhBbo=;
        b=bffQOTYkaXVdjn97mld/rJ9Cssd3jk5ahdT0W3PubV3EHgCDVZDnq9JeMWAA2U/0FY
         bNJ17nnM0pJRWGwWK8i6r720ENrxY1rbNd76X79aI2AQoDsV30Mg2kyewvBNfiY2iuEK
         ufNfTYZ7SOxugpubZJkF/G0Zv6HzLA320fcBUXNuEKJx8cmD5amAfcOzpPVSex+my9bH
         l/ClJtndx7k0GpziX3jdLubmP8RxPEulqyWoVDilwMkEqVBfheCqIBVasxD8WpF+Km73
         XW7Or2oHfGQK4w/Goxl1jTSsUnS7hU9NuAK8XM51GbC5SuaMdqv9cYvJLcT6Vu37WGmq
         6Udg==
X-Forwarded-Encrypted: i=1; AL+hErG3wxv1nrglcfzb40pRGOS8nlvyzEaQAtdBkuc5vpnvtzNor5ssPHG5Pqnf1wxIFKNo1N3WwIhxlREUAsQTFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFk8hbCLLbezUP1MJIlqRncPx0FCEvPRZ9sJskB5cqspNaVIi/r
	aZVEuje6Ule1DCdY7yOOAMT9QL6F1O/VC4QGwEIQBU9IbNsR6mSJLoHp
X-Gm-Gg: AZFdTZfVNHupcEwfcy3gw7KCq27Dg4e617DKSJ2TkALuqXbuyZLADx3aZLMhMyjmk0w
	gwEh0au4kjU3mfKMc+Zf2eWMM1Ki0scjiCa7vQi68jc3LZArBjWPMByEbpkldkwOKdZV3FHScHC
	6MxNxzp9BWrSd9Lj1kaCiC6R8fMO0vw+ZXufvqtghHKWEgUIp6gIsbcfsneqUsKF6ozZeWPn+ER
	74GQ7xliRKTE4PgQZVG4bB6PoLKqUsHa/pr51C+vYg7yRPF7stF83KZqkVrYZqDJQSSBguzQgQi
	aLO0tJnAwDLrC0ED8oG4lpD0BloEdts8m8xmcHljlX5SDRh5xEaDr9MJI61OCv1wXqNVIAQGP+6
	BRwehO9sgHBG5fW9drvL7QTrJ2Apq7myLAUDv7+himVFrwhRY4tcbSxBB9o0PbIWSMi9NPZvC3F
	GBLRAhrLk9dveDXmxBknW8dQTy4olCJY22jQsLxyngIL485VvyEuUQZwaI1k7CeSaY8BDh68yfI
	iQO8PxhaoGwTCFrGeQ12h50ycqjOh0DBK4zLsaD2tJvMjSWtneTAJg2RSZZdvm54eTUOZAFLbXE
	3HFFLE8s5oOKZIX/b5jjcQUM16npcSyw17IE
X-Received: by 2002:a05:7301:e2b:b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389e362392emr999910eec.6.1796953830831;
        Thu, 10 Dec 2026 17:50:30 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm668411eec.3.2026.12.10.17.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:30 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: mt7996: skip NPU TXD allocation when NPU offload is inactive
Date: Thu, 10 Dec 2026 17:50:26 -0800
Message-ID: <20261211015026.2959805-1-yyh94306@gmail.com>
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

mt7996_npu_hw_init() allocated six coherent DMA TXD buffers before
checking whether NPU offload is active, wasting coherent memory on
systems without an active Airoha NPU.

Return 0 immediately when mt76_npu_device_active() is false.

Fixes: c2efd5fe1546 ("wifi: mt76: mt7996: Store DMA mapped buffer addresses in mt7996_npu_hw_init()")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/npu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
index 3fb9f39..9703347 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
@@ -560,6 +560,9 @@ int mt7996_npu_hw_init(struct mt7996_dev *dev)
 {
 	int i, err;
 
+	if (!mt76_npu_device_active(&dev->mt76))
+		return 0;
+
 	BUILD_BUG_ON(ARRAY_SIZE(dev->npu_txd_addr) % 3);
 
 	for (i = 0; i < ARRAY_SIZE(dev->npu_txd_addr); i += 3) {
-- 
2.43.0

