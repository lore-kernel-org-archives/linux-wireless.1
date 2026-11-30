Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031789;
	b=C7Sw55WpCcbODk8pJNDXsEYzTvMy9J60gHAUWjmpYhMchlGkXxgCKKBAnjvT5XWw0ghv
	 u12gHlCaDj435TpCwrkjLsjNcktfGK9i7DLw8o8qYy9Oz27yyjd58tJTfP7vA/7jhOSRd
	 v/LBUri2+9kFRJPRQ7rbP6ZL3ZlftGOWfZ6WmoCGmlOcFVXwUlRC43CmBXbLtvPsDS5X0
	 4xrW46i/3OUGFS1ewfdRCBp0ohtPUfblJusHmc4JQFkyJRr/5PZcyAIbDUYSpiFm8+otC
	 4zz10hXYH9qgAlXfPJGF4LUqHRDIq5CM4vdhhCKIHq0p+7eSELZBmWOpeyo4Fc6Etdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4J6uJyxdPEe6oxB1mPUAYITy8MRic5eWkCLiS5+McZI=;
	b=wcV3XABucMvVIZJfmpODCsKuaW4XoSbo7rZ1mT1ynSdbliSWdkwRu+kzU6L/vZYo17Ag
	 06w4YRzZF4720fpM6W/Vk30NZGdPj3OYdHYHq5YmdKvpEoynh9QalEVcHPRgTmi/F1Rov
	 9Qwvfe4q+wVYURmIlnBTYEyiu0pO6r39DNXQZr+AOgXJ8D8s8QRCnmFJ9HWHocM/iJ5uB
	 qasFjXaYHB17cz/C1AySQL1dYtI7yBz49cFJtaGVFBMPHlW+cHt3dlRDo6SmDgU9kw2rF
	 T/HDM5QDox7kEOfpPIZsVPHcg9qxwWZZYAAZMzjQW8FRWCeWHopRVFJDbB/r/FC7hbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UD3lJGjp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BD0606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BD0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UD3lJGjp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so79185615e9.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031787; x=1796636587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4J6uJyxdPEe6oxB1mPUAYITy8MRic5eWkCLiS5+McZI=;
        b=UD3lJGjpPNamoCZQ8+v7N7mAcXqchDhbEzTaL285NSkYcfl/7Stw6NuHanMN4mvoJU
         b5vBC23WoSDIpvGexWLSND2ENKp59dwneCyEpVd8l0dvqB8SkRjG0CcmzExwaX4UY7wB
         M+SPNT0UFi7Y5ARYIxXeuEBuJ9607ce5mOnxTgTx9/KG8+g9OqS+8xJc7v4qaYdQO6NH
         Z/p56mX9bVzLmxNbdO7yheDEK5z5zlOreg6ktILtfVRSCEd7DfuOY9D/qFCtigv+uFQx
         4SOLNnv1tQEjG6EzORViBW6V18r2uDmMwyRjSL6yZfX9eFX7oJJJGVqwxiRqGMkcED4i
         3vZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031787; x=1796636587;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4J6uJyxdPEe6oxB1mPUAYITy8MRic5eWkCLiS5+McZI=;
        b=LM9cYyD7L8q7RlrRFDz+sLbLvRrbm0Di48xFz9P+5tjKai+OqLYnRfwpf2UPTWix6y
         JyzWvR161l8zLTcilnz5QXzkN5TxuXV5PBgUmODLK7euJnw1FzdVq+tqAAI9JxU4vKDN
         ZA5S+smXEZtPOp31PRTMdFPayNUh0gYSLldPqa01gW59YmKvdqA4Ji9WizBcB+lRkflu
         iuGRF1geyovvC4pF2lTTdlzTVmdZD/3rruTw6+PwMXc2uIGVa17PrqJqmsqwpa1nqXNf
         2+GTAhRLkZcsZ2W/O1tDMHqiC0pwVcd34WanvzukbV5dvQ4LIOCLSCiVd/wjkUdtW5cf
         fkSw==
X-Gm-Message-State: APuU4Z9OrDqYmAgfXIkIDpIuLGv4PiayQlkC+NVjyZsbXF8zw73NtjFY
	BOJuMvKudB4CW7o0wOlmlxIhO0G6xkV5gj7lfDMNzhta1fFwKbbDS7EyDL8eFDRo
