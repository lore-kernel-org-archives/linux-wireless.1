Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051350;
	b=YyZcWEAfPRv7ETpn3ipE7N41SlDLN0+YovBr8PQRb5eYRHn2YX1/0kCedYjLRDZZp4Jt
	 H45oGMVTQF+0+HlXOWjraU5isC9u+Uifas8yipMaqv3eImgd34jKNp/btCIhebD79k0NG
	 gPrxhDZiPVYRYhFT79vg48PMQ3nxyukH+/729CsuXaL4BxW94qkpdo08bVwuDjBO8JDil
	 UmOHUqcTVmYZgLRq2XcGGX1AHQEQYNDaZZjxLMZPKZ7QzNpapKGElvD1ReuFz90nG+wOS
	 uym8XtIShFRn3NZcdrAJxF7t3GhVcXqW/O1YjTe3cBb89XLXWSgwYGa39XvnVX0zDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
	b=di5oB+6yaF8ohvvotRHg0dvShbnldooIOUgk3OHOCbLvoHz8KGlKv0656dJl34r0LVTU
	 OCsSUndlAqnEs30+asI68I1D7SOl4nFujDvATS4Y8qz1hPBlNGMkkFMTl3vjye3MXvNKY
	 vcosQSJAh3KMH/y7JgQNbVwYPeDKTKyzlKm9C0Ub44tOIKNJpMPQ/rDokmG+iB6LUBBq5
	 T7QjFHzd3XlmR/k1Hf/Ebm5NVn7m3onIBi6QmlORhF2G809WVkdhLEaVqsTFKubXaNep4
	 wkSRTxeVLDPjgD1+TmS0/wwjXtnsPxEVfHqNbYSRXQf4g3++u8Z9JzF6wGMkHA+OkRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWXO5ELx;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0916606A68C
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0916606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWXO5ELx
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03eeda984so9224605ad.2
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051349; x=1797656149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=nWXO5ELxiN+VGD3NoFFCimPxkNPnKnV5aFHsIm4JbD0roABVr7BPt6sN1s32hIsxWy
         Oh/dj+pq8dV9QXhinUQ5A3eHjCWKROOjELm4unuVPX+S0gbTIdmnFWrXDANuZwdw5kmq
         3IO65GBSjEBVmwwKN0AyHV3mSGn2/i+4kiZYllQbApOOWoKmCBxT3wzpaJSzEAhlHhkr
         wRRg4noEOr9xmvIE6tca5NgJT4KPDZCY7NcmbWy8dJuYSNPLk1DTqgO0ZpbsMkHTxzBA
         MohwaePcryYbmSsvvrxNTaWkVdSyBi2C18//LFcyINHR59p/y0yMP04eM1IChPam6c//
         u/hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051349; x=1797656149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=diASjjddd9tt0e9/29PYAcrUOI1u3XMT84OjUpPH3kA=;
        b=R0UYeeE2RfwTx7G+bm9EDPptcpDQmIESKcLm5KEE6eC5shQZJ2iGLGgnqkgSRYTx32
         cDoj24irXkXJaPxrYDcUjIbCzIaBorSyBOFr2IIwfnQ20QNazesFtt8l0PyR80mtpOZH
         +aHgiT8m3rNdfBqzgeASxtH3b9v2vNGtLGlTchM+Ll4Gyp++l1uz3F/sNO0kSnPLKc3q
         JumKW2kBDVGQHVojj9nQ9TglkEbh3IaTA334C0kkDW2TkbUA9BQatY2GlPOf7GLuDJ8c
         tEX48BxxXAtutXXWAMm2T775m+zbi7aICsT6yciTdWJqpJV8HHGY9CFOX1NOnTmYOCUJ
         i8ig==
X-Forwarded-Encrypted: i=1; AL+hErF3ckxmaNRhM0oBZZuWonst9s//wsfvSRnmURjIR9XpLVGUGxpaPZb2YzLMYhVbmAXKYKcKb+7BnFPAiXIuqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8Al+js2k7xbPvmUgBkjzDv/wROnEnOe1RJsZHtus5DVs1kyNf
	Wky0MTahzbF4VgUghRq0jpWaqEynk/wzgEnmFiuB7Me7C+ci0bqSBIBw
