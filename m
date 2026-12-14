Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251186;
	b=suKRFJYqiF/epL4iWkyZbNyNa35yYm3ZOxdLSdm9lmNEsPFjtl6dE7HJGE1GKroBks19
	 PiqhLSMXPTTk1SXBG8G9hXFi4dH+Rm33j+BL5GoRStPLjoXg4apI0L7maOLYbFZ+5RlQW
	 5FMzOBh9ti35KZ1pghioBhEA+wTOUgXF1yxjfHl1SgxZGsUhmy8jaHrt7Snf5M9ByBnOJ
	 tvwNalV9x7EUAV+VLGDYgVFlabudCNSNtOGvHV2ukQVeuipmYP3XVJjXUmO+RxPf7XFF8
	 g+mxerebymCLCxm39d8QHBct8Szl28YsB14LZq//+a6my8nZhtzzrnTksLzpVifcGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=aw/qs16rBnJfvfZRynQaBCUcmAVoks85q48uZv7YzfI=;
	b=OqA5yjyuVXbvr/i9WXuew3jyx+hM//47GFcPiY1uOt95fogAOlralso2zmdqqx9tVWTe
	 Nl6Ojegwhqtw+navKZ8CzeWex4w4SjDqwVPnAZ2e4W7QP9WY+3GvPKN55C5bGjo2h5THa
	 RsrhTrFLvMcjbO+FJE8TXp+jsHgdPKvATRz04C9eC7JqzUSZ8XVsRXfrqRal93ONpxs6d
	 beITxgRbvYm/IIawzIfr66RGJQpfyhj9rSUrbO1nUZClDJAVHNyJEjOolR1o3I4RYIMgH
	 feNDmYABwnG4DfFbAq6RDlhybUG96hqNSUA4cecmA1oaonJxXQnARSMiaFWMvJ4ewBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX6chuoo;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88C8606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 12:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C88C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aX6chuoo
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1345572a91.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 04:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251185; x=1797855985; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aw/qs16rBnJfvfZRynQaBCUcmAVoks85q48uZv7YzfI=;
        b=aX6chuooRo7AsxWLZLFe344w9kcT/3LuUbPWl+eEl98ZjR5SURUP238+VBexctDswq
         jr6nnri6rtdTGJxS/dZV0u5Q/XmncK1GLFBBwMLuNXj6GcywNYTLgtYkQXY+FA7MExop
         VXE++4rw8XjIqc0xJT7CdUhSQr4g+JCYgBrZ0kPdpyrCRZG/zRDBgC3OCi9yQqAPvu8C
         SZqsMrH0MD2c51aIksLO4ElUT8dl4j+UWw4IYExSmGQjiarza7iy37tDAR2f6GSFCfnN
         dgZO+2tAoV/ZtsXVyCJ4fqjLqukpqxncx+Dnp/ySj3yge/Xn9mGn9a9twvDm/HloY2bd
         fz3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251185; x=1797855985;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aw/qs16rBnJfvfZRynQaBCUcmAVoks85q48uZv7YzfI=;
        b=J83tytWmVXMD94owuk8GQD7WEr+6KzBSUY4XTk664V2vioOTK0SGixevB1m3fVI0ft
         S71SlzEqj/CSAe5UIctw6zff23snEpoWKNfej34tinL1VuAMxYYpK4FNjhBqM3gxjotk
         nQnWeng+/jFY7fsAhjZA/2Ub5KrWr5GkcbAc2BpNoJLRRL0LiG4V/NeFTcUWJTjcMgLl
         it/7EhyLUKGXNW1vRVl8EDuQEtJxWSzt3+8GzXptyO08328gScQVu3C5MXmJW+g353aG
         IiVsvvrOvmJat/ONRCVjJoyPONKh8DrOhDoflWrdu1Lse/l/A17nsznRd1IhU59NFYRA
         8Smg==
X-Forwarded-Encrypted: i=1; AL+hErGVc7qExwAy3oVOpBc8PFXKlUx7KR645AM0mxWzs2Om7Lr0HHzKjgrkWJMUueoOToa8H+MzeT8eidiwVogXbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmgZ2mcP2hSthFKKsIJUQH8MQzyX0OpuYjPYQ+Gf6U0GmMeMcz
	JqZIs5/4J6HDrCEUiPUVZBSl1AF4aa8EUMrtrfSyK4SVq0BSyM/oMAa0
