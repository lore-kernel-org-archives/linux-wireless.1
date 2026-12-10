Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861809;
	b=iZ1C/F75kT2wJxNrbASs+xaggIGEaFK7Hxa69c35/Z/GFxydNDjgUeNEdFXIU4Z5LPVh
	 5z161GqTw3MBq79CLzTegt+yx0LBvgijur/+PttQKOTNZ646BsrGirzDhbdxIjOAq7XGi
	 /XJ1qBICyklFzls+NsPweJ+5JDc0M1N/pdPVNkObn7eLstZrEH8qY5DRIkJG/ZeDGbAYY
	 TKsF/qq9LSdTPxS0uGhON6ysMzuSGFdevsr9pjQp4kt300jXN23md7pFdUMlXjivUfQjR
	 tAkfmmXR2JdbecQLAlnjk4AVVf2laIdQoeJnPPKTiBm/+uSkdIRIrhXRNSCOEk8qUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
	b=sgTQzv1tIDaDUVqY4sQJ+zy96sYSUnYp0hsFoaxShvNlV4f6UzXCDqka/9fmPOWbQQgg
	 99k322ZLjc+Ex/PnhVHi8chveVfzQmMd+Gn3szM3L1UFQU6QV7CpSpksje4x6x2u4Dy9C
	 RqiGQbdYkiwIvnlRvu7flJbX37QwFA9Tg9/CP9V5x9ow7Jo+n/CmD4Kvb24f1Q920tqgg
	 F7D2QT1y5cnuNyq07/kNWqD0JeHtMsUmiCyCAfmwQPBOtBOcM/in0ERNvghfn1HAX73m+
	 1xbFnFgzeXkSAXdCO6/YXT3NwXelz3q9h6F4of/AFUObi8qF77l/toYSEE06qk7Ew+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCYm6pqq;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9C8606A6AB
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9C8606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCYm6pqq
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so2947015c88.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861808; x=1797466608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=iCYm6pqqL7y5lTlne9gXuRVqxY4KnZR1NI9oGiSVyIZ9Jm+pA0u5hquMN0pD/K8zLH
         +gtwojVllx78wRAVxAwCmKP1m3EgvdhuP4TD45ZDwsnqbheIMTBKD6bkXZl1Z2JsQuBD
         p23WQb4x/GVyjpQJfQqjyc73DHilEBITNVW3lbKyMtYf71XJaOVyIXc5dNHFrBgUbs5m
         5kH3YvSbn99eVVgKP0jdb0TQ6BrUk51DU90neCOt0EuAwdAFoHNY00WXSB9w5Z6D4F75
         DmJLTkW8MeSNQDS+c3M7ddpwdhx+z3XH1qv9h00YREWUqIFbYVk5X+s86mwhZLtszFb9
         /3yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861808; x=1797466608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=iKPRaRF9r1xPfqhtpVtwM3aSk46xPyXAwEhkMPPwGWc9Ykk38Kqp3Ih2SKKrvjFWOC
         OfLlJdsCFEtP/16Vc+uGPP1VVtiQKc57qUjv9cr+FX00sKlDtfQQfIrs4e7A10ddbRJt
         cpqZ0gvbD0lorUzvQjmlc3UVYl1Oq/cKaWR37MNzUXXhny6I9hw3P68nB73Z5djpZNCF
         f2SqOqmI1vTOIe2VkG2jEw4rF9NQUwY1gAJbDH5ALpwtdFvj1YQA3+2uamaf2J33DG8z
         WvB7IRLDu7BzL30q+MnjKt5B7IyiInfCmVGt+cV9P17QL75dnuiBv2r2V1zyfjKhvIhc
         s/WA==
X-Forwarded-Encrypted: i=1; AL+hErE3R5eXqURlY9Ebsd7Cvo2tkdUaeYNwIkpw6YSZu9SP5PfMKrcxkbWffSVU0fMBOevHNl90xXt7Hks9pp6bmg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9JvpGS3eEQby3oAfxheO/Ytjgjo6n7IWDFoQMCQn4csPMGkCWD
	COFkqRJbBrtbAe0YLcKksrgrF48cDpO+RLM7xudU+ZvzJM2BlXH1KSHj
X-Gm-Gg: AZFdTZcpqV+YDRH8BnEYt194RvK/Csgs/hrQsFaSERJ3vmwCDq5GLI0zihcrk0ilFgo
	b2CLDa0yaPPbw93277MPnM3ds6pognAt1vNS1xZUk+k0rbV/2Uo1bJXRKF7DIBPDYStNm2BExh7
	zUTTSWMeWPhbiiI0o5d0fyO8BlXeWRWGYOycaGjEgz/7EgbK0qmAE5Hi9GHD1FD1Cq5GGdC/JtL
	Ax7IUpyM1wmUL2t9zMjYQe6DoeQIGgv0bQSBvbcvc2YYvQTSMeqFAwN/u98iiD89kV8GRPrs2mm
	cU57UIvNxiv7Mlz7i8gzASuJb7jJESwsCZLxW6htC3LtWhrvxFii9yQwHr6pa5w4h6L67sEhE+b
	ni+hMSKeEmyrxdIccCbXCbwqNGXnLLXpgooApJMHN4xHj5yRT8jKJ+vxVPASEc4VPt1fTv94I4g
	Kl80m8ha8WNXS4dCBWMRudi2R/02Safscc4rVi9DdVQx0xNfEXLyRzMjcheNj2cxP8Bt1YfCbgP
	x9fUz3u1X0h8qSQzamA1zBTd24eMtb96Cg6XMdmDXkWWKTHy2sYdKnXuinpcqaIxyD3At3pOpba
	HDXXPbUKivJoN5xJ+xmN1l5i2b81Yk+OT7rjHgil6CQS2jeHGCY/2FxDTMJf00obcbXLYdBYj4H
	NF8XlGLBzladoAYFDNJx+H/aQDAVt1pMKbc7U5NjwLfI2ipUeEkLtX0Fh20V0JhY7pB8wb6ELhH
	sUsQ==
X-Received: by 2002:a05:701a:cc90:10b0:196:e254:db24 with SMTP id a92af1059eb24-1b5fe85bdfcmr3607547c88.21.1796861807880;
        Wed, 09 Dec 2026 16:16:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:47 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 6/9] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Wed,  9 Dec 2026 16:16:16 -0800
Message-ID: <20261210001619.110708-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

