Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954074;
	b=3F4a8v3oySPUO6p6M2mxQtzuOz+fUsx9jNtPiYZh2ePaZX6r65XM7ldFfkI4SiMeFnbx
	 NxneEUumV6zbJk3oDoufKsbcTXb3JWO/AfcXjz6NgDa3aBm2GjNZ3zT9Kc3dPiXZE4rgk
	 5kEUr9b8tr7GIy7oPXrKlH38Ln79I7c9/yrXbypt6PcCM3GptRuE21ruXPxVw5SNLzdDU
	 mNaTy+n4FCKjVsoRQ2YiLhRJUxfFe+R/WqCx22p+jMB3adglooVxJKAYd0pP9CBPQ/1RM
	 +kX3Qe/7uLzOY+vUU+tv4S8nuX+zN4YUo0UbtbJVJqtDUPASEOat3a/Z3yhw37IluAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ynzLK/9t9MN8W/C4cBwvXdoqxLAKtyqwxsz+lEOF52A=;
	b=U9F6nmbnAuvJFd0pBrK1ZAcg3LOknlVgbjL5HiuO9ylcuFFTp7cMH9Jb4rTWTyg7Rusq
	 7H+7mcvJE6pMeMEpIFdr16HJi3pApMEft25EkW16GLdlFP+TPhmasToNuS1fQmbHincBL
	 DelIZ+0LC8nRcnJ6wjZe40mmcXNN5PKK/do5oUhTV0QGlbpFCQo5Osyj3Ch5D3zSL3Cxp
	 D4BnSx3BxAab0VXRVF52oB2LrQry+daGydaAvYD1+wIsEypUMa5IYIAaeUcLDCDKi8wrW
	 iFuXg8gaepZAWng74n3HADgp5XaaNN/DAU0t5KN4IYz5qY6DZrRWKa/6RivEssFbWmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZgkfSY+;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D483A606A690
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D483A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZgkfSY+
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso72921265e9.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 04:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795954067; x=1796558867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ynzLK/9t9MN8W/C4cBwvXdoqxLAKtyqwxsz+lEOF52A=;
        b=uZgkfSY+eRpDDtRxll935MsQnmohNwdAyzO/6CIJ9NsSFddp4PeX18g8x5nYsOGHCP
         B+w2qv6tHDVMfuc2FrWyybS1hIAYwiKUZGohgSiqK/Vbo0zLIULqN4D6vsQl7boJFihz
         1A21+IB857DD2vgAq6tmrfjUspq9jVsRUI7RCThfHacz5QFxGGQFa16rI61LqAfqlhct
         ozeYf9Wwq1Jn6LJfboF23/Aq6YUOambqxvrCpqGURfkoKWrWPcfMYX5hUBmCb2FSMtZC
         qIKMPgyI2osFGfS3vGCZguAzJo5aBDqeYBTIA2LiBmWQWZhw0HR0O+fkLyPqn8C0txX3
         1tNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954067; x=1796558867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ynzLK/9t9MN8W/C4cBwvXdoqxLAKtyqwxsz+lEOF52A=;
        b=clGhh0mX64weyFXAJpjRZee9u3kqDzviiiRTuUL79n7xMVG6LFlNfDEoijEB+avSHF
         VBYdPIQWLav7JOVa83XKiUmRIw5gHOGzxdubIJB3zDy0HpA92RMHWi0yrID/zXwwuAl8
         BoHr9u0MKxyz4c9IcHpzxmuHo41vgwsFzMPjfsC3iwJNQBU9XVQ0eWnO2GU9nnAgi10g
         56qsmrokUyYHxTjXns8xPeyeLlOfysN08+nULRtGnGD56Ho2m/EsUhtqrG8JDkmJ3so5
         nE5tEzl/4qFWPC2llvl5yDt0fg8dt2CeMWLGBvwkAUmHpnJI4TAKXgdhiefj72fB2D9Q
         l6Nw==
