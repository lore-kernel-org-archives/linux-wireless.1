Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322567;
	b=YwE1YbbBTdvzRQg3u04UrVnbIt6lD/wyJsGkjjL04vbXomqApISBbjX1H97NJw/J7r0h
	 jCnTxjqyOlfOBGc17zyuCkj6x9V5FoKf2EpUzLUIYq7553FVm7gR5/sHr/cRGLqjAy3Dd
	 lJb+KgiWW35FPzRYOX3p5bSwJjKrtFa0ewrvjYLRmWkfbVWE+gBATt8WcEYkRuEn9Usdl
	 i/uDPKvEqxty24hohUhotzal0tTojpnt/BlL9VmEK3x4E0DfkTwxwLc5vkJbXTW3sLVoS
	 RPiAqk/QV43JSjE+czRLvoIhBiv9GjAvoNPwp1THue6sBvcXx97f905hC9OZONCfhpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9V0Q6ubNuac/JRpy0O4rDYE5wqK1sM9D1r4SXjq9ZfI=;
	b=xDMFDmJ7BJus4TOSYYea8NlycaTqpT6q3/VA/VcDziLyujeUIXkqc3YJci29mNhCBOyF
	 zTVAG9U/WkUkhEyP7Sh7tMKQQ69D2tufXWc6rrq4I1X3p4JuB8KBnmG7/jwx0l9ogikdp
	 QFkUgAtSHHqCFGcVME33EzKWTO31FiO5E5x2PzEJBdTo5xk47LnnKtTR77Scb3nurDAJA
	 /468SoZcDx/Kc7iG4V2FK0yrJvmVonMOv5c24pCrcROqlBYovwYG/G7yD0MZ799HDfaeC
	 /pD2r9oVNDdd6edwRqVnc429Niqb5H/AUOQe62CWXzfqIqAUJAncaCIqkZX5vOUHbng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siaIsxlP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C3D606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 18:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C3D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siaIsxlP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso732155e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 10:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322565; x=1796927365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9V0Q6ubNuac/JRpy0O4rDYE5wqK1sM9D1r4SXjq9ZfI=;
        b=siaIsxlPLB3rwUgI8MyWZpfq/pA6edctuKQZkPBIoDfvUEAEPE3dSD19CRE1qlgUPv
         niQrtubfQY52vtpr8+2HCREz+w+reX5yKTdKNpw8Y3PldX/ZfywK78f0NFzSciWTST87
         lB3C6hNg5z9mZvVLKtNYpZn7PbtdNCuLC+ci8reFGkoblnFiZZx6B8P1VToS9hQF44Q2
         lbnoAeYu2oFi3j5TqMYfnSuiODAp8rqljDYr2mwAEEQ/sONpRQaOa5ay0OqV/rZLfEFN
         d1fpLjbYawvFnubZCYv/IDrLdCcST7olu9hbcMEck80b1wjWqkz78nbzGDNR7sHvPlbG
         ejqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322565; x=1796927365;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9V0Q6ubNuac/JRpy0O4rDYE5wqK1sM9D1r4SXjq9ZfI=;
        b=kEBnAxcQCPElLupT4bRdQmIe8FQh/LtxDmDJIYGTzR5RBXIhlxGdzEvW4NzVmTnnNK
         BAnJlrYqfdVqjdhJJb/tNy0u4cwJnczDRqg0wpcImMV9xE6h7zZ//6KMUYPp9LHQhyjZ
         ug2VBJOLMKV5cG3TOoMW2E5XJSnP0si1sv852E/NFlXP1cX3EP6/MV2MPAdwYKkOsZsR
         MnJWE64ow66vVyGPk9P1GPRad55lY6pt9uz5nhRGWqz4XHmBauQjR+mTBCPdJ+CXaMZh
         0WRGoo1bg79gv6sz95SIBfFCn/9MrPoOf6X4evwu7/2PZa3p9XxCcPkX6bfu/LCG+Q3v
         gYRA==
X-Forwarded-Encrypted: i=1; AL+hErFM65diSW9sC31SHu4PL9USYw8bZLO7jTEEh/NJR8F1YkJVuTIMGwCIMpfMXWGRW9kqWT31UrK9GeuUqW1cqA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GqAhAneRGf3O/f7DrHOtNjvv4rOzKqu0+smP8DmOJ8LnruVfk
	l+7Hi1UV13Kf2SOB4aiOHlx1w76EDVHFN8QEXI1uHhTbPEnFNg//vKip
