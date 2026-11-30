Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060060;
	b=CRJX2yU3Htwq9bjOxerjHfK1p1qCptk+pnWkCKmlvhIksxyXbAoiuqxQFQq+aPLhyRa+
	 xYYfsPzAy5JWv3IT8SEKQX8V6tg59EBOzgiUj/CJJ4Xm9AFGX73a0h+lTqN1kWbeKLxBW
	 sHL3ZSCN0fUP4mtRTiKa6XWrvUXu4sRb310fp9dN4C+JVtaUaZgCh7R5SHsoXtL8SzUwQ
	 66sU8kxBUz0X++Y1UpUJsuYHVmp2dqIy5sTK0wM8t6Xd3VFrZhLeXj2ZbygMPB+hxENIw
	 PHiTbecKcKnUZYksN7N+K0gCX3ZdhAJ1rViU9ESlibQX8azxKKYyaYTfCZ2cfKlwBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=;
	b=EhDg52KcP8gIxaiF2zLGOmW49AylRjO1yHkI8oKDYCAQ9GNKsXWnlOtTzT8R18wr7FeD
	 QnUBPSjoVVdTdb/9IRgZ4WaBBETy3AZbQ52U/ZJpmpuwMlk1YVI6UyLyqLjIuZIACuO1e
	 Sju9P53qb8ujN2/lC+yA7WdKBYRMhLecJivlN/G/7lpeWpK2fyJ8Fds5OGZTtLmGzPZ5E
	 lPVb/DhGmNgmdkdYDmcNuGC4HP6rVGBifAeHbWZYdZO+S5+UwhVerV/i0oubOJRF935HN
	 AxDXL83cUJtH+paGaa9R+8aWIZWq9LLSgSPtkbjdzFXhRGq7AFVl6V5ZtDfe9PtU0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVN1tgqZ;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304AE606A336
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 17:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304AE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVN1tgqZ
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-849c2965b9eso1919424a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 09:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060059; x=1796664859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=;
        b=YVN1tgqZAXbWpGnjcdlBHnVuVTZnMdo725F+JV5NObNht0Ckta31DM/4SFy8q8FPpr
         MaMxa8NM9edtsoasUPQoZ7I/gsr4XooT3Qb8yRg8tuZvuUTx2/Wkaenyz9c+7qXXAPEF
         C2E3fdLZrSFuGE9p5qoVfyUCykVQjOLx5sslJioMQvNv2GSrYCp8hZcaKsIonXP+t+Zm
         yg83BYW/tV/K4iA7OetiBf+fDNr7fqcR8Ho3XJ+OrZsXy2O1yBOC3j7lORfJHcsA6TfX
         GkgXptUpdrmawmonRWqp0jEvTq88ZdU3KGJe1b7MTRhhkkRCqyJUJ9KvWdBETbOXjgnU
         +Igw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060059; x=1796664859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CFtAbBiCKf5vzzpTw9U/CWh4J5YFdfajGBX/BYMFpmI=;
        b=rrggXn1yGK9TETyH9cvhKb33Ngq8elwtZRBZFYp2fA+dBHqJrq4Osi5yJsGF7APesK
         WMIdJsFUC2lC73T8QSYXVOANDh88PrwBjf6AyVbTEpr/C/b3RzJO6s1Ql6i4fD2xu5Ps
         7wyxV5/M++vNMftYYTO9DkjPKFWmjGdSL2Un8LCJLjx62bhS0g0WnHgb9+qMWeNFQll6
         Q2kg0rFjShZ3cYWpzdxWriPFx0JAPID92pe227lt9Az1Xtcx2II1FSnEdB268JdJBDNz
         RXut1PzZRjy1NawyL6UbKWgVLEBSjuajhXkBcwcZ+uGJLhrN4qUaFbr5m+vi81VJ4/3Y
         UWLg==
X-Gm-Message-State: APuU4Z8OmcrCYgtFqRyN+s/l60vSQPU9XQWa3Cs/LMtcubu7ZgzG/mjU
	bLCcTyeQLLgoQd8LeRrY0lSoheYfEfghZY9LBrxh/0KW6+mcVMvEhaxn
X-Gm-Gg: AZFdTZeVyD/HhjAqflo3O2uQatNNEvQ2z/4Q16NGKkAAGUhhsUQ+1U/EOJRuJg2lv6Q
	b+BRsuX/+8Aev/rgbj1SHuv4zImMO61P87Lm6Y8wHVL6xU8TEeQcC7UzTGlxQ4naenKUh1yJSP6
	ivgLnG1+v+xiBxHXfJUw9Ls5WoqnQ2IzFH/u8eG+V5iuJLschXHctsE9hzFafBMAbU07jHRE7Ku
	Ysiv+A3Vhoo9QGiQyz26OVR8k7uA18/s8/ZvtxEqfI6ds8bkRhRy2GIvxmQYmcavcdmh4mXQRYA
	jIt4NXOZ0fpswG1GkCa/L/S1azpUGOx6UAyWoLksgO+a8G1ecVTVR4xPI25J52aGETjQFD4ozMM
	xeS2poXHYWngF5YjIzhIfsVGDUPScW+6TGmE//JtNJi2xJXfnlqXQlYojhFQvkfBzrAvlSpR278
	3GTQGeyDa3gUzan4X22bzH2cjl7LPCKLH5mcBM/ItuS5/vDGUqHY6dNOkVROZgwPAzkmh2ZTcm/
	DqhGGbJxdoDDZxXIpLiSlcmEpBK/IKYrinkqRTgK7waAM217TrsnE/un5i3lArX0YAVHQA1uPXX
	MlxNbZOZ+dP9Ex9urOr0ZvJl/TCkBd4NwoVUytSrmfDBDqPjHu1+VLlgL8IbbqvYH6y00EzGTKB
	2oJeI6p95C1OraItUw2M=
