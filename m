Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321575;
	b=p13Q7OEaExwbOrOCCnJwzXbJD5M2OHYXfiwuqkG7e6AbBdRagqBJhMbdC4qaM5SEetFF
	 uPF82xuL92oUzX75dk5F5as5e+IQBEPzCCFBU5iulk9Tde2Kfdau/bNRC9KBlHova69TU
	 pKrWhENCX+bixr6hPR3/gqBZzTAE7RFm3G0+yNCpCeX/P9eDoBzwPDBM1VoAr/fDbS0cA
	 MX2uC/le5TMQkcll7vUH2TLJBb6HPJMUfNqVmk2ANYQRgoQO0X4Gqp9NHOTiWfkeFiV45
	 tjJNLDBZ7sX9cPHXPof4U3S1YmDl4a9HASfegOJTEgY6Zw5vmATqbLBnwKk5v50pR9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VXqLOl8SAoOVy0CO1Mv9MmwXgHSSvW5iQWTTXzf4EQs=;
	b=kDXv/QCBolDC+uWm9l4YqbbrUGoxDXatXhT4CzvT8IcHGwQSbWIljoGxRTI14J+w0rwH
	 tcwMzSIBh66ZI9HH33dr7tiWpC9xwYL/A5J7IWiK6ewpL+1EXyxEne8ve/t/st0fM+NgA
	 PMmk/+JH1cPeConk8mebW5wQLN0KJZW4NagppzEaDVnJ95TyMZwfYRWaqtHzsJ6FqQmNt
	 deR++25AuHwpVZqkfVhBGCefxyg8xldZWv/tE6qJ9riRvrpGJNE/xOjF71sQoLCdMtCaL
	 QXpJg4KcWlhpsWmb67b11CYAFK+Cha1LHTYiS5vDRW0xu4bV/UnAOdB8lkx6F0j0MeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcI1sQsM;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AEE606A321
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AEE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcI1sQsM
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35908455e9.2
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321574; x=1798926374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXqLOl8SAoOVy0CO1Mv9MmwXgHSSvW5iQWTTXzf4EQs=;
        b=zcI1sQsMcWEWygk/S7e8OqHr91iGeEb9fIhb7CeUSjZnjYiunPMKdSTxIj+uOqgJ32
         mNlLxLLrs4MeCPTHKIjEUHzcUzLd9yVWuD5PeLpk5ORmwMVEPMkfDzl8TEJxCPkUH3RO
         qiQIKgqy4cA5D4Giby/5ZQCHHZLyHQgmz9FiPXqpHN8zLsp1c0PSjRByYfVP+ZsdMbfa
         ngip+nDntzei9QKyTY7ZxFT1+8J7xoj+OVfCbQyAXzUOx8nfw43XkJcQcRqXr3zdOvAc
         jNyXwK2X1J98lWbf9vC2j9cnnLLz+EQfMFPWkno3VO+z6F9R2OnT4FDGfoQ4qdJbiPEx
         UzDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321574; x=1798926374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXqLOl8SAoOVy0CO1Mv9MmwXgHSSvW5iQWTTXzf4EQs=;
        b=WGuCIzt535b3yZk4civwV2BjV5KiDGpMrYgnXv7MzIkv4QQZuP+I140ZxVGbTY7l/w
         7+6U1sCNERUGa9fQG4KH2/DhdpgvC/asovYG4DNRAUklwyr+A+hf2pZBWel945cCbXKV
         nf8ALVqUfvzyq9B5+m+iESmpb1PnIbY0IXosUsINkCgKdyTwhBRx7z1m2HS0jedqYE5F
         spJxAuzEurKZYRklmmpe4faHBHLv6KH4FZRq2jEdgFYl9ZW3tJALtigBLFBxjD9siziJ
         +Ywv+SA22sV+aQT2nSpVhCHl95acenPqB/nu9jRt5qByMVzbSEKeq/U0F8wD/mk9/r0T
         d77A==
