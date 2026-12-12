Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051340;
	b=xFpkoKo+vqF0Mljb1G+VFapjOiqIshPlascMGrL/7nuvOsb/OFmYOsCkVezCB9Q6ka+V
	 GiOIm/NLSQeNXDrl082D3a3gb3XB8fQpwqYoHsrYfURwyYxrNH5ZrvyLdRW8Eciri3B9D
	 zwntagK42Xkjx71xk85PWnp8hRAaK28RlHCIcSci3caWKMGbTyqQH6HZHBk6PCnQnvgQb
	 wTZ6/DinaykDYIdOI/ashZPN1e0ZWkQpKFfmMme9w+NUsufXCc6vVcKClXhM2+hgowtXX
	 RXQVT10CuIGDxzfQynJvYgwiS3XLV03EEJ6wylpfgqtiHbuBkycA54nQtwNVBCIRexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
	b=gO2IYQQ1GFHeB/r9F481JcMdEIGFnN4RQNfF5IDhnRA/e9dL3IdomzuweAi3UMVjkRIF
	 MNOiNttsPg4Hr+jmut6ECAxZe5msickVOS616xhYv+PPKW9e685A0TGR6e+iVeltlje4/
	 H2Uwo0hs0/WVFcL/L98ciech2hPv3olA4cWwxJxrNE3t4eTVFQMzi96Rh9p0n4ihT5ekJ
	 pJFIkhUpf2EL+r/ahEcPq8KkI6NipE8zZg8O4P8YQNoXa882bFZhD9OtJG6el2CsoKXhp
	 6h3bB0kRN/iIF8fYG8vn3QD9KCnMsyGiJob5nrp5BQs/hruY8xl1CKIMVjtKfARw/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aP2LTyMq;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BF4606A680
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BF4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aP2LTyMq
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0918f9e6cso8011995ad.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051338; x=1797656138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=aP2LTyMq9ohIgeqiZ6xTr3g56blmAXNGdFQk6B3FIahEy8enTXphJjHV7LudztRikt
         oNaddU66NsTp1T0ravRoGhA/yzXF1VkWmL2mIot83ONmULbFdnIlZCfN/hm6ww++WJs8
         tO/pGOYLBTM4ptSEWyfiDZxxynbknTVze8HPq9337h0OhhbtoKqNPra+21qY75VTUV6M
         CeyyEckFHvYCTLI5QzswdDZ+sv7/O3k93NrmfbMzkU+yXgvS4MyqB6I3Uil0VXXZht5P
         MkGmEGY0ekA56HDO165wDRLm+Hw8sU8ZZ5OzAtphD/MgiU7aMDW14zFYsnnGqpvQRVUL
         FZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051338; x=1797656138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCPosVRSpyVFeRVqf/huSspmexjMKOGt5E2kzEfEPrA=;
        b=WehWD6BMZ6THSWr2sPaj8humrCg4692X35uCesVbXv22ECwNe0+tgbv7LR7/oQJ8x1
         bdR3ZsyJCcFtQLMsQFoaGkrmEH8QPlRbC0mGJgWO7qOGMc3L7vvwkKiA37fwPVuqGfJ6
         ktHdrfXqwDPH7L8/9JqWw8fdPcK5CelUkJvb48M626neqyCOBuqwavF0/SsahJHKxGx8
         NYBOW8i8NqpxcFbwCy/NRo7/tpIXXP5O/aGREipg/ZbqwjL+6n2oZS9TnSZNgkOXJ2JM
         uHS0GwnbHoPHeXW4aBz1Nt7R3oKit6GT0CSmJSowkKWwIiiPI0dTlbURgevrHa+eMpXL
         +/jg==
X-Forwarded-Encrypted: i=1; AL+hErGaJ6gkvLVsYEeECRCH598w0HGC5uXDjElhW59c/+PMwPy3cH/D6APW+4HEu6+hWKmPRpLs2B1v6Fy4WtZzPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uECfmCJAOtJOsViwfswXLOV+TfpuqcMlDwN9E5Ql21mPNv927ti
	9d6uCywW2s/CSb/CXRvn/4CU4HITPAe4kvMDJzQbG6Fz/lNDxtmyFE90
