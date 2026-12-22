Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955705;
	b=wnE4nYBN3LjkTZo/pmkOsga0MF/9VuhGoHLOtojlwXpeFO/T/mG3dbi1qUPs3mvEg/wB
	 zhLgCD1TMLiC33iJ2Ipt2AvLyelv/ERXMI3GK3ESowxzYN8e8yIdULH3YyvNfqoiT9AfN
	 gRN2XoMdZa2RaHP0bIQRgf4mA6giZNfBAr+hMbQ3q37gXzj+XdFkhFkdR68qjUz/XKK9O
	 uHos4U/B7sRVdLOTFgJrctreFwnx4Js1zvpYurAOoyesDS+c7qJYKzoSkQlJWaifTM0sL
	 nzNlD/VenGDu1S31iBGgDqubf2phcqsy4+g2nPMTSLotI23v5ZLIjaoFkE6kahJyN/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
	b=4OjwKY7XDqbGBn+wA4Joi/vlMPTEzTtFnIA7QlXDhF3alsN7ZnuQMb0LWYHmNUtOPvQy
	 gg9Z+0Q02KCYxkgrdORVaVd7YrY0F0a1PAIXaWLf6UA9yihIFOrNXD5koOhrTQdPGBkEa
	 05h/ftYq23LSG3803ojV+/sAWdpwFdhv9I44vyJFDAwqY5lNE9B0boaewrAQhbcf+GQrr
	 sqlmY9jlKwFnSTLCuG1so8WXDJmooyOdVsnorws1ErBBeW7mnCEy45Eb/X4j8MZ45Ioxv
	 IgloEZOS1f7qlbZ98ukjQwmjTFzXUOt2b3bk5ou2DJ1ig9gPuUn1ZukAT9piWitGmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6TYJOYG;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01125606A680
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 16:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01125606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6TYJOYG
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so1034869a12.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 08:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955703; x=1798560503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
        b=r6TYJOYGvnOFSPelBIwQK55TWlqXI+JG4bNJ/8gU0fMft/OOJrZbXt8gzKBhXbGS9t
         E4+mSagMV6vNxcR9owIYhMmYK4Lk/X2v4xOqD86qQvD8GK6+ZzAjkgp6TkY5fxnD+rcJ
         UXk7gFETYKzZWKJHqomtW8Iw/CiEJGc/Wsti5topLG9ULQZcSBpnIOyXB/zXgAMtrEqt
         N+0Gy/6W5t8Ks/pac9sbgeEZSjibc+wi0fy4jhV+E9yqDTB5gcRsYw4z41ntejli9iBJ
         yiGWPzugqsbCNX9yE7wwKouoFu/tKEaIpkJS14yBRRxYRhkBs6q/Oiv8wAPpjEeoXvMC
         W6ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955703; x=1798560503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
        b=W9PnYnsvUZ39469d4bwvA+F2dWCagtFHincOvz/EiXVQfpFhkD7fiFsBZey0plxZS7
         x4/KqEQom/M4ZIdBKDvfCGutkK/WdEToikKF7b9CPd1TduWMj2mLpIYG4kLYtWp+0Y6S
         JJEl4MGEGEXRs/QLW+1T95OkFItruArV7ZNSjDtOM84UpK04/LEpnLqSHE5So2VmuplG
         5IfGLcva0H0Y6o+oJa8pIJkcKDwqcxoBgXheD31SQOAG2+FQnlDNjyJgJPJzANn40fhM
         cvpWsOVne7VdZoN2KWwdPSu4m7m1qWI6ZGoQEOc/PybJJCktOSmp47nIUXxJvc0fLlyr
         EbFg==
X-Gm-Message-State: AB4q+uFpQ7AQztW7ZeWOs8aG+PSxRG4Y3hG1LT7M9dKcvRC+MgULJdsW
	7uxN/6Zw1zMyBUTJmViWPHXVgRMVD7c6wpeVsCBoibcrFIZEWrbYO2IBjy5VLc3pCzM=
X-Gm-Gg: AZFdTZdQkYCxNlwwGsvrVox6UYVTqRUhZgigjHkfDbDUVWNwfK4nYzAkj69P/MLcKzP
	hyI4Nl1ArZT/nEsJ3jCh0E6fu6sHtA31rQSqVz/sg8DtPimewV0yENitmX+3nV7X63gHLzExA/v
	WWuGKxwIadd1gigXJKaw56YER5Ejj3HV0q6R5z61AyzV8UV6KmVGX8irvQLsOfFGjl2wft21gIL
	yc3wJ+UoIQ1aI0l5mGgvbSstABe2zXiIYT9NsOWbNRY96KAYes1aem4dvThmVfj90Niim8TYH1m
	cf+Rnk2BPMkKodi6TZlYP4NyeIj4dAcrSgwbasJXYJ4yFCZOQnLxA/BwnZ5Z1X2eqsothcjmsvy
	TmfLceuzGYTfjXN0MlrgtE6mMP5ABBWZvC4QzRMrz25m77CPuMh9NtyvFog4hiW+aiUAnZ+s7Ft
	HBXOKJLkfdUPAjjC1moDLpXgW72uXQQtPjEh6V+FdYOpeYjrczuZ2KwDRfVKC8UlyE+2oooEPgF
	+onPEPYwr3xkKzd6OdY1KtYYnfYWnYAUfdo2YnBlaNl4ePD6uoGCjwinIsj5i//9lgynPbSWMpA
	1OnuqeO4VVRmK72biFUlS34FJpRIqRop43IBYj9gSSGxXZyPc/7YNdQqo6NjJOlEkYyN41T3Sva
	E
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr1458592a12.18.1797955703313;
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 02/13] wifi: brcmfmac: chip: add the BCM43684
Date: Tue, 22 Dec 2026 17:08:05 +0100
Message-ID: <20261222160816.946121-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

