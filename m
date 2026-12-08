Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757144;
	b=3qvwxuRTCIeJzgfaYTCBvbbQv+3xH6x2+6h47GWDOjUSZJ+mqaMFMYumY+uc2Vnk8yTh
	 1ZUSsO78SHGokUGpzl4PyEk3Vrv1Val2opzQe1MVfQVaG64oXSCSvvzj/zh5mS3NWx+rX
	 CGtsOf4tJ6VBDarl+7BFL7LhnPhwf0B66QEzL/CSbzQdoQWtj9QZ/amDg14IGkDJ2zX/i
	 CWexCIQnUTkMtssrQJC9JWXr7wevMQgg2cNLm9S61CfSskmbCN89Y2+e+zT/cNlZJ/cAR
	 C92wkTYOGmjLucNySM47GwE074KWPXylOz6R3ZyJjIi1PfkQDIrNUcJMU6vF6L0Joaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757144;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=OtZwOlvr8NxqnrEVTHWz0fbKxr8Qy4ljZo91HsbNsh8=;
	b=v+H7SqCZPzv2d+nvRi60kuI4KC0UdGcTvRRO+wSeRRsTOLXa2gdw27PYlJCyl+gSVP0b
	 vfedNXaVwcBXnNwf5aw8pXWlnEm3PJPStwOyGX8YEy99eka3riNUs451f3jtPpkOO3A6g
	 a+AoPw1Y08D5CCXNEpESXKjwmzT+9TJ2mW1oTFMqH1WPAqQjJ/9oKQL888pOybhASGrkb
	 PA2jNyD0kTudL3lTEDTH/SAkn4kjTSDW55JhuzS78YFm3bGGz9tBmUKe9YRpLYebh/Wgj
	 8zdCKGcltMWVhDgXeBs70tEwWxNz1Tvyr/k3QfDE/gHu2+5p9CGn1t5rcm7P3K7BawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DjoBcO7I;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2E4606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 19:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DjoBcO7I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796757142;
	bh=9v0QvyCJ7YygynF3jwu1+UcO67CxtLWI7ZHYmNVYOVk=;
	h=From:Subject:Date:To:Cc:From;
	b=DjoBcO7IbOvuVoqeI7WsnN2glMVglzh32cLrDYCtUbgBi/YR8h3CFrFjsMnhl/ZTa
	 d0UTHwZ+jNxWPnAk1+RjixQk6eB6h4vsobYNX9SfiR/2Jo5XGXVNpw47Sz9C5ri9cK
	 8O1Nv2O9D2gOK94Nb+zwmtS09nHcob9FMsZ9irKzYhXyoWzKurYA81xTO7fO82JbcE
	 Od1ceJJOdYlDsqhhHkJy3LF1NsW+mOT04KvVDprXZFl6jT0+/6Hhq/7emfNfxXHBbN
	 Rn+kwvz3ootj77Necipjd7ERSTS0PK9BKRT58aUPKTYhq0Vb6nVUH1G0f+QUczDbs3
	 4eVVbH6d5BjAg==
