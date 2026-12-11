Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951121;
	b=WvsU4A/4yBcdPOmkQXMi59NCZ3tjpWNFSNxOExRHnxgmizbUICe6Z+tnSkqE6zXIl2tx
	 R04SmM5pN/foBB4ygmEY6IOxqmfN/Rsvp7o+DMci5qPtM6BrVUJpkAK05PVQ3gFdjkYPN
	 fMw4X8ZaIYr4KLH87Jy3xLEzPikUbSoTOSeuiuQrldlONGC1zsQ9FLgFWXYxnYx9QewJK
	 NzJK/0OgHJGPM1fqlGMMnKytX2Pv7PgRTreIIDn3j1Hthg1sYvs0I72/pIB6z9MCKCv0H
	 mZ3RcSchEMIwZn5wWfn1hxtkP1MiJ6XkzxbO2ImqKH64D11unaats8CZeM3GV2QBmuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
	b=2KYxcWyiSJSHO2LYsiPc9R23kQCWiAKb/VO1o9I6DJg/ZU/vkx+7LLAIJ0q5GYsaPHy+
	 oDhSuW0De8rJd0cIZlZwzLNv4wITTUaYv50jo588NA6w2PhsODqzrlmhGNxVHPgTEtDDt
	 uiFRLNPRpHCb5U/bkEnFaCCiiXTIngJVD7aQ5EjccBsOx12eZ2dr0YCkon+ZWnlgtlKod
	 XcbD9FhPppLhWsJr+1q4R+554WfOPwDJ3qkhjHyKKvqJ7ciIS9AJlpEapm4yqrwromdsj
	 eKZGCtqmuct5hXw0SyqJ5PC6nqH0odelBIhwicC25N0pVq3cnYBSTp8r3i0QlzwjXxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEVC9mp;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592A560A260B
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592A560A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilEVC9mp
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc758830601so319526a12.2
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951121; x=1797555921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
        b=ilEVC9mpN2Nti+/jtrF+IrMiuXXs0bd3tRAP301Oo2I2b1LPXxIBk7pTqPT0dk55Jh
         XH1GWEk/eu9kwXkTnOV0GizDeuZkyhGNCZ/Fr7w+IqmRgXgRa2Y5e/G2bQ6TWwa16uZc
         r2N5DIaf/tYA8s5kkJuFqLEMqI+snPEUAu8hTakBcfKRAYerj7h59Q6wCfxlQLUH3Ch7
         Lh/vwa4ZB2i/9zBcws2WPzXICFlgUjyc5reW9Y+5hDPf3HjHeaQhhMWQTuWsOWBLncOp
         wPaau3z1rGizI1eslegMSmN21Prb7nzA+FTo8t6qV86CgAh8Jla+XAkzzlFK8cu9BN0Q
         z4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951121; x=1797555921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
        b=cgb6TPKlyxx+/w2wp59QPyxjvQdobMC38IMOr1H8nORMG6FneB0nZ8svlN+sNT4L2U
         ZNzAKOEwUSdWR+x9WJhgZggZ8Hs5FKOhWG2kKHKaodm/REiiAKgaG9qR/ZR0kUOMQR3V
         XdF2E/gMldBIr6iRIJCkK7yxC2oTyjh8xKRU2/OaZ2IFdmqMW2OEznvyAruIcAfrVb4y
         zMGbERuIPhQ+9gVQiCS/w9HY3AK6hVBO3Iw5uDaPh4uhHPyqeRg1FnTcgGRNj212Uds7
         6juOqncpDtvuPLf34AxErBAEa7P+uhuKXu1e07ZPIPAyr/qy5ehNT2eLFR1fkPccsO1L
         WZOA==
X-Forwarded-Encrypted: i=1; AL+hErGXfppNYd3OHdp4xrqcjRS7giyCUF37vbjYShY6N7W8PxJG0FBKzRXqk2QL+oQF7JfsHbpk7357DA/XhquTug==@vger.kernel.org
X-Gm-Message-State: APuU4Z+dexhwNWvZ4Qz5q0FQCqZWHzQcWBELuE0KANv2+n9989/ziRLY
	wzakFCYvAV+5fz9jrn3HNlirH5qxHjbp9gunwVMgeY97AtOGJ/6rJdUH
