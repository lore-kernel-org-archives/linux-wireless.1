Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861806;
	b=sTK5SLhiA++XwIKxKkqs94ZuHDQ9gEK/kxj6tbQjmpES9MFEP8VJ89bmvlmS6nLZiPnM
	 8aHMocPEnw7rSAJWYFmqvj16isUUe1r2+5zvJXEr0Grobby7tefhiMBG10Xu0ldqfxRxK
	 6ZSEyeWWtle8gZmc59EPavIGQHqihQuQWHX135B5wIPwWxLkCvoq3/AiZW4x503U4G1uJ
	 NMd7lnwT9jGaPEmw663JRlyc0Kv0UNyM0DraIUI2pDCE9Lt82NyCPXKrAaH3xgU31h8Wf
	 U61gIqaVihoLsOhGnBQtHfOAuIAM+MNalv9EDjDVA6uJOjjAHvyOJQo2oAwJ7GWWwFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=;
	b=Fo5GyesCovTyHd8pJKcIgVcROX5MhqZu2L/0ydyGlTQhfdUxQnzElPpGzORAMmyUahBE
	 s8zOlLJWLHeUgYzWCMW1IZqYFzu28IYUIzibrV/U/uPwq0wQtzdgn7Nmi5RnQlVyLMXlz
	 SU5MWVSL1XBGR9TbIQvkB0cXFo5lzNZx5xyhN+O+bb2AHTNxko8G1LbcDpr3VLNno8vuE
	 Iq+Q/Xrfcoq4jO76MiHdeyViiDWXcQdcPn8n5CXLky9lZroLOcPqV/4QG+glnrMs7B8J5
	 mqHViSlTfmA0SKo3y6AVVi5P3tH34PEeJIRSJfo//mPuS2wvheivl1S2gxuOWbXMeAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cmmUR/i1";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A52606A68C
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A52606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmmUR/i1
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so2467565eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861805; x=1797466605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=;
        b=cmmUR/i1krG3PIZmHQ3pj/H4mF/5gN4RtS6vMKoEsLQSm1b9cNTFnkW+az8VVNaZYP
         WTg5ur9VTz6cCkJbLLL1nstFiIn6/ThYqw2kRLAmRBbzzLrqDTVCyXqqWq+eXwjc3MIk
         S1+4S5zB9JUwbFfZe792RFXHu5fTiUHfTMzJtyGUVvuotbYlLdfJu3QvpkW0gtPRPzTR
         bsh682U99DvsoGx75mCNLz0e6Ah/bgjlu5N21ousqbFpGWa547nSOtiYx/b4yK8VkMte
         VJX6pWHfSY7x2u6PeeAajg922Kbn4N8CNNsqqNTyzGSK5G75K92H2svb5irm8bvbPBkR
         q5CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861805; x=1797466605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=;
        b=JyJzIpC06PQmle0b67RQe8GdQum06NGd2bMA6a0K4DRq62iAG1QHGa7trZRnLtBm/c
         3Gna9vetWTjHS1eOPLCtxa3vJapgxqwhdQLHRQ43B89dFwiJ1Gu11K2lE6H7JnwN3qB8
         Km1/K8Bt+GZd2HY+YALV8sqiayOOtywUpiCx7pcbk6xxkAqa1nC8kKlQGzH5B/SW3QTh
         3AiDKJyQlK7VXdHhmDVqEUDLg4MFiTS4TCY/KxEj980m95nCqexQGvN+Hi1vFcVJzfjQ
         h+9l7deQn1307RgEDRk+nGIQWI+bEGRRH7yzGgxQxeweDRP2lMx+KriVBFlmikHAQDAD
         UMhg==
X-Forwarded-Encrypted: i=1; AL+hErFWN97maIuIFmfWyQ1xaqFxl1aTNgsJHzM4TnzeojJs5JZCKYaCeLG8eTKduOAYi+WWMmUYVT3HNQ/NIUXp+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFM7zcDLPtU8MJeB0bLrr/xChd0SqKyyPBBEGbql5DE8ivJCdw5
	L3jdTYrMB5EX2VL9xFkWGFPU5irjP87BHiupuWrFxtMXab7aYNL4Bh3b
X-Gm-Gg: AZFdTZcrTzQIcjVEHywlruL9p7xlzTF2CMVqL+bgbOpiKd4ZPzz75wWrhj1WNscJKng
	2c4WB5ypvDFxRVW4sjiOY31/yaQVQ3GxQcLsnALdLJf0GlWbZOI8RHykpfKjR7lTgqGZ552MLF0
	SdFwV2eB/d4yQg52dJBJ790DaifYcIZPXRjVZLgAeEaGfI38WjAMNky2vHIPw/Z7NeXvAMDHPfa
	B42kiL62Gi3ZhOtSndlwp/gQziT//zJS2scYhh82ikwhHEru7sK6POQzb1i/L6RJTCuBo8soQ7w
	cA/XKPtcK3CtLu8hI5LoeP5HzXsh4HUO8fhdXvazuO7Clpqq1Lut340T7EjoJ3Q5CCKWZel6rL/
	YntilTqcpHc8fO0Uf5ZhvFFJmvzoWTD10KijuHrqEhyq+naBFKX/LYb12YzHQ22b+llcD+muo9O
	J/j187tfxCv6pG69TqbHn79NWwK/PTkiVo5+FbhfPLhYJBHC/5nw28a7bwWK+prd+dduqpPt14P
	gPkgEJmrKx3vjgvRIjwYaaDYj89riXczS9yJ5REouik89bfPYE1vYDllu3CFekEbqtVsX3pjx1q
	pSC2YvaNoqNIvXF5f/gmEkhIAHliUX77gKbRssQMZNhX6xKElux4zwSV5kEaqouTvUleTruNyhL
	NYpprc/ZTO8ynDcCoGcYOKUQPje3Hj8W3pdtl2c7K+1fl33XlNVxIUElNEZ/JjYHA6/HvO60VhT
	QFjZg7/i0gxykUA9zQPKsra10=
