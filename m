Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368662;
	b=G5n5PEzS4GM4ZgoVYRaiKNiqyiDOX8qUUsN4Uz3NCHKq0h2rsc2zWbJBSaKQNgaNKD6b
	 TBtHbyT1jtIAsDwKlPhq1I3Q8E5C7oBsAUMMIuYM3+UAJLhscFVthxleespDcSNh1cLDB
	 +flfoHleQER6LE7Es4Ms8yVaVy9YhTs3pFtZpj1XeiLJ7MzQ5uhFy7t7qryVun+izfNrq
	 iPb0QbAZMAxa57Y1fjJPammv/7XCWJkon0MuCHpR9wND2wXr2SkntPss9zfFMUrR/cHYa
	 i5BAtFycsc4FM5F9wkdiSvDUCWQW0Rl9bv+MZ/6blKUikSXNfNpOz+yOUC4k6zMNNUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5DgwXYNPjkQaG9iXj71c1aWEUGyE7z8p9LfBBlrGvCk=;
	b=P1bTN6+GVLm1hF0yE7wFqcEivDZx7+GV06VScPWWVRp9a+clv10teXPUYR3I2uDtAkpD
	 pNlM9euCkDtP9zFsVXVMFvhyrOPzT+qmSqmq6bKq6c69fZ6y2EadpAWVxy0PCkqi2zwtJ
	 /x0s+6oByVjZOmv9yhQhHhh0KwmM7U5c7blWi5N3R0A2XEGMOuEWPx6AidwpqVwrTn1rN
	 ZmMmsuor7uTcRlLXtG9nILfJoakL98qd+vXwhHXiF9OTmal5WMg01jlKUorFGv6iJHLgy
	 GDUnE1piX5wC0y42YmOYdRjf2ZhB3WTKqd6aDc8VcIXL0wbMtdazguu+9P+OhcATa2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl5YFjun;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3314606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3314606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl5YFjun
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8692215e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 13:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368660; x=1797973460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DgwXYNPjkQaG9iXj71c1aWEUGyE7z8p9LfBBlrGvCk=;
        b=Zl5YFjunnUgDM6ZbPbTmBTC/UR5vxcprzxhtjxFzi2Wxg1mQBeqLS1d3rRCJu+DL5J
         GLlYNW3ySz6PLj3G2LDoWC3poSRJuWAZF1aw/p14We8RYFf/nGNoLeRXhjQ+BoIJUNLW
         nw0+GKwNk2Kforle1TyEJRblnGzZDngKKd0gBj0E4fCHs/AWBgymX6a28rCsLwLmrEKw
         4tN7afvfOYqIbLY2F4BE3+u8HYgTcSjPCST+Qbaahfblgx547MtCx6WXIhpnXUq2VyBz
         dphx0raxg8hJh798HypmkuKPQaGMUYTFgpB+zrFekgRiDnzh3EAbtibJiIV+BIkLchfl
         pCAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368660; x=1797973460;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DgwXYNPjkQaG9iXj71c1aWEUGyE7z8p9LfBBlrGvCk=;
        b=XuWo5kWkIS39v38AhALnrix+a3ZtRanYz5nFRswmFYiRxwHMqRRi5Tn7qnEuojEmnX
         ZrVG4UO9vx3OCk6yOHZ17DNv2+K0RpkN2Zqoy0JGZDg1lfdUj5yNsgPwT57kEUJYysy8
         agR84ugx3ManFbHCxvnXkiRrQFE9AzyPRcXkl/9EvzgVCvDlXBqjiKtcaR0/9+uu6656
         iA8icUpj0u6iDxktPmyi9Sxn0Qdrh/AtkF0LlPi+0LCCdIBUrYzg36ra+W19hk1NDpZM
         ooxJHaYeipWqGkc6g/yKwwHeotXb1eyBhwgiuWgOA6MzAsjxaqy7HtsFABYJpXVkEQIl
         32fg==
X-Gm-Message-State: AB4q+uGHGdVTfuWQ4340pa7umPN5n/6Vq1Ww1Bpt8coWT9UMnO5X7i2P
	MiZ1+gCP0BsRjPPtDJC8G5Jwj+b6T0B8x6PYIJB7Qf+2AqtP6qymfdc4EsjO1A==
