Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951123;
	b=SJ8lxl7b8URVUuUKkAMPG6wXOkRij0/GZNXPpgJONqGCzALvlnhTvvSj1cqGmMDB8ZR+
	 70Vc70BCozEpYbWUtnUiV541pUaFgdARk+QsLSVfA9zcTzqd/KktW9+l18o4nrqy7TJmo
	 iY6vwzBVj/DZp1+k40FjtmCqrH+F1oGWPG9LIR3Q0pEkE1sDryABysOF/riuelxJvk42U
	 xhieLN9jtg+JP5vol3OfBr4g43U2ehEN6VFYzeVwR+RXFdzjeQpTkSG01rgmK7sMnoFdP
	 A1VeLhq+giZWp+PlR3CkHgmdszPNL4mEY00Bx8DMpqxNxNn7vOspx8DperOo3y65g9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
	b=Wagyj/lyHt/XTgtNDGm8BRqOl6u34qza7bPRCpiMIMN0K23JcVkyYwGnLw17IMB0CvHD
	 flwwIXsKwPU9Cx3sVRcXgFZxBid9JGVup6gL0OafPKol7LwAjXfTa6a1N8vq2rgFf62Ck
	 qPX0CPNb1UQxyRKOTGHuRiGaVGsggFzJCuRnPWrnHBIyxh41E+l+UMvfeI5FRirOyN8Bx
	 wSJkSUkPGKeOn7xLOpaprPSUEtZXJwFVlNS0kBw52i2HCgPjP3o0Yr5kkbjTy3R4rvIU+
	 YLeDEpgFmLtWXeofw/zqTnBapmQxrOaP5PTgXbwNOSchKrqMfQvlGNlbgbm35Nfi6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHFWwJ47;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC6860A261F
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 01:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC6860A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHFWwJ47
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so211847a91.3
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 17:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951122; x=1797555922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=EHFWwJ47HTy6FpWHGQQMmVRlu6v4U0xrzwtDZp3wYokHPsQOt3RetSJs5fJWkn+08s
         FE6WsJAAp+reWE5m7dKwJt8A0MwhgB8d2Ua1cWbzbARjCKkY04m5ChVUARSxh0dskK18
         Hl59n5s1bEsFkDIUQSzHuojJkUPa1hlrbqq5qJ+yX5R7murw7RmAx6go+9ic3968s3co
         SG+dxCr1u05T69xvb33ahhzNrKLW6+Duk03qyp5oW0sV5T+mUK7kqUHp0WbnmAiHvLFH
         us2wZ4Nl4un2LMOSHLiLxfl2pmK099CiMUx/hwfHu+Vnl3OP5wR3ETmmGhQvVvlHPnsA
         T3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951122; x=1797555922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=YV3f1jjPcRojrQzyZK2uXSDpoFT6doNaweFI6PFi6ThVu7Hf28q59eovBQ27FGPKZh
         9rF4PeNqIxsjJathP4W/OVy7f04uPvLaut99dCAVsrKqePVkpMOIM2KysJSM3+JZ/53H
         Boa2PoBLkqa9oO6XDHvUmpSPvkr0GaoqK1eZFC8EJNWXbahJbhafAvh0EgR0d8rAY0On
         z4Ek4DIKFojhRiqznC0fZn9xR29LgWEtOYNasTndEfX+S7nJ3/c3GGC9SQvV0TNgYShc
         mGnfZdNvuzKe07Wq3g31mnvD6OTK0Gw4gAov6r6YqQurnCOSKCW2tx6q5UUK+hG1TEIQ
         YOxQ==
X-Forwarded-Encrypted: i=1; AL+hErE4wOg3YHQt0vO1Uh35uONp3ekncJ8sz1YlE39xYP892yn0DLLSsL6tP9MnhXa/mIdCJAHLFN7nsjfjVe00vg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7wMmeueYcBakqqV95DBs28reZ3GLH/DzpABZ0kKNtR6QR/bsw
	B/+wdGybVkf3w2/RMl/3yQjclEPnoBPWLXRQnph9/NeUgukuruntig/k
