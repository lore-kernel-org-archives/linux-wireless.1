Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861802;
	b=1joZ9eAcKl0AgkQv2ICgObmIquK2B5pEYqkSmfcVIhzIEdhLzoHqO8W7i+H5lqWm1iLU
	 NhMV90OYo53AfKWCy5/FSkf4s9xbf8B2RS5y0ucW8HIjXOgd+roQcyyBFBQqB/UmSghIH
	 g8LlWatORxXIQjipdtRjUrp1weOvOOrBSdkow4YPAklhWx6+WKI6AGgDHjg+ijJp2C8Lu
	 Fd+HpWMODW+uyXqY0Dec4GdKMvPe8mZT3pbjO0KggFyDyDBq7oYC08X4qEH4WZH0jX6I3
	 Sjp5pJCO9h83BiM+i6Ly+3DVRMaAWtijwMuB6UgXeD4dJLzpgvms20bfTDftOZ0w/KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
	b=s8fHMVOn8VSXhYLzMOaviOuiJ5F6v86w4iJhfFxF9jRmZvkpIzsme8jf8gAitJmEGTQK
	 IW5nJcsUuY8ZtZvjhleRo8gsNth4KPReZ2VOghDRC2/zaTTnlLnukEKLuhBlIy9IdY8b3
	 QAn21Oo/lVB7TPncRqf7S4E6X7Bkgc7YFhNBF+kEwFez2/5sFaC5jvffmyrdGVcZea/jg
	 d56SULP79okXr+0pKEGHXrmHEdSL01jI16/lmWz9zImdfNmWkJRCLvHp7CjcgzmOmGRai
	 Qf+xAx7wDA+Ms6vvssrdjrvd2G+txjy/10eFIe8uvpZea1VkEJVP1R/1i/MJfgYIgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JSGxXhL/";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A736606A336
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A736606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSGxXhL/
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389b2887035so65964eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861801; x=1797466601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=JSGxXhL/zXlomTpKd7gTVTIka3ilVJ8v4FqHRBZ+WTcuzq568PGDEnAjFTfP3JQsri
         g2ykwLIu7XyJI8FUUrv8yzlQlL9yvNhZCupwwxANdSbXsV7EklTOQz2Eg/xl+y8P8kiF
         bUuvQ8M5xnGSrordnddGE5tHNXTtuH7NyY4yGM42l+7giTsfNrcyHfetoXq4gJs5eGOG
         iROev1cTiZrAamzVlYyYfc9ncAQveIU37czw4wEAaOE78L/serd/xHz3c6Tfkrv8UMzB
         iHkF139i3fP6K5bQ8qrbGwx4SCuJrl+X++qNbhm/t4Pv10Vy+LKlW2nJhPC5Uxnk/O4L
         uuHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861801; x=1797466601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=sBllrhOJcCg9JnPbbntf3mrdF6z+gccczEia5svirYkcKPzzmVJYXKyiAhJ+fVaz5y
         i4eOvAx2dx0YsimHQA2JaBkYXNbl8BCjKf4K5DRXRijzfY19D1C35u365/ZxTISwlOiL
         r3c2C/sO812QYI75416zWOm2Sr/YWudmmcnZwoD4W6atGkCPYERvQgRP87xLXAE4qdC+
         bPKYQsfcAzYzCFT83GKwBUOmEqXRp6vqFDBIiuL+64FKc8aC+I+ZgEJf83hpBONeT9Jr
         coFkTobGEWchygGQqGFhopQ+RAQaTmNZnv1z1bwHoH/uCp3gO39IUizFUg42wAGzl1f3
         5jLg==
X-Forwarded-Encrypted: i=1; AL+hErHYqwx59Ct0gSJuYH/umLrpIQoZuQQtg5ps16wSiQgsa4HrTp+oePoPsBHSVj+ZKCqyVatayvXInrXsPtlynw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0JSPJDNXYtkbxq3E5FMjGycr0KFhzEi7yDisqYe0IIiNds8UF
	icsJlwVi5xeNvbCS+0U7XMcAiWTJOmnwCysZO0C1WfZUHtbE7JSs+HRL
X-Gm-Gg: AZFdTZcyf0EcOne6DfgEr1LLXVK5n/irOpwbDk6TzWtYydzkpVL6H/QlWOnBrCxZURO
	Zvr/64qY188eswtQPXrK2s6Fp6zZyP2Fgb4KpsU8GG+4qagBNXZwOH/JUDQeGjjAWOUUqg7FPf2
	WmlkPG6zmXmZYfRt/WauBCg79f8JEyuQYR8gYGAxV6nJ0wI4pY0yN2P7vahTQNBkkZP+GuB0pcO
	WjeCZnmFb5Doq+13p8DzRF2LQggZccpATL+Os/KMeCLnZ7k0KUfZ9Qe12eLdBBWaOaH5GyfasSE
	6RlAAWPWhu3ryRM2zO3xgbDhzGZPokF7eIacFJtLG2wqJ236vaonYn9Tzv+5fP9ln7thso63dHr
	rVTE9Kq/wYDyWkyK2Hen2HKnpDOFmlflr02DtI7BUFTjI6+mGmoCs5RG+aJaJPS60axxxBcV4h2
	/2pTFq8Eg9qWQrlUA8/+gVd0RhZrrUulnYBSxcLIsA/D07r/HuD36QrmdqxurfVcfH9wWqGE6x9
	/DchsW0gLVzQ85RE8oaL63/y+mDeOMm7gZamvBZ/c0kg5oNDQdlMzEtftsU9TAzT2QNs8AXm0Hk
	GXNUvhsl119f0BVSJYRCtyEf9sfe1Ga60V52fVnenCBS22BM8P71i8Il6Df2e2qgoXh+uvAVEeR
	fEYeJRgLUcGwMWrXErT7V/KwxKDgyt68Hck8pAGSzU8CozH7zGaQzCzOFiqlLNxHRwErika38jh
	5OYk1U6JHg8Qo4T9JytTh1NqQ=
X-Received: by 2002:a05:7300:e9d4:20b0:378:1191:43ca with SMTP id 5a478bee46e88-389bc57608fmr4429475eec.18.1796861800963;
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 1/9] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Wed,  9 Dec 2026 16:16:11 -0800
Message-ID: <20261210001619.110708-2-rosenp@gmail.com>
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
their WCID and marks them for block ack reordering. mt76 reorders them
before mac80211 sees the flag, so a sequence number from a corrupted
frame moves the reorder window and makes the good frames after it look
old.

Don't look up the station for frames with a bad FCS, and don't mark
frames without a station for reordering.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c    | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..2a9b51c8e251 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,17 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
-	wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
-	sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
-	status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	/*
+	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
+	 * interfaces. Keep them away from the station and its block ack
+	 * reordering: a sequence number from a corrupted frame moves the
+	 * reorder window and makes the good frames after it look old.
+	 */
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +855,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1

