Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142005;
	b=2/wVbMb2WVpTG0HVPJ5vfY+R6AqfOHv+gfQOqHclUOec6HtOFc18rAly2Ww/B2AGeAnb
	 4lz6ipMPj0ONalP2ODzTVKTmvH7qMR7X8pFOJt/XCsd843LI/Yv1hoVgoD77DHwtBLFBX
	 ClG5JzJavOIsWvxpOuLQ8tG/z5Sl/3i0tA1ENG9zEiw+0HtqvAEyYFVJmLVawMZmPBM2b
	 W/GtI7aBV4emB8A09nznTean7DFIFwo6vCKnuuefXECHGV6RulVmSk9P6BilGPdl/QUuh
	 D7MlJuz18R0YqdZC8l/vlWWqyrktzezLxniQ6y9G9fF/QoUHl4WVYunelN6d2BdtKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
	b=Xm5vUCaezALL4wBTrVtkp7RzDrGDq3JQwUx9jhCXqpxaaCIiOtBrK1CCTAyWL2C9yVnV
	 nunmSEY6zZa+IkBANxp55Lsm90GzcNItisQg6K8Vsff7iYVNXQBNxCA0q93Yx0H+YCAJH
	 zchh72M45CzetSzrz6s4vCVVfbcpDlVLpjhOebtdkRkNieJmZq9X/btc3k1HNd2/IAcEk
	 KKoc8PxRz/ilAugrsK+U+SOXTY3sLOXAzk695l+F0PMO37B2mtJYzSkse0C24EBCFlEhO
	 3sXRgonxXlAC+HmYgBZ/xvjDVje5/jdRI/kTcfXGFDV/vX0ReInuzyifJP7bDJGMJEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp+8QR0q;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2ED606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 19:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp+8QR0q
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so28516205e9.3
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 11:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798142003; x=1798746803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
        b=fp+8QR0q7w3YHLCV2/lKHJwGDwSTjKQmbb1aj2ejYLBfIS4yygyDWIe4+axCYZMX/q
         sYiPi/moC/VirAJCwkhmAZQNEEBg0jITRg7JXrluP7b5H064B5qK/BEdRpH+lSOb/A3f
         phjpWa6J/tvae1SeUHY6rzaPfq9LbjKRBuCss1VztFfsS+UKGJDfXPkXsNkzlCQRGROH
         6N4HEinlIgIc9qgnqPx2TidZCnDXyCguA3PKSPpzgIcr46ZhutBD2DaNx8ih6lGCvV3K
         Cbtgh1ZY9lVOl+j7AeyQDjlvBm3hix+WH1cu+QOluXqJaq4yMd5n3cPlirx3XeTH5Z45
         ElYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142003; x=1798746803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCf8Z03up0+Ipffcia1PDMNvDKOfdnNDi28+UGi6zZE=;
        b=QDr4UgkjbFk4LdaeJIpc92NVtMdP/07T1a84jGuEnITM8NQEkqOjkTUG7u6P/d73gc
         mtVGzzBBsd6tJF2K3UdY2j0Adak+p7MtjtSBCevLEMs7jHtQ43BCMbFwun1A+WLI0nS4
         xn5btagwpM0mpWe+5D6igHpMkKzwaAMvu9cKEL4vvFmseFoUYt2HVYRS52qn0nRikxBp
         apUqo5JMoxP5ViaAQ8p2gDkpeSzS7zHUZQxZk4o+Jv7IIR0l3aIRlUTVsxqOF6vARt88
         qcMRklJMR19mj80FnQrW0w5XJSdq9+0p3/QXE2x1zgJEjq1zIgGcX9T/hZ3U0g49SgrR
         6XnA==
X-Forwarded-Encrypted: i=1; AL+hErHnElEjazwlm8zAxHYVsdZnHO52ozJw0FMzhvTi7bTixUVWcYbGO44YiE8qNT74+CQVZUhlwgSS2TDdqFoi0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFF0xoQ/BiybQ1rlhjrsotqBNzvSj7cdxwEZ3E299ROSujmLgyl
	gkqSQQEYa7qZWJYz/wp7iRd7tS0xSkj7aFYxmwyWolJfFkMKd30CPNk=