X-Gm-Gg: AZFdTZcfHlsq3Ybs9JPU/KMmGQvSmBZIXcIAyeH102XAMuEub7qFMVd3FsyZd4suXkN
	I4jkGR8WaFYsrPncZfy7ZoO54e+9koA764RWSiSiOirTCnxMLo6l3aI8urZZ/kgDUTpt1CIjXq/
	DGR/o4ptZalNDtWHUuCn/kY68zh3uc+NqSF80Ct3QlmH8Y9p1TbdVVRT/YAja8D8D/pyJqZ2jgy
	0mry/j7pT1CkWHNcQBC/p6uF02rXDgXp4Dmejqa0FSaBrcm1slPT5hckG4lDQl6x1P8fb6dlyzD
	J6m8aG4mCfyiQrPpR3xCbUsqY3TOHZWC2AVOVf4id90YwM052DxZGJUbeO7Acu0GntPSorAMpJ3
	e43Vd3ik0zZvpiySEACLPhCk7bgbgbRGWPJkqWeaVkWI+peJaH+aOqb2EBgUK0ASUxWNbkgNdiS
	VHDObqyD7VskvtF5DMMVtRQWfCPCT6shL0oLZ441ITcNSIT89qWQsRWdwECllyDYhwMXTJc/ezK
	g25hlgMbnO1eu48BLHrsLGzzWSTG0sURSqhKns7DX83vYbHHVXzecVcD0QawXWSw9kTUhAtFq9j
	z0YzC6+mEQpZjpi1XoNl4kDcod/8zvK19WC7EHCpVubtXbI6u8N0QC+zTF09HHIqlwkuXlomQhy
	b3jAe6oKCE+X6IDIijBBTG1/YROceTLUUuekwU6tEOQUwL1au3XGYefeuPeaoXuTpBJx108Odah
	HrGz1hn5JyrI4yn/AxSSTWnfpibAACDQgXlIEyXQ==
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr811618a91.14.1796951121959;
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 8/8] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Thu, 10 Dec 2026 17:05:05 -0800
Message-ID: <20261211010505.625785-9-rosenp@gmail.com>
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

On parts other than the MT7612U, mt76x2u_mcu_load_rom_patch() takes
hardware semaphore 3 before checking whether the ROM patch is already
applied. When it is, the function returns without releasing the
semaphore, and so it does when the firmware request fails. The
semaphore survives a warm reboot, so on the next probe the poll for it
times out and the probe fails:

  mt76x2u 2-1:1.2: could not get hardware semaphore for ROM PATCH
  mt76x2u: probe of 2-1:1.2 failed with error -110

This matches the report: the first boot applies the patch, the first
reboot finds it applied and leaks the semaphore, and every later boot
fails until a power cycle.

Leave through the label that releases the semaphore, as the PCIe
version in mt76x2/pci_mcu.c does.

Only build-tested: on the MT7612U the semaphore is not taken.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/471
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
index 9102be1803b7..ceb8896a53a2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
@@ -59,8 +59,8 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 	bool rom_protect = !is_mt7612(dev);
 	struct mt76x02_patch_header *hdr;
 	u32 val, patch_mask, patch_reg;
-	const struct firmware *fw;
-	int err;
+	const struct firmware *fw = NULL;
+	int err = 0;
 
 	if (rom_protect &&
 	    !mt76_poll_msec(dev, MT_MCU_SEMAPHORE_03, 1, 1, 600)) {
@@ -79,12 +79,12 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 
 	if (rom_protect && (mt76_rr(dev, patch_reg) & patch_mask)) {
 		dev_info(dev->mt76.dev, "ROM patch already applied\n");
-		return 0;
+		goto out;
 	}
 
 	err = request_firmware(&fw, MT7662_ROM_PATCH, dev->mt76.dev);
 	if (err < 0)
-		return err;
+		goto out;
 
 	if (!fw || !fw->data || fw->size <= sizeof(*hdr)) {
 		dev_err(dev->mt76.dev, "failed to load firmware\n");
-- 
2.56.1

