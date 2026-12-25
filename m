Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188298;
	b=FOjtwFeSrVSWj7E61RFebMW9laKbpWYNEHVML/GDNXYqephkK9fnBeCvlctJACKRlk6I
	 LqulYSFX/TRdZEeDS42SwlJwZZ5fmDwV+aRYhtfmhQbFN3NjGIcn0AXv8iU/wEIx/Vimq
	 59aaCnYJIKQ0otAR16sMp103mO03hf3ShFbBv4Joq8wfC0CmuuURnscTWj4QwQSTz42lx
	 PolB7TmRXQgLOB9r9pTo/JpyD4qyms3mbZ3Sa0jNXZuJj9IeVUCvbCCjoZ6xiQDcRo1x+
	 BLkfJWYnwGiEIkWsMq/EWfDpRunnWyNSOu7udbQMCd2q6Cq2CPIaVRep7SkN7lGrfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hWjLdtCrndStI0fF3G62UuhJv+JLVtUM97/bA3LcUUA=;
	b=VCgjLGECplZuLC/l9r0vXG9y73b8uFUVstXvU7dt0b9i5TocOEvfhss7cTY+CSgxPOAs
	 JWp5hcuPntJX5v4ClS3Ht0wdtV9Pg63IXnUnjjYIspOecTPbAE//bRY7ipsVTtmEbS6SE
	 ayGxgcWANq8fbq8uaUolot/x34FjrRaM7UH8jRsEW/k6dKc4yavoP2MsUpewSz/+MCUCO
	 4ZldbB4ACQPJM0MaVf5RRd3NzirpEEy2hjL3xzr5ftmQWFxRHb0qZKqhKnY0qWUueBk/w
	 +9S6lebfQcC8HA39oo7omT+Ia/tIhF/mKorX6pH+0kkMO7fyKrFW4rzm7QjYiRsggfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwkMIYRw;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7A7606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 08:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwkMIYRw
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7a7d28898so14231135ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 00:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798188297; x=1798793097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hWjLdtCrndStI0fF3G62UuhJv+JLVtUM97/bA3LcUUA=;
        b=CwkMIYRwzWl+4m2gLjI3f1J+4jygJNErv1G9OtNdSiWwpkiIo09HvNtHJ4FycvvILw
         BmPuxpz0utnEhPtA1kVROfkzizsuEGlsh23KryHmMp3NIC3gwVILbEDHJT8a66U2ex5s
         MhHpcscrwKb2ckr4BKQIoGAu2uHqAC1xmiszNTxZTOoIl2Q+WHobzvuiHOmFU3ngJIQs
         SmOPk+vrqjb5kpYsGaoGLB2kRFQPmVF/7G7IgCsd+y0gWK7BhQeS90DYzZSjY2J8avO4
         cK7sUmBpmJLat7O5V4TdVADWoOFzcFsJr7csEpyZZCLhgm5OpLcEF7KnhuBT9CN6b6Ji
         rxXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188297; x=1798793097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hWjLdtCrndStI0fF3G62UuhJv+JLVtUM97/bA3LcUUA=;
        b=tDxiAU9uKznZQegLfiAptjHg4MwEN9XoTqHiaD93h3p56f3couIVAW/D6cY/w1KM+P
         VLGvhZq/m3meVExULs4FPpceuyV/uz3wVrxfFTxhcSFBeUHzPuOharmLS8Y23fnd5LFB
         gR7c8fxn/l2G4DWvTG1LIIY/uMkjC+AqXiJhpGAgDwguR6Gaa93WY8okXPcq5O4Fvhrz
         ZP7aslT95FBJcEaioWcp4chHQo6zSnF1hGnWkAMELxtA7OyGA1rmqONn4sx20QVzYcIj
         ujUGvrefApVSLZm3Pc9UgT/9627t0xBI6lEow8d3qZwcDZOHqKKAA8QoC8cyTYqpUkZK
         BPzw==
