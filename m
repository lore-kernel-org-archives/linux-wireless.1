Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552145;
	b=wzyhZA5xyIPIoPTJDEj0CD1R4qoTa2brjQigvF6VzZ/vcHMBm1Wv1QU4R+OZ4cRMsalS
	 zB9x+vI3Ou6TxcKeDu6iQL/iSALNanYyTJvaV7LtDoohxQ9l9pIsDaLHBF08aAl25yzxO
	 zTXfZGdNcxGMYMvHVPevYDVrvFig2+ts9WWSpfh77Hc/Y0iXz//yciaiU9puK+qJ7P9u1
	 I8NbSVOiHpOJAHIZk855rVHerAmM21e89w4ytQDx/OnfsGWmGq2iTIjH/fSO+C1Uz0Woo
	 xBpLH3ncZb5u+/1kbGFvRmOz6uWR5AinqRfBD/RX8klNrHkHZorf7xvwzvTlNjbuKiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552145;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yhe2oGolcgNmdjyKqpSt+wIItJD362lpAVtmDKLseNs=;
	b=oN3jNXghx4FvRVzIIa3Irf4S4I3bya6AmXnZYAeT20cex7jQHUtxwgpY+k7o6h4XhAdN
	 nzoJ3mfzLx10uxpIP5YGJRpfGtdW4bOhbNUvuCQ+nxbXZcG6n7asJzRk0DJYocwSUDans
	 t8T6j2MfxvQxjd+Ipznu3Uf+qAhRmu+peS2el/mwBOY89Wm0aBADm+GmUJ2hkgrB76Bkl
	 0weue5Tbkc12pKAgTeTc7LyyOWMbchnu6PxOepKHUpeYo8tHlb6ezBe/8jkCbB6wTPdjd
	 rp1mMcNIlW1RjeJsMt6BOl17pifJbpX43cuUgTt3jj7GbdyXsVwXQInEqUl9Gme7RXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QERvbkUG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12598606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 10:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QERvbkUG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796552144;
	b=rFKcp+89OKRmMgd2G2wLBYI9RgboCrWFD2/hcDC7bob8Ga6UJtfhNK9+zlX0wE7kkhtr
	 J+xYSV4f5VeEkUAXszhfm6FV8tNs0WZPET0+AyIJGiXWuE7AHj1m6qvyeMLg7fLfJrZ1D
	 vOmWJqRB1rA8DmIXFhwCukGSuNvHJJWRbBIcEqiY49BsmTvua/P0bbd6uTTD+gzPQRBJw
	 1tLNCBmBMaEt9rYmi0KG6lWjmvQxf6aN8Y6LFdSTRkce2K1fXzEOg9PZK2MdbNryRITJ+
	 g/NBVHUkn/rVMgzNvVVdzpw6EMWFuB8lJ4tE/tGvvwhEDDUQdpe3DobyxRZ2MpcBJQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796552144;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yhe2oGolcgNmdjyKqpSt+wIItJD362lpAVtmDKLseNs=;
	b=Z8IYU+XLAZTaRxdtHtz80LJDaLkqaKinAYcuplCOXnAO/bPqBRrphspB5AbRQRiV2fs2
	 l5sd69NJh0XkM7PKyxHxK32lqDbrKoRctCUe9RzK5tMzS74m6uqLgM0ZLxWPEilifHMDt
	 gG1+5ilSq+YVYZ5Fvnr7NO7U7Hb5gyifbsr4epxpVsyo52CDJskCWoxdkY1ztd0OEd9bu
	 zzHteO2lJshRnjDrlH2AWLxQ8wsGtwZpwAcuZVxRGPVODFoBVqGYJ6PxsH0djaW11mbsJ
	 TGUI6fzfxodZdPHW6+/tEUARgyrgDOXsH+nNF8wgQLqoMjGByoa9WvP/mGWYP+qm+KQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23B761F0092B;
	Sun,  6 Dec 2026 10:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552144;
	bh=Yhe2oGolcgNmdjyKqpSt+wIItJD362lpAVtmDKLseNs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QERvbkUGVuzf1xv0zMiLo2sF9MNR1l4I8Hq8wps2DydlI2sN7WUm6xDs+jkq2hmNq
	 XJEafTGqxXdeCW4dcXZfk5T2HIPWOlL93QsG0d5Tss7t6TpQb84+VzJ83RDaJVUYds
	 eiVd4d5IudSucg8iA0+5W/ZaEFvTDPltMwwgWS9FSebGQucQ4b/v4gwK3kOa6eAO8B
	 NCvruMQgFaHPp3ckQ1mVQqwTapGITZy4wUuUOhWO0tlUQ0o3NJKVVlvtSxM1GHCmq2
	 WFx4XnnZD7RcABKwSP2BCrxl7e92BJw7iR6jax4qPSqLg7C0s/iTMIJU/LS1ZMexqx
	 rCI0zQd1Be+bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 751E7506EF;
	Sun,  6 Dec 2026 10:15:43 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 18:15:43 +0800
