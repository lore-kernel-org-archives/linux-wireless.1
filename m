Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137822;
	b=q+OnOT/T1DIr0woqA1Tl2VyTVGX8dFVawI5zFiJ5iI18WjekOglSR1igjOdx1T3NtFbU
	 SGAq99iOAwONYEUTdH8kPvhMuCkx8sb2EYAPmjlYTV7ueN9fUywD5KuSu/PQnWerwvn8F
	 XSEYUAHpBFO3l9weOOEp6pJ/BCTvUa1sb1b9VclxcZQNDUYmQ9uxptqp2IsIJdqd7LmIT
	 GKSwtEyZut06ooBh/7eNuM0EwSbV8i0BwJiLfkjTyc4z3lFoJR2tjks3kzqShJrzH2wLQ
	 b1R1VXcrYjBnWbG/FRGCwHJIc610t/aBFE0IPQ73ma+qQ54+Rsk13Zr7kLUVUaXkuZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
	b=K2DlR/GLyp9tDqNhKwxxVWV0LtI8Vt4ihakvQ4Rx5sgN6AnYve+awlSWsMPqJNtlBBhp
	 9mc90LuWJ+OpDYB9xL02yjdveJiBxm53f1GcyuqFmkGC3PAl7MxCkxmKpxt1DtQeFE5Wp
	 ODbNMt76ENPcRk+113P4gtrAmPoLKCEGBUtX6gfOxRwknWqHsff1/gnI7iGpu8horoDfp
	 XDvzvglD+ZelELfG9OslhikpgmNWufPol4tX7j1vNmVMg8l8n4S4Su/CrohPcbkd3i8SO
	 iVkZARA+X61iYTs9RQp/P27mbXYO63GI/5mJa3z8Fo757BnnyAa0IgjrYF3j/+q63Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkBYsGAh;
	arc=none smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D86606A681
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D86606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkBYsGAh
Received: by mail-oo2-f3.google.com with SMTP id 46e09a7af769-866a9a463d6so213458a34.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137818; x=1798742618; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=nkBYsGAh4FKIa+LwlViTa6fKLlwyJEOSFIQ19WmvQUr4gIWn0Rx3RtdyV4K4sGgd+6
         bI3iF91/31VpfN+4GEcRFDSlcEHfm4g90YVe4rGcsPcCE7njcwm+FPyzNqVfEc9HhVo/
         oNflJxsb8fcaamlPiv57rLU4hSJUcysdCCJVDaxkwcwO5nEqxi7vz86Yfq9rpwnSoMBU
         78HpJ/GUTw/kh7EiLL/jXPw0E6QFZF25U7ErNrZ7QrsfAP8CHOdkCujMOV4uvDN/Tbeu
         OxRrjJ/SrJkQdOfenNrOITncRF02N4LSVAcBd7/CpNdPuLh0sinnKaR8nTyImYLpxGFX
         kXOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137818; x=1798742618;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=exPIw12wrBB9P6R+S6o+jea+tD57LXYZV+kpIYAFRzAFQD2lreoFbkhSvudU9UNmdc
         ISJP9UpiYsdjX8/xnEqQuevVxmbTDxBYHjuLVZQ2V2OGVyJsy9V3ZSIsllR0UcX7rzog
         EkKBwdq/nYasXpOYrwsB6GAlK5s7j+YaZgF9lKIOae2W8Jk/9iZL1QWfID6XH6PNv1iv
         2I2iUgcldJLHRcyb5O2GFgICFZR6ZNFvb1TW2/9sY5pJYfOw8xDFW8dW+knKZb7utIhc
         9W3SkTxjIpTVjF6z6aEL8a5RI9ww+jkyln+/YOYmn1oZA4Z9bNDoSsaP5EivjpmwP9qf
         RVkw==
X-Gm-Message-State: AB4q+uF3nDA9TkdyBsszbhIDIcjkURh0snpGslFlvwGwxPeL3lBasdyQ
	uR5ahKXmU+YbC74ZBxypmao7iyYHzvOhArKX+d5Rxi5BOV0M2oH3ie7r
