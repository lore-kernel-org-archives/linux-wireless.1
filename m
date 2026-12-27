Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411534;
	b=gb2dQ/cvX35mgn/ZuQRs7bvdlOyBEMR1Ogln03865khogFxdiowqMU6V9mayxcANWo06
	 XjRTQNPUq4KMzOLlVSbLm2qAtm1tndOojRKUuiHf+sQrxSUhIF/oRBb3pdhh5DwtkpVh9
	 xIaJGz9f32GlEUGHz7bhBzRNZEdzjjxhQZZfMqRsd9UB9KONoBcI+Hd80VklCWmEXNYoo
	 GmHFfrE67xhImfUyIN4S3Wr6wtuMM+iv8kTSP9c9zPWg4lFbpxUYDISONAc/UQrOiz+RE
	 W6VTRxzEe4+jw/DeEKwv4titgvKgXTJOh5teTLPR2CQ4UpsUpfGqAYvyWUZuVc/bwMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i/IG1VtRyTAeUJDAgfA53OEBTr/3QTLUMV5tzsz3dqg=;
	b=yK6iqrKe6/flBWzrFzmMzIbvYiN97a2e+UPG68rq2wmPLYnONtCXkoRKGg2XozDnAH7R
	 AJkndaZHcilJGqHF7sCxf9S7zOCiqYBw7ow4S7zmnLBuj2NXvVr24cqKQwtf5kFzBwE0I
	 v/t1BiSQWIgCQmUrdnpQPtxeSonW8JiFG9PBsmxhjAqWOGT8FSyW36rYe1NLgY1Paltru
	 xpDTMGRf5N8eBTAENOdFT/r0kN7UOw11mVJj5wzOtiMoxyOVAcs8GtflQLb6q8g8FrWv7
	 PaAJIl0YUC4h3YqZ5Wz5Qt8pcT4xSw+0pXaFtLHgYi4t1Ix8Ozq8Nn8T8/xOoiGYGuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTiATBjC;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F4B606A31F
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 22:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTiATBjC
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so31356135e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 14:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411532; x=1799016332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/IG1VtRyTAeUJDAgfA53OEBTr/3QTLUMV5tzsz3dqg=;
        b=MTiATBjCKx7eExh7/tfGLcJW3X3/JN6oPFoH1hqleDnI0MRG0QkqM+ufqszm+F9Kaq
         u0d/Qe4HKcmoglyvK63Lg+yolPecTOl1guiiRjcSGw3PWsPIlB0cS6yiluJPsyxJ6alY
         Wx6yUbzKvmm7SW3Tww5WtqAJRiQSELHBTxMFP9StdctvOi43r5tg0CTf4k4C2cRM+aTA
         rIk4+Wt07pVuTRviZhCZVQrH1EOb7eTxZzg2z3ie3sLlBxMj6ILXQQmUJjEG6m5cr1eL
         /cdYKQu0I2AykMSIdigPUbBUHty2sKOm4bjnOiFAqNpmX+u79IGpcSyAEpNDVYJ0fFRe
         vBjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411532; x=1799016332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/IG1VtRyTAeUJDAgfA53OEBTr/3QTLUMV5tzsz3dqg=;
        b=vffVKc51B5HWY4yHdESdoN/Z3UN2xZwlqxwidJyCjSXfmT1+14XJ2UKoLBWnCM5Mny
         sH3R63iPN6DOW8B2fElv5FFdHbWL3eroMq52aI1x2TsLqNyAqXQqd8wi13N0BAvjxvPK
         LduxYwEaJKvLQ1QAvkcsH8NZ0H35u7MBPRw6+hnw08pxiLUghv8ZOvvO6iCqnWmDzkBA
         OJFXHp99sjhtXYaStShQoytaRgOFE2xbJH0MsWPONIs2C9qQqPeKEgil7ghCo65UXc31
         ksW3CQSoUJDa7yAlUC8hSNgmhgAY2HL8l/DHpIaeNsQm7W4MPhXSuXGjAYrdhGD41eI7
         TFZA==
