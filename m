Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398284;
	b=MH7uO13mk+i4Y5g/sX7brg8tUc8Nm822ad8R8SPifgWcS4AFSzLji/2U8I1/suwBkXq6
	 Qhmak+jVvXmiE4caYr0i3tQyY1XwrK5xKKr8sOpgZhLvbCh0cJERDLYuDP5nuPo/8ArH2
	 Xq+BKQhiYD8AX74EEW0PxTXBFLwxhlGgwJKm4rh2l7MGGRN6f6C2IC7CDZJIwAxlEcWa1
	 7YfRGqZ2Shslx2MLf32aNRcozozhG63ru9dSP1d/0TlyMDrMCNX86ctcVGsbhDmUtcEW0
	 aak0Y0VZvx+//tgkW8Wb4FYt4I3Ut11WqFYAi2O3iaZtBI5UbStBPCOZwh5Nssb2asQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+lwUxLoH/hwSTszc+3DEPLSoYwOWV+Wyg2jstUSHUIA=;
	b=BeMFdwkeWiHp1cmSgngZQiZcSkhXyWp+HHgzmM6c4pFvyJx6P+yojyZvzm8xcL/KxdI5
	 74OGhE9jWSHjtdS5YpEyem9+NW8w6I9C/q7SfpV3X9Joeqz9WikKfayWCot3Wt9BhHX3j
	 +fLiD+Kb5xiweBlshSlhKP8F37dlACeXibVycXUSBeZLoscv38nEjNu9ZZf0C0hzfJKhw
	 MxL56/lJuPKyHsmhwODcsaqmTCuEvq0MdtPBtpEx6yK7iZCOaaOFf6xrTC9UXnbWDOr8V
	 tmr1jvja9jLtcsZrHtWqTyZbp5wuSPSsWkNRKYynH4DkdVmKKRQ864RZ2fbdQbwScZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8ESCDvK;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821A4606A32D
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 15:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8ESCDvK
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c527613a723so28605066b.1
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 07:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398283; x=1797003083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+lwUxLoH/hwSTszc+3DEPLSoYwOWV+Wyg2jstUSHUIA=;
        b=b8ESCDvKzqycmx8elZsH7WKfOLxjKDVBjIhBDk3X+aSHE8RABKr5ZNiu3/5IauaVhV
         mvwzW2PcjXViB7/lvHqkpL7GdqksjlXEnPPHS7uzIkRezcWMgvyQ2iSzXXC3Kcdq58cN
         3j/aQsnWPQ1JluzfRREAf3NQE87oDOLDzx2QvvDG73aWy7eXQwD6oW3eW+kaHDUneZRh
         bDDcbOuOs/pa0DIJEGmqND/2muc31uNHd+GPSP0GmZDSo/0lBvlJ75e86tWfZrSTiAj1
         KiM9OelBOPtxU4em5EhSdRw62fyeuycJDjHO2dFnLeevYBLBRrcGowtQf1C1AQfJbINJ
         Ilzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398283; x=1797003083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+lwUxLoH/hwSTszc+3DEPLSoYwOWV+Wyg2jstUSHUIA=;
        b=AYsREqQe6PG1KZMeuamVYucgh/g0FosvPhUlJejlBbgufydUizxFlJJg6r5Cf56d+q
         zipniSb/pcRhA18Ah905bZOO8HHCfnbf9NYAScN9RV1jq95KxbvPx2uCDtKPm0tc4PeQ
         6eJBuh+AxbW4cYm67B+/b+uL4uVBrwBQOXCniA+bL/+tZjkl2z/Tad9Lfx3AAQV+Sftp
         PUEaX9rG8BAisNI4HIDYYiDICSJfRiExtxXf+ENeOYIrZkHnb3XkysBxRr7zKFR8VJaI
         GSXioC06vCgAEL5pIC+hGurmuSxSc23FsMIdPzMFKkIAyhvR0Msb79VyrqkgDgm4+7Bi
         A40g==
X-Forwarded-Encrypted: i=1; AL+hErGjlDYfvG9F+gwsulrQJMh7esS+jFOekAppsobEXZcgF6salPk0Spxhbie6xAL0q6iKDgInMYmFPBDb5u34Dg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/UkZzzKW+dJ9Ppcw5oERWmITQSi2oIHuQgnSpE0vdw3EYx/217
	Y6lp7dphJWKOd842RwgVVdKbbTcRKFxzDtR5kCLl/0uCtWWDEtYUyubo
