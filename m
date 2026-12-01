Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167259;
	b=FokQXJ+TPBK9J57Is84iSgCe3VkApdaZGfrkEYPFfB9u9Rf3BbfTMm1w5zPSv+n+HTw+
	 GaHWIP//De2RwkKvFwVnPzrWQBk2ZVGUV7H2GGQYenTHzZdJPmCdP6ODVrCeWcy6mi+9E
	 HNwT5xeu4U9s9O71NxoXb70COjnm3hYRszp+PT2pb+CgggKiEmQdnMZz1dWq6MK+5zJI3
	 aaYj1VNuE7M6Ps/l4vb8DzvRR3JWBGGhbdvDKzAWhQzMjxtrOvL6gQ+zMI9tKysBfTqnS
	 diUEhpfVYTwKz/dQFjINqhSOIReA3ZFRF5biw/urEn9T1te+kEGCIrfwlWQf1vibs1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1XdumMp4djUPvrZxe+dA9LU49fKb9fYYbIqY7wCB5WE=;
	b=YAc2EUKeASATmI+xS8y4LLmmWz1dtYoaAGCGXMTqpRWl6M3T4vSwd1vavjBsH7qcOQ0j
	 quzNKqdcfyihJul1OgstTe8kT/7aJF9AfWlF2hUaIF5teyg/xsOqoEIeFjYApHCM0gS0y
	 pBGiGScVU99Waq2SgXjXuT/OYHyK8hY/3gxm6YQhDLCtiNwUwlqP5/z6BJJxfdXCeulS0
	 x1AxFl3sbOPUfXgqqP9/8hBTlk4s0QuDuGEWv/T14bwALTBmRvZUqY/5tRuxFOPiG58v5
	 fSjAiJcbm4I/5wqzdAHiGWDhlCxE+1eXgA7Ybi3es8zWQXwErJj7FVKl3VKYSTNp1LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7Cl4Lcy;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D84F606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 23:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D84F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7Cl4Lcy
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so92920745e9.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 15:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167258; x=1796772058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1XdumMp4djUPvrZxe+dA9LU49fKb9fYYbIqY7wCB5WE=;
        b=q7Cl4LcynPy6zIaGAQQqZpWxh9UOqseEB0lpVZ55URRRC9x+crsMvCDVhLeT0/hItB
         IgWE/cTfZ4iVQ0o20mrOKSo4rwt/soAbUuEMW9n8IJDuQMm4yRgb5k3Dk0op7bqbX1cd
         A1VfztSyIrSjeHgBMHfWhLB7XYhM5uKT4iFPY+zaq0HBnngQiauJxohSbRRuU672EMTR
         v1G2a/15nLfOchlDe1LbKCL/XIxIJxlrruGzvNDg/EOJGB9F96kLtvT4j4/cGV7CD1Wi
         SJZSx/1OY/Raj5dN+e2U/jIfo8fMuMqLRhC4c4vWU6IEAYmpqRt8cNluY/mnq8uHE1Uv
         +RSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167258; x=1796772058;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1XdumMp4djUPvrZxe+dA9LU49fKb9fYYbIqY7wCB5WE=;
        b=U9tzooEmK9NoFULebWqcWTtzdKV+B4OjTBf+uhPJSnNyUt/AYsFhjH1mV8OqhtLVFN
         t72q7G8DBB48deZAMLU9zPkJelLuZKRyYrXiNsMXIJqEP46hEejNjdo56xP5LEZqhzsx
         GYakLsbUw+D80wNWiiGii4HJ9JvoWJsRG0f6jwybkt8Y9KTmO8fEKRA/bu9Z+ssuJ3II
         XJjjrryfopkEw0ku2RKwr1ajVEKeNiPYz6jw3cVlWZP4zXpvlg8sf0hQKLSVibgBXYj7
         QVvyyNLrCeYKXy1jlea36DG3fvj+FFkRK/bGe3QElA2uE4v4+AnMkQ9IluQFDBnjqHVP
         gXnA==
X-Forwarded-Encrypted: i=1; AL+hErGbyFz2z89m0Z2nrWcHzXpI1vSyGAS5TfUpWp8ufsRoRu80aYSkxLxMKYuNNMMtwU85kMv93sN4SAq5rx7bMA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8JgRSUS+7Ekar5Y9Oek1o5zx0/yiPaVlMhU1Uvswmgy2pLUqN3
	NaH7AqAL2Pnn1NNsUVgyiUqyTDrM0QxBZ2E1TxwmA+eZv3rMlqpX1YCP
