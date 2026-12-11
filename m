Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953773;
	b=pmesO2Likv0kHM4jwwSzDv4M3PA2AgEU9Dm0U3K3TvN8Nymj26HvExsCi9O7pioXgWWx
	 2qrCiwsSr8QeXOPTVFlGmc43Fis2ADD0ffF04Prouv328RP0lf4a6kIZu56sPHWBU5a9M
	 sesYvUeU2n/9DskwJBJ9SmEDsPX9NDsBs6S7sZFbBQKkK2nnQxICVIrVhVvlred0P5sxu
	 IqctRx+Img2g5YDh7CojbNa/Ok6JMZjdWF9AW6H3h5n8w2MiUQXIusIi4LDL0tZJAa28S
	 /YoUOEngYDIMJyJJYQERh7wmFMXYY9cu59XmsvQCysPqx5T+mAdC96Aeq7ZnK0nQkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
	b=XfOjvpqSSHIuDyIAsqIhU81qO5HJJHxEwngysc074Cvq5evZEFKKeyeed8Mxi/1BZ68W
	 du10dKjm70je6F4qK/+BDvRZmfGtxmVS3mThYd353s9e/jph7Ob0wOK8A7djAjuJTRrU+
	 cwGsIvXUiUEwDn+734twLwcLArM6VawT7O3wnleWaoGkLfA9PD2jIl9cRqUQ7HFVgiMvD
	 tfHB7b05HMpr5XRJiE4uDhg0A2pehPbSWkuwOr5U7lkTgUNZBREvfYTK6LgFMmRM1gpNC
	 cEJU6NZ9Q/outrOz+JDDcS6sAfWt7btB0U74TgyGtZaQZp5mEOxLLFm65+6u7xCEEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQHPte0E;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA936606A327
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA936606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQHPte0E
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so530218eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953772; x=1797558572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
        b=UQHPte0EqTW08EMGRhIF/1Qvp+tiOGgWRLP5H3l4/nPpEY9jKH99as4p8vqhggJKpK
         hbYvjbmQYbhwWhlR2BVwW1fOX1w8+MhSiZyPyCYJiq8oCK9Q6bhZrur2XCc3RjqIir07
         OQuIBxk+sq4NXORv7qmzQhFy8p3/VA6ODoz3tB7mM5lX0zWxeOXkgE84/riIktVucUju
         1VrARcM9l7MHnuLMxxa+PY4kCtKboYdjkZR3MuTWclSE+Tv6JjFozAbYLgi5iAamWKRK
         UTZPmBpuiXFW22euT4aHRxmpzAjN3JT/v8Twud+Fdp6EWc+1aY3eDyNvYJAG7ZG/Wc1w
         9ypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953772; x=1797558572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
        b=fl2jQu7DRHlePQTPDy8mXAbNwSb7cJYL37eABaIGSEgNIhnC4Ct63NgrrjS4xN2udu
         yAnd+oR8TjtGTiy8XZHJSZoRtnfdAXjzdQDyI1zU9lgRZKeC2jDkYoBnmIFkkg5+B5HJ
         Htj8YbsvOKRdkm3gQY59PqVqb0flkkrjsbbRpJREqmgZcl7nIS++y2EuJf/qh+60gxQ2
         KBQmjxtqriHHWszEoX6S/FSVJ9Ghek81/SXuC8mZwg0KA0fJFcY1At5pp2Vt4vyGXvyB
         KCAI1Hm5fbY/Zi4nHNu9DU6NKiQ5aI6W0tgliiITquEgffZCwUXl37A1rLjaSEk/Leg9
         lT0g==
X-Forwarded-Encrypted: i=1; AL+hErG8QXnikyAm2wPpdtjBO2iXm44+ABxu/3KpKve/xxV+03WOExCifHHQqgqKSMrj7w/Nyy9BUOoHllhY0DAFuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpaXj6Em+FMMkVwttBTsJzO2N3d+dFAfDa2kNCKjpw244RrKWA
	3P8fQ3nw6Js64PgM/ZPhBi8xi8ohFV1l9eQBNW3hz/QARHx0wGL9dC+A
X-Gm-Gg: AZFdTZeeglhHVkg3czaiwXvEebb+dpjXznjISI0FT5tRnDn1/KyNdl0QfhC+6iIaF7q
	+ivKHg2Mgo8+qM9b49gAjAsLAeYEUg6SqRi8meR2Sy0nsHTbz5jGPY+fBLwTsuamKwMbAbHUsBj
	Z7n4bI7IhHVn+IcdKen8NW1cNTKOu9rzRcLMOqsnPkWrseLOiy/sMAHpFLttLAc5/EGQ/rNFgVl
	FRSqCSg3mfFXl/yvgONHgrq6Ey7xt3qEuhsvQPnggZmWl6n4gqSK1/PcdarDLGxd/mfYeHmGrFf
	75KBdGxbXM1eB8CELeJVqejYlvltUK5DY2ZN3qrarU7/zpi7Wke4HngknKwuUc9E6EQ+S9bNFh3
	oYMyMa1UHlTMNWlHHmG8G52/btPeN7OGSA0rq4vZ3cPRCkntxVIBgldt8slWykUXc6t9hzKRoJI
	OVYH3ygO8E8SLaCzd29HVfewxdcjhr4cXHe01LxL15CI+Tc/wl635kcd2RxngQVeP1ERTE9lXAF
	obUE/yFz68UjWBnirKSiaAJY5l3k/p8bFOFiYhERdXHdMFcj0PY8VxYVAEbeZs3wwD/PE3kQv83
	qjfLzgzvNvMOx3d/JpxM0DVsMEyNsPlMTRyT
X-Received: by 2002:a05:7300:ec01:b0:373:5561:8d06 with SMTP id 5a478bee46e88-389e36af0c8mr1180385eec.37.1796953771888;
        Thu, 10 Dec 2026 17:49:31 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77968e2sm430341eec.16.2026.12.10.17.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:31 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: dma: avoid reclaiming unread TX descriptors on reg error
Date: Thu, 10 Dec 2026 17:49:26 -0800
Message-ID: <20261211014926.2957850-1-yyh94306@gmail.com>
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

In mt76_dma_tx_cleanup(), passing -1 as the fallback to
mt76_dma_read_dma_idx() when flush is false collides with the flush
sentinel (-1). When a hardware DMA index read returns an out-of-range
value (such as ~0U on bus/AER or NPU regmap read error), the cleanup
loop treats every queued descriptor as completed and reclaims live
in-flight TX frames.

Pass q->tail as the non-flush fallback at both mt76_dma_read_dma_idx()
call sites, matching the RX path in dma.c.

Fixes: 915672c5ae32 ("wifi: mt76: mt7921: Add PCIe AER handler support to prevent system crash")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f3..67135c3 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -432,7 +432,7 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 	if (flush)
 		last = -1;
 	else
-		last = mt76_dma_read_dma_idx(q, -1);
+		last = mt76_dma_read_dma_idx(q, q->tail);
 
 	while (q->queued > 0 && q->tail != last) {
 		mt76_dma_tx_cleanup_idx(dev, q, q->tail, &entry);
@@ -445,7 +445,7 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 		}
 
 		if (!flush && q->tail == last)
-			last = mt76_dma_read_dma_idx(q, -1);
+			last = mt76_dma_read_dma_idx(q, q->tail);
 	}
 	spin_unlock_bh(&q->cleanup_lock);
 
-- 
2.43.0

