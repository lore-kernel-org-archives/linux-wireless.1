Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556969;
	b=mu9X2tC8arNJGpECky/en0sZe102RTyIj7r0WzoZZfWt0mIWbxGvHRxK270FCKVn1ZC2
	 HRxEEsVaSzEZXZPHMcPwukpA3yfu+fKrNnkLKkc5zhMvERTRg+7X9woplNcG/q2ZAZQrm
	 ijakX5bxyvw+e1icAXWo5jhHkOZX23Sq1lgyQ2NFjX0VUz9c7G3jK2PttDKmBwPxsUK2j
	 kBw7mdJhzRx+m1Es2I5/5lKtFgRRoI8dj4oJe2Sonpb22B2Mb+g/NcmsB3M+comTIB5T6
	 rChdWL1sqDyNExakuVqAinLetDok3apVLv1QGaqSaspGSCKXTZSqbMnbYUWkKQrO9Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556969;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=IemzWpvlyMEEBeECAEALjpJUGeJoFucrUcKzqI1Bu8c=;
	b=LKC1US7UBbui7+7lSXiqchhobujpCRZdePocMZdY3K83LlSMOafBPRaMm61uPlcl+MKP
	 T0RtrJmk+vNtNVHtFl/MMLQsB2sayA8Ivmkq641tU96kR6sq/6/Nt9KnU2jUqsjfIKWFH
	 EdtN4AUN3zV34G7DTIu0lBpea1WWFpzH5XuvqYiD2oi9W0z/cV65ly9L4rTYoY7XkWoGe
	 4Z0hl/OaqLar6E0sKQ3UFESm2yDeLTQ5C4Qyoq43f90fc1K0d6Lrt8MNedxGBLykp1Ydr
	 VsAd8woM/GEHhAZCNpIz3QGm2wEzuUMcfUFP5Bviqk6fubunze87DNELyCrEvL/f5/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b="wCeb/2xZ";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=q4bsY0u5;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6A6606A6A7
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6A6606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=wCeb/2xZ;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=q4bsY0u5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556966;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=5UTpN7m8Sj2inBTGAy+M7wwRDyp0ddnq5rSDo8GYFR0=;
	b=wCeb/2xZ5M0FxF83zXoYf5KhP7K1/p2nuTlDPXfQnwN0GHT56aE7vGNLX0j8QpOq
	KurF7r/0vEq0sjWyatMo5l/FA5n2R5rubjfYtI6+KvcDzln7g3lI/4zOURFlcVZZHrx
	/hNGuF6u5F7WkswV3vhrg0PWFp5yrLfgKwx86lMMxygBMlYW74tBc5SI267mcqAuq8n
	vM/6Upw7l1kwqMoTASfnDtSdr3emf2jJr4q5hew8dSjxepu19Zk4x81wwlBhRhH3tjB
	0TBrPXI09rluyWXmAXkt20sTtl6I90IvFdtnrlmoTq+SiilEvXvBKSTz//N/H/FJo4i
	yD30pBX6KA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556966;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=5UTpN7m8Sj2inBTGAy+M7wwRDyp0ddnq5rSDo8GYFR0=;
	b=q4bsY0u5xTdyx5H1o3IFJgRyunLBqqyLzIM2J8J1MLPpTJUyQWg520ERLxm7+0F7
	J3Dk4R96ai/t9WTgIXIzDAb3K+VWzEZneWrWYeroh75a4ZetITKSQ9yRxnZI3Uoe7Fc
	O7SKH2vH+k+OtW8IsYXeSSg0GQWFPD1W7KodNeCg=
Message-ID: <010001a24b23c93b-acd50283-d210-4c5a-a622-95359b04e263-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 5/8] wifi: rtw88: add SDIO chip hooks and
 configurable RX alignment
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:36:06 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.06-24.110.104.197

Add SDIO-only callbacks (sdio_to_bus_offset, sdio_get_tx_addr,
sdio_check_tx_credits, sdio_fixup_val, sdio_enable_rx_agg, and
sdio_use_cmd52) under a dedicated SDIO section in struct rtw_chip_ops,
along with sdio_rx_align in struct rtw_chip_info so SDIO chips with
non-standard local register offsets, port mappings, nibble-permuted SDIO
registers, CMD52 address quirks, or RX packet alignment can override
those paths without chip-specific logic in sdio.c.