Received: from [192.168.50.159] (unknown [100.64.1.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbeckett)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0248A17E0BDC;
	Tue, 08 Dec 2026 20:12:21 +0100 (CET)
From: Bob Beckett <bob.beckett@collabora.com>
Subject: [PATCH rtw-next v2 0/3] wifi: rtw88: keep bogus CCMP PNs from
 stalling the connection
Date: Tue, 08 Dec 2026 19:12:07 +0000
Message-Id: <20261208-bob-rtw-next-pn-guard-v2-0-8bf529dfa26f@collabora.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOyw6CMBBFf8XM2lEoD6Mr/8Ow6JRBGrElU0QM4
 d+tJLp1eTNnzr0zBBbLAU6bGYRHG6x3MajtBkyr3ZXR1jGDSlSZqiRD8oQyPNHxNGDv8PrQUmN
 BmTbENZdlA/G3F27stHov8MWhihfSgZFEO9N+vMK6G/i2/zERaW0YvLzWTWO6Kv7UjykmmB+bo
 iFFh/yQnY3vOk1e9M74O1TLsrwByZGuAusAAAA=
X-Change-ID: 20261203-bob-rtw-next-pn-guard-5b3acbede66f
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Po-Hao Huang <phhuang@realtek.com>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, matthew.leach@collabora.com, 
 kernel@collabora.com, linux-wireless@vger.kernel.org, 
 Bob Beckett <bob.beckett@collabora.com>
X-Mailer: b4 0.14.3

Steam Deck LCD units (RTL8822CE) on some 5 GHz APs lose connectivity
during large downloads. The device occasionally hands up a frame as
hardware-decrypted whose CCMP header carries a bogus PN; mac80211 adopts
it as the replay counter and drops every genuine frame after it as a
replay until the next rekey.

This series keeps such frames away from the replay check. Patch 1 is
Luka's check [1] that only trusts a claimed decryption for frames that
passed the CRC and ICV checks and have a well-formed CCMP header. Patch 2
drops hardware-decrypted frames whose PN jumps implausibly far beyond the
transmitter's sequence, which catches the remaining case: a well-formed
header with garbage in the upper PN octets. Patch 3 adds an opt-in,
load-time sw_crypto module parameter for users who would rather have
mac80211 verify every MIC than rely on the device's verdict.

Tested on a Steam Deck LCD at VHT80 2SS: frames corrupted like those seen
in the field no longer stall the link, and throughput is unaffected.

See also the original report and RFC discussion [2].

[1] https://lore.kernel.org/r/20261017083313.56113-1-luka.gejak@linux.dev
[2] https://lore.kernel.org/linux-wireless/20261016191100.1781056-1-bob.beckett@collabora.com/
[3] https://lore.kernel.org/r/179633181691.103641.17577380604716783416.rtw88-pn-guard-v1-2-reply@linux.dev
[4] https://lore.kernel.org/r/179633181691.103641.4031921917735493662.rtw88-pn-guard-v1-3-reply@linux.dev
[5] https://lore.kernel.org/r/2f87b62e747e4d478511152841f99fb9@realtek.com

---
Changes in v2:
- Patch 1: name the CCMP header octets instead of indexing them by number
- Patch 2: keep the guard state per key, in the security CAM entry the key
  occupies, instead of one pairwise and one group state. An rtw88 AP now
  guards every client, two GTKs present during a rekey are tracked
  separately, and installing one key no longer resets another key's state
  (Luka) [3]
- Patch 3: make sw_crypto read-only after load, as in rtlwifi, iwlwifi and
  ath9k, so hardware and software keys are never mixed (Luka) [4]
- Patch 3: kept as a module parameter rather than a debugfs entry, as
  debugfs is often unavailable on the systems that need it (Ping-Ke) [5]
- Rebased on current rtw-next
- Link to v1: https://lore.kernel.org/r/20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com

---
Luka Gejak (1):
      wifi: rtw88: do not trust a claimed decryption

Robert Beckett (2):
      wifi: rtw88: drop hardware-decrypted frames with an implausible CCMP PN
      wifi: rtw88: add a module parameter to leave crypto to mac80211

 drivers/net/wireless/realtek/rtw88/mac80211.c |   6 +
 drivers/net/wireless/realtek/rtw88/main.c     |   4 +
 drivers/net/wireless/realtek/rtw88/main.h     |  15 +++
 drivers/net/wireless/realtek/rtw88/pci.c      |   2 +-
 drivers/net/wireless/realtek/rtw88/rx.c       | 172 +++++++++++++++++++++++++-
 drivers/net/wireless/realtek/rtw88/rx.h       |   4 +
 drivers/net/wireless/realtek/rtw88/sdio.c     |   5 +
 drivers/net/wireless/realtek/rtw88/sec.c      |   3 +
 drivers/net/wireless/realtek/rtw88/usb.c      |   3 +
 9 files changed, 211 insertions(+), 3 deletions(-)
---
base-commit: 38484734f73b27cf991170262ca447c6feed27fd
change-id: 20261203-bob-rtw-next-pn-guard-5b3acbede66f

Best regards,
-- 
Robert Beckett <bob.beckett@collabora.com>

