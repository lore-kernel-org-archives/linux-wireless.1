Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506226;
	b=lC1y69f0+Q0IjCRkEY8zcSc/kE+H6G6LPYIaex/EEC82iorbYFf/hCRqh2UzHPtSpB2M
	 B3+YIReUb6O06NLownsaGRUu2EKk9xKRIsQxEFJ91OAqCmnK3+QxmyNdPkWRLacbq1LXT
	 dD6cxbBCHrkcVvJP3kWgFjIG7zabKCMuANk27XDc+1vMO+gDI5T5wWE5uPQn5LQ2XK3Rr
	 QImFjGiTAT4EWkm2LzKBqHDpRE21Xc6HI0fXCAXM2YMR5WKXUbJHPI3Bo8KD3jWaiT1Ju
	 2fCVpxYIWrS2m9SBWDU9Hs6g+mbvVsWMCn2uk2VpdHOHDfV02CBILnzHTlK51ZTR3Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=;
	b=pQ50mf21C9Fgc8fCsMTSTT3KG8w6ALcmL4a6LY+xsqIXvc1QRw+4EoCOKHLchBRyHb22
	 5uoY6Y1+Yz2LI0XM9bBSTUAPWZcJm4kQyamQVPMhUVaOS1XXoSKhDRVIVO9CU2r+yrkLA
	 4mU7XmEHIfckKuUH+fSHl8VdaaZbn3FahVso2GPLr8ucJ6lM+0PLtSMg0Ultf3a7TNAmO
	 75jMmSmjQtVJkNcwLdzOtNgQG7iSgNfFKs+5nR5AoMPkXuo4zrcFnX8OLqtr0uQCaC+0L
	 pHRb5o7Mv2di6Sv57Du4r9/d4Z4QdhHGO6SooQ62OPKvbJNPAalJoP3iSqq4jF26Dkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ck/9/xYM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDDE606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 11:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ck/9/xYM
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865d82bfaecso368181a34.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:17:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506225; cv=none;
        d=google.com; s=arc-20260327;
        b=eU+1GrTz99ZQx/JaitOTOe8z92oN4rnpWbv6AQ+SqKp0fLBCwwZufAXYkFwHkrohC8
         6nXBd8Xme7IDpRaJIo3LczQ5K4+5KlCHL7hwujnLf5RqS9qeQuUz6Ru4YKIf4t1Kz2xK
         cNZ1GyejYDUJ9dtqPbEhRJg1Yxfb9W1aVtYgt+iaf6PrRf8xG2m4woWt43/Y4H94sQfJ
         9Qxm0EI1PKB/ThsgDfkyOh/iZF9hqvQJ7BZ+Q6GimZVusWAqXSe1MX9R+N1I7Qus6khf
         zZ9xRb6M+MRkEvvWEhhxZOQLJ5csubgq9fo7ljSahDSdZxEz3n19Xvr6BY/7ha7KWhOf
         F+5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=;
        fh=sJJDWHdgnMheMsLp5id96xaiW7LGsVC5bTes1cIcgAA=;
        b=SvKjEjEHQBY29yw1JGr6r9aciLYVtCVhKZLovnBLsNSxUVc9vM7Z3PAbAq26gYByW7
         TZE6wfKeLtZE498qzDKtGdHFFz11VE1UvPjPW0PgOfoaafdOqAfYgZpBoLHEfEzOSn2E
         hEOnnahTaWmPBA7/wuapXTgC9c5jgLcY7KU0+41WrZ0yL51m7khOb4D3boRq4RX9iKZb
         mROZiNcIQ/mYbGaxXRT1kMLBh22OMzb8fiJWKcp0CHeg6n2A2w4jRfGocYmBflaalruC
         8qwRKmRlj45NOEoF1VRLTCzWizYVKo7Z8CA4ct3NatncNnTEaIPjrODNGaxr+jUswzp3
         kRxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506225; x=1798111025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=;
        b=ck/9/xYMKGl+dvG0g1RPVY8t145Bl0HdehhI2SwHiUoqNh+VsRTP/Lt5SJ7FzWH6yA
         6uRsA4nd2JUD1LxzikXz9wikapjzibxisZMNboDPdKYuwTbEJEcgbVkK3DzOuEOptVRK
         Ex3lzH5r+OO9uOyG6C+Bgzq+amU9sv6oOhBcixihM0FHyC/KUuMZTVJbdL/l2x/eIMfB
         vhiAgEOma0OUjMd4QY5qBRMC9AjMlkddlRNMs6AmTt3KnbcCoW6ysRn3/hcMMAJ0z9aZ
         WJIrpa6amKIFxw2gO8kIumt1aBTYXk9mZMTAtxjO0ipJtxcwmL3D6YbA27SyidOdok5V
         Z4pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506225; x=1798111025;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bI6rg612QFK9lj3g7dABvEKKuE0sf1rgBIZTMlOgQkc=;
        b=Su9N/8ytXLXDG8oWH1JPljhMt9OMTgQcOK9LHJ3y5IJUwTXgAdDFkWRKGjPweiUNJg
         fwQoYChiPN1+w1SdSKM1RaZ4U3KNjSIHFknt4ku1QsTpna82PLjPH7lKjsLQhXzGKQ/6
         Tc4703EZXMTIKJGgBjTboCnT/tIH3IN1nty6Hq0HueJdyAOoJlBJrdDuqhbSYslVH/i1
         l56V5Nj1Rl0S7ZkTDRkEuVAGXdOS2LEdRFT+67TeOv4tcF6qzu38v0kLBZrNWIpStbx3
         yU0XNPDHr/JId6I/Z2rrt27JfkJ9FX9wWBgHMA4DmSmCOOJaTDbuRMyJ3Xq9mQrApwdD
         t77A==
