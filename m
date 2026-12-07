Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683737;
	b=YF6HTjtNqrlJ6dowQVm+jL+PWtqVh547/jFxDNCQ41GszaCsLdob3Ii7uw1LixEaFSto
	 KKZfXhFm/yQtDWZxG3HXRzlSHcfVOfTPBrVgVED8eUtMGLjkjxAtbQQZFbwCyZssqF69H
	 l1trov24i7XAVSnVtb+KmONiGj7eCWGoFIY7wKOyXDS9zN1LqvYDwje4+y4+C5FeOuaig
	 jMyGslWLqHvkd15HYO/NLGGfZzADd8CNZDluXnof4Ya346dDJS3c+Y+9pkBXkN7cgE7zS
	 qhYSN7VU2/TU9z2enXmHGbAlffFW9doC8e0np99JjSytu0dTl9wwKmg5A/+3tRm86Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6Hr+uCK1NfGsHHF5yBorOaPU39I+z8v64S2L5bxuCE=;
	b=08jDDdJZWHwErfyhA06Q8JzjXPdQpeyqj3c4gumCg9YnEktQcV85/xAEzFClbZSMY5a5
	 ZmLjckiOhOjDE7lc0zLo+3OMI31BIbTCNoCvUsB+QQgOm0N3zyfcal5BM73RM3sOwr1JO
	 nwTTq0lsHtyvdRCkYuPOcNdE69kklGdqp3zLU3ZXzfNb4XL9Zh0bcR4z83bdisFL4wiQD
	 EyluOQiucKW3uPlcF7rescfmIlE6oDvfNlVXQaLjeoJK0LqG65+6yCmzD0fyQP4+M7HMe
	 mIewqOcnlxK8Fvmn4atgUivgU9WjZYI3HQPsMjpW1fTBbGE7tVKFVt6iOenFSR+HrgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4Ur2LLo;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96040606A686
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 22:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96040606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4Ur2LLo
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b59dfe466bso4597858c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 14:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683737; x=1797288537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6Hr+uCK1NfGsHHF5yBorOaPU39I+z8v64S2L5bxuCE=;
        b=k4Ur2LLoAVETd4hnj8Z+14UeNGcuWBoU5tMhkx9MqTYc+gPUtP+paAayVFibxZR1Y8
         pQenIUL/UyW8GZnTz25S6MFKh0ph37zwOgoMoah6YWN0z995rkdfLDLOg1rfClSd0KZv
         GxCTyJhxWk/EacSvem0ZK+EoA9d1wkxrRUCkI2jIeabIkqeKIONmm9vaNlKXD2VwoANy
         jX5gZgK1yu4Xba113QLvXLBcoeZMhopNnsx6QAmnJ6KtYz9bmjbKVbGQzgcBL3+rUKoP
         GiiLtBGOgNrlwGiNEbk50Dd6GmvuwMmY9uWclZdUs2kIqTbnPkykjbir+LMMolFatWe6
         dmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683737; x=1797288537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6Hr+uCK1NfGsHHF5yBorOaPU39I+z8v64S2L5bxuCE=;
        b=QF7hF8qA2Ylw5ZtAWBiniadJ5f4OHk4o3xWyRbLiLuQT+WmW84FBWqJiBQXmVz8+ey
         J6mOMVoqH/dSAfteQB0e26GB6bIDSeLZEG5Nw1O8sBriObo0jjSqC6+uEpd/mtTAFJzP
         maGtWhqeVMRqbvSiu6BqDNJoogO65RrC7MahEpvKTfq/+EcSeYXaDgVdHYgJp5V+GG4T
         DP7wd4FufUeeep9Mx2gg+CGuror+U+jNM51qhd9rXnFezXKEH9/xneFtjmERbA+3nrwG
         5VLyfIl7/PtUgugr65omraBwipkV4/Ww3f410QUa58oiaxPsjgoql4K3NcrDe02lnbCe
         P3JA==
X-Forwarded-Encrypted: i=1; AL+hErHduycjEqEc8eck1/TjPZ/Wf9uyFR96j0UazT6lpXC2WuqLhT1/TPc6EwKKKjznxFi3TWevguCSTQxgXowFEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z85YMiXWfkY0gk2kqRJxYYanihDmBidx3aMfh0f3GvmQRhoBBOt
	AEnxjIj3aWmywmMbmJChoYJuYGgY+r8vHRvkSrTn7FrrkP8ZDDZGHOOI