X-Forwarded-Encrypted: i=1; AL+hErGKPA46Ds8Wwi36dRavVH92fxgKsdc5mWuZOU81gEQ8/dSAKTt235DAXVnJRPJeRL2zRUKAXpYVzfTWiaxDHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8EuuXv2Zq3Phz++vHFF+TZCgCBtRdt5mmCtx/Nb2P9izPzlmMd
	8EW/EMlZ2hamZ4OtFJrsYt+oPnEm6EC9bmfpJxxhj3q/U1mSQ4XNhOw+DZHmkQ==
X-Gm-Gg: AZFdTZcNgcLT/sFIg/kdQuWLI3ENS4QPlPVjnj9vUFKNWfddP4BZmRwAUPvmwP3GErX
	QrRlQoLpk3a6AkqHBea7cPIpkYC0D1YqkekV6TWx97554+TRxJC8vQnRyIxuGRBYQv7oTi0Ps6h
	akf4BHM7mkdgQGHg/PvSiiWuoXew7pDXscKKY9C6x0pXHwhoOzC/bJrSVHteOuzCd1v0IGB+sut
	Oxu/YdbcsmbnMHCnmjO5Q03RQhgOxKYQsFi3Wy3X4RtkvEFYpn2OLFxz6ES9GEGywMTfnC3pNJQ
	CkFiGyJ71lpU1T0gvSdSJLjsIHdelQTXTKQ+xk3QWwksxqorD0RqapVPu/jiKKrCrtEO3I9fx0f
	35ivg0kGDezLjw9lqBDMg/etstEWOGdXMd/3LT5pJi4SrL6y1g89mIgyFqhU9tEe3S/PZ7rDJlh
	pKbCJcd/P2mgMsrmMd2ptjRPqeggIdX1VVY7TtfiWUIQPoOJNW6dDIJs3p7a+F5H0ykkksTQAqX
	Bt7FAbLyswQiPHmpPbwtAM0WQHD9KSZLn4QA1ytqqDWxLTdfa0xP1BVHZflT0Wi+vU2a6wVscrp
	v3RWTyltjGW1BpnaKUq6bEDV7J2tk+5nDks/YVWHQ9D3kLReZg1Spvd3pm9FTXCPWZPF0bCgvrb
	im6yy92v0hcvNtoIYL6bvVj7opUeYCIL9JJEury0QaBp7PcdXQ31X3YGuWLU1LtHRaNEglhMST/
	ZA82X8g8+PMWLwYdzx5OJrkoppGUAaojZmMXK5yFFE0nHLI8JHziYo
X-Received: by 2002:a05:600c:154e:b0:4a3:59ee:86b with SMTP id 5b1f17b1804b1-4bb887c3b63mr630177135e9.4.1795954067019;
        Sun, 29 Nov 2026 04:07:47 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm501661185e9.3.2026.11.29.04.07.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 04:07:46 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next 1/2] wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
Date: Sun, 29 Nov 2026 13:07:43 +0100
Message-ID: <20261129120744.88178-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
References: <20261129120744.88178-1-pepe.schlehofer@gmail.com>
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

hostapd by default requires the Rx and Tx antenna pattern consistency
bits in the HE 6 GHz capabilities and refuses to start an AP on 6 GHz
without them. rtw89 does not set them.

The bits tell a peer that the antenna pattern does not change during the
association. Set them for station and AP, as mt7915 and mt7996 do on
6 GHz, but not when antenna diversity or Tx path diversity can switch
antennas at runtime.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 3a80ac8dbbd..d240d0182fa 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -6342,6 +6342,9 @@ static void rtw89_init_he_cap(struct rtw89_dev *rtwdev,
 					IEEE80211_HE_6GHZ_CAP_MAX_AMPDU_LEN_EXP) |
 		       le16_encode_bits(chip->max_vht_mpdu_cap,
 					IEEE80211_HE_6GHZ_CAP_MAX_MPDU_LEN);
+		if (!hal->ant_diversity && !hal->tx_path_diversity)
+			capa |= cpu_to_le16(IEEE80211_HE_6GHZ_CAP_RX_ANTPAT_CONS |
+					    IEEE80211_HE_6GHZ_CAP_TX_ANTPAT_CONS);
 		iftype_data->he_6ghz_capa.capa = capa;
 	}
 }
-- 
2.54.0 (Apple Git-157)

