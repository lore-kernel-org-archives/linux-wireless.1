Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677947;
	b=ELEzQZNW/vk+1BoXF2aOSfCyE81Glccx0UtxjQBegRSyWV/zBEuN3cA6Q3Zjo1DQZ/bx
	 WZePGsAYvKaSsGQ1BArPexRBCDLRYM1KA3Mk9KE0nOKGJdcE5ShndAwINqGTHv/xRp6Nm
	 h54lTVLZ5UkBv8gjIhJ3myKumZCzPMiZlMKDHNz0j3849u9IRnt39KiDTiiqEuAka/m+j
	 UY/we74lE7ebesqItK03BhjtwErX+iah6oTu2FKBecPurLRz4f3Sph6ROyvEir5vAdI8p
	 x14x9VatXeX2GXjIJdXCD1iELlwhNbNHX92INMM/32BelWeOyGdW+dOLUmMCXIT0i1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mtYdlpolmFkCMMz3Q+epBNyqQXsCNEjb+57wdm7ZqtM=;
	b=XZUezQY1/jjsIU6gfSiqpuWOuvGb9lB7GCHaOOEItcXdjcBGEoAR8DkJ1kj7JBJ9nas5
	 wqFdKwEpxcUatD4KlPtZuur3PCxVcZZfTNP5aU7G4Y2ZLOxKPyeizEzNonkZ76/hea109
	 ysoHOlKZD4gRkEvmffjCnH2a91z2JENDjDxsJXdyR/ji2DbRZgtIWEbjnOWlx1ktQljzu
	 BVMeA/0B1PuZNdSoo3ayIlSasjurcnFkVNlZhgHtI4W4dTjG9hv3YraCsSdE1PSqB4/vb
	 46dq4QK6TfFYiOFO7G9YCVeFhzMHEtHRsJ0CD04FsY+oS2sFIxzkPoaew87aFixvnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tqE+/9bR";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF147606A31C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF147606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqE+/9bR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso34014245e9.3
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677945; x=1797282745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mtYdlpolmFkCMMz3Q+epBNyqQXsCNEjb+57wdm7ZqtM=;
        b=tqE+/9bR0dRbZa5IK3Eil5agkOeCZiWSW8OqBzKMoC5LCh7xMAlDYsPiPZde7EPa6e
         CF1gz8udcQTtxbk4BgDvCAYI7fA3DbikBETAxYGbfoyLDw0NVSjX2ZZnhm8lnYC5E3jm
         Z4qMG78k5HEBFyyVGQK4h1hmXBgBxrk8OMqt4P/jLi6WGEZgRLKffbr4Zip3lmp0HBfl
         kqQnGomkdJeBFQNP1Bj9UDu3bbjxCuW6GjlOFn4/mk+GkVc+EYxM2zfO2s2VzwGBCtUO
         pLxYpuoXcOViybBGlkJ4WCyxJVWhzyGqL9IdDAQDpmtczXfaVK/M/swSivZO2urbFuXk
         UL8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677945; x=1797282745;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mtYdlpolmFkCMMz3Q+epBNyqQXsCNEjb+57wdm7ZqtM=;
        b=FiMwra+pUKYiBo7Mf6mn0eanxJxS0pMtt8cOyEbUijYF/+a2+YInk08yTWxX3Iu55t
         onFQEYfVWGUZKGwqyos9xv0607DovhoSWDhceIhkUE0/yOpaO9WjdwU57BWxOXzMrrAL
         7FlpEuMPM3W3vSYH3BW7v9RoVetsUe1iCSnvOU6GBeLDrt+ECT+DKfbNHMmpye84EXrm
         VMSTf7G8vKE/eBohdUfLKiOshwSGg9NN1qaniM/4iii4CYskozGuvZCGLgYi6GONOWfK
         UTV+/81UAnyvool+fm7UnLwaKbtS5Lfl64yBPeIk6iB6YCD7RBZUe6dNAWWSgrKx61td
         MQVg==
X-Gm-Message-State: APuU4Z+UUhngDXV0Ipriv1/FEzwMZMjdJ21Xh0WH8MRRZe1yTS1GW7sP
	eFclmEoeOlNuPArnyEY/RCHC0Qi4N41KMP+t0Ulv9J92S7d00Wpalbx1FHKTgQ==
X-Gm-Gg: AZFdTZc8BHD6/6bKMiZC5kmscMeyRoeCqtXsZGYuW9wqRWcuNSlJ7jogZMQLRa1bf2c
	f0uRk3FHxpkdnzruy9P6gc4tFs5zq21Fx4cgLGnD3afnQO7dHmKIshVjgV+Nl7124Z6EQZwGtIu
	/EQhqpBXBMcA3mT3piQDiD6fiD5EMymyofSEgNlRrtPu1QwwBPTVwv+28g8jRhcwqmZEUf1JYJG
	NSIz8HReryXEFBwmpWcdXk4QlCXxVi0VB1RHz5oIZ4kA55LCKZQxhdEAwFjjVFnLDp24Pl9UePL
	uKiZgocoMbUFWtcU97qiLKWES30afEy4PG5bkZySc0ePomfW5lJiIUbqmYbcvw+icsl/kvINxt1
	GXLgss8eGveegbVarO6wChQKbvtWU9idZusexRTAZIq+NfH1KXGYAkPTq//GfldwOI8w3quyzyY
	FKlOaYotHCfqyam7xtPMF/KK4dPxg3Rp0UEsU4Kypx2IzMvTEGPkLK0LVSYiw2e3OwH97KQ6Moz
	dIvWv0Kigb+2Fvuk6Rx8n3oYhD+8Gi9RoXPCvfGQfvRkuhgnKpBZwAVB3QRrx/RpnBIajgDjdWR
	OjHz8N3E3xiKTKOATh2fPY6wSivLQ0yfWtRLQQ==
X-Received: by 2002:a05:600c:8b4c:b0:4a1:df52:3e36 with SMTP id 5b1f17b1804b1-4bbeb8cf4eemr241854605e9.27.1796677945009;
        Mon, 07 Dec 2026 13:12:25 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm17188105e9.6.2026.12.07.13.12.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:12:24 -0800 (PST)
Message-ID: <7ee3bd99-ddf0-4d6e-927d-af03b03c8289@gmail.com>
Date: Mon, 7 Dec 2026 23:12:23 +0200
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
Subject: [PATCH rtw-next 5/5] wifi: rtw88: 8812a: Add Wowlan stub and related
 settings
From: Bitterblue Smith <rtl8821cerfe2@gmail.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>
References: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Content-Language: en-US
In-Reply-To: <e2f3fcf0-3d0b-4544-ab8f-8c4be9cabeb1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

This exposes Wowlan support to userspace.

For now, support magic packet, disconnection/deauthentication, and
pattern matching triggers.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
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

