Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521473;
	b=h8epWDcYs3VPj6bPMjk5tD9HDmVeAjNXPz6E/awTSUqmcjrf7zKGgXFS0YPZvBqZwaQi
	 Df+PKDXG7tvmdutS5BfePV5HEWOrEf5qbaT+pDDKmwBPQe6Qq0wEwsyX9SqHiuzEAjMa8
	 BEm2h3nb2QJy2UkNjqxUa8hA3q503zMzUO+5NMVG2sv5G48Xz2c6XTOIHRyHJZPfDp20m
	 9Yt7TRYxITmtWIOnqzrMQR1LNeR9qZ2wbPwGU2WW9urV9Nd5skiGOU/ZxBNAFjJ4ZfGH0
	 nrf8355TEkCm4XR7kWn3pXuoCmmJfZsr9M2zAydbUEhcHUL56u7WvKrv5pf9aVPVmDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j64oL2ZFNUXABTqQmCLrtge7vBQBUY4XqSoh+HxR5R4=;
	b=L1h6E/f9uUOY07AtFaBC1q0kjUn/EO68nnCF5JRtrCvqs5ynG67xvailDvQ4FLiJ34TT
	 STS+YUSzMPuKHINZlE49jGYQSOujTuxqe1HiKB+yyoxMqAbKD1FeuBWQVDkpFg8AZpTh/
	 lCufH0flHIx5H6F1YdKRKNbNYqF+UTO1c6k0PAuHS9ZrCpFmBqViY2gv2Ug0+v9T1OQif
	 Qac+11KR7E2baSVe45phFhtdJrAASUmSs8g26XsWqfTm+mi1bwKZ5PxlvwaQ9Q6nXH6Js
	 HiWxVO0mfy7Us9J+Jw4W2ctpm40paXrKj/sC1HZvygRgCFS1yo+b1EH1pQCmjzJjfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMNVB5cC;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C76606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C76606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMNVB5cC
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c56afafe3aso3947944e87.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 21:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521471; x=1799126271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j64oL2ZFNUXABTqQmCLrtge7vBQBUY4XqSoh+HxR5R4=;
        b=wMNVB5cCL2DmaCzRnZu45lB9f7a3idN0YSQ347Uc5Hk/HXTWyWPyJncRPexsuWFBov
         WMJDqvquNnzUvdeYsqFhqGq2HNd+Le4Fhd1OlhW5c01tDGX/YdnHorv6tKv4r+gaWOqQ
         wKafQRS2h6aDMVlG9h0ncaLBTZSoCCJMiy1Tdh9JZpIvHFgHu2CtXvj/LH9I6MN6m9Zu
         P1+cp4FX95NsMLaZ3y0cwFf4fphNuBoRDgiyDGZ0vnuYU9jnaas9uKECNOV4mzG9NbO1
         CkbAIYgVX51tHpmq+qSS9pdQPpc1n8cwgEQ/ydRGMv3ui89Dl/Z5nfQCgobA9j7iwO2c
         wyZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521471; x=1799126271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j64oL2ZFNUXABTqQmCLrtge7vBQBUY4XqSoh+HxR5R4=;
        b=lmMtfD0V3wdnIzKpER8DeIFIcod0dDUeCM8ZN8qcKxQBdMZT2WQFvYNOPx9sjQnCyl
         vBztJTuI63ScBcut49E2iEuvPwuy/4SSvQsxfVU8kO4MRIazuDlxWEoXRLcZpyx+Czau
         nMJSTO7J1Gh15OBSLmyI1LTGWciGF9ma0t4iSvXMaMYwtGthqj47kBj7BbHxLQ4h/FaQ
         5luVDrrgFHTwN4vS8uiOLREEgxJDLpk2rnT2Fv2TnmPfpbY4IdKU1qqNQKgkLEyu6r5Q
         T1wMDSzOPSxD4YiYuPbsXES4VEcfdrHzXeKZvrlVl559mjXn4gwxASZS/AnlSYhjgc5f
         taDA==
X-Gm-Message-State: AB4q+uFSsCVt/xLmepBuErXhXydCPF+QJqLEYvxTCWq4eBpy1ExXMD46
	8vH1H2/34I9hNhPRX3ekeKJujgTaD36biwREpb36n4r7ZFA4ZXpCo+2G
