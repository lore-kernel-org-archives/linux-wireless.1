Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861805;
	b=XxR+C+tLvSIBziTFUqIcwfPsLYIuLVemxczgbdRe5DfxBhJKgtTTwhv2ujuiylA4QxCJ
	 6YB2yUZsVypFN7vLkwAVTSewV3S4ssELeEkLLuQYkjDSir/UXQGT+nAAhEt/AtRKagPpo
	 cglD3HQ40yKThPVCSbeUp+x37Kz0bQarD1J+PYcPcV+rHiPrMzNC/NJBlHKk4Wse3dpCa
	 9UgoYH6PDhp9+zNPbuNhS4u0LWXbx6Lb2PxBxbrKAd7YNDlaYGOKFii27+YF0h7o57GWY
	 ss8VLkATCPfBX0fNV7k/MwWWlNMaEQ41nMAafVofje1MjQ1Fkv79wn5iC2rk12zK/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
	b=3qI2aBij1Yaojk90WiPjQ3IhvaZ1Zg4txds6QMcVkq4O1lpvBfUQ8mIQYY4B+3orWn+n
	 oKXBpOUWVMu5753p2cGZ2dnM2O2PCgoopgVSMicdy8NV6CEtgkH3MPT/IZs9JjeF5d1yz
	 QX+L0Dzd9BJ9Dth98PxwhqzcC7ErcHlz8hrQi592YfEyjLVmCw3BSq9elv/YGV/b2D+P9
	 CCOShDvIrp3aL7H4EBi4Tz39RG49i8DdRp0Ps/iopDxjOjqmVLMoTgUTmljWuMrt7PVqe
	 89kAxCEpNbD33JcarI1rmBP18u/OjD+NTfzLfehwTuJlBTNbKe1fZCJpAGftrKPC6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtNSdyHw;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC7D606A336
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC7D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtNSdyHw
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3869f03af6aso480744eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861804; x=1797466604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=vtNSdyHw063hD3Q7KIxJ5gNux86b2CHeLp4LOYweI8eYrCz/0rMBk1dqnQQMiTBNxM
         RfdQzHMbsI5fYFYfg5Rrabuw6SPP5LIeu5tUMSrPIFyls3Zo/6g1Ab3cZ32g1++wQcQs
         sMprLk80XxRkYdk4+fs1EUABqse8aJxeWJkNjW49tnaYNIZYjzAA6s3eDQB4/4VzZSKe
         Jkh5EXqha7FfNfR51v1irrGWWr5Ez08RfzboXa55Ffy5cMZ6vg8ZP/9Nu34Hrg9ALcyt
         GGumD8M9ZlUff/057PZJNUt9gVMFnGM+s6oui00+mqtTwCGF3WZ6EnjFLgPHjHjPPAJe
         hUlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861804; x=1797466604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=xPNxULJ6RpH7woz9LG3X1Ufb7GRzOIDAXSQeOwcolyU+OtHTxjrQYczM61VxSw3Yl3
         k74ZqIyg6EeyagtI0B8g5yBhOIcCN+cwxtAjfFBdFxbMnhUKPLlXRUvdeVMyj+yLDbG6
         GpxP+Luxk0Z7wXWppil42e4h/+1M90gtmrxfiuXIg6N5c1lQk//vAvmzPKJaAHJ9BKl3
         LyfsXQuxUwAQW/QNZaR3WqYr+5oC3J7ggEL0A1goxCkDD8m81ZUS73bbYdpNrOnyDpCZ
         xHi0F73oxLmA6W2T5I5pPu7JTFS7zWMfCxNuTN3hL2bG7+918c1cZdktWeaVLEgf7mcP
         GLKQ==
X-Forwarded-Encrypted: i=1; AL+hErHR6NEdh4/ub+HXOIi/6NV5xRUw8yKocwSZHDA8eL5aMFpkTKGLECjtsz+aMu+K1FN8dihzCffVF1TRRkyetg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTUMuPWDPZMAoqInmHZsfwq5RX6sW9h8JVatUqZhr6hQuj19FT
	5wU0zZO4lsVE4u2ksAnm5I1A1K3b7YurSvehxDdz2zru54BRctR9bTcM
