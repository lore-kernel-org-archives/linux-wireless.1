Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051341;
	b=RaDzjUad3ezn8iYRiDgzrHC5kn56Frbn6xa5YOBxpW74jMFWYEgIv2z/sjrYY3JSVoXb
	 KyHEgXWT1sZckgxLuw+sT5QqcjVtQzJbbAO9OiFG3rLXkq9VzS80FSgUb6NUvqsg1LKI/
	 H6ImQqpkRaGDYoL+hJ1nel+4o3W4lIcqWm0i4oOppdDhUw4kkNRGl7GORPn9Ty4HX1hCm
	 TGlFi6Tgt2PwVGlTh+1X8kQF3Xk/Tqib3IR7rylGLENfH0xFQo5Gcn8ClPf3+/nGHpwQV
	 LxfbA+8IXYKNdugRgnJCohkPq9oTHK0msnuhQDiizuopWOTiPlHpPSz6Fy9g+AurpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
	b=u/GBRK8o7du2LpTD3aomi0FERBBA5otL6+WWVE7N+7J9E4ARek3ysb5wom1IlUx2BYPo
	 UPrh5wpzgX5VWCN2+jNrxMXnAdV8GFCuJ4BCuG0UFK2kBv423RyaDhZgvIRUQRo28dw2k
	 F0WVd7+7YRWoL1ulh4aFSxUjwRD+ALJbW6HKX+CT4B4/8+LRsTeM2ansGoHQvQIS26BJ9
	 b/QJ6MKEGGpMelTtmpMO4QCxNkzHBhcMYbmyZp1mGfXmSkY7NlTyZkxmQ2KCL83zmUqm8
	 WGksO0yjxuZ/+OlOu8Bi0lywYGw8PMSyk1ob2thYvahiQ/U/KRPZYyRqH6ZzXjD5TmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBIuAzyF;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D441606A68A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D441606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBIuAzyF
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2efddf749e5so6058025ad.1
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051340; x=1797656140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
        b=yBIuAzyFk3HSdVivWO5xMbQwWSWx4zKDUZLIZpWAwor2JTfRs5Zm4AvaEoKZH260Db
         aGf7lgdii+MYEqbMaw+G5w9HqFJtVvli0Yn9+EnDgdo3UAiZuEQ4aMuuzndR4PINOeZV
         SdXxxMvGys/LrYzGwtI57v9/XcSb2qyFWe8Kw7PkFjABenQBbBeXps3T5NCgiduBJnj5
         bTINm30n9p3UjdECoawD4p2NAJQWBIVxtkNwozi44kYLLOfTC+Xgp/yaFDgwG73qVIq7
         CQOpzFPiOM/WaEbkNHtpcOpRUrhdhwHwxd74YI6BcFpshNEOC46ehSQT6BVw3zrj315g
         cWvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051340; x=1797656140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
        b=dcHZADvHsvvR4r+iQhGAVR5Tg7P1D9HvhcBhnORI7Xu7VYvtVgTlQ+TA29qoBOUSgW
         +SltKRIW0pI+cOiyM98U5gSeUi5UI1C2abpTIbNsugkvS79j/MNRqr0qgyeWorr2PxIy
         VSFOjcTlfUiTDcpRWhDso19TioDj0cgL12cjhxw0fKWhretYWRkBVEopj3WEjKMNzzBK
         dNQt5rooThKq6taTtvLTIIJBQROsWd4HFqiQ+xCs9hwpcZGAEGZeLg4egDbPfg86uS0y
         8/9AgxbLTUOG6lf+LGF4IO0PAxlbUYKs2y87shQbNl9ajS50c/d+gAZMbDxyof3sjnlG
         QusQ==
X-Forwarded-Encrypted: i=1; AL+hErHyeZvwOHNpQpU7gAKjp1XTSu+H9HXnvqhOMMVMNFUrYBXvkgJCtc4choAJYLuzsTGjVz0XZQ7tCgtCEY073g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5oWzshw/L5s4XWanJTYcuQF78j826mNCW0s0vsmIHxV1awxXb
	VCjBVRL8dbEDCezTuTXxvV/o+ssRdML4fkrbmhKa0w8J+Hr9WweTZ94n
