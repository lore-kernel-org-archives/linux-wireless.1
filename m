Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953848;
	b=KUgAFR1Vbh9EydQnUROJNgl8B+5VR+xokc4pAGDAgzizEkGg2mAluV4fqs17ABUgJEDE
	 yCV/ZDARjxWKrQ5v8OswRZ7L9iLINinOssYGemx8CsSifp5RhuWc1U+33h3phWTrvyooi
	 UCK2AxCtYbnzEymGrqpDaFdd8tPvQ5nbzPTSeczse9Mr90o7chZDvi247GXplFilr716z
	 RiD42ybAFDpyV7TQZvsI30wkLudtLwqO1mp14uIduufKYhibT7jcNi2gE4UH+6J6r3ki5
	 0JxfpH0rpjmNg5bImetio8/QUXNSW/oApf3H7ODKb0SYi3kId4vdEbNG5dtIbAsjWDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JlOtopgGVaKY8tKnFPL0bX5xuhupv621kFtI6vjvJj4=;
	b=3vBJA8yrrTHatz9fwPKC+iJ9Wz2UhIEQRbTkXfzLUYYXCrTatuzLcrZmR/5M3fsRpKrp
	 CkUqKWuY6ZExyTweun7PyADhKTLnZ5rrW4Eq7HzzavIC1FqlbZiny+n5lq8iZeOPvwB3I
	 /JzwluVaBiXR5S/pqFduUsjnthndzkW1Df6Ip1Tj8YrRE4TdkW2f8JP2V5JWksu071B1c
	 EGJ4F2dQy+LT2sKVVSTj7tCE7aBfcJgBzoln57+WbPEYFmddOZ6z3cM+KtrnFkTVIFwIg
	 5UOgf0A9KP1IVdWkDT/ycwuwcxQ9sIQiT9FIo3ovNmdNdWMPGoagk9Uar257jKdZJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWxzE6Ip;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEBF606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWxzE6Ip
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so899394c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953848; x=1797558648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlOtopgGVaKY8tKnFPL0bX5xuhupv621kFtI6vjvJj4=;
        b=YWxzE6IpDHAX50kbcPOzeETUCu+VSzDbiy4LlAxQXyc5Ycy4PFVIjlWqCPcCChEcwK
         6D4mTRNkmxziCZNTPfgCKRiyp9UL+NDix72UaMjFWb/DzAEZVxS9hd/GcmV8bI5eFipY
         EDrONDqa1Y5aW/AYy/86jXaez9/AIqwWi8FUvm7Z/ZUUAo81FZ7WTgkuLVdBxdYylv+k
         GCkbAM1DuSdSRgGp7SzNfZMZ2gE0ZSsoj8YOkpBGRcFJvygPd40B+A09BFsEh5F12p6w
         DBIRvzAFVKcNnra0xL62aS6uCXm7JKztHUwVASRFZ5irjBGbZuk5JATIII0rD7ZljgSv
         wpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953848; x=1797558648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlOtopgGVaKY8tKnFPL0bX5xuhupv621kFtI6vjvJj4=;
        b=P+hzSqhQZCPuLpozxlEb4/9u4X0t/JhskotH9SI4QlAFXdlvbDbEesKNd+WYBpKnUU
         T5QNywUDG9Mmu5xycXP2RdI0wMn+o8PmYZfsTt6F6T33VA88/ICcoN0lAEYF1GIsB1Xr
         YtydLMt+KX2UTAQQKkGm8yp47Dy7jjtJ5vaYBpiUAmguhm9ham93W2YapEWDfma3RJ9o
         spo6rJ0kDskUz5Zxq2NKhihwRvTgflEDg/7PFZWKPGCto+woxOZECEHon0Lcg7e1TRY5
         3AvVNTXAxGgUPZgqa6sHMkIxfG7pLTiQ8TsaNDwTxuNXXyaprA2vwj2Fwz8pSzvLzDTR
         ivzg==
X-Forwarded-Encrypted: i=1; AL+hErE7g3OjF43zrXBKPL59kqaUnoEbjWNmLNOTJ1fFAYl1NXyQst3krf8sO3zPBMzbCh/Bv9hgtJSOYUqwuZnUNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxOktk0VEZ6CrG6YeMKimyuZxLX/+296ZaXhQQ27EsMLSjzL+s
	FcNhziyY/eYiWuFoSv63alkftUWP3n5l/4lsn3VHiLpNLSJReOWKpjwN
X-Gm-Gg: AZFdTZeMnBT1LbzaODW7kcYRSVPP7Lgjfi4dJfETox51TmyAzhcEc01XL6eljT81uY3
	QdsmYP0f9Ndg+PEK2dBBnDbqWoVM3cdGDUZeoqp7M/8Io/t5Yi1kLzxWQtR5peY4AgvXVCRajR0
	M3RRSxJq3MGUw3TG1Ok8uGY8xYscNTbg9ix9bSiUbhXs/iHrfAEz/hTk+bQ9VIXuAiR8KtaeCwB
	YbJGCYHJtNASydH6CkchRLsRlMyKLeWZ9rqq1UFpjO1GpvFae2SQSwwZ6+KMFCWb//rZOyicHSI
	/7J769Ix/g+VWLs0hGcLGTss0C6kZ83KjP9uWj4P44G7opD1v+NURd4UvjT3uG3jGuBCAbKt+z8
	gNoWNGLx4BpWzXc3UlSSnhdWyEe/A3iBFMhMa5tZ+5AMgH8hHRCFCmUQzmv6xauFcbERiZdRnbr
	rb5N8pW+21DOJ6cavX1XAuZorziD+cCe9RTf5nu6pNqKnI8Js/WAa2ugHCK2y072SJyJU0V1+ec
	hLaYW2gaxiPwmJFkgNYvnLJcrkDwithqyK+fW16TSyyuaSJt3/2rKh++mAjIfmS1tbOvo8Pa7kI
	RrUH2a7A4cyO2mf38DJf1FQmpANyZvBTB9OY
X-Received: by 2002:a05:7300:aca8:b0:387:44ca:2d6 with SMTP id 5a478bee46e88-389e35aa9cfmr1066310eec.8.1796953847449;
        Thu, 10 Dec 2026 17:50:47 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:47 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 0/3] wifi: mt76: mt7996: fix EHT 320 MHz beamforming capabilities
Date: Thu, 10 Dec 2026 17:50:39 -0800
Message-ID: <20261211015042.2960411-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This 3-patch series fixes three EHT 320 MHz BF bugs in mt7996:

1. Share the 160 MHz BF nibble calculation to populate the 160 MHz
   fallback for 320 MHz EHT stations (Jihong Min).
2. Fix 320 MHz sounding-dimension bit packing (shift by 2, not 1).
3. Clamp >80 MHz EHT beamformer ncol to nrow so invalid matrices are
   not requested.

Jihong Min (1):
  wifi: mt76: mt7996: fill 160 MHz BF fallback for EHT 320

Yanghan Ye (2):
  wifi: mt76: mt7996: fix EHT 320 MHz sounding dimension bit packing
  wifi: mt76: mt7996: clamp >80 MHz EHT BF ncol to nrow

 drivers/net/wireless/mediatek/mt76/mt7996/init.c |  4 ++++
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c  | 25 ++++++++++++++++---------
 2 files changed, 20 insertions(+), 9 deletions(-)

-- 
2.43.0

