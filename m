Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321568;
	b=E2W0J4372r46Wg0kcxuZm8IQOUBZsA3rxrDDuw0ZYkgVMUbYgahhpIuBN6hQ1MZQkEn5
	 s/RfARDgJWmN1JBBeuhSQrEMdHYDCchpuFnDUu7/45GaQ6Wn6fENkEW9nQ+RoTqbAv71n
	 4ntRQCvIDep1r6NLkctN7u4nM7BUv74pSlUY8gdson83W4sk9Vbo5kK36MyTU6XlhB/EH
	 1QrQ+znxBNSBjV2vm1MmnNCPG+BcghtTTLpt3kUnoSb5s5wj85LGnh7pJoNWEWfjNR60G
	 UkWQLHqNHTc2sukr+3sZmp/p4E+ZaINEGy0rNQib8sD/0MYBiXD05f0inUAJ4hnv7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Gc0X9hUTtt0lq0fGWI/DRz7TSgASdMrrKZZT6bczQA=;
	b=BBO8c3JNyOaA/NcMsqhEFywKNN/jA+e4LSTvVTa4OwSZGBQVbwq9lZrxoC/BxlZE6918
	 TrTBIwBjyAExYFc1TTNYF5opm2elBZscMidpxWmGB6zpxrHPjF6Ez/PtlazGVZs0rkT/o
	 E+2qK/EL76TRBgz8lCBiJeDDZOkhFWoG6YO6utXtN7DpBZ9RgtarZg1xKdn4xEggvk5df
	 QUNq2H8ye+tSf97NYgOFYZSe3RE02x60p+85KBhykuJYGmfc37ddJY1jyLOjHRRfMT8J5
	 qTvC7FEhVJcVDrrVr10H11pxDD/AfMlFIf2BxucKg59HvpZtikIMlYGuvmmd2D2rwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMnq99JE;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EEE606A320
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EEE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMnq99JE
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1729690f8f.3
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321567; x=1798926367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Gc0X9hUTtt0lq0fGWI/DRz7TSgASdMrrKZZT6bczQA=;
        b=UMnq99JE1lK45vshHFFTInr6OdH+eeBM8ocBjcYhj8BPiBiKah0d8xoTyTLGxLpdSH
         UcJ+3jzbFIQAzakhx5lLjtG4NlXApC242qKexHIwdDZVO9c2oBbK9YbQouWCpBZS6w/o
         Q7yTNltIRVb2BXQnmt6hx4cHeCu6vSRSbpRMeN2LvSFHvR0JYWegzy3hh42NkEGmzA9R
         chI6Xcee8KAKvg9FiHa+UixV7hReLdu+BT7JO4+MSayBxNuH+wv37Jdq/gmRiTlBUZtr
         cDrzGCSL1pluMkZGc9489u44Pc3Hgm23FPiT2Rr60atlaOFEjbCN7qk6dpeGeYliAW/e
         +vGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321567; x=1798926367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Gc0X9hUTtt0lq0fGWI/DRz7TSgASdMrrKZZT6bczQA=;
        b=CGTnr0eEu5QhSBJrO2DS22tih49egfnVsy/2EPhfZUu77lK5fsrMDqsO15i1I5HMup
         mwn8nd8CRvTJ5kwL+SsvI29S9eYjOYQmJPQhzYCaQMrRwY6rqBpv7SDIxgdCyfpcgdI0
         Dm3J6EizG/+5N/KfyTxKXv6JFxKkRS+LSUx7sVRpjorMYW82m+GOHnma+3lWZjwaHe+0
         GBJbU3v80gKbCXnrKM1VUFVA10zrnOAWGY8Xjg6q7IR7TbjpwVHZNe7FivnoGtYDWKbR
         SEGmwuK8DnBWldZd6gN4/r3uKIHWWhpBj7wgGrdp8nYjQJjAx6/wQZFttv11K+V5+8ju
         J2Wg==
X-Gm-Message-State: AB4q+uE+LjaMF2BwpuaX+7DW6qxzTsqRsfmSXfYsnVlOUsiQW3I2xPBd
	lbz6GpUtr+vmam1TshD4YakoIaJkzGnr2TVQo8OXZnONUFu/8KPRo+g9
X-Gm-Gg: AZFdTZc9GOOoXTn6s5GA++41Sku5qmbfDTNLxtWT6V+lb8ElyQRrCiUddhAe2ggmXSK
	BsZJUZvk7qm94D/8jP3oytNq0jDSITefW0I1TJ7IsfNaH7n5eSnLeXMGhnT/Jjs6VA0cXe9d/fa
	KIvDBQOIunkzJHAWBGKFQmW2vK60gBgjYvHr8mEuTqjhgwcI6P5To7248LpNZP4KgewOaZ3yHAh
	WLvAp4tR2fL7cUE8KksaSGBPMFLaxVtLYh6+H7Nn3HOS5ACd38awaHwQXPvixHEUt4Aa/eg49DZ
	WRxRDPLktljO43N9BR+WQpH8F1AE+lG5JGxoHIc7gACuGJZlG+j9CMT+1ShNVGsZBhYpCWBUkbF
	Q+fbuE0ZSCvf6c88kXqLaijN8PPg8LnIIr30Wyc6NeNP4jQ6zVveU7aKCBtUwBejOfEpp5Htd6k
	TmHosX2MD9+4/0y0AwaCmxoNxWOG65ugnE3Ge3ersAK4cf71aLDI8b1EJ0/X7dsjmmBf/KWK4Rv
	DZc0Mnt+wWMEcaCnBD9EUaz1qRXzXuxbXmUYFrkBEMwIN0caMDVgvx4GVCqeG5pSU9ZOGyOGElL
	x29rlkxQEdY8VjCAikXgpF4tA4FOuoAH8wbj8Tb/nIV191voXGwSTZ8kZC05Rm9vljk/zJYY3LW
	kDu/lcCpl6/SsqeixI+3GbPAp5O9nTnEFGbSRQ+17UG5RDy1l
X-Received: by 2002:adf:f291:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4f00e1e70famr17753213f8f.57.1798321566619;
        Sat, 26 Dec 2026 13:46:06 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm26276833f8f.16.2026.12.26.13.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:06 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 02/13] wifi: rtw88: check legacy firmware size before reading header
Date: Sat, 26 Dec 2026 22:45:53 +0100
Message-ID: <20261226214603.244693-2-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Ensure a truncated legacy firmware image cannot cause out-of-bounds reads
in __update_firmware_info_legacy() before firmware validation rejects it.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index e0aee595e470..49318da67de3 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1805,6 +1805,8 @@ static void __update_firmware_info_legacy(struct rtw_dev *rtwdev,
 				(struct rtw_fw_hdr_legacy *)fw->firmware->data;
 
 	fw->h2c_version = 0;
+	if (fw->firmware->size < sizeof(*legacy))
+		return;
 	fw->version = le16_to_cpu(legacy->version);
 	fw->sub_version = legacy->subversion1;
 	fw->sub_index = legacy->subversion2;
-- 
2.56.1

