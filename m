Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556981;
	b=RMedUZZprYbEHGxrAg3y1ejPMEF+/ftTuW6Ce3rW8oY9PNAYWNOhSZt6a5j+huXiOzZW
	 WVp3RB4Of5kiqEOGczx5/WosAj7ddNYa3+VXmivGt3dZ/mgBU4vLrT4YYlbSLcP9estHX
	 g18c2Z48KAVFWN22cCR+9jRZHgPADCpQ4nQHFgA8aF2vA09ivxyCruBxg2znbpj9YS1xt
	 Tkb0j0v/zK7VxAVJFCDAnAyijstF/aIl38tashOO6K0REGP1myPA6/kOkgOvPIJW+n+7M
	 zGwkvIerCLwcIHehMhB9hm0QbJipP62lyGYfgZnLfdJay4FiGpQmOJtRzNVblF6Fybg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556981;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=XwJrFzo3e/S3hyhTbGY5zkIJI076CjIEOxr1O9UHs7E=;
	b=MZl/d6ZZSCtHC1SvudklG2BP7NPp1C8BNisxQFTKltS7kVzKPFfHfsomdcEwxJ3v1G0T
	 XlNrK39vFFKLjFyD4Te3Nl1b9/EjIcnH7pDfbjBXuXztMLGHZvkzKagDriTF9BtaO6GNB
	 Vw5JQgJHPAaKOdExVW9vbf+BTdg+abWMIzV+0ZIqTkaKtj/wCLebe7WwnW9n2tm/Mzblf
	 VgI/aW4UPZ/f+wKbeGosGobx8eUKOgwz/FuQbBXtjPCHr1DDxsAEK6Zq4bB3JXmXkB3Uo
	 1Kx9ZlzI9RXikYCck3W1kDGUBtb2uW2nm1zWfW2ysbatPVZHkHKWsctLHS9M65ylZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=1fHLNsx0;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Dn0aTrci;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAFC606A689
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAFC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=1fHLNsx0;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Dn0aTrci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796556970;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=d0XpBJPu2Q80p1rH0iUTQDtyML44afl8cTG7pna9pVQ=;
	b=1fHLNsx0QFnvPyBafN8tJNJCsjzaG/+XOQMnSPp1JsAvkLYyKO/CYOQQGh8cZASJ
	9z8J/hKSpC0S0mgU4sFClWyRzc8iEJ2WLNFb9bAc+FTYtPyDDD/YdMSkmIXe240ToaZ
	j1UxeqobXGf+CxLj0rJtekDeRmHbOc61XM70XpKCr6oTSadwXeE3mmm8lQfNslhTbmj
	csDMuHwYVq/WCtOGCc+E2ybM1RCjd40yIbHNyWp2m+PfFs11oIhls3w1MO8ObS+uIoF
	bBj0IUT+sIz+eGDdzd/SlIW94kGFoE91Wt8aB0Rrfyc/+zy0KWJgJN+4KszTW1jqQhI
	mxUJaRoJJw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796556970;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=d0XpBJPu2Q80p1rH0iUTQDtyML44afl8cTG7pna9pVQ=;
	b=Dn0aTrciOx4rjTTWU0ASm2P2ThkIrZRLuYHK59dMFKa0I7GlQ71GeoOfK/O6zXn4
	WgrH+xZwtrPRJ3kdVTUo6ndsWPtLs9zro4KN0v5M0s4fI4xcajgM4tsBRz+y4BZNodi
	/fkFiLkgB7K2UXuTFXWPcheENqd++YmiRJqZHHM8=
Message-ID: <010001a24b23db0e-793e539b-9ba6-49ed-ab50-9f282fbcdd4a-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
References:
 <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	luka.gejak@linux.dev, christianshewitt@gmail.com
Subject: [PATCH rtw-next v1 6/8] wifi: rtw88: add S9082C register tables
Content-Transfer-Encoding: quoted-printable
Date: Sun, 6 Dec 2026 11:36:10 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.06-24.110.104.197

Add the SmartChip S9082C MAC, baseband, AGC, and RF initialization
sequences along with the baseband power gain and TX power limit tables.

These tables are derived from the out-of-tree GPL-2.0-only driver
(version v5.8.9_35085.20190919) at:
  https://github.=
com/Neur-alx/s9082c-linux-driver
  tag v1.0.2 (revision =
abd70ddcb91f51ab73e1d3d5694dac7a85f5c911)

Specifically from:
- hal/rtl8188e/hal8188e_s9082c_tables.c (S9082C RF, MAC, PHY, AGC init
  sequences)
- hal/phydm/rtl8188e/halhwimg8188e_bb.c (BB power gain table)
- hal/phydm/rtl8188e/halhwimg8188e_rf.c (TX power limit table)

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 .../wireless/realtek/rtw88/rtws9082c_table.c  | 738 ++++++++++++++++++
 .../wireless/realtek/rtw88/rtws9082c_table.h  |  47 ++
 2 files changed, 785 insertions(+)
 create mode 100644 =
drivers/net/wireless/realtek/rtw88/rtws9082c_table.c
 create mode 100644 drivers/net/wireless/realtek/rtw88/rtws9082c_table.h

