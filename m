Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221221;
	b=W+ijsdi7UUmEDpHPqIRc46S8xkIvNHtahzG3aDFyTiWOmEu9Om+uiPsrpFpw4RHDZIVj
	 iTxo6ygatz22HFGTZQGzAlf1Z6TQfkIjjK1QLv72ZENQeAAxlTmJzsjK9RPAk7vHgrQoJ
	 3NpsEf5q8JKxhOZknLa+hfPI1r8LIrNkOA4skdehNuM03hdtXX8h3ZzqHYveuz7OIJOoz
	 9ZcPsNDa/0zRWF2vW3kL/OBkAlpGmn69/FG6VEHuJ1XmdA19ahM+/0befdAeAh1E5z0OM
	 OXWffwCTIUHXL1NeDVtx3GKFj9pncFVB7dCcQx5t0LH8PAl+SzAGkFJmD1ZiwGhas2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AdHVVzwSGpJYX2wYc91b1utgULxtVwW838eQ/GOKfDg=;
	b=xnkxGXpMx5WKDoFrvxAg553YZZGxaX1xt7K5lLd6/ZpxzGV1RfDFb42e/9Iq/7/bwAyh
	 uh7YfKbJRTXM93qxlKFTl8/a7eR7N7XyS+5odlgyDehYSHo7cHlZE3wQPpIbA4dsrO553
	 bLXuBCw8eUtVjLhHTjePHFu3kEnkQsGACiTzae0fLmlDcg/LkO/OgOjnMOS8DkqF5yI2i
	 y+m/0f/6lcbdSWBRzbxbt/R6dLcw8lwNK5Ro16f9DYMJbWVeepWnC8glyJsV9Y94qpE5N
	 wI4kBhPBDjUVxbk8a3ylOpAcMWTOdADoeqwDWnK8Qe+5SI3vTNAhJegAFE5WT7QEU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9ZXSRrS;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735C6606A323
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 17:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 735C6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9ZXSRrS
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5608e3fb9f5so45128571cf.1
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 09:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221220; x=1798826020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdHVVzwSGpJYX2wYc91b1utgULxtVwW838eQ/GOKfDg=;
        b=U9ZXSRrStPSxVVPHy3ylPq5oLEzCcxwwAActOfk7KKBN+A/6V0YF1jyIKpTZUGjhMC
         ag/3F3v3fusesdOT0I/3Bk0MxUWZUusfMTPuzPus5yI6kNF7DZgFdeFv88pfXTV9MriZ
         UQ6yuv8jSpSJlALCxiB8nypXjN4EcwtMg+k2NWj3xpl8dgYdMHd5nu4HryYnQ3g8Ma7v
         DIwCwLu+BfyeEhaCr8tlKDcNUI8nQNegWXXPi+kEznxci47RcS9Z7l7vz48iWL1j3/aZ
         ddXwaEBA1JhFff6F3LRA05NeFFLeulzbqzoflbekAQPQ3orFyH/Z844JSRhs8uAgMznH
         n/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221220; x=1798826020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdHVVzwSGpJYX2wYc91b1utgULxtVwW838eQ/GOKfDg=;
        b=lVhl3wCY8fiJOkK1QhJNsueOXxDQfMVV5Yfhqr9RxBWlYc4E+Bvr0kax9e4vEt9PgC
         QFq5d60S79dZ6ZjBRLqPBf5eV2ElXCSvIXCKgB7aD/Ay6fCzSm82HrrfSocpUm9qIvus
         WGnr/fVxxE8sChWL8itkLSpG7+bYEgmBGzkLa5hnm3E2fxAHPOdzIcbCnF5sGzIMA/0Y
         jvtXlExLiluZ63u0k4t5I3KIySOCBo7gocHGhi9iAcdJVtyPV5kkjBX6pKqD053WmkVS
         EqkKZ3zsdH57wlrOx6Kq1REtgl9/CYDRoirYF7ytWD50xvIkF7jFBYTupREQ6I/EwWcA
         GZhw==
X-Gm-Message-State: AB4q+uEeRKqpDoy4JSJijZU7FDOeBIE/K8IvQR9UPoNmXo8HXc8VT1YF
	sKz0a1sFzGZA0pGjRcj6L7indxBqVG0DBQGhSywJZXJtDsbzmwjBSNmX
X-Gm-Gg: AZFdTZcHwC33CQmwX4ipZBcUx5OdvW2TJPnMZMmIGgj74tkMjvXsm9yC/cQZYoxxu89
	W9uhf+LP3soTV19FFPHyTSsdVrC0xaZ6qcBw8mroRo1fiPiPqgy+jp6t793+Ov2ubP0jJkHHm/B
	r+Gn/rdqqIww54xt0E621wyZ189HfNH01P4EIye9GX+nUeHxnV3oG8OXcd2dg8tROP+/No6t/xJ
	sBREcUH8nQJVzKqvzg3lWGsT9Niksz9rTmfqjZLuJHfaCGz6gWvRE2sX/fyYIQKFHvCdz6wKzRX
	EYzZaO+OBbKAwIvO4nPyWFhFAKT5jSyDcPCxVOh895OIAaypKNiOkARUdcG8usGbBWq/c9YdM9R
	BjQK7q/EvjDqg8ZGqSOYEAeR0Gx5h7UO9XcTKgLq6MsAAjOTF4IM/FThjAdkEt5xw0MsaoKtDZh
	ZC2K9EH0qmX5O6MshNpU3RegiyDt5ee71rBEsO52eTFC8NUrixeWgQsDTyManf9tShKC3rxInEj
	tpaTdYTM00wXS2ldgWMDf8JU+qrrKQfCMjxU9vwEUPID7crFZub23abNCtUbu6msIXT3Hzrb/3g
	opmLgIzCeCtwxpww2z+sDGkIVl15QihhEzy+hy8eoExkMVh8h6rNIE0xKrB2QiWP8+O+JcPNTnJ
	aB71z4UciPqAICdNcKaWsFstIkR5bqe7siQngPs5lovif3mMldxJtj12ZzfFBv9LUJtMg0jJsi/
	oD0g/4b8cTpCiIQduy0rc5r2q7zv8Xsu5uVr73iCTgPBhn5g==
