Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321562;
	b=h9CghdjoTLV37ByA0aF1WANCe522dH3zonj8ShqhW2IQ1pJQR47jkvbdIUvlmdwQ1YPd
	 ite9zWWk877UEizbOkUFrRugvNuhGTQEBQ6xLk108wU11l4xFe9EZGlgJOE5TYTy/jkRC
	 PgthEYwzQFrFnS50kAMq6U5zo7nTgPMUWoo5SnINnxjZ7EX+/SqVQENOWf4ix98lZRwJo
	 B42hF+4k7x/cMv+XnWx0AZ7baRRoKOziYPtZQW4IDHA5g7HgAZ1uaSZi9wdlyoiTYHcKr
	 EupWYUfABSVJOQJ92FsDLVnLjFy1QUg8gF2LLdKOhufV5QM2KxuHHjtEEjwxXY/2Atg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EZyHz1L2FFGfsjJs5Jn96WvoGgvZFEct6l6YmzMMSe8=;
	b=v4AwYWrZsZCmHdSv7GWM/wD2JEiiNsgSoGN7oN8bTwDk1DJ9hPL1l7pj8qHlbbHsxEcD
	 5cetS9p+H9qRjPAr9msVB/vqIFtP3ranmnYdfXsh1vFcyQlOeokLtxfD/2b7Z35hCZb0j
	 /LQ2+bY1Hi2chuiAKz01ryzZn+1ebSrjC/IEUikPKGmzqC08l+wbBDIkH13Wx/VkayuaP
	 7OU4+JlvuQmhKQBGMrgeu3JYEWEuyO/n5b+Hlu9Dswfm8vcbT1u4QeqAQKv7Bshl4NV++
	 fxxLEOWacltxxGy5DZJ6q1COUz6RHO5mwnrGCHJxlSgRvsZ92bGGH64577oMxSWZidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkSLKyiY;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BC9606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 21:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkSLKyiY
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55995a9ca3so468363066b.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 13:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321560; x=1798926360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZyHz1L2FFGfsjJs5Jn96WvoGgvZFEct6l6YmzMMSe8=;
        b=vkSLKyiYTv65abvo4McMICbr7a7yXmsfe4wqX+kz2Eww+SzpAJHrSYgSQnVtYs9zVX
         uoIAdZYmLeU8eBHV4H/HlAjs+Oy4i9vDmeiEf9Eb82TPfQYEJze4IAC020DQb9132rGu
         x6TpDOPPI/iqH09QpNyQHMO5vGtNXDNhNiZ2+K5MH1gqj8i+XqPSrzjlSLYSr1FAXXtD
         LEkF94Irm6otHkFT3wlBgzNh1GvO+tFk2/qfcqrviP+xBmnurlGnzHFGnhhULI/UzPBy
         Qbp1Tsmxjl6is4bvAdx+jGc++Eg1kqGi9A1FTm2FLKnpxJbbTGbWvDw/CQzGGXADRuf9
         hayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321560; x=1798926360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZyHz1L2FFGfsjJs5Jn96WvoGgvZFEct6l6YmzMMSe8=;
        b=uyqwmNsQso/ojaITwcFwxis+GTIaguScmJlr68cjS0PU/5Wod82kliYWc2M78xtowO
         caCS+aAVXQ0kdVxMvtIZjYlREFbyOMcqsic+dSjJae7V5x9cyvIMYrNSO2G5t0EKREvE
         9806pH+/uGJov+NnOOuWHKyxCPuFpCHWx8VnNpLaABeXe4S5azr/X54hPTa3Ku/zSWyI
         MytXMI6UM1Z0DkPQSQviUT5/IRRdvKMKQxiog0NPeXFEmp8P1KSWwtcXGcgsslAWaoar
         dKs+e1MbrSdEzNC0VPtkIf+YvYDgCcuonz9ijjWB2lmsl9nDPgSY7F20sm8ijfgT/2Q5
         XjQw==
