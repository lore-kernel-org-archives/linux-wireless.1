Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216303;
	b=eFc4MjzoZqJM28HYDW9tm5lYWLccaGZe+/PiIsllqFuO8LXaWlDKIRDrOWte9mW5eEKY
	 94z0qqeJnTLrJi1FFamnitBgZBDwOfVypmgQu7iAMQm1nACYT5olJI1Gjn/59KtTgsFpH
	 cWkLeJmMQ+5c7GWswVPtQ6lnxpbM5fN3Xv2+ldKCyGNuaqk1soidwneoS63u8xf3StR9H
	 OFtcRfkRgoUoZ62QpM6n3wLyJu8a198egcWcsiTHNz5Yw2neAmNL0buHYTu06j/b/DRM6
	 igqULLjlJvE/pg3bASJhhfTDfUT0KdphIiAuyHHKH3jKhOGxKCznPGZSdPCoY1MRXjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216303;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oYLpXHIg4y57/pGEhyvXhGAJCn+ypAzTdnlZjcvF03U=;
	b=NEtp0mg2kdj5G59lKkqDE2iwNzmuDvFuQg6kELJPoRyVBd02anMpd97bqq9hef+0CrMA
	 Sh+Z1RD1oM3HlByIgWqGUkjYpe5xY7IZlOGUUOA3g8c32DCgqKi9hqKHL1Nl29YPABjYF
	 DOXprLjtYkPNz4PZ/2eCp0o9FWqbWq6MTPxxk2IwXNcAvqf0c+gQpM12BYV4CIuugu6V1
	 JpCLlgGyKNiLCOuHh9jsc1P5kqBx1M36N9xAwlDfMTZboTxHxDenP3SBj+IhUEboYZJh8
	 us1xPbs/ABd56y2CDX7P8LrxqRe1Kptr265Fj6uWr1K2fLpu8hYbdi3u/y/M3EWZUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vTC8tQHb;
	arc=none smtp.remote-ip=91.218.175.66
Received: from out-66.mta0.migadu.com (out-66.mta0.migadu.com [91.218.175.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22766606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 16:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22766606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vTC8tQHb
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y60pEG7G1R4TA5w9OYGjlEpo3PED0Y+wXYy7Bwyr7xE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216301; v=1; x=1798821101;
 b=vTC8tQHbplBx+8zJij6V9ReGBu/OOHmTS7nQhMqQXDZ2veM18E7OkePAbVnUUWrI2/6j4Ibj
 OsEX1HHSMx2QAGMixWvkcqP3MWO4aT7BI6WYsgSD34XvLueTNSFe8HcFLUWW6UIKhne1hoWc45I
 +01Nas3RgemJySn/MaFug9EI=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d6d8f57741740e7e;
	Fri, 25 Dec 2026 16:31:41 +0000
X-Mizu-Trace-ID: d6d8f57741740e7e
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 06/15] wifi: brcmfmac: pcie: keep the BCM4390 powered for transmissions
Date: Fri, 25 Dec 2026 17:30:54 +0100
Message-ID: <20261225163108.685822-7-luka.gejak@linux.dev>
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

The firmware of the BCM4390 traps when a core that is needed for a
transmission loses power. This happens when the driver agrees to deep
sleep while there are packets in the rings, and when the firmware turns
off power domains during voltage changes.

Refuse deep sleep on this chip, and request all of its power domains to
stay on. Do this before the interrupts are enabled, and again during
resume because the request can be lost during suspend.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 43 ++++++++++++++++---
 .../broadcom/brcm80211/include/brcm_hw_ids.h  |  1 +
 2 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 4890097f1952..f3001b08676d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -257,6 +257,9 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_SHARED_HOST_CAP2_OFFSET		112
 #define BRCMF_SHARED_HOST_CAP3_OFFSET		116
 
+#define BRCMF_CHIPCREG_POWERCONTROL		0x1e8
+#define BRCMF_POWERCONTROL_REQ_ALL_DOMAINS	GENMASK(14, 8)
+
 #define BRCMF_RING_H2D_RING_COUNT_OFFSET	0
 #define BRCMF_RING_D2H_RING_COUNT_OFFSET	1
 #define BRCMF_RING_H2D_RING_MEM_OFFSET		4
@@ -284,6 +287,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 
 #define BRCMF_H2D_HOST_D3_INFORM		0x00000001
 #define BRCMF_H2D_HOST_DS_ACK			0x00000002
+#define BRCMF_H2D_HOST_DS_NAK			0x00000004
 #define BRCMF_H2D_HOST_D0_INFORM_IN_USE		0x00000008
 #define BRCMF_H2D_HOST_D0_INFORM		0x00000010
 
@@ -540,6 +544,11 @@ brcmf_pcie_use_pcie2_bar0_window(struct brcmf_pciedev_info *devinfo)
 	return core && core->rev >= 64;
 }
 
