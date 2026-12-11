Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951115;
	b=ygnTrSYLi6S5TOm3LRHdek4WxbCX03vf10D3KL/qhVX47ZPDx1G0lQ0GdytgAvgDVOmS
	 nVOGkZ86+DzjWMGcxxKNkrHWl83iEv5xJ6xfS4MtVI+SdMls6gqyzpHjZei+rjTvAP6Eh
	 ++B6IJUU4177Rjlo4iNBhCa0aZ+qSIxbrZblNDtj+G4eVas/gatse40ux0cy4DDfuhHIJ
	 G8IckIauABZUoOUiJr+cb/jYWGwl+mDtoJPineXHgvW8gjQOJivqaqTipl8Kek3yWgIwv
	 6G+DQQQ/SYsSQfh+g0fo63e8dI4N+s2nMiCdg76AYx5CZrefM8BxbSWgplg5nTzjaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=;
	b=tVcxrwOSRda3mbHb0yPfbA5gC8WMjjcJjfHzqDsTA+ErPB0FCGWld6Bcbqmm7X7uYHss
	 yYwlEH4I7aGgRoceY2V4401E5oVZfz45sh7ZFbfINd2ZSM2CIipsfMjJPJl0E9+D3QvNN
	 xmcrsNdPURtAAb3yaZoplq5Tk4nEMJIqpfnX6ekD8YInuc6KJpdbNlmMlDDmisrBVMOYb
	 LCepEbj9CAQCX1oCoOe7a2vFVLOTk8Zvsi2QP5DvPT+AzH2He0uEwIfLEkO8LcYIQ8SOa
	 oQsi6BvO+wvPcI9tlSnCU5bT9gT+Xl1ZBEpmZlGZTbKVB/Bx32MW4VsttrPca048g3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl3QcOKp;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5215606A691
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5215606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl3QcOKp
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14e15a4b4so39424a12.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951114; x=1797555914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=;
        b=Zl3QcOKpJK8jlZOp4rXnwgad6urysOlpIt/nvDxpEsJib4i4xDsHz/mP7HxNBw4KAe
         IP6CigVGJR/B7+P2C1wwrzjHG8hBdzXE0s6jBW3TgMowrUKuH9wb/+AQN6X09AOijf1A
         5dsvy7WFqvawpInxFs6YBiJWPsgzXCOjfzolsrRmRja3zr/EvnDwjPC91caLiPqzsOjM
         Yw4agwdovGW6cig2WqTWeGknXVYt1GravE4QrZbYdwK64khhT2DcOQTBU23IQ+SOpmvp
         uIaVzbmE4hcWqTa7RzwfuSbTWbR7CdMmn6ZA5dmiRm36yDLx1lMh63pD7/ZUo9SD2ImS
         jSlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951114; x=1797555914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5kVuTZtc7tIiB96rGU3AzYh+whRSd0x66HCqC9b90U=;
        b=PofBuJzx9ZxnTh1Uo96PTomPtgU+LfDVg22eYcINZw6r6nC+pvmR6sGHtZY0nuNFgc
         taVpdeF3uKiZ6Y89sfBAzG1lu1+317cIZadvpO/AaRwyhuVCfsZWlJ7qZk+YD83D4GLB
         ds0W6OEmLAH4A8/DAxsR3jOSnoX73juemTJILNVLAeLCsLmCNs+uKhaYa4OdyTUPt96i
         0IB2PTxk5Urdjpjf0XY0v3ifSxKucIaiOoVhhkuJWwDpSPpiva6+hH4uunNJxs/hhl0P
         HNd9R3aRFAlK9P0zNIgmFqirCKzxSIzzMejXZ6r9pglHj+sCMfkvpOgMRqToRiCYXwkE
         BUlw==
X-Forwarded-Encrypted: i=1; AL+hErHc5Y1YRSchsYELmbr78qgeNgaKwIrSUXF+wqrrQm5uuNuPs9HC5lpaCNfljYqtY5t0DmzOGfrOQ5TBUe6zAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ovBQyZ41c9kwkEMdJHU6BZQBB/1J7t3VcuReOmM7XnEHbXZxP
	YvUcZ3ub/DqUx0W7Meo+KdyMspdfQbN62LOgL1TTiQt8Y2LlvefW5GNR