X-Forwarded-Encrypted: i=1; AL+hErHKRfBlOiihLp0Y/68ye41bj1Sr9uD823vFvDn7WU2ChQpSRr6xXIk5BoKt1Z1Yf7Eho8yLtpsd+vKqBm3dtg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoohJTRp0X0VNXGK8JYbjuqKLmcf6cbJHPC2AhJr1b9IKe4Nlk
	1To4HS3GcH+K4SKtZNTotmpvHtptje8gURwOrRDlYpkqSNEUZVRrZV4o/MLzJupSYxEYG0vYwqR
	4PABhDF0xk1M5G9L75gziDLMxE6Nub7s=
X-Gm-Gg: AZFdTZfJ5oeCM5SG+/D4H8MIMblg2BP83Ma4vIkzOxst//X2xyDYeWBjQUYRiBqrMt1
	FvD3R3PWDSlnWqazGm9b+Niv/jPa/O9JkTTGo+P0OJ92k+KQ0OW+hPkbhVk1uPKsW3FEamTUGbj
	Lnf1pKbXOc9SsKFsK+c657LHWIVKyaKD07rMchM6JMCKuyq6t81QaggKWq/XEEQgWUlCL5yVh0e
	+Jl8KL6hRM5iF8JN+2WiQZxY5twLZzM64snkYeQN+E/7aIZ+KmeGiNaLnNaksiJWbJ92RisuHfl
	XwFN4ZGrvptF+D/m1jIi+wJq8hnnOiL+goGdhJDYKIj3Cixt3yzHjxMJLClIU6ZkyEGKwEaZTPD
	RAo9wAclVnlb09lRyHtqURhr110AkaANsubRHHbgmetbSYeELEtZZvWaNPQ==
X-Received: by 2002:a05:6808:4498:b0:4b9:e65b:8c33 with SMTP id
 5614622812f47-582732c13b7mr928973b6e.33.1797506224863; Thu, 17 Dec 2026
 03:17:04 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217082919.738837-1-yyh94306@gmail.com>