X-Received: by 2002:ac8:5d13:0:b0:560:45f5:ff2b with SMTP id d75a77b69052e-5608ed658f6mr193895511cf.0.1798221220356;
        Fri, 25 Dec 2026 09:53:40 -0800 (PST)
Received: from localhost.localdomain ([172.58.126.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm104564436d6.1.2026.12.25.09.53.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:53:40 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
X-Google-Original-From: Dongwon Shin <Dongwon.Shin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Dongwon Shin <Dongwon.Shin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next 2/3] wifi: rtlwifi: rtl8192ee: really wait for the RX buffer descriptor
Date: Fri, 25 Dec 2026 12:53:32 -0500
Message-ID: <20261225175333.40665-3-Dongwon.Shin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
References: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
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

rtl92ee_rx_check_dma_ok() polls the RX buffer descriptor until it is
completed, with plain reads and without using the result. The compiler is
free to drop all of it, and does: with GCC the function is empty, both in
a MIPS build and in the x86-64 module of a distribution kernel
(Ubuntu 7.0.0-48-generic).

The wait is needed. On an RTL8192ER in an RTL8198C based router the index
register was sometimes ahead of the descriptor in memory: 6 of 104393
descriptors were not completed when the driver looked at them once. With
a wait of 1 us between two reads, none of 191768 was left incomplete, and
at most two more reads were needed.

Poll with READ_ONCE() and a delay of 1 us between two reads, for up to
500 us, and order the reads of the frame after the descriptor.

The problem was found and the patch was written with an AI assistant
(Claude Opus 5.6).

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Cc: stable@vger.kernel.org
Signed-off-by: Dongwon Shin <Dongwon.Shin@gmail.com>
---
 .../wireless/realtek/rtlwifi/rtl8192ee/trx.c  | 33 ++++++++-----------
 drivers/net/wireless/realtek/rtlwifi/wifi.h   |  1 +
 2 files changed, 14 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591bad..8b92c8284 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -429,30 +429,23 @@ bool rtl92ee_rx_query_desc(struct ieee80211_hw *hw,
 void rtl92ee_rx_check_dma_ok(struct ieee80211_hw *hw, u8 *header_desc8,
 			     u8 queue_index)
 {
-	u8 first_seg = 0;
-	u8 last_seg = 0;
-	u16 total_len = 0;
-	u16 read_cnt = 0;
 	__le32 *header_desc = (__le32 *)header_desc8;
+	__le32 desc;
 
-	if (header_desc == NULL)
+	if (!header_desc)
 		return;
 
-	total_len = (u16)get_rx_buffer_desc_total_length(header_desc);
-
-	first_seg = (u8)get_rx_buffer_desc_fs(header_desc);
-
-	last_seg = (u8)get_rx_buffer_desc_ls(header_desc);
-
-	while (total_len == 0 && first_seg == 0 && last_seg == 0) {
-		read_cnt++;
-		total_len = (u16)get_rx_buffer_desc_total_length(header_desc);
-		first_seg = (u8)get_rx_buffer_desc_fs(header_desc);
-		last_seg = (u8)get_rx_buffer_desc_ls(header_desc);
-
-		if (read_cnt > 20)
-			break;
-	}
+	/* LS, FS and the total length stay zero until the device is done. The
+	 * index register can be ahead of the descriptor in memory.
+	 */
+	if (read_poll_timeout_atomic(READ_ONCE, desc,
+				     desc & cpu_to_le32(GENMASK(30, 15)),
+				     1, 500, false, *header_desc))
+		rtl_dbg(rtl_priv(hw), COMP_RXDESC, DBG_DMESG,
+			"RX buffer descriptor is not completed\n");
+
+	/* Read the frame only after its descriptor */
+	dma_rmb();
 }
 
 u16 rtl92ee_rx_desc_buff_remained_cnt(struct ieee80211_hw *hw, u8 queue_index)
diff --git a/drivers/net/wireless/realtek/rtlwifi/wifi.h b/drivers/net/wireless/realtek/rtlwifi/wifi.h
index 23697704f..e1c426975 100644
--- a/drivers/net/wireless/realtek/rtlwifi/wifi.h
+++ b/drivers/net/wireless/realtek/rtlwifi/wifi.h
@@ -13,6 +13,7 @@
 #include <linux/usb.h>
 #include <net/mac80211.h>
 #include <linux/completion.h>
+#include <linux/iopoll.h>
 #include <linux/bitfield.h>
 #include "debug.h"
 
-- 
2.53.0

