Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216305;
	b=PjJ/5zI31jOmlJCxgnKNjT9PhozKAEInO2pvRf8rlLPXUkS8NiuYBqbIwdjOUIjr0ot9
	 XO6eCs2TJHeV44PWsHHRionNKpEFx1nj9fYmefPu+HH8n2nQ0+O7KSTHhJU2ESZ+QoUfy
	 dhwme9O9rybibCpL/ooSU6iTF5Vx21sP3eFKsuXTFh/pVhgkisAMOlS5wkMzE5J+K0Jxa
	 4sfBBQaTQ5bH1X6uWgssghx/SvoQaS7J7+aivB9uhgFfjxw6GpNv/23kuW2EOb7zlVOI8
	 7Ajbg4BhL8BwIhAj899IVhLvFkitKpzoPq8Wsl1eG0RkX41EpxrcVzUDrgBkvjO1CjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216305;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rkuJ+u5FzToJAvh8yWsJggakG94d2eB5IT65IqbEnrI=;
	b=2TCtPwBMZuuyhM8eQz8Wr6XhKbwOg6ANtCjWid0Yd9fyrZZTOnUHXVer2yuCpjHg2pfQ
	 DdcUxo4NPHH+FSyoMJAixR7hAGSLuhuToiSXrRw6LlZjZogjHAAUsjS1Uzb/0GYKPVHw4
	 ybaHbZFsyISGTnpTpJHOZqDbhbiU2eoh63NA0xUBV5atRptU7PkDG4yvaCoIV6YplJB6l
	 2OFdcAUsb+9nVkbIPEyo6wiIDr4iObKjp6CmvSxSrIOCnEvVsu+ClPkyqsf8diqnDVsZu
	 TlYvJQ7Sq+jggWJyr1F4xS2D++s9xRpuqa9Rjhwqx88xjRtI6QsXOPAJTc2HHM3b01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wfjU1PzT;
	arc=none smtp.remote-ip=95.215.58.9
Received: from out-9.mta1.migadu.com (out-9.mta1.migadu.com [95.215.58.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7358606A333
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 16:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7358606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wfjU1PzT
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bNPFknr3lEfgRLXZvOsGftxjcyg2OyVY2KNfGhNun1c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216303; v=1; x=1798821103;
 b=wfjU1PzTKbHKT00eOmpMMhHKDgQ9jimE0sxom6+PAOmfUi4Q4NCSF3BXHKoRw0T6Vl/uFWhH
 ZF8iLbmXV/OZPsUITP4m0Hk4fd+QerZg3SUPXvBPMFR7C87wK19fmJZMu3mBfOGQYYSurc+/Dsw
 2xvRldkvjcGARK4gFL6w54ss=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aee192e42b7d1f2a;
	Fri, 25 Dec 2026 16:31:42 +0000
X-Mizu-Trace-ID: aee192e42b7d1f2a
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 07/15] wifi: brcmfmac: pcie: enable link states only while the BCM4390 firmware runs
Date: Fri, 25 Dec 2026 17:30:55 +0100
Message-ID: <20261225163108.685822-8-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225163108.685822-1-luka.gejak@linux.dev>
References: <20261225163108.685822-1-luka.gejak@linux.dev>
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

The BCM4390 needs its firmware to leave L1. Without it, an access to the
device may never complete and hangs the CPU, for example when the module
is unloaded.

Disable all link states before the first access and before the device is
reset or removed, and enable them when the firmware runs. Use
pci_enable_link_state() for this because pci_disable_link_state() cannot
be undone. Its return value does not tell whether L1 is off, as the ASPM
policy can keep L1 enabled and pci_disable_link_state() also fails when
L1 is already off. Read the link control register instead, and fail the
probe or the reset if L1 is still enabled or the register cannot be
read. On removal, leave the device alone in this case and only turn off
its bus mastering, because its DMA buffers are freed. Enabling all
states includes the L1 PM substates and clock power management, which
takes the supply of the BCM4390 from 104 mW to 44 mW in a Pixel 9 Pro XL
with the screen off.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 88 ++++++++++++++++---
 1 file changed, 77 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index f3001b08676d..af2fed129888 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -775,6 +775,45 @@ brcmf_pcie_select_core(struct brcmf_pciedev_info *devinfo, u16 coreid)
 }
 
 