X-Gm-Message-State: AB4q+uF+pjtKaDr1fc6KK/wDiadrwjhl+b9cZFjXeXs2YulPFR2oE6eL
	FNIAg3TLhtp6elKxVCSMb8BojRkHvpJS3gL5fV/gCoCIMXP1gOTqKzyflJ9PbAORVhg=
X-Gm-Gg: AZFdTZdI4YvVqIxAAH0XGUYOnxDN6jDx+2VJAsasT+kFfP7Zmkr68fhNCxpR82NgKa1
	dub5JUQmwLowJJ7P283Yer9WlG+V7raxowCoNUfqe4Fy8uC3mhYERpYL+MlIA/Wei4SnPcv6XlD
	IQCN4Pa81QVn5AjSi+xmjdQiVjq7AFQ9p0aBKezRthde84MQVQskwQY3syIAXhRuqxTaY+zR4+2
	Ibt4JY26Nvm7gn4yC1JvzHVNmJsRPXUi9S0G4kINp4lMecvcnHZZULngf9NHDuWwZz1mOeNf+LW
	68bn5bLPNiDDQ4+wAn3Wruc6RPZkq/RkOcE4N8F5jE1Euicj6ka3C9I04NHccRtNgYnuOWpvvCG
	IhF53WeunM98hpgeiuwPXWp053a7gf7+5gHX+CSX6YGJgJEzkgQ9ujyAAMEtIagVU6oQetBQXK8
	3nXo0eaWU51D20Q/YPNWW7pmVxvox9JoR7mm/Wm08Ai8SGCOT1ChavMFZL0P1su/tRUwPWnzcCw
	j78c7/h8ymgx0NqOARmzIBCPkMw1V3LkWaUbefOjvmvCDrMKCF6YowVAM62DvPz47VIrLaiksnH
	mEs0MeoJsYOekG59SjBdhxpTovkysrMN9CBcQsxmTYNDZ1V8iILXcnI7VpwTfQvS5eLHq5bvlKa
	izR6Mq73b
X-Received: by 2002:a17:903:1a0d:b0:2f7:1b67:74e9 with SMTP id d9443c01a7336-2f7722710b0mr94472905ad.61.1798188297229;
        Fri, 25 Dec 2026 00:44:57 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm127573125ad.30.2026.12.25.00.44.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 00:44:56 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: briannorris@chromium.org,
	francesco@dolcini.it
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: mwifiex: usb: Wrap tx_data_ix under tx_aggr_lock
Date: Fri, 25 Dec 2026 16:44:54 +0800
Message-ID: <20261225084454.36984-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

mwifiex_usb_host_to_card() appears to wrap port->tx_data_ix before 
taking tx_aggr_lock. The aggregation hold timer mwifiex_usb_tx_aggr_tmo()
can advance tx_data_ix to or beyond MWIFIEX_TX_DATA_URB between the 
wrap and the lock, and mwifiex_usb_aggr_tx_data() then uses 
tx_data_list[6], one past the MWIFIEX_TX_DATA_URB-entry array, leading
to OOB memory access.

Repeat the wrap after taking tx_aggr_lock so the index is checked 
in the same critical section that uses it.

This potential bug was found by an experimental static analyzer 
for concurrency bugs. The fix was assisted by an AI assistant (Claude).

Fixes: a2ca85ad721d ("mwifiex: usb: add timer to flush aggregation packets")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/usb.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/usb.c b/drivers/net/wireless/marvell/mwifiex/usb.c
--- a/drivers/net/wireless/marvell/mwifiex/usb.c
+++ b/drivers/net/wireless/marvell/mwifiex/usb.c
@@ -1206,6 +1206,9 @@
 
 		if (adapter->bus_aggr.enable) {
 			spin_lock_bh(&port->tx_aggr_lock);
+			/* the hold timer may have advanced tx_data_ix */
+			if (port->tx_data_ix >= MWIFIEX_TX_DATA_URB)
+				port->tx_data_ix = 0;
 			ret =  mwifiex_usb_aggr_tx_data(adapter, ep, skb,
 							tx_param, port);
 			spin_unlock_bh(&port->tx_aggr_lock);
-- 
2.46.0