X-Gm-Gg: AZFdTZdTrMUtJNcriEpe6B3Qx73Ib1JQdZ4V6awd0qHwkkQUA1K0TeEhogFNC5t6Po4
	U9IYLMn/tUdpGStVMTdQdRgdScB4Vdjr1Dsk+vYOzPUhl6ekm6CD4ps77e/o3oVZ9XJ0oQnQp3M
	VCXfxCJIDZ65pAJ7kPorRAEPVZdPTA8GqjwRCQu0h3o+oTKx/PXpHu+vM+Cu0Suen2B2IG/lO6r
	vYjUXIoriUUrhYz5gOlMJ8Hm5O24MxDX55OoK5ez1BcCsIz62AXN3C6heb01H3KPeBiv4MQGHoV
	BDFug/8QSrIlwfCHMbnNQ6k07Jt4OOGM7s5YSm/D/4WK4NZ3kI/eDQG+Xn1nq4LZV2kKAGUH70c
	9XZ39aR3mRXN9OnXbkhuE+ZNVYvDiK3q/il7eZTUi3rPk9Ers4hwlNdLOpLW06daUgVIOdOqJs1
	e/wauAfc3wwlUHhUUy1Cf3ExPwfSthMlIBPIiEQ/Y6H0v2lT4V+aOcEwM8ZYxEmDMzcdCOkfGVC
	ox0eV4dnMEAY6laZkylyJ/+iiwHpKwwqyc9hqQjDO7QvptvRKGMeR9ztHy+DrtMShWq+Sy//MOW
	q/h5ZsgfGTCkCvYNJUQC7A==
X-Received: by 2002:a05:600c:8b30:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bd936c0ce3mr4341295e9.32.1797368660275;
        Tue, 15 Dec 2026 13:04:20 -0800 (PST)
Received: from [192.168.1.50] ([81.196.40.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm82233815e9.13.2026.12.15.13.04.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:04:19 -0800 (PST)
Message-ID: <40386362-0eaa-4bfa-b4c2-21ef2be346d7@gmail.com>
Date: Tue, 15 Dec 2026 23:04:17 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH rtw-next v2 5/5] wifi: rtw88: 8812a: Add Wowlan stub and
 related settings
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Language: en-US
In-Reply-To: <acde9bd4-7bad-4fd5-b740-bd26465d032f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This exposes Wowlan support to userspace.

For now, support magic packet, disconnection/deauthentication, and
pattern matching triggers.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
---
v2:
 - No change.
---
 drivers/net/wireless/realtek/rtw88/rtw8812a.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8812a.c b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
index b7a07ff84a6f..9f275d8d09ec 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8812a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8812a.c
@@ -1022,6 +1022,15 @@ static const struct rtw_rfe_def rtw8812a_rfe_defs[] = {
 		.pwr_track_tbl	= &rtw8812a_rtw_pwr_track_rfe3_tbl, },
 };
 
+#ifdef CONFIG_PM
+static const struct wiphy_wowlan_support rtw_wowlan_stub_8812a = {
+	.flags = WIPHY_WOWLAN_MAGIC_PKT | WIPHY_WOWLAN_DISCONNECT,
+	.n_patterns = RTW_MAX_PATTERN_NUM,
+	.pattern_max_len = RTW_MAX_PATTERN_SIZE,
+	.pattern_min_len = 1,
+};
+#endif
+
 static const u8 wl_rssi_step_8812a[] = {101, 45, 101, 40};
 static const u8 bt_rssi_step_8812a[] = {101, 101, 101, 101};
 
@@ -1096,6 +1105,11 @@ const struct rtw_chip_info rtw8812a_hw_spec = {
 	.iqk_threshold = 8,
 	.bfer_su_max_num = 2,
 	.ampdu_density = IEEE80211_HT_MPDU_DENSITY_16,
+#ifdef CONFIG_PM
+	.wow_fw_name = "rtw88/rtw8812a_wow_fw.bin",
+	.wowlan_stub = &rtw_wowlan_stub_8812a,
+	.max_sched_scan_ssids = 4,
+#endif
 	.max_scan_ie_len = IEEE80211_MAX_DATA_LEN,
 
 	.coex_para_ver = 0, /* no coex code in 8812au driver */
@@ -1131,6 +1145,7 @@ const struct rtw_chip_info rtw8812a_hw_spec = {
 EXPORT_SYMBOL(rtw8812a_hw_spec);
 
 MODULE_FIRMWARE("rtw88/rtw8812a_fw.bin");
+MODULE_FIRMWARE("rtw88/rtw8812a_wow_fw.bin");
 
 MODULE_AUTHOR("Realtek Corporation");
 MODULE_DESCRIPTION("Realtek 802.11ac wireless 8812a driver");
-- 
2.56.1