+/* the BCM4390 needs its firmware to leave L1 */
+static int brcmf_pcie_disable_link_states(struct pci_dev *pdev)
+{
+	u16 lnkctl;
+	int err;
+
+	if (!brcmf_pcie_is_4390(pdev))
+		return 0;
+
+	/* the result depends on the ASPM policy, so check the register */
+	pci_enable_link_state(pdev, 0);
+
+	err = pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &lnkctl);
+	if (err) {
+		err = pcibios_err_to_errno(err);
+		pci_err(pdev, "failed to read link control err=%d\n", err);
+		return err;
+	}
+
+	if (lnkctl & PCI_EXP_LNKCTL_ASPM_L1) {
+		pci_err(pdev, "failed to disable L1\n");
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static void brcmf_pcie_enable_link_states(struct pci_dev *pdev)
+{
+	int err;
+
+	if (!brcmf_pcie_is_4390(pdev))
+		return;
+
+	err = pci_enable_link_state(pdev, PCIE_LINK_STATE_ALL);
+	if (err)
+		pci_warn(pdev, "failed to enable link states err=%d\n", err);
+}
+
 static void brcmf_pcie_reset_device(struct brcmf_pciedev_info *devinfo)
 {
 	struct brcmf_core *core;
@@ -1238,7 +1277,8 @@ static int brcmf_pcie_request_irq(struct brcmf_pciedev_info *devinfo)
 }
 
 
-static void brcmf_pcie_release_irq(struct brcmf_pciedev_info *devinfo)
+static void brcmf_pcie_release_irq(struct brcmf_pciedev_info *devinfo,
+				   bool hw_access)
 {
 	struct pci_dev *pdev = devinfo->pdev;
 	struct brcmf_bus *bus = dev_get_drvdata(&pdev->dev);
@@ -1248,7 +1288,9 @@ static void brcmf_pcie_release_irq(struct brcmf_pciedev_info *devinfo)
 	if (!devinfo->irq_allocated)
 		return;
 
-	brcmf_pcie_intr_disable(devinfo);
+	WRITE_ONCE(devinfo->irq_ready, false);
+	if (hw_access)
+		brcmf_pcie_intr_disable(devinfo);
 	free_irq(pdev->irq, devinfo);
 	if (devinfo->have_msi)
 		pci_disable_msi(pdev);
@@ -1263,8 +1305,12 @@ static void brcmf_pcie_release_irq(struct brcmf_pciedev_info *devinfo)
 	if (devinfo->in_irq)
 		brcmf_err(bus, "Still in IRQ (processing) !!!\n");
 
-	status = brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->mailboxint);
-	brcmf_pcie_write_pcie32(devinfo, devinfo->reginfo->mailboxint, status);
+	if (hw_access) {
+		status = brcmf_pcie_read_pcie32(devinfo,
+						devinfo->reginfo->mailboxint);
+		brcmf_pcie_write_pcie32(devinfo, devinfo->reginfo->mailboxint,
+					status);
+	}
 
 	devinfo->irq_allocated = false;
 }
@@ -1877,13 +1923,16 @@ static int brcmf_pcie_reset(struct device *dev)
 	struct brcmf_fw_request *fwreq;
 	int err;
 
-	brcmf_pcie_intr_disable(devinfo);
+	err = brcmf_pcie_disable_link_states(devinfo->pdev);
+	if (err)
+		return err;
 
+	brcmf_pcie_intr_disable(devinfo);
 	brcmf_pcie_bus_console_read(devinfo, true);
 
 	brcmf_detach(dev);
 
-	brcmf_pcie_release_irq(devinfo);
+	brcmf_pcie_release_irq(devinfo, true);
 	brcmf_pcie_release_scratchbuffers(devinfo);
 	brcmf_pcie_release_ringbuffers(devinfo);
 	brcmf_pcie_reset_device(devinfo);
@@ -2859,6 +2908,8 @@ static void brcmf_pcie_setup(struct device *dev, int ret,
 	if (ret)
 		goto fail;
 
+	brcmf_pcie_enable_link_states(devinfo->pdev);
+
 	brcmf_pcie_bus_console_read(devinfo, false);
 
 	brcmf_pcie_fwcon_timer(devinfo, true);
@@ -3124,6 +3175,10 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	brcmf_dbg(PCIE, "Enter %x:%x\n", pdev->vendor, pdev->device);
 
+	ret = brcmf_pcie_disable_link_states(pdev);
+	if (ret)
+		return ret;
+
 	ret = -ENOMEM;
 	devinfo = kzalloc_obj(*devinfo);
 	if (devinfo == NULL)
@@ -3252,6 +3307,7 @@ brcmf_pcie_remove(struct pci_dev *pdev)
 {
 	struct brcmf_pciedev_info *devinfo;
 	struct brcmf_bus *bus;
+	int err;
 
 	brcmf_dbg(PCIE, "Enter\n");
 
@@ -3260,12 +3316,21 @@ brcmf_pcie_remove(struct pci_dev *pdev)
 		return;
 
 	devinfo = bus->bus_priv.pcie->devinfo;
-	brcmf_pcie_bus_console_read(devinfo, false);
+	err = brcmf_pcie_disable_link_states(pdev);
+	if (err) {
+		pci_err(pdev, "L1 off failed, skipping device accesses\n");
+		/* without a reset, the firmware keeps using the DMA buffers */
+		pci_clear_master(pdev);
+	} else {
+		brcmf_pcie_bus_console_read(devinfo, false);
+	}
 	brcmf_pcie_fwcon_timer(devinfo, false);
 
 	devinfo->state = BRCMFMAC_PCIE_STATE_DOWN;
-	if (devinfo->ci)
+	if (!err && devinfo->ci)
 		brcmf_pcie_intr_disable(devinfo);
+	else if (err)
+		WRITE_ONCE(devinfo->irq_ready, false);
 
 	if (devinfo->irq_allocated)
 		synchronize_irq(pdev->irq);
@@ -3280,10 +3345,11 @@ brcmf_pcie_remove(struct pci_dev *pdev)
 	kfree(bus->msgbuf);
 	kfree(bus);
 
-	brcmf_pcie_release_irq(devinfo);
+	brcmf_pcie_release_irq(devinfo, !err);
 	brcmf_pcie_release_scratchbuffers(devinfo);
 	brcmf_pcie_release_ringbuffers(devinfo);
-	brcmf_pcie_reset_device(devinfo);
+	if (!err)
+		brcmf_pcie_reset_device(devinfo);
 	brcmf_pcie_release_resource(devinfo);
 	release_firmware(devinfo->clm_fw);
 	release_firmware(devinfo->txcap_fw);
@@ -3376,7 +3442,7 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 cleanup:
 	devinfo->state = BRCMFMAC_PCIE_STATE_DOWN;
 	/* the interrupt thread uses the chip */
-	brcmf_pcie_release_irq(devinfo);
+	brcmf_pcie_release_irq(devinfo, true);
 	brcmf_chip_detach(devinfo->ci);
 	devinfo->ci = NULL;
 	pdev = devinfo->pdev;
-- 
2.56.1

