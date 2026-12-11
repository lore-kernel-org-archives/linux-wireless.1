Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953805;
	b=kQ7BfYs+mILkMaTj5Prz9LDoBx4kPdBKvhlE7P5JXvpBvRCcdO+y07eKBlFvXsu+CJYl
	 2C4lHCNA39hf2AvVTPQoaEnhG1YLMHtA5tBtbuTqWH7uT1cj0xHEjSHt/GPgv96Dbugac
	 O86Jskb2J9oZgGoPW+GUD96pUyWP4ReH7t8OU7kABmTRKc35QdQTEHQCzgNUzHQFg2/fr
	 j7QDHh/VDxC9PRTPPsIOFMddoomCZsVh1LUSPFH5Wdwo95FyJyxwkl9gINX5dKQ+5EFgF
	 bQJZ1LTHPM02Uj81wbpXAL4lLulmsqRtYVi/kKcHTsYfGGq7D3bo4V0SCPMEFVE3n0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
	b=wBSP6efBgXNtI25+TwFvBc1jrJ6bI5EJsQindDICL18QSzx6lUydxHzm0YOU/d1vq0wn
	 nstPrVS+XNVMcXFyfz0uOYCu5U1bA93GBAVLHEotBoSQT4fOQcCdDYvVDADet1ALdLZoX
	 Id42/FM85o0sy9hObfb2538OOjsa3l6ck574nQPhose+LJHhXLIODfSx9+EFEDr1yseiM
	 7m1prt065T8/JJJkB8cd7gXh1GLaO1CX/HMNeDE1Fnf2XTKLTamqYzmAHnOZPQRsadntv
	 OrPdvsX3BZ5qA+6nSWP5cWme4+XI/jRN+ZFVXTgSJvyFclFcnSIKIcgH/Bx8ClZ1HDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZLwX6+A;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590A9606A325
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZLwX6+A
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so210324c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953805; x=1797558605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
        b=ZZLwX6+ArhSXSxGSY/CqoqYNiWxRaXGIp11cF8UxUvJX42ikAygVp1l9q0eEQhXwPx
         Lg1gLfC3RyaYWQdOJCzDz67ZpnpZB8lOWSTkjsNqbC7loeQofrZqlDczwOHvoHuFmSnK
         rsCMaZIm1menb5W0i5hVaXG4n7fvqZeEyr9LYd2Uszlapx6euFEu/t7V79hFeWwbGTkD
         EAFMUMadhbQfkEz9qtmm8nnFgtMfOLvzY94VUQDmn9dwe1KcTEUBRkalYe9fTIayt7T8
         qGmmNGalRg/5mu/0+uPs82kON+QRNM0H59lrXxdQrvjVw/zgFOn+UHJ97BAL/AzPGgXB
         dDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953805; x=1797558605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clSmTHyQ6aHCbsxqOOGCLDyzVJ25nhHDCkeiHkcanUo=;
        b=U2ARaEdi42obIcUvRmDbvBVzm8axE9TxVUL8RAQkDxire36B+WaM69U1qnMkJGKDiQ
         MmmhpqQx8YnsP+7vXwIyYCuNK/+9TQfvLY9Rk6oiOa5fr6KAhwJdGlZ8aq+UtIFHyAYI
         r9wLzNmDBHmwqpZzrUSuJnw8b7er3rAT6lX+r/YubyMzyav3RLj6HmABaWseYwpU2f9c
         vVputob5b11JDKRkQ/0C4AfOVYFrzSPbyN6j+8po+O0FdyfPzPy58vc49urCBRE8dhfk
         mN8Oh9hADWR4p5xRLweR1orvHPIzJXipSJLOSR9+6mi+M2DhZr3pa7V33fG0ung19xfN
         5Bmw==
X-Forwarded-Encrypted: i=1; AL+hErHkZ0fTshFceKVHO/HQ0yMlu/BTED9rKoqBwmF6Ud+S8K4ArS4n/I+8A23UwH8K0J7J7SQvFvtFqbOkXQ3c7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8OOr6IB1TD3vufXSHwtqKU2yFR8mMqdaAGmyvszqrAm9EDskcX
	8YwzrZn7aF/kLilvZIlYNOs+JTOsOxDFYXBY8uBwBNYEc//qrUnC4T4e
X-Gm-Gg: AZFdTZfpoDVfzoKmHIMqAeLGHrwoo4hOsPWn1ZbMRQULuioka/6zEVbtcafiUsLyqK7
	Anu9lq7LVv13lTA2YBLxKPWHj/DjtJ4E9f07jsPi6FmHy7fHR9METUqN4Vf/lbqxKfRgtVfgbSV
	o05mVWy3xnVfTd5hz4toLcVo1YnRVMXnyW2a5gBgD3CkQGGc4G5hBYEyKD7BIeAXonkLh3Ny95p
	iQdrjBmhjbhY7MNoZclKr2+aSzxuccvXRT4XWGG++CRCXvYTlMd8pGBxoquB4A6fjZKmdN0ooPw
	GxIEGEZyxvxvk6D4eONLtuD4kwar5xC2UtpkhpBXOpl6pTUGlQW2hW27EEh/DxBfpCyJLofUNUi
	Un611Unmbdf9fp8PnyiZ2e4jngvgeU+kPDvrPqrgJrTOVhyFxIXVSoh8FkmOE0wtJWEhKI41UZn
	4eCqlQC/H5o13h9duO8vF74eSN+y92//+QhUhrWb356gdQc+4RE4Md60gEPx9eKW2UtUJ035Oy9
	XWoqEqA8YFNegD9CkNhHIqKrY6xUmrer7mGdljpsvqhW3HuSEzj9I6FJWMegHzyp7iXhyE4aD8o
	Y+pdCf1ubskSsK2jALgZ1rlSaTiFctxHpck6
X-Received: by 2002:a05:701b:4306:10b0:1b3:b833:6565 with SMTP id a92af1059eb24-1b614e33126mr1051969c88.20.1796953804556;
        Thu, 10 Dec 2026 17:50:04 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm364498c88.14.2026.12.10.17.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:04 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: mt7996: cancel init_work in mt7996_unregister_device()
Date: Thu, 10 Dec 2026 17:49:58 -0800
Message-ID: <20261211014958.2958969-1-yyh94306@gmail.com>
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

mt7996_register_device() queues dev->init_work on mac80211's workqueue
and cancels it on its own error unwind path, but
mt7996_unregister_device() omits cancel_work_sync(&dev->init_work). A
still-running cold-init worker can therefore overlap PHY, thermal, and
hardware teardown when the device is removed shortly after probe.

Cancel dev->init_work synchronously in mt7996_unregister_device().

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 9632ceb..3f4ac5e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1874,6 +1874,7 @@ void mt7996_unregister_device(struct mt7996_dev *dev)
 	cancel_work_sync(&dev->dump_work);
 	cancel_work_sync(&dev->wed_rro.work);
 	cancel_work_sync(&dev->reset_work);
+	cancel_work_sync(&dev->init_work);
 	cancel_work_sync(&dev->rc_work);
 	mt7996_unregister_phy(mt7996_phy3(dev));
 	mt7996_unregister_phy(mt7996_phy2(dev));
-- 
2.43.0