X-Received: by 2002:a05:7300:6d2c:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389bc22a2bfmr5777834eec.5.1796861805095;
        Wed, 09 Dec 2026 16:16:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:44 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB register access after bus hang
Date: Wed,  9 Dec 2026 16:16:14 -0800
Message-ID: <20261210001619.110708-5-rosenp@gmail.com>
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

When an MT7612U stops answering control requests, mt76x2u keeps issuing
them. Each register access then fails only after MT_VEND_REQ_MAX_RETRY
tries of MT_VEND_REQ_TOUT_MS, about 4 seconds, and the driver never
gives up on the device:

  mt76x2u 2-5.2:1.0: vendor request req:07 off:1718 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1798 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1134 failed:-110
  [... one every ~4 s for as long as the system stays up]

The periodic work keeps the device mutex busy with these accesses, so
the disconnect that follows blocks in mt76x02_ampdu_action() while it
holds the wiphy lock:

  INFO: task kworker/u129:39:9567 blocked for more than 122 seconds.
   mt76x02_ampdu_action+0x74/0x1f0 [mt76x02_lib]
   drv_ampdu_action+0xba/0x180 [mac80211]
   __ieee80211_stop_rx_ba_session+0xc7/0x1a0 [mac80211]
   __sta_info_destroy_part1+0x59/0x580 [mac80211]
   __sta_info_flush+0x134/0x270 [mac80211]
   ieee80211_set_disassoc+0x801/0x8f0 [mac80211]
   ieee80211_sta_connection_lost+0x5b/0xe0 [mac80211]
   cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]

Every nl80211 request for the wiphy then hangs too (iw, wpa_supplicant,
NetworkManager), and the desktop locks up until a reboot.

mt76u already has a way out: when a driver sets usb.ctrl_timeout, the
first request that times out on every retry marks the bus hung, and
later requests fail with -EIO at once. Only mt792x sets it so far, since
commit e137e5fd245c ("wifi: mt76: mt792x: stop USB register access after
bus hang"). Set it for mt76x2u and mt76x0u too, to a handler that queues
a USB reset. The reset unbinds the driver and probes the device again,
or drops it if it is gone. Also fail MCU messages early once the bus is
hung: they go over bulk endpoints, so they don't pass the check in
__mt76u_vendor_request(), and each one could otherwise wait up to two
seconds for its response. The handler is set only after the device is
registered, so a device that times out during probe still just fails
the probe instead of being reset in a loop.

Tested on an MT7612U by making one vendor request report -ETIMEDOUT
during an iperf3 download: the device was reset and probed again about
5 seconds later and reassociated, and no iw call took longer than 0.4
seconds meanwhile. The real hang did not happen again in 40
reassociations under load after the adapter was moved to another USB
port, so this was not tested against a real hang. mt76x0u is not
tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c    |  2 ++
 drivers/net/wireless/mediatek/mt76/mt76x02_usb.h   |  1 +
 .../net/wireless/mediatek/mt76/mt76x02_usb_core.c  | 14 ++++++++++++++
 .../net/wireless/mediatek/mt76/mt76x02_usb_mcu.c   |  5 +++++
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c    |  2 ++
 5 files changed, 24 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 2acce121fb14..e4df8f1716d7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -279,6 +279,8 @@ static int mt76x0u_probe(struct usb_interface *usb_intf,
 	if (ret < 0)
 		goto err;
 
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+
 	return 0;
 
 err:
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
index 49ab05c1fe73..29de4be6fbc6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
@@ -22,4 +22,5 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 void mt76x02u_tx_complete_skb(struct mt76_dev *mdev, struct mt76_queue_entry *e);
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev);
 void mt76x02u_exit_beacon_config(struct mt76x02_dev *dev);
+void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err);
 #endif /* __MT76x02_USB_H */
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index a2e54a9abf4e..e65092f9c9c8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -253,6 +253,20 @@ static void mt76x02u_beacon_enable(struct mt76x02_dev *dev, bool en)
 		mt76x02u_start_pre_tbtt_timer(dev);
 }
 
+/* Called when a control request has timed out on every retry. mt76u has
+ * already set bus_hung, so further register and MCU accesses fail at once
+ * instead of taking seconds each while holding the driver and wiphy locks.
+ * Reset the device: that unbinds and probes it again, or drops it if it is
+ * gone for good.
+ */
+void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err)
+{
+	dev_warn(mdev->dev, "device stopped responding (%d), resetting it\n",
+		 err);
+	usb_queue_reset_device(to_usb_interface(mdev->dev));
+}
+EXPORT_SYMBOL_GPL(mt76x02u_ctrl_timeout);
+
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev)
 {
 	static const struct mt76x02_beacon_ops beacon_ops = {
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
index 6f931d483bd6..8a729569e99c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
@@ -79,6 +79,11 @@ __mt76x02u_mcu_send_msg(struct mt76_dev *dev, struct sk_buff *skb,
 		goto out;
 	}
 
+	if (atomic_read(&dev->bus_hung)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (wait_resp) {
 		seq = ++dev->mcu.msg_seq & 0xf;
 		if (!seq)
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 3e53b357858c..2809dbf18faa 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -102,6 +102,8 @@ static int mt76x2u_probe(struct usb_interface *intf,
 	if (err < 0)
 		goto err;
 
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+
 	return 0;
 
 err:
-- 
2.56.1

