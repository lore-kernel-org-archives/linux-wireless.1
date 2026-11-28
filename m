Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908723;
	b=PbPk3XbL1VGIgGhM3kx7UtQ7eIjfbb3DFjc2GIS86KAyc6CRkY7TH7u13IYLB55cDUxk
	 VVVDzLyZUoZbJDOHhmbRiJENdWj8dEfPDAq02ejMQxdr6MJfM8bNsl6msSBfPojd9ATG3
	 pvEu12bwiGNy4hus+hOGV2bZXNQihYCDV/pMMzbYJIaTkSisYhHA65koN7CB8+/6uyykO
	 4aPoRFSmGXYySBFGOJekI/VkgstoJI/k/kJ5Lgod8G5w1NPfPA/KqWdR0aXCoOlQpoxDu
	 OPIk+OnNi+RTyCJ0Z5JH2PtAf0fWmNT7ZnCMl59pcy5JyO6gWUTw8pmsM/U2DByZTRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1942DLziFUPGtPaD3Gzuh6zanRFgCEjE6GBv/0rAIxA=;
	b=fxRTw/q12IrjUnSfFa9s5wXt1/s+Vxpsui6RQ2HSE2uhcQIthmJ7yQml0hGJVSM/BBti
	 5UXoy4XF0F92B8BshsEiVX6DxohHl9QoGbH38StwPIJvjykGQiRe8LdDpNy1xgboxF0Me
	 htxTBb+G3Sk+Lk/KYFiesFYsqPBmz0TEHNL97rqKnrU3AKfByu8umTFBJvdlEvhNckO8T
	 fKWYVSsWJw5dfapWbtMNj2vJnXvr3nurtsgYzgalJAB0bycmtkx2D2Wwto2OY319IfKXy
	 nFr07M0+e8/pT6xTqtrDZT06Br4UyzvHFEXd/T0//QXKXvr6GkxCNatqQ59wG1CN/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M77wIyca;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B45606A31C
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B45606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M77wIyca
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so5777006f8f.2
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908721; x=1796513521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1942DLziFUPGtPaD3Gzuh6zanRFgCEjE6GBv/0rAIxA=;
        b=M77wIyca/DRDaH/ydTwgwJE70lGeTXJNJlzGihgbvkVDatbR1oTILp+1fVZcugkqk3
         cXfmq7laRb2g8vU8+3LiWrejd12nVmRLEuLPr3DszFnfb85ENNxV/BvwbimJjqAX0V8u
         pAOvL9b8sSQuHxJxqlBT05T+MEuQIP3D/3fdWWMAJxQSMwjM1ruYxUdq0yfZV+8xKy89
         fIa5p2CBNxAf5bNrSN+D6cPB2ttGI8yGd0iVq3YjC2MiPxA0Ciq/809nIaNpFzLh2Ie/
         rHjVGlqbGVDFKv9cCY48Pdx+BgxtY37SD87mKmCJlJYyVJmjgQVkMsA6iTKGrO14Bw2Y
         JFnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908721; x=1796513521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1942DLziFUPGtPaD3Gzuh6zanRFgCEjE6GBv/0rAIxA=;
        b=QRYku/dGyVYzaFdMs0PE4o2orszMvIjGSyPkM1AwCDqKp9F1gbdapg3S49s80Ai9vk
         LuRLCYU82lRIDfOtSKsUpowsl6OfL3eD/Jo97zRye/nTQTWSUviPodfnSob2W0wL3NVN
         8LvDNaRJbkrSnqOd/F4kT+4h9cU1tfH+vxy9dBhLSbF7QspzRWVTbqNsJS4ukllRV9IK
         wVK7pnyNjK6USFHLpu/iDyZtcJ6dt962QJKbbCF4Y0ZWWiL4DL3kWPtO/NBuD0YWVQ6g
         qL9msR517Zvvda/vNnFPKktqPe42WtvrX7g0+zLCq7KPtmhy9EpjJddClB8QMwbvMN7S
         dOgw==
X-Forwarded-Encrypted: i=1; AL+hErG6xqTzZQy1LuMx1+FukfcpaTI/NwDV3QFHH3nRj8xVSlMmz9X/ak5iEdITF/GqPHxI10h/ur54LK8SUjyanw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+VuFsJ6oScnvL/daIv4KTn8GCJU4MnslYULNQeMEVzTcVk2N/U
	/ukwy4FJ0+sFJ0RwMoYu92prOZ1d8aFcEb7qc5ELfAwin5oH2s4jschN
X-Gm-Gg: AZFdTZei/utk14mzj7PcNcctpx5C1PfxgGnijOP/r2k6KOK8yuJOQwb/wmEsswGqmra
	C3my4YLVhZom9JwAFTNtmz129gSAM7sI0gIgA8egfcABwYrbqjxHIipNq/CQOsLCiKVPCfJ2Ozn
	mamVaiUnJ+tJrfUBrwSF/O0K8Hi6cGg+bEF1Blnxh5XdWApP0uQwgMTlWTCOALkOu/yretLezb/
	MK76F8KzPHXIGMnF7TpkVgIkGtuQlwlm6rssDD+km8Jkz/POtrvuD94PVliMf7QI9Rc5LXfYWwq
	Manb4KaAgiZ9kel3VYaGzy184e6t3iwDZN1j4PhwoDN1P5HOme6BLuChsCM3lxcHW8s6u/jqVHa
	2HKNNy2faBjAfawgcsXTXeoMaRVKWzxj1GaJinI8g5gR53QUwUshGQjiGhBCzp/n4HsvAx309os
	RRvHMpTq69VCAi/W9vxTfNyGMcrA5jw+V7rXROtMo/i5eXBsz1bWQZ5EG0YArdWkT488W47dUGg
	0dA3WjP/2kDVcMtl4APyYnarkHHqQy2EPXpbClvREK0MQyhrG18nTXbgeZ3lnzqvrJWR0eLi2vb
	Dscr80pCcdlloWJ5s+YsUz8qMdDhuJMo+upGZvPX8+l/5Y+ta2KdDLhxzL+vjJFlfpn9iZZxPoc
	=
X-Received: by 2002:a05:6000:29ce:b0:4a4:b2c8:c969 with SMTP id ffacd0b85a97d-4abb0e46a49mr39635867f8f.20.1795908720892;
        Sat, 28 Nov 2026 15:32:00 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:31:59 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 0/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Sun, 29 Nov 2026 02:31:54 +0300
Message-ID: <20261128233157.966718-1-vlwwwwww@gmail.com>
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

Vladimir Bely (3):
  wifi: wcn36xx: set RX decryption flags only on encrypted data frames
  wifi: wcn36xx: track WoWLAN GTK offload validity and skip with MFP
  wifi: wcn36xx: enable MFP (802.11w) support

 drivers/net/wireless/ath/wcn36xx/main.c | 49 ++++++++++++++++++++++---
 drivers/net/wireless/ath/wcn36xx/txrx.c |  8 ++--
 2 files changed, 49 insertions(+), 8 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
-- 
2.43.0

