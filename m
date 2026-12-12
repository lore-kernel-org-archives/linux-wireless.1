Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051344;
	b=QRRhxy93MaTtXEgkgcpxwJs0rVCou5ZSBqwWLjN90rQ7iqPnO+hpOXnTgLeuJKrhtSi6
	 jjScTDGFTdss3U8knHkkdlj0RhxXcg65B+R8jUEjWlbWspJF/16eAGutte53HxBpdLSLZ
	 HHCcyFunyMvVmMf26/l3qdELuli/czsEjX6Q+N8Er8VEP0tMJRcPYxVnzdwos79v1o1gV
	 VvCgUSpZ4dAGShEj2QZUex5IX0rhXIyJohU9cUwXGp/Oism25cE7mdilrFDFUXpAT8Lim
	 yEOc5VouE4Ouq+Quvr8bGASII0R149UYY4hbaoZQSIiaoS2WCriuVpIeLxEmuRS0QyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
	b=gratGK1ZA2gTijf///MxnSVzUqlnRFTYg2cWH2YuhAiw4DkznGeilcSMgZGH8Q23KMM8
	 8LwvOJCehOc8zvrp5RVtm8wLFgoSTmGNVYVNvfRd0sllwUWHlQWUIZhsAeAZ7GBAQpxUr
	 3PGS1e5EjlzAcmjSbqwZOSRpAFBglX6K0qAJ5snD/g8o8lgZmfBf+wX8rzvm50AGwU0tW
	 miy6bjmjorjbo8C+necio0BafgSERE+KvHI6T7Hv/MqKh5vMFyhlrQWgOYhXTGdLgaK97
	 lMvQe3oSFUshpi+GddW0RPa47H+Cx/lVSulVG6458YA130+CEXCvZ8mDu+rRjAlEBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nu54F3qh;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886DC606A335
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886DC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nu54F3qh
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04bea9a93so14370165ad.3
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051344; x=1797656144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=Nu54F3qhYNlnUgZRB1OR08UqNpSxwU9AB+yvWcU0HBtbbQhuVla8RerNgtbtZm3SPs
         noUSlXC9fkioBE/H7f9upSxsZg4iUOdPaI1m/qn18OflR97Sfeuk48drfHBLJ4t+Ph0V
         GuxJFWVxF720dF5HQJSdei+Z2uOUHtJy2OVIN67Ht52gLNlhr2XV7Wrq+5bRhEihlYCU
         eWs2Bwqgkt51EI6p3FLNcEiQZlOGMCkrS0s9d02ZiIPVc0EIOzaueb1aEYp4nPFuHnvf
         2l+FRMYgUs9IENU/o6ph1RBMu+03QjNxu68/eZEC/ns0n+AHmI9tgPOcTREBHShzOg26
         NPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051344; x=1797656144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=ByYbN//71+IkLmbYSAcN4sr81zWwMDs7dUBz0mxfoW76cmJYgDpVtZGuivPymI5dIo
         e/c05Kp0UgVULfx6uX7x6omFOrhyXAhyoYwpHQ6rfvTm3cBEMZVR1adHmTVQq7VoUvuR
         eqa9Igp8qYimIe7uWsCtJxCQY6Kfo+1hTP6FaI2nHWY59R/RZd4TJrHDis2GVvyjDPvX
         Bm19VFBhHy0lZglnJJ7LBgIc18cSLObSwZHb0zsIVBB+VRAIEeNjzSksmJsenzSeqcv0
         9nl6cI14BGE8rGItutwSa9Cxh8ydftGo1hNlksB34ThBf/ecro2fH2zWGfc2ZL20BwaT
         Dj2w==
X-Forwarded-Encrypted: i=1; AL+hErHlavNQ3DKqfxl0NxjLgD7xiicCy1TGOmoo6u179o0Pn4td8jU8IrNzbdRn5YuxCUeZwQ79/FlO9DqRgg2QQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAtoTuhkQ1N95yCKkhBh6oC/56oGnUH/tlI5PAK0NVKA1DJ/gS
	brnhhtLj53GbVx2kdWU9k7LR4S0Mmv2Z06ZHRnNOGFPNanHeW/erYaiK
