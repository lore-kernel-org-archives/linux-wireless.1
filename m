Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051349;
	b=yuXURO1EkCMqHXqbsstD09QqPaowmZPx2E+xXsmNjSrHyqoAkdtckt97U4+epFeQ5kSa
	 /lEULvQHaOHoANw36b+dUJHzl6hkDSrcndq+9PVjJc+IYxmsJ0UgCxLTTlMqJKBOefkjw
	 g2FZDqfaOaiuQ8PvW72Tsigs5GtUAE0/fd9Rd10RZ2ki7+ievtADMl5BE+fYs/2kGPh99
	 inLYa4YWnrdEdZk2GlkZ8hc/sjJzGLwV62hWSGL+CYG5gHG52pFkeHpi7sXp+LWZmba0d
	 +x/YbXHl7RKDp2/YBrLnj7zlqwR1cDzx7VM5rJPZL7fUFV4i6ny1mfE5Vu34V1UNdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
	b=wRVCb3+PTvRPJDjbDHUx+DO2e8GBxMVG5Lbp1XKWgMH1RbNSlGRO0FelU2j+ocbA80y9
	 YszfiOXvcc9OZ/Kb6ctgWxkc0ZTt7NWk7waelZgXjq8jfX+7v4DvR2qAhn4gxDs4NBY27
	 NVXOm3eIQ/CgPENmSL63Q919Iofpipcg6BAniJWprMKYSo34PM3Y4COXCo9BRjFsvRSpp
	 eAt7vS1OAxdIl1onp+88xolwwOLM5lxC0gaacO6JUHFDIeqYG9NhWuS8DfKVPxoAy968D
	 LMAPTnvXu4NTS/uJJTPzrIQfIRJPQf4q09mB155fSV8bWyCtMS/gvxpiA8gfpzc6UQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmljW+lN;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3D5606A6BA
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 04:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3D5606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmljW+lN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f020d0169eso7884055ad.0
        for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 20:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051348; x=1797656148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=xmljW+lNAWwFAjYa5kD74J9kbc5wdA31NSNGnGXgvesbMtmvUmkIshkqwwJqeZV8hu
         dyRDImzR5wOVi5xn15GProRBwK3Q/Nr5CuVw6U8HQCzW1zory/EA1jJRY5JLeqlkqFrk
         AOzopt8RP9ytUUMH29ZSk9DV3IWPW4bH8oR0K7e9JTrGTWwLzdaOVRE3OgkjRiTQCOng
         dG8D4MNc1I0xJ1muAxr8n6OWwjrTKbRnPUnNiEhXZXEQbLu1tdKkWKJdlobsEAY54K6L
         ktVHEuJstNBu/7Z1VJ8iFRLcADhovWTCRlfKP7akiWaS0SxkMtm4GkQ2cCf0V0BPN+TH
         tmSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051348; x=1797656148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=1wS3cnIFBpvYDYZg8wySJhGbZgx1ADRbjddRUw9zFR3XGITUCWOTkwOYYmhWtUplim
         s1MaC5vmoZusgMBdchAltzLpBe88E3EACZ4FVy5ewlUwo/gLvY8TgTkJxY4QTnwN9O8M
         X2cYbfx3ODkp33gpZNxnZzCffhTil0RFTiQgfBGtqpgV40kH4I1a58zrIZCREOijMkko
         PKAaGcD88fopvQKmNixwDMxbxmJh7lA3i3/RutcJ/mbRqv8v5TAuYByVcW6VifVFBQre
         CmCjrVEt3bemfNKmdrliVE0G2WZjBHrmrJV+B7tgMWN33HCW/phPGqrK83ePLVli/ga8
         iPQg==
X-Forwarded-Encrypted: i=1; AL+hErEUYP3PrLHBrnfxSgOF2vHbyUBDRIqhOFvc7nELUH/LGDMeS9rW8noLZO7F2aIOIe8p1iGQ5MuzAu8tCxfOOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZrm01CY0oOf4RJtem3ZcBBXUENrJuhl56SaDK/24BHuJ4HAZ/
	8sdb5gNlfemFlLiiyLKXU+tVWhaXrGJmeKA7yBi0Vofsrb5UgmJSvnBz
X-Gm-Gg: AZFdTZcwlREdedekJ30PahmIx2ypGTKz+sU3on5+Rsvuqu1oXQuFe9aPjqIE9l4OjMT
	3hk+hyroyQfiW9II2YkENZwNX6pLtKA59dBungTE29sVZr4I8WyA5fr6x2rgzvxNmcF2FAqu+5I
	KnYB6uC6gjpn2BSlgbmC+z56EyTeSw5Elm6WyTI/Atep37ywkrMqUIhrCMvBRjeeeuCz/qeF5Y/
	DUFxN8O5oziA6JOpLL6Hwg0iZFBu5iqGiyaLbwwonIqRpve5T1ib0LA9vn7l4XQlnMFT5E/c2SH
	LdGdf5/V4MuflGDoqdZ5gX9LEIbXSUGEbyZi+Snb1SB8phYmYkn25u+e4A5BUr3yheMyEQZKhft
	dQBuJlS1uOR5JiQTKJY6d1idzk8UEOk900Qd89yOMS6AfkI+NMcPmfy2gEx6gudZ+KKIuk8afBN
	8Y48J6uRtCu+9M1DqQLLH4dyXR3bLhCPpJbc42Pzhz3/eIFsz/SEpZNXpa0HJ/QhLOlB/dij0b5
	36gRVYXg6uDpXqpyywhfmfyfTtx3ALDRUD5m1ts8T6GBxie8mk3vNd1SuJXnWCgAtZG93qOI1VY
	VljZ3i7/kJatLZvlCx30Obe3mkFt4Ug5RE0hgg9YtPiXeKrsKz4SHKtFgQn+v+wCOGdriceq9os
	Fnv3cd7JTI9f+/B7s/3Hh6j5u4T8E0G5//aXh+XI+9HasL1mVAeJ31AkdMuDIBQxNZ+dH+C/Av7
	6r5W6/0JmMI1YGHJ2c5NVxG5ECHzfm/78fD3TTw5hr1MnD5JDb7xl35JxKF9M=
X-Received: by 2002:a17:902:ecd2:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f4a929a2a7mr103265ad.13.1797051347822;
        Fri, 11 Dec 2026 20:55:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:47 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 09/10] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Fri, 11 Dec 2026 20:55:26 -0800
Message-ID: <20261212045527.1437149-10-rosenp@gmail.com>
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

