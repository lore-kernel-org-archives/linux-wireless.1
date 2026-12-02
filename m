Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202317;
	b=J3bm42C/SVJdQBJj9kI5bHGv9MoLwa7ge8UBlLJu0j/+/cKmeQCXmByL0nRl83G9DUha
	 m+yo0X7t3acueArL5o8xgsgiR/dhBV+udspO9lTuugGdHmWm7G0Z6RDb09pIcWKOwgS8Z
	 MffLApyxAnrctCOIk2ALYtKtgL07hMjkaI3CPEnApoGuEXpes+jiXLOSSwGbvbFmePNh+
	 VyU4cqlRkxE0L0ZNZoCj5339JnfW7t0XVgMs4N1ikWAVnElur6YCQgtKdAkvLmAINqekI
	 26DCCuDb8HCu+pBgAO6jqn6pLl2uGv9xX1PiuMhZkijUR/1cAKOsoCsnLfvesCJqJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzE/Fvsi/7WaZ4f7gVOdaAQsnC80dhxHxenPQ5Vubmk=;
	b=A7niv6c/STzLPhORRAqtVDSfPYTZbauflHOQjnUsBfBHuvCghr0KOhswBanYh9Xo4JMW
	 32tFlQ14oSQIznHaE4ZsnLSXS9EuEYAlnU1Q7D9W9ppFaZkNdrtlRgkA6gJx+bJhMtxeS
	 zLcwnc5PmdhGz8lRlhDQ4foXhVDg1Y+yPCkXEZ5N6s9LoXU8wmFVlkdSfGKMXtOjs4ERk
	 uw/b9y8Hqd58ywrJebbML5XNWw2vFX45ZeeUkzsOhMa0G74Btnabc5y2g51vCyjYmx1AU
	 Pwb8eFKIfmeGm6K823yeiI/AU0e33RbeAEoqTmwLw3AAraZ9DAFX8Zc1Y/IXk25IaKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ak31nJ/O";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14C2606A327
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ak31nJ/O
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so1461242eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202316; x=1796807116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzE/Fvsi/7WaZ4f7gVOdaAQsnC80dhxHxenPQ5Vubmk=;
        b=ak31nJ/OXCif4TQUtjYdFboCKbUmjE3cUHbAJZyGb4Ndj7BF5Vt/Z0Bmm14RVDfDDm
         GEPCgfrpxoiWSs4REG1wzjNEYdSUAAxzGoMZI8V06E8YYi0SFLX77Ps/QDEtvDhtZpUg
         WozdaO2P3IsNjfNNkUNNi0b6LnVbIb+jlMcxvkibVnO1CsnrC1PaQWwtT9Kh67CHR5Lm
         32u01kK+r/rNhx2bVZXFNvmCf1m1BMPefpm1sSvNqriF6d+flxi8Q3dHeCjlxDKciaHF
         X/KpAa3/McIu7SWoIOVwl0CiaWFGd1r5LkR4ypIxFnHm0e2Vh8g4103lWStCIJCvjaTN
         6zIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202316; x=1796807116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzE/Fvsi/7WaZ4f7gVOdaAQsnC80dhxHxenPQ5Vubmk=;
        b=H5+8YFHVD+pS1PMTNvkM16HbovX5oSW0u3HaVMTip56AAoN4ylv9h4GGMRsY1AXHLC
         jWbaeE6f0lsrgwQbFsMmOhXJ0PqCCcvjgHpIzP+Put+1JUA0Qr/tiFKaEhd9plKqsY26
         uZbZUr01QiN4BMe2AfYh79WbBckWlM/3hX6838+RL3NSfR+TTpMG76lS+sbXfOjkBYdA
         ZKXd4YM91tGjLK/X6PFpB5RlikeFxjd9Km3i/hX4kiyycgzI4kJAUyRu7PByvwElzhyc
         zrvDyTmcgtmGDA1huK8Hh++hMCTZEYHt/nfSuYsJ5IkLSK99b5E+/nU2BiI+243kIotx
         AjDQ==
