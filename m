Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470470;
	b=Xek+UpNylXN5rZy57/xMWMrY8zKgAmVhyJ4XW5cn6phgGdZPxJx52xMXnKua1CFVTZsZ
	 9Z1uhAGf0kGIanOQFi4wBrLcx5KrhqPtDT6ujD8PvCr1fIkg2DG4gbRxj26ibU7bOYn20
	 dZEIXtqfJ+LVOE2vjawtYspojZjJfYpj3IoDLpaXZyHfR/4dL0KH6R+jo8CAEQhzeVcYL
	 XKE+dUqwsWHvEQcn0RwjpUhSumnK8CwXOMfGTSqLM/2RGnJyKI/JfvRcVOttmkHuSbMOZ
	 lg7M4TBbtE25y1qRD2YGXFQL7/jSx4eORpVBuNepaJ6qED8qUY/YtQhd77TC+F6P6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
	b=wMTQjn99oUR53GnBk9vMulFuCCpn5OZ/zJPJUXMyDUWeQz1wbm3enHvO43e5ffPkys/r
	 LcoYxPsHdSvMawmJqwDFqa2NQKEyHym7R/BhZOUK5VEewDZqJ6lj4pdi+Vh53abNYJvcN
	 j3CvhfjQFjWPEzYzdCe1b6gia+a/BGMNNWvJiyfHOnCHaVdGWOQ3zlXBESMWL057GaoNR
	 1tNF24p849QOmhepGr6LFXIOSWKhd2cWBpL2O3m7sOScYU2U0uUAS4x102VUl/Fzvu0ob
	 EGs/MDi3CRH7Uphp2HBSVC4sYOv73CXkC+bUWLEN74l5SWaAE9isfgiDEpFvXIMygKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tr8tPvJ2;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143AA606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 01:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tr8tPvJ2
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-7033e26cb19so83329eaf.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 17:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470469; x=1798075269; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=Tr8tPvJ2gluUK9uwbEtI9vgDtk0eJF30m73yZNl0TLOhskIP4O2S9bWRroRLVpUXRu
         zMzHT8GaoUec9fZVYB14EgToDJCqB4VTWYYVF2cKBfT5PZ7Qxyf9knYvUPAdB9+gTDLI
         SMHwX8JQVYve+LTnT3mLkHdRzL8b22hGmyFaQ5Thvb3/bYObVazL3Hi0de8w0DUzT1iU
         ErQ9AN5vcU3zR3mXh5/0kSy44UNXQQRJiJhrr3D3cEpvGq+qaQli9H6HMXHETi/zDBDC
         +k33wvUHki8doFx+nNrdtNyzSGEXbXF5yu53pziXYxTRnb6yIyuHFXb307Xu60xu+SaD
         jcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470469; x=1798075269;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pLGWsjeW7rcY6Uj7jDD9QqZx0AgrI280Qoto5ZSIrHI=;
        b=IeT6qSOeWD6NXc3mC22W83E4av1K17oBlhM+NeZdDhTKlgiiOZLHyEcvQGT/jlo3U6
         UCct6hngGJCy/QsKepE7nIrY4dNEQ6pf7YY9428fuNqHvl9EzmCn5N3S87vQDSLV+tYT
         bmpzqkLDnBuYE/smhaJFLpkgMYM55sY2Fl9jkDkO4QpkRibnCTZAFBCCJjMkgT5MFBmU
         +U0ZeMAtLhJL0gMft2ltL5Ix0JWOm9ziTFw47Iiq+0XrSCThB9/hKzNCRFzs8KykfomI
         B4JVrBLmzfqo1YjpZEs8LSDhda6mxXzqufl5RlTKRkQMfNymwzYjIwk3GLcsli8eaZHr
         zK4A==
X-Forwarded-Encrypted: i=1; AL+hErEDPUIW82R7BXnsEpG0F0PcwlgAnnSCNkHP1ATlHMEfGZKIgpRhiP4dnWgvYxDOG+BN2QbVeMKG0zD0FqCGdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLdxeJAYJ7ARA3yualNISiGYfL4gRCh9kPUkbZfhLyiSGpN5gf
	f+JcDkhBcL/RMdJDHJcuELSkGgK23XBH7IMBsXJk1Tzo2D2R1GYrr1Ww
