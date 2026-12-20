Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787405;
	b=eiA9bLoHdNiU6vKfU9bhbmQDnQivK43BiCPR7f51d6C2E2eadIZDzOoXkUui0PnV5AjW
	 NgAtuWWMav8bRwQFGee2cBP/B60jq/m1huMNBcxxAR4EXug4MUl+GoD+lg80vi4MOIEPi
	 CPqv5McVzGJcTjDYm4IAk+fw9bnS0IXAWq7O2ChkKwD/BYGjqc2zZ9qeL4MNRLQWm1HEQ
	 H0pAc430ocX19Sj5wHNViKwFNJj3AEZqr4ODX3VFlvckj/X2G5+asAzmmP7PjNIT5MaSR
	 iIapLW82fdgSCbc8xScZ2urLh30Qks4ul5fioEZjnaZXbaU6ExpjxjsyzlP9iwrZFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+upy54kHHYbeCTw6A6O5TIv6jEloCghsDr0TGiGa+0U=;
	b=tdO0KqWziSwVAc0Qr3OB0R6YiIZ/vQnhbbgg3jyp/GPHJeN97UOkuzWjwIY7gV56oh2r
	 bzff8y6Zknvh7B5aZQ0+tN8C/ohnJzp/g3Lg/QhxCNdqAczIBlcQGQpSCD/MRMp/w6mUG
	 EMdcogTQ3JLvodQ8ZBHvGTGo5YJa93OGJb1yhDOP9aigha90gA5eGZfQHYAFncdcpa6+h
	 oHr/9amiMjiv38TIqorrsnHPgCT2Ox3fAON3LbdhgyUIESsqLsKjplIYCZN3xQaL1cbzS
	 TpvOSRry6UwxNV/gH3shhJMZLTwNwp7U6hMmOJeyxxCQDyJt3BUzdQgqirAk3rvlbxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCdmsr3K;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6ED606A332
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 17:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6ED606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCdmsr3K
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so11009630eec.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 09:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787403; x=1798392203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+upy54kHHYbeCTw6A6O5TIv6jEloCghsDr0TGiGa+0U=;
        b=pCdmsr3Kx3E9/bjNoqD/x+PjB5BBQM+5zR73ts5wYjLcisMesspRf3mRiMLpUN/GR3
         ymWAc9yr1KFjpuCnuSOk5ksyudjI5A9t9WUGAxo8Eu5FhOUv27k0DnVVCe/jB1BOU6fq
         vzA8BYe66nTy/BoxHs4/iWcbmCbx9SMfHmSQuNefc5YbB5zSUIppCPg/BvDGOGpe+J6U
         e2nnjuX/agz+FCoQFaU+jRLOQ/h2kMN3ncMaLydDHbPy2FS+0TD0YXnXTQSnQBQWGErT
         eJ6KYPLSy7Jl/FjeYoxunuNI/B0Fxo8Df4x5SbupHuV0R3ZnD7Ciuund5lH5sRspJUFy
         5PpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787403; x=1798392203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+upy54kHHYbeCTw6A6O5TIv6jEloCghsDr0TGiGa+0U=;
        b=xiZCQKryBY/v81nDdjD+G0xcCYemrEvaIAOaMTW7QS9hfZkRmoIDOQvJCfcLOpmlBr
         lkte6xeJwNGdY1OspdsCKgWoCrRJMO4t8QM4WcYIibnTXAVoL2FcFhiiSkSb8okb6YHM
         I8pHD6Bl8kBwCWldwsTHdyK42WPE6TidlxckoeeOyxlLvfXM2W56SZ4EGRfKhEa598iy
         f5jwHzbJHRSQf/IS3hQq08xKCzsJ5Z4FL0fsE/AG1ptXuQhzVJ9IOxbcONGTpbCvv7WJ
         6og4PTL71uxi5Jtra6Zpcwpc0nu6dOLNDwRY0TgKpTuN3b2zqcGl0SWG00rSM3LNzov+
         AurQ==
X-Gm-Message-State: AB4q+uHSqrIY1QZrDDMFrywXGMSfyK+krgRfqnJrBQam3NBKCnQHDmKY
	SFnAZwodEhHbEzYV0/BHOLuOlGdkDUmZ7AAWVZIe8Q2CWQi6p69ozGPUlV0BL3oq