+static bool brcmf_pcie_is_4390(const struct pci_dev *pdev)
+{
+	return pdev->device == BRCM_PCIE_4390_DEVICE_ID;
+}
+
 static u32
 brcmf_pcie_pcie2_reg_offset(struct brcmf_pciedev_info *devinfo,
 			    u32 reg_offset)
@@ -1004,8 +1013,13 @@ static void brcmf_pcie_handle_mb_data(struct brcmf_pciedev_info *devinfo,
 	brcmf_dbg(PCIE, "D2H_MB_DATA: 0x%04x\n", dtoh_mb_data);
 	if (dtoh_mb_data & BRCMF_D2H_DEV_DS_ENTER_REQ)  {
 		brcmf_dbg(PCIE, "D2H_MB_DATA: DEEP SLEEP REQ\n");
-		brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_DS_ACK);
-		brcmf_dbg(PCIE, "D2H_MB_DATA: sent DEEP SLEEP ACK\n");
+		if (brcmf_pcie_is_4390(devinfo->pdev)) {
+			brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_DS_NAK);
+			brcmf_dbg(PCIE, "D2H_MB_DATA: sent DEEP SLEEP NAK\n");
+		} else {
+			brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_DS_ACK);
+			brcmf_dbg(PCIE, "D2H_MB_DATA: sent DEEP SLEEP ACK\n");
+		}
 	}
 	if (dtoh_mb_data & BRCMF_D2H_DEV_DS_EXIT_NOTE)
 		brcmf_dbg(PCIE, "D2H_MB_DATA: DEEP SLEEP EXIT\n");
@@ -1746,15 +1760,33 @@ static void brcmf_pcie_down(struct device *dev)
 	brcmf_pcie_fwcon_timer(devinfo, false);
 }
 
+/* the BCM4390 firmware turns domains off during voltage changes */
+static void brcmf_pcie_request_power_domains(struct brcmf_pciedev_info *devinfo)
+{
+	u32 val;
+
+	if (!brcmf_pcie_is_4390(devinfo->pdev))
+		return;
+
+	/* request all power domains through the power control bitfield */
+	brcmf_pcie_select_core(devinfo, BCMA_CORE_CHIPCOMMON);
+	val = brcmf_pcie_read_reg32(devinfo, BRCMF_CHIPCREG_POWERCONTROL);
+	brcmf_pcie_write_reg32(devinfo, BRCMF_CHIPCREG_POWERCONTROL,
+			       val | BRCMF_POWERCONTROL_REQ_ALL_DOMAINS);
+	brcmf_pcie_select_core(devinfo, BCMA_CORE_PCIE2);
+}
+
 static int brcmf_pcie_preinit(struct device *dev)
 {
 	struct brcmf_bus *bus_if = dev_get_drvdata(dev);
 	struct brcmf_pciedev *buspub = bus_if->bus_priv.pcie;
+	struct brcmf_pciedev_info *devinfo = buspub->devinfo;
 
 	brcmf_dbg(PCIE, "Enter\n");
 
-	brcmf_pcie_intr_enable(buspub->devinfo);
-	brcmf_pcie_hostready(buspub->devinfo);
+	brcmf_pcie_request_power_domains(devinfo);
+	brcmf_pcie_intr_enable(devinfo);
+	brcmf_pcie_hostready(devinfo);
 
 	return 0;
 }
@@ -2362,7 +2394,7 @@ static int brcmf_pcie_get_resource(struct brcmf_pciedev_info *devinfo)
 
 	pci_set_master(pdev);
 
-	if (pdev->device == BRCM_PCIE_4390_DEVICE_ID) {
+	if (brcmf_pcie_is_4390(pdev)) {
 		err = pci_reset_function_locked(pdev);
 		if (err) {
 			brcmf_err(bus, "function reset failed err=%d\n", err);
@@ -3328,6 +3360,7 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 
 		/* the BAR1 window does not survive the link going down */
 		brcmf_pcie_init_tcm_window(devinfo);
+		brcmf_pcie_request_power_domains(devinfo);
 		devinfo->state = BRCMFMAC_PCIE_STATE_UP;
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
 			goto cleanup;
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index 96c952179b30..9d8e39a25e8d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -58,6 +58,7 @@
 #define BRCM_CC_4378_CHIP_ID		0x4378
 #define BRCM_CC_4387_CHIP_ID		0x4387
 #define BRCM_CC_4388_CHIP_ID		0x4388
+#define BRCM_CC_4390_CHIP_ID		0x4390
 #define CY_CC_4373_CHIP_ID		0x4373
 #define CY_CC_43012_CHIP_ID		43012
 #define CY_CC_43439_CHIP_ID		43439
-- 
2.56.1

