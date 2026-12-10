Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861813;
	b=TW0c+87rjwiv5gDltnLELPncRAT2S54qpjRRsVW3270jieQCJS7nrCW1yhQWC/WFi5s5
	 XMcXVCLCoMfKSDq/GNITXplRI8Zfw25rcmzCWhxBmXplxrSObwUTUhzEsHsH3qD8zfQlB
	 zASvWi8/UYJOPUc0CYJw0PRd2aZdgizLaGZUmv15mQ7U4sA+zXfTRVUD+v2olgRFYs59l
	 KLTmjPHlM3pwb85d4Q0vsPumMy2DLZrS8GboJCjtVAzh1trLSlCvIxdK4nIhQ+EQYE+/8
	 sEEC66HvGJgO8+x3Y3eksV5RqoiqkC3C3TC/Nv994+LEn4BwTpoVkx00KDdVVM68VtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
	b=vHlEK57UBSVi1fLx5/puPN8x3LCENr+XPJvdXKC5sUBVUIO4PabwnLNp+QyrH5R8T1ec
	 k+APJPWSOp521ftzw5ONM0aReJyaJqOEal2gfmw8Lt5Bb3wQGis+j6vnnev4EpgzjX8t6
	 4GNRnX/b1+XliK/xzjF4Ns9MetAH6NADE6QEp4VjfIu+d5gMUntSQnrSoNGb3Vt8atms2
	 oNnEhF7jlEhTjtLr8K9DQB82C3M36LOo75dHThtTHLUFWWw0+wsvlradbe/TT1xF2uIpQ
	 5vfqkfOkOwQfSsrNl6gRxIubtbwRx/U82GciYNRW1KfIPTbJ4nY/QYqomWMfzmwJy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8VALS5X;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEDF606A685
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEDF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8VALS5X
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387609bc451so388658eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 16:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861812; x=1797466612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=z8VALS5XQmCx42eB5VP4WSlNyn+2ALuCw43SBPyccB1dPJllmaKR15JvSGfWuGk7V7
         Rh9YZ+ap9P+sNni90ui6Fb3tEzdOAxkWHKsMhyuwfwpBXzk6ooTL+U5addfXax4XvHI8
         RKvDPJg0m9jyEyaLw9OWh9xd4Yksh0z3xkX7CAdjpwism4d5xX/S42B7qWDO9C1DtHcF
         KimI58d3HiCry6wXVfWVKyfmdBuX2cHsIzOKQEbNzQWXyHcih6zJAlRrS2/oabUSPb1l
         bbtKWw+GTQdFUeRjE4eAq5+iHfpWK0hb+KHt9kg20cl2gfbaKohUspBBMUdSOKk4VNaA
         jllQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861812; x=1797466612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=iQpRuwfAuT8q8kPUW7QB4tCZN902vzdkHhSn5dE1mUnEZc99NjNKdkVhgU/+i96eZB
         D+oHnO8Ko0zqAjDO6xTJzcjcY5ylX+231Go9IFg39S0Tyw9Y37v+XBi04k1RVyV5uCcN
         VS+C2NRleDBHdwKTh1fGMDBEYET4N3kiYPHONFl+Igizq3itP7ybRompSMSXggPtEBLF
         4FnRVnNLl4KRD69YfCfpOk9q9U5lpylOCOc87Kp1NNraEpkYtjDThNExnc0tRdnbveIg
         r5Scv/aZCNEo6aBEAad3Djl04NtMv4gunMKC/uE0kPUN5SObUo2tGcyItWkHrI9BXaHI
         VGwQ==
X-Forwarded-Encrypted: i=1; AL+hErGepJopfxp08sXKx20vPnRP1pCi4yyTdCEQ9lK7IHPTnPjfacxALYFSIiYLpKXdXrL6AJP96aotuuPuUbAn8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHS3fh9djvGDKsl/prrZ4f7Cso2PoL0Tqst74uV0Cdq/IVx4h+v
	BkAXlIa0NVA/oDMTV77IDC9LKaPnMzm22pRz6K20rPXwmQSx4JltWhm7
X-Gm-Gg: AZFdTZfQiwMymxHOIgOlriAcm5gZJdSO5sqlS3btIfFA6jZ+cwDn4VhJ8V3RDdhf1sM
	/xwD6Hq15+8t0CXeV3ay0RIz6vJvVjg7e0WwnsCoMsWj1sXufwiIkeWbZQ1kpE3wA5liduHDyUt
	6/8cqaJFDCDAwvMQWUKNcJdjeBLIwt0wvXmDYIrkUSEJNTBvWZ7h4bJa3Lz8uL34B4CtnAVliR+
	tIG9jm7ua2yFMS6YgZYvX+kml3SIQh5MbOHhUkWYeknaktqdAa2LZo9a5KwROIMo64KJccgiIAx
	sIsKzekcTnKhPpFDv67PStMcV/0dbGf8W77TCFcO949y6Tw9sYKu1CmqNEFwDQGgVPZCZGu3Jdg
	fCVE5vjSebGLwaY/WgnVVCU7r+Mv9CT4VDw2d4WBpPWlhUD5AoKo95vUCW/OcQz4FYawlCoNzku
	6OZYxm47dp2hDX3k1zWqSSg/6fQ9WHgJKM91hKIGwSh10QF3T567qQ5/91hgPNrpnMsatYyj9yv
	xqkLfV4thiUuuM+x4R5DORvdbzGp44I5lm+q5o2r9ulQRIVsOHX7/0x6yvsUBcxipadR091WrpF
	LkkktM9JVlYegj1a3AX1xHPiZkc5HDn+Hom2eyH4SKIbJoc+gkmV+j2P3GfLsBbGPpfeQNYjVli
	UW8ZIuO2nkwQBE42HWC8KaaycyJbVaAbS4uc/fw/e2FRtA3+O3Ulk0aYJ8LAVuVi4uNuyDh3QJs
	PjSg==
X-Received: by 2002:a05:7300:8cac:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-389ccaae50dmr1528217eec.2.1796861811986;
        Wed, 09 Dec 2026 16:16:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:51 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 9/9] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Wed,  9 Dec 2026 16:16:19 -0800
Message-ID: <20261210001619.110708-10-rosenp@gmail.com>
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