X-Gm-Gg: AZFdTZdJ95h9t+YcP0WP/X27yAOxDspCzhL5KgAuzQ7j41541LcD+efkiqvEPCAXor1
	jB4GQy48dvScP3MmMqDSxlHHFV2PH/Up5oiUrDOSAPuNOlSnqMS7PM1veMSyqErdW8e965/JKDw
	KVLQQt2MhkhFXJwOwcEr72iNcnzm75wAOj4r1mYjYOPbroBtS6h4B9xwqV8HJ4bVdVGE14ZzGpO
	xXpf+dQJd1bt1NgibdAy0AJFqCLv6EuRvLxqcPm90Ll3czaG8lmariiiFark+2P08tYPoljUocu
	Oz6P6da4+Vj4wZHPaX8iomMvrAZz4rOQ36cCCEPcaRIsIBoaAzLwte2QWEzVimVQTqyAi2ksVLW
	NDKAhOIeIPmB0anYFoao5EL6hgNN3Ge1DAN0JXd1jqShQNJCWOAVe2MpRlmNQiwxRhyN7YQGypb
	BRmKs6pjwn4qCGuXWBuSPYZtaKTVt7ixCYhFvXxF1TRhp1Jas2vRJijKdGr5RDsBOQjVKbAJlWW
	ytBvFvXISNasKxJDZKGuooaeOw3rRyveAfjAADOyFoaGzi5F7TMzClwvxOr9VD1W3VBX/QApx8q
	PH/QZmV4qvWPmJi295y6d+6zyhyZz5owhflmtBGab+NQA5NfLkCDO7F7Po5ugl++NEE0f/3R74K
	GVgVmQWu2X/p7L+2GAi3Z/sjG6tyB6RuFjmpc8SLGo8lN2oMTJoBxxecFFnZX9hJK6TXuefsC6L
	LeVKHXHIMM7ftyTB/ECmniSHKF9XX9LNy+rn/bZ1VtSw1dzsJu6oxnfwlxHDlxcIXs3bMPY34JC
	g==
X-Received: by 2002:a17:907:9618:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c52621da5admr164926766b.9.1796398282610;
        Fri, 04 Dec 2026 07:31:22 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-5dff-fe31-007f-f85b.ipv6.o2.cz. [2a00:1028:8388:a84e:5dff:fe31:7f:f85b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm5839634f8f.23.2026.12.04.07.31.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:31:22 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next v3 0/3] wifi: rtw89: allow AP mode on 6 GHz
Date: Fri,  4 Dec 2026 16:31:18 +0100
Message-ID: <20261204153121.55841-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

rtw89 currently refuses to start an AP on 6 GHz. This series adds
support for it. I tested it with a Cudy BE6500 (RTL8922AU) as the
6 GHz AP on a Turris Omnia running OpenWrt.

Patch 1 advertises the HE 6 GHz antenna pattern consistency bits that
hostapd requires by default. Patch 2 gives P2P interfaces the HE and
EHT capabilities of station and AP. Patch 3 reads the AP's 6 GHz power
type from the beacon's HE Operation element, since mac80211 does not
set a power type for AP interfaces. It accepts LPI and VLP at AP start,
and other power types make the start fail.

Changes in v3:
- Patch 3 does the 6 GHz recalc in start_ap right before rfk channel
  and returns directly when it fails.
- Patch 3 falls back to the default power type at BSS_CHANGED_BEACON.
  rtw89_reg_6ghz_recalc() is the same as before the series.
- Patches 1 and 2 are unchanged.

v2: https://lore.kernel.org/linux-wireless/20261203111123.62650-1-pepe.schlehofer@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261129120744.88178-1-pepe.schlehofer@gmail.com/

Testing: RTL8922AU with firmware 0.35.80.3, using OpenWrt main's rtw89
driver (backports from 7.2, plus commit a8cddb62c573 ("wifi: rtw89:
check return values in rtw89_ops_start_ap()"), commit 154d3668b645
("wifi: rtw89: set RA init rate level when the station RSSI is known")
and my two 6 GHz fixes from rtw-next). The series also builds on
rtw-next (arm64, W=1).

With v3 I reran the AP tests of v2: start with LPI and VLP, a refused
standard power beacon and a new start after it, power type changes and
a channel switch on a running 6 GHz AP, and the failed-start unwind and
the blocked-VLP fallback with a temporary patch. The P2P GO check with
a phone was done on v2, and patch 2 did not change. The P2P client side
and the reset when an AP leaves 6 GHz are still not tested.

The two questions from the v1 cover letter are still open: the
fallback when policy blocks VLP, and whether the Rx bit could stay set
with Tx path diversity.

Josef Schlehofer (3):
  wifi: rtw89: advertise HE 6 GHz antenna pattern consistency
  wifi: rtw89: share HE and EHT capabilities with P2P interfaces
  wifi: rtw89: allow AP mode on 6 GHz

 drivers/net/wireless/realtek/rtw89/core.c     | 12 +++-
 drivers/net/wireless/realtek/rtw89/mac80211.c | 25 +++++--
 drivers/net/wireless/realtek/rtw89/regd.c     | 68 ++++++++++++++++++-
 3 files changed, 96 insertions(+), 9 deletions(-)

-- 
2.54.0 (Apple Git-157)

