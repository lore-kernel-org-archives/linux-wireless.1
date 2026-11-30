Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060063;
	b=ThzMcAYKTgBUvMidtYXUMMRwIsddZsPWAUUc10epJi4w1COfdWUOp/BBIXmi4IQ2jWUE
	 G5dBGtA6c3WsmdDBYxNjmUj+GYNJL9XidOmr+OCoCJKmkcDe/8SEjHaBbJmFi3N2IzSN1
	 sUYKSUdqUpE82wOYro4D6UKGPGXs8PBKXBKvcq4bDWTI3AT/O4QthyMPh45C5k4pIQHWp
	 NFTLU4Ok6hbhy0ny66FPMf8GAq1f/al1xjOQR4Zw1BBbtkSHWuK6LFttUWgRNmATa4oWc
	 zpRyn/kZ+Fa3DPFNASpmCEiKQdKfQPtMsAmpJpIglBHcrEcra88Q5Cfq0WazSYL82Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=J9ctcuRWM9CeJOwHrPRYmvfhLOdulAoA1eAmdEJJM1U=;
	b=3H0J5kRKGPfQgB92My7pWnPdXCMD5yNbr0WXhCZroHu8v+ivO8NeDmsJ27zK9GeuNGr/
	 hTcvzJyq6OxyN939MFpSRfYurBL4YdhRCH79S07kKy3BXQRcPxTTbxwTQQbyGDWVuUSXE
	 cuFZXGLhJB1jt229z+WiakflKzMHuqG8TmEda8crXQOPJoa30S3MojtuWMDsVIWemkxEq
	 uJ/wC9BqbsptTP8cI//oZsVrl/gzcQNfyZ/8C0+G5oK0tAQQroPXqoynlZpQR9HuCC9BP
	 66Un+qbA3JxNb973TpiUjegY0Abv3bFY4yzi7yNP36BZHmJOciYgNUNR142/7ssvYsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaFYU8cu;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E157B606A336
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 17:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E157B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaFYU8cu
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f8b7b943so3896893a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060062; x=1796664862; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9ctcuRWM9CeJOwHrPRYmvfhLOdulAoA1eAmdEJJM1U=;
        b=IaFYU8cuA6zjmWQIbI63rC3pSF2D8sq8UwO4UPQz+xdHMG3eZIX5qVVQPQMF3K7E5k
         Cnaq7uaydkc0oq+5tWvRwUc6OayubZRx0F/jn+u7BiMNkiO+BBNtaD/YK2WlSaZ/NmFJ
         AmWYHa+0BkGxAig26R13kwN3fOJT9gzWwK2hKfb2AZeGAUzUP1wLyYwwqNyt15KJMtP9
         qnHDYEyO1vACUJxuw5Us4UtWlynU1wErZyJbRYPkCU4PUXTNneS8EN4/cby/QGno8qQX
         lSz0DsxpoZvJopBAbTrpp7USXMivq3ustf5i3jb1SRcR6PBEdPsxfeP1y1rKhAAPx3Nn
         vpKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060062; x=1796664862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9ctcuRWM9CeJOwHrPRYmvfhLOdulAoA1eAmdEJJM1U=;
        b=OH4Mhqw2Vp4/jK+quVGyBEv65qBq/2rr3WwvQkOlfrLYefTQBbGhdEgMLjqrw73Cei
         ATEszBY/Aky9qBPE2tAl9mfPZyy3yRdAWQzdv8JARYgE0zvvbkzGX4A5jj7zoiSCU7QL
         6TvKoRx7yHuNZ2HpMkBbJ5FYLqDuIK0xW8hqdleEg0VcEv1ex7ngPMOsECzXXAMoW4Q+
         3FH2DCt3RpH4/RuQTcp9FXpDLQLjEHMCDqexnirMaHoJtD+lJ7k/tpb3tHTh2zWSFFLi
         1ZETuNH/1IrFOOlVPQTApo4j67f74g5cAPdZPgCSWGNGekwn/XeoFIbVhod3iWb5pTww
         tcMA==
X-Gm-Message-State: APuU4Z8AdQA/y7KDPhUBuHO+sfgs9wnWG89Lo9Fy+qzBiLdIAorZIxrN
	uPfgDLGUZv9V31NPO7tQDjdIZx/OoDWxHaiwr2rDoyAuuKBe+t1xZZnX
