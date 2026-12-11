Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951113;
	b=QSUAy/Jgc8DSqcJo3ZCl+8Za4ja2QKbGkHCtGfta2ra9pOyopEAVhxZYlH42XQwzwfqC
	 QtD4X+JT1D81eQKCLLZy8M0krZNPiWPuFP5fmXuXoVSr+2w/x/rBGvtRNYQRe0PWhs9d+
	 FKjhS1jgYQogy2bGVMa8Gwr0M2CAC09kfo/yU9/65asN9btkftrjVYRHGqQspNuwZ/JDK
	 RZCP86rndojpkfxj3GnhrAveFT4PJ9d039/ucMlBTdT1sXS751eKXUHqT1fSikD6dabMZ
	 037zSPZfKVx1/nSwhj7F9wPLtV+GvCvKcvZGTbnfsi5teuCqD2r6skdaZssQHbPKNiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
	b=lHJbJRzIXtQlWgtCaED2/3Cx5tdsc5eti0q5KsTj5T53J8z4cqrGDDEKQ3glBwvF9bUW
	 wTfsXjSdSHvT+l+9uZe6zUwhMb023fpe8gmzQ3Mkf+hjviLQFjHdnttj7uQMjNpad0ddR
	 9mvMsHJIY4+LbH4ew+2UfS3D8Vc6V2YPk1bNt3PKX3yw/kIgr4Mt61dIjHh/GPrGYnSuE
	 rpWacFcdcv9lWhRvzksUk1ppP7Z7JtrpNstaBPVyIfagZDmTuNWXp7Q353/ZI9KA+XsPQ
	 yPkT5QdVDqI972/b7bM9U1oiO8IOes9aE+JQpBW57j48OcTmXdGg/EocrWU/OtGSI1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxdBx4jo;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C94B606A681
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C94B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxdBx4jo
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so29045a12.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951113; x=1797555913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
        b=gxdBx4jobZtgwxFMtY4UHA1F+b89EsZn37zXzEf176vycnEHHwF0+rr+w/iSY5MwMd
         hgPjh8UFxPecSl5iIwCKT1MoR9ZYphcHo/Lq7bTzaWz/zuMp+xgEQmlfO77TEaq13/Vn
         NWGNqR7XS1cQEHGjxYKkC+XP4QTDW+TNC+zWjcVMMUDygM8eXWU9GgReQE1ubdvysfti
         8yAuhgTj096Ay9eqEEqzuEmYSA4rDJbGLZkQEMi7xkAlzyIOi0IRBj/NYeRaRrJ1KpKY
         /ReCczKazrLY7fXD8kMG2911IIJcrfKaNs/stCVz0oUIxFAG71rIEQ6Uvhvilh1GbaJ0
         6/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951113; x=1797555913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yhf9e64Tuuex9+n8fq0/CD0nTXr9WKgLGbUzrZvy2Q=;
        b=nwBMNl0LTtjs8b6QDDk/o9ImzamofJb2sjOqCQEfwUCtanhLLDluzxSGXkNYj5rXTB
         lKLOYHPJ3NZy4qpi2KhS6QfjZzl7Kk7xEmuJ2jANJt87WZIKrFEz6UdJaUmd58uvQaGg
         vKmFaxFf4xXTC0XBRoM2ZcdmL1s+PLAhEQslKf8DNTASG9WgZHoXadSls9rp3RB7DqJb
         Yd/VrEZQg8KYLqnQXqhgiNy0arMbrRDpzsMEdMLNjAsNAaOGGWyplDS/pWHk+C7ezHQm
         b1jHDN22BBNculwGoViiqm62h4B8c9TAcfGHsUESaBqHYtjdwR/s6lVbKDNtLnenVB7C
         UjiQ==
X-Forwarded-Encrypted: i=1; AL+hErEXxSIewEwdH8pJkBOsHvdPGbTEq0IODeCc9UGdjm26jA5RpJ4f93/CtnYHxECgZabj603Fa9cXFTn4Z4OEog==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GV3A9OKWrxwiJLN9jxfc6gKCRSTOGYrGuQ9i02ZKkuLe1Q6BK
	MjW+Dp5w+uhzkyjK9D6loz2XuYYPL+QmuiYFfNjLMrhVlo98Su4pwt2a
X-Gm-Gg: AZFdTZdRXCAXhwDaoaiLnBR/v2Hn7Nc3bqOgiaUaxZBCBta5g5YyiTNpZ96fO8lOjsD
	xhYC61Y3tm/5cCStqcwk7pfz/NyldOmRqZ4aM0gHMNQHLfBTaj7ZiHa4qfvZzyVd6ZF6QsKGsXi
	sGDroV6QpQWdNn84d3U/sEhWhewEdc6HDLyivgyG1rL1rHIREt0XG+B+sKObIG8H82ihFfENLoO
	UipTJ0HjlrCs/a1dpd1/LAI7ltwUqmifNMWle2SVCKxqBp4orFPMPfh1Kk3RMyLuAwWrG0WvYOm
	c+Fm1yn5LIEf6E4JFQjal8eYe95PFZDLejgW8MM46IVbE272A5AXHl7zLUMGlWjYOeoiMWf7Kbw
	KxqnL0mM9lFad31J3/o+m43x9PBU3u/JtZVh2+UNDva8fRxCCsOs3rrWm2YIF2DivRwzYDoV342
	XH+jcnbX9faNI0jCcw73EDlSWCZZz0TwbWrdfRgosR16m1U4iIUjtI0voaeY+raLap7+2F+1+uA
	xHpNpWeiFDlzyILnvGRTjKaBjVOrLA8PtzUJySjNgVCyQgyos2IbwIBDbrQgyqcSo+S7+By9/O9
	83JcFKWbuTqxUvznh1JHEq8uNvNy36Wg3sw9TwgwvLalLiwQcl/RWu6VmeFOg0Mu9lWE//cvcMy
	sncX/E0eww5Pdam7vaIDx1z3klVPejbYEtyf8dfSKu63wBfUvzDYpXWkc1qjgqe431EaIO2sgIM
	zkWbyC2Vdc+dORBWKSP0HqwGL+xwJ1OQ+qa1Uf6J4=
X-Received: by 2002:a05:6a20:7491:b0:3f9:20d7:984a with SMTP id adf61e73a8af0-41f2ed7c86cmr949626637.13.1796951112482;
        Thu, 10 Dec 2026 17:05:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:12 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 1/8] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Thu, 10 Dec 2026 17:04:58 -0800
Message-ID: <20261211010505.625785-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
their WCID and marks them for block ack reordering. mt76 reorders them
before mac80211 sees the flag, so a sequence number from a corrupted
frame moves the reorder window and makes the good frames after it look
old.

Don't look up the station for frames with a bad FCS, and don't mark
frames without a station for reordering. Clear status->wcid for them
explicitly: on PCIe, mt76_dma_rx_process() stores the DMA descriptor
info at the start of skb->cb, where status->wcid lives.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: aee5b8cf2477 ("mt76: implement A-MPDU rx reordering in the driver code")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..619b9afd160b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,20 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
-	wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
-	sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
-	status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	/*
+	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
+	 * interfaces. Keep them away from the station and its block ack
+	 * reordering: a sequence number from a corrupted frame moves the
+	 * reorder window and makes the good frames after it look old.
+	 * status->wcid must still be cleared: on PCIe, the start of skb->cb
+	 * holds the DMA descriptor info that mt76_dma_rx_process() put there.
+	 */
+	status->wcid = NULL;
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +858,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1