X-Gm-Gg: AZFdTZeADKhWsIRgGPdNSPeZ+6UneBVixnOpXdcJOeTj+AOzIcaHm5F6vUFV2K2T6CU
	+Ser3D7DtH2MXDBAlbE6tXWmD7prPKJ5D3Dk/3nJlkPP+TrWLmGxSTR1wEvmQJjOJeEkh17NTrO
	s6B2MlZxQAdtEht/FsQ4ouXPh1LjNU6w5VmstCE0kVmeZc3G3N2QUwuYe3mihD7nlY1XsXHFbeF
	KbDYCeKi7yCH97eOj/DVrLSlx21kUpCb/Y2TSi8PfshOlu01KayVBHaoGSqRcjX/tKqvJZDLV9r
	vTdTRDPlGMe/jU+pZhC+U8buW3JJKqcGunwcY68/uv5UXTXXThzzB9ltKAV2EfEzz8lkmy/QCVR
	sJ1anDlX4s3HB84QnzK3mM8iITztB5lR+T9BKmI7kC+Xz+9npM9JpRgikWwlMgcrD/QC2jrrfTQ
	zNYufu0GW6z+EadGqDTtsFUpSR7bjviKuiv16EPvPkJlUhMvDq9UXKL1nqwoq85lE3BwJYLotiB
	nsT0xbwcjC8yMlZWwhoog2H67rw90crbucaQWlm+QkISiqDOOLbtiXLMT4kaXIh1Vr6uOC1KW5M
	dPg+pzZP8bBEJQt4riq8pgX9NaWqt+ZCKLybBZAPhhTo2fxC3vgpYyW638e6x8PsLAhNxVnoJLT
	4SsPxE5Y/nLuQaYmZIozbuVgtqNar8CHAcFEYPCR4UmAqKX7j94edvn9oqx0QbJ4Ynu4wC/SC18
	3eBawZ+w3n/xJ8AZAlHPrZ3X4=
X-Received: by 2002:a05:7301:f30:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389cc94a3bamr1087891eec.0.1796861803764;
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 3/9] wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
Date: Wed,  9 Dec 2026 16:16:13 -0800
Message-ID: <20261210001619.110708-4-rosenp@gmail.com>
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

mt76x02 puts frames with a tx status packet id that belong to a block
ack session, in practice the rate control probes, on the management
queue instead of the EDCA queue, so that they aren't aggregated with
other traffic and go out at the probing rate. They then overtake the
frames queued before them, which was meant to be fixed up by the
receiver's reordering.

That only works while a probe overtakes fewer frames than the receiver's
block ack window. At low rates, and in particular on USB with its deep
hardware queues, a probe goes out more than 64 sequence numbers ahead of
the oldest queued frame. The receiver moves its window to the probe and
drops the frames that arrive after it as old, answering their A-MPDUs
with empty block acks while the hardware retries them until it gives
up. TCP sees every one of them as lost.

On an MT7612U AP sending TCP to an Intel AC 3168 at 5 GHz, HT20 MCS 7,
an air capture showed a single frame at a higher MCS (a probe) every
few hundred frames, 80 or so sequence numbers ahead, followed by up to
half of the block acks being empty. The same client got 53 Mbit/s with
no retransmissions from a b43 AP in the same place, and 7-15 Mbit/s with
400-650 retransmissions from the MT7612U, with 0.5 s ping latency under
load.

Keep the probes on the EDCA queue. The TXWI already sets a block ack
window of 0 for them, which stops the hardware from aggregating them,
and their TXWI carries the probing rate either way.

With this, on the same setup:
- HT20 to the Intel client: 38-41 Mbit/s, 0-1 retransmissions, ping
  p95 under load 49-69 ms instead of 270-600 ms
- VHT80 to the Intel client: 124-151 Mbit/s instead of 35-68 Mbit/s,
  ping p95 15-29 ms instead of 300-1100 ms
- HT20 to a b43 client: no retransmissions instead of 300-430
- as a client of an ath11k AP (VHT80): unchanged throughput (255-272
  Mbit/s TCP up), with no retransmissions instead of 60-130

Only the USB variant was tested; mt76x02_tx_prepare_skb() for MT76x2e
and MT76x0e had the same condition and gets the same change.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c     | 4 ----
 drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c | 3 +--
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
index 301b43180006..3b40a8ff587a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
@@ -142,7 +142,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)tx_info->skb->data;
 	struct mt76x02_txwi *txwi = txwi_ptr;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	int hdrlen, len, pid, qsel = MT_QSEL_EDCA;
 
 	if (qid == MT_TXQ_PSD && wcid && wcid->idx < 128)
@@ -163,9 +162,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 
 	txwi->pktid = pid;
 
-	if (mt76_is_skb_pktid(pid) && ampdu)
-		qsel = MT_QSEL_MGMT;
-
 	tx_info->info = FIELD_PREP(MT_TXD_INFO_QSEL, qsel) |
 			MT_TXD_INFO_80211;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a28a8cc1338..a2e54a9abf4e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -69,7 +69,6 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	int pid, len = tx_info->skb->len, ep = dev->mphy.q_tx[qid]->ep;
 	struct mt76x02_txwi *txwi;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	enum mt76_qsel qsel;
 	u32 flags;
 	int err;
@@ -91,7 +90,7 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 
 	txwi->pktid = pid;
 
-	if ((mt76_is_skb_pktid(pid) && ampdu) || ep == MT_EP_OUT_HCCA)
+	if (ep == MT_EP_OUT_HCCA)
 		qsel = MT_QSEL_MGMT;
 	else
 		qsel = MT_QSEL_EDCA;
-- 
2.56.1

