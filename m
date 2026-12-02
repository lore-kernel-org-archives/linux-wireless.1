Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232320;
	b=NZIsmDG0aIQh5/51lUBgirGdtGLDt80PXvmi3zbTDt+7K983lOFzPVQuEjvHWIkNYGZr
	 AYhcPK+2TgfuC87gnflsGxzSwTSeUBOA3rM5DlCLQAfK6PP0az+webA0ndYLbW+BY0tQ8
	 RoGOlO5RgKMifaI05ovSodEiO6UTdUe6WL416RcqfbhCLNjo0o//GBDlwXWBW/mb3TLU7
	 x0RB0hFwAtAYVkMm6kgcQrRN1rCH394t+PtS4ZczkCcrCYh0IEakBuHNGw1+L3Fjq/4Xf
	 89C7HPX0OXeRgvN6VnJ+hXynJZrsj7Isxqho8OkoJglOZGNWZfuY64d9WHL6/tMh/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OLXxhcMEv0GINViVjldjB1qZ8V3flr0WldGvU6QvuMs=;
	b=dYfFsYWeS2oixx6HMG1EUNMnVAfY/++5j3GQMKwLKqQV6QZyLEnkAlEfphyCeUGe0LWb
	 FbL52pclpEcqm4y6dUGZV93D4wuqkhBFTMF2mpjvLer8Rj4xu8Fc7BECfnCrWc+b+q74Q
	 E6RGfzMtkbEM6qouYIAdYmJ2+WyDPtS2YfYuHY2CVy70zxSa7yQuMfZ+J/pn1y4YrVeHg
	 CFpY7FotalYvpKnW12iYw6kyuYSr5qgbP0qIr1auDsCqGg4GpTFo05sU3ANBSY3YSdsfL
	 ZRJVYAhlLCj508XJtGbGDRQUiG8ltbVnJzjV1o+eszUjKq6ND1LcbmFSz5u+RazmZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsT3n+kF;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2682606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 17:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2682606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsT3n+kF
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f06ff94acfso66030465ad.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232319; x=1796837119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLXxhcMEv0GINViVjldjB1qZ8V3flr0WldGvU6QvuMs=;
        b=MsT3n+kFv1vq2tsg9Cjs3c7/shD8lNOYhPOdwH4CUECcdKli72KyFBP9sfmU9rPa2M
         psaaPg+rjMYsIH5cR+dEGmdN+G1wCerx2xxcxz2RgKWTApiuvYsYP/K5dZFgsXiqPaB2
         5butVVt52Vt177wCGCK9HUH/dKGWkvqDl91nswWsdmv2hz5cR0PShMT4FUyORNk8jT2o
         ZoHDG7YNKFn6y9s9SzUw4yxoVEz2zug6puD0C31+TfZpWfjqA+md+a/dPyIr0avsyO9L
         1fP2JRnmZTA8wmALIh+oMNJ98N6RIbuOSB29zD7BFaAHq+MyqlkNgI8kfUwfNqv9x2GY
         VMDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232319; x=1796837119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLXxhcMEv0GINViVjldjB1qZ8V3flr0WldGvU6QvuMs=;
        b=E1JRhAwQ4EyiJWh3eccZZMjLlejMMigTmaREJ5Oy7PLc1D7qRVbvYBWAW+/N0KkcyM
         kVRs4bqs4gTMSdV9M2CIdYJgggItfrJRP3itnrSsw/l8pUH+uhmUsAzNEBrtGiVRYWfa
         RpTsdb6106V7Os5dLAa1kKCJTkaLkbBSnCccLBLC4DSQonGUvoEikRcwYrYWaZsuwnkW
         WYNPXsV8EMSfe92n6AgdJOVMF+Nu6X/LAD96zqBIaspgIIAxxOla+1VHQnArX+gXzdsn
         n+Wfib0VaAHuOQ9ASi9aK445mD2Oc405qq3yT+59/0uIOnvU1mduzs/Owww1O001HEDQ
         VhAg==
X-Gm-Message-State: APuU4Z9BIsJAdegJmdv604+5BWa7WEEN8bvhKWuOeNcFJEAWHLZzK5C3
	s3nFq9kllPvCLEg9fT39wwZD/7h6utnxUbzOB/FX98ELoOz29J98V9cl
X-Gm-Gg: AZFdTZei1S089RFLK6pGLYFn9okipgI8FrnO1nXqBHvwT7isu6RUSD48n60yDKG2MoL
	SZzm7w0FuSEGUCnnMl75z3KcuBPszvXZhBDXYCOkpwjiHv4ennvo5vTDgSiIN2sCggP/ATPToBA
	N7vZbXvcLokI5L1wqrvHACKorBFw1SfVPQNgU6DOIzPdiVBAqWhU92Z13tQuhoWkFIVMiim8ac1
	xIbTcNNxWjyUwae/pLJ2uE2G2rxnVA+dnjYnqTZvBlWDg9IpZiwQG4m/3XdNYMVSaTiqMRJXYHT
	D4ScSdEw7QTFgCG5vMte7UYEpzd+0kfjJp7RA1TUvOKDIvHaa0EkxpUpDZgHsjMSqUlCR2USKs4
	1EuIFcabbZZ9i5YBmOnXn0U2DLjJbX/AWgDJOiGYNXyaD0Ing1SmTWsql76PzjDtzqNEXGIhu2r
	Aq1oL1v5b60pWiTdBQa8XTVTBJOzD3p83JF1uNUN1yPTH1jz82zOWBJB5K1ZAbXj7ejcFESapDh
	p3YhWCZnWj6ArJUVASGCn4ejUvroZvZAaQJ2PCfwjYNX6HdxR6ZiVV4twVsHEVPkj0r9ftFkwCY
	NZsKq0LrDV8qp1QmxMZKK3URJA1AnKuePsMnHc8pe5ktRqVOZUhH3Cqb8eSMZoCLqRWGi3IxFOL
	X3nBq/3pKiNHFL34namu97Q==
