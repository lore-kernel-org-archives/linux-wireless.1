Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798584708;
	b=rdjToKxQapDNCUOfEwFPxs0YmcdM9PZmCbNIznZNDUmLdW+u4oUeZrv0m/gENH/MQZw+
	 PpShMUABDQyu7RMU2ZN/WBj8NTZ/P5Gzu4QX1+K2Vs0IO4BaPm0L/1LIT7d6+fIfI4SQf
	 rnG//1z2HavLzrnJTttUo6rQlellf8nO+VoTsAHicjaCiZtfo3Wc4xxi6lBIrhJ657aff
	 f4tCIwgsY89t9NUSbNE7RxRmWSkjhqFysaS81IhZjWvJTjL9jcoa1X/UcvHPwQNyQMZOz
	 JXTmtTrdZ4aPWGL+7Scq9k7eCTHtXqfeMG3YJ4Yfwz8NPVGtbF/IzG5nWFGb9XMLRJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584708;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUJBO/uGwjaatkdT3zonMk3mIXkSz6+v7DO7RB/ELOQ=;
	b=20xDn3M4C3hMrC7r76H325nlmT1eMhmtDtHn+pHsLMK/YoOGV2HzeiYAHotN/LGER4ud
	 Bw1HCPQaLDz6Z4TmkuY4w4felujjFPeQ3jIHDPamhngtUxKd4lW9DimOxNADdkgrb8Bj2
	 DCV+DrxhtyWrWbVRPGdn3YwccHuNLntuipnS7QQiOYd//A3bblIYRo68jqzqvA8dEr35a
	 rVrv97gyOkz0XyetHeYvm7lXPuz8rqr2bOpsd/WY/Lo08gvbUPKHtBqAr1lxyoxcjaGCh
	 EQrGChGfjl545ie0unz0iMsrbE1DNX5LzGN0FVpZ4B3xBh6amwWvZ5ON+648LvJOM5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYiw7T0J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7B5606A68D
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 22:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYiw7T0J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798584708;
	b=dlYjr+dUvw0o2K8hEm+NQNvjU+Ci5HIml71V1VNSp+PK7+srZMUefo3mwJCAzFzzE4jW
	 2c/5QOL6DAqonCtjwHZ2kRD17PCl6upShNLq25mA+NwLMryiK6vg9Z95Jp7FB29ILwMTv
	 6fB2ZFkklsgkFStglvP94wEddH+WhCtVzKYSnJWULF4j474QGIOtEVGXa1iYKedGOmk9F
	 KqcRUjrATd6slagKY38szLKBhohirFIVhVg1R8HBpU+YLhJPZZ12m/KySwtphkHO2gdNG
	 Nj3RAQphxs/vTnQKeR2Rft7iuUtC/ugngLd39pnZm1yHGVzfo8xe/XN7HK4ZPhATnzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798584708;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUJBO/uGwjaatkdT3zonMk3mIXkSz6+v7DO7RB/ELOQ=;
	b=zFuWQZCQwblZORvj/e5vUWOFm2f7gvwaLmJrLHoLMUSkiJkFjbkeUI67BfgEFYO3J4uM
	 baQeec0RVDMtm7wBOHGEdrqVSCQCFvTmBxru+LSGR2sHwmUoYS5YpVV7MjHxa0YZuH+ts
	 TcH91bockcoTKvXcbA+jWfnCHmjTiuk6pHCp/y30NgfA7UCA4rja8w77Pd5vEdJvv1Pxx
	 bP2MEhtQ42+MKgfZFIDyYcuU7b/0vGI/nmWBWg+s2VK7iwKwRVq6PFqYmRFOj07H2lOoK
	 wlZx9g076N1RbYgEGgwRdrRnrhOB5dIZO6et5wjBs7cus9f1V+LEAqJpVUpFjNXBLfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B50E1F000D9;
	Tue, 29 Dec 2026 22:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584708;
	bh=QUJBO/uGwjaatkdT3zonMk3mIXkSz6+v7DO7RB/ELOQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cYiw7T0JK3CpZfzeAlG3k3lEYhs6A6TwBB9x+WDFNuouGA1Q4r1wG2QnPt1AZq1Hi
	 WssRMXps5SQWeD70BO5htRSWgw24y9UJ6gfrXas5AaN0bsM+CQQKcDFMre66/339tE
	 /XEbOpwAbbtDuCJGJ/r79sI/WSS65qLc8ESPngW29P01MYlE6mlaV7e6qfNSjBrS5d
	 ix3dyIroszX90xjRe/EjgC78aCWLyUfNj/gcwOMbDJkjWyV1k74/L6f4BOotLZVuXI
	 AvtUiwkXep7DzkTWE1KLj86bkCdS+VJ/INyVkxZR+YVL6pBzmGED4ksidmKTn+BkEk
	 asKNjHqNEI0yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD260588F2;
	Tue, 29 Dec 2026 22:51:47 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 23:51:46 +0100