In-Reply-To: <20261217082919.738837-1-yyh94306@gmail.com>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Thu, 17 Dec 2026 19:16:59 +0800
X-Gm-Features: Aa3M54okDRdSkXA308n9d-IL5H7nMcZVxwLp4SC3Obx8f-zdASr96xHPREH4wmo
Message-ID: <CAHGaMk884gq8fJnHxZJxTk_h+A=cHuTQ=5AoMp5ZtSukhqJA+g@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for
 RPS and gate on NPU RX queues
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 4:29=E2=80=AFPM Yanghan Ye <yyh94306@gmail.com> wro=
te:
>
> mt76_npu_check_ppe() passed the raw 16-bit NPU FOE entry index directly
> to skb_set_hash() with PKT_HASH_TYPE_L4. Because RPS computes
> reciprocal_scale(skb->hash, map->len) using the upper bits of a 32-bit
> hash, any 16-bit value below 0x10000 always maps to the first CPU in
> ordinary RPS maps. In addition, when the NPU reports the invalid
> sentinel 0xffff, passing it to skb_set_hash() and
> airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
> entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
> unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
> queues whose descriptor info word is not an NPU FOE descriptor, which
> can stamp a bogus L4 hash onto unrelated traffic and suppress software
> flow hashing.
>
> Pass the RX queue to mt76_npu_check_ppe() and return early for non-NPU
> RX queues (matching the WED PPE helpers), return early on the 0xffff
> invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with jhash_1word()
> before calling skb_set_hash() so RPS distributes flows across CPUs, and
> keep passing the unmixed hardware FOE ID to airoha_ppe_dev_check_skb().
>
> Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt76.h       |  5 +++--
>  drivers/net/wireless/mediatek/mt76/mt7996/mac.c |  2 +-
>  drivers/net/wireless/mediatek/mt76/npu.c        | 12 ++++++++----
>  3 files changed, 12 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wire=
less/mediatek/mt76/mt76.h
> index 8f804a40..af2cff42 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt76.h
> @@ -1805,8 +1805,8 @@ int mt76_testmode_set_state(struct mt76_phy *phy, e=
num mt76_testmode_state state
>  int mt76_testmode_alloc_skb(struct mt76_phy *phy, u32 len);
>
>  #ifdef CONFIG_MT76_NPU
> -void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
> -                       u32 info);
> +void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
> +                       struct sk_buff *skb, u32 info);
>  int mt76_npu_dma_add_buf(struct mt76_phy *phy, struct mt76_queue *q,
>                          struct sk_buff *skb, struct mt76_queue_buf *buf,
>                          void *txwi_ptr);
> @@ -1826,6 +1826,7 @@ int mt76_npu_send_txrx_addr(struct mt76_dev *dev, i=
nt ifindex,
>                             u32 o_status_addr, u32 o_count_addr);
>  #else
>  static inline void mt76_npu_check_ppe(struct mt76_dev *dev,
> +                                     struct mt76_queue *q,
>                                       struct sk_buff *skb, u32 info)
>  {
>  }
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7996/mac.c
> index 73e76e07..ae16b5ab 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> @@ -717,7 +717,7 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_=
rxq_id q,
>                 status->flag |=3D RX_FLAG_8023;
>                 mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
>                                      *info);
> -               mt76_npu_check_ppe(&dev->mt76, skb, *info);
> +               mt76_npu_check_ppe(&dev->mt76, &dev->mt76.q_rx[q], skb, *=
info);
>         }
>
>         if (rxv && !(status->flag & RX_FLAG_8023)) {
> diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wirel=
ess/mediatek/mt76/npu.c
> index c5169352..ceb2cf5c 100644
> --- a/drivers/net/wireless/mediatek/mt76/npu.c
> +++ b/drivers/net/wireless/mediatek/mt76/npu.c
> @@ -3,6 +3,7 @@
>   * Copyright (c) 2025 AIROHA Inc
>   * Author: Lorenzo Bianconi <lorenzo@kernel.org>
>   */
> +#include <linux/jhash.h>
>  #include <linux/kernel.h>
>  #include <net/flow_offload.h>
>  #include <net/pkt_cls.h>
> @@ -133,13 +134,13 @@ static int mt76_npu_rx_process_entry(struct napi_st=
ruct *napi)
>         return 0;
>  }
>
> -void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
> -                       u32 info)
> +void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
> +                       struct sk_buff *skb, u32 info)
>  {
>         struct airoha_ppe_dev *ppe_dev;
>         u16 reason, hash;
>
> -       if (!mt76_npu_device_active(dev))
> +       if (!mt76_queue_is_npu_rx(q) || !mt76_npu_device_active(dev))

The whole check is correct but I think checking mt76_npu_device_active
first is better.

Zhi-Jun

>                 return;
>
>         rcu_read_lock();
> @@ -149,7 +150,10 @@ void mt76_npu_check_ppe(struct mt76_dev *dev, struct=
 sk_buff *skb,
>                 goto out;
>
>         hash =3D FIELD_GET(NPU_RX_DMA_FOE_ID_MASK, info);
> -       skb_set_hash(skb, hash, PKT_HASH_TYPE_L4);
> +       if (hash =3D=3D FIELD_MAX(NPU_RX_DMA_FOE_ID_MASK))
> +               goto out;
> +
> +       skb_set_hash(skb, jhash_1word(hash, 0), PKT_HASH_TYPE_L4);
>
>         reason =3D FIELD_GET(NPU_RX_DMA_CRSN_MASK, info);
>         if (reason =3D=3D PPE_CPU_REASON_HIT_UNBIND_RATE_REACHED) {
> --
> 2.43.0
>