X-Gm-Gg: AZFdTZdx1YjwuriZKqdPzTOtUyafduhog7RAbXIe1sVXkEeFLu7IGpK8XQ6x7Xm7fwA
	1LcOQU8tYwvg1aIxWvxXHnc26XavpXjTjFIyPRZfnv7WIMT4rqL8qClnRjvncw0dD8XuLgHbS1F
	r9kJrXre0Tt6tuc+y9HykXtyHfE77W6RYniti0+voAn9Ourazb0j8OmuAO/5kKt6FXb6wGA5jYF
	506P2m2T90wMV6mBedURHYINEmcYW735RzCL/9Ez1P5jHSFE7qJxAcW1ZIVaRneOfV2t7SWXys5
	ixqWSvqmVOdUBcrvxX4S78HtICrWWfrICnToXKUYgaFTmqCPYW4rhMrcKkk6HJ5OLakK8uvogOv
	HmkiUaNc2p2RsGbelp3SI4jb+/+SK59oat/OxmfcASx6yV5gnEHz07qpsrWtwqwCgic2LdtM1Jb
	LKSwm9srBJjKsideCnkUwbakRqaxm8Q7A5V5ATeK+YDa9gdcKc7U28xbMTcVNIKeVrPwqpVC/HR
	WaCLuBHL7CNGU8jB4P696Dpup2qBZshN4j/q2NHf+GQYQ/BOxEmQw6XwvOv/nUGJb42vNcpRqfB
	dEaYorG8LHJ8DiD57+5as8KX/ja4RbyHgq3RtxDTj7gvkD+OEEJrFvEj0G+s3bmjxXflB1ttgFQ
	SOuwV08wpYzy86VR/pv5r343W6qHDHLXft31+hAxxHHpPQ+QKBFkilrSOfh2jpcDtkdl3jzMFMa
	eeJkDV9PLGFM5KmLtYkdsbDBT8m7nJz+M8Htm6FQ==
X-Received: by 2002:a05:6300:210f:b0:41e:acf5:af0 with SMTP id adf61e73a8af0-41f336c55f1mr910620637.67.1796951120648;
        Thu, 10 Dec 2026 17:05:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:20 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 7/8] wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
Date: Thu, 10 Dec 2026 17:05:04 -0800
Message-ID: <20261211010505.625785-8-rosenp@gmail.com>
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

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and set needs_binding on the interface
instead, like usb-serial does when it can't reset_resume. The USB core
then unbinds the driver right after resuming the interfaces, which
frees the queues while unregistering, before mac80211 resumes the
device, and probes it again in the PM complete phase. A reset queued
from the resume callback would instead race with the resume of the
wiphy device: the reset's unbind takes the RTNL lock and then, in
device_del(), the wiphy device lock, which the PM core holds while
wiphy_resume() waits for the RTNL lock. Treat a bus hang during the
init as a failure too, so that a reset queued by the control request
timeout handler finds the driver unbound.

Tested on an MT7612U AP with a connected client by making the init fail
during a pm_test=devices suspend cycle: the driver was unbound right
after the failed resume, probed again in the complete phase, and the
AP worked again, with no oops or warning. mt76x0u is not tested.

Fixes: 9b2fd48d36e2 ("mt76x2u: run device cleanup routine if resume fails")
Fixes: e30a655ef138 ("mt76x0: move mt76x0_init_hardware in mt76x0_register_device")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c | 12 +++++++++++-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c | 12 +++++++++++-
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 8b7a5d883551..894c9ffc84e2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -329,12 +329,22 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 		goto err;
 
 	ret = mt76x0u_init_hardware(dev, false);
+	if (!ret && atomic_read(&dev->mt76.bus_hung))
+		ret = -EIO;
 	if (ret)
 		goto err;
 
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		ret);
+	usb_intf->needs_binding = 1;
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index d92c6f3be983..0b6c410ba690 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -146,13 +146,23 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 		goto err;
 
 	err = mt76x2u_init_hardware(dev);
+	if (!err && atomic_read(&dev->mt76.bus_hung))
+		err = -EIO;
 	if (err < 0)
 		goto err;
 
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		err);
+	intf->needs_binding = 1;
 	return err;
 }
 
-- 
2.56.1