X-Gm-Gg: AZFdTZcTDS7AsCZD568ieH2BcZclr8XwX4x+tpjhk7+0IpM7NpYsDcqoJGF6JnmpWW5
	TVeoajDs97u1+L/X9HaqF3yDOlW/gaen1TtO/+RbJZkln+RWXGdGCFlSFnMU6eYZYddNKG2qY/w
	SVDmIxn1q0QdGFYQSlzBMx/9fJOsSX9cWCtxSxFfNTSjXUR5B4PcEkn5x7NnvxO8O68VyCR47Oa
	AX5hyWkO8PibptZtRRWHzOboU1p+waM25NvXz3mh3iOnw+yIqfbSG+3A2EpOy6IOcOLDVQL2Qwv
	IVWoZOT5ElYAHaF6kVSus3DmFNllAVqjP2Y8PbtRzEieyVa9lvsH5/uWri3qhRbPazyoPx3kLI2
	/mNdK6sue9EmXzzzAE5CXraSjSs+sJV1TuVl0693TDcmn2SmC0ImOYjSa5zXMa94Qan8Q5VAAos
	BhEe9b/mjYEU8QhyNJmCqT4ehFdjHYe7QnldfNxyoGhOmONx/s/u/omXcVNQDRsGjyUmR82Wt/U
	eTTOHQdRZHMo6I8tksq4ghIgSfAEANQMyb3xh85b8/saaVrnFyuMa+0mIzclKjB2QWpIHh3GUbn
	kSJlY8vh0H9zUmUfboNyjZCEG1twG/SPAwJs5vQDDAL6rhLJCUVhUAsm/0zO/7ZTqI/QrHkMdp/
	dah4qXSvRrRkBeZ5lSiXPVTpuzLpFdAxrn0CRHfrR9//WSi3LVvvnMzhPidmpMau0+sIOPjXRY9
	yOuuOHtMoJfErzFZA4nXM6Thw844yIs4Rvq3XCfAmoJsgOyws=
X-Received: by 2002:a05:693c:a797:20b0:38a:b324:3aac with SMTP id 5a478bee46e88-38ab3243d9fmr1784417eec.20.1797787403407;
        Sun, 20 Dec 2026 09:23:23 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:3509:b232:720c:7b04:9d59])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm7540243eec.4.2026.12.20.09.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:23:22 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Ulf Hansson <ulfh@kernel.org>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-mmc@vger.kernel.org,
	Suraj Sonawane <surajsonawane0215@gmail.com>
Subject: [PATCH wireless-next] wifi: brcmfmac: add BCM43756 SDIO support
Date: Sun, 20 Dec 2026 22:45:39 +0530
Message-Id: <20261220171539.53547-1-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The Ampak AP6276S Wi-Fi/BT module is based on the Broadcom BCM43756
(SDIO device ID 0x02d0:0xaaec). brcmfmac does not know this device ID,
so the SDIO card enumerates but no driver binds and no wlan interface
is created.

Add support for it on SDIO. The chip is handled like the
BCM43751/BCM43752 family:

- add the BRCM_CC_43756_CHIP_ID chip ID and the SDIO device ID 0xaaec
  (WCC firmware vendor)
- use RAM base 0x170000, as for the 43751/43752
- treat it as save/restore capable and set the F2 watermark as for
  the 43751/43752
- apply the AOS no-decode workaround used by the 43751/43752
- load brcm/brcmfmac43756-sdio firmware and the matching CLM blob

Tested on a Vicharak Axon Mini (QCS6490) with an AP6276S module
(BCM43756 rev 4), using firmware version 18.36.89 (g82208936),
FWID 01-f6b86f6c.

Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c     | 1 +
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c       | 2 ++
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c       | 4 ++++
 drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h | 1 +
 include/linux/mmc/sdio_ids.h                                  | 1 +
 5 files changed, 9 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
index c6dd4148a..b87deb2c0 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
@@ -1001,6 +1001,7 @@ static const struct sdio_device_id brcmf_sdmmc_ids[] = {
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_4359, WCC),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_43751, WCC),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_43752, WCC),
+	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_43756, WCC),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373, CYW),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_43012, CYW),
 	BRCMF_SDIO_DEVICE(SDIO_DEVICE_ID_BROADCOM_CYPRESS_89359, CYW),
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
index 411188010..01585acbf 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
@@ -761,6 +761,7 @@ static u32 brcmf_chip_tcm_rambase(struct brcmf_chip_priv *ci)
 		return 0x160000;
 	case BRCM_CC_43751_CHIP_ID:
 	case BRCM_CC_43752_CHIP_ID:
+	case BRCM_CC_43756_CHIP_ID:
 	case BRCM_CC_4377_CHIP_ID:
 		return 0x170000;
 	case BRCM_CC_4378_CHIP_ID:
@@ -1490,6 +1491,7 @@ bool brcmf_chip_sr_capable(struct brcmf_chip *pub)
 	case BRCM_CC_4359_CHIP_ID:
 	case BRCM_CC_43751_CHIP_ID:
 	case BRCM_CC_43752_CHIP_ID:
+	case BRCM_CC_43756_CHIP_ID:
 	case CY_CC_43012_CHIP_ID:
 		addr = CORE_CC_REG(pmu->base, retention_ctl);
 		reg = chip->ops->read32(chip->ctx, addr);
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index 72dd43b6f..fdbdcbc83 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -625,6 +625,7 @@ BRCMF_FW_DEF(4359, "brcmfmac4359-sdio");
 BRCMF_FW_CLM_DEF(4373, "brcmfmac4373-sdio");
 BRCMF_FW_CLM_DEF(43012, "brcmfmac43012-sdio");
 BRCMF_FW_CLM_DEF(43752, "brcmfmac43752-sdio");
+BRCMF_FW_CLM_DEF(43756, "brcmfmac43756-sdio");
 
 /* firmware config files */
 MODULE_FIRMWARE(BRCMF_FW_DEFAULT_PATH "brcmfmac*-sdio.*.txt");
@@ -657,6 +658,7 @@ static const struct brcmf_firmware_mapping brcmf_sdio_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_4359_CHIP_ID, 0xFFFFFFFF, 4359),
 	BRCMF_FW_ENTRY(BRCM_CC_43751_CHIP_ID, 0xFFFFFFFF, 43752),
 	BRCMF_FW_ENTRY(BRCM_CC_43752_CHIP_ID, 0xFFFFFFFF, 43752),
+	BRCMF_FW_ENTRY(BRCM_CC_43756_CHIP_ID, 0xFFFFFFFF, 43756),
 	BRCMF_FW_ENTRY(CY_CC_4373_CHIP_ID, 0xFFFFFFFF, 4373),
 	BRCMF_FW_ENTRY(CY_CC_43012_CHIP_ID, 0xFFFFFFFF, 43012),
 	BRCMF_FW_ENTRY(CY_CC_43439_CHIP_ID, 0xFFFFFFFF, 43439),
@@ -3440,6 +3442,7 @@ static bool brcmf_sdio_aos_no_decode(struct brcmf_sdio *bus)
 {
 	if (bus->ci->chip == BRCM_CC_43751_CHIP_ID ||
 	    bus->ci->chip == BRCM_CC_43752_CHIP_ID ||
+	    bus->ci->chip == BRCM_CC_43756_CHIP_ID ||
 	    bus->ci->chip == CY_CC_43012_CHIP_ID)
 		return true;
 	else
@@ -4292,6 +4295,7 @@ static void brcmf_sdio_firmware_callback(struct device *dev, int err,
 		switch (sdiod->func1->device) {
 		case SDIO_DEVICE_ID_BROADCOM_43751:
 		case SDIO_DEVICE_ID_BROADCOM_43752:
+		case SDIO_DEVICE_ID_BROADCOM_43756:
 		case SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373:
 			brcmf_dbg(INFO, "set F2 watermark to 0x%x*4 bytes\n",
 				  CY_4373_F2_WATERMARK);
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index f749337a0..14d826ffb 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -54,6 +54,7 @@
 #define BRCM_CC_4371_CHIP_ID		0x4371
 #define BRCM_CC_43751_CHIP_ID		43751
 #define BRCM_CC_43752_CHIP_ID		43752
+#define BRCM_CC_43756_CHIP_ID		43756
 #define BRCM_CC_4377_CHIP_ID		0x4377
 #define BRCM_CC_4378_CHIP_ID		0x4378
 #define BRCM_CC_4387_CHIP_ID		0x4387
diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d8..b9f3f2a7c 100644
--- a/include/linux/mmc/sdio_ids.h
+++ b/include/linux/mmc/sdio_ids.h
@@ -78,6 +78,7 @@
 #define SDIO_DEVICE_ID_BROADCOM_43455		0xa9bf
 #define SDIO_DEVICE_ID_BROADCOM_43751		0xaae7
 #define SDIO_DEVICE_ID_BROADCOM_43752		0xaae8
+#define SDIO_DEVICE_ID_BROADCOM_43756		0xaaec
 
 #define SDIO_VENDOR_ID_CYPRESS			0x04b4
 #define SDIO_DEVICE_ID_BROADCOM_CYPRESS_43439	0xbd3d
-- 
2.43.0