Also enable the bounded SDIO TX queue watermark and delayed TX retry
rescheduling helpers for chips implementing sdio_check_tx_credits so
transient TX credit exhaustion yields instead of spinning synchronously.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 drivers/net/wireless/realtek/rtw88/main.h | 10 ++++
 drivers/net/wireless/realtek/rtw88/sdio.c | 62 +++++++++++++++++++----
 2 files changed, 61 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/main.h =
b/drivers/net/wireless/realtek/rtw88/main.h
index f5a6f39d..710fc0f4 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ =
b/drivers/net/wireless/realtek/rtw88/main.h
@@ -930,6 +930,15 @@ struct =
rtw_chip_ops {
 	void (*fill_txdesc_checksum)(struct rtw_dev *rtwdev,
 				     struct rtw_tx_pkt_info *pkt_info,
 				     u8 *txdesc);
+	/* for SDIO only */
+	u32 (*sdio_to_bus_offset)(struct rtw_dev *rtwdev, =
u32 addr);
+	u32 (*sdio_get_tx_addr)(struct rtw_dev *rtwdev, size_t size,
+				enum rtw_tx_queue_type queue);
+	int (*sdio_check_tx_credits)(struct =
rtw_dev *rtwdev, u8 queue,
+				     size_t count);
+	u32 (*sdio_fixup_val)(u32 val);
+	void (*sdio_enable_rx_agg)(struct =
rtw_dev *rtwdev);
+	bool (*sdio_use_cmd52)(u32 addr);
=20
 	/* for coex */
 	void (*coex_set_init)(struct rtw_dev *rtwdev);
@@ -1266,6 +1275,7 @@ =
struct rtw_chip_info {
 	bool ht_supported;
 	bool vht_supported;
 	bool mac_reg_bitrev;
+	u16 sdio_rx_align;
 	u8 lps_deep_mode_supported;
=20
 	/* init values */
diff --git a/drivers/net/wireless/realtek/rtw88/sdi=
o.c b/drivers/net/wireless/realtek/rtw88/sdio.c
index 7e83abd8..d84d6a93 =
100644
--- a/drivers/net/wireless/realtek/rtw88/sdio.c
+++ b/drivers/net/wireless/realtek/rtw88/sdio.c
@@ -38,8 +38,19 @@ static =
bool rtw_sdio_bus_claim_needed(struct rtw_sdio *rtwsdio)
 	       rtwsdio->irq_thread !=3D current;
 }
=20
+static u32 =
rtw_sdio_fixup_val(struct rtw_dev *rtwdev, u32 val)
+{
+	if (rtwdev->chip->ops->sdio_fixup_val)
+		return rtwdev->chip->ops->sdio_=
fixup_val(val);
+
+	return val;
+}
+
 static u32 rtw_sdio_to_bus_offset(str=
uct rtw_dev *rtwdev, u32 addr)
 {
+	if (rtwdev->chip->ops->sdio_to_bus_offs=
et)
+		return rtwdev->chip->ops->sdio_to_bus_offset(rtwdev, addr);
+
 	switch (addr & RTW_SDIO_BUS_MSK) {
 	case WLAN_IOREG_OFFSET:
 		addr &=3D WLAN_IOREG_REG_MSK;
@@ -62,8 +73,15 @@ static u32 =
rtw_sdio_to_bus_offset(struct rtw_dev *rtwdev, u32 addr)
 static bool rtw_sdio_use_memcpy_io(struct rtw_dev *rtwdev, u32 addr,
 				   u8 alignment)
 {
-	return IS_ALIGNED(addr, alignment) &&
-	       test_bit(RTW_FLAG_POWERON, rtwdev->flags);
+	if (!IS_ALIGNED(addr, alignment) ||
+	    !test_bit(RTW_FLAG_POWERON, =
rtwdev->flags))
+		return false;
+
+	if (rtwdev->chip->ops->sdio_use_cmd52 =
&&
+	    rtwdev->chip->ops->sdio_use_cmd52(addr))
+		return false;
+
+	return true;
 }
=20
 static void rtw_sdio_writel(struct rtw_dev *rtwdev, =
u32 val, u32 addr,
@@ -478,6 +496,9 @@ static u32 rtw_sdio_get_tx_addr(stru=
ct rtw_dev *rtwdev, size_t size,
 {
 	u32 txaddr;
=20
+	if (rtwdev->chip->ops->sdio_get_tx_addr)
+		return =
rtwdev->chip->ops->sdio_get_tx_addr(rtwdev, size, queue);
+
 	switch (queue) {
 	case RTW_TX_QUEUE_BCN:
 	case RTW_TX_QUEUE_H2C:
@@ -680,6 +701,10 @@ static int rtw_sdio_check_free_txpg(struct rtw_dev =
*rtwdev, u8 queue,
 {
 	unsigned int pages_free, pages_needed;
=20
+	if (rtwdev->chip->ops->sdio_check_tx_credits)
+		return =
rtwdev->chip->ops->sdio_check_tx_credits(rtwdev, queue,
+								count);
+
 	if (rtw_is_8723bs(rtwdev)) {
 		atomic_t *dedicated;
=20
@@ -700,6 +725,7 @@ static int rtw_sdio_check_free_txpg(struct rtw_dev =
*rtwdev, u8 queue,
 		u32 free_txpg;
=20
 		free_txpg =3D =
rtw_sdio_read32(rtwdev, REG_SDIO_FREE_TXPG);
+		free_txpg =3D =
rtw_sdio_fixup_val(rtwdev, free_txpg);
=20
 		switch (queue) {
 		case RTW_TX_QUEUE_BCN:
@@ -954,6 +980,11 @@ static void =
rtw_sdio_enable_rx_aggregation(struct rtw_dev *rtwdev)
 {
 	u8 size, timeout;
=20
+	if (rtwdev->chip->ops->sdio_enable_rx_agg) {
+		rtwdev->chip->ops->sdio_enable_rx_agg(rtwdev);
+		return;
+	}
+
 	switch (rtwdev->chip->id) {
 	case RTW_CHIP_TYPE_8723B:
 	case RTW_CHIP_TYPE_8703B:
@@ -991,7 +1022,8 @@ static void =
rtw_sdio_enable_interrupt(struct rtw_dev *rtwdev)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
=20
-	rtw_write32(rtwdev, REG_SDIO_HIMR, rtwsdio->irq_mask);
+	rtw_write32(rtwdev, REG_SDIO_HIMR,
+		    rtw_sdio_fixup_val(rtwdev, =
rtwsdio->irq_mask));
 }
=20
 static void rtw_sdio_disable_interrupt(struct =
rtw_dev *rtwdev)
@@ -1309,13 +1341,19 @@ static int =
rtw_sdio_write_data_h2c(struct rtw_dev *rtwdev, u8 *buf, u32 size)
  * above the watermark, and the drain path always sees the flag the =
producer
  * set.
  */
+static bool rtw_sdio_needs_tx_retry(struct rtw_dev =
*rtwdev)
+{
+	return rtw_is_8723bs(rtwdev) ||
+	       =
rtwdev->chip->ops->sdio_check_tx_credits;
+}
+
 static void =
rtw_sdio_8723bs_stop_tx_queue(struct rtw_dev *rtwdev,
 					  enum rtw_tx_queue_type queue,
 					  u16 q_map)
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
=20
-	if (!rtw_is_8723bs(rtwdev) || queue >=3D RTW_TX_QUEUE_BCN)
+	if (!rtw_sdio_needs_tx_retry(rtwdev) || queue >=3D RTW_TX_QUEUE_BCN)
 		return;
=20
 	guard(spinlock_irqsave)(&rtwsdio->tx_queue[queue].lock);
@@ -1336,7 +1374,7 @@ static void rtw_sdio_8723bs_wake_tx_queue(struct =
rtw_dev *rtwdev,
 {
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio =
*)rtwdev->priv;
=20
-	if (!rtw_is_8723bs(rtwdev) || queue >=3D =
RTW_TX_QUEUE_BCN)
+	if (!rtw_sdio_needs_tx_retry(rtwdev) || queue >=3D =
RTW_TX_QUEUE_BCN)
 		return;
=20
 	guard(spinlock_irqsave)(&rtwsdio->tx_que=
ue[queue].lock);
@@ -1412,6 +1450,7 @@ static int rtw_sdio_rxfifo_recv(stru=
ct rtw_dev *rtwdev, u32 rx_len)
 {
 	struct rtw_sdio *rtwsdio =3D (struct =
rtw_sdio *)rtwdev->priv;
 	const struct rtw_chip_info *chip =3D =
rtwdev->chip;
+	u32 rx_align =3D chip->sdio_rx_align ? : =
RTW_SDIO_DATA_PTR_ALIGN;
 	u32 pkt_desc_sz =3D chip->rx_pkt_desc_sz;
 	struct ieee80211_rx_status rx_status;
 	struct rtw_rx_pkt_stat pkt_stat;
@@ -1445,8 +1484,7 @@ static int rtw_sdio_rxfifo_recv(struct rtw_dev =
*rtwdev, u32 rx_len)
 		pkt_offset =3D pkt_desc_sz + pkt_stat.drv_info_sz +
 			     pkt_stat.shift;
=20
-		curr_pkt_len =3D ALIGN(pkt_offset + =
pkt_stat.pkt_len,
-				     RTW_SDIO_DATA_PTR_ALIGN);
+		curr_pkt_len =3D ALIGN(pkt_offset + pkt_stat.pkt_len, rx_align);
=20
 		if (unlikely(pkt_offset + pkt_stat.pkt_len > rx_len)) {
 			rtw_dbg(rtwdev, RTW_DBG_SDIO,
@@ -1494,6 +1532,7 @@ static void =
rtw_sdio_rx_isr_8051(struct rtw_dev *rtwdev)
=20
 	do {
 		rx_len =3D rtw_read16(rtwdev, REG_SDIO_RX0_REQ_LEN);
+		rx_len =3D rtw_sdio_fixup_val(rtwdev, rx_len);
 		if (!rx_len)
 			break;
=20
@@ -1513,7 +1552,8 @@ static void rtw_sdio_rx_isr_8051(struc=
t rtw_dev *rtwdev)
 		 * rtw_rx_pkt_stat.pkt_len is zero or points beyond =
the
 		 * end of the buffer.
 		 */
-		hisr =3D rtw_read32(rtwdev, =
REG_SDIO_HISR);
+		hisr =3D rtw_sdio_fixup_val(rtwdev,
+					  rtw_read32(rtwdev, REG_SDIO_HISR));
 	} while (total_rx_bytes < =
SZ_64K && hisr & REG_SDIO_HISR_RX_REQUEST);
 }
=20
@@ -1552,7 +1592,7 @@ =
static void rtw_sdio_handle_interrupt_8051(struct rtw_dev *rtwdev, u32 =
hisr)
 	if (rtw_is_8723bs(rtwdev))
 		hisr &=3D RTW_SDIO_HISR_CLEAR_MASK;
=20
-	rtw_write32(rtwdev, REG_SDIO_HISR, hisr);
+	rtw_write32(rtwdev, =
REG_SDIO_HISR, rtw_sdio_fixup_val(rtwdev, hisr));
 }
=20
 static void rtw_sdio_handle_interrupt_3081(struct rtw_dev *rtwdev, u32 =
hisr)
@@ -1604,7 +1644,7 @@ static void rtw_sdio_handle_interrupt(struct =
sdio_func *sdio_func)
=20
 	rtwsdio->irq_thread =3D current;
=20
-	hisr =3D rtw_read32(rtwdev, REG_SDIO_HISR);
+	hisr =3D =
rtw_sdio_fixup_val(rtwdev, rtw_read32(rtwdev, REG_SDIO_HISR));
 	if (hisr) {
 		if (rtw_chip_wcpu_8051(rtwdev))
 			=
rtw_sdio_handle_interrupt_8051(rtwdev, hisr);
@@ -1797,7 +1837,7 @@ static =
bool rtw_sdio_8723bs_reschedule_tx(struct rtw_dev *rtwdev,
 	struct rtw_sdio *rtwsdio =3D (struct rtw_sdio *)rtwdev->priv;
 	unsigned long delay;
=20
-	if (!rtw_is_8723bs(rtwdev))
+	if (!rtw_sdio_needs_tx_retry(rtwdev))
 		return false;
=20
 	if (ret =3D=3D -EBUSY || ret =3D=3D -ENOMEM)
--=20
2.56.1


