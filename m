Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798720752;
	b=tZ581fyQXHjaOl1lOZZ9JYYSqIqfW52+oBY7nvDwaCnV+DoIhitnBzFLIRD9yqgC5nIn
	 iUoIzN3i88yBAL5aUp+bMxvqSwl/0V41Gx2uUvLoATh5jwaSTjogz3rL43c6zCHW3OoFh
	 Hk6RsUXVVNhtA5o1XLWI8UkkNlHahartRkwDo4mmzOTlsN2ahzhMbYmH/fRKHgWPVav/b
	 Kr1WtkdkBTTn+Yts3EL+liLArY6QYR/V84boBTCNeZnb0Lf4mECln+OQL1rqeuHTHCBku
	 i1CW5d7XEshhKhbkr4CbDx85QSz1JdcNh620ODf8lzrF/EexCrs7UYBBGHHILzmXA1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qzUyuLqd/5UbF3WTh10SdJDSyKzN1ncDiNet4pTwHps=;
	b=URVVz2mBqfyteDKf1k1iPzpoggGnW7dRGKHXIwfaTDWj/u9nbSbpc9LdvgYHyhKGckVr
	 qmHSHdFg/CfVuDkOOecmYTQqfM3Tg/ITNkKvZ+iBMagVed9UF6IvchgJ2gQgdbLM8zNv0
	 PNCowC3YhGi7F6IJMtTdwbt3KpsDyoybzoRTVMYC6RD5L3erQ5d94CISAq2TRb96UrRhQ
	 kC/MB1qOlp3zb59RmcbSVqRfe5l2KkHayj4oPfctbRX5EYjGWkFlDMc3+Z5F51si57oLu
	 pJemU3r+Nu1lz+9uxIbCZRcm9EJvnKDk9X04zVme6OOponvPg+ZKNJ+0cHo+zFIqrIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xc26++pc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B2B606A686
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 12:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xc26++pc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798720752;
	b=yvMr/f3o+REQKwcGsbxjSoQymXDmP3rz/hSAke3BKLj4aLuHAVnfK9WIK+Qi3Uq9X/E8
	 KyUhJwSHWg/Erk+MHGcF29lbOwn5DesPjITiBCmzGMQWePSqb6QPiCRGcQJGCrarAaImI
	 0yDLnwuGlJ2aq4LySYJ3rEn0VG0qkqoUefCXWCdzjUS0z7Kdib3MalLWJO4+Ocrs+PgT+
	 /Hf9r+H5FEVbITatTpZl1/xs545Qyj6Dc6kqa/VH+91Lx9iN+bMIrEUmB4OuCzzIajr4a
	 dLJH+Z6C0bXA4pMg5SsRK6V3yWKDEClwsX1Bsq4BnIZrQVrvlR06YJ4Chq40ZuTA4Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qzUyuLqd/5UbF3WTh10SdJDSyKzN1ncDiNet4pTwHps=;
	b=pSHE+vlTi2gVujt6qILVYV9dBy6Cx+h/fB2ZA/sy7/r8nMouLhupdhlv38q/Jj6gEWGR
	 QbH6t9/PfXh8pS4u5Iitr2hJZfAh7o+5JkLxLq5VLKFrA0N7NiozPnlPRAhfxXrm4NGul
	 lPkiNNjeJHINOcQWrZ2Y9jOsQSBLscWN17bviR4Bl5T8ocTWOZIoXDSo/bstFa9JjRAcr
	 x60F6uPexbQSOaTh0WR1eHx9J8SMJUgtAE+qE6J1IOGh66fcCjXPB12Ahu+83yRaHgGxV
	 K5VWi3peujQaKt9rB+IvxS4cBt5iLr2AMCuCOFIAT13YFzVbixd7Rl+964cWkvTknlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 947DF1F000DB;
	Thu, 31 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720752;
	bh=qzUyuLqd/5UbF3WTh10SdJDSyKzN1ncDiNet4pTwHps=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Xc26++pcAITg+YVAzR0sFuCniCpc/1T1/Em1GAyerCUkHKBGfMZdeFFVKovNs6bac
	 8uR9ocASNviNXnLhUWYOLn0BjJjGQY3ozhJWbnj5y8wbJI3sTscDM8shSOCsnD3eQH
	 znGOi5ohm6y4A58IdMP6uiLIcHorsKizwjx3b0zSOwasvNy9MCYNNRbdHAAMz6IwqG
	 70FrKQ3+a+3gI9/o+7pOeHoqynM0jN7roYnO/8r0LbLezMB7s2vM/h+GcCReTgrCHg
	 2S966M8pnrUmA2BZ4Bz5lnfdMUX/TjkqdkAgSpFGvFooSJEhCGTypRkzYeh1UdkTQd
	 JAI5LX6hJeVxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2654358E8F;
	Thu, 31 Dec 2026 12:39:11 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 13:39:10 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: stop the DMA before emptying the
 queues in a full reset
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
Message-Id: <20261231-mt7915-rx-dma-hang-v1-1-f49f03f7cd9f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WCSYqReRbrIJBMboVEyVQqld
 zepy/d4/28gXBIL3LoNCn+TpFeuoE8d+MnlB2MKlcEoY7XpNc7LddAXLCuG2WFL0HpFqh9UpBi
 gDt+FY1qP0zvU3sL4t/KhJ/ul/bWOnDBScdlPTWUK56Pe9x9XYgszlwAAAA==
