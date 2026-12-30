Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668029;
	b=2Dqo7yF7+ZKs6cHt8pu6CNV6XBBvMWFGG3MXuEFSp7K1O9D9Ie/nn/z5eK0svGlyM+FF
	 NCkFiBG5YC18EW4BdYzmvehZdoIsxOyUSYl4UgGzOqIyxyAXgtFyPi/mvayYmceTVghk6
	 0yIA1T8xkclCtvkb4tHOPNw8+SiRN7GvPtOKWRrzqymP+z9+cn64kW2O8FnKY5M/7nn7b
	 YzPXiGBjjieqP5p8H9m2XtcN1qtn6QR+RE0Q5zVzbcOzbhJI77kq+CBPuoxAe4k3VG0ek
	 10jUIHLcTzv/TN51k/P+BI2jLS/QuTeTk65EIWxf8oSz7VrW0uccq7x05/YpO6Jqf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nmqG0xwI961SD76QOOuU6PY7rTewfpWo55emmboMl2A=;
	b=dOLsbtYrCb4OPIgDv0AyHS/ftmE4AK9OLyJvTKD2PcwNEF4BHyAJV9sqYnyYzO0a7fer
	 fNDBavd/yZrtm6iiLV6klBhc29OHGWsmM0ME1Ru9/+s0lIcgj3sDjgvdv34rU1ZhMiIiq
	 QHF279TQXNeVfVyHygCKCA67VZx74706O83JTut/7Txdy/bZqWKdhs81+3QQsC2tlabdn
	 1lE0wnt3bptK0t6AfJuHc1RqoQxz9S9RN1CmhswAnTMGe/U8E2X36hmIZKUvIGjcoNb6f
	 XjYzMDk9zPq6F5c8BL9sTAdZLetO6HbKQQOXzdS/Rykcjb8ITHdGlonrdqyB+UJuvdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIYUFF3Y;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9751606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 22:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9751606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIYUFF3Y
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so62050775e9.2
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668027; x=1799272827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nmqG0xwI961SD76QOOuU6PY7rTewfpWo55emmboMl2A=;
        b=aIYUFF3YwnpfxHX4UzkVmDF3GPG99sH0U11ZnwD/Pe672Sqk+kDEJ24mP/EKVbRAB/
         ONDZF1sDwpyQYafm8y9TxvfDTgSOB5CwbjV1HhpRZfLu5HcMN+s6vHuaEnerf4gkwWjE
         uRhuaO07zgqfhsppnd64AtTuEgbSqYdopOIFjRCbPFWzr9SlL4f5PInpr8LSIfjxsFpP
         K885w4mfyzacmz3e/ZOpqBKouc7NMjOsNMJx8nZfQNRLm4xe+mcmvPsipamg8f28VZVJ
         yWmzZz7dFIUueAd1blRZDOiwyX248hJ91isTbJZjPldjfIzPwKKvtGIrVWpKu95mw+QQ
         DaZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668027; x=1799272827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmqG0xwI961SD76QOOuU6PY7rTewfpWo55emmboMl2A=;
        b=TOpLqdzq10kNcy6XreOVCXRz5ww8KPJDoXD+TMEchB+gM2h6q81Kx9BsuXkU7rq4/u
         AhtwaLL/VTSrqvvVTM3DKsh6qTrnTqNlAdu7Y0CKj9wHcrAygdtZ5c3hsPZeoHqeTexZ
         LHYIM6dU292d6s5wMOOtcENZUQeoVGWbWxpPJEcMGyapuh2afiFMY0TRo6poj+ycPvqJ
         KvDbBqGVYb0fUIippAF301ncVARhkSgb8CVDYDlJ6B4OKM4k7QoZBdgGnsb9qqvhgdaG
         jfWDctQHXB4VFTY9B8O5dYQNDwGC0uqP6mrOtlKJAunPZao39iog4OLGZgaS8YZTFofu
         3Z0A==
X-Forwarded-Encrypted: i=1; AL+hErH6RbuDIeToWjW8qenXaeksR47RrLsJr8W36qQ4F51lV/68dUdZxxikPBH6+5rzLuZ/3I44YheeDsC2IeWziQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFN18mhpzPLZMrP3dBPE8MyrrceAEVXXFFTFmoSh89teZbzU2SX
	I64+k0y9BVaQEUb1uMLBfvSgrdrMXQk3fzmWSeaAS78WWCYzSw3AHMre
X-Gm-Gg: AZFdTZecuZPtewGeeLZFtBMjIOvPCwUTci0Ox0iM1souqrGdhwHD6e3vKqt5gNM5VZP
	VOBzZGCupeLWtY1FsFmhEzNOr6AU7bAkzrMWAZmM/cJehAvIHwxwuDu5qDbgiLfSHUqmMzj0+0i
	MTCAU6RXx0HJ2jXSg+sTaRgPK6WCZDinf539/q86Mr0WfLLmO+mVKQSxNDCrDRTuk9/c70nojBF
	hf7XaqBQoSc7xJGEKM0ST3PVcKdeI3Ftz3o1UY7YtT8m5JZUSaCsYPr2oTdXbIxwmt2l6nfp1B2
	R9FQTLbV+EOLtxagRVaeJIDG+xb1OeklUzvB4aIYGrfIZafnzLzkyzIRfx4B2u1ka9pQNsLeS1m
	IlgfWKxJM9ZtG7fK0F3nGJj+sZZa/nC/ZUBgd37I0PtuOeph+e8pcfquyaXtQcWzOh5EI/0dU/e
	ZWw+4R1shlJ8QDFtX81qBbQ7n2QKtC7bMSCk2blvNXPMeY2+/VJNMFtRgf/X8jwmfgx41wkjwHC
	Jc/7O8v3/VBBaSrsXqvoLdlyts6gfESpO3g1cDtxWNTLhdEIQkjTzORewGZ3JX1uFBAsF7h5HgH
	suOfo46bya+zpIm0+djqlon3fjljkfTYPWRlHvTLPvMfqMV11HUNqCMI
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr437167755e9.21.1798668026957;
        Wed, 30 Dec 2026 14:00:26 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm73525805f8f.9.2026.12.30.14.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:00:26 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Brooke Basile <brookebasile@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	"John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next 0/3] wifi: ath9k: hif_usb: TX stops or pauses after a channel change
Date: Wed, 30 Dec 2026 23:00:21 +0100
Message-ID: <20261230220024.3867650-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An ath9k_htc access point under traffic stops sending data for good
after a few channel switches, because hif_usb_stop() frees the TX
buffers of the URBs it cancels. 2/3 fixes that and needs 1/3. 3/3
removes a pause of two to three seconds that follows some of the
channel switches.

1/3 and 2/3 apply to 7.2.y and later; older stable trees need a
backport of 2/3.

Mehmet Fide (3):
  wifi: ath9k: hif_usb: clear HIF_USB_TX_FLUSH when the TX URBs are
    allocated
  wifi: ath9k: hif_usb: keep the TX buffers of cancelled URBs
  wifi: ath9k: hif_usb: do not leave the device with half a TX frame

 drivers/net/wireless/ath/ath9k/hif_usb.c | 60 ++++++++++++++++++++----
 drivers/net/wireless/ath/ath9k/hif_usb.h |  3 ++
 2 files changed, 54 insertions(+), 9 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.56.0