X-Gm-Gg: AZFdTZeSI/bl3xXRjwvJFjXQjk35xH5EvCoW7Q8qu9L8w6XXBmUxofGn2flnZzBxD5/
	qYaW+fpIPWraOjumFzcYRmu06CIwPrzfOWukUce7ima2Oq8mV5gxldyQlVB5OUtrrepczbRoBPU
	KLoV1G3OSuchgKvMoc3n/WYRfdNdFnUbTgEgCoradEDYz28H1bOkiZpue9uIepsbP9DZJZN/Y0T
	TDqnkHH/7o9TaBsIlUKs8rVyTE97epCCHpnVZHzXgiP65s6pG0kdp2VmESS9UklF5hm6KNVHiCJ
	9msNPdqauv2s0jdYkv35my9odD0srNZRM4uHw3IPhIP8fHa26VONbw/Bk0gKRDzoUFEJ6w4v68+
	a2tEAnAnX9f0xLvA0jUDPRpEBKm6nDHlLoiYcxU+4864p+voPRcptILejdAf13IzRa4d0bF6rjU
	+7qyezC3mUy/B2oMNQoxEET2uYWkmmpEfXoJzqCvqlxaeQz2hYY+eeWTEeFVymzFEvOlGPZJ6e+
	nyBZurouQ11JGaY1WrqEXdI7ibBBCw8ErkI2ytX5vSdLxPr8l2mCUUIWGl78b+lEPsb6MbOQStP
	M55FB7vahAETNBvoDA7blt8G5r/BLCGPPtCwZ7vc52Z6dJ2NWBGRCQc=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr209157875e9.8.1796031787385;
        Mon, 30 Nov 2026 01:43:07 -0800 (PST)
Received: from localhost.localdomain ([89.36.2.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm901988335e9.2.2026.11.30.01.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:43:06 -0800 (PST)
From: =?UTF-8?q?Antonio=20Mart=C3=ADnez=20Ram=C3=ADrez?= <antoniomartinezramirez@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ce: report no signal for frames without PHY status
Date: Mon, 30 Nov 2026 10:42:32 +0100
Message-ID: <20261130094232.8734-1-antoniomartinezramirez@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without PHY status, rtl92ce_rx_query_desc() skips the PHY translator but
still assigns recvsignalpower + 10 to the RX signal. The PCI RX loop
reuses stats and clears rx_status for each descriptor, so a missing
measurement can be reported as a valid signal value.

Tracing the original driver on RTL8192CE hardware recorded one RX
descriptor with no PHY status, zero recvsignalpower before and after
the query, signal +10 dBm and RX_FLAG_NO_SIGNAL_VAL unset.

Set RX_FLAG_NO_SIGNAL_VAL when PHY status is absent and retain the
historical +10 assignment. Follow Ho Jie Feng's RTL8192D change,
d25adca7a8d5 ("wifi: rtlwifi: rtl8192d: report no signal for frames
without PHY status"). Limit this follow-up to RTL8192CE, for which
physical hardware and the original-driver observation are available.

All eight rtl8192ce C files compiled and rtl8192ce.o linked with
W=1 and no warnings. A full module build and runtime testing of the
modified driver have not been completed.

ChatGPT and OpenAI Codex assisted with RX-path analysis, adapting the
RTL8192D change, temporary tracing and drafting. The requests were to
investigate this hardware and keep the proposed change minimal.

Link: https://lore.kernel.org/linux-wireless/20261130005208.3375-1-antoniomartinezramirez@gmail.com/
Link: https://github.com/pkshih/rtw/commit/d25adca7a8d556f24816b67e6b8e5aab62e920de
Signed-off-by: Antonio Martínez Ramírez <antoniomartinezramirez@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
index 9947205..005093c 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
@@ -331,6 +331,8 @@ bool rtl92ce_rx_query_desc(struct ieee80211_hw *hw,
 		_rtl92ce_translate_rx_signal_stuff(hw,
 						   skb, stats, pdesc,
 						   p_drvinfo);
+	} else {
+		rx_status->flag |= RX_FLAG_NO_SIGNAL_VAL;
 	}
 
 	/*rx_status->qual = stats->signal; */

base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
-- 
2.47.3