X-Gm-Message-State: AB4q+uGEZVB6HkC3lrr/DsYnG9OhI/P0IVaSguK8Hb8vY0tT4Jgl6RzO
	6lOtYzXrir7uVO2yS4lH6x3PnyOHbl9bclKfzdXvs3skaG+5ZEawNOPp
X-Gm-Gg: AZFdTZd+/8tSTbiHdENX8umMeRG3PM62cI0hMlYQWuohKWvWRCTeHxihXT4/o0mxxUM
	BtNi7rMUzqfoIFHzoyV4uN17rr6cphCva+qcfMhdP5D6FNCwWzMuPg1rQD0rLJEAKDzZRRdF6ko
	JqSmHluiK+6d/Ac2YA7SHwnMCp+iDTPRSpEeddkNsMzOfuNbz+PPBz/9bFT4rwOlrS0sJJ5diYE
	3FxWJm7Gm3YOqNAJifVuHhYc+tt3tydDXaeFeMyckJZC8Y9TlXNN66vJw0NlG3BIpJdbQQtvNYU
	YXlUU7OXIb9KsoKOzpklzw54AEdp1xUY63kJUi86fOsBUPk73kU9vAc8VnOg3qmwYELLCudB94+
	sfglEEdklXh03/D1e6IiAoXfexabYXY7JpL1Sgu857+S/w9l1zmtNXuRBF7fEK0DHhXJ/RZeQ+w
	bqIm9+IccuKyoqra4+SbZYYfE1kPsz54Otdr0/a3do+cHJe9U9kF6oKQEiPLEBQYx2YAczVR087
	Ffd0y0VLiBpxpKd4O97gxq7Sks/qhnZBauYBBxeOhs3/cW68xXeYD4X1C25v7gGpkVU31VEh+ga
	fsAbQxgZfM+LZtwkgUrGpnijORty7YPp6CorGV1BI9dABuAqbYKMifKbgLD9UbJ/7TTlD0574+J
	d2Ckp+EOhmnBw9hgWm4GnOK2YzYI=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdcf8a0e7dmr246763565e9.16.1798321573777;
        Sat, 26 Dec 2026 13:46:13 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm48934374f8f.19.2026.12.26.13.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:13 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 06/13] wifi: rtw88: sdio: implement flush_queues HCI callback
Date: Sat, 26 Dec 2026 22:45:56 +0100
Message-ID: <20261226214603.244693-5-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Implement .flush_queues in rtw_sdio_ops so mac80211 flush requests
properly drop or drain queued SDIO TX frames instead of returning early.

Extract the drop path into rtw_sdio_drop_tx_queues(), which cancels
tx_handler_data->work, frees SKBs on the selected TX queues, wakes any
stopped mac80211 AC queues, and reschedules the TX worker if non-dropped
queues still have pending frames.

When draining, always call flush_delayed_work() before checking whether
the selected queues are empty so frames already dequeued by an active
worker cannot race with completion. If the 100 ms retry deadline expires
(e.g. when an active worker pass such as the 8723bs OQT poll runs long),
warn, cancel the worker, and drop the remaining frames via
rtw_sdio_drop_tx_queues() so nothing is transmitted across a channel or
key change.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/sdio.c | 121 ++++++++++++++++++++++
 1 file changed, 121 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/sdio.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 3742afcebaa5..a42836924eda 100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -1712,9 +1712,130 @@ static void rtw_sdio_declaim(struct rtw_dev *rtwdev,
 	sdio_release_host(sdio_func);
 }
 