X-Gm-Gg: AZFdTZd/oh0k1V61Wof81B3niEo/KLtfcwjBEJWXJM0Io6ERrZRw0wrArIvl3dNrkcg
	4zQ9XX88kKNU4dXneWSZZmvcS4/b8EAV05Tz2kjaelzK60A5HzU7UOUUNIEMY9PVAA8nKm0xTB6
	jlaC2xJdNB7wHYrY4FQ9N54DBtNa0TZ7vZ5K/S7AP/2JyTMdCEsdw0yUKcWkGG2har3Onrv/JCq
	ugVgfcGCaj+QRsKJ6Sbj711zKPLch5tAdwM56DsgaufAQvGoWzY7TKY8ZFT0u2LxWEse5ICEINw
	HnNyrzM1Xm82k+KL/1gwo4yrf8H02HBZOWtTdVMvardnMp/kZ1XQG5p8PO41nsvbWso6a3Wh2VF
	mIYS7Ip01juxviJ2sZacxjPmlzriJaNbPRSN2uWyrPgld4bX4UPcVcq2zlC9TqFwvhwvKnsbxsf
	yfmPQ0ejcqNBEuHmF+uZHIX5q6YEmyUdTRXxXlm7A9oJp/Ec8HXSG1cKnEyMHVMh7wOcmwHPqG4
	xUiwghNznCOFlth+T3U7eRaW9spaBMrVYnWTKOISFz7Rz2RJchWGQj3lAtQi8bfwvrU2dtUkhiW
	gElNRgtJP3Winc4Oi7qq4nD8YIjOU5Tg5CuTWkS1JqFSGVX9lEIE4uEQxS6Et0pgOA==
X-Received: by 2002:a17:90b:39ad:b0:3b3:b0f4:1bf7 with SMTP id 98e67ed59e1d1-3b8e9fc08c7mr4426613a91.23.1797251184975;
        Mon, 14 Dec 2026 04:26:24 -0800 (PST)
Received: from [192.168.67.146] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm17534732a91.0.2026.12.14.04.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:26:24 -0800 (PST)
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
Subject: Re: [PATCH wireless-next] wifi: mt76: npu: mix NPU flow hash for
 RPS and gate on NPU RX queues
From: Zhi-Jun You <hujy652@gmail.com>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261211015036.2960222-1-yyh94306@gmail.com>
References: <20261211015036.2960222-1-yyh94306@gmail.com>
Date: Mon, 14 Dec 2026 20:26:20 +0800
Message-Id: <179725118007.1868.2352158413102084736.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797251186; l=1980;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=0CnX2+ddFdawpezKjEF9w77LWX5wd8LgHwN6LGoPhUI=;
 b=MU6WHm2y+ZXDtrbHgkjjK0Vfy3ZRkyUYOsmpslaO+7J6hUCOR0kULyYXiullcOOJX1ZXXGA48
 Ln/zLzsKC2vCyb9nnvw0lchFeJcVyHUjsOdrPQrDgWV0zypmeGzUQBH
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=

> mt76_npu_check_ppe() passed the raw 16-bit NPU FOE entry index directly
> to skb_set_hash() with PKT_HASH_TYPE_L4. Because RPS computes
> reciprocal_scale(skb->hash, map->len) using the upper bits of a 32-bit
> hash, any 16-bit value below 0x10000 always maps to the first CPU in
> the configured RPS map. In addition, when the NPU reports the invalid
> sentinel 0xffff, passing it to skb_set_hash() and
> airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
> entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
> unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
> queues whose descriptor info word is not an NPU FOE descriptor, which
> would stamp a constant mixed L4 hash onto unrelated traffic and suppress
> software flow hashing.
> 
> Only call mt76_npu_check_ppe() for NPU RX queues, return early on the
> 0xffff invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with
> jhash_1word() before calling skb_set_hash() so RPS distributes flows
> across CPUs, and keep passing the unmixed hardware FOE ID to
> airoha_ppe_dev_check_skb().
> 
> Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> index 08f3d7249772..1120d0dadca1 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> @@ -710,7 +710,8 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
>  		status->flag |= RX_FLAG_8023;
>  		mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
>  				     *info);
> -		mt76_npu_check_ppe(&dev->mt76, skb, *info);
> +		if (mt76_queue_is_npu_rx(&dev->mt76.q_rx[q]))

Can you put this inside mt76_npu_check_ppe?
Both wed_check_ppe have the rx queue check inside the function.

Zhi-Jun

-- 
Zhi-Jun You <hujy652@gmail.com>