X-Gm-Gg: AZFdTZc6MN4cgek8ZRa4/fJSoOaLRSLMUYXZqAaGb9oUNbOQU7zObKJy9Hr02sVOUIM
	p82tDvrReP62YQpP21BbdPwZIMQlRasA0nilHgBY+IAlReCP33C0lC2be1ibfkAFQm/n0YfPHSX
	XnnlIAPqViiex2QV8+CN8o6Wk0yKLTl8luMnOuEG7HCixqd5x+Q+mSCboyizMQXO6jy4Xai/HJ1
	qbdEJYWaxZnqMXn1cTRIksRDgivzOcspdsBSlKEdVW0+v/U+gV4VCQsxrJmnbYhjuCySQpP1TS+
	fiu02vLQNQEj0hXzEGPPZ4teVVh4I1/XACQWwcVI+LGhJvr28fcnkNwtxftu8UYFaVdpLMxHD7X
	RHT8/iHic2NMWd4wJcC0/eBrRkh3kB5EiEpAVSEFP+vwN6yW4MF8w/lm5nyy/br0jL9T2MRDSY3
	yPHNnqoUMr96QFmUnlh2O6iLHriBnTRHTuCNCPVyhfdkegjDqHxRsmdHlksvK3bRq3bWQ2i3klQ
	nobQsEaC53kjBFCfmQq+a1+GHInuIh+9YsF5VVK/StwGTBgHziLjlsNaep3nnSx7ebM9SchnXDd
	ZwA3eZK7rrA7zygCK4ulyg==
X-Received: by 2002:a05:7022:6ba0:b0:143:297c:276c with SMTP id a92af1059eb24-1b5d7112baamr17453467c88.33.1796683736485;
        Mon, 07 Dec 2026 14:48:56 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:bf03:902d::31f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm37904033c88.13.2026.12.07.14.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:48:55 -0800 (PST)
From: Augusto Carneiro <gutoohk@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Augusto Carneiro <gutoohk@gmail.com>
Subject: [PATCH v2] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Date: Mon,  7 Dec 2026 19:47:55 -0300
Message-ID: <20261207224755.76296-1-gutoohk@gmail.com>
X-Mailer: git-send-email 2.56.0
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

On the HP Laptop 17-by4xxx (board 881B) with an RTL8821CE, the firmware
repeatedly fails to leave deep LPS, logging the following every 2-4
seconds:

  rtw88_8821ce 0000:01:00.0: firmware failed to leave lps state

Each failure can briefly stall traffic, which hurts real-time traffic
such as video calls. On the affected machine about 19,000 of these
messages were logged in 24 hours, with good signal (-37 dBm on 5 GHz).

Setting rtw88_core.disable_lps_deep=y alone makes the errors stop;
disabling ASPM is not needed. Add a DMI quirk that disables deep LPS on
this model, matching on the board name as well so that other SKUs on
the same board are covered.

Tested on an HP Laptop 17-by4xxx (SKU 568B7UA#ABA, board 881B,
RTL8821CE, firmware 24.11.0) running 7.2.11:
 - default settings: about 288 messages per hour
 - stock driver with rtw88_core.disable_lps_deep=y: no messages in
   60 minutes of active use
 - this patch with no module options: disable_lps_deep reads Y and
   disable_aspm reads N after probe, and no messages in 20 minutes

The problem was diagnosed and this patch prepared with the help of an
AI coding assistant (Claude Code with Claude Opus 5.5); the submitter
reviewed and tested it.

Signed-off-by: Augusto Carneiro <gutoohk@gmail.com>
---

Notes:
    v2:
     - Disable only deep LPS; drop the ASPM quirk, which testing showed is
       not needed (Luka Gejak)
     - Also match DMI_BOARD_NAME "881B" (Luka Gejak, Ping-Ke Shih)
    
    v1: https://lore.kernel.org/linux-wireless/20261204233611.3062683-1-gutoohk@gmail.com/

 drivers/net/wireless/realtek/rtw88/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index d612a6b3a..4eba5f5fb 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1810,6 +1810,16 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
 					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
 	},
+	{
+		.callback = rtw_pci_disable_caps,
+		.ident = "HP Laptop 17-by4xxx",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 17-by4xxx"),
+			DMI_MATCH(DMI_BOARD_NAME, "881B"),
+		},
+		.driver_data = (void *)BIT(QUIRK_DIS_CAP_LPS_DEEP),
+	},
 	{
 		.callback = rtw_pci_disable_caps,
 		.ident = "ASUS TUF Gaming A15 FA506II",
-- 
2.56.0

