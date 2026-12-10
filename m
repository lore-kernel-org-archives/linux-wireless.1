Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861810;
	b=ybZ/vDK2aC4NIb63/1gYHcIbVFioOmcWU0w228ijTdDDYvCVsoXmh7bVg2RHMk/3S/ft
	 3+2iRVksg0lgWBltUe30XATU+ghTgkWrFYqYsUh+F2c9lg6nI15L5lo3bfmLX941M+3uw
	 V8jf8edBS3clzTGmSoj5fNfii/WCy2ZM/Plt/IjNWdKkfg2f3IbR7EcqqRPnkfwhkfH1j
	 IQy8lqMTFms7RFNNJ+qUz8YdvNo/pD4lQ5/DdLU3bhq2SfmnC0H3sD8JRhv5UQWb1XLXU
	 Zliulz0mU9aprTqHUbsZeBhRwXrJ6E6X84HGc33v7mYW1Nj/oO09Yr0Ex+SWczdsi7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
	b=UmpL9GG8/YN19x+RV7yvyC58Ldpkea2qygDkBPFwhigD1+m+G8uLNYwIOrvzz5G23bqv
	 rIZKIkAd59V6Sexh7oD559sWxKpQp5co/QXbnp45cNRGrOXQFUVgGV6AbHNhoh4rf/U8u
	 15QWg6icIIYBBOueWsCIowGDBbNnn6GYFYZWOq2XSoxOKxqmf1t5d3P0vQIoEOE5Z/xql
	 Hk98SEH6qBRvu5KSFvMCFHTpH9xKG64Js2MI9pObxdCjvqBOWHSseYlZ1zysdZvyCrc2+
	 iJNggms9cQ/xc8fgy6DRmzLSivaQTt3/o5zT83uHMfYwXhrLqzRjLOEieUWqWOi4ncw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhT8CHZH;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB5C606A69B
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB5C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhT8CHZH
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so3328280eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861809; x=1797466609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=AhT8CHZH9hkJnpA5QOZEClYSw/WL2uieMFkNnbJWIBSHbIuoYl/RIuvYNlQRjEzHTV
         nFW715cdVCLfIB+kw2ZCfOqe2XVbGEUqZLSTwzyVWc6MMsQcuhwJbcLNb6iNt0v1jQ/b
         maTNrcuGcHTbUCf2rbp0YUCBNNpHoC6ItwVVqfs3lu+4B5Hxo0g6pP0prD95HIcmA9fv
         ebbcQKwBfl66ML4ygMx003ROA+JkqQ+SCbyzcGxfEMWTc0aMSCABtfLKr+Laby6Pt9ar
         2hcB8ntN8cMG5y8xsfi/MxoMlWaI8R+o0y011T5tusCUxTYQqpKx5XcZeUByrQYuJlaq
         ZCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861809; x=1797466609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=FpNtJ/8SoxLY588udLzthGx19VEKLiJ9jfiVDKvoeVM+UXDISJB6mbqawiEFgxzGys
         2TwUCUX+rFkprLaJAxqtpf+ibVIX8aupFs/Nu0ZfEhBYOXVfni4HyfWOGRPTZ3rBXQAR
         PGMwH4VPjxk3oHelTs83DSWxtfCZLhkez+MS2KHyYSeK3idQjtJk92rJKxe+JBN5UhzF
         kNKhhGpuBu7OLcYtNUFWzarJ7T2SU648M9UR8tf1UhsHsuoYvTk269M6bzFyWZC83pah
         MhhcuQ/i9X/Y2FzfcFSzN3ZR7JqCL6PuyxihtGYa9JlTkcH+EPaGHlD4xDLeiok8tXth
         8xlQ==
X-Forwarded-Encrypted: i=1; AL+hErHep4k+3Q/0Skhu7kbPfJNCRR/d6+W1Qv6Nb4l3RoR0K6ybjGjEDAGH3JvsGDwQdMuaqgjlnwK/4HQLp88V1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtI5SXi1kK6GOA/C9QEr/iQW+04WsZ7egntebW8lzyQ3qFv0wz
	4sW7mUAe0/ov8RqOu+6a2wt54Ndx0tAOmLaTfbY2oW7y4xl/he8P2qDR
X-Gm-Gg: AZFdTZdWdHL68NAJoZ7qL9oYb81U77T1TylTfnuLTDOp+ofgPPPa2YAu5bZ4tPKVpj7
	oL0BlZQgN2x8oVDZqgyiM+efV6ijlBtz9VxVn+v0rI76MUMwcHww0TaYmhO6h3IFzi0WBgFkt96
	D1MNp0v8DvpSFTBytNPXMA0b40W0PiU2QH5+Za1hD1hsAkB2hRwKwdUS1UhwRBq0brWwJJjQnqq
	wki4eTaS2InS+mFBs+TzpYcwqXjGPAlE8HJfsphMB+cSdsyzuCp6B4AzK/Rr2AcshkDDyL50jX7
	SOfuJfTMxWTSobWBg+KDZA9nGQmptD0PI+D9y7P4Nc1G8wWUemAy28hQellEnLXI32v6BknZxLs
	VnMe66cd/Uoz1RDgr4mw7JFSHOrQ2k8dujS5qiCC6LiTWeONUnf2uiuwPUo3ZGUItPhpVEE/1yr
	cNqOl+dRrKvdekB3cBbQCjCvnjeRJmqeUvEVGiEVUqBGlEd6UqLTiZUJMv1qDUTNC7DD+4t4u1c
	Vd3by+9ZiV710mTBNZALqMvbK/mv6hqu4L3t9kNHlJFWcFNQx9W18a2+tQC3DQxzbs3gCW4WuRX
	be6zKcB101izLHx1Nkit7i94NaOSUf6qFpWr2wpyg4Bwu39GDafajLMxXSo+Npa0Cz2SK+5872v
	a4tx5ay/cDx2TLEYGNBbAtVVrmwQoD8jRn8wNJzH+aGYuOKTCYEzj27vmRn9vNm5s41fU8nDMaZ
	XMvdWSyL9nem/KfURJEiKeL7M=
X-Received: by 2002:a05:7301:5403:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389bc566cd9mr3952236eec.36.1796861809358;
        Wed, 09 Dec 2026 16:16:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 7/9] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Wed,  9 Dec 2026 16:16:17 -0800
Message-ID: <20261210001619.110708-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it.

Skip the calibration work while scanning. mt76x02_sw_scan_complete()
queues it again once the scan is done.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..b11a11f817d1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -47,9 +47,15 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	mutex_lock(&dev->mt76.mutex);
 
-	mt76x2u_phy_channel_calibrate(dev, false);
-	mt76x2_phy_tssi_compensate(dev);
-	mt76x2_phy_update_channel_gain(dev);
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * mt76x02_sw_scan_complete() queues this work again.
+	 */
+	if (!test_bit(MT76_SCANNING, &dev->mphy.state)) {
+		mt76x2u_phy_channel_calibrate(dev, false);
+		mt76x2_phy_tssi_compensate(dev);
+		mt76x2_phy_update_channel_gain(dev);
+	}
 
 	mutex_unlock(&dev->mt76.mutex);
 
-- 
2.56.1