X-Gm-Gg: AZFdTZfyfj2VlQ/0FzYV4s6aI+fBuTZ3L5+sR2YCIhr1Lsm7XySRyjAidGOUJ+bc/74
	dZo7Lt8zxYGDV7T3g8FA8bnEPKAf5Da03FNHS6Q5G8rD/jnUnv/OEB5vIB5SRcS7qPf+xlVKUss
	KHtH4bFdT/2ZkTXkBEVMYIlKs+3BjTDFkf1pQ3BpQUuOtnU7XMG42qxKCN2FLsYyCrNZZKmdugA
	T2fHba9+EJAZbOrv8P/U8KCos/d196mxJBpcNxUV9rWU4jTLpL9jDgEcI5OWhT39uLZZo6Gt4Iy
	GSIRyiZhNwjsEHqT6ONEYI6INZwMDH7DRKfn8W+AeMaIOjAwAOS19C7PmZ1i2+BSjBnY1jRwGhS
	yzqZARqY3epv0ZsUWqTpSKao8skgci0DN8++37Qq0FN6+IopWb7GCmY+V/udArgJZNJEwuM90LH
	lV8PmhdLN8fvS71WaC3MKrcBpMcKzR09sXx5s3z9klP9Qv2x6Q1KrFb6FbqIhg3FeOap8DEIU03
	pIyewMzmZqeZNcVRGIoPI/CVw44S6ZX1LKHzygKWCNFtSk+WkCHTLPtEmwVqHs7pr9HiXWD9GOs
	cQWSW4Tgsbbgs4AQaeX3mV06Txy213ndCovOgqBNzGyC3XIw8dow31wBj2ktxdjABWeDp3DOqup
	Yg2oTRoLK1noiEWEw3A2DZnUb0JadjPIk0SS4SYDwCfU4qlnVaCxVMqtcVyYahydLx0uOmerhoH
	trhxRg2+/YOKTApaHsRzu6hFLwlr5ydayTsfTmZg==
X-Received: by 2002:a05:6a21:3b94:b0:3eb:9c9f:8b8e with SMTP id adf61e73a8af0-41f346b73f6mr800017637.92.1796951113898;
        Thu, 10 Dec 2026 17:05:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:13 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 2/8] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Thu, 10 Dec 2026 17:04:59 -0800
Message-ID: <20261211010505.625785-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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

mt76x02_mac_process_rx() ignores the TKIP MIC error bit of the RX
descriptor, unlike mt7603, mt7615 and later. Report it with
RX_FLAG_MMIC_ERROR.

That needs two more changes. The ICV and MIC error bits form a two bit
cipher error code, and with both set it means that no valid key was
found, not a MIC failure, so report a MIC failure only when the MIC
error bit is set alone. And since commit e6db67fa871d ("wifi: mt76:
ignore key disable commands"), mt76x02_set_key() leaves removed keys in
the hardware, so that frames still queued with them don't go out
unencrypted. A station's group key then stays in its shared key slot
after the station leaves the network, and the hardware keeps decrypting
the broadcast frames of the next network that use the same key index
with it, even when the new group key is a software one (CCMP-256, GCMP)
or sits at another index. With a stale TKIP group key, those frames come
in with the MIC error bit set, and two of them would start TKIP
countermeasures: the client disconnects and ignores the AP for 60
seconds, on a network that doesn't use TKIP at all.

A station never transmits with a group key, so its group keys can be
removed from the hardware without that risk. Clear the shared key slot
when a station interface's group key is removed.

On an MT7612U client of a b43 AP, over WPA2 networks with TKIP, CCMP
pairwise with a TKIP group key, CCMP-256, GCMP, GCMP-256 and CCMP in
turn on the same interface, no MIC failures were reported, and pings
went through both ways (TKIP loses a few percent with this b43 AP, with
or without this change). The shared key mode register held the TKIP
group key while associated, was cleared on disconnect, and GTK rekeys
every 8 seconds caused no loss.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_mac.c  |  7 +++++++
 drivers/net/wireless/mediatek/mt76/mt76x02_util.c | 10 ++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 619b9afd160b..73d2677f9af9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,13 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR)
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..0ae32a151ee9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -459,6 +459,16 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 			wcid->sw_iv = false;
 		}
 
+		/*
+		 * A station only receives with its group keys, so unlike the
+		 * other keys, they can be removed without frames going out
+		 * unencrypted. Do that: a stale key left in its slot keeps
+		 * decrypting the frames of the next network that use the
+		 * same key index, which then come in with cipher errors.
+		 */
+		if (!msta && vif->type == NL80211_IFTYPE_STATION)
+			mt76x02_mac_shared_key_setup(dev, mvif->idx, idx, NULL);
+
 		return 0;
 	}
 
-- 
2.56.1