X-Gm-Gg: AZFdTZcmliIYvvATkfD9ZjYcIkjqUE4OwZ7e8w3Zr1pwCUJiZq/8m50U00mRMMmNm7V
	f+10q0FDBfB+Fu8DI+ISpP8M4gn0XhTSyAd+EjuAW9CNRgX0UHo4fY258Wxj91PnBgCldU9ycXd
	a0KRGz19FDkvF4IaHFLFxho26CLVg1/hHKt7uyfR1p0IyKbcSRAZRCPu9536FbFJm6ig1oZISI6
	vftxJHnfXF5DvyuRioPGagKqXYulAJfyW3iOffrBKPQSpCX5ipJZ9EDf3fWn4M29D8oDLYbeLYZ
	c9v4w6Kj4wWS801Dr8nVvBWJjj5sR60hY0NO18J29D2gESQ1AMpyTwZQ40eCJWVKSG9H+yi938u
	YF0Qhz/zT/DWDrTcfQy7VNDXvYX+OKq7RPu8H9m5/FVlPN8R1XE6JcbAFss3r+iw97LjbuPdEcB
	LI2ff0k0WTdYNCyc49Nfoif2Ct2Arm7ZOWEl8rKLqMNVkuAFyZ+UXrq327biwsq9ejSpNnPfaX2
	FYUKFkUl7Pfxus4TPMFqmK69aDn26DfvM1/MfOdB+rf3uPLXnJ48Lw1xwTqnyn1r4+U5X5AunbR
	cchZQ87P7cARpPXzdec3FLNFYm8GjmlOQu0XY/jSZfbbWA==
X-Received: by 2002:a05:6820:824:b0:719:1803:3134 with SMTP id 006d021491bc7-725d55312a0mr312076eaf.17.1797470468985;
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a9568sm7073086a34.16.2026.12.16.17.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:21:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Wed, 16 Dec 2026 19:21:04 -0600
Subject: [PATCH] wifi: mt76: mt7615: don't update the regulatory domain
 while stopped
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
Message-Id: <20261216-rbrue-sheldon-upstreaming-mt7615-regd-suspend-v1-1-8d3cf7622224@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBuwSjvsVcY+qo01MGtJ7BiId
 x/sXeBdoCRMCsFcIPRh5aNAMLYzsGyxZEJOEAwM/eCt7R3KLI1QN3qno2CregrFnUvG/Xx461A
 oJ9SmlUrC2bk4jtPkF7tCZ6AKrfz9f8/Xff8ARB4TQH8AAAA=
X-Change-ID: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Xiong Huang <xiong.huang@mediatek.com>
Cc: Ming Yen Hsieh <mingyen.hsieh@mediatek.com>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797470467; l=2942;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=+eJ9SMyOt2NH/gdN/a0Wrwm1pBMSIst3+Q8C1ADNOts=;
 b=Lalq599LDERebkb3IAF4k19oMC0f39qYbQEpSWx+X8hp3ENTKAG5GlvmPYbiljYxG2rYnF6O0
 E5XSWwytLjUBBKqZk4DOLzMXOdOn42WIp2CYV/ErwouDQhQDHhuGw2j
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

On system suspend, cfg80211 can call mt7615_regd_notifier() after the
bus suspend (mt7663s_suspend() on SDIO) has put the firmware into HIF
suspend. The PSE barrier read after the first rate power batch then
never gets an answer, and resume waits on the MCU mutex until the 20
second MCU timeout. Skip the commands while the phy isn't running, and
send them from mt7615_resume() as mt7615_start() already does.

Fixes: 14a7ba034fcd ("wifi: mt76: mt792x: add PSE handling barrier for the large MCU cmd")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Tested on an MT7663 SDIO module (Fire TV Stick 3rd gen; v7.4-rc7 plus
the stick's platform patches and our other, unsent mt7663s suspend
fixes), Wi-Fi connected. With WoWLAN off and without this patch,
mt7663s's resume was still blocked when the 15 s watchdog fired, in 2 of
2 pm_test=devices cycles; with it, 3 of 3 resumed at once. 4 of 4 WoWLAN
wakes still work, and a trace of one showed both commands sent from
mt7615_resume() and answered. mt7921 avoids the same race since
d0a2bc5fe712.

This patch was developed with the help of an LLM coding assistant.
---
 drivers/net/wireless/mediatek/mt76/mt7615/init.c | 5 +++++
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/init.c b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
index e6685c51fa6e..9e47d09002fc 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/init.c
@@ -350,6 +350,10 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 
 	mt7615_mutex_acquire(dev);
 
+	/* the firmware may be suspended; start and resume send it again */
+	if (!test_bit(MT76_STATE_RUNNING, &mphy->state))
+		goto out;
+
 	if (chandef->chan->flags & IEEE80211_CHAN_RADAR)
 		mt7615_dfs_init_radar_detector(phy);
 
@@ -358,6 +362,7 @@ mt7615_regd_notifier(struct wiphy *wiphy,
 		mt76_connac_mcu_set_rate_txpower(mphy);
 	}
 
+out:
 	mt7615_mutex_release(dev);
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..9c8b75ca1de2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1334,6 +1334,11 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 					    mt76_connac_mcu_set_suspend_iter,
 					    phy->mt76);
 
+	if (mt7615_firmware_offload(dev)) {
+		mt76_connac_mcu_set_channel_domain(phy->mt76);
+		mt76_connac_mcu_set_rate_txpower(phy->mt76);
+	}
+
 	timeout = mt7615_get_macwork_timeout(dev);
 	ieee80211_queue_delayed_work(hw, &phy->mt76->mac_work, timeout);
 

---
base-commit: 54916b1cd6f675f1161025f314e1323a36ff40da
change-id: 20261105-rbrue-sheldon-upstreaming-mt7615-regd-suspend-b55a33996c1f

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

