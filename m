Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312006;
	b=rZioUQ7ssX90YmjCMFkbSsaXK6oB4i8E8VxQ9hJNooEGM+Ko8GgOafJHYDb5XcfDSmTX
	 g60OizqQSGg9BIZsCo5UnYadF7s+/0yBSzR3Z1f755L1HELPO04INFwOkjPb9YL+BWzi/
	 tORsChpGBwzp1W3HIDa1n89gWuAqZz7UcSMNa8OQNf96CUJMtoOqZk5rK32JWD9yygsy1
	 kSjJF5CBFMhd0MCNXLlMFF67RwvmGZ2PY185BclfodnxX5487cU7TkCFeXRanAICW/WJi
	 rarabef2fKECx4vkSriYo7yKjOohz75k3C8khFYbqIcvW1Qxbb1kv2qryPQMy2mA/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312006;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rreVIgHYrx0nj7mC0p3ArcvpFPmE3JRs3A9oVrQ8Jxc=;
	b=mnpbptw5oV2wG2RZIYlPO43sMct2htNkzlgbVoa3ble3JD6PFsDFXobvvu45zFeVP+BV
	 ZC5PyKW0im/xhWPzzfhkN0yTPIKWiK7zzjpklkbLbHMRKxEErtfM21JUdMpUNSsWbOiE1
	 7cKb1TY+wAVzYYuTv/kR0UBx1s9jJ7y72h5eeQoy/A/VzapTwsFUXuEL5BEmqIqqyL22M
	 DxQtbK/9tetSX94Skl4P1sBXfNvMLXg073mCfJV3EJK70Ld74XllP/FXhKrhJ+XOfWKbm
	 IUFXUrK7wIUjYwl9BcKSmx3uKn3pDnyB2zR9F5RybWaT8E3rSkGZW0lmU/6isHhYPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rmBHUUOS;
	arc=none smtp.remote-ip=95.215.58.108
Received: from mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC9A606A33B
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 15:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC9A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rmBHUUOS
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xgdYj6xDNllhzFbPDG6QaaCagwkJOh9i5iUMWp4SG14=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796312003; v=1; x=1796916803;
 b=rmBHUUOSpJTzIavOs7Jwi4pPChfiWOjIhRsd/ZSQIiCqq3sI1IKDk3/JPSvolJL+C1aFPU0d
 BaFNZCWOGhkI6rgrPQ1BgN7h2ogva5ERpFv9TIVY9FB9HjbT5v1gvMUQcG+w5NkvAvDIFdofCYS
 Z7sMq4yc3KW7qMjchPOvljqM=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ac654e87cfd52481;
	Thu, 03 Dec 2026 15:33:23 +0000
X-Mizu-Trace-ID: ac654e87cfd52481
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH RFT] wifi: rtw88: usb: use a threaded NAPI and GRO for RX
Date: Thu,  3 Dec 2026 16:33:22 +0100
Message-ID: <20261203153322.41139-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203050057.1768294-1-hjf3108@gmail.com>
References: <20261203050057.1768294-1-hjf3108@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jie Feng,

Thanks for posting this. Two comments below.

On December 3, 2026 1:00:56 PM GMT+08:00, Ho Jie Feng
<hjf3108@gmail.com> wrote:

[ ... ]

> +	while (done < budget) {
>  		rx_skb = skb_dequeue(&rtwusb->rx_queue);
>  		if (!rx_skb)
>  			break;
>
> +		done++;

As far as I can see, done counts completed URBs. With USB RX aggregation
enabled, the inner loop can pass several packets to mac80211 for each
increment, so one poll can process more packets than its budget allows.

Could the poll count packets here and resume a partially processed URB
on the next call?

[ ... ]

>  				rtw_rx_stats(rtwdev, pkt_stat.vif, skb);
>  				memcpy(skb->cb, &rx_status, sizeof(rx_status));
> -				ieee80211_rx_irqsafe(rtwdev->hw, skb);
> +				ieee80211_rx_napi(rtwdev->hw, NULL, skb, napi);

I think this can change the order of RX and TX status in AP mode.
rtw_tx_report_tx_status() still queues the status for a power save poll
response through ieee80211_tx_status_irqsafe(). Before this change, a
later RX frame went behind that status in the same mac80211 queue.

The next power save poll can now reach ieee80211_sta_pspoll() with that
status still pending. If WLAN_STA_SP is still set, mac80211 ignores the
poll. Could we preserve that ordering when moving RX to NAPI?

Best regards,
Luka Gejak
