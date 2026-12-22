Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971210;
	b=jyyZko7ia/cpV50e44IVHxK3cjWN1h8KKL75lgT1V5iOpFPzcKmpmPs+Rxzv9Eu7zB6k
	 0C0+BavMdI707RtusVv9HfMSU6pYWLvPMikIEEnd8k+mKj85OQjDZEAI+DRQRbpiz0ncb
	 f9HL5M0rjg8bLAZQRimxmzQ4Uo9UMb12qj6JAsm/tFp7idvwrf/KbBtZIAwcmNMoHoPUI
	 Fp8v+RhrQUWC2Nng/Dkb5PXuzzkJxEdt6NRhFkr2mPm49wbmCuzaeWu9ZMqr7N3kgMjAp
	 hHksDvcXfIIJojxsXEv0Z98p9zVkD1cXP+xdlFVm1UkU9ZOl4pAzHXKFvWY+gMSDWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BEedni5t+BhcEMfeGTvZMmf4ugp6Xe5OIp/Wp7pEiHM=;
	b=WUbikk6qhkYS5WDGtUqEYStwjpjuK/4HjWHvOuMHNJf8KsP0qbnTlZitOmy1fkHIn6uC
	 fBIBQIMxvyTfte9tSa8+qA76Eyqd5fwANDhRGThJfveS/M1y1IiC5IDfbv9iFLMSS1Qep
	 3pXgjr9+SdKRgHJjkXBOw8DIAnMWE4vmwckQFg8mG24vVzZVDltrnDwOzU7e746s78Rt0
	 mltIYQQm0J2PaUxqeF0Z49jUTfB9vDegjJiT7U6RHFOD1bVbi7vB7ImVheht9qVMypg/S
	 9pJJd+EC68c+xaOpZZv8UXLNjShu0TUc/D5ylR13F4XpDuuXxbylY6C3cvJhPgtSefA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWhGabFr;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F3B606A334
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 20:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F3B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWhGabFr
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so637925e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 12:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971209; x=1798576009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEedni5t+BhcEMfeGTvZMmf4ugp6Xe5OIp/Wp7pEiHM=;
        b=wWhGabFr5L7pUoG4pgbuM1sXN0LKKdnteUXNOyQmfshL3zo9IN0bhJjH6BQ+yuaUYy
         TqhodDVjs/ELc+H/Na65NB+lt8AjYWPNd/34+I4YJ2yugaIV7L2kl+sJWiYYcz7+8qKK
         Z8F/ResD60w9cU/OFNrFPiwIrnjX16i9ct+HPq9JAdcoQjGZEKwl9kh2CS5pi4u3Iwnq
         TJKw8PRwQGrFTon3jtdV7Mg20IGU4uqfEJfNOeGpByopIysRMYoeh7JBKaTx7RoBYm8J
         dXOweRdlZeFaLu5v0y0ubJbP7rszrAKlZlYkAwtf53IlNIj/fSKnwuIgsZCAI/g4WTS4
         Ye9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971209; x=1798576009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BEedni5t+BhcEMfeGTvZMmf4ugp6Xe5OIp/Wp7pEiHM=;
        b=2l0e9rcc4ClKf428B9aYxb15tfFgwmO/ft90KsqJ2mgbipQHb8wvFKOXzk09gAybyy
         1/cFHkjnwaiB3EfYrkse3SfdoaKPx/fjZ4NH1xIe4K3zjxaElTWQfRDtdm3nHVRIrCpa
         UTRJILe3Io9m5BUc+/V/iHE2utP65KXvHeT33cKEIgcSdx3Bwgh2ugJafmEb6jU5FK24
         pMSkmTBh04cVT6/eQYu9/qazMK9hIswSyp203Xdiz39ntb/oOGy1IAvhetoRggL/jSEx
         5KgTZPil4ekAVSXP5JLteCakNmGiwcwmpG/KxgAQ8FP+IintGBTb36xB+VQYbQBIjiVc
         uEdA==
X-Forwarded-Encrypted: i=1; AL+hErEm+n85zwkU1OR3VwfhCThnNKDRRLfSJVNn3e7xflPPTnWIvZF2dG8pl+UGJmVPFMsmnj7Naktsaui6GPn7bA==@vger.kernel.org
X-Gm-Message-State: AB4q+uELEcNNb4n59X9b7J/RcQMaqYpBn6lBoblJ76H8LtsBkRNPkcdr
	SCb5ouRo6pqZDDXWo0kOlbyoiQitbsmkO7QeDVFbKRowkuUqlzcV6wy7
