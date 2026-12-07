Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677915;
	b=a78RGQIk9KMhIKuoK2/cHpudqPPMWestt9G6z6Z1fGyYkwXh8kk4zRRJ4OWiB6EEBVgV
	 47rG3kmA2elbdVuZiTMsWyxcqmAn7VzoeSnqi1jBqtx0f21CVlkPL2KJckt0uJxEhD25k
	 qTIaxfk+3HaPIMBsjQ2+1sUKNZjeEeNMuXRJF+GmNIFIr/krl14PmDt/jqE9/qau/Jfi3
	 VBwMdQLkUzpp0TRZ+vFf6XogJ8lG0Yb6LFhIlSQ1sJdx4zM4PZ9obrBbQONHwqIB9IzZQ
	 ti0e3FDXupaURyjp82G9oJwPJs1qnBerOzXIjcmYWaFBXCf3UIDhxNrZuHo3j8oXcLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/jEKGgQdLAD/zO0osoRwIcpIgJEJkNlWDFl9Sm+KPDE=;
	b=WnjSJqtG5H9HJMy+IHfIULO/dx8SoYYS8X8ogLxKfL15p9U1keZC0XB0zfhSgbR4h5oV
	 gXNUh8so5zPGAdS8fCtdu8eRzV7diGpDkURQLP89mPJMmz/b97GrHav23ox55WHwGqr0y
	 dFFv4iHSe31W+RTisCXB63cX0xRUNLNtD7OnXhghgweChI0bVmAfqQqD4hUtzOgd3N6EQ
	 PD7qoomUufxO2jztblQU4QLaBfOmFAoOaPY52gagIa1VFR3coLub03XoaIqlzTrs/BE0C
	 G5T0EJL7qktEnhTumcfPq0CeqLL5b2Md2DHX+99nJs8suBRtmElHOYJwMpymLVB1jOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8HOBviy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E8F606A31C
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 21:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E8F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8HOBviy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so38119205e9.2
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 13:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677914; x=1797282714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jEKGgQdLAD/zO0osoRwIcpIgJEJkNlWDFl9Sm+KPDE=;
        b=g8HOBviy3hORkLA6HM+BsR/QGX3uNE0/Vehp/+ceG+Y43aus86INAzmWoJpRAOAORp
         vx6NqMWhSCa5M2NeZbpBKHQLHNF5xEMdhoGQ4V0rhhk/yy5lxlfZvqWYlIG2l2yjlgLv
         oRun/M+sqaMDvI0H7WYQOM6RPCRu4rAqo75tzkvbktghRQRCUgZeZlUhwbJYJO+zvdmX
         XD2qGu2yK6pVHg+DY60xlydm4J9Y9DCohpxbf6eIBUhk/iHFLKRBtIIj/g50Y/TAFvOu
         xIBbKlTRN+QqxMYcyJtM2xi+W+YtsHPBg9nCK6kr/fp3n9HnCAH8RaXnQy9DLYps0lVa
         429A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677914; x=1797282714;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jEKGgQdLAD/zO0osoRwIcpIgJEJkNlWDFl9Sm+KPDE=;
        b=ne7Tj6NIU89kpknrGAZ4qn9ivZxAEVzhFm+Ka/jT28sLAgfA6DJ5l2KpPHYHJfXX5N
         MwagCVWk6x7bHLDrMxncCw4zC3Z7xnUxKpEk5onB/FgnhHr2IYcumtpOe/+GvPZrwEYz
         hjzQbag9BQfHO2PN15fJ6og0VBxHcZ+1aFSziPN47updROjx9iH78QBk5dGxCZi93jdR
         0j/I2p/0V5kS3QRxwP7aZ5DAyOKSOfbDehTUA97AcLW7R66S+lz+Wv6eahi847zdqHRf
         yFLKgTSm+rAkDVlM6QGRUhJlR7cOQoUoyBDLCCBjfHrh/rnCUcAdLR4VewKS9KRkxEs3
         gNEQ==
X-Gm-Message-State: APuU4Z9wggL/fs16gGjDNbfvZnEs0sfVcox6RG+dlOEoo71bHOtGIeo3
	+b2QWaLjMgsR34rUHQJEg+vzdB2+TGpknA6m9JVUHpkmuoGSVAKLPuvQAiXCRA==