X-Gm-Gg: AZFdTZemt9kLgqIdcAnGA57wPw0IsHKTjqG0Uu4TIZaZxDUYBcYTqtohzvbBMXNhgYy
	MDgffCUpwAtmfb2EnbvciDOg0pnN6x+JcnuyXECwLH1SVNGKEL4x4KAI4HUJkNfghVXGV5UV4US
	+GCRSpq/R7C2pSMasuH74TCA09eYPWIyXPtGA/i5Wt4Js4e2NxLboTSlSKPZ5eD3ZCDh8z8Q1tw
	HsZdX5yjqL0U6HprKwlIHB7+V+NPArqV4wFvOu8sm2RoANrP7plEcrdl1xI7rueBumeeXNBC5EO
	/eu5tqh38WR54aE0HLxKKZc3c5VicIkPNCu0281JmHKc0D8NbYaMSCAl7roVXmPk6CYZbwEGUIk
	/QDxAA1EV/lHbCdS1zMUXrWMDlU4F/rAbLpzW9+NjLBlLn3+LwSC6PspNsBpxUM3z9QIiTcXTwk
	Q2e/haR6RQt9Xnvtihn/TTgA+tm1A+ysuyJn9600z07vqvvtavR6RrXRRdvdDFKf9rB45t4d2Y2
	6N1eeCirkAjqMMrkD/PXTse74AcqEJ5UnZMIf39wD5pdexJcajS0ehe5Wk2aJy1Pe4Vgw/HDLTb
	xVvkxvsgdYEgPQKxIlWGeTLyaAodaRgyXUUk+7/1niJHVHkE0T5QXvJ/fVEV9O/wWmtGkT3QEhK
	Jn6L70+md1MtReb4ydIzZ76klRi1yTbAQezm+40f3hvC1YWe97llAU73kOoGadRy+E2A0ynkumB
	DdTyGPHgtyX5+E4S2bW4nsywLJzCBmdbWIJ7G411nZ//mREGBAGxSQWkPq1gc=
X-Received: by 2002:a17:902:dac4:b0:2e9:7dda:bfce with SMTP id d9443c01a7336-2f49f59736dmr5718155ad.74.1797051338421;
        Fri, 11 Dec 2026 20:55:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:37 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 02/10] wifi: mt76: don't let frames with a bad FCS update station state
Date: Fri, 11 Dec 2026 20:55:19 -0800
Message-ID: <20261212045527.1437149-3-rosenp@gmail.com>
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL), and mt76_rx_poll_complete() passes them to
mt76_check_sta() like any other frame. Even when the driver doesn't
assign them to a station, mt76_check_sta() looks up the transmitter of
a PS-Poll by its address, so a corrupted frame that looks like a PS-Poll
from an associated station updates its RSSI and inactivity counter, and
in AP mode makes mac80211 release a buffered frame to it. Frames whose
corrupted receiver address matches the device's also count as BSS
airtime.

None of the contents of such a frame can be trusted. Return early from
mt76_check_sta() for them.

Tested with an MT7612U (mt76x2u) AP, a BCM4331 station and a monitor
interface on the AP that asks for frames with a bad FCS, under iperf3
for 30 s each way. Before, all of the 24227 bad-FCS frames went through
the BSS airtime accounting, 2 through the PS-Poll station lookup, and
1431 of 14936 received A-MPDUs were not charged to the station, because
a subframe with a bad FCS came first. After, none of the 23177 bad-FCS
frames got past the new check, every A-MPDU was charged to the station,
and the monitor interface still received all of them.

Fixes: d71ef28636e4 ("mt76: implement AP_LINK_PS")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 92e29c089b99..e7c82cb12b5f 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1485,6 +1485,14 @@ mt76_check_sta(struct mt76_dev *dev, struct sk_buff *skb)
 	int signal;
 	bool ps;
 
+	/*
+	 * Frames with a bad FCS are only received for monitor interfaces,
+	 * and none of their addresses can be trusted: don't let them
+	 * update the state of a station or the BSS airtime.
+	 */
+	if (status->flag & RX_FLAG_FAILED_FCS_CRC)
+		return;
+
 	hw = mt76_phy_hw(dev, status->phy_idx);
 	if (ieee80211_is_pspoll(hdr->frame_control) && !wcid &&
 	    !(status->flag & RX_FLAG_8023)) {
-- 
2.56.1

