Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026116;
	b=pK9FPLWIQqAKWrt92oYAIJigF1Oj4XWWBRVVRrYKUedo0QKZJpxN06mm2vXXlo6Miwmo
	 8U9JxJEGx3e/rOLxis+3es/bx9DFll/emu43QNh9rEUreOFE3H1UcI98kWY/GoCdVlS94
	 2iohAsXFCS0JpbtN+nRbgI2Xh0q1vn2TtkXs91a3QRPTO6FJqogCRDdPelZ5hvJdGoMgK
	 kbM9oj7+WR09LRE1W6hlr8gk1zDdriDOtvqcKsvZKrRxJZ6H79cVL/hDgZCFtJmPPtfzq
	 Oug5pJNkmb/vCIoRd//9ACqZeNiWfjrMbCxtG/8VXI0t11Bgs1pgA8oH8YayCInUf4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026116;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=+YRC4GAZ3jCgou/gp8QjA6vl10J3jMP6dcAEzuKp3Ik=;
	b=CsB6toR2F9nFs6Zj5bnwPA/WQX36Y/cG9yaSDlxMo+IZEvoiTstJtWEeLCEIK6ceMCoY
	 SWnpdMdO/cMVzwXt0BOFXxfWjiyQ1pWtHe+UISlHo2+Jzfp+n/JhD6Z/cuJIRUXp9aq5J
	 1zUw9ztPxrEGFY1ZrVGvjLdUWvCDrOx3xTBnCfzWuqBuxXCHcJGKtjke9aHQaYpbDX8h2
	 RDUIaGZ15sqIg0zbBvbcFE6pY8O4TDxFPyocLwaE2IbfW5QRFz6cMnjbTnTDzfJOwCzbR
	 6zRf3wg+Fz2D590hoPNL1Sp/Jgw1vhLuG4P9vfAske6zbqWPABDvI1E5oSOBaCkZ4TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=R4LlO2uH;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F98606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 08:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F98606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=R4LlO2uH
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU88V3W03175498, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796026111; bh=+YRC4GAZ3jCgou/gp8QjA6vl10J3jMP6dcAEzuKp3Ik=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=R4LlO2uH4bMYEY7dJsgOSGmPr56TgYNq0oLGRzeJUoaB1UNkVlbm1tI9g03pl/OGv
	 oarjW3Zb7gMY6vfJ+DGstXg5jbgeHpBMXqYEIKn96mMecnSoYZPw3Klbxz3mGfRC+o
	 M3qwASo2guYmiymjS69vECSURXLnIoU3UIxuoW2xjhet0tjEhpltZ4P5EjcEO+Ncrz
	 8dVksRixu4hZYbgjDTiGDJi9LRdeL496CnBUGW4pBcq7nXNZj6FVZ9vO4RSVUFJTPv
	 47a2Gm+UpRN6GVsCBgav7U9q82UJl8dR6kXzQvP69T///A/Sm+Xp3S1O6Zb69X2PtI
	 eXOUNasyxg25Q==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU88V3W03175498
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 16:08:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 16:08:31 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Mon, 30 Nov 2026 16:08:31 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <luccazoppi@gmail.com>, <kevin_yang@realtek.com>
Subject: [PATCH rtw-next] wifi: rtw89: leave PS mode before switching chanctx
Date: Mon, 30 Nov 2026 16:08:08 +0800
Message-ID: <20261130080808.17741-1-pkshih@realtek.com>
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

From: Zong-Zhe Yang <kevin_yang@realtek.com>

During switching chanctx, driver needs to configure HW settings for
the new chanctx. However, if FW runs with PS mode, it will backup/
restore HW settings when entering/leaving PS mode. So, there may be
a racing. Fix it by leaving PS mode first.

When the racing happens, the following logs likely show up.
	... read/write rf busy swsi ...

Reported-by: Lucca Moura <luccazoppi@gmail.com>
Closes: https://lore.kernel.org/linux-wireless/CAJC97KF1omvgtJ=jsQpauVhrTdpr_WgiVDxs5eRCby4fU415hA@mail.gmail.com/T/#u
Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw89/mac80211.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index 98f4b5c98f61..801ed6be8d5f 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -1416,6 +1416,8 @@ static void rtw89_ops_change_chanctx(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(hw->wiphy);
 
+	rtw89_leave_ps_mode(rtwdev);
+
 	rtw89_chanctx_ops_change(rtwdev, ctx, changed);
 }
 
@@ -1481,6 +1483,8 @@ int rtw89_ops_switch_vif_chanctx(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(hw->wiphy);
 
+	rtw89_leave_ps_mode(rtwdev);
+
 	switch (mode) {
 	case CHANCTX_SWMODE_REASSIGN_VIF:
 		replace = false;

base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
-- 
2.53.0

