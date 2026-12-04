Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370595;
	b=gfqNFu5NpMmTgA9FmnYIBPGmm+gZSes5qsK7/sJ3Rlg+F52gw99BKx/PvZzqeP/C8NlT
	 VA1l9J6PdadWbxS7Qr6h9le07qOP7OkYFlnB8c+xy/kYN57P532/XvTWmgUQb8UeyvVtl
	 Z91zU3rm6iltaO5NC0QAcz8BJ5/dnKS4KB43GrwTfU6L+m5wd8Pzg4Oyq0IbCXnhQaeNO
	 Qk4L1hfdCkFWfeBwmKZpJa4L8fwznrt0I9u9HbXsnU+vVG1IilW911tXC1hzOA3gv9Hlq
	 rUixcsTN2bu33CPJouwKOmPfVu0dbXcKrDSfXSqBZ5tve7om6JLAGbhOSPgEKCsb1jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/0ZbIKbXap08elo8Vv8Qv3ZC/c086jC93T+cRlXj61M=;
	b=KlJnNNM4e35cwQoW794dT0hV6rHrfvbbCOCZTgHVP3trU5eBZmFrYM6dOjdMnissOOqm
	 ab1pbY5F6ZL4dqm+2g5jfcEuDpCc3Ptynm0ZtElJrmPzTUtUCDR7wFbe6rZJQH/6Q/ygn
	 CFPU9tDjL1YGDmuljUNJxEQQ3fmTS7Ekw252VCyI5s1OCALbMwnIy1Qv2bL2gtd1VtwwJ
	 +jwHeYbiaclafEQ3o1c2X4jEaf93Lq2UfweTQ+M+FSV9VPuMyrKQ/rxV153i5Ieb5+mwi
	 zTKW6LlaV9sjo/KNKnWeYBd81GfMiJZsmSG/wOTH3S7vZ2ptRCDSuwK5+5X7Gaoqoig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI52KqeR;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE441606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE441606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI52KqeR
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f052ae3c86so4660515ad.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 23:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370594; x=1796975394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/0ZbIKbXap08elo8Vv8Qv3ZC/c086jC93T+cRlXj61M=;
        b=EI52KqeROn7Bddx+4fbeSejgJwVJTDDPV5uW2spt+zJn7UsGGroFX4GAMyHVE5R/nk
         Du60BILsHk4NEaRBwLRWh+/wy1vDtqdQs2cXFQUsSnIbUQjfRyNkXUiK56wf9V/6Nse3
         flJl30zKbSi8pn5w4igfo0TW72zNy+2smePmSw/oNCeFzjHfZ8KfVDubEgud7ATNxUGH
         H0FM4JR9sCes4ToS8+GHmMp0Y41C27MEgs4IhmiCRKwE7HmSEnTkzP01D3s08Pc607Dm
         l0Eoheve7MrSYbdRHTOrrkuC+JnEIWtk/jyzaQNwaM/VAJH+wysPds79Acng5ji843Cz
         G6bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370594; x=1796975394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/0ZbIKbXap08elo8Vv8Qv3ZC/c086jC93T+cRlXj61M=;
        b=PfpcQCOPEM9uyZC7p7UXJdkr8GeU9dpk2WyUK959Mz9VUV9q4Le8CXRMqY25xQ1dYB
         StdIqhLcr8FLSAMiSEokUPqEFrTx5cQG9BRqNV/GEAe40j5QhyvS1DWL+uYKcllEO97p
         Uy0U3EnMkiEKa3JLaA+HRpbrDRMfpyobq5Kcdp4pcIxLhJUAPefEtu0x64dm5bBVtXG4
         V6qnPU8FoiZJ4C+Q71o5wF+90L2zxVS21arxQjF6zMNX9HMZKy+ometIzqsRXVjckRUG
         /cLwH2amGRV75FB+Vgq0WIe+YlMZQ4KL6PXo2erNfloUuP4Ov1/28ijdbBpJ/TqDZu2h
         nXKw==