+static void rtw_sdio_drop_tx_queues(struct rtw_dev *rtwdev, u32 queues,
+				    u32 sdio_queues)
+{
+	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
+	struct sk_buff *skb;
+	bool pending = false;
+	bool running;
+	int q, i;
+
+	cancel_delayed_work_sync(&rtwsdio->tx_handler_data->work);
+
+	for (q = 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
+		if (!(sdio_queues & BIT(q)))
+			continue;
+		while ((skb = skb_dequeue(&rtwsdio->tx_queue[q])))
+			ieee80211_free_txskb(rtwdev->hw, skb);
+	}
+
+	for (i = 0; i < IEEE80211_NUM_ACS; i++) {
+		if (!(queues & BIT(i)))
+			continue;
+		q = rtw_tx_ac_to_hwq(i);
+		scoped_guard(spinlock_irqsave, &rtwsdio->tx_queue[q].lock) {
+			if (rtwsdio->tx_queue_stopped[q]) {
+				rtwsdio->tx_queue_stopped[q] = false;
+				ieee80211_wake_queue(rtwdev->hw, i);
+			}
+		}
+	}
+
+	for (q = 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
+		if (!(sdio_queues & BIT(q)) &&
+		    !skb_queue_empty(&rtwsdio->tx_queue[q])) {
+			pending = true;
+			break;
+		}
+	}
+
+	scoped_guard(mutex, &rtwsdio->irq_lock) {
+		running = rtwsdio->running;
+	}
+
+	if (pending && running)
+		queue_delayed_work(rtwsdio->txwq,
+				   &rtwsdio->tx_handler_data->work, 0);
+}
+
+static void rtw_sdio_flush_queues(struct rtw_dev *rtwdev, u32 queues, bool drop)
+{
+	struct rtw_sdio *rtwsdio = (struct rtw_sdio *)rtwdev->priv;
+	unsigned long deadline;
+	u32 sdio_queues = 0;
+	bool running;
+	int q, i;
+
+	if (queues == BIT(rtwdev->hw->queues) - 1) {
+		for (i = 0; i < RTK_MAX_TX_QUEUE_NUM; i++) {
+			if (i == RTW_TX_QUEUE_BCN || i == RTW_TX_QUEUE_H2C ||
+			    i == RTW_TX_QUEUE_HI0)
+				continue;
+			sdio_queues |= BIT(i);
+		}
+	} else {
+		for (i = 0; i < IEEE80211_NUM_ACS; i++) {
+			if (queues & BIT(i))
+				sdio_queues |= BIT(rtw_tx_ac_to_hwq(i));
+		}
+	}
+
+	if (drop) {
+		rtw_sdio_drop_tx_queues(rtwdev, queues, sdio_queues);
+		return;
+	}
+
+	deadline = jiffies + msecs_to_jiffies(100);
+	while (true) {
+		bool pending = false;
+
+		scoped_guard(mutex, &rtwsdio->irq_lock) {
+			running = rtwsdio->running;
+		}
+		if (!running)
+			return;
+
+		for (q = 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
+			if ((sdio_queues & BIT(q)) &&
+			    !skb_queue_empty(&rtwsdio->tx_queue[q])) {
+				pending = true;
+				break;
+			}
+		}
+
+		if (pending &&
+		    !delayed_work_pending(&rtwsdio->tx_handler_data->work))
+			queue_delayed_work(rtwsdio->txwq,
+					   &rtwsdio->tx_handler_data->work, 0);
+		flush_delayed_work(&rtwsdio->tx_handler_data->work);
+
+		pending = false;
+		for (q = 0; q < RTK_MAX_TX_QUEUE_NUM; q++) {
+			if ((sdio_queues & BIT(q)) &&
+			    !skb_queue_empty(&rtwsdio->tx_queue[q])) {
+				pending = true;
+				break;
+			}
+		}
+		if (!pending)
+			return;
+
+		if (time_after_eq(jiffies, deadline)) {
+			rtw_warn(rtwdev,
+				 "failed to flush sdio tx queues, dropping remaining frames\n");
+			rtw_sdio_drop_tx_queues(rtwdev, queues, sdio_queues);
+			return;
+		}
+
+		usleep_range(1000, 2000);
+	}
+}
+
 static const struct rtw_hci_ops rtw_sdio_ops = {
 	.tx_write = rtw_sdio_tx_write,
 	.tx_kick_off = rtw_sdio_tx_kick_off,
+	.flush_queues = rtw_sdio_flush_queues,
 	.setup = rtw_sdio_setup,
 	.start = rtw_sdio_start,
 	.stop = rtw_sdio_stop,
-- 
2.56.1