X-Gm-Gg: AZFdTZf+IxrDgzeQHPTTS1yGyDMMnWj0IhyShhQk2SZ+8YrAaVov1vzeaBINkp3tTxD
	sIYdsB/D2pexswUa5uvOo5X+P6Y4jVShGF9pvrvPr+OkUpslazGDIiEv5cyPrtDqXrL5Da65Y29
	C7EFElhu4xrUXiDJN1gDLBbDHQMsJwj34i+7zRuIKrBif1n68L0wwGpJguZ7yCUVz+UjTYRk3ln
	HMw2Rqcpt0m8afpK4M/b4xIsbD23zB9h6Vf6fSlkBRXv5y6Hf5wC3JpluINHeAQOe+vkjcXN9WL
	+GI7PHV7WzF6iFUDubkysYper6+lIG0eGc4hiGejmBVlddBqAQA1vG/M//wqzuFL6TXBIntfbnL
	dgMt1oKRa5yYJwLKRDq3pGNKVkUuqNYwdhltkPBugrpYGGwa0A7mH7649df7wJS4qVg0FBwj/Yn
	co7L4lGLBRDu3ykHW1FjxuZfLGFCEgacgVmsRko/T8BqHNY0VzAT+fdElxQjHjsgi5MNy2RyBON
	U6BgSGABHMm3c9ixlBUK7TNILKTkdDqu22xh5CgMxumstKt5cnvggS2tup1XzTWV1UbxNbW2jgT
	z09vXM2b5N9eIC/Ei1JFPFHeHJlNY+Svp7vPEChQ8cT4HeFi+QOVAI/00G1FwyiPqIV03PFwjCT
	tuFPb00bVE0giHePKXRa/6204wWUaOhGt7DgL+Rbat6ekevzRF8EAdFjEPVBcS6+2G/EqyZCWJU
	QLbSSBLO4AZO0MIj7LxJDUiahJ/ZqGL01WN61i0SRRpZWicqJLXuFmbqKjKTo=
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr47894035ad.56.1797051343812;
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 06/10] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Fri, 11 Dec 2026 20:55:23 -0800
Message-ID: <20261212045527.1437149-7-rosenp@gmail.com>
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

mt76x2u_mac_stop() disables TX and RX and then waits for the RX page
counts to clear, reading 0x0430, 0x0a30 and 0x0a34 every 50 ms for up to
200 rounds. It checks every bit of 0x0a30 and 0x0a34, but the TX page
counts checked just above live there too (0x0a30 bits 7:0, 0x0a34 bits
31:24 and 15:8, as in the vendor driver). TX is already disabled at this
point, so TX pages still queued never drain, and the loop then always
runs to its limit: 10 seconds with the MAC stopped. A reporter's
MT7612U read 0x0a30 = 0x37 throughout, and stalled for about 14 seconds
after every off-channel scan, as the channel calibration that follows a
scan calls mt76x2u_mac_stop().

Leave the TX counts out of the RX check. Also poll every 1-2 ms instead
of every 50 ms: the loop still needs 11 clean reads before it gives up
waiting, which took at least 550 ms even when nothing was queued, and
the limit drops to well under a second if a count never clears.

On an MT7612U whose counts clear, mt76x2u_mac_stop() now takes 250-290
ms instead of 715 ms. That card never left TX pages behind, so the
masking was not tested against a stuck count.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
index d0cb511ac6a2..740af3a1a834 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
@@ -147,14 +147,16 @@ int mt76x2u_mac_stop(struct mt76x02_dev *dev)
 		mt76_clear(dev, MT_BBP(CORE, 4), BIT(0));
 	}
 
-	/* page count on RxQ */
+	/* page count on RxQ, without the TxQ counts checked above: TX is
+	 * disabled by now, so TX pages left in the queue never drain.
+	 */
 	for (i = 0; i < 200; i++) {
 		if (!(mt76_rr(dev, 0x0430) & 0x00ff0000) &&
-		    !(mt76_rr(dev, 0x0a30) & 0xffffffff) &&
-		    !(mt76_rr(dev, 0x0a34) & 0xffffffff) &&
+		    !(mt76_rr(dev, 0x0a30) & 0xffffff00) &&
+		    !(mt76_rr(dev, 0x0a34) & 0x00ff00ff) &&
 		    ++count > 10)
 			break;
-		msleep(50);
+		usleep_range(1000, 2000);
 	}
 
 	if (!mt76_poll(dev, MT_MAC_STATUS, MT_MAC_STATUS_RX, 0, 2000))
-- 
2.56.1

