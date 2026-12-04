Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398286;
	b=N1aKP/ZY/2eD4kJWs/x6x2SE8SHHKxtLKrXOdmFA93zndPVuLK3Q8onNTSMsuzviD2We
	 TmVJC7bW0IBwXDH3GrGPyAtkCrC1AieFOeGYWAU+oj60Ak6EqNtLKidR/xr+0ba128tOK
	 orJQn8qF49j0G84u513evZAsh70DgTYdtjZ5NbO6JCMTiBN98d2SX2tbXvc0YIQA5b8xh
	 Zk/cDc8BVm7JYIvcXCKGtUiP/4CobGgMHZHVgnUW2CHdb/r71XEuIIR+Lw55aeMUq3oV4
	 FX1zdUu0+Bq6LVzmGwmVNHC1JGCsaYdn6JbkCv3RR4w96q1KNBEXRN3B5Nu93mmoVdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mdLj6BsE+aYatM8+6OtAi35bRBxIIszD3UlIQIDOGtY=;
	b=OVQk32b8FTzETEjJo9OgVEetMDt5JXHgK2P6IekNb6QxefuIcu2A1KEPPqphfSkcWnkz
	 83kYJ9vPmeEEMhxuniSaJxDD1MpZxcpnxpDKGJsu0HHZAh8hru4mTvLjx7Bo8xMx0psh4
	 wCTXzNQtH1g8GXD6aJBZ4IDHfnq5bEwGwb8je7VmSIojlF9PaSSlvzKO029agt9EKYXFF
	 3rcIiwNGICXPLxAfA+JD/J3EflESP5V2JFWto3kok5rHAG7XxXwrs2qjEMWhIvGwfruPB
	 Srl0RGuwntVct1zuoDY2quS0WgNSHhyOG+gUXNCzgYIrf0YzWDRQRiNwBBOfSrcwnOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHpLmZnO;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1D1606A337
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 15:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1D1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dHpLmZnO
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so942299f8f.2
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 07:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398283; x=1797003083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdLj6BsE+aYatM8+6OtAi35bRBxIIszD3UlIQIDOGtY=;
        b=dHpLmZnOIfD3RlPrzAmDv1bi94PP3ggURAG1lsTfnrtmVNPCLkd0BDCvwUfZBkr0tj
         j+lTdGdNXoIMbsoezsajvqgFv/RV5iIslMUXXnms/ZflTso7DQYbv1uRv3eN0eeENqFB
         SsDBVKSyicVkjSrqs4e6iBrUlsCPz122oZ9uhUOzqYPcLW9fPP45Ih0fOUaxTUSrr9ty
         8pq+4raiGYL16tnjnEFPZG5814zSU7MMWnEugeQp/r59cJSfhpIparim+ULd5sYr8NpO
         hlRoSaHpZHxumppoa+Sq39Td1TKw7wuh5+Lzqx1VX1Bcvf6j58bUaT2CUr5duzTApGWl
         rsLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398283; x=1797003083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdLj6BsE+aYatM8+6OtAi35bRBxIIszD3UlIQIDOGtY=;
        b=ebKqYEsaUoIHz2a/bIyAaxXpIiGWwREA2eaCwv8+3IGqy2gau1gZN7dpXSEwFgmVsm
         mPEnV+u5R2RyyqJXiXipCk0LF3BPy1r3MY/cnVjYlhLnF3KnAZ1burqwS3bbE903JPel
         iAbr21VoD9BJBUL8Xn3UFkjdG/EHfAYhoJTVDv6zjxg9cEMLFk0kp/IbVhPKEQdASi2g
         gYN6jdw5ZrVbJbitFR7kNdZUS7J+ojFMhe+srFOkOaIWWRkEM4rTH19KuAOOvrD5nuEu
         gECeJ+w85wrl5nEjtDs2yB2s9xiYX9K5flYba4BgTGE6ZB8K22TQULAoAfNr6X85ntlI
         wwUQ==
X-Forwarded-Encrypted: i=1; AL+hErEBPV9d5myCKIZCG6qn5zdgwC6+gtuKnoRGCirAB2yv2LWogtVcac1ay3qX2OsEn7mke3s9x6K7UWZRN8YAug==@vger.kernel.org
X-Gm-Message-State: AB4q+uHG8H4hasUqnlJqXrzTBeM6wvXB8t8+Z3qzF6nm11nmgG9xYSA0
	NB30VZotOKWC6de7y9jM3RfevVxpE/G5bIg09m8OC47OkVTS9Ccl/j3H
X-Gm-Gg: AZFdTZe5Z01DV86hn7q8m55NwDJNv8NseysKKQtkCjhJ74FqDwLBea/c9KPzBIWqJ+c
	/IYGRPJEN14lBnbMjAL2W669evzfvB+VqFoxOHJ4a4FgD6NaCVdvUYo1kLR9QoGN9pAWAERs7yl
	iCdI72cFwHbgFxXPCCQwe5AH8/5SMzLNlb4dn0vlgpstZSQIxaA16Enj68qLMd8SyTAeg0beT5h
	LSOuSTIkEbM2nh8Z5+9NbwK22yYCqvu8PLzAold27r+hDoF11zILURkmBIPOeHMnNS3cOUvXSWq
	EtVciVNt3GweY2I9SomS6f8JOLJA0TFLuLlOL86tZCXyKlxwX8g3DQ6mcxvDb4T1NBstqHRntMN
	YnLQNAlSYnIWkU2gA/60KrmGKZwZZYf7UehqkPOXUV2fehcGdPyUhrW+duDIpJ8SxqNyG9jC0Yn
	3maBqkRBVqcfKyHvepHHO4rp3RB/dfb2YhMkhGB+4dBEvLmmba+sn6T2ZjZN/lmoNTeugm56sJK
	z5QkHUkD5thGywEPxA+Uq9q4QSvIQTk9uTpNf6Sk7aSsqMM4QS3n7rWjNX3EBaO/ViqhV9a+9tJ
	2ILjAwi22B20MD83FwTtiKV5fXduQYv9Wpr6NQ90I2Ka/H8ZHmbHokJcWfl1imDiyg0Q/Kneetp
	S1FppWZ3adMUmI711HakYWs+GMKfXUb/RUweZcZNAt1QaBV2KTnJS4mCQfQtibhT8adAftxNogu
	z4/d+hJngmTBaF0+hCmImuvtj5ioqkSS9WPC9LA3G3x2BdpgAHF3o=
X-Received: by 2002:adf:e194:0:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4d1e263e9d1mr4689990f8f.7.1796398283198;
        Fri, 04 Dec 2026 07:31:23 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-5dff-fe31-007f-f85b.ipv6.o2.cz. [2a00:1028:8388:a84e:5dff:fe31:7f:f85b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm5839634f8f.23.2026.12.04.07.31.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:31:22 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 1/3] wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
Date: Fri,  4 Dec 2026 16:31:19 +0100
Message-ID: <20261204153121.55841-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204153121.55841-1-pepe.schlehofer@gmail.com>
References: <20261204153121.55841-1-pepe.schlehofer@gmail.com>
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
index b4d72403e0b..2ea4dec5e9e 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -6345,6 +6345,9 @@ static void rtw89_init_he_cap(struct rtw89_dev *rtwdev,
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

