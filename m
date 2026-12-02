Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173307;
	b=SlHeM7OWAQ1+8UDo/lXXt918zn68V+cTdpKSBrushASgOU7iJjfKV1oJRlxBlWI9QrP7
	 BYycXEhcFcSaVNd33oYF/ECteX9kfCm0L7CLSAvlCBeeZZvoiOOkqKXZp3cf71m0pTBPq
	 mUr1R8U/zm5CjIArpzk1JikUuu7jf1n7oQhCmunVzkLcBbjmSivBeZmMyNbsXrDOrIl82
	 EPbuPUrUUsaB3b2gpHmSToBC2JIjqabyILS/a1GGotE3LasQ3SEx5/M6HnRDQm5nO6/TU
	 9yIFKkMQznMfOo275bCzaG3qY5BJgOoE/rXCW3kMWlJrXWTAxHt84DdsWWFQvSY5miw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=;
	b=DuKtEQ90k3BDieK8OWR9PYy2UyCGHFUc/e6wz3jVspNty6H40dOhkZD8kFtEeq/h3O2N
	 6AglMBdR5P9pGmQFowp/Af7friXloIyQ/MobBVs8B6kqbv/ij2TUd31H9ZdZTeUl04b8Z
	 ijGuLUiftiVmo8s/ftGuLj5wY3UvZOUAyi7k9+nzBovvjLtOEjh+bRgu+AZjyWjVzN1UZ
	 ffG50F+SW1fx+sf5qKeAxMjNw6fzZVtAICRPfmNH6eIzQrgPHZHAV5AU9PpW+qbtZVU9F
	 AHDluq1/ReRIZrZkJoJtp9GBw1jakOnpPrY7SqiEZychBFRHHcFOoHy6rq88gXOiYxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeyrpWXF;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF00A606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 01:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF00A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeyrpWXF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so1657983eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 17:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173306; x=1796778106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=;
        b=ZeyrpWXFbAFQxDYkhP9tiuXagBXERq9tqgkKDXCSwEiqXVyanSRipy/yr6qWYvlN5K
         TZHt+onbKsWkSiWj2MzaifKLDF2ICncagIYvbCnlpQxGtHQRcuLo9eYkt0jYNJPDL7fo
         ox+aL9XOqS/xCndMZSsCf2jVLcWrpQNTbmWMVO41zgjjwRoAT02NQruQl6XXOHOZGYu2
         1apVl5597o9fYsVWaCpQIwBSAJq4oUOgAFhWZ1TfDcBUogE18EbzRj5U+jm/4Wecok9O
         Y3CYOkRWYBNnXPX3oKehG35m7zJ0r1kRBDCnHkbxPuLq9gf+X2SUycaOemLnY6gBiDnT
         PLag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173306; x=1796778106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0WLoSOKVk8sYX+/sOw+0oerdFGEwHlyPHS/gwAQar7E=;
        b=mXJwwFoUcnZNkit8C2mD4AnJv0fIOh9Tmg4/2pQG57z2IQ3Ezak2OZEsh1fSMtYXCE
         JOkLuy7gTDdB8N2ky7/qU62AD67U5dU1u313fXnnedTAEnf+BAE9eLZu+ZOU0xPU7qZA
         19xHrbKowzz5TvHQ+T6teVmXIEF/YzX+vA/TcnEGmwLQs480gr9Pam/BQMNwdswe6GZ9
         ZT1LsCjWl9EvGaYVo+fL0EseiE3HJSk39bmgUFDxewd4JTGh/3E9AScOakHUN8UCvQfP
         2Q6KWdfe5CNrjbRQaAwUhZz2xaT90Qmo5Oru6LykWvWSfxdeltIUEoW+lut3iWNnhh2r
         /kNg==
X-Forwarded-Encrypted: i=1; AL+hErEMtBvDIgWi0qprH+9sEbaHy6BuAo6vsWyMVqvQTlOFkXRzTX/o2+MmHEoy5hM3Q/1M7llqv4XcMMHq2q7qgw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8wLt8K3tJhQVOcqQHLmegkPswF2rAkmMLye7TFqOWflMV6rOV6
	S4AwJUSIASDdXR09rnlHuGZlGTFKh+7eNVENHz1FB4o4Zzk8vJe9zEsX
X-Gm-Gg: AZFdTZcHpq+ehHdoGY5ZeiTujkzqF481kiW/62O8tPUcN6yPUa+osEFtsT5a8+INKSN
	Th3jALfcaNjZUEmTS2dhmOf1D1Z/aaySC7RA2bdGfkT28N5UHrvMaqCn80rfSpaWYTsohy+TirD
	ZlXkxdbjYcob7GObu4Bj5EkPh4qjVre4qnRR5M6//YExZvc9ikonU9IjW5xypnhgxocEw0ZDNb6
	5IfixUCnrCEoJV8yuOrbs2RbsPBhKUG5jeQHGDcTEtF3F1zCbub1Zoovxlj9GYKV70z98PDpD3I
	2wBdkItTHlNctLs3fRwh2i7D7AYN8VeASxL70Rrr3EZlWVd9NrFweJcSARegrQxQg4ywCQj0FXE
	hO5wyqELgUdHPhqKi5fICbVn/L2/6V0auefYnJ7xXQepmRMV+cId83M6qBudLIh+tbWm3kOjsaw
	D8dznRtNjmmkBFme7ay9pXZQZT3vGFW3tjKbDcM5eb3Feap9AWxJ8xuyFXevq4OOX64mvRw8vXj
	HGOARb9uYGrKo4/gSQMSQAbjKVzNj5ujmCJ9gKSi6ManrhKgMk/9sV7pot9sNc4BpkBWANRIXn8
	p6mj9/T64yvuify2QgFemEdrYBQqEdv8en/VnCBSoMSZVVAzv8nIsA==
X-Received: by 2002:a05:7300:d401:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-38569256f32mr34296719eec.0.1796173305073;
        Tue, 01 Dec 2026 17:01:45 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:44 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 3/3] wifi: mt76: mt7996: fix out-of-bounds read in mt7996_mac_add_txs
Date: Wed,  2 Dec 2026 09:01:30 +0800
Message-Id: <20261202010130.442099-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202010130.442099-1-maoyixie.tju@gmail.com>
References: <20261202010130.442099-1-maoyixie.tju@gmail.com>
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

mt7996_queue_rx_skb() walks the TXS entries up to skb->len. An skb of
several DMA buffers from mt76_dma_rx_process() is not linear, so
skb->data only covers skb_headlen(skb) bytes, and the loop reads past
the head buffer of the skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index dfce362a0cc9..7a33f5ec0551 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1715,7 +1715,7 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
-- 
2.34.1

