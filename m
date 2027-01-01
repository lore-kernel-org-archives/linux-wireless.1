Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762468;
	b=VDoCUZ+U2plJDe0wdq12ZNCDCuoTesZMHLtiHdDr5GhJWfBZXaB1GJRfNzLEUijprBbN
	 vIANwTDJKPqwaShyhhmdzk5p9k95mypb2WW0CUx1WvWUGHjEGvpQ6/Wfx08lRkZydFU1Y
	 posF+KfRW26cu6zRWf3RQz6RKyp0AO8ig1faEAQGzTHJNprPeW77l/KerArCXK2CQpkja
	 ckW/SuN47EPB9NnAp5LXX8Pzjibt+0jwXlkBsndbzX9Q7NLVf6KK5IdjT2clgVvsTVBw2
	 +AQUp+hW1p/BtAA5tfqLWJBULlk28LPq6SIIFZrVGwENZ8NB3OZeILe+FSJOW7Syqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
	b=5gC52WOOZKXLiOY0yuFO/3pV7AmfLAY99PqclaT02FTdR5925+8Gy+A2qYjEQs6rJYGu
	 GP01GB0qMd2xiyPd6Ki8vcf/iYYeUjrgKPR6gUlDKG3vU7orDbHUlWEjMDMoiIUafO+Vl
	 NiVg6I0A7EfPQoub2HGL2aJpaauu62HecadgE5lvEV04oFwBvUDab5ZhVdwRuAtmlJwG1
	 oXFtqtFEnSw6mQlwCMLut4AI3J766/aB47iuKMw/MQQPvMy/1D+uXlcDR53M7xmOC9GFr
	 8ISWoSKX7ksAO7zbNCUF4XYW6C7yGuTtlicVKgx2CY+z1uCZ2SI0rHCv2QsdZ8Bs91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwcBuS74;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B055606A31F
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 00:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B055606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwcBuS74
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3789162f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 16:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762467; x=1799367267; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
        b=LwcBuS749wzN/oAa8eqxIubHZaoxsnj+xxs7cd/r+zi5J0xJI5zzx5s/ZyBvpsrrst
         1xDFDvgIjSqWTou8taWpduc2a33rxRvw/hx6nAWvUMS/+AjyhdCgP25j1GwBO1i1ygx1
         HoqShPWSDX6y4iAcD34ERdXDgOWszCTVgnMSquihjfyYogEh8LYdL38IoRS6dNDtreV5
         Qr3q9mlrcuBndIg+Ysmw7pCGS6ye21DdfgrqDmPKJAw+Itqq1SEijTze8+BWOJGcJ2dI
         i3EGwGSJ27hpP277qdLTDPqXz1LyDY+nJg/P6/AGaMCADuMvu3/3b1BDl/4v+Tfk/rge
         COOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762467; x=1799367267;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
        b=uAWuAx2asSPtG8p027ON7yWGDpG/1KLimiObWSqkekaFCqlyq3UijucqDgyhBC0KIH
         2Y6YgwvvvwiPAsiZTXJ+BzkpuzK4137p0qwP9Xx+37Qiyz7chLUWNKYl23DaA5bld3nL
         et/VPD/yqaGeBOdT/LxLpDGyfJuKEsWww52P74vqEA7Ph0m4IOeKp1ukFvrS9jV17yVN
         6+BXmWqLqz/4hoFgT4osZpbdm75gUFWtcDeR1Gu2wcCZYV5XRRnxUbzj7Z/b2iPuK/a5
         Ffco97IxpKiVIo/37NOVIka2k5FA2ob9hKY99oXeo9LjuIrRi0wzNSetAjkvpxB9BrKz
         XUPw==
X-Forwarded-Encrypted: i=1; AL+hErFDuiRW8lik0sWpGlsuWW6dyEDzjxvOMqVqCZR8NEbu/vc/iZqJwkanCjvmdoDvLq/4049pcnkfslOeX19TnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD4BLj4bXyjpl0EeWO2KZ7BV5flLl1bQqnNmUGbPcn8drKtIxm
	csVwwOJjjJKNXWnVPkxsHMDQKt0Q2p8X6x6s9FcRVuexgj+uJPBYJTrf
