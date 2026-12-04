Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392185;
	b=fwqOqyMZxFltRmzKBx8zLDV4qo+OO3vMXIS3mKgHBRj3knTZpX0xfwuk7ac62YpcsNiW
	 LRNqLMF5x2w3isvGzabyBG8iVkHvFXrT/H/NENvGDya88AfaVIwGBuMDzdxbu4cirdSKI
	 c9pwdga/3FoU+3uLhXe8lILONsedGxqBDJSC//bxlSc9cCZrNWi4NNZAmfHNOc54RERgg
	 A5vDdhvwvIGWEe9DyBec7jJ8wFGjXY0FC1a7rWE18SbTFP9HlhJHsrbFog3qosgAxBFBX
	 dhcxKq/1O8ENoAJuOHHi4HuvIkmGGINJsj/3ctVA1GdTZfXYi7iDJigF6BUpJimZyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RxgmPERBeC2qXc/8OWwXN/gAQ7VUzA6la2JHmhIwZpo=;
	b=hj8qiGxTjN9m76nfJBjWUxXeRIQ5WSwKqGOeOpFvaBoj9McqKRwtu4zYkwmFAdi2rdvJ
	 XL79DEeIQJFU6T878pvvSyFXTep+WvApzEoJXn1UsVOymlBenbxNjZBAeN6OGGuLkfMZB
	 GGfQxwIqkq+CPcY0CaaZS/BcaUxlcz090LUH4rXIEmhPaEzHLiFgJkImDJBfH0JCbNkX4
	 j9OktGyitDxv8xKXOHVVGE1zzMsH92eIRL2r8OYTGO1OLIZmqL66kDs0U+FeA+DYeWb3o
	 6p+nVhZcmmZ0rU+xMGVHXZj7Nxg8wnvDpsAdPNqLGIjistrAV1TlA/3I8IgpU3m3NTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxFkxo0J;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBA7606A32D
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 13:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxFkxo0J
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so415430a12.1
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 05:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392184; x=1796996984; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RxgmPERBeC2qXc/8OWwXN/gAQ7VUzA6la2JHmhIwZpo=;
        b=xxFkxo0JMbjQdvN3S9dCQzMsMtqEN5yzfbaRoOL6sApnV8pMHjPx2uJeIR2oh5fw22
         JBrzhp34h3xgug4pWhP0xYfEdcRkWMUPxWfTAJe8FsZRZ3h3zXu1VTUKYYfCvRa601wS
         WEq11gq8fpsewpcO7Geol0X3hk00/Wv+2gz8S/VLBclcg4qns+42w4hr/ixwk9q2TXlg
         gsKYqHkKTmx89lT/divW9zfUVRon3KAsnHeibHBU5lIM0dHcHzzlo9bPF/xZjuDFYYX6
         wWIg2WrNy0UWkLRBIggNSWxRv2xJJzMxLwsoT9RzKDxtfLLUb8CG16dZY+EeG7RTSexr
         jzBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392184; x=1796996984;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxgmPERBeC2qXc/8OWwXN/gAQ7VUzA6la2JHmhIwZpo=;
        b=px+dAXk+JuarPSl5P4LkPbhwzIhHBeXDSEOqUKkuZOEgBzUwnni/rekJgjUr41IeQ0
         i/GlJ7kRK1772lJ05DALEAxJC7qaWyy67AHHWWxYqIem/8QKCry8Bqa0zhuw7Pv70uG9
         SNP9OWri7YFDLGooAdsvIsyQsusVuCY0tS5Bi8L7IbiacxITx/hDKtKIeeOyyzUBI4wn
         4CWp06mT8cGloajAFhSsOXW1/pR6wurVt+oVu+fr/krHvktdCGxm3AkrV1yTRHSrEJCd
         xVx9WibM6d5XwrofynggQanBQgTa8eq6R022pg2DUm2RCyaBki+N9ux1N5c0xRJI9zoy
         lE7Q==
X-Forwarded-Encrypted: i=1; AL+hErEv7h3JgMSzeJx9JNF3bY+f7dW9xDVjERbnLc8iBPLTSF7cI0HitvPfHHQvbI+g0U+3a9BCMzxeFR20hdqCfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ6MXyBit0NeqygNF4Qr2lWZdLqyFDQksfjz7iar9mkWlkZWrh
	SoplCyKcOlSOuTszFVejCzOFIL76f+4BM4i0ocS8YOvcs/HKk868D9km
X-Gm-Gg: AZFdTZc/aBkt3hs3VyvHFSUDdgZwnfTe+QvnqQH/aoOCqzEh7elI3NmqHNrAlHKHvbf
	GO8fa5UvP3Rvcvf3+VAaCT6D1AW1ykRtMKPcMrW6Qia1cr5YMahsEvEpL6O9Wnq7S6uZyFsKoKD
	x9l+P9QAOsO6sI797WDxFfT6EzyLUlp+HC99LN0ES0Kgh0Zy8BMBmz/x7mHJbbJEczjexfSB+vJ
	hze1mdOipudrCd9kK4TGCfmkuvjOXjxsH6JSbvAqr4QovPVYcmYnlHQZAQcbwyLA3jn6ULGwRbU
	xU61SKoufHg4v93qSKEpwQl+Ukj3UnvBKmO5gsblDSium5qNZg1dvxxJ7j5KwFD9AN5yGoM3B80
	Ide6HTnqN2PjQaBg6H0ev/+2FahFLYiaKB8shIz5qeMBSWywuqLt8Kr1GFzQSVuGJEQ0coAFx3/
	Wv/wdFueMJX4K+Fkn014TaWpmsSMepwOWgnqCgZUgk/aBgJkn4imGBSk76+Pxx3UY0XHI8CBM3X
	KDaxQzbflWI9K43MkDahCrmIp4msC65cKfXM6dQNTQIYFhT/VCPzbMvgmfEaN2cIrblw+Tk88sI
	8h1t2b9mpNl6/UluG+rGmM7DWdNd3RiP63Kd/0UuEw7Kc4D6cpYsoa0yZj8QJqK+