Subject: [PATCH rtw-next] wifi: rtlwifi: pci: reject oversized RX packets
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
Message-Id: <20261206-rtlwifi-pci-rx-len-v1-1-b42986e5ba4f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAM41FWsC/22MwQrCMBBEf6Xs2YUm0qL+inhI1q1dKbFsUhso/
 XcTvXqcmTdvg8gqHOHSbKD8liivUII5NECjCw9GuZcMtrW9sW2PmqZVBsGZBDXjxAHPRyL2xnU
 n7qAcZ+VB8ld6BU0rBs4Jbr8lLv7JlKqzst5FRq8u0FirP/ZKwL5/AFOofIGqAAAA
X-Change-ID: 20261206-rtlwifi-pci-rx-len-93cceb1a58e5
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, 
 Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796552142; l=2464;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=6+P3a+tQVTot2qBq29AG63O7+IQ10lZdMGk9W0b7Yjs=;
 b=ZlkPospIbEeIwbjJk1XiEINXylalur5340DW1ynndwYku4+ZJguSZ+eaGkuTYA4d0v1AUFvXC
 OEyfo/sWTf4ANeHmJl26giMZAlF0Ex0bDnWnRyEX7cGFIs3g1TLDjFG
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

The RX path checks the packet length against the skb tailroom, not
against the smaller DMA buffer. A corrupted descriptor then hands
mac80211 up to about 7 KB that the device did not write.

Drop the packet when it does not fit in the DMA buffer.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: 0c8173385e54 ("rtl8192ce: Add new driver")
Cc: stable@vger.kernel.org
Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/realtek/rtlwifi/pci.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/pci.c b/drivers/net/wireless/realtek/rtlwifi/pci.c
index d3b79d0d3eb6..4c29d9596c15 100644
--- a/drivers/net/wireless/realtek/rtlwifi/pci.c
+++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
@@ -681,6 +681,7 @@ static void _rtl_pci_rx_interrupt(struct ieee80211_hw *hw)
 	/*RX NORMAL PKT */
 	while (count--) {
 		struct ieee80211_hdr *hdr;
+		u32 reserve;
 		__le16 fc;
 		u16 len;
 		/*rx buffer descriptor */
@@ -736,18 +737,17 @@ static void _rtl_pci_rx_interrupt(struct ieee80211_hw *hw)
 		len = rtlpriv->cfg->ops->get_desc(hw, (u8 *)pdesc, false,
 						  HW_DESC_RXPKT_LEN);
 
-		if (skb->end - skb->tail > len) {
+		reserve = stats.rx_drvinfo_size + stats.rx_bufshift;
+		if (rtlpriv->use_new_trx_flow)
+			reserve += 24;
+
+		if (likely(reserve + len <= rtlpci->rxbuffersize)) {
 			skb_put(skb, len);
-			if (rtlpriv->use_new_trx_flow)
-				skb_reserve(skb, stats.rx_drvinfo_size +
-					    stats.rx_bufshift + 24);
-			else
-				skb_reserve(skb, stats.rx_drvinfo_size +
-					    stats.rx_bufshift);
+			skb_reserve(skb, reserve);
 		} else {
 			rtl_dbg(rtlpriv, COMP_ERR, DBG_WARNING,
-				"skb->end - skb->tail = %d, len is %d\n",
-				skb->end - skb->tail, len);
+				"oversized RX packet: %u, buffer size %u\n",
+				reserve + len, rtlpci->rxbuffersize);
 			dev_kfree_skb_any(skb);
 			goto new_trx_end;
 		}

---
base-commit: 38484734f73b27cf991170262ca447c6feed27fd
change-id: 20261206-rtlwifi-pci-rx-len-93cceb1a58e5

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