diff --git a/drivers/net/wireless/realtek/rtw88/rtws9082c_table.c =
b/drivers/net/wireless/realtek/rtw88/rtws9082c_table.c
new file mode 100644
index 00000000..551d2e2c
--- /dev/null
+++ b/drivers/net/wireless/realtek/r=
tw88/rtws9082c_table.c
@@ -0,0 +1,738 @@
+// SPDX-License-Identifier: GPL-2=
.0-only
+/* Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to> */
+
+#include "main.h"
+#include "phy.h"
+#include "rtws9082c_table.h"
+
+static const struct rtw_phy_pg_cfg_pair s9082c_bb_pg[] =3D {
+	{ 0, 0, 0, 0x00000e08, 0x0000ff00, 0x00003800, },
+	{ 0, 0, 0, 0x0000086c, 0xffffff00, 0x32343600, },
+	{ 0, 0, 0, 0x00000e00, 0xffffffff, 0x40424446, },
+	{ 0, 0, 0, 0x00000e04, 0xffffffff, 0x28323638, },
+	{ 0, 0, 0, 0x00000e10, 0xffffffff, 0x38404244, },
+	{ 0, 0, 0, 0x00000e14, 0xffffffff, 0x26303436, },
+};
+
+RTW_DECL_TABLE_BB_PG(s9082c_bb_pg);
+
+static const struct =
rtw_txpwr_lmt_cfg_pair s9082c_txpwr_lmt[] =3D {
+	{0, 0, 0, 0, 1, 32},
+	{2, 0, 0, 0, 1, 26},
+	{1, 0, 0, 0, 1, 32},
+	{0, 0, 0, 0, 2, 32},
+	{2, 0, 0, 0, 2, 26},
+	{1, 0, 0, 0, 2, 32},
+	{0, 0, 0, 0, 3, 32},
+	{2, 0, 0, 0, 3, 26},
+	{1, 0, 0, 0, 3, 32},
+	{0, 0, 0, 0, 4, 32},
+	{2, 0, 0, 0, 4, 26},
+	{1, 0, 0, 0, 4, 32},
+	{0, 0, 0, 0, 5, 32},
+	{2, 0, 0, 0, 5, 26},
+	{1, 0, 0, 0, 5, 32},
+	{0, 0, 0, 0, 6, 32},
+	{2, 0, 0, 0, 6, 26},
+	{1, 0, 0, 0, 6, 32},
+	{0, 0, 0, 0, 7, 32},
+	{2, 0, 0, 0, 7, 26},
+	{1, 0, 0, 0, 7, 32},
+	{0, 0, 0, 0, 8, 32},
+	{2, 0, 0, 0, 8, 26},
+	{1, 0, 0, 0, 8, 32},
+	{0, 0, 0, 0, 9, 32},
+	{2, 0, 0, 0, 9, 26},
+	{1, 0, 0, 0, 9, 32},
+	{0, 0, 0, 0, 10, 32},
+	{2, 0, 0, 0, 10, 26},
+	{1, 0, 0, 0, 10, 32},
+	{0, 0, 0, 0, 11, 32},
+	{2, 0, 0, 0, 11, 26},
+	{1, 0, 0, 0, 11, 32},
+	{0, 0, 0, 0, 12, 63},
+	{2, 0, 0, 0, 12, 26},
+	{1, 0, 0, 0, 12, 32},
+	{0, 0, 0, 0, 13, 63},
+	{2, 0, 0, 0, 13, 26},
+	{1, 0, 0, 0, 13, 32},
+	{0, 0, 0, 0, 14, 63},
+	{2, 0, 0, 0, 14, 63},
+	{1, 0, 0, 0, 14, 32},
+	{0, 0, 0, 1, 1, 28},
+	{2, 0, 0, 1, 1, 30},
+	{1, 0, 0, 1, 1, 30},
+	{0, 0, 0, 1, 2, 28},
+	{2, 0, 0, 1, 2, 30},
+	{1, 0, 0, 1, 2, 30},
+	{0, 0, 0, 1, 3, 30},
+	{2, 0, 0, 1, 3, 30},
+	{1, 0, 0, 1, 3, 30},
+	{0, 0, 0, 1, 4, 30},
+	{2, 0, 0, 1, 4, 30},
+	{1, 0, 0, 1, 4, 30},
+	{0, 0, 0, 1, 5, 30},
+	{2, 0, 0, 1, 5, 30},
+	{1, 0, 0, 1, 5, 30},
+	{0, 0, 0, 1, 6, 30},
+	{2, 0, 0, 1, 6, 30},
+	{1, 0, 0, 1, 6, 30},
+	{0, 0, 0, 1, 7, 30},
+	{2, 0, 0, 1, 7, 30},
+	{1, 0, 0, 1, 7, 30},
+	{0, 0, 0, 1, 8, 30},
+	{2, 0, 0, 1, 8, 30},
+	{1, 0, 0, 1, 8, 30},
+	{0, 0, 0, 1, 9, 28},
+	{2, 0, 0, 1, 9, 30},
+	{1, 0, 0, 1, 9, 30},
+	{0, 0, 0, 1, 10, 28},
+	{2, 0, 0, 1, 10, 30},
+	{1, 0, 0, 1, 10, 30},
+	{0, 0, 0, 1, 11, 28},
+	{2, 0, 0, 1, 11, 30},
+	{1, 0, 0, 1, 11, 30},
+	{0, 0, 0, 1, 12, 63},
+	{2, 0, 0, 1, 12, 30},
+	{1, 0, 0, 1, 12, 30},
+	{0, 0, 0, 1, 13, 63},
+	{2, 0, 0, 1, 13, 30},
+	{1, 0, 0, 1, 13, 30},
+	{0, 0, 0, 1, 14, 63},
+	{2, 0, 0, 1, 14, 63},
+	{1, 0, 0, 1, 14, 63},
+	{0, 0, 0, 2, 1, 28},
+	{2, 0, 0, 2, 1, 30},
+	{1, 0, 0, 2, 1, 30},
+	{0, 0, 0, 2, 2, 28},
+	{2, 0, 0, 2, 2, 30},
+	{1, 0, 0, 2, 2, 30},
+	{0, 0, 0, 2, 3, 30},
+	{2, 0, 0, 2, 3, 30},
+	{1, 0, 0, 2, 3, 30},
+	{0, 0, 0, 2, 4, 30},
+	{2, 0, 0, 2, 4, 30},
+	{1, 0, 0, 2, 4, 30},
+	{0, 0, 0, 2, 5, 30},
+	{2, 0, 0, 2, 5, 30},
+	{1, 0, 0, 2, 5, 30},
+	{0, 0, 0, 2, 6, 30},
+	{2, 0, 0, 2, 6, 30},
+	{1, 0, 0, 2, 6, 30},
+	{0, 0, 0, 2, 7, 30},
+	{2, 0, 0, 2, 7, 30},
+	{1, 0, 0, 2, 7, 30},
+	{0, 0, 0, 2, 8, 30},
+	{2, 0, 0, 2, 8, 30},
+	{1, 0, 0, 2, 8, 30},
+	{0, 0, 0, 2, 9, 28},
+	{2, 0, 0, 2, 9, 30},
+	{1, 0, 0, 2, 9, 30},
+	{0, 0, 0, 2, 10, 28},
+	{2, 0, 0, 2, 10, 30},
+	{1, 0, 0, 2, 10, 30},
+	{0, 0, 0, 2, 11, 28},
+	{2, 0, 0, 2, 11, 30},
+	{1, 0, 0, 2, 11, 30},
+	{0, 0, 0, 2, 12, 63},
+	{2, 0, 0, 2, 12, 30},
+	{1, 0, 0, 2, 12, 30},
+	{0, 0, 0, 2, 13, 63},
+	{2, 0, 0, 2, 13, 30},
+	{1, 0, 0, 2, 13, 30},
+	{0, 0, 0, 2, 14, 63},
+	{2, 0, 0, 2, 14, 63},
+	{1, 0, 0, 2, 14, 63},
+	{0, 0, 1, 2, 1, 63},
+	{2, 0, 1, 2, 1, 63},
+	{1, 0, 1, 2, 1, 63},
+	{0, 0, 1, 2, 2, 63},
+	{2, 0, 1, 2, 2, 63},
+	{1, 0, 1, 2, 2, 63},
+	{0, 0, 1, 2, 3, 26},
+	{2, 0, 1, 2, 3, 26},
+	{1, 0, 1, 2, 3, 26},
+	{0, 0, 1, 2, 4, 26},
+	{2, 0, 1, 2, 4, 26},
+	{1, 0, 1, 2, 4, 26},
+	{0, 0, 1, 2, 5, 26},
+	{2, 0, 1, 2, 5, 26},
+	{1, 0, 1, 2, 5, 26},
+	{0, 0, 1, 2, 6, 26},
+	{2, 0, 1, 2, 6, 26},
+	{1, 0, 1, 2, 6, 26},
+	{0, 0, 1, 2, 7, 26},
+	{2, 0, 1, 2, 7, 26},
+	{1, 0, 1, 2, 7, 26},
+	{0, 0, 1, 2, 8, 26},
+	{2, 0, 1, 2, 8, 26},
+	{1, 0, 1, 2, 8, 26},
+	{0, 0, 1, 2, 9, 26},
+	{2, 0, 1, 2, 9, 26},
+	{1, 0, 1, 2, 9, 26},
+	{0, 0, 1, 2, 10, 26},
+	{2, 0, 1, 2, 10, 26},
+	{1, 0, 1, 2, 10, 26},
+	{0, 0, 1, 2, 11, 26},
+	{2, 0, 1, 2, 11, 26},
+	{1, 0, 1, 2, 11, 26},
+	{0, 0, 1, 2, 12, 63},
+	{2, 0, 1, 2, 12, 26},
+	{1, 0, 1, 2, 12, 26},
+	{0, 0, 1, 2, 13, 63},
+	{2, 0, 1, 2, 13, 26},
+	{1, 0, 1, 2, 13, 26},
+	{0, 0, 1, 2, 14, 63},
+	{2, 0, 1, 2, 14, 63},
+	{1, 0, 1, 2, 14, 63},
+};
+
+RTW_DECL_TABLE_TXPWR_LMT(s9082c_txpwr_lmt);
+
+const struct s9082c_rf_step=
 s9082c_rf_init_seq[] =3D {
+	{ 0x00c00000, 0 },
+	{ 0x00110200, 0 },
+	{ 0x800120e0, 0 },
+	{ 0x80090048, 0 },
+	{ 0x800d0021, 0 },
+	{ 0x80170090, 0 },
+	{ 0x800f1001, 0 },
+	{ 0x408f0506, 0 },
+	{ 0xc03f0000, 0 },
+	{ 0x20040603, 0 },
+	{ 0xa0be0000, 0 },
+	{ 0xa0d18701, 0 },
+	{ 0x600ea84a, 0 },
+	{ 0x100c0000, 0 },
+	{ 0xd0f01f3f, 0 },
+	{ 0xd0a82200, 0 },
+	{ 0xd0343398, 0 },
+	{ 0xd0220cc0, 0 },
+	{ 0xd026a97c, 0 },
+	{ 0xd08ee318, 0 },
+	{ 0xd00106ff, 0 },
+	{ 0xd0190080, 0 },
+	{ 0xd0250000, 0 },
+	{ 0xd00d2000, 0 },
+	{ 0xd03f0000, 0 },
+	{ 0x30042400, 0 },
+	{ 0x300c0090, 0 },
+	{ 0x30223089, 0 },
+	{ 0x309a9999, 0 },
+	{ 0x300600c5, 0 },
+	{ 0x301e1104, 0 },
+	{ 0x30e13660, 0 },
+	{ 0x30090000, 0 },
+	{ 0x30150000, 0 },
+	{ 0xb00f8001, 0 },
+	{ 0x700f8005, 0 },
+	{ 0xa0684dbe, 0 },
+	{ 0xa0e427bb, 0 },
+	{ 0xa00c00ce, 0 },
+	{ 0xa0a6f8cf, 0 },
+	{ 0xc00a0061, 0 },
+	{ 0xc00a8061, 0 },
+	{ 0xc00a4061, 0 },
+	{ 0xc00638a4, 0 },
+	{ 0xc00639a4, 0 },
+	{ 0xc08638a4, 0 },
+	{ 0xc08639a4, 0 },
+	{ 0xd026a11c, 0 },
+	{ 0x800130e0, 0 },
+	{ 0xa025bd00, 0 },
+	{ 0x80e99c0b, 0 },
+	{ 0xc002b5cf, 0 },
+	{ 0xc002b90f, 0 },
+	{ 0xc002b1b7, 0 },
+	{ 0xc002be57, 0 },
+	{ 0xc002b6e7, 0 },
+	{ 0xc0022a77, 0 },
+	{ 0xc00222d7, 0 },
+	{ 0xc0022c17, 0 },
+	{ 0xc00224d6, 0 },
+	{ 0xc0022816, 0 },
+	{ 0xc00200b6, 0 },
+	{ 0x00c0809a, 0 },
+	{ 0x10624100, 0 },
+	{ 0x10060073, 0 },
+	{ 0x102e5100, 0 },
+	{ 0x1067aa02, 0 },
+	{ 0x101f0100, 0 },
+	{ 0x700f0405, 0 },
+	{ 0xc0fd400d, 0 },
+	{ 0xc07def0d, 0 },
+	{ 0xc0bdf20d, 0 },
+	{ 0xc03d0f06, 0 },
+	{ 0xc0dd0009, 0 },
+	{ 0xc05d0001, 0 },
+	{ 0xc09d0001, 0 },
+	{ 0xc01def01, 0 },
+	{ 0xc0ed440d, 0 },
+	{ 0xc06def0d, 0 },
+	{ 0xc0adf20d, 0 },
+	{ 0xc02d0f06, 0 },
+	{ 0xc0cd0009, 0 },
+	{ 0xc04d0001, 0 },
+	{ 0xc08d0001, 0 },
+	{ 0xc00def01, 0 },
+	{ 0x700f0005, 0 },
+	{ 0x0080809a, 0 },
+	{ 0x80012fe0, 100 },
+	{ 0x801f00c0, 100 },
+	{ 0x80070080, 0 },
+	{ 0x801f0000, 0 },
+	{ 0x00c07c06, 0 },
+};
+
+const struct s9082c_mac_step s9082c_mac_init_seq[] =3D {
+	{ 0x4380, 0x0000e500 },
+	{ 0x4384, 0x0f200100 },
+	{ 0x43e0, 0x103c0107 },
+	{ 0x4430, 0x20408000 },
+	{ 0x4434, 0x10e060a0 },
+	{ 0x4438, 0x40800000 },
+	{ 0x443c, 0xe060a020 },
+	{ 0x4444, 0x00f00fa8 },
+	{ 0x4458, 0x9d4e1541 },
+	{ 0x4468, 0x20106666 },
+	{ 0x446c, 0x2018cccc },
+	{ 0x4470, 0x0070ac52 },
+	{ 0x4478, 0x00000020 },
+	{ 0x4500, 0x00f44564 },
+	{ 0x4504, 0x007ac514 },
+	{ 0x4508, 0x007a25d4 },
+	{ 0x450c, 0x000025f2 },
+	{ 0x4620, 0xffffffff },
+	{ 0x4624, 0xffffffff },
+	{ 0x463c, 0x30301010 },
+	{ 0x4700, 0xe1a6c284 },
+	{ 0x4708, 0xe1a6c284 },
+	{ 0x47bc, 0x00203030 },
+	{ 0x47c0, 0x00008240 },
+	{ 0x47c8, 0xe01200f0 },
+};
+
+const struct s9082c_phy_step =
s9082c_phy_init_seq[] =3D {
+	{ S9082C_OP_BB_SET, 0x4800, 0xffff0000, =
0x5b2e8004 },
+	{ S9082C_OP_BB_SET, 0x4800, 0x0000ffff, 0x26680000 },
+	{ S9082C_OP_BB_SET, 0x4804, 0xffff0000, 0x8a520000 },
+	{ S9082C_OP_BB_SET, 0x4804, 0x0000ffff, 0xed1a0003 },
+	{ S9082C_OP_BB_SET, 0x4808, 0xffff0000, 0xfc180000 },
+	{ S9082C_OP_BB_SET, 0x4808, 0x0000ffff, 0x3200fc00 },
+	{ S9082C_OP_BB_SET, 0x480c, 0xffff0000, 0x0b0a0000 },
+	{ S9082C_OP_BB_SET, 0x480c, 0x0000ffff, 0x3b01000a },
+	{ S9082C_OP_BB_SET, 0x4810, 0xffff0000, 0x12121000 },
+	{ S9082C_OP_BB_SET, 0x4810, 0x0000ffff, 0x12131331 },
+	{ S9082C_OP_BB_SET, 0x4814, 0xffff0000, 0x3f10020c },
+	{ S9082C_OP_BB_SET, 0x4814, 0x0000ffff, 0x022d3d10 },
+	{ S9082C_OP_BB_SET, 0x4818, 0xffff0000, 0x02210220 },
+	{ S9082C_OP_BB_SET, 0x4818, 0x0000ffff, 0x02230385 },
+	{ S9082C_OP_BB_SET, 0x481c, 0xffff0000, 0x22020000 },
+	{ S9082C_OP_BB_SET, 0x481c, 0x0000ffff, 0x22030000 },
+	{ S9082C_OP_BB_SET, 0x4820, 0xffff0000, 0x22100100 },
+	{ S9082C_OP_BB_SET, 0x4820, 0x0000ffff, 0x21000100 },
+	{ S9082C_OP_BB_ND, 0x4824, 0xffff0000, 0x00250039 },
+	{ S9082C_OP_BB_ND, 0x4824, 0x0000ffff, 0x00280204 },
+	{ S9082C_OP_BB_SET, 0x4828, 0xffff0000, 0x3ff00000 },
+	{ S9082C_OP_BB_SET, 0x4828, 0x0000ffff, 0x3ffe0000 },
+	{ S9082C_OP_BB_ND, 0x482c, 0xffff0000, 0x3ff30000 },
+	{ S9082C_OP_BB_ND, 0x482c, 0x0000ffff, 0x3ffa0000 },
+	{ S9082C_OP_BB_SET, 0x4830, 0xffff0000, 0x2af00000 },
+	{ S9082C_OP_BB_SET, 0x4830, 0x0000ffff, 0x2ef00000 },
+	{ S9082C_OP_BB_SET, 0x4834, 0xffff0000, 0x3d250000 },
+	{ S9082C_OP_BB_SET, 0x4834, 0x0000ffff, 0x3da50000 },
+	{ S9082C_OP_BB_SET, 0x4838, 0xffff0000, 0x02e00000 },
+	{ S9082C_OP_BB_SET, 0x4838, 0x0000ffff, 0x02f10000 },
+	{ S9082C_OP_BB_SET, 0x483c, 0xffff0000, 0x00200000 },
+	{ S9082C_OP_BB_SET, 0x483c, 0x0000ffff, 0x01200000 },
+	{ S9082C_OP_BB_SET, 0x4840, 0xffff0000, 0x50500001 },
+	{ S9082C_OP_BB_SET, 0x4840, 0x0000ffff, 0x50510000 },
+	{ S9082C_OP_BB_SET, 0x4844, 0xffff0000, 0x7e100000 },
+	{ S9082C_OP_BB_SET, 0x4844, 0x0000ffff, 0x7e010000 },
+	{ S9082C_OP_BB_SET, 0x4848, 0xffff0000, 0x10200000 },
+	{ S9082C_OP_BB_SET, 0x4848, 0x0000ffff, 0x10210000 },
+	{ S9082C_OP_BB_SET, 0x484c, 0xffff0000, 0xe0400000 },
+	{ S9082C_OP_BB_SET, 0x484c, 0x0000ffff, 0xe0800000 },
+	{ S9082C_OP_BB_SET, 0x4850, 0xffff0000, 0x49100000 },
+	{ S9082C_OP_BB_SET, 0x4850, 0x0000ffff, 0x4e100000 },
+	{ S9082C_OP_BB_SET, 0x4854, 0xffff0000, 0xa11a0000 },
+	{ S9082C_OP_BB_SET, 0x4854, 0x0000ffff, 0xa24a0000 },
+	{ S9082C_OP_BB_SET, 0x4858, 0xffff0000, 0xaee0569a },
+	{ S9082C_OP_BB_SET, 0x4858, 0x0000ffff, 0xa2e011a9 },
+	{ S9082C_OP_BB_SET, 0x485c, 0xffff0000, 0x11040100 },
+	{ S9082C_OP_BB_SET, 0x485c, 0x0000ffff, 0x11000014 },
+	{ S9082C_OP_BB_SET, 0x4860, 0xffff0000, 0x66e066f6 },
+	{ S9082C_OP_BB_SET, 0x4860, 0x0000ffff, 0x66f00110 },
+	{ S9082C_OP_BB_SET, 0x4864, 0xffff0000, 0x060f061f },
+	{ S9082C_OP_BB_SET, 0x4864, 0x0000ffff, 0x060f0649 },
+	{ S9082C_OP_DIRECT, 0x4868, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x486c, 0xffffffff, 0xe4e4e400 },
+	{ S9082C_OP_BB_SET, 0x4870, 0xffff0000, 0x07e00700 },
+	{ S9082C_OP_BB_SET, 0x4870, 0x0000ffff, 0x07100760 },
+	{ S9082C_OP_BB_SET, 0x4874, 0xffff0000, 0x25102500 },
+	{ S9082C_OP_BB_SET, 0x4874, 0x0000ffff, 0x25804000 },
+	{ S9082C_OP_BB_SET, 0x4878, 0xffff0000, 0x07210000 },
+	{ S9082C_OP_BB_SET, 0x4878, 0x0000ffff, 0x07210808 },
+	{ S9082C_OP_BB_SET, 0x487c, 0xffff0000, 0x10100000 },
+	{ S9082C_OP_BB_SET, 0x487c, 0x0000ffff, 0x11100000 },
+	{ S9082C_OP_DIRECT, 0x4880, 0xffffffff, 0x0d003038 },
+	{ S9082C_OP_DIRECT, 0x4884, 0xffffffff, 0x00000080 },
+	{ S9082C_OP_DIRECT, 0x4888, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x488c, 0xffff0000, 0xccc0ccc0 },
+	{ S9082C_OP_BB_SET, 0x488c, 0x0000ffff, 0xccc100c0 },
+	{ S9082C_OP_BB_SET, 0x4890, 0xffff0000, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x4890, 0x0000ffff, 0x00000800 },
+	{ S9082C_OP_BB_SET, 0x4894, 0xffff0000, 0xeffeffff },
+	{ S9082C_OP_BB_SET, 0x4894, 0x0000ffff, 0xfffefffe },
+	{ S9082C_OP_BB_SET, 0x4898, 0xffff0000, 0x4a314030 },
+	{ S9082C_OP_BB_SET, 0x4898, 0x0000ffff, 0x4a302010 },
+	{ S9082C_OP_DIRECT, 0x489c, 0xffffffff, 0x000e060a },
+	{ S9082C_OP_DIRECT, 0x48a4, 0xffffffff, 0x0e0e050a },
+	{ S9082C_OP_BB_SET, 0x4900, 0xffff0000, 0x72890000 },
+	{ S9082C_OP_BB_SET, 0x4900, 0x0000ffff, 0x71090000 },
+	{ S9082C_OP_BB_SET, 0x4904, 0xffff0000, 0x02020000 },
+	{ S9082C_OP_BB_SET, 0x4904, 0x0000ffff, 0x02040023 },
+	{ S9082C_OP_BB_SET, 0x4908, 0xffff0000, 0x40710000 },
+	{ S9082C_OP_BB_SET, 0x4908, 0x0000ffff, 0x44710000 },
+	{ S9082C_OP_DIRECT, 0x490c, 0xffffffff, 0x81488888 },
+	{ S9082C_OP_DIRECT, 0x4910, 0xffffffff, 0x00000040 },
+	{ S9082C_OP_DIRECT, 0x4914, 0xffffffff, 0x00004080 },
+	{ S9082C_OP_BB_SET, 0x4a00, 0xffff0000, 0x00de00d0 },
+	{ S9082C_OP_BB_SET, 0x4a00, 0x0000ffff, 0x00de47c8 },
+	{ S9082C_OP_BB_SET, 0x4a04, 0xffff0000, 0x800880ff },
+	{ S9082C_OP_BB_SET, 0x4a04, 0x0000ffff, 0x8002800c },
+	{ S9082C_OP_DIRECT, 0x4a08, 0xffffffff, 0x31c1c100 },
+	{ S9082C_OP_DIRECT, 0x4a0c, 0xffffffff, 0x74fe48f0 },
+	{ S9082C_OP_DIRECT, 0x4a10, 0xffffffff, 0xa900dd1e },
+	{ S9082C_OP_DIRECT, 0x4a14, 0xffffffff, 0x88280b14 },
+	{ S9082C_OP_DIRECT, 0x4a18, 0xffffffff, 0x001188e8 },
+	{ S9082C_OP_BB_SET, 0x4a1c, 0xffff0000, 0x00e08914 },
+	{ S9082C_OP_BB_SET, 0x4a1c, 0x0000ffff, 0x00e10f00 },
+	{ S9082C_OP_DIRECT, 0x4a20, 0xffffffff, 0x1a1b0000 },
+	{ S9082C_OP_DIRECT, 0x4a24, 0xffffffff, 0x090e1317 },
+	{ S9082C_OP_DIRECT, 0x4a28, 0xffffffff, 0x00000204 },
+	{ S9082C_OP_BB_SET, 0x4a2c, 0xffff0000, 0x003000d3 },
+	{ S9082C_OP_BB_SET, 0x4a2c, 0x0000ffff, 0x003e0000 },
+	{ S9082C_OP_BB_SET, 0x4a70, 0xffff0000, 0x1010101f },
+	{ S9082C_OP_BB_SET, 0x4a70, 0x0000ffff, 0x1012bf00 },
+	{ S9082C_OP_BB_SET, 0x4a74, 0xffff0000, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x4a74, 0x0000ffff, 0x00000007 },
+	{ S9082C_OP_DIRECT, 0x4a78, 0xffffffff, 0x00009000 },
+	{ S9082C_OP_DIRECT, 0x4a7c, 0xffffffff, 0x44da6060 },
+	{ S9082C_OP_BB_SET, 0x4a80, 0xffff0000, 0x11202180 },
+	{ S9082C_OP_BB_SET, 0x4a80, 0x0000ffff, 0x110075b1 },
+	{ S9082C_OP_BB_SET, 0x4b2c, 0xffff0000, 0x02f58000 },
+	{ S9082C_OP_BB_SET, 0x4b2c, 0x0000ffff, 0x82f50000 },
+	{ S9082C_OP_BB_SET, 0x4c00, 0xffff0000, 0x11054807 },
+	{ S9082C_OP_BB_SET, 0x4c00, 0x0000ffff, 0x18051d40 },
+	{ S9082C_OP_DIRECT, 0x4c04, 0xffffffff, 0xc0056a88 },
+	{ S9082C_OP_DIRECT, 0x4c08, 0xffffffff, 0x00000027 },
+	{ S9082C_OP_DIRECT, 0x4c0c, 0xffffffff, 0x36363636 },
+	{ S9082C_OP_BB_SET, 0x4c10, 0xffff0000, 0x00200880 },
+	{ S9082C_OP_BB_SET, 0x4c10, 0x0000ffff, 0x08200000 },
+	{ S9082C_OP_BB_SET, 0x4c14, 0xffff0000, 0x01004000 },
+	{ S9082C_OP_BB_SET, 0x4c14, 0x0000ffff, 0x41000100 },
+	{ S9082C_OP_BB_SET, 0x4c18, 0xffff0000, 0x00280880 },
+	{ S9082C_OP_BB_SET, 0x4c18, 0x0000ffff, 0x08280000 },
+	{ S9082C_OP_DIRECT, 0x4c1c, 0xffffffff, 0x02008000 },
+	{ S9082C_OP_DIRECT, 0x4c20, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4c24, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x4c28, 0xffff0000, 0x09a00000 },
+	{ S9082C_OP_BB_SET, 0x4c28, 0x0000ffff, 0x09e00000 },
+	{ S9082C_OP_BB_SET, 0x4c2c, 0xffff0000, 0x25100000 },
+	{ S9082C_OP_BB_SET, 0x4c2c, 0x0000ffff, 0x25500000 },
+	{ S9082C_OP_BB_SET, 0x4c30, 0xffff0000, 0x19a069e9 },
+	{ S9082C_OP_BB_SET, 0x4c30, 0x0000ffff, 0x19a0ac47 },
+	{ S9082C_OP_DIRECT, 0x4c34, 0xffffffff, 0x62694af5 },
+	{ S9082C_OP_DIRECT, 0x4c38, 0xffffffff, 0x929e9a29 },
+	{ S9082C_OP_DIRECT, 0x4c3c, 0xffffffff, 0x50e9e938 },
+	{ S9082C_OP_BB_SET, 0x4c40, 0xffff0000, 0x407c1f7c },
+	{ S9082C_OP_BB_SET, 0x4c40, 0x0000ffff, 0x407c403f },
+	{ S9082C_OP_BB_SET, 0x4c44, 0xffff0000, 0x00800001 },
+	{ S9082C_OP_BB_SET, 0x4c44, 0x0000ffff, 0x009000b7 },
+	{ S9082C_OP_BB_SET, 0x4c48, 0xffff0000, 0x00e0ec02 },
+	{ S9082C_OP_BB_SET, 0x4c48, 0x0000ffff, 0x00e00107 },
+	{ S9082C_OP_DIRECT, 0x4c4c, 0xffffffff, 0x007f037f },
+	{ S9082C_OP_DIRECT, 0x4c50, 0xffffffff, 0x69553420 },
+	{ S9082C_OP_DIRECT, 0x4c54, 0xffffffff, 0xc23d0029 },
+	{ S9082C_OP_DIRECT, 0x4c58, 0xffffffff, 0x00013159 },
+	{ S9082C_OP_DIRECT, 0x4c5c, 0xffffffff, 0x00a42049 },
+	{ S9082C_OP_DIRECT, 0x4c60, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4c64, 0xffffffff, 0x8e4821d1 },
+	{ S9082C_OP_DIRECT, 0x4c68, 0xffffffff, 0xe203d0ff },
+	{ S9082C_OP_BB_SET, 0x4c6c, 0xffff0000, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x4c6c, 0x0000ffff, 0x00000036 },
+	{ S9082C_OP_BB_SET, 0x4c70, 0xffff0000, 0x80112c7f },
+	{ S9082C_OP_BB_SET, 0x4c70, 0x0000ffff, 0x8001000d },
+	{ S9082C_OP_BB_SET, 0x4c74, 0xffff0000, 0x10470286 },
+	{ S9082C_OP_BB_SET, 0x4c74, 0x0000ffff, 0x108710db },
+	{ S9082C_OP_DIRECT, 0x4c78, 0xffffffff, 0x000000f8 },
+	{ S9082C_OP_DIRECT, 0x4c7c, 0xffffffff, 0x009d6848 },
+	{ S9082C_OP_DIRECT, 0x4c80, 0xffffffff, 0x390000e4 },
+	{ S9082C_OP_BB_SET, 0x4c84, 0xffff0000, 0x2e1121f6 },
+	{ S9082C_OP_BB_SET, 0x4c84, 0x0000ffff, 0x2e100000 },
+	{ S9082C_OP_BB_ND, 0x4c88, 0xffff0000, 0x00104000 },
+	{ S9082C_OP_BB_ND, 0x4c88, 0x0000ffff, 0x00100100 },
+	{ S9082C_OP_DIRECT, 0x4c8c, 0xffffffff, 0x04040000 },
+	{ S9082C_OP_DIRECT, 0x4c90, 0xffffffff, 0x0090a884 },
+	{ S9082C_OP_DIRECT, 0x4c94, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4c98, 0xffffffff, 0x00481804 },
+	{ S9082C_OP_DIRECT, 0x4c9c, 0xffffffff, 0x0000fefe },
+	{ S9082C_OP_BB_SET, 0x4ca0, 0xffff0000, 0x105d0000 },
+	{ S9082C_OP_BB_SET, 0x4ca0, 0x0000ffff, 0x115d0000 },
+	{ S9082C_OP_BB_SET, 0x4ca4, 0xffff0000, 0x00120003 },
+	{ S9082C_OP_BB_SET, 0x4ca4, 0x0000ffff, 0x004200a0 },
+	{ S9082C_OP_DIRECT, 0x4ca8, 0xffffffff, 0xffff0000 },
+	{ S9082C_OP_DIRECT, 0x4cac, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4cb0, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x4cb4, 0xffff0000, 0x19e00000 },
+	{ S9082C_OP_BB_SET, 0x4cb4, 0x0000ffff, 0x11e00000 },
+	{ S9082C_OP_BB_SET, 0x4cb8, 0xffff0000, 0xef000000 },
+	{ S9082C_OP_BB_SET, 0x4cb8, 0x0000ffff, 0xef080000 },
+	{ S9082C_OP_DIRECT, 0x4cbc, 0xffffffff, 0x14000000 },
+	{ S9082C_OP_DIRECT, 0x4cc0, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4cc4, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4cc8, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x4ccc, 0xffff0000, 0x6b050000 },
+	{ S9082C_OP_BB_SET, 0x4ccc, 0x0000ffff, 0x6e050000 },
+	{ S9082C_OP_BB_SET, 0x4cd0, 0xffff0000, 0x28000000 },
+	{ S9082C_OP_BB_SET, 0x4cd0, 0x0000ffff, 0x88100000 },
+	{ S9082C_OP_BB_SET, 0x4cd4, 0xffff0000, 0xc4800000 },
+	{ S9082C_OP_BB_SET, 0x4cd4, 0x0000ffff, 0xc4100000 },
+	{ S9082C_OP_DIRECT, 0x4cd8, 0xffffffff, 0x264d24e4 },
+	{ S9082C_OP_DIRECT, 0x4cdc, 0xffffffff, 0x006e964c },
+	{ S9082C_OP_DIRECT, 0x4ce0, 0xffffffff, 0x00444444 },
+	{ S9082C_OP_DIRECT, 0x4ce4, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4ce8, 0xffffffff, 0xec26c240 },
+	{ S9082C_OP_DIRECT, 0x4cec, 0xffffffff, 0xf4e92b30 },
+	{ S9082C_OP_BB_SET, 0x4d00, 0xffff0000, 0x09180000 },
+	{ S9082C_OP_BB_SET, 0x4d00, 0x0000ffff, 0x09180740 },
+	{ S9082C_OP_BB_SET, 0x4d04, 0xffff0000, 0x00100002 },
+	{ S9082C_OP_BB_SET, 0x4d04, 0x0000ffff, 0x13100401 },
+	{ S9082C_OP_BB_SET, 0x4d08, 0xffff0000, 0x10020000 },
+	{ S9082C_OP_BB_SET, 0x4d08, 0x0000ffff, 0x1002907f },
+	{ S9082C_OP_DIRECT, 0x4d0c, 0xffffffff, 0x04804080 },
+	{ S9082C_OP_DIRECT, 0x4d10, 0xffffffff, 0x05c6cccc },
+	{ S9082C_OP_DIRECT, 0x4d14, 0xffffffff, 0xcccc3dc2 },
+	{ S9082C_OP_DIRECT, 0x4d18, 0xffffffff, 0x5ef1daf6 },
+	{ S9082C_OP_DIRECT, 0x4d2c, 0xffffffff, 0x33e999ae },
+	{ S9082C_OP_BB_SET, 0x4d30, 0xffff0000, 0x3e100000 },
+	{ S9082C_OP_BB_SET, 0x4d30, 0x0000ffff, 0x3f3f0000 },
+	{ S9082C_OP_BB_SET, 0x4d34, 0xffff0000, 0x90618060 },
+	{ S9082C_OP_BB_SET, 0x4d34, 0x0000ffff, 0x90648000 },
+	{ S9082C_OP_BB_SET, 0x4d38, 0xffff0000, 0x80010000 },
+	{ S9082C_OP_BB_SET, 0x4d38, 0x0000ffff, 0x80910000 },
+	{ S9082C_OP_DIRECT, 0x4d3c, 0xffffffff, 0x0048ceca },
+	{ S9082C_OP_DIRECT, 0x4d40, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4d44, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4d48, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4d4c, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4d50, 0xffffffff, 0x26ec2850 },
+	{ S9082C_OP_DIRECT, 0x4d54, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_DIRECT, 0x4d58, 0xffffffff, 0x00004041 },
+	{ S9082C_OP_DIRECT, 0x4d5c, 0xffffffff, 0x0cc00426 },
+	{ S9082C_OP_BB_SET, 0x4d60, 0xffff0000, 0x00204653 },
+	{ S9082C_OP_BB_SET, 0x4d60, 0x0000ffff, 0x0200de68 },
+	{ S9082C_OP_BB_SET, 0x4d64, 0xffff0000, 0x00900451 },
+	{ S9082C_OP_BB_SET, 0x4d64, 0x0000ffff, 0x09908a3c },
+	{ S9082C_OP_BB_SET, 0x4d68, 0xffff0000, 0x21000000 },
+	{ S9082C_OP_BB_SET, 0x4d68, 0x0000ffff, 0x00002101 },
+	{ S9082C_OP_DIRECT, 0x4d6c, 0xffffffff, 0x54043868 },
+	{ S9082C_OP_DIRECT, 0x4d70, 0xffffffff, 0x18486c74 },
+	{ S9082C_OP_DIRECT, 0x4d74, 0xffffffff, 0x4c344404 },
+	{ S9082C_OP_DIRECT, 0x4d78, 0xffffffff, 0x00703c24 },
+	{ S9082C_OP_DIRECT, 0x4e00, 0xffffffff, 0x2d2d2d2d },
+	{ S9082C_OP_BB_SET, 0x4e04, 0xffff0000, 0x2e2e2d2d },
+	{ S9082C_OP_BB_SET, 0x4e04, 0x0000ffff, 0x3f3f2d2d },
+	{ S9082C_OP_BB_SET, 0x4e08, 0xffff0000, 0x09390390 },
+	{ S9082C_OP_BB_SET, 0x4e08, 0x0000ffff, 0x3939272d },
+	{ S9082C_OP_BB_SET, 0x4e10, 0xffff0000, 0x2e2e2d2d },
+	{ S9082C_OP_BB_SET, 0x4e10, 0x0000ffff, 0x3e3e2d2d },
+	{ S9082C_OP_DIRECT, 0x4e14, 0xffffffff, 0xb4b4b4b4 },
+	{ S9082C_OP_DIRECT, 0x4e18, 0xffffffff, 0xb4b4b4b4 },
+	{ S9082C_OP_DIRECT, 0x4e1c, 0xffffffff, 0xb4b4b4b4 },
+	{ S9082C_OP_DIRECT, 0x4e28, 0xffffffff, 0x00000000 },
+	{ S9082C_OP_BB_SET, 0x4e30, 0xffff0000, 0x10001000 },
+	{ S9082C_OP_BB_SET, 0x4e30, 0x0000ffff, 0x1000dc1f },
+	{ S9082C_OP_BB_SET, 0x4e34, 0xffff0000, 0x10001000 },
+	{ S9082C_OP_BB_SET, 0x4e34, 0x0000ffff, 0x10108c1f },
+	{ S9082C_OP_BB_SET, 0x4e38, 0xffff0000, 0x20120214 },
+	{ S9082C_OP_BB_SET, 0x4e38, 0x0000ffff, 0x20100102 },
+	{ S9082C_OP_DIRECT, 0x4e3c, 0xffffffff, 0x16682043 },
+	{ S9082C_OP_DIRECT, 0x4e40, 0xffffffff, 0x80003e00 },
+	{ S9082C_OP_DIRECT, 0x4e44, 0xffffffff, 0x80001200 },
+	{ S9082C_OP_DIRECT, 0x4e48, 0xffffffff, 0xdf000000 },
+	{ S9082C_OP_DIRECT, 0x4e4c, 0xffffffff, 0x0000148b },
+	{ S9082C_OP_BB_SET, 0x4e50, 0xffff0000, 0x10101000 },
+	{ S9082C_OP_BB_SET, 0x4e50, 0x0000ffff, 0x1010dc1f },
+	{ S9082C_OP_BB_SET, 0x4e54, 0xffff0000, 0x10011000 },
+	{ S9082C_OP_BB_SET, 0x4e54, 0x0000ffff, 0x10018c1f },
+	{ S9082C_OP_DIRECT, 0x4e58, 0xffffffff, 0x40288040 },
+	{ S9082C_OP_DIRECT, 0x4e5c, 0xffffffff, 0x1468b0a0 },
+	{ S9082C_OP_DIRECT, 0x4e60, 0xffffffff, 0x00000012 },
+	{ S9082C_OP_DIRECT, 0x4e68, 0xffffffff, 0x00d8a425 },
+	{ S9082C_OP_DIRECT, 0x4e6c, 0xffffffff, 0x00030028 },
+	{ S9082C_OP_DIRECT, 0x4e70, 0xffffffff, 0x00030028 },
+	{ S9082C_OP_DIRECT, 0x4e74, 0xffffffff, 0x80000028 },
+	{ S9082C_OP_DIRECT, 0x4e78, 0xffffffff, 0x80000028 },
+	{ S9082C_OP_DIRECT, 0x4e7c, 0xffffffff, 0x80000028 },
+	{ S9082C_OP_DIRECT, 0x4e80, 0xffffffff, 0x80000028 },
+	{ S9082C_OP_DIRECT, 0x4e84, 0xffffffff, 0x00030028 },
+	{ S9082C_OP_DIRECT, 0x4e88, 0xffffffff, 0x80000028 },
+	{ S9082C_OP_DIRECT, 0x4e8c, 0xffffffff, 0x00030028 },
+	{ S9082C_OP_DIRECT, 0x4ed0, 0xffffffff, 0x00030028 },
+	{ S9082C_OP_DIRECT, 0x4ed4, 0xffffffff, 0x00030028 },
+	{ S9082C_OP_DIRECT, 0x4ed8, 0xffffffff, 0x00030028 },
+	{ S9082C_OP_BB_SET, 0x4edc, 0xffff0000, 0x2ee00000 },
+	{ S9082C_OP_BB_SET, 0x4edc, 0x0000ffff, 0x2ee00014 },
+	{ S9082C_OP_BB_SET, 0x4ee0, 0xffff0000, 0x2ee00000 },
+	{ S9082C_OP_BB_SET, 0x4ee0, 0x0000ffff, 0x2ee00014 },
+	{ S9082C_OP_BB_SET, 0x4ee8, 0xffff0000, 0x20102155 },
+	{ S9082C_OP_BB_SET, 0x4ee8, 0x0000ffff, 0x20105448 },
+	{ S9082C_OP_BB_SET, 0x4eec, 0xffff0000, 0x01c001c0 },
+	{ S9082C_OP_BB_SET, 0x4eec, 0x0000ffff, 0x01c00014 },
+	{ S9082C_OP_BB_SET, 0x4f14, 0xffff0000, 0x00300000 },
+	{ S9082C_OP_BB_SET, 0x4f14, 0x0000ffff, 0x003f0003 },
+	{ S9082C_OP_BB_SET, 0x4f4c, 0xffff0000, 0xe0100000 },
+	{ S9082C_OP_BB_SET, 0x4f4c, 0x0000ffff, 0x90100000 },
+	{ S9082C_OP_BB_SET, 0x4f00, 0xffff0000, 0x10e00000 },
+	{ S9082C_OP_BB_SET, 0x4f00, 0x0000ffff, 0x10e00300 },
+};
+
+const struct s9082c_agc_step s9082c_agc_init_seq[] =3D {
+	{ 0x4c78, 0xdf000080 },
+	{ 0x4c78, 0xdf800080 },
+	{ 0x4c78, 0xdf400080 },
+	{ 0x4c78, 0xdfc00080 },
+	{ 0x4c78, 0xdf200080 },
+	{ 0x4c78, 0x5fa00080 },
+	{ 0x4c78, 0x9f600080 },
+	{ 0x4c78, 0x1fe00080 },
+	{ 0x4c78, 0xef100080 },
+	{ 0x4c78, 0x6f900080 },
+	{ 0x4c78, 0xaf500080 },
+	{ 0x4c78, 0x2fd00080 },
+	{ 0x4c78, 0xcf300080 },
+	{ 0x4c78, 0x4fb00080 },
+	{ 0x4c78, 0x8f700080 },
+	{ 0x4c78, 0x0ff00080 },
+	{ 0x4c78, 0xf7080080 },
+	{ 0x4c78, 0x77880080 },
+	{ 0x4c78, 0xb7480080 },
+	{ 0x4c78, 0x37c80080 },
+	{ 0x4c78, 0xd7280080 },
+	{ 0x4c78, 0x57a80080 },
+	{ 0x4c78, 0x97680080 },
+	{ 0x4c78, 0x17e80080 },
+	{ 0x4c78, 0xe7180080 },
+	{ 0x4c78, 0x67980080 },
+	{ 0x4c78, 0xa7580080 },
+	{ 0x4c78, 0x27d80080 },
+	{ 0x4c78, 0xe3380080 },
+	{ 0x4c78, 0x63b80080 },
+	{ 0x4c78, 0xa3780080 },
+	{ 0x4c78, 0x23f80080 },
+	{ 0x4c78, 0xc3040080 },
+	{ 0x4c78, 0x43840080 },
+	{ 0x4c78, 0x11440080 },
+	{ 0x4c78, 0xe1c40080 },
+	{ 0x4c78, 0x61240080 },
+	{ 0x4c78, 0xa1a40080 },
+	{ 0x4c78, 0x21640080 },
+	{ 0x4c78, 0xc1e40080 },
+	{ 0x4c78, 0x41140080 },
+	{ 0x4c78, 0x81940080 },
+	{ 0x4c78, 0x24540080 },
+	{ 0x4c78, 0xc4d40080 },
+	{ 0x4c78, 0x44340080 },
+	{ 0x4c78, 0xe6b40080 },
+	{ 0x4c78, 0x66740080 },
+	{ 0x4c78, 0xa6f40080 },
+	{ 0x4c78, 0x260c0080 },
+	{ 0x4c78, 0xc68c0080 },
+	{ 0x4c78, 0x464c0080 },
+	{ 0x4c78, 0x86cc0080 },
+	{ 0x4c78, 0x062c0080 },
+	{ 0x4c78, 0x52ac0080 },
+	{ 0x4c78, 0x926c0080 },
+	{ 0x4c78, 0x12ec0080 },
+	{ 0x4c78, 0xe21c0080 },
+	{ 0x4c78, 0x629c0080 },
+	{ 0x4c78, 0xa25c0080 },
+	{ 0x4c78, 0x22dc0080 },
+	{ 0x4c78, 0xc23c0080 },
+	{ 0x4c78, 0x42bc0080 },
+	{ 0x4c78, 0x827c0080 },
+	{ 0x4c78, 0x02fc0080 },
+	{ 0x4c78, 0xdf020080 },
+	{ 0x4c78, 0xdf820080 },
+	{ 0x4c78, 0xdf420080 },
+	{ 0x4c78, 0xdfc20080 },
+	{ 0x4c78, 0xdf220080 },
+	{ 0x4c78, 0xdfa20080 },
+	{ 0x4c78, 0x5f620080 },
+	{ 0x4c78, 0x9fe20080 },
+	{ 0x4c78, 0x1f120080 },
+	{ 0x4c78, 0xef920080 },
+	{ 0x4c78, 0x6f520080 },
+	{ 0x4c78, 0xafd20080 },
+	{ 0x4c78, 0x2f320080 },
+	{ 0x4c78, 0xcfb20080 },
+	{ 0x4c78, 0x4f720080 },
+	{ 0x4c78, 0x8ff20080 },
+	{ 0x4c78, 0x0f0a0080 },
+	{ 0x4c78, 0xf78a0080 },
+	{ 0x4c78, 0x774a0080 },
+	{ 0x4c78, 0xb7ca0080 },
+	{ 0x4c78, 0x372a0080 },
+	{ 0x4c78, 0xd7aa0080 },
+	{ 0x4c78, 0x576a0080 },
+	{ 0x4c78, 0x97ea0080 },
+	{ 0x4c78, 0x171a0080 },
+	{ 0x4c78, 0xe79a0080 },
+	{ 0x4c78, 0x675a0080 },
+	{ 0x4c78, 0xa7da0080 },
+	{ 0x4c78, 0x633a0080 },
+	{ 0x4c78, 0xa3ba0080 },
+	{ 0x4c78, 0x237a0080 },
+	{ 0x4c78, 0xc3fa0080 },
+	{ 0x4c78, 0x43060080 },
+	{ 0x4c78, 0x83860080 },
+	{ 0x4c78, 0x03460080 },
+	{ 0x4c78, 0xc5c60080 },
+	{ 0x4c78, 0x45260080 },
+	{ 0x4c78, 0x85a60080 },
+	{ 0x4c78, 0x11660080 },
+	{ 0x4c78, 0xe1e60080 },
+	{ 0x4c78, 0x61160080 },
+	{ 0x4c78, 0xa1960080 },
+	{ 0x4c78, 0x21560080 },
+	{ 0x4c78, 0xc1d60080 },
+	{ 0x4c78, 0x41360080 },
+	{ 0x4c78, 0x66b60080 },
+	{ 0x4c78, 0xa6760080 },
+	{ 0x4c78, 0x26f60080 },
+	{ 0x4c78, 0xc60e0080 },
+	{ 0x4c78, 0x468e0080 },
+	{ 0x4c78, 0x864e0080 },
+	{ 0x4c78, 0x12ce0080 },
+	{ 0x4c78, 0xe22e0080 },
+	{ 0x4c78, 0x62ae0080 },
+	{ 0x4c78, 0xa26e0080 },
+	{ 0x4c78, 0x22ee0080 },
+	{ 0x4c78, 0xc21e0080 },
+	{ 0x4c78, 0x429e0080 },
+	{ 0x4c78, 0x825e0080 },
+	{ 0x4c78, 0x02de0080 },
+	{ 0x4c78, 0x023e0080 },
+	{ 0x4c78, 0x02be0080 },
+	{ 0x4c78, 0x027e0080 },
+	{ 0x4c78, 0x02fe0080 },
+	{ 0x4c50, 0x69553422 },
+	{ 0x4c50, 0x69553420 },
+};
+
+const size_t s9082c_rf_init_seq_len =3D ARRAY_SIZE(s9082c_rf_init_seq);
+const size_t s9082c_mac_init_seq_len =3D ARRAY_SIZE(s9082c_mac_init_seq);
+const size_t s9082c_phy_init_seq_len =3D ARRAY_SIZE(s9082c_phy_init_seq);
+const size_t s9082c_agc_init_seq_len =3D ARRAY_SIZE(s9082c_agc_init_seq);
diff --git a/drivers/net/wireless/realtek/rtw88/rtws9082c_table.h =
b/drivers/net/wireless/realtek/rtw88/rtws9082c_table.h
new file mode 100644
index 00000000..bad1e2d2
--- /dev/null
+++ b/drivers/net/wireless/realtek/r=
tw88/rtws9082c_table.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: GPL-2.=
0-only */
+/* Copyright(c) 2026 Alex Novak <neur-alx@agentmail.to> */
+
+#ifndef __RTWS9082C_TABLE_H__
+#define __RTWS9082C_TABLE_H__
+
+extern const struct rtw_table s9082c_bb_pg_tbl;
+extern const struct =
rtw_table s9082c_txpwr_lmt_tbl;
+
+enum s9082c_phy_op {
+	S9082C_OP_BB_SET =3D 0,
+	S9082C_OP_BB_ND =3D 1,
+	S9082C_OP_DIRECT =3D 2=
,
+};
+
+struct s9082c_rf_step {
+	u32 val;
+	u8 sleep_ms;
+};
+
+struct s9082c_mac_step {
+	u16 reg;
+	u32 val;
+};
+
+struct s9082c_phy_step {
+	u8 op;
+	u16 reg;
+	u32 mask;
+	u32 val;
+};
+
+struct s9082c_agc_step {
+	u16 reg;
+	u32 val;
+};
+
+extern const struct s9082c_rf_step s9082c_rf_init_seq[];
+extern const size_t s9082c_rf_init_seq_len;
+extern const struct =
s9082c_mac_step s9082c_mac_init_seq[];
+extern const size_t =
s9082c_mac_init_seq_len;
+extern const struct s9082c_phy_step =
s9082c_phy_init_seq[];
+extern const size_t s9082c_phy_init_seq_len;
+extern const struct s9082c_agc_step s9082c_agc_init_seq[];
+extern const size_t s9082c_agc_init_seq_len;
+
+#endif
--=20
2.56.1