X-Gm-Message-State: APuU4Z/lNz1bBdudpCU4eKcFetls1tKp0Yqp7nk4uQHjtcTY6pfZE+Kx
	DAzaN+joJjCiKZBF/NcBpry43MABT9YJWgxcfAy/OrhHizlMtMtri5L6/xiKSQ==
X-Gm-Gg: AZFdTZe8tda8lfEPiV+LBw6ZuvYcb92te+bwn49ns9ZWbXeOZnASgQszm+jhnltCawh
	IXTLMJL8y3VLwlyMRyk3Zes+nH9YxBGulCkteL041jOShJKQpE+ee4tJP/3HBznN7ZGjQ9Mrdgf
	M1daeqCSD/ECAcccsfZXHbEQRPLj3KwTHCrx61Ozb/wuoOFrA4nmxAHAbTiF7/NM8irZOx9YIFV
	GYazn6BOys+iyKVoBx10hAx68se6ylfsm5h2U15/Mp5TWy54Q4TxTMBHIMuj1HdHMIMOeW8VkQY
	HlFpsEI1j0QaLy6x/sAo+maFbrB5lHmvLYYaD4QuwSKxL0o4y+p/ZuBVAeWiislhrwUtqvhgfCw
	MaBiSNn0w0PZarr4iXMtQbnL8TteFExmIfLcDVcZoA28GT0Zw1roDOu+rhokNYkJ2nsK3T+p3As
	WFFyQbwWk8/qBVmHG5PQiYsOF5JGzq6pvzykd5xidNq3qxacCfDKDCRGPtV1eApvoBsAEODtCjn
	QTSwupKL08iXVswCqBrfbsYoB+T9S+XMUWdWBAyeh/J6sOY/MgFaUBwqZmqln0/CvYTMtduQzXq
	e6/1W93rNLRayhhZAeLCVHLp7U1FkVaRBDApzE+PUXv8x5YUzI46RA==
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr918926a91.59.1796370594039;
        Thu, 03 Dec 2026 23:49:54 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412ccsm6994345ad.49.2026.12.03.23.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:53 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 3/4] wifi: rtw89: fw: check C2H event length
Date: Fri,  4 Dec 2026 15:49:43 +0800
Message-Id: <20261204074944.2942452-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
References: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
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

Nothing checks the length field of the C2H header against the skb. If
the header claims more data than arrived, the debug prints of the LPS
report handler read up to 16 KB past the skb data, even with the debug
mask off.

Drop such events in rtw89_fw_c2h_cmd_handle(). In the LPS report
handler, check the event length before reading the counts.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: Check len instead of c2h->len in rtw89_phy_c2h_lps_rpt(), with
unlikely() (Ping-Ke Shih).
v2: Check the length in rtw89_fw_c2h_cmd_handle() with unlikely()
(Ping-Ke Shih).

 drivers/net/wireless/realtek/rtw89/fw.c  | 3 +++
 drivers/net/wireless/realtek/rtw89/phy.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 89559454ebe2..2eb77d4c29de 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -9701,6 +9701,9 @@ static void rtw89_fw_c2h_cmd_handle(struct rtw89_dev *rtwdev,
 	if (!test_bit(RTW89_FLAG_RUNNING, rtwdev->flags))
 		return;
 
+	if (unlikely(len > skb->len))
+		return;
+
 	switch (category) {
 	case RTW89_C2H_CAT_TEST:
 		break;
diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireless/realtek/rtw89/phy.c
index 133b591ffa7f..d1682bb9fcc8 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -3449,6 +3449,9 @@ rtw89_phy_c2h_lps_rpt(struct rtw89_dev *rtwdev, struct sk_buff *c2h, u32 len)
 	const __le16 *addr;
 	const u8 *info;
 
+	if (unlikely(len < sizeof(*c2h_rpt)))
+		return;
+
 	/* elements size of BBCR/BBMCUCR/RFCR are 6/6/10 bytes respectively */
 	cr_len = c2h_rpt->cnt_bbcr * 6 +
 		 c2h_rpt->cnt_bbmcucr * 6 +
-- 
2.34.1

