Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370596;
	b=PFmk1a8Ddx0h5zPVTGsNXgKG/reaPRY9nXhW8QhdJZFIWXbVcui+BMLG2rPO+Mh42SZq
	 xh23iqSGT7FBbc2kI90EK/Xjmfc0uquVn5zy7UjhpcGXLUjhmxYnPzZQUcKRpc0aI5KBS
	 MBUWpljlrUnZAwlykXouZMwyQBL1kn9PGOc4pToBk2u4oL7T7CWX7wHaVvTGCn7cxtxex
	 qSe6LZjK6Q462qzZ8f3S/3yNbFN4cROGXfqmHTzHW6x6XESQFDwT/BJgEnQN204zyFAec
	 wn8Vw0S6JHijbNtZBTB8+0gDX+WynSAjVAYT4vT6Jrg3BKyAQi0Hajd2gruxGAcvqJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R5MnAgKzD8/bKYdYELOZfnbagwNw+qIPbpaf8JdIiKY=;
	b=vrljb6Dcv/XzLTCC7GYA/aZJl/TviIgcMQlSYR1NLqRJAAff78fUez5I2+xvYs9Ac/XC
	 MPt1ybgrRF1/vvqjJ9ZbU2VUhGvU4hnL64l7pLzU5AObZmI4k5RMXexfBij3wTpgxaH8Q
	 iPT0hAZMNwTrvdYK7galt9xOR4SuAiZfwK2jLiBPKaMv8iuEQObdqAYTATH1FslaViAn0
	 2nRL8XRGHRDawLxoQYNP+/uWTbEvowJjvsrghTw3/WPZ0SbR+uEbTzG/0lx6f6amFFO4B
	 d/2zVlBVgpXqKChgJ5eRmGiAaE2Z7CTkVvQmWqrixfwoNGtJV6RhZGrpwYbhQYr2Sgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mgx/Hblo";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C410606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C410606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mgx/Hblo
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce103a1cf0eso500510a12.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 23:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370596; x=1796975396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5MnAgKzD8/bKYdYELOZfnbagwNw+qIPbpaf8JdIiKY=;
        b=Mgx/HbloO1LoxWWkS78+eT/94glj33qKIcgw2VBtGTVpuiwpbT7KfO1nF4fmymPIOf
         Dq/Fxg+9bjAj3XY8xLPZh7VumOgR/nLtDoOeWHzaviBcOxFzUsaAGGdDDcsHauryXhv2
         gUbqET395m9fD4WpkkRILTnUg3R5nHnGmW+1PXqd5mL/0eiWWquwkwiXp29Kk9NnjAKl
         e8+FPPogkOBcfekNKi/9rK4D7/J9H6qlaBhMBlbYbymevd/0arXQb7FfGSVn8tkxxJ6l
         EDFMcPc0Fxnzn6dodO/ETQUBexfxSgLqGYji+xJF+Go5QKMTEzVgZJMSrvsEt7sToFWt
         I6eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370596; x=1796975396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5MnAgKzD8/bKYdYELOZfnbagwNw+qIPbpaf8JdIiKY=;
        b=lQPJuzKDCwgJ1ahyxfUmAwYR0A281vHnidQWLgPGGLktbsar04LiAzUe45MwZivuu3
         7DipsILjoVZD7j7Wo93Z8OEexroXEi5YqJ4ZhpkuiVzw2eMzVhR9cctQRwScdOMtP+JT
         HxXbH4Z6duUNh+FXz6njVKGmchgmGr28r5R/HgVGCUAnnYYEvmhLQkw5YrFkfB6eObn+
         ZZ+TU4rHloYXvQ7JSQS2OlbluBvhcUuqJGz1kkaixPmafCfvcWjey3gsGCNd/IGfK0Ab
         o2TyNOiDS+d+/F+DdVsJPYr5mNHUv9wYCwZFEN3Ec0qAyAi80VftjuCEh6lGJMf1wFSY
         m9JQ==
X-Gm-Message-State: APuU4Z/Rz8iaaoIetL6rckSFDHIFVwMe2SZGZM/6j16S8rUXy0N1eT4k
	hc0eJxwzEbDzHWzTkScqCBxQcwQkMSknY1HuGLPK79AMMVuySJzlTkRqtibCDw==
X-Gm-Gg: AZFdTZcP3ldwUO06TMel0E+zmjM2oLoiFEgs4AC3/usfIKDSHmExa4rCusovAjq/m7c
	LyL6wfCUV51U3NMkC27kzRhk3FddrTw/rOFtX0feu8+ZXPnVzKCwtxWcCTzUH6eRWtT7wAn1Mg4
	axeNJ2M2Gu7BVwPIOWyPPMIwFG0TyCblWgUPmph1nvU34DJK2Z8hXUPJnmTe4UX5coLFVyNv+S3
	wcgb4CWl796R5urHwaogA95RUSUUBCK91QYKGVd9ZZ1gcKFspcLgl9g+umsMDQJu9EwqXl8vGkR
	RiASiBMfwDWy1n4uUCPNwhMn/AIAub4v0tLpyQNtQ/o633tGLEP88/Xlah/QFYzvvUO9tfDcAbP
	o84bPdpsrL+BYehOiZ2zwkLtI+qPyipkKwbTIxJl6XhaUVrAZUrFaiq9BADmQtT9toAitFDq6aE
	c+GfdDepr9lhcAi/cjOPlQHrzbZgCMiuRnUew9waUYsRJt+i55mdUvh3xna9p9SgwxYlJIiNQpO
	VyueW5i2PFHRkEO0sGWBbTu2jx/4wLDRiuVFKawJgVEHfLwFKGxhZAyUTCwokB2ErZ425SaldcZ
	qhuBapqRxF7Jm219xvZL7PoAYoe6+6v4hNKFWCjpVakFA0sUoSYT0Q==
X-Received: by 2002:a17:90b:37cb:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b5e065321fmr959672a91.28.1796370595569;
        Thu, 03 Dec 2026 23:49:55 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412ccsm6994345ad.49.2026.12.03.23.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:49:55 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 4/4] wifi: rtw89: phy: check cur_idx of TAS power report
Date: Fri,  4 Dec 2026 15:49:44 +0800
Message-Id: <20261204074944.2942452-5-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
References: <20261204074944.2942452-1-maoyixie.tju@gmail.com>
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

rtw89_phy_c2h_rfk_tas_pwr() averages txpwr_history[i] for i below
cur_idx. cur_idx comes from the firmware report, and nothing checks it
against the 20 entries of txpwr_history[]. A larger value makes the
loop read past the report.

Ignore the report when cur_idx exceeds the size of txpwr_history[].

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---
I used an LLM to help write the harness and this patch.

v3: No change.
v2: Add Acked-by.

 drivers/net/wireless/realtek/rtw89/phy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wireless/realtek/rtw89/phy.c
index d1682bb9fcc8..9d13d3177e40 100644
--- a/drivers/net/wireless/realtek/rtw89/phy.c
+++ b/drivers/net/wireless/realtek/rtw89/phy.c
@@ -3541,6 +3541,9 @@ void rtw89_phy_c2h_rfk_tas_pwr(struct rtw89_dev *rtwdev,
 		return;
 
 	cur_idx = le32_to_cpu(content->cur_idx);
+	if (cur_idx > ARRAY_SIZE(content->txpwr_history))
+		return;
+
 	for (i = 0; i < cur_idx; i++) {
 		txpwr = le16_to_cpu(content->txpwr_history[i]);
 		linear += rtw89_db_quarter_to_linear(txpwr);
-- 
2.34.1