X-Received: by 2002:a17:90b:17c3:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b5e061968dmr1119007a91.8.1796392183858;
        Fri, 04 Dec 2026 05:49:43 -0800 (PST)
Received: from [192.168.1.102] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm3969691a91.6.2026.12.04.05.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:49:43 -0800 (PST)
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
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware
 handle TX block ack
From: Zhi-Jun You <hujy652@gmail.com>
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Deren Wu <deren.wu@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 JB Tsai <jb.tsai@mediatek.com>, linux-mediatek@lists.infradead.org, 
 linux-wireless@vger.kernel.org
In-Reply-To: <20261204020518.10166-2-lucid_duck@justthetip.ca>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca>
 <20261204020518.10166-2-lucid_duck@justthetip.ca>
Date: Fri, 04 Dec 2026 21:49:41 +0800
Message-Id: <179639218196.50044.14470548991559937611.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796392190; l=3873;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=+d+2ur3UJzAB1pzHqhCl40RGpg+DUfOX6i8G6g9Zuw4=;
 b=6TzZyO/bALg+j/d6NV8hZAkINyxEv7Hh5QP3rbsQcp1kfDJmSStwSyT1HDQK7fK6n34kfYU8A
 xT4mkeXfmHKBDRc67DBHBZU9ymFrjgoz0bGARNvVU2bbULveERPqLS1
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=

> Firmware 20261126 sets up block ack sessions itself. The driver still
> has mac80211 start its own TX session, which replaces the firmware's
> at the AP. The AP's reply never reaches mac80211, so mac80211 gives up
> after a second and tears the session down. It tries again every 15
> seconds, and throughput drops each time.
> 
> Stop starting TX sessions once the firmware sends its first block ack
> report. The 15 second dips are gone on a Netgear A9000.
> 
> Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
>

Hi a few comments below,

> diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> index df48d84c0923..1c75d25da64e 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> +++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
> @@ -1104,6 +1104,7 @@ enum {
>  	MCU_UNI_EVENT_ROC = 0x27,
>  	MCU_UNI_EVENT_MBMC = 0x28,
>  	MCU_UNI_EVENT_BSS_IS_ABSENCE = 0x29,
> +	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,

How did you figure this out?

>  	MCU_UNI_EVENT_TX_DONE = 0x2d,
>  	MCU_UNI_EVENT_THERMAL = 0x35,
>  	MCU_UNI_EVENT_RSSI_MONITOR = 0x41,
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> index 2f3f1dcf0093..b08272698260 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> @@ -1006,7 +1006,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
>  }
>  EXPORT_SYMBOL_GPL(mt7925_mac_write_txwi);
>  
> -static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
> +static void mt7925_tx_check_aggr(struct mt792x_dev *dev,
> +				 struct ieee80211_sta *sta, struct sk_buff *skb,
>  				 struct mt76_wcid *wcid)
>  {
>  	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
> @@ -1015,7 +1016,7 @@ static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
>  	bool is_8023;
>  	u16 fc, tid;
>  
> -	if (!sta)
> +	if (!sta || dev->fw_ba_offload)
>  		return;
>  
>  	link_sta = rcu_dereference(sta->link[wcid->link_id]);
> @@ -1425,7 +1426,7 @@ void mt7925_txwi_free(struct mt792x_dev *dev, struct mt76_txwi_cache *t,
>  	txwi = (__le32 *)mt76_get_txwi_ptr(mdev, t);
>  	if (sta) {
>  		if (likely(t->skb->protocol != cpu_to_be16(ETH_P_PAE)))
> -			mt7925_tx_check_aggr(sta, t->skb, wcid);
> +			mt7925_tx_check_aggr(dev, sta, t->skb, wcid);
>  
>  		wcid_idx = wcid->idx;
>  	} else {
> @@ -1881,7 +1882,8 @@ void mt7925_usb_sdio_tx_complete_skb(struct mt76_dev *mdev,
>  	sta = wcid_to_sta(wcid);
>  
>  	if (sta && likely(e->skb->protocol != cpu_to_be16(ETH_P_PAE)))
> -		mt7925_tx_check_aggr(sta, e->skb, wcid);
> +		mt7925_tx_check_aggr(container_of(mdev, struct mt792x_dev, mt76),
> +				     sta, e->skb, wcid);
>  	rcu_read_unlock();
>  
>  	skb_pull(e->skb, headroom);
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index 74922f41da74..cf309e524947 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -751,6 +751,13 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
>  	case MCU_UNI_EVENT_TX_DONE:
>  		mt7925_mcu_tx_done_event(dev, skb);
>  		break;
> +	case MCU_UNI_EVENT_BA_OFFLOAD:
> +		/* The firmware negotiates block ack itself and keeps the
> +		 * peer's block ack frames, so a TX session started by mac80211
> +		 * would replace the firmware's at the peer and then time out.
> +		 */
> +		dev->fw_ba_offload = true;

Doesn't look right to set this with every event.
Wouldn't this always be true with latest fw? Maybe set this somewhere
during init?

Best regards,
Zhi-Jun

-- 
Zhi-Jun You <hujy652@gmail.com>