X-Gm-Gg: AZFdTZcRuW9r+TtqNNvI9EHRWZcdWGLkMvVjmEqM+2Snt0GWbdyT39SoijbLkryxdEQ
	Qz8JuvahfFQZcfu7SHfxZU5Zj/Exi8aUTOxPQ89fIlx/6OXLJfqNpplq5wGQsG829ceCzFMKSR1
	h07vOHbhCP7ZXF3G5ittLbTNzc9kiAMJqqUn8DOuB071radOKGBzQMBmu4qNmmOI00ysXKdxhd2
	WRk7YP554k53SdvTvEtqDp9eh9w1fWi3yUjqhYHERPpf0xIG4W/E4AFePWsEs9+Z+4V2EggvysU
	J6YMFQDiekWg9bI18xewQ4NWTTY/pE6h0285bMW7InIK63DWaJOn0AwxKthcJe1poTjBBndGs0p
	8e0TB5ZWCBuFpttX570Dk551D2CsZJFBcxleYIESk8GRLYf1HN1hJhGOCnTWIib7brafxqdednB
	NZNbo5Z8o+Mq2YJBojayItr1LJKgCrQu2/Yvtg5KXS2QZnij80MpxDiub71aG+cW94DZLOhojru
	uCX/z01ddb+g94bz6IoX7K+5ixyBXxFQYmWWmOz2WV/4pCPi6qzDBdkC5ARiclYW2haT4ugKIFo
	V+RtL0R7MMBLRakE0UtNvghKWkureFaskI53voIr4cWDnaAMoEtCcHbsrl7o0OMGwP/FmMNfKaS
	DQeypLjOfZDH0wG5D9FjgjFHT+vnQaIdP9vo8tSfs1l0RkDeppNIPAkwsrjuVtRJSfVBBgGd8Ty
	krYlQqg4DGF9CAW2IX2Z2lQ/Ddh4wSy5Z7NWxqQBT1I3F6l1W33qJoS4CxqJU1b3EXN0GtNhEey
	rOrEUpD
X-Received: by 2002:a17:903:120c:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f49a8cc3aamr9638605ad.9.1797051339772;
        Fri, 11 Dec 2026 20:55:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:39 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 03/10] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Fri, 11 Dec 2026 20:55:20 -0800
Message-ID: <20261212045527.1437149-4-rosenp@gmail.com>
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

A station never transmits with a group key other than a WEP key, so
those can be removed from the hardware without that risk. Clear the
shared key slot when a station interface's non-WEP group key is removed,
and clear all shared key slots of an interface when it is removed, so
that an AP's TKIP group key doesn't stay armed for the next interface
that gets its index.

With the IV stripped, mac80211 relies on the driver for MIC failures and
skips its own check that drops frames an AP receives with a group key
index. Any station that knows the group key could then send unicast
frames with a group key index and a bad MIC to start countermeasures on
the AP. The RX descriptor carries the key index, so don't report MIC
failures for unicast frames with a non-zero key index.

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
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 15 ++++++++++++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 24 +++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 619b9afd160b..de6c7be49ef1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,21 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 *
+	 * A unicast frame with a non-zero key index was encrypted with a
+	 * group key, which only the AP sends with, and only to group
+	 * addresses. With the IV stripped, mac80211 can't drop it like it
+	 * does when it checks the MIC itself, and would start TKIP
+	 * countermeasures on the MIC failures that any station knowing the
+	 * group key could send. Don't report those.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR &&
+	    !(unicast && FIELD_GET(MT_RXWI_CTL_KEY_IDX, ctl)))
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..42fd7a94a936 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -342,6 +342,16 @@ void mt76x02_remove_interface(struct ieee80211_hw *hw,
 {
 	struct mt76x02_dev *dev = hw->priv;
 	struct mt76x02_vif *mvif = (struct mt76x02_vif *)vif->drv_priv;
+	int i;
+
+	/*
+	 * mt76x02_set_key() leaves removed keys in the hardware. Clear the
+	 * shared key slots of the interface, or the next interface to get
+	 * its index keeps decrypting frames with them, even with software
+	 * crypto, and gets cipher errors for them.
+	 */
+	for (i = 0; i < 4; i++)
+		mt76x02_mac_shared_key_setup(dev, mvif->idx, i, NULL);
 
 	dev->mt76.vif_mask &= ~BIT_ULL(mvif->idx);
 	rcu_assign_pointer(dev->mt76.wcid[mvif->group_wcid.idx], NULL);
@@ -459,6 +469,20 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 			wcid->sw_iv = false;
 		}
 
+		/*
+		 * A station only receives with its group keys, so unlike the
+		 * other keys, they can be removed without frames going out
+		 * unencrypted. Do that: a stale key left in its slot keeps
+		 * decrypting the frames of the next network that use the
+		 * same key index, which then come in with cipher errors.
+		 * WEP keys are the exception: a station also transmits with
+		 * them.
+		 */
+		if (!msta && vif->type == NL80211_IFTYPE_STATION &&
+		    key->cipher != WLAN_CIPHER_SUITE_WEP40 &&
+		    key->cipher != WLAN_CIPHER_SUITE_WEP104)
+			mt76x02_mac_shared_key_setup(dev, mvif->idx, idx, NULL);
+
 		return 0;
 	}
 
-- 
2.56.1