The BCM43684 is a 4x4 802.11ax chip for routers. The TP-Link Archer
AX6000 v1, for example, has two of them.

The backplane addresses of its cores start at 0x28000000 instead of
0x18000000, and its RAM starts at 0. The RAM has 28 banks of 256 KiB, 7 MiB
in total, which is more than the 4 MiB the driver accepts. Add the ids and
both addresses, and raise the limit to 8 MiB.

The PCI device id is the chip number, 43684 is 0xaaa4. It goes into the
device table when the rest of the support is in place.

The two addresses are in siutils.c and sbchipc.h of Broadcom's DHD driver,
which are under the ISC license.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/chip.c   | 11 +++++++++--
 .../wireless/broadcom/brcm80211/include/brcm_hw_ids.h |  2 ++
 drivers/net/wireless/broadcom/brcm80211/include/soc.h |  1 +
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
index 411188010f67..96065fb93a85 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
@@ -91,7 +91,7 @@
 #define BCM4329_CORE_ARM_BASE		0x18002000
 
 /* Max possibly supported memory size (limited by IO mapped memory) */
-#define BRCMF_CHIP_MAX_MEMSIZE		(4 * 1024 * 1024)
+#define BRCMF_CHIP_MAX_MEMSIZE		(8 * 1024 * 1024)
 
 #define CORE_SB(base, field) \
 		(base + SBCONFIGOFF + offsetof(struct sbconfig, field))
@@ -756,6 +756,8 @@ static u32 brcmf_chip_tcm_rambase(struct brcmf_chip_priv *ci)
 	case BRCM_CC_4355_CHIP_ID:
 	case BRCM_CC_4359_CHIP_ID:
 		return (ci->pub.chiprev < 9) ? 0x180000 : 0x160000;
+	case BRCM_CC_43684_CHIP_ID:
+		return 0;
 	case BRCM_CC_4364_CHIP_ID:
 	case CY_CC_4373_CHIP_ID:
 		return 0x160000;
@@ -985,7 +987,12 @@ int brcmf_chip_dmp_erom_scan(struct brcmf_chip_priv *ci)
 
 u32 brcmf_chip_enum_base(u16 devid)
 {
-	return SI_ENUM_BASE_DEFAULT;
+	switch (devid) {
+	case BRCM_PCIE_43684_DEVICE_ID:
+		return SI_ENUM_BASE_43684;
+	default:
+		return SI_ENUM_BASE_DEFAULT;
+	}
 }
 
 static int brcmf_chip_recognition(struct brcmf_chip_priv *ci)
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index f749337a0694..bbc5db6abb70 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -51,6 +51,7 @@
 #define BRCM_CC_4366_CHIP_ID		0x4366
 #define BRCM_CC_43664_CHIP_ID		43664
 #define BRCM_CC_43666_CHIP_ID		43666
+#define BRCM_CC_43684_CHIP_ID		43684
 #define BRCM_CC_4371_CHIP_ID		0x4371
 #define BRCM_CC_43751_CHIP_ID		43751
 #define BRCM_CC_43752_CHIP_ID		43752
@@ -95,6 +96,7 @@
 #define BRCM_PCIE_4366_2G_DEVICE_ID	0x43c4
 #define BRCM_PCIE_4366_5G_DEVICE_ID	0x43c5
 #define BRCM_PCIE_4371_DEVICE_ID	0x440d
+#define BRCM_PCIE_43684_DEVICE_ID	0xaaa4
 #define BRCM_PCIE_43596_DEVICE_ID	0x4415
 #define BRCM_PCIE_43752_DEVICE_ID	0x449d
 #define BRCM_PCIE_4377_DEVICE_ID	0x4488
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/soc.h b/drivers/net/wireless/broadcom/brcm80211/include/soc.h
index 824921191366..77c7acb253ff 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/soc.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/soc.h
@@ -7,6 +7,7 @@
 #define	_BRCM_SOC_H
 
 #define SI_ENUM_BASE_DEFAULT	0x18000000
+#define SI_ENUM_BASE_43684	0x28000000
 
 /* Common core control flags */
 #define	SICF_BIST_EN		0x8000
-- 
2.56.1