X-Gm-Gg: AZFdTZfcB9hrqdbuU3e5BLDv70q5poMuWqsFVUsv1vR9nIJd0DKXjq9VmzFEqteJQos
	MRf6ioYUWb+MFdnl5xaTx5fhS4huTGaNkg3aNvJFfqc7aNhC9LKb8B0TrjaxhybV2wuFsmuikJw
	gsk89H0sNrsFffJWLdNqZHKNCdS4GiNWoJFFanYeQ/RpLvCUYmkM32QiUzGMVOiTuHZduphGBqa
	48ppp4T3HeFlsEStpOFdSR6yLCURdXmshGSNh8DHRSL9ncA587n8jjUqgoasCn5Ybw8m7MYxwBQ
	0O4mOz+dfvpnpToGcO7aXRrs/b8PGcfVWC1sTE2LzmJuZwnsIfhXqt20fofLnkXUhvvb0ugRe0K
	99sEGcw94MnKY7PEEMvOuSkRSbP/nrdm7CsPVl/Lqorz9C6FURnL+zowlqTdHeiss4IWWMUsbBq
	f0y7lbSTXPd30WSAefcNUj6kBqMp/NCHW5hEcqTPIriGwY80ijXPdW5ZDhWA8WyTzBJunIOPkOC
	bn5O5q3xv/h2tg3BTt1shM6GWSHWX1nKyZS3Zc66IEl2yuVL2tvBzDLTZbP/qWrA95Pjv3zvqq0
	R+hLME0Fy8APrNlQvNzUslmNPHbPY9rf+NmjvVzmhPxWDPf9aCs/xhOL9MLF+TYxZy5JpRpczBx
	vgXWA1/bJrBPApd8EJX96nhsmQbDOY/jkP+ryXZ1TaI7Y7d1VRvueF9CLLfHrJ7tj+miGhlc0pZ
	uvyJq//OsRENKOpDhY2IVBDPRxYDeGM2yqRyV9YuIBwRTdiIbJ32og7/sWhNE=
X-Received: by 2002:a17:903:3890:b0:2f4:659:860c with SMTP id d9443c01a7336-2f4a92993f7mr101715ad.12.1797051349189;
        Fri, 11 Dec 2026 20:55:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:48 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 10/10] wifi: mt76: mt76x02: do not send a CCMP PN of 0
Date: Fri, 11 Dec 2026 20:55:27 -0800
Message-ID: <20261212045527.1437149-11-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

mt76x02_mac_wcid_set_key() seeds the WCID's hardware IV with the key's
tx_pn, which is 0 for a new key. The hardware sends the IV it holds and
increments it afterwards, so the first frame encrypted in hardware with
a new key carries PN 0. A PN starts at 1, and a receiver that checks it
drops PN 0 as a replay: mac80211 counts it as RX_DROP_U_REPLAY. The
first unicast frame from an MT7612U AP after each association is lost,
usually an ARP reply or the frame that answers one, and the station
waits a second for the ARP retry. The software IV path takes
atomic64_inc_return() and starts at 1 already.

Seed the hardware with the PN after tx_pn. A restart, which reads the
hardware IV back into tx_pn first, now skips one PN.

Tested with an MT7612U (mt76x2u) AP and a BCM4331 station, WPA2-PSK on
channel 36: the first ping after association was lost or a second late
in 8 of 8 reconnects before and answered at once in 6 of 6 after, and
the AP's first unicast CCMP frame carries PN 1. WPA2, PMF, SAE and PTK
and GTK rekeys pass with the MT7612U as AP and as station.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index de6c7be49ef1..63210b4f2f63 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -123,7 +123,8 @@ int mt76x02_mac_wcid_set_key(struct mt76x02_dev *dev, u8 idx,
 		mt76_rmw_field(dev, MT_WCID_ATTR(idx), MT_WCID_ATTR_PAIRWISE,
 			       !!(key->flags & IEEE80211_KEY_FLAG_PAIRWISE));
 
-		pn = atomic64_read(&key->tx_pn);
+		/* The hardware sends the IV it holds and then increments it */
+		pn = atomic64_read(&key->tx_pn) + 1;
 
 		iv_data[3] = key->keyidx << 6;
 		if (cipher >= MT76X02_CIPHER_TKIP) {
-- 
2.56.1