X-Gm-Gg: AZFdTZdyekELBI8RZRHPmlZK01P915HW48VBkaq1h06Ss4/zZFlgZ2zgGeeL46u9IfZ
	ZCpNKA6SONCbl7tjxW1b1AKVV3lpNT3PpGw0kYD4ek05uGn2CONqGQ7TU2Ur7Go0b6iuqSwKlYj
	ReldQuixIbMEZrLtzIAzdZVVl3hNUsZ83sB0ttbXsnVRBw+aIMvhvoFG4gNr5dVf2sfbS+QaubR
	3fNJBUiDqlzH9HymGxn9bMTEOnvPF+WLQv1HHZi1faac8gYZNADBvXv1+c7itXaufUCh00akMZr
	OySU9uS7DeYGL2bTRxJhcaGVJ1cvHMTFKd8iiNrp92NQ00dSU8xLkXi0R1r6KuZ9PJKNL9sHapV
	Kk9JNFmW55LKqPpn4ouHJ+l4TJPcBfOENoN59OBi89QGBDDU96w6yY1Vy3qn8VzZ4BFqeiW5LR0
	Z3d25LqaKdMt/z2VEYUmv4+GIcwMzZC8sezWBMLO9kS/oGUZf9g7h5ynEIcqlzYBHFGtp/QfGIx
	1j98qQEOTY/iKsXnB4VQALIAvpxC0CvBRqtL1s1XR5HHZIqJaK3V33EY6Ca02A9bK9rQ2EZgTGb
	VH+LqczBU4sRD9dNvjawK02TMx1OS+4B6bQJt+2LUyL0okt6hGpu/s8XGTXxATtpZGzb9PXauGj
	FWw==
X-Received: by 2002:a05:6830:680b:b0:866:746f:ea8e with SMTP id 46e09a7af769-86683fe0727mr5429039a34.5.1798137817865;
        Thu, 24 Dec 2026 10:43:37 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:36 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH v2 0/4] wifi: mt76: mt7663s: fix system suspend with WoWLAN
Date: Thu, 24 Dec 2026 12:43:32 -0600
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNSw6CMBAA0Ks0s2YMrchv5T0Mi0JHmARa0gGiI
 dzdiCdw+zZvB6HIJFCrHSJtLBw81MokCrrB+p6QHdQKTGpyrXWFsY0roQw0uuBxnWWJZCf2PU5
 LkaM4DiirzOQdttZcXWFsUZYZJArmSE9+ndujSRQMLEuI7zPf9Fd/j9HlX8+mMcW0yinXWXrTt
 rr3k+Xx0oUJmuM4PqvRsbnmAAAA
X-Change-ID: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1995;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=yt44eqIz0gYepypJlnr0ennsosFIGZuVGP8zxIP99Xo=;
 b=V9JMJyrFowMuOPW6+WgxeIZWoZRilA7Xw1jmgf3xv9hiB91ZTLafiXIYd715tC0BLGoUfYuAR
 jrOZh8K/IJSCyFAyVfYls2J9gvC//VVpvHGXjtveN9u9k9gLwZvqGb6
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

On the MT7663 SDIO Wi-Fi module of the Amazon Fire TV Stick (3rd
generation, MT8695), suspending with WoWLAN either crashes (patch 1) or
hangs on resume (patches 2 and 3). Patch 4 restarts a worker that stays
stopped after the first resume.

Patch 1 touches all SDIO drivers and patch 3 also mt7663u; only mt7663s
was tested.

Tested with 7.4-rc7: four WoWLAN suspends of 1 to 2.5 minutes, three of
them started under traffic, all woke up on a magic packet.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Changes in v2:
- Patch 2: unpark the TX worker with the others, before taking the chip
  back (Lorenzo).
- Patch 3: clear MT76_STATE_SUSPEND only where the suspend can fail, and
  check it only with the mutex held (Lorenzo). Set pm.suspended on
  mt7663s, as taking the mutex would otherwise wake the chip up.
- Add Lorenzo's Reviewed-by to patches 1 and 4.
- Rebase onto the current mt76 tree.
- Link to v1: https://lore.kernel.org/r/20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com

---
Ryan Brue (4):
      wifi: mt76: sdio: initialize the wait queue for all SDIO drivers
      wifi: mt76: mt7663s: park the TX worker across suspend
      wifi: mt76: mt7615: keep the rate and stats works off a suspended chip
      wifi: mt76: mt7663s: re-enable the stat worker on resume

 drivers/net/wireless/mediatek/mt76/mt7615/main.c     |  6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c     | 20 ++++++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c |  6 ++++--
 drivers/net/wireless/mediatek/mt76/mt7921/init.c     |  2 --
 drivers/net/wireless/mediatek/mt76/sdio.c            |  2 ++
 5 files changed, 27 insertions(+), 9 deletions(-)
---
base-commit: b0ffe3371ff338fd83774abd412bf7fa66740f37
change-id: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