Subject: [PATCH mt76] wifi: mt76: mt7996: keep the bitrate mask over a full
 chip reset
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
Message-Id: <20261229-mt7996-bitrate-v1-1-2337ddb13625@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WAaYTReRVwk6cSOYJRMFKH07
 iZ1+R7v/wWUi7DCeVig8EdUnrnBuBsgzj7fGGVqDNZYGq11+KhH5wiD1OIrIxlDB2J7SslDG70
 KJ/luhxdoLcH1b/Ud7hxr/+pd8MoYis9x7iqHab/V6/oDBRoRE5MAAAA=
X-Change-ID: 20261229-mt7996-bitrate-600636e28ffa
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798584707; l=3488;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=L3MYFoGo5jsYxp6vfgo4j5ra0dQKf0hgYHxrS9FBoR0=;
 b=5y8kkxu6X2kZR5xZX9FCj83I86XTNqbnFsPXKOJEPmFIBEOUPiWDCwOXA0dXwH2YAjrbMqo/1
 XpruyeaXFLuAp+3UNTuJwH2H3+06v4cj8HtVgZ9AjIcD4+35D9Qk6J0
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Reply-To: achterin@gmail.com
Content-Transfer-Encoding: 7bit

From: Christoph Krapp <achterin@gmail.com>

After a full chip reset, mac80211 adds the interfaces again, but does not
call set_bitrate_mask() again. The driver still has the mask, but
mt7996_vif_link_add() overwrites it with the default. Rates set with
"iw dev <interface> set bitrates" are lost, and nothing reports it.

Set the default mask of the default link only when a new interface is
added. mac80211 clears the driver data when it removes an interface, but
not when it restarts the hardware, so the mvif pointer of the default link
is only unset for a new interface.

Fixes: 27015b6fbcca ("wifi: mt76: mt7996: enable full system reset support")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug, write the fix and run the test
below on my router. I reviewed the patch and the results.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and mac80211,
with small changes to make it build and load there, and changes to the
thermal code from an earlier test.

TX rate to an HE client on 5 GHz (20 MHz), limited with
"iw dev <interface> set bitrates he-mcs-5 1:3":

                                 without the fix    with the fix
  limit set                      86 Mbit/s, NSS 1   86 Mbit/s, NSS 1
  client reconnected             86 Mbit/s, NSS 1   86 Mbit/s, NSS 1
  full chip reset                287 Mbit/s, NSS 2  86 Mbit/s, NSS 1
  limit removed                  287 Mbit/s, NSS 2  287 Mbit/s, NSS 2

With the fix, a new interface still starts without a limit after 5 GHz was
stopped and started. In 10 more resets with each driver, the limit was
always lost without the fix and always kept with it.

The driver sends at MCS 7 instead of the requested MCS 3, with and without
this patch. openwrt/mt76 commit daf5542176ae changes how a single fixed
rate is sent, and with that driver the client gets MCS 3.

I did not test MLO. mt7915_add_interface() sets the default mask in the
same way, so mt7915 looks affected as well. I left it unchanged because I
have not tested it.
---
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3cea..4b53d34fd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -496,7 +496,8 @@ int mt7996_vif_link_add(struct mt76_phy *mphy, struct ieee80211_vif *vif,
 	else
 		mlink->basic_rates_idx = MT7996_BASIC_RATES_TBL;
 
-	mt7996_init_bitrate_mask(vif, link);
+	if (link != &mvif->deflink)
+		mt7996_init_bitrate_mask(vif, link);
 
 	mt7996_mcu_add_bss_info(phy, vif, link_conf, mlink, msta_link, true);
 	/* defer the first STA_REC of BMC entry to BSS_CHANGED_BSSID for STA
@@ -715,6 +716,12 @@ static int mt7996_add_interface(struct ieee80211_hw *hw,
 		}
 	}
 
+	/* a hardware restart adds the interface again without a remove, and
+	 * mac80211 does not set the bitrate mask again
+	 */
+	if (!mvif->deflink.mt76.mvif)
+		mt7996_init_bitrate_mask(vif, &mvif->deflink);
+
 	mt76_vif_init(vif, &mvif->mt76);
 
 	vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261229-mt7996-bitrate-600636e28ffa

Best regards,
--  
Christoph Krapp <achterin@gmail.com>


