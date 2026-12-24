Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094350;
	b=hOkotpxPdwYuE+bAga+CGv+Sk1lWlMxMYtSSjPUJOBk8dsv4hMgwW4HP44sEyJO4JzfS
	 mNwwATRODb3QTUrbaEp3KHsJ2WhP8/9HeIkOpkA99grRp2VV67YHvLeJLl9B4OPQ1zdpI
	 wdlEdbZZDZe6VcB4XwppVYbrOhGub0WPUx2CRyLjJIW/NB5MwunMqp4czRQ9LG0NW/cx1
	 UE3NaEiQyv0EZ+oN3bAzrY8hi0/RVdFjRllnDXsj+xO6TIVGb7+TwUYnp+ClDNlpwyZKq
	 gBle/yCOnHwjFJzz4opGeIz2yaVcm6gCD5XjPp5OhLEz5wXugcBxjfjYVc1r/OkvjXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094350;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=hX83pBLlCepmkycmZhTJp+vvhJSXjs5bdJe2Bdtl9Xg=;
	b=hTkAhvhaqY4LsGdOSrFwe0F1Ze2Ki/zayiGm3zOnj3rQEFIYyZycSK4oldQ6wCcziT+z
	 O07uiDppnv74HNbr67jEjKPSknhgVQbDv5MhaSZdJwnR88GDcBItFDVHWGq6IV3YA/ZTW
	 wb22UDxBr6r6+AUO6NFUduyRf7S4Rx9VpR4LdjYs9+JwIgt3DKA62l65ZfPLinXViChWc
	 +CFFFriunOXrSPa4GDFU+Qwa+dWc/W3vMWJeTOT/KEkcSpj1w3+FgR2o/6Nh/DcTig4KU
	 bf9mwn0YKCKOQqw8ZMo0Z4BADKcdK7DmdngHrJfrkl0lvKv3T5+oRtUaZphMJLocuzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=owKKSYPJ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC45606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 06:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=owKKSYPJ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO6d6pO53185073, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798094346; bh=hX83pBLlCepmkycmZhTJp+vvhJSXjs5bdJe2Bdtl9Xg=;
	h=From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=owKKSYPJ30nSOWTFKplXeJVU0mJWngJ8Cc3QPYCuKl2eTFMK60KV+Dmmzkl2izuK2
	 qLOPMmOCfLKLVDRTXKf784uSWhnahN9KBaJh1IXGdfSkNI6+Re5bJDj4FV/S+Xs6pk
	 TFnjFCzRoOxSHoymSxO3VJThMLzQXkSSreKq+Tzd1QaHqubRAVdc97oxFYf9EF55Pm
	 +rFundjpoIinOfZT9iJVrfA50OfP73f8DdRFwkhxIDeMO+O6QV8MLAR8rlO8mcP9aC
	 X8TGs+Wr3VFxtZWAinMzTEPX7kqZIJjJYtzG0p4GtPgkwd2bnzt9m9ASAZwJ6xHxIx
	 PWItKOavI4hdg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO6d6pO53185073
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 14:39:06 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 14:39:06 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 14:39:06 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 14:39:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
Subject: [PATCH rtw-next] wifi: rtw88: 8822c: correct index of backup RF for two paths of DAC
Date: Thu, 24 Dec 2026 14:39:06 +0800
Message-ID: <20261224063906.48311-1-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain

The original (wrong) logic will backup both paths' values into one
slot, and restore single one value to both paths. Fortunately, the
backup values of both paths are almost the same, so it doesn't much
matter.

Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw88/rtw8822c.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8822c.c b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
index a224a30bbea3..7a668eadc0db 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8822c.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8822c.c
@@ -128,8 +128,8 @@ static void rtw8822c_dac_backup_reg(struct rtw_dev *rtwdev,
 		for (i = 0; i < DACK_RF_8822C; i++) {
 			reg = rf_addr[i];
 			val = rtw_read_rf(rtwdev, path, reg, RFREG_MASK);
-			backup_rf[path * i + i].reg = reg;
-			backup_rf[path * i + i].val = val;
+			backup_rf[path * DACK_RF_8822C + i].reg = reg;
+			backup_rf[path * DACK_RF_8822C + i].val = val;
 		}
 	}
 }
@@ -146,8 +146,8 @@ static void rtw8822c_dac_restore_reg(struct rtw_dev *rtwdev,
 
 	for (path = 0; path < DACK_PATH_8822C; path++) {
 		for (i = 0; i < DACK_RF_8822C; i++) {
-			val = backup_rf[path * i + i].val;
-			reg = backup_rf[path * i + i].reg;
+			val = backup_rf[path * DACK_RF_8822C + i].val;
+			reg = backup_rf[path * DACK_RF_8822C + i].reg;
 			rtw_write_rf(rtwdev, path, reg, RFREG_MASK, val);
 		}
 	}

base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
-- 
2.53.0