X-Gm-Gg: AZFdTZcgf+OSHfz+Id2/0APJs0DowFMEpZx5alJfG5VAwLR4ram8AEwdxFl3yndoH+F
	zwtd1+hRLRUyGisdOyMV5t8ob5UhmhkdcnQwyToNlMYaXmT9tpoja8d0+dDSDpSwEQtvn2rnbMJ
	eYEGOe8d0BRtCdim2tvkJlMN1H+iXOkmlySZ79a4oTI+rgG6w6QXLE/7C3alv8ZpBjsf6JrModQ
	ZmLGVnZwU39lzjFY5MxMQoaUeV9yNSLvXxcBOYEGMj3E+QC6E6rKdvPZj8D83ECj2NrzIQwoEcU
	U1C3y/Y3oyGwq/MHdT09vONcmHwK5auRI8I3FDj7a5VQXB4SIG1JrZSZXgnTtwKRMTuU9DbOL3S
	CEcgQCp28vS8Dzg6rCy6zbXdr4aTC9/48Bztg0Ay25HzO/7XpTvwoCHcJWCUIOhpOkzHdWMk3IV
	5/ChxnEgf/kDkNpDYQfVJTYlgefGybrGL2bkgbJeYFr8qD0Va5+Klbdt7ztr0uO+guJhFXlOo7E
	1V7ZD0PoGnT6hR5Jet/ljUeRrNToSzEddj8BNCVjN08uushfFMpWDedxrYeUjt9loRnnhXIxheW
	YYo7jOByWdwfdtDs9/9iyLkqDLRw91ey9in02yHgKMxnWE+5UxmU1LffYpnaDlUrbih3
X-Received: by 2002:a05:6512:2381:b0:5c5:cee9:34bf with SMTP id 2adb3069b0e04-5c5cee937a9mr3044543e87.44.1798521471159;
        Mon, 28 Dec 2026 21:17:51 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5bf512517sm3943563e87.80.2026.12.28.21.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:17:50 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: load the reserved page from its own buffer
Date: Tue, 29 Dec 2026 08:17:47 +0300
Message-ID: <20261229051747.3212-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

When a client connects, the driver loads a page with frames for the
firmware through the beacon queue. It fills only the frame descriptor, but
this chip finds a frame through a separate buffer descriptor, and that one
is left as it was. The page is never loaded, all five attempts of the
driver fail.

After the radio has worked as an access point, the buffer descriptor still
describes the last beacon. If that beacon was not sent yet, the chip takes
it, with a length that does not fit and from memory that is already free.
The transmit DMA then stops (register 0x210 reads 0x6020): the client
associates, but the key exchange times out, and the queues stay stuck.

Fill the buffer descriptor too, as for every other frame. RTL8192EE is the
only chip in rtlwifi with separate buffer descriptors.

Tested on a router with an RTL8192EE (big-endian MIPS, Linux 6.18 with
backported wireless and other rtlwifi changes). The hang comes at random,
so the state was forced: the OWN bit of the old beacon was set by hand
before the client connected.

- without the fix the first connection hangs, 0x210 reads 0x6020
- with the fix 3 of 3 connections work, 0x210 reads 0

In a QEMU model of the chip the page is loaded in 3 of 3 connections with
the fix and in 0 of 3 without it. On Linux 7.4 this is compile tested only.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
 .../net/wireless/realtek/rtlwifi/rtl8192ee/trx.c    | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591b..3f26aa1 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -834,6 +834,9 @@ void rtl92ee_tx_fill_cmddesc(struct ieee80211_hw *hw, u8 *pdesc8,
 {
 	struct rtl_priv *rtlpriv = rtl_priv(hw);
 	struct rtl_pci *rtlpci = rtl_pcidev(rtl_pcipriv(hw));
+	struct rtl8192_tx_ring *ring = &rtlpci->tx_ring[BEACON_QUEUE];
+	u8 *bd_desc = (u8 *)&ring->buffer_desc[0];
+	u8 temp_one = BEACON_QUEUE;
 	u8 fw_queue = QSLT_BEACON;
 	dma_addr_t mapping = dma_map_single(&rtlpci->pdev->dev, skb->data,
 					    skb->len, DMA_TO_DEVICE);
@@ -845,7 +848,11 @@ void rtl92ee_tx_fill_cmddesc(struct ieee80211_hw *hw, u8 *pdesc8,
 			"DMA mapping error\n");
 		return;
 	}
-	clear_pci_tx_desc_content(pdesc, txdesc_len);
+	/* The chip finds the frame through the buffer descriptor. Without this
+	 * it still points to the last beacon that was sent as an AP.
+	 */
+	rtl92ee_pre_fill_tx_bd_desc(hw, bd_desc, pdesc8, BEACON_QUEUE, skb,
+				    mapping);
 
 	set_tx_desc_offset(pdesc, txdesc_len);
 
@@ -878,6 +885,10 @@ void rtl92ee_tx_fill_cmddesc(struct ieee80211_hw *hw, u8 *pdesc8,
 
 	set_tx_desc_use_rate(pdesc, 1);
 
+	/* flushes the descriptors before the queue is started */
+	dma_wmb();
+	rtl92ee_set_desc(hw, bd_desc, true, HW_DESC_OWN, &temp_one);
+
 	RT_PRINT_DATA(rtlpriv, COMP_CMD, DBG_LOUD,
 		      "H2C Tx Cmd Content\n", pdesc, txdesc_len);
 }