X-Change-ID: 20261231-mt7915-rx-dma-hang-6c0b0390fbfd
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720750; l=2563;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=93mbs2pzx3eGmqin6pcmnkHIUAMGYc/uJ0qOuXJnWhY=;
 b=d7uWz3j+ALp5WmwQocfY7IjvusDasr5tFWFWelvcU4M0dllYgBCIqx0X3fjqe1oH5+MElv9cO
 NOoYKnj/zlDB7wLVm7/OsKw5hyqPGxa5ptI3UpHvlMtaP+ahcskYjVP
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Reply-To: achterin@gmail.com
Content-Transfer-Encoding: 7bit

From: Christoph Krapp <achterin@gmail.com>

mt7915_dma_reset() empties the rx queues while the DMA is still running,
and then resets the chip. If the chip receives something in between, the
rx DMA hangs. The reset does not recover it: the DMA is busy again as soon
as it is enabled, and the chip does not fetch the first firmware command.

The command times out after 5 seconds and the restart fails:

  Message 00000010 (seq 1) timeout
  Could not release semaphore
  Failed to get patch semaphore

The next attempt works, but Wi-Fi is off for about 5 seconds longer.

Stop the DMA before the queues are emptied, as mt7996 does.

Fixes: 8a55712d124f ("wifi: mt76: mt7915: enable full system reset support")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the cause, write the fix and run the tests
below on my router. I reviewed the patch and the results.

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there.

I triggered full resets by writing 7 to sys_recovery. This is how many of
them had the timeout:

test                                without the fix   with the fix
no clients                          10 of 20          0 of 14
phone sending about 900 packets/s   5 of 7            0 of 14

For the test without clients, both drivers also recorded the DMA state.
The rx DMA was busy before the chip reset in all 10 resets with the
timeout, and in none of the other 10.
---
 drivers/net/wireless/mediatek/mt76/mt7915/dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/dma.c b/drivers/net/wireless/mediatek/mt76/mt7915/dma.c
index aabd37366e86..b3fb863b49ed 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/dma.c
@@ -593,6 +593,12 @@ int mt7915_dma_reset(struct mt7915_dev *dev, bool force)
 	struct mtk_wed_device *wed = &dev->mt76.mmio.wed;
 	int i;
 
+	/* The rx DMA can hang if it receives something after the rx queues
+	 * are emptied, and the wfsys reset does not recover it.
+	 */
+	if (force)
+		mt7915_dma_disable(dev, false);
+
 	/* clean up hw queues */
 	for (i = 0; i < ARRAY_SIZE(dev->mt76.phy.q_tx); i++) {
 		mt76_queue_tx_cleanup(dev, dev->mphy.q_tx[i], true);

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261231-mt7915-rx-dma-hang-6c0b0390fbfd

Best regards,
--  
Christoph Krapp <achterin@gmail.com>