X-Gm-Gg: AZFdTZfLcAQZU5tiTWauDVvGgmMvIkOheLJgYH20vD1uRhdJVZchVKuuJMY9SooDYYa
	Fxe6XjlZaCRx0BkiK7QjHdJse7X7DkcvNHqqiiPRV7BIheSnvwfQItAdYyYcVBYeSsokQnhP9dc
	iu2bJJ4tcOTty2XyIhPnroPkgc7ZnOt/2Px37DGPN5ZLEJWDubZtEFwgA/WdbG9mKnmeMCgHLw0
	gc50vb7C0tDJ2pVBgISLDrUHZnlqX9hpayK9J2v4iS6i8sxcZTFAatKcYaqjQG55iJhDMykuyvI
	Mgghqqj3m2ia3S3BghrjDRa2Ud937BFcVWIeEPbaTZqx8AaTEhCcyNDiUNgQIIyKRNOFwQZpdoG
	+yQDrqefK2FzGQJdrc64foABfYlNeLGSjFwAEN8VpMBvJ1mr3rqa3js2bkwso/KKT3fS4VD4t6u
	vgm4lXRa8vXkFjqzOoE7kTv6ONAg6d4NEo3kDVSCa7ovEu/xjlAl+7Z/PyI2XzrvGHCa6lpX6he
	q4kDFz6vTw7sENJCWLiLrc9begPlcJbJIAc2ZNRl4rsYsVFcvT11jISTd+lkd53rVBFdfd9hHOy
	rkFbsfAYmlGZtKxbhHafvDdi4bxvyVwmLX6c8wxnGDXHq1EyandJz8FJqyjD6yt7YbtYhreeUTf
	XRblxp9QZhUZhweGwJJ8DnLmXzye3tzs1xPZqrTeeuYMnIBcNa4DLTG29oiYzouOyd+j7MEsUd5
	cVW9vT/H7pLHb9UIE+77mtoJ4ltiFx9w==
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id 5b1f17b1804b1-4bdd38b44c4mr118308115e9.35.1798142003037;
        Thu, 24 Dec 2026 11:53:23 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:121c:56e5:bcac:230a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm308010165e9.0.2026.12.24.11.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:53:22 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Michael Reeves <michael.reeves077@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: brcmfmac: pcie: Report the chip revision to the bus
Date: Thu, 24 Dec 2026 20:53:21 +0100
Message-ID: <20261224195321.2547887-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Since commit 7726f533e634 ("wifi: brcmfmac: pcie: Report the detected
chip ID to the bus") the PCIe probe sets bus->chip but not
bus->chiprev. brcmf_c_preinit_dcmds() takes both from the firmware's
revinfo only while bus->chip is 0, so on PCIe bus->chiprev now stays
0, and the chip name in the firmware line and in the debugfs revinfo
shows revision 0. On a BCM43602 of revision 2:

  brcmfmac: brcmf_fw_alloc_request: using brcm/brcmfmac43602-pcie for chip BCM43602/2
  brcmfmac: brcmf_c_preinit_dcmds: Firmware: BCM43602/0 wl0: ...

Set bus->chiprev from the detected chip as well, as the SDIO bus
does. bus->chiprev is read only for that name; the firmware request
and the chip setup take the revision from the chip info.

Tested on a MacBookPro14,3 (BCM43602) with brcmfmac from master
(a79543c10b20) built against 7.4.0: the firmware line reads
BCM43602/2.

Fixes: 7726f533e634 ("wifi: brcmfmac: pcie: Report the detected chip ID to the bus")
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..5b5cd94 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2937,6 +2937,7 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	bus->ops = &brcmf_pcie_bus_ops;
 	bus->proto_type = BRCMF_PROTO_MSGBUF;
 	bus->chip = devinfo->ci->chip;
+	bus->chiprev = devinfo->ci->chiprev;
 	bus->wowl_supported = pci_pme_capable(pdev, PCI_D3hot);
 	bus->fwvid = drvdata[id->driver_data].vendor;
 	devinfo->fwseed = drvdata[id->driver_data].fw_seed;
-- 
2.43.0