X-Received: by 2002:a05:6830:44a7:b0:845:8d86:9f7f with SMTP id 46e09a7af769-86315622239mr35669013a34.8.1796060059168;
        Mon, 30 Nov 2026 09:34:19 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:18 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:13 -0600
Subject: [PATCH 1/4] wifi: mt76: mt7615: count beaconing interfaces again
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
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-1-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3523;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=vEfV8jYCfFc9oBilrGG3/rdMQR6LCyEizqvSS/796xQ=;
 b=ImIFuR0BIgCKo38hloICDhBYkAk51zVMrQTuE7CgVpzVnNnpKznI8EPc2WsRpUJQcqDRdQ2Ox
 jrlfymuDNgLBSvO1WFw+IJ/HOK3ji9VOC4kQ/p5fJzRPEuUJvL7FGIx
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

phy->n_beacon_vif is meant to count the AP, mesh and IBSS interfaces.
When a station associates, mt7615_mac_set_beacon_filter() leaves the
firmware's BSS power save and the other-BSS beacon drop in MT_WF_RFCR
off if one is up, and debugfs refuses to enable runtime PM while one is.
It was counted in mt7615_mac_set_beacon_filter(), called from
add/remove_interface, until commit 4bec61d9fb96 ("mt76: mt7663: fix when
beacon filter is being applied") moved that call to BSS_CHANGED_ASSOC,
which only station interfaces get. The count has stayed 0 since: with an
AP up, debugfs turns runtime PM on and off freely (seen on an mt7663s
with a NetworkManager hotspot).

Count the beaconing interfaces in add/remove_interface again, without
the beacon filter MCU command that commit moved away, and clear the
beacon drop when one comes up. A station that is already associated
keeps its power save settings until it reassociates.

Fixes: 4bec61d9fb96 ("mt76: mt7663: fix when beacon filter is being applied")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c  | 15 ---------------
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 24 ++++++++++++++++++++++++
 2 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
index aad232c5a6fa..3d7128cdca8b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
@@ -2273,21 +2273,6 @@ int mt7615_mac_set_beacon_filter(struct mt7615_phy *phy,
 	if (!mt7615_firmware_offload(dev))
 		return -EOPNOTSUPP;
 
-	switch (vif->type) {
-	case NL80211_IFTYPE_MONITOR:
-		return 0;
-	case NL80211_IFTYPE_MESH_POINT:
-	case NL80211_IFTYPE_ADHOC:
-	case NL80211_IFTYPE_AP:
-		if (enable)
-			phy->n_beacon_vif++;
-		else
-			phy->n_beacon_vif--;
-		fallthrough;
-	default:
-		break;
-	}
-
 	err = mt7615_mcu_set_bss_pm(dev, vif, !phy->n_beacon_vif);
 	if (err)
 		return err;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index 175e847f49ef..a7ffb3af9b9a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -176,6 +176,18 @@ static int get_omac_idx(enum nl80211_iftype type, u64 mask)
 	return -1;
 }
 
+static bool mt7615_vif_sends_beacons(struct ieee80211_vif *vif)
+{
+	switch (vif->type) {
+	case NL80211_IFTYPE_AP:
+	case NL80211_IFTYPE_MESH_POINT:
+	case NL80211_IFTYPE_ADHOC:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int mt7615_add_interface(struct ieee80211_hw *hw,
 				struct ieee80211_vif *vif)
 {
@@ -237,6 +249,15 @@ static int mt7615_add_interface(struct ieee80211_hw *hw,
 	}
 
 	ret = mt7615_mcu_add_dev_info(phy, vif, true);
+	if (ret)
+		goto out;
+
+	/* a beaconing vif wants other BSSs' beacons and no runtime PM */
+	if (mt7615_vif_sends_beacons(vif)) {
+		phy->n_beacon_vif++;
+		mt76_clear(dev, MT_WF_RFCR(ext_phy),
+			   MT_WF_RFCR_DROP_OTHER_BEACON);
+	}
 out:
 	mt7615_mutex_release(dev);
 
@@ -267,6 +288,9 @@ static void mt7615_remove_interface(struct ieee80211_hw *hw,
 
 	mt7615_mcu_add_dev_info(phy, vif, false);
 
+	if (mt7615_vif_sends_beacons(vif))
+		phy->n_beacon_vif--;
+
 	rcu_assign_pointer(dev->mt76.wcid[idx], NULL);
 
 	dev->mt76.vif_mask &= ~BIT_ULL(mvif->mt76.idx);

-- 
2.56.1

