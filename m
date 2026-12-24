Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137822;
	b=h7MLAn1fLFk58Q73QwZSxFMeAYiyivIyMoIQ23onRBzZP3z+ip4WfIgsR/aUAdl2jR49
	 SQ0rMW3k897VXl7oPaWu2+bw1VKr6s/Xg5obncDddRRNw6sZ3/K5ACk40FFz339G/ByEE
	 9YFizvJCTfpHe2QQD0S/1/E/LvM4CkPD6Jv8o8Cc956iQGMHGa0kXML/TN55FT1PoDm6p
	 MjWqgW2JVmXPTst6l2A5ILDtu7K2biu7owgI1QmPL3iAuHoisv1lG5zR+z4ckoCWlyuLh
	 sSzHorlpr0DsMjxaELEpeHIqOO+GRozfI5N/aXPG7GHzZ0XHW3DhmESvCuCC2ssjlkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
	b=gGvfyRCSB+6uyZ81+EupXorWXlNfCCPO5FoyT7oKYLw/vw3HIeTrvwqB/+/7XrOhsTyO
	 1RCwzSGUABkm/hO/s2rTq6+NSCC1BgJ9CZP/wLhGnVjMynglwLZUFvkXY77DFIvLH5SZV
	 q7Jys3KCvoY2ytpqllI0cNrT2xYOca6NgGSTlfw84ApYvorPS88dpZjnU3ETcOOtBTVzZ
	 2PwRW0qCIfUf6dvuTjsUEBPti7AxxjnwSveNhGobr1v5iw+MkORPfRx5OOOSuz8R9lqih
	 q3hX5RAZJ8nG4vf+5lV/gI4iwXES7rdBeFHV4HZ1cN5SPjJjsX+Fb6NLps82LKWMb5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEKvC66;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06465606A337
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06465606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEKvC66
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8668acf2465so311180a34.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137820; x=1798742620; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
        b=ilEKvC66bRSrI6hIhA9ADLtFY4SgMbx1QmgKPEUd3gofIVWag3wxgUV/K/bKBfu91+
         6yYWDsoqs+tZ14tuz8jYtxzcQ/I8NGAy1Nt0I8cCFYrCnVRuYj+/a0C6LwVgfyOqtIsC
         TzEZHm6k5PEPuCTTGNT2hIP1Q33KU4nc8sLCc/c71wLGusfG5OXNYZUfQNN5NqAGR5ab
         cTJVLaW0CmQFS3g6e95Q53DeYByWS+uMskFKOIbioBZj0DK/3y+XmLuM2qGoElrKDPmo
         YsOqW3N0pRmAw0X+p/1xKk67s7n8wPRlQL33sgJ4E37rO5Ar3719UqnO5MlHLDcY64Qm
         YmPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137820; x=1798742620;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
        b=gs7IH5EPaAZgj4LCeMskjnxAJOXEzh9zk2VDQ/uFSFZHLIcx+ceDqMu5216J+Z4Oqp
         +bru7ar/X9k6uR+tTz1zRbZF13Lm5eGxBtACb+vk76M4hcSOSalBOd9hFlF8jmg8RKM5
         E5XY07309X+jOXXCydCibBjsjUUcvsFwUpBwbRz1fJZjjXgLQOuorWUEv6o0wUMrXAZS
         3dRYPLOmCS+DQPb30M2biCtjaZjaA2JhhWRDgxyul7fABxl0og49S0DDB7PTtLjUvwTH
         lVclHFeb7XddH5dHP/qQYxjfXAbdh5f/JE5Xiz1Ofx1FXJV7g/mvOdFxx8M2Hzta3d3f
         fhzw==
X-Gm-Message-State: AB4q+uHCjm2RZPyu1vWoj7yfMWL+kt5My1w8OqdZkT3SwXdbVIKLDyLf
	7IEc/FAEOCn/snVoPZCnCEj6WjR1LlfK2Ems+y4JZFO3tBwNOvln80eV