X-Gm-Message-State: APuU4Z9SPDV1Hd9hAAAQYITvvNcZx9Nu6D9MbYDVKwQqGpL54AbUYI8g
	9CrV0TZ/YO9KDlZDLTjEvhdmD6US2ieX6a7z1yAF9Csk8tVwHva6DUWycVcbuA==
X-Gm-Gg: AZFdTZcT7gCSZ7BWRe+B9O9TSE8JJrGAwy42dOlzZsEhrLZ/IlitHkOD93Bxce9baKA
	C4mGrCmXkuyzY31ZYlAwJUdhNxPyoe1MZHoZeGDsOe06YEuA86jyCqizbB+GDZFyjHv4vhzmFMy
	p/8EpcmNMkq468Ix5LA8JhZNwnsrzbg8d0xVqrWBSyXBUnpd2bVjEi1NwOEf6th4WKBkYmORVhm
	KK2DMK0XYivCksvYU7lrCk74hWiE7WZisWv+m895EEkodTXvxJzDkUiwpdR8ed+QIJ5iwkfQhYK
	P4KI9FcOde8wyd9B7jhfLHbGHRY+ut+im/88ne4Z+kEgk8wGYd0Fq16+WyDraYfrLNbEPdl6eCv
	9Tr90LvFc19APEWPffQdc9X/En9z4p5reUlq+D2y0OtIH+V4rtBuzAstR8dJdj31VzM0zB/E2il
	1gxoUPJKeWwvKZxS7/NGJIHiuxtcfQnNoGewFHKkOVRKWzcgGJeoN02qFl03hjtm48pz9XiLaaz
	VgAKuWS3vIbBptdwrrgqr3EmbSnGAfIeZx8LlmGJvUAqBETjpKFzn3wmb/gXnlEYhJFZlEwOAU4
	OhSKXswEMjGHeQ7kEsGy4LlwPlrTyYk5slkz3B7NidLDUz/ACilW3A==
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr16751437eec.22.1796202315581;
        Wed, 02 Dec 2026 01:05:15 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm116526757eec.23.2026.12.02.01.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:05:14 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v2 3/4] wifi: rtw89: fw: check C2H event length
Date: Wed,  2 Dec 2026 17:05:06 +0800
Message-Id: <20261202090507.1613331-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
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

Nothing checks the length field of the C2H header against the skb. If
the header claims more data than arrived, the debug prints of the LPS
report handler read up to 16 KB past the skb data, even with the debug
mask off.

Drop such events in rtw89_fw_c2h_cmd_handle(). In the LPS report
handler, check that the skb holds the counts before reading them.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v2: Check the length in rtw89_fw_c2h_cmd_handle() with unlikely()
(Ping-Ke Shih). Keep the size check in rtw89_phy_c2h_lps_rpt().

 drivers/net/wireless/realtek/rtw89/fw.c  | 3 +++
 drivers/net/wireless/realtek/rtw89/phy.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 89559454ebe2..2eb77d4c29de 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -9701,6 +9701,9 @@ static void rtw89_fw_c2h_cmd_handle(struct rtw89_dev *rtwdev,
 	if (!test_bit(RTW89_FLAG_RUNNING, rtwdev->flags))
 		return;
 
+	if (unlikely(len > skb->len))
+		return;
+
 	switch (category) {
 	case RTW89_C2H_CAT_TEST:
 		break;
diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireless/realtek/rtw89/phy.c
index 133b591ffa7f..139f5a9abc32 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -3449,6 +3449,9 @@ rtw89_phy_c2h_lps_rpt(struct rtw89_dev *rtwdev, struct sk_buff *c2h, u32 len)
 	const __le16 *addr;
 	const u8 *info;
 
+	if (c2h->len < sizeof(*c2h_rpt))
+		return;
+
 	/* elements size of BBCR/BBMCUCR/RFCR are 6/6/10 bytes respectively */
 	cr_len = c2h_rpt->cnt_bbcr * 6 +
 		 c2h_rpt->cnt_bbmcucr * 6 +
-- 
2.34.1