X-Gm-Gg: AZFdTZcZD8kfRymU5JHlw7JL1AzXhEXPo9sjMTI+FZw7tONq6bq+2V7r3jKcsxh7CSz
	Cgp0sE52UExyD37dGeHewRiungAWrR6g+w5rql3nExP8Iez9oAC4btK8b1T5oEAtV6NjI6QJwdk
	iQnXCt29PW4Ejs6C2pU0iUvyQpgGNSWVV/OmWM+TL91CHFhlH/LoWiAmOgJ6wiKNbCf/2pZBp0Z
	eB5NHCDA32ghQdof2sW7rNV3XM9Tl88Y5Sv7MrC7JluBjKkAhZc9kBVVHebj4nnE64cSA4IYutS
	ng/zUiglM3QjBHMPU0ROyJ2BegfvjCnI7ugHfTsqBdck6GSuDE7Z7LEaxxInqCgffg5X27dB0zs
	5RZhwug5OypSc7zH5jjXePAMWaR/7ClrbmOOA+UEgEAJz5xlKBqa1D2S5Mt6vJlR9nkLGUF4bHp
	j+yeoiwZctku7avd88c35TQqNB6YGCSE5JGzp6O/ijx7zV/z3kaEkQKxvlgBGb5RT1R/mrlhqXK
	w/CrjfI6U8p9ecILFSgmpqNkGEQ6ATZNBw/lW48MDo7k1P7d/Q9aOXI7e7X+WqdtcRTvdwqswSa
	Ckq6t+lftuX0UlSTE0TqTRc4lQwU1NUMXm+6+27pQv87z6tvWepei/gu43piAcvroyWQ1mAyDlr
	68XYDZGKdazb5GD4EAw==
X-Received: by 2002:a05:600c:5306:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bb887ca0bamr781968615e9.3.1796322565216;
        Thu, 03 Dec 2026 10:29:25 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm100890535e9.6.2026.12.03.10.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:29:24 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: pkshih@realtek.com
Cc: linux-kernel@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] rtlwifi: rtlwifi: remove dead halbtc8822bwifionly.c and header
Date: Thu,  3 Dec 2026 18:29:22 +0000
Message-ID: <20261203182922.2544575-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

halbtc8822bwifionly.c and header halbtc8822bwifionly.h are completely dead
code. No Makefile builds the C file and no C file includes the header.

It seems these two files have never actually been in use, because they
were originally created by commit 94907e8d135b ("rtlwifi: btcoex: Add
8822be btcoex supported files for wifi only") with the intent that the
r8822be driver in staging/ would use it for antenna control, once the
driver moved out of staging.

However, the staging driver (and staging copies of these files) were later
removed completely in commit ef4a0c317373 ("staging: rtlwifi: delete the
staging driver") without these two files being removed with it, leaving
them as lingering dead code.

Let's remove them.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../rtlwifi/btcoexist/halbtc8822bwifionly.c   | 44 -------------------
 .../rtlwifi/btcoexist/halbtc8822bwifionly.h   | 14 ------
 2 files changed, 58 deletions(-)
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
 delete mode 100644 drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h

diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
deleted file mode 100644
index 145d6f9c017a..000000000000
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.c
+++ /dev/null
@@ -1,44 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/* Copyright(c) 2016-2017  Realtek Corporation.*/
-
-#include "halbt_precomp.h"
-
-void ex_hal8822b_wifi_only_hw_config(struct wifi_only_cfg *wifionlycfg)
-{
-	/*BB control*/
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x4c, 0x01800000, 0x2);
-	/*SW control*/
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0xcb4, 0xff, 0x77);
-	/*antenna mux switch */
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x974, 0x300, 0x3);
-
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x1990, 0x300, 0x0);
-
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0xcbc, 0x80000, 0x0);
-	/*switch to WL side controller and gnt_wl gnt_bt debug signal */
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x70, 0xff000000, 0x0e);
-	/*gnt_wl=1 , gnt_bt=0*/
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x1704, 0xffffffff, 0x7700);
-	halwifionly_phy_set_bb_reg(wifionlycfg, 0x1700, 0xffffffff, 0xc00f0038);
-}
-
-void ex_hal8822b_wifi_only_scannotify(struct wifi_only_cfg *wifionlycfg,
-				      u8 is_5g)
-{
-	hal8822b_wifi_only_switch_antenna(wifionlycfg, is_5g);
-}
-
-void ex_hal8822b_wifi_only_switchbandnotify(struct wifi_only_cfg *wifionlycfg,
-					    u8 is_5g)
-{
-	hal8822b_wifi_only_switch_antenna(wifionlycfg, is_5g);
-}
-
-void hal8822b_wifi_only_switch_antenna(struct wifi_only_cfg *wifionlycfg,
-				       u8 is_5g)
-{
-	if (is_5g)
-		halwifionly_phy_set_bb_reg(wifionlycfg, 0xcbc, 0x300, 0x1);
-	else
-		halwifionly_phy_set_bb_reg(wifionlycfg, 0xcbc, 0x300, 0x2);
-}
diff --git a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h b/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h
deleted file mode 100644
index 5fc66cea74b2..000000000000
--- a/drivers/net/wireless/realtek/rtlwifi/btcoexist/halbtc8822bwifionly.h
+++ /dev/null
@@ -1,14 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/* Copyright(c) 2016-2017  Realtek Corporation.*/
-
-#ifndef __INC_HAL8822BWIFIONLYHWCFG_H
-#define __INC_HAL8822BWIFIONLYHWCFG_H
-
-void ex_hal8822b_wifi_only_hw_config(struct wifi_only_cfg *wifionlycfg);
-void ex_hal8822b_wifi_only_scannotify(struct wifi_only_cfg *wifionlycfg,
-				      u8 is_5g);
-void ex_hal8822b_wifi_only_switchbandnotify(struct wifi_only_cfg *wifionlycfg,
-					    u8 is_5g);
-void hal8822b_wifi_only_switch_antenna(struct wifi_only_cfg *wifionlycfg,
-				       u8 is_5g);
-#endif
-- 
2.56.1

