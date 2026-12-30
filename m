Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.149.83.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637889;
	b=5Q+eI7Di4r56gV3pceWqT+C/KRovHYLeyCpBi8PnqBd+TIUkd+DAOHcq1lpXra43XRVG
	 vkgICzb16JblzJ1eunTV7wxIH1HZfNpgLF1X8nBGAo8Ywhv1RtfqYB781ZAcxiJRVH8wP
	 /9UoTBC0EmV9+ZrOz8v624JfZP+GYs3fG1iYH1iH7iQncivFTyR5RQY36E2OK23n6q3MA
	 NG5f8QTNaPN5e0fk+ark4cRqMTO5UjdEnFxB5E74oqkmKEN8eHJk2APNy7sY8DaAfS/XS
	 LOYg0DRn6UzczqMfx8kNf47PZqA1j+ZgoA03S0t0TZPQdM5mS5qtP/McpgVhGryJ1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637889;
	h=DMARC-Filter:X-EHLO:X-David-Sender-Ip:X-David-Authenticated-Sender:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kvrh/AlBByDyu4LX7szYsM0cOxdLefqdFgLXYihb+p4=;
	b=LKwCJQxVRh7FoBJCvpxSJ9xpNvxvwkEU0hB9BzL3JdVHLiVsff+CsGdvdQQjbzgShgsP
	 INnCCfmAnwfedfnYOR6f/rkLbKeTVHfFD1dyGN5VdKsqKNkLK3xvxtrswNfjmKvxyHmU6
	 4xXjHERGH2v0FjlU0wmrPs9ndM0ff3aIWzmV3JfSWwxK+p7VcsulIcAP+PVyc7eUQRF1x
	 GeTUszevU+VGZtHlbp/++bh3vgVxTn9f1uqSZ0EhnKNu2XgNztMOBjBfXCmhxkMjSsQs2
	 l2ifgVK0ztMFcfpJqN0yhV+lfp2Yc+n3krtP+taH2EpMeLvxcT4+RIi5+5o8Q/Hab3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hertz.st;
	spf=pass smtp.mailfrom=hertz.st;
	arc=none smtp.remote-ip=80.149.83.69
Received: from mail.hertznet.de (mail.hertznet.de [80.149.83.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3150C606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 13:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3150C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hertz.st
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hertz.st
X-EHLO:localhost.localdomain
X-David-Sender-Ip:10.1.1.254
X-David-Authenticated-Sender:1
Received: from localhost.localdomain [10.1.1.254] by mail.hertznet.de with Postman by Tobit.Software (0751.4649434C4547474D4F51) (TLS (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256));
 30 Dec 2026 13:37:58 UT
From: Sancho Dauskardt <sda@hertz.st>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	andre.lintelmann@hertz.st,
	arno.willig@hertz.st
Subject: [PATCH rtw-next 1/2] wifi: rtlwifi: rtl8192c: start DIG from the current gain
Date: Wed, 30 Dec 2026 14:37:44 +0100
Message-ID: <20261230133745.18193-1-sda@hertz.st>
X-Mailer: git-send-email 2.54.0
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

rtl_dm_diginit() sets pre_igvalue to 0, although the initial gain that is
programmed into the chip is 0x20. rtl92c_dm_ctrl_initgain_by_rssi() then
steps from pre_igvalue, so the first step after the initialization ignores
the gain in use: "+ 2" gives 2, which is clamped to rx_gain_min (0x1e).

With 250 to 499 false alarms in the first interval, "pre_igvalue - 1" even
wraps around, because pre_igvalue is a u32, and the gain is clamped to
rx_gain_max (0x3e).

Read the gain from the register before each calculation, as the Realtek
vendor driver does.

The clamping to 0x1e was observed on an RTL8188CUS in AP mode. The wrap was
found by reading the code and has not been observed.

This problem was found, and the patch and this description were written,
with the help of claude-opus-5-6.

Fixes: 796e453436b1 ("rtlwifi: rtl8192c: Update dynamic gain calculations")
Cc: stable@vger.kernel.org
Signed-off-by: Sancho Dauskardt <sda@hertz.st>
---
Tested together with patch 2 on 6.6.159. dm_common.c is identical there and
in mainline, but the series was not built or run on mainline. Station mode
was not tested.

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c
index d92aad6..e016f4c 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192c/dm_common.c
@@ -514,6 +514,12 @@ static void rtl92c_dm_dig(struct ieee80211_hw *hw)
 	if (!(rtlpriv->dm.dm_flag & DYNAMIC_FUNC_DIG))
 		return;
 
+	/* pre_igvalue is 0 after rtl_dm_diginit(). Stepping from there ignores
+	 * the gain in use, and "pre_igvalue - 1" wraps around to rx_gain_max.
+	 */
+	rtlpriv->dm_digtable.pre_igvalue =
+		rtl_get_bbreg(hw, ROFDM0_XAAGCCORE1, 0x7f);
+
 	rtl92c_dm_ctrl_initgain_by_twoport(hw);
 }
 