X-Forwarded-Encrypted: i=1; AL+hErHaLSjxcjejp1JRUPmKAM9rZWGne1CjGa+xkwsAK+4hzx6AsjRttVMEbOGmcD3vZnDZp+4a8lk6TuHfZIkAAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFulKXfKAV1JmsT2SBYoN3V48ZflhDUCN8aS4EVFD5NiaHbG95q
	DalYczPiys6zemflLIVibNyQAqkTTFENQYtfXP5VmrbqWFoVm1kHpwIe
X-Gm-Gg: AZFdTZcICds6S+nX4VCGzbk3pyncpmlJIT91aTF8IqkzPmEdJGRAa2iGnELpwh6aj2g
	f78bxIQ+HF8sZPkrAOghSqK5zxZ6uFVQHArA0xO0kWz1Np+fs23F7D1wIvgnc7dVA8L8Ke2PE+q
	Q+T55stqqSPy13V6uAZt/0wB3kVSHmY3xo/W77An2rdJXvsQirXP4KaWBsgk5qWMYzD9IWj07Ug
	fNT532B2Gk7za7FRLe3RjyZo9LBkTriCgP+IPZKVT8ztWt+/JwRcTARE4BnvNPQuPrxlzzqiXP5
	dFFPqAJIL9NWoISAD1KXK/grYR5SqxhklCTDLgVVSaa6F8RbJEG2grtDtdETn8rQ9cH+K+DLxMN
	K+o0YZBMF0JY9v0Zmg+AeLGrk8KTkOXsKAvkMeZ2XzGJ2H68y5zdjz0fukrk8THJc4wsUsHvILw
	oJvYYeYdIOQN5QMzT0I3WVJeYa+Vlc31h1WDIgSZx4zaVJEJTUkaOGAMwhGGD9gY+UgaNRw/Pw9
	BLToYOgzQDSmSu4GN9CDnZuZMcHHVfDlx1OvSPfMBKFuSDT/DvZu8MQdTstRLt3KJz8jy8iEfk1
	g4odmcDmaY7+cELF2vnHbrhA381w3vU9aDpkQLuFvRKMb+zl+FQInsJadKLjAvmDXizVw1p92sy
	DYRIJqG/3Dhwhq6GaVsriTKY+8v8=
X-Received: by 2002:a17:907:d402:b0:c58:f229:450e with SMTP id a640c23a62f3a-c59ea957352mr925791066b.46.1798321560089;
        Sat, 26 Dec 2026 13:46:00 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm630898066b.35.2026.12.26.13.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:45:58 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: ulfh@kernel.org,
	pkshih@realtek.com
Cc: linux-mmc@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 04/13] mmc: sdio_ids: add SmartChip S9082C SDIO vendor and device IDs
Date: Sat, 26 Dec 2026 22:45:57 +0100
Message-ID: <20261226214557.244672-1-alx.linux.dev@gmail.com>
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

Add SDIO_VENDOR_ID_SMARTCHIP (0x02e7) and SDIO_DEVICE_ID_SMARTCHIP_S9082C
(0x9082) for the SmartChip S9082C SDIO Wi-Fi chipset, used by the
rtw88_8189es driver.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
Acked-by: Ulf Hansson <ulfh@kernel.org>
---
 include/linux/mmc/sdio_ids.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d8002..3a824dc934a2 100644
--- a/include/linux/mmc/sdio_ids.h
+++ b/include/linux/mmc/sdio_ids.h
@@ -154,6 +154,9 @@
 #define SDIO_DEVICE_ID_RSI_9113			0x9330
 #define SDIO_DEVICE_ID_RSI_9116			0x9116
 
+#define SDIO_VENDOR_ID_SMARTCHIP		0x02e7
+#define SDIO_DEVICE_ID_SMARTCHIP_S9082C		0x9082
+
 #define SDIO_VENDOR_ID_TI_WL1251		0x104c
 #define SDIO_DEVICE_ID_TI_WL1251		0x9066
 
-- 
2.56.1