X-Received: by 2002:a17:903:3803:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f0ea5af0b7mr252897125ad.26.1796232318950;
        Wed, 02 Dec 2026 09:25:18 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:2cb0:9e6f:8e7d:c2f1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm153199695ad.45.2026.12.02.09.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:25:18 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v7 0/7] wifi: rtw88: extend 88xxA support
Date: Thu,  3 Dec 2026 01:24:52 +0800
Message-ID: <20261202172503.1699801-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series enables HT STBC transmission, VHT SU beamformed reception
and carrier-frequency-offset correction on supported 88xxA devices.

Tested on RTL8812AU:
TX went from 136.0 to 144.2.
RX went from 215.5 to 249.2.

Changelog v6:
- Add Acked-by from Ping-Ke
- Fix reverse xmas order in beamformee commit
- Remove casting in cfo commit
- Describe what bit 31 means in the AMPDU commit
- Link to v5: https://lore.kernel.org/linux-wireless/20261127180034.1058591-1-hjf3108@gmail.com/

Changelog v5:
- Rebase on latest rtw-next
- Beamformee caps: drop the support_bf check, so support_bf can
  still be enabled at runtime
- Expand the commit messages
- Link to v4: https://lore.kernel.org/linux-wireless/20261115114336.1739863-1-hjf3108@gmail.com/

Changelog v4:
- Restore "wifi: rtw88: correctly expose beamformee capabilities"
- Add a patch to skip the dynamic CSI rate on chips without a
  cfg_csi_rate op.
- Describe magic numbers
- Link to v3: https://lore.kernel.org/linux-wireless/20261112173246.3201729-1-hjf3108@gmail.com/

Changelog v3:
- Remove EDCCA commits since it causes problems in some situations
- Beamformee: gate on spatial streams instead of the RX antennas,
  in case an antenna is disabled
- Beamformee: writes RTL8814A use rtw_write32_mask() instead of
  an unaligned 16-bit write
- Beamformee: drop the chip ID from the debug message, style fixes
- CFO: add RTW_XCAP_MASK to phy.h
- CFO: use 0x20 as the RTL8814A crystal cap when the efuse is empty,
  following the vendor driver
- CFO: add comment on why min(...,2) is needed for rtl8814
- A-MPDU: set BIT(31) of REG_AMPDU_MAX_LENGTH, like the vendor driver
- A-MPDU: limit RTL8821A with IEEE80211_VHT_MAX_AMPDU_64K
- Link to v2: https://lore.kernel.org/linux-wireless/20261031070950.425176-1-hjf3108@gmail.com/

Changelog v2:
- Split correcting beamform caps into its own commit
- Adjust EDCCA threshold on scan to avoid high latency
- Link to v1: https://lore.kernel.org/linux-wireless/20261029055212.84711-1-hjf3108@gmail.com/

Ho Jie Feng (7):
  wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
  wifi: rtw88: skip the dynamic CSI rate without a cfg_csi_rate op
  wifi: rtw88: correctly expose beamformee capabilities
  wifi: rtw88: 88xxa: receive VHT SU beamformed transmissions
  wifi: rtw88: prepare frequency-offset correction for more chips
  wifi: rtw88: 88xxa: correct carrier-frequency offset
  wifi: rtw88: 8812a, 8821a: respect peer A-MPDU size limits

 drivers/net/wireless/realtek/rtw88/bf.h       |   7 +
 drivers/net/wireless/realtek/rtw88/main.c     |  17 ++-
 drivers/net/wireless/realtek/rtw88/phy.c      | 109 +++++++++++++++-
 drivers/net/wireless/realtek/rtw88/phy.h      |   8 ++
 drivers/net/wireless/realtek/rtw88/reg.h      |   2 +
 drivers/net/wireless/realtek/rtw88/rtw8812a.c |  16 ++-
 drivers/net/wireless/realtek/rtw88/rtw8814a.c |  75 ++++++++++-
 drivers/net/wireless/realtek/rtw88/rtw8821a.c |  15 ++-
 drivers/net/wireless/realtek/rtw88/rtw8822c.c | 100 +--------------
 drivers/net/wireless/realtek/rtw88/rtw8822c.h |   3 -
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c | 120 ++++++++++++++++--
 drivers/net/wireless/realtek/rtw88/rtw88xxa.h |   3 +
 12 files changed, 352 insertions(+), 123 deletions(-)


base-commit: f496c65cc2870f2342ff37736dd31d0748588c72
-- 
2.53.0