X-Gm-Gg: AZFdTZeXQo845aNsOoIwd3dCx6K9vT7drgzd2RkdDRYcIoA1KUbTYHn59ATJpI77YGA
	r/SjKSPsUJXhBkvFePktqf7nVRpc3Ft0mFBQD3Q6dz2HRfO8dFAVoIULrUFFaXawvGace0/luh0
	r6QswVFhgTXIAeakq9b6C6gpe3Rxv0nBnMY5U/3/aSruyYohPXYnzY2te+nL7p1upZkLp41kQC+
	UJBQn7j/MvVam2nL3pRqEgGzVUu1Yr/Em4913DTafov7aODgCS8xYBWaIx+XvKOc9lwkpCBNRv2
	2Jt1Ns19+bWkKRbyRuwXCWBOwk0hVnEeDV6AfuT577WLcVrEH9LI3jSqhbhewCabgcQg3sdDQ/2
	SMjV07X6QIPPsNmkwBlS9023jrcVxViaJZ/4+e3L6Y+bKYi9RrFs2bPTIvic3MMxP1SsPuWHdvs
	kFutgLqxlwgd+uyLE08LdUCVh0uQ/EZP6BH4E+f49S24IqsX37PI4TqUouNnKA91xBaF0OQX2lv
	UlbP1xcjuzYvyZIS1EqXZEPJFjyd7qa4PCNugJSe6uYKbY+e3JiBD8oGSXtVeHaagJHtggNXTMB
	wdgRTpJKwTmfIe7EPnWL2CIKhZFOSueWGrdr/w==
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bbeb6ec6a7mr242904245e9.2.1796677913737;
        Mon, 07 Dec 2026 13:11:53 -0800 (PST)
Received: from [192.168.1.50] ([188.27.124.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm3863355e9.0.2026.12.07.13.11.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:11:53 -0800 (PST)
Message-ID: <2c61839c-daf3-4108-91fc-9517ca737f8d@gmail.com>
Date: Mon, 7 Dec 2026 23:11:52 +0200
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
Subject: [PATCH rtw-next 4/5] wifi: rtw88: 8821a: Add Wowlan stub and related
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
 drivers/net/wireless/realtek/rtw88/rtw8821a.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw8821a.c b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
index 33500bc7ed5f..a5720e83fa8c 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw8821a.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw8821a.c
@@ -958,6 +958,15 @@ static const struct rtw_rfe_def rtw8821a_rfe_defs[] = {
 		.pwr_track_tbl	= &rtw8821a_rtw_pwr_track_tbl, },
 };
 
+#ifdef CONFIG_PM
+static const struct wiphy_wowlan_support rtw_wowlan_stub_8821a = {
+	.flags = WIPHY_WOWLAN_MAGIC_PKT | WIPHY_WOWLAN_DISCONNECT,
+	.n_patterns = RTW_MAX_PATTERN_NUM,
+	.pattern_max_len = RTW_MAX_PATTERN_SIZE,
+	.pattern_min_len = 1,
+};
+#endif
+
 /* TODO */
 /* rssi in percentage % (dbm = % - 100) */
 static const u8 wl_rssi_step_8821a[] = {101, 45, 101, 40};
@@ -1200,6 +1209,11 @@ const struct rtw_chip_info rtw8821a_hw_spec = {
 	.iqk_threshold = 8,
 	.bfer_su_max_num = 2,
 	.ampdu_density = IEEE80211_HT_MPDU_DENSITY_16,
+#ifdef CONFIG_PM
+	.wow_fw_name = "rtw88/rtw8821a_wow_fw.bin",
+	.wowlan_stub = &rtw_wowlan_stub_8821a,
+	.max_sched_scan_ssids = 4,
+#endif
 	.max_scan_ie_len = IEEE80211_MAX_DATA_LEN,
 
 	.coex_para_ver = 20190509, /* glcoex_ver_date_8821a_1ant */
@@ -1236,6 +1250,7 @@ const struct rtw_chip_info rtw8821a_hw_spec = {
 EXPORT_SYMBOL(rtw8821a_hw_spec);
 
 MODULE_FIRMWARE("rtw88/rtw8821a_fw.bin");
+MODULE_FIRMWARE("rtw88/rtw8821a_wow_fw.bin");
 
 MODULE_AUTHOR("Realtek Corporation");
 MODULE_DESCRIPTION("Realtek 802.11ac wireless 8821a/8811a driver");
-- 
2.56.1

