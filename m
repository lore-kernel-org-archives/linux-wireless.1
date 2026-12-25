Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216301;
	b=QnN9hfw+s5ixzpAeelaONm2YPYIakjegWksKxaof4To+1Bz22sse4eQhcj0IzPx9IFRw
	 zUn2KL8Bl3A18Ry9I7fPz9g72mxOJxvmwWingSdZD3Cr2QfR1u+jc8dk74dkX4N6H63lL
	 EiGslKGBYJmz03Hxjv+G2dTyjE8+lWaJvPe7+6S25YgI1ph8youR4QiMQA/L8P+nya6ow
	 qTWe4pCXKXkpm1L5wAdKnDPwhifxFSxszuYw9D5GmYZcQ5tITuO9UWI6efOQyPV5HzpmO
	 Pc0hXISmxLsCq9uoLaHDfysVmvWOV4OmTEhSnnnBQw8sBtuB+njhR1iPMgG/cZqKBLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216301;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfU6OQwYZr1I8f+0qYJmnGI1JKY4RJeLfW6GbRWavos=;
	b=nE8mXBMNh8PXYUlClKaHlv8Cr4tIOg2ZmwM9RHk9MTXTJ8PHCYquVPSA/U7SR11/Ponl
	 2hMpHmCL0lDr9igDAczGBAlSa/wpVWxpbt2MOlqiBT16/Vfboz7fLcUsEHQGqdxvlQqRD
	 QHppfE655d4eZXby4XpNnadD5/fzrDPe/k052J4if7bPDf9aXwPZEOsIPYmwl9G/teYxu
	 g+piK7fOFeTHrMc0fCJk/bTE3WaQMnQ2ZKzI56E2/WhqM/uYQbuf0EP/WP7QGn3m+w9S/
	 QqzPL4AdwpPpGebMRxLQ/e7FUm/IeSXADlk40wpzxQEzkE4+MHN5A3fqLfWGTJpk+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OlQMwL4P;
	arc=none smtp.remote-ip=91.218.175.65
Received: from out-65.mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965C7606A326
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 16:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965C7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OlQMwL4P
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gWJpsdVwywmCBPgvMhyVoVZiUXbxNTGvZ3e3BUqqAIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798216298; v=1; x=1798821098;
 b=OlQMwL4Pvo2Op9+TU0ypbjyMl1lS1fZ0g7La9HzPuoachRhxL/okvN9FTjK9iWRTUmwvvxfi
 DvF4WS189x8zLgBC7ZRZGqVtk/O9sWI1C8IHFWQkBe/kd+KXH2qywUGGz0M1MUMfRobCN5C11Rd
 4/ZwuXQmNeAjfEMFocisLxCY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca33e1785e5f5570;
	Fri, 25 Dec 2026 16:31:38 +0000
X-Mizu-Trace-ID: ca33e1785e5f5570
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>
Subject: [PATCH wireless-next 05/15] wifi: brcmfmac: pcie: reset the function of the BCM4390
Date: Fri, 25 Dec 2026 17:30:53 +0100
Message-ID: <20261225163108.685822-6-luka.gejak@linux.dev>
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

The BCM4390 keeps the indices of its rings and the state of its
interrupts when the driver is loaded again or the host reboots. New
firmware then fails to start, and only a power cycle helps.

Do a function level reset before the first register access, and fail the
probe if this is not possible. The PCI core holds the device lock during
the probe, so use the variant for this case.

Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c   | 8 ++++++++
 .../net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index e0a1adcf3649..4890097f1952 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2362,6 +2362,14 @@ static int brcmf_pcie_get_resource(struct brcmf_pciedev_info *devinfo)
 
 	pci_set_master(pdev);
 
+	if (pdev->device == BRCM_PCIE_4390_DEVICE_ID) {
+		err = pci_reset_function_locked(pdev);
+		if (err) {
+			brcmf_err(bus, "function reset failed err=%d\n", err);
+			return err;
+		}
+	}
+
 	/* Bar-0 mapped address */
 	bar0_addr = pci_resource_start(pdev, 0);
 	/* Bar-1 mapped address */
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index f749337a0694..96c952179b30 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -101,6 +101,7 @@
 #define BRCM_PCIE_4378_DEVICE_ID	0x4425
 #define BRCM_PCIE_4387_DEVICE_ID	0x4433
 #define BRCM_PCIE_4388_DEVICE_ID	0x4434
+#define BRCM_PCIE_4390_DEVICE_ID	0x4438
 #define CY_PCIE_54591_DEVICE_ID		0x4417
 
 /* brcmsmac IDs */
-- 
2.56.1