X-Gm-Gg: AZFdTZf/YPbqDeImMxPR7sOwh9lVrrOyz83BTLOoeHG/fviYNqVPNmHZhbyqrU9ZVhi
	pslLQYgKxtuCFtVQ9KKWFKvTDzhd8jODZx4N7C71hiD9nTtSLw/Yc9AlT9+15aNo8O4h9fkzuR7
	vFV3qMTyYiHCBh5aSj364uwaTGlenIFyVeVEeJ3iPGoFCz0eaEpnhTyGiDehPkbqRNxbPcCjK7U
	qv5JSfVoi36EqkXO5+wTs9q7Ugs4FMbIoTWZAZVtCRz/Lyv98pDeh1TVAd+KE0/5s9YunieySdE
	p7/DBt3Y2dYpg0q3DAkgBsylm2cE6Oz8Id4McFIh/lTJv9DVlFNrHQQP+FIh1EkjGbpkwU0BWEu
	GvgTySLKbTzYXlLwsXfy+4WuanpyOKERwlbbZp0qkZvwYCHqWWn5oL8M4B2ik28/Yw9YPWdJ3U2
	Lj0ukayuxgOgWjUqcRiL8ZoKnu2oYIiaWwn5f13KXeTa1fQ+8KR9s8WxHliMlLSKZQD+JiI+czr
	hKhvMQ6QdIuDVYiic3448pakD60Xt3htrbwW2b/+DJcx1b7dZPR0jpE/LotGBUdQn2LDbPkFC9D
	u67p9+XrDt+SMpsox//RvA/lN47q0dXrbwnU8r1N6ilwI2SkAB0Zz/zC+P69YzF5PogOKv/G4O2
	x6KZuYzUFT73SaHDVlBRc0uJTS0hlax7Rl3/u59E4DfKhdJPtdtuuvwr9ht9wS/CsjriGa8XjYE
	oKhEcqCMdiQ8rrUCSQu1VgK3WdMlSRwF/Cz63UOVX4NUDhWNgTRwpxACvvmJC+35pAGHM=
X-Received: by 2002:a05:600c:3b01:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdcf895cacmr58202895e9.9.1797971208614;
        Tue, 22 Dec 2026 12:26:48 -0800 (PST)
Received: from localhost.localdomain (90-154-202-172.ip.btc-net.bg. [90.154.202.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm2928855e9.4.2026.12.22.12.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:48 -0800 (PST)
From: Georgi Valkov <gvalkov@gmail.com>
To: briannorris@chromium.org
Cc: francesco@dolcini.it,
	kees+treewide@kernel.org,
	flynnnchen@tencent.com,
	festevam@nabladev.com,
	linux-wireless@vger.kernel.org,
	gvalkov@gmail.com
Subject: [PATCH 2/2] wifi: mwifiex: stop cmd timer before cleaning up the interface
Date: Tue, 22 Dec 2026 22:25:51 +0200
Message-ID: <20261222202551.89637-2-gvalkov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222202551.89637-1-gvalkov@gmail.com>
References: <20261222202551.89637-1-gvalkov@gmail.com>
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

mwifiex_unregister() calls cleanup_if() before timer_shutdown_sync() on
cmd_timer. For SDIO, cleanup_if() cancels the interface work with
cancel_work_sync(), but the command timeout handler can still fire
afterwards and queue the same work again through the device_dump and
card_reset callbacks. The work item would then run after the card
buffers were freed and the adapter was released.

Shut down the timer first, so that no new work can be queued once
cleanup_if() has cancelled the pending one.

Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/main.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/main.c b/drivers/net/wireless/marvell/mwifiex/main.c
index c8df3edff675..02f20a3611b5 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.c
+++ b/drivers/net/wireless/marvell/mwifiex/main.c
@@ -121,11 +121,16 @@ static int mwifiex_unregister(struct mwifiex_adapter *adapter)
 {
 	s32 i;
 
+	/*
+	 * Stop the command timeout timer first. Its handler can schedule
+	 * interface work (device dump, card reset), which cleanup_if() must
+	 * be able to cancel and wait for before the adapter is freed.
+	 */
+	timer_shutdown_sync(&adapter->cmd_timer);
+
 	if (adapter->if_ops.cleanup_if)
 		adapter->if_ops.cleanup_if(adapter);
 
-	timer_shutdown_sync(&adapter->cmd_timer);
-
 	/* Free private structures */
 	for (i = 0; i < adapter->priv_num; i++) {
 		mwifiex_free_curr_bcn(adapter->priv[i]);
-- 
2.56.1