X-Gm-Gg: AZFdTZe3FUudIDKL9Rv4f88yu4Ig4rSW4HYNiHKP7GrdeMamrIyKakBTellZwn4iu5l
	wdqaVhKJRsKlBQDVoG+V2USgcmu6lcZMCzym0B8n7liFeZShTKi4+ppTs43NIF+0gb4d8HTeTF6
	1FSaZZOzdid+cUEZr5H6pRKNQcTklFckBHeVXtQEtqJg0UNIwgqr+1+HDN6mGecIQlTA5A2YkXl
	pUYEwrs9NyZrpPrpjx/Bs+2t1l8LFYmSyVggqE6D9+urEvyXpIpclVZgjJ9hBqhF3wLD4MukQB8
	bzsFzst5f6TsTv4gIpHkNmt/ItE5309cSkRTIw9IDO0OPpdnhsyE+mcpjTvuYLoAmFvAB1J3/D2
	OkVVh9dcBErWAYVwkkKzGyjKpTZhQTBdK746uw92ss5QIg0HMw6NGxf9uUC3rz9THJKuNjby3Qz
	n9w7s0wY2/nqAOU7etCoUH2NdqZNN58q+rw3XoybmxQ/sNPJDCt1JzkBoJz+BSpOqJexUKuNnJV
	0wZxihdrnJAMS0G4IFAhgTg+kSEprwEasNBKJGOZllCwjSG756KfJycm0+5Ozi6AshQqTkiRKzi
	jQzLThvbnuytWCZqyAUDE/C5Oyp6SuvwoNEFMndN4WtCkYkvbh+yPxnI
X-Received: by 2002:a05:6830:6782:b0:866:c784:27f7 with SMTP id 46e09a7af769-866c78486b3mr330080a34.7.1798137820032;
        Thu, 24 Dec 2026 10:43:40 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:38 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:33 -0600
Subject: [PATCH v2 1/4] wifi: mt76: sdio: initialize the wait queue for all
 SDIO drivers
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-1-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1754;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=9v2pGhJ7+C64meKKn8t5l0vi0wGCSXHI+UsEWHRZFvY=;
 b=i2j/yl9C2RzsnIo9316WCYaz5tI32IqpZS2nzikH5uzQcbhpwtOycnw2fJW3FakSDvgGIvJ1A
 gA3jeJXyVTAA0mEQ4i5X4TXoi0P/wtM1aK5aW7FGVED4134enI8Tk1c
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt76s_txrx_worker() wakes up sdio->wait while the chip is suspended, but
only mt7921 initializes that wait queue, so a WoWLAN suspend crashes
mt7663s in __wake_up(). Initialize it in mt76s_init() instead.

Fixes: ca74b9b907f9 ("mt76: mt7921s: add reset support")
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 --
 drivers/net/wireless/mediatek/mt76/sdio.c        | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index 2a33c8f2a156..0c3d2f13df7f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -219,8 +219,6 @@ int mt7921_register_device(struct mt792x_dev *dev)
 	mutex_init(&dev->pm.mutex);
 	init_waitqueue_head(&dev->pm.wait);
 	init_waitqueue_head(&dev->wait);
-	if (mt76_is_sdio(&dev->mt76))
-		init_waitqueue_head(&dev->mt76.sdio.wait);
 	spin_lock_init(&dev->pm.txq_lock);
 	INIT_DELAYED_WORK(&dev->mphy.mac_work, mt792x_mac_work);
 	INIT_DELAYED_WORK(&dev->phy.scan_work, mt7921_scan_work);
diff --git a/drivers/net/wireless/mediatek/mt76/sdio.c b/drivers/net/wireless/mediatek/mt76/sdio.c
index 3aab588eb87f..e37f1531ced0 100644
--- a/drivers/net/wireless/mediatek/mt76/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/sdio.c
@@ -656,6 +656,8 @@ int mt76s_init(struct mt76_dev *dev, struct sdio_func *func,
 	u32 host_max_cap;
 	int err;
 
+	init_waitqueue_head(&sdio->wait);
+
 	err = mt76_worker_setup(dev->hw, &sdio->status_worker,
 				mt76s_status_worker, "sdio-status");
 	if (err)

-- 
2.56.1