X-Gm-Message-State: AB4q+uFuexL2iv6j2VOWS/iFq/olLQoFYzlZ46lDzTqb0slsPMMQmZuZ
	6ENeX0B8nFP9QGdqdz7wlkJPbpkAeIhultqihkiOAkx7WvzJ3yHNvVnpZmIKaHXMRcw=
X-Gm-Gg: AZFdTZdQLMd0Rul1tmmOxNF8IUQ9BCTVHkgL7RI8E6wzcravCEJcoxckz2nC8y9i/Ju
	8zgbUclR+m199J21XvHRZW9Uxa4QssKYOTiNsLRNiCRtrDRbkip/AIx4vXk/CtXcgwRRM5zHGlk
	Hv8SAVivpD9h3qatatLUanL15TlTcCssnqDiFrOvtbAX7skbubAc5PM7G9n8mITBNleUsqSPheH
	US0sFDuDWmYg6YnicmguegX+lvAFbtdy01ZkkIf5Kd831vFumRPZTzUawStgCgAyClapVC+m90B
	41Ch9MVV0ko3KeDdaUXMaEYSFmWPMc8WJkmpNFCQ0Mg85+xCObjeBxA8wyoGXq9WyjyBMPQPowU
	fHPSLQTRdAmkJ3dUlU2XoXQ4UC2nwVH8sUg02Ou2YrZSE9L7/VXMsZkxT3zcyWIstIAB0ybZYwd
	MEc01mr56UVB+jOIxqlzF+4QEiH3sfWdWFqgYNQiPpG1P4ljRqZHfJ/XAl+HLfcfw4K6bT/OGcf
	WBIPVin+uJuGM+e7Xvl98ZakcJgNtXhdRz4PXEcqICJ4cV02jkjv5kkFBROw+GDqZay76C+gIAb
	ibBv7hCjqSR0uqJJx3NYELvdPhRgY46CBji2LZlPJPUC4celu2BftB6us8bLTGLStoZPXT8UyG7
	nl/OcZmPDVHpVTE9oWg5MKVmT06NPTDB3W117ONzTj0MbxuIyOsvKzrFd8tUjHPUDBSKhj3Loa4
	Ri7xV2B7VlHsOPH9cBiiZUMvJUMLC0Ray7TFYb6khjaenZlDzUdWka3tkOoB/2lXRP5IZmxUi2/
	iHUBBnjQlw=
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id 5b1f17b1804b1-4bdcf89132emr276663625e9.6.1798411532031;
        Sun, 27 Dec 2026 14:45:32 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm456573415e9.2.2026.12.27.14.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:45:31 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: miriam.rachel.korenblit@intel.com,
	johannes@sipsolutions.net
Subject: [PATCH 3/6] wifi: iwlwifi: dbg-tlv: reject empty HWM configuration TLVs
Date: Sun, 27 Dec 2026 23:45:20 +0100
Message-ID: <20261227224523.63753-4-divittorioluis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227224523.63753-1-divittorioluis@gmail.com>
References: <20261227224523.63753-1-divittorioluis@gmail.com>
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

iwl_dbg_tlv_apply_config() computes the number of address/value pairs
from the TLV length, but the PERIPH_SCRATCH_HWM case dereferences
addr_val[0] unconditionally. A valid 20-byte TLV has zero pairs, so the
read goes past the allocated TLV object.

Skip the HWM update when there are no pairs.

The issue was found and this fix was developed with AI coding assistant
assistance.

Fixes: 1a5daead217c ("iwlwifi: yoyo: support for ROM usniffer")
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
index 53aa1e0..8096d50 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-dbg-tlv.c
@@ -975,7 +975,11 @@ static void iwl_dbg_tlv_apply_config(struct iwl_fw_runtime *fwrt,
 			break;
 		}
 		case IWL_FW_INI_CONFIG_SET_TYPE_PERIPH_SCRATCH_HWM: {
-			u32 debug_token_config =
+			u32 debug_token_config;
+
+			if (!len)
+				break;
+			debug_token_config =
 				le32_to_cpu(config_list->addr_val[0].value);
 
 			IWL_DEBUG_FW(fwrt, "WRT: Setting HWM debug token config: %u\n",
-- 
2.56.1

