Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205530;
	b=KNDJOQFcIgaX/sFh3kogSzrgxtcadu9c78bf4z9cRaJwbonGwLsQGPA8yynQIV8oCZSf
	 mx1yHmd/SY7ByZYYAnNlx9a4JrlD1XijdlP2Pa9hCstbfk89jt0UaPgKXZjZQlrMzY0FE
	 /En7e5XMJKfwDq5s4jMns588yY8B3WDwPoM9WcaSnAgmj0lwvnMBHaH7peUtfenkKoE6z
	 5xH/M0UHUnc1h7MQWkgS8DtBnLqmYkefwnBPpuuBvpCqW4o3uznlIn1BHUMLeCUygAifJ
	 Q4nLssvChiZlUqE2NIXY7NiC6UKmPEs79kLRZJgN8244zUBPvvVi451zcK/tV6U9TsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OLXxhcMEv0GINViVjldjB1qZ8V3flr0WldGvU6QvuMs=;
	b=ECOyWMNRh2OM22LO6FkHXUxpDbeWxTWHLws3/J2OHUU68pzw37mtwxuQB180BwFyIrgH
	 ixjZ7HLj67RYtK0HaSPXNYDNm98hp++mRliHDUVFxw3uNmkO5lJAqd/lciOkzDiZ6taRB
	 AFiiiC4qrtF1hnfUhMQzhhNmuNHufzl7qldyj4rdSMEVCS0yEK8xnVqFqf8lrUwc5AWp0
	 TyZ6YnLci1y5nJCqhAPpjIRIh1pNZrmG6QbQ8DYU1sxbFP2BZua9PHAj3ePGIr7BrkJgg
	 qYz0jag/+u0Nz4JPuEfB5NUnByNR421ZuPIC6cYDaQ/KrYWznwWQh2meYoNaHGcPivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBRN5jIW;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A05606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 09:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBRN5jIW
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so2429431eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 01:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205529; x=1796810329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLXxhcMEv0GINViVjldjB1qZ8V3flr0WldGvU6QvuMs=;
        b=CBRN5jIWN+lCzJo7M08sYdTZBbGsgLi6vfUba2ybYCXltkEZScXXWdguULdUzx91x6
         O2PvZ305JZhGIqbUVRXnF+rlLbXNsGKsWmG1x/CPMRyM0G0B172IZ7HKDK0ZsLZ1LwXi
         5gAInEn/ZEsgCnvcFVugXYzgHJFfVGgCALa1R0lYjeN2/FUygZA0J7MQ+QMxzMwJAOr/
         6Z8a2/todgn8oIUhkr4rts9hpjLeeTeVDFkB3untTbocg2z1WAna5Rmsh+qHsXDtfulw
         /rrLPNIhjdXXX53NomsAwn6t76+2Fcb6tscPnPax/D5DLrBXfQJK1jrzyerjl4RSciAI
         HzXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205529; x=1796810329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLXxhcMEv0GINViVjldjB1qZ8V3flr0WldGvU6QvuMs=;
        b=xjWM9lPree5Xbj7njd/Z4qZswM9npNHod4aTAb8uxI6a1w+RSX6iRg6VLJS4EVwudK
         Ofr7hfVQZgieYEZCo4+y4waAU5tSAImjQneiXwKqX1yuhsLWH5zqvIgIItjQlO/SV80j
         mSDTRgAz50S/2aGAls03kUmshQKdRUxhmCHcRnmlqkyyPdqb9ZL3viz1aDW10zqmVdXi
         lEZQ9Bu8JFLKshtxgKfJ0Se9J2+dn4uXJrId5Sj4FZZ74lqfWDRSjcF4cgHCazX9J0YZ
         ataHMFqKMuBCHrVPwUjJRRWvdsNZGzr6s1BS+VpY01d1VGc9gLwBI28B/EVlNQJGcpN2
         dlYg==
X-Gm-Message-State: APuU4Z9AUSukAGxXMn7ShryIx3NRg8uK/lvElYV2x8+B2PkaIDvLPXpq
	DWaLXpvHHMPXUFC+s/+qUk8SNI+IJQIbSkNlVwkbBdk4VttEjIiRqPVU
X-Gm-Gg: AZFdTZcvNKIuZXpuuku5tUbwVslaoDwOZh4OGBMPIkLsemoMztQDS0sZtpaqYansrF5
	e+NEhSo3O+2ZPejIeAoq/mJULqhnK67aNuuCA/0hqs0Ip2Z62Ok0Rpz8aZi51jawlbhx2TnL6l6
	gQTqU97Y82Ahqj4fjebLEgsiTwzNexQi7LvHrHGDFY7qjN1VCh1ECbBshmgAE0iVc/8bBVa2fSm
	f9tpvsoxl1Ta33a7ePT7/L140wUQJjZwGUzmB1awwSyp6VV2goFZ/7Kpy7oIv9r4FSqCIfSZYjF
	7JzheFPZivR5ZDojh/OtlxLXiZR3zp6EOwBRkHMtCClx8rVXb0GiWDkjlFxPAcPZjLMrBz66muj
	GZ6HYCEMzsXtAQsEK1MZNv4sLeD3QAwmZbr1jFOOXK2S+9Fqt75guaqet0u2bMwRBYKU8SfiCW8
	ptR6AE5gubqTG9Za/t+Pj+Sy/h4tylLAqxyaoXnwg37qNtgph/qx6q864kPnCGqV4THMeRnTq0f
	B058sRfVli5+W/USgQmwPIC7T+nv1S9cQbHFNBfrsy+6x5WMpKoSibZ5t0idkixNcJbQZ2oE3jk
	nf6lQ///n3/dsToUdsAIfTKMW2L1yuI1iJ2qMGiva+XcBKkucbtGUKHdKFQA5RmKa0qGFM+24zC
	6BMufPjzAtK4sHsdk9dDg7TqhqKw=
X-Received: by 2002:a05:693c:8957:10b0:386:b089:3520 with SMTP id 5a478bee46e88-386b0893ad4mr30841190eec.19.1796205528939;
        Wed, 02 Dec 2026 01:58:48 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:5050:6cee:f7d0:2faf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm106006673eec.20.2026.12.02.01.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:58:48 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH rtw-next v6 0/7] wifi: rtw88: extend 88xxA support
Date: Wed,  2 Dec 2026 17:58:23 +0800
Message-ID: <20261202095833.1645785-1-hjf3108@gmail.com>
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

