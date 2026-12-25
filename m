Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175749;
	b=jWmmgVzPAnAKschFuz7T7uH9ht8/U5XAUuaEzltlA6cvwZMBf0BqAzmi4VWpRHjLg3ZL
	 jDR7qHpdxfVw9zxOf2hDsvxC/Bgr+fn6+HGRINA9UPsg6+Hlp9A5X6/zeiWkExJLmkZeE
	 WbIEXzG9GsOFBO8s2R+euwTQS0ZEFt/8u5fWJ/RwAZ1d8wn9kaZFeEKTXJxr1ehesw3rJ
	 iF81s2MbnxOJ6pjGu7/LsE6pDhLqSi96z4Paca8mcSZKpm6O6CHL+5alt6OP9y/E3u6hw
	 +8aUT3NlZySOYTTJvDZ9MNDsvYYdYjpngFDw0Yj8C2P6fz0EWJLcAKWBzJ3wLeOEHvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175749;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xU6CfdIaZzdALUeSnaPo4hhxta9O1cUrI7eXfu3nyBQ=;
	b=WzImQHE1pavG3alyWR51zzMPI9jyP/bt4FRAvNKHTOtz5JKiG32cBKXuzEws2tP1CXwQ
	 ssBLmSoJz4RzsxKLDCWDE5dS1kTad5QySSTW30eTeru2qUaIJrqnqRx5Zvf9qaBrYL2Uz
	 O7knCeizJ9lfN68TzV1yIwxgaXkibacA83QPeZu3DGFFVh+F/82RWlB84KPOkfUb8ppvl
	 TATvfbGmVMsakn7MgArUwgNJ0lZ9en/1r/KKJf/Hi/Zc4O0RYuAs8y8+JtjiZmWnRNWS3
	 Ly+B8tEGp4x3RC3aDpMj2EiKyiuxN/AD6bdyGpB7yzP85uXxdHUynYlqIlw6NVkBMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DB3iP7VL;
	arc=none smtp.remote-ip=95.215.58.247
Received: from out-247.mta1.migadu.com (out-247.mta1.migadu.com [95.215.58.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08506606A320
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 05:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08506606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DB3iP7VL
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=46/FUZhD1VGVeJc4w+l0VsZJ42hpV7bPrcW0nSeM0fE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175747; v=1; x=1798780547;
 b=DB3iP7VLiW5sFYXGa7jlT8m1hwGY5c1jhLMxqUn7LNsQzq2T+bEJJfSM/vORXQrvin6pz6lv
 MZ14YfKrjIDok/6JBrZ1gUg/BJXXHWJVzWqk5CZ96lU1D22hml0GBQrOnH5p3+Pj21USsqb8HPL
 f1LnyCRnfVb2VXHp7iIhn618=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 23915b9d0cd35ff1;
	Fri, 25 Dec 2026 05:15:47 +0000
X-Mizu-Trace-ID: 23915b9d0cd35ff1
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	trijalsaha2012@gmail.com,
	marcus@means.no,
	luka.gejak@linux.dev,
	Michael Reeves <michael.reeves077@gmail.com>,
	Hector Martin <marcan@marcan.st>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>
Subject: [PATCH wireless-next 5/6] wifi: brcmfmac: pcie: fix the pointers after a failed resume
Date: Fri, 25 Dec 2026 06:14:27 +0100
Message-ID: <20261225051449.432140-6-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225051449.432140-1-luka.gejak@linux.dev>
References: <20261225051449.432140-1-luka.gejak@linux.dev>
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

From: Trijal Saha <trijalsaha2012@gmail.com>

When the firmware is not running after resume, the driver removes the
device and probes it again. It frees the chip first, while the interrupt
thread can still use it.

If the probe fails before it sets the driver data, the next suspend uses
a NULL pointer. If it fails later, the driver data still points to the
bus that has been freed.

Release the interrupt before the chip, clear the driver data before
freeing the bus, and do nothing on suspend and resume when there is no
bus.

Fixes: 9e37f045d5e7 ("brcmfmac: Adding PCIe bus layer support.")
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 132543a231b0..1fa510daf873 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2984,6 +2984,7 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 fail_brcmf:
 	brcmf_free(&devinfo->pdev->dev);
 fail_bus:
+	dev_set_drvdata(&pdev->dev, NULL);
 	kfree(bus->msgbuf);
 	kfree(bus);
 fail:
@@ -3061,6 +3062,8 @@ static int brcmf_pcie_pm_enter_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
+	if (!bus)
+		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
 
 	brcmf_pcie_fwcon_timer(devinfo, false);
@@ -3097,6 +3100,8 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
+	if (!bus)
+		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
@@ -3117,6 +3122,8 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 
 cleanup:
 	devinfo->state = BRCMFMAC_PCIE_STATE_DOWN;
+	/* the interrupt thread uses the chip */
+	brcmf_pcie_release_irq(devinfo);
 	brcmf_chip_detach(devinfo->ci);
 	devinfo->ci = NULL;
 	pdev = devinfo->pdev;
-- 
2.56.1