X-Gm-Gg: AZFdTZc6fS4B35uKITq+GoHyLKSA6F0wb68/0ynYJQ8Ctu5Xlg+vTTB42Fw+lDKS4RH
	px9vC8jRyAYAyyyvrzwDC++wIBQ/Yr7HoiyAi11B41sf3sU2kkRDV2HuA5nNLrAvUbvoqtTCE4f
	wvNsHiCCxBYBBu3XhDN1TxyPljBjioR0Nqx69SDToPae9Zbnnh5/Evg5esWvdvz4cZMTdLfREPQ
	4PTRTlnk/kYvcFBLexGLQFpOTuccCfxMhc1pOU1rR30XG7urL4s8GzlB4LEdoX6CJxb8TdnjPIP
	Efu5dSyYAdQQ5CmATZrHHtLSUUCtF2PSkXTYP6Ju+SUcv00xY9k7+4m6bsY7qKJHrf+NL12cnyi
	3zN29oOym2RKYnk3/OOi79WkN16s+SO9W2taFTEDxlqBrhGQA9fFakJrvV4zZhdsdVDIU+a5XBc
	ZAyGGJ8shjr4ffxs8NUlBSLr0hjlP2NdFpCJkJmdPtcZroDECmJ5Cb84DPE0rleNCFaoNprGUws
	9oppWqUAXwb3nBKz6HAjjyNfSgEM4+zL3Fx9RBxI+NReZQQzmH/LmcLWbrJ22KfyC+cYK2u547o
	EZBNqIzC+KY915Nv9D4uTT0Dh/W197BkyyVcUWoRK7oRd5LtDCtOmuyV91eXHjivabOhCq5H/UR
	ViMTq1Kh4Zsua6QoWJGw=
X-Received: by 2002:a05:6830:2705:b0:862:9f06:8663 with SMTP id 46e09a7af769-86315646d1bmr36652004a34.10.1796060061856;
        Mon, 30 Nov 2026 09:34:21 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:21 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:15 -0600
Subject: [PATCH 3/4] wifi: mt76: sdio: wake the status worker only for
 completed entries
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
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-3-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=2436;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=P9Myz755tjTtw8v/zG38fnU7F0IZEgbeFt+mmiQhezg=;
 b=cBjWKb0ircF8IksVph3wFNbKj0GSgM44wwm5hUy7mk6dtH+AXN+1tBH95G5gJe96FKcoPIInI
 CbZfCJMh0QeDAVpaRwYIYYC6qU8JOlIJehzZvjpwHWFKmhghn8WGino
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt76s_tx_run_queue() schedules the status worker at its end whether or
not it took anything off the queue. The txrx worker calls it for every
data queue and the MCU queue on each pass, and makes a pass for every
interrupt, so the status worker is woken on every pass and, on an idle
link, almost always finds nothing to do.

Schedule it only if the queue's first pointer moved, i.e. this call
marked entries done, also when the SDIO write fails afterwards. Entries
completed by an earlier call already scheduled it then. The loop stops
at q->head, so it can't move first by a whole ring and leave it
unchanged.

On an MT7663 SDIO module (mt7663s) on an idle link, the status worker
woke about 1100 times a second before and about 200 after.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/sdio_txrx.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/sdio_txrx.c b/drivers/net/wireless/mediatek/mt76/sdio_txrx.c
index 3f314e8e1e69..896d5060a558 100644
--- a/drivers/net/wireless/mediatek/mt76/sdio_txrx.c
+++ b/drivers/net/wireless/mediatek/mt76/sdio_txrx.c
@@ -247,6 +247,7 @@ static int mt76s_tx_run_queue(struct mt76_dev *dev, struct mt76_queue *q)
 	int err, nframes = 0, len = 0, pse_sz = 0, ple_sz = 0;
 	bool mcu = q == dev->q_mcu[MT_MCUQ_WM];
 	struct mt76_sdio *sdio = &dev->sdio;
+	u16 first = q->first;
 	u8 pad;
 
 	while (q->first != q->head) {
@@ -263,11 +264,11 @@ static int mt76s_tx_run_queue(struct mt76_dev *dev, struct mt76_queue *q)
 			err = __skb_grow(e->skb, roundup(e->skb->len,
 							 sdio->func->cur_blksize));
 			if (err)
-				return err;
+				goto out;
 			err = __mt76s_xmit_queue(dev, e->skb->data,
 						 e->skb->len);
 			if (err)
-				return err;
+				goto out;
 
 			goto next;
 		}
@@ -303,13 +304,16 @@ static int mt76s_tx_run_queue(struct mt76_dev *dev, struct mt76_queue *q)
 		memset(sdio->xmit_buf + len, 0, 4);
 		err = __mt76s_xmit_queue(dev, sdio->xmit_buf, len + 4);
 		if (err)
-			return err;
+			goto out;
 	}
 	mt76s_tx_update_quota(sdio, mcu, pse_sz, ple_sz);
+	err = nframes;
 
-	mt76_worker_schedule(&sdio->status_worker);
+out:
+	if (q->first != first)
+		mt76_worker_schedule(&sdio->status_worker);
 
-	return nframes;
+	return err;
 }
 
 void mt76s_txrx_worker(struct mt76_sdio *sdio)

-- 
2.56.1