X-Gm-Gg: AZFdTZdZ8GHu18fmZi+H2sWy6V/MMnL9xVJaBvYnQrmK/LYqhcaUVcaOIWiwSbRaiK5
	Xu2NueUrBSPZW7sDnUQEPGt0hcWmE1tp5lgdAMSlyncEUyadqfzp54ooQeq4ac39WAkUAovcpnM
	2PelN/Po+nGpWjjxVlTw2Djb6aFmFwkSbapqGt8UnCPbNNNAp9hANfgnNcI39ovXxuGAg3t7IiF
	8Y/atxDmPYXx558XH3wrUR0Q6kJy66rckp6B4W/R5gPqP/WZjSW4cWvmFzoan6MaJhM8OvEuoRy
	LRF59pBLM/J8bR304a+/+QCnD9RDV1c/DPtxnCi4dxrT/lcZ/o93D/aQxzKQdjjrioeuM3fYB2B
	iHD5oYJA3IyG3CwcSkMMysZFeipTIbA66Qt0ktmu+MjbF5CQddmdc5JDtARm8TXPAniSecJh/hi
	OQ0AQsZ3wgAa/xh2sKQnoIfn5ZothqmsSDBHG/jmSo+uwmpx49KW9K02+I9706Fdpjjwzz9T4fX
	sFQykRNj12jsyOUQQYPgkDyBkyScITCJ2IXVVtOl8TM+JK8HXFvNnjDfZd0oWz+knjayu4CafyI
	fF7iuNH1liycHNBYX/k9YAas5t1fKNeoCUit7lcO1wu1QeSxifBb75NYhqxK3IKxWceEzR9Ops1
	YLXeWNzQ8J4F+V/7bRKc9
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr784522715e9.6.1796167257586;
        Tue, 01 Dec 2026 15:20:57 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1171897045e9.10.2026.12.01.15.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:20:57 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next v2 0/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Wed,  2 Dec 2026 02:20:51 +0300
Message-ID: <20261201232054.412368-1-vlwwwwww@gmail.com>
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

This series enables IEEE 802.11w Management Frame Protection (MFP) on
wcn36xx, allowing stations to connect to WPA3-SAE, OWE, and
WPA2-PSK-SHA256 (MFPR) networks.

Protected management frames (unicast CCMP and broadcast BIP) are
handled in software by mac80211 while data frames remain hardware-
offloaded on the WCNSS DPU, matching the approach used by ath9k,
ath5k, carl9170, and rtl8xxxu.

Patch 1 fixes wcn36xx_rx_skb() so RX_FLAG_DECRYPTED/IV_STRIPPED/
MMIC_STRIPPED are only set on hardware-decrypted data frames rather
than unconditionally on management and unencrypted EAPOL frames.

Patch 2 tracks vif_priv->rekey_data.valid properly across disconnect
and suspend/resume, and avoids enabling firmware WoWLAN GTK offload
when MFP is active (where IGTK is managed in software by mac80211).

Patch 3 advertises IEEE80211_HW_MFP_CAPABLE and the BIP cipher suites,
returns -EOPNOTSUPP cleanly for BIP keys, and sets
IEEE80211_KEY_FLAG_SW_MGMT_TX on CCMP keys.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, WCN3620, firmware
CNSS-PR-2-0-1-c8-00048) with Open, OWE, WPA2-PSK-TKIP, WPA2-PSK-CCMP,
WPA2-PSK-SHA256+MFPR, WPA2/WPA3-Transition (both PSK and SAE), and
WPA3-SAE/SAE-EXT-KEY networks, including encrypted TX/RX Deauth,
encrypted AddBA Action frames, and broadcast BIP Deauth.

Changes in v2:
- Patch 1: add Fixes and Cc: stable tags (suggested by Loic Poulain).
- Patch 3: collect Reviewed-by from Loic Poulain.
- Rebase onto latest ath-next.

v1: https://lore.kernel.org/linux-wireless/20261128233157.966718-1-vlwwwwww@gmail.com/

Vladimir Bely (3):
  wifi: wcn36xx: set RX decryption flags only on encrypted data frames
  wifi: wcn36xx: track WoWLAN GTK offload validity and skip with MFP
  wifi: wcn36xx: enable MFP (802.11w) support

 drivers/net/wireless/ath/wcn36xx/main.c | 49 ++++++++++++++++++++++---
 drivers/net/wireless/ath/wcn36xx/txrx.c |  8 ++--
 2 files changed, 49 insertions(+), 8 deletions(-)


base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.43.0