X-Gm-Gg: AZFdTZeSjeTp5v0deBn4Shp7vtUJCrWfxNWIBEQpsTwoa1GgTULsCbAWOIQ1j4eTO23
	hHPvHnE4F18Azql92xZrDw29dJ/+Ciw1v8OQxH3U6VL9BcPnug3CYwMrXvaePmRlsQX42SWNF6T
	R9rpNcv9AkoQDs0PTg3FAoj1HNLcG/aM+7T7uVR7dJwADhKxd575ZNhIHNbCNyceAOhTXNKTwdv
	beTcV7smwKjGIGwpHWeLhVxLQohj6wWIOZfSwPcoDAIsjxVt4tJFMf4IYYqTtkiFLsYwS+fNtJV
	LBBKDi/hVuSvEdm9AJDE6QhcSUwD8ysuXG0WmQVvAKS93Erb2sZqCnJMiDe9xEgJzWgamsrRw37
	UyiEMfdXfg3RvfmzpJDi0OKRR4xnodtQDbzb7DS3NdUygSDuqRF3zZchu1hj3aVQ1fIGQyMhMfD
	0ER8uEXbC5Q74cflDscYNnclE51w22qhO/aE2vVAmW6N+yqfiF0zt5fIhLGNoLiBsYr/p5gNjVP
	x3TQABRAfFvUeoPqZ1fQG/klcjtxFR57Wb+CQvYWZkx5PNImp4QhjxuReeUTsZSU82sxGJsZHC8
	Ofdur6b5TL92p3y/VBS8TQfKduzeJPpLBptlsxJ+OVQJC8ac88D3yYia8LonNTdrPJrWEnt2W00
	r+pk=
X-Received: by 2002:a05:6000:41c4:b0:4f1:532c:4822 with SMTP id ffacd0b85a97d-4f1532c4b58mr29017426f8f.17.1798762466533;
        Thu, 31 Dec 2026 16:14:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm79368295f8f.9.2026.12.31.16.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:14:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:14:19 +0300
Subject: [PATCH] wifi: mt76: mt7925: use GFP_ATOMIC for NAN notifications
 from MCU events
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-mt7925-nan-gfp-atomic-v1-1-f2893bd95d79@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWXcSRIvaq5guEAY7TUQD2JgY7
 y7a5Vv8v0OkwBThVewQ6MeRZ59RPgowH+1HQrbZIIVUpawETqnp5BO99ji6BXWaJzbYKqqssI1
 WrobcLoEcb/e3f/8d1+FLJl0zOI4TSROsGXkAAAA=
X-Change-ID: 20261230-mt7925-nan-gfp-atomic-86e3d0d7a6f4
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>
Cc: Stella Liu <yu-ching.liu@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762465; l=1998;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=AYX0Vb0K5SbOXwflxThhKHq/yrZUACWmN3det2+YCog=;
 b=CwC6L57rZMka8HreKvhSMxCU0txUefPEGHepF/XorlvMLmdOxCbk7qXmYeA10THSce8ZnP2+b
 j3nLfhm03b2Dz/Fyb6CSVREeTJJ3B/PQoW4VEEuP9VQeNvqoEZxt5sQ
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

mt7925_nan_handle_dw_ind() and mt7925_nan_handle_ulw_update() run from
mt7925_mcu_uni_rx_unsolicited_event(), which is called from the RX NAPI
poll on PCIe and under rcu_read_lock() on USB. Both pass GFP_KERNEL to
cfg80211, which allocates the netlink message with it, so they can sleep
in atomic context.

Use GFP_ATOMIC, as the other notifications from this path are already
deferred to nan_deferred_work for the same reason.

Fixes: a5487a682406 ("wifi: mt76: mt7925: add NAN MCU helpers")
Fixes: 0ed6ac64344e ("wifi: mt76: mt7925: add ULW event handling and peer ULW update")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
NAN must be started, so this needs a privileged user. No reproducer was
run and I have no MT7925 hardware. Build-tested with LLVM=1 W=1 and
MT7925E=m, MT7925U=m. The two lines are unchanged in mainline, so the
patch should also apply there.
---
 drivers/net/wireless/mediatek/mt76/mt7925/nan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
index ce2571832c..4fbf4bf8db 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
@@ -476,7 +476,7 @@ mt7925_nan_handle_dw_ind(struct mt792x_dev *dev, struct tlv *tlv)
 		return;
 	}
 
-	cfg80211_next_nan_dw_notif(wdev, chan, GFP_KERNEL);
+	cfg80211_next_nan_dw_notif(wdev, chan, GFP_ATOMIC);
 }
 
 static void
@@ -627,7 +627,7 @@ mt7925_nan_handle_ulw_update(struct mt792x_dev *dev, struct tlv *tlv)
 	attr.ulw_overwrite = evt->ulw_overwrite;
 
 	cfg80211_nan_ulw_update(wdev, (const u8 *)&attr, sizeof(attr),
-				GFP_KERNEL);
+				GFP_ATOMIC);
 }
 
 static void

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-mt7925-nan-gfp-atomic-86e3d0d7a6f4

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

