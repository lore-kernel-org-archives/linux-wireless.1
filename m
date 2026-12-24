Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139656;
	b=fdBLChj67T//oRjPHoopWKqXxROQsbjOTozdvZcS3I9TeTHIjQ3Hc6p3zWq9EAFw5OaB
	 4haB8x27E8MdQz224IYWwsvc+KJwBMwFKMNFsIQJd3SRdlfhR70M70UaCNf3549OqDsEq
	 6jPfTrD9XpT/H+gX/wfIESAohZrbR8X5/RpER2IBZJ1pOxpT1wXfTEV1n5QspGyeoGuPp
	 Pwcco3SqJxZe8A9IepbmiAAN6FDApqKYgujTzY1YDEA+aAIB8wrXkUjFg2jiKhdSkPKlY
	 77Unn4A4zRfqBBYwAAZoxXs5pTrYliz95GtY/i6B/L5gN65WdA6KAj8EQox6vvqgNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
	b=d1DveTg8MJltHFDXEPA9AgtN5G5OuxRIJ/HNfb5dDVau6lxv3qO/wlJpwk/zCwc3/Leg
	 lNVQFwxtAYKdie4bbeBeNX4zh3RgWg7nEF6xbQMh+5SRMlb8AAgZHVPKpt8ST+IeOus6d
	 nt3h8pwdQvI/4wkFnygmBcASAY94pw7WA0cfb9s0/FdXnlfIi24GtkwoDUxodKKnBiQTK
	 WngB0VpJ8phdVX3t7g3XmEN8eVAi/OIeTJP/gYueAIzP2K7jNYUysl6YXlwEk3X5rsDgf
	 VerEKihYxRkXcSJ0qw51D5A1UtEKFanoq3zNar52SOr47L3qF5UEANAsDT97fMAQUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igjLArpE;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD332606A326
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 19:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD332606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igjLArpE
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so19479655e9.2
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 11:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139654; x=1798744454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=igjLArpE/UkM32KbhNdzXawelFdAD8kvvfUJxmVBHCms/97DO8Pr2ha4r9R3ti0xYc
         Rpq9YowcNnxJOrgfFpVF7sHXHANmvpoiAuxv4IRGTuFFzvsoSW5W42xykZXu4Vg7jRMv
         JpiqrRPmj3Xu+s/jLQabUVkVuZZWqIGBqqzB2EKLnBUkyMPyFQl7kW9Yea3iSAV4oWh2
         w7FGsiNRrogF3P+JiyoTYEX89z57jamG9PUfsLTC4cOZTY1a4+Oi75fI68DqFBSCmqYu
         qSt9C0jWKxsN8H0BbQSp1H7KgAD04N+Rv7NMRDeTeof+QNAm1o9D9fkKKrhGojrOY+ww
         rd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139654; x=1798744454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfH4uMTb6h79k+VrrNz4HbUKFaLKEgNQQHK4OE6bJkk=;
        b=A9xaaVDtgYC/pcLF4Ublji0e3gFDQKVJ20UOAQUmHcSIjwoIDhBL8hLpeHSdVlV4Qc
         oJWi/0giqN6MJszikvyIdMZzbfLhPPOO7+R1N4QeVvv4yy1+AuEldVOYDAiBVjOHXP/w
         3c9mBbiXll2oC61+W282pM24XpOn2mXfWu9Kxm+jEw+18Kr4toDM4diKiEjG0CsgDF96
         pfAnWD2QkfhCSvKzFjeBtUcOcwdG5TEWPtyTLOLx79cecEH1BhZz8Kp7vXREgotILWDb
         AyF+Ho3SK4Qqsb8JrHGvICalZDAzLzhKqJ37jSmynmCZOB/Iri2m0kvuadc1gq4hRvus
         qvOQ==
X-Forwarded-Encrypted: i=1; AL+hErE12XLqlCdE8q8Gw0nNhzveFpQUVju3iiezxj/45E2IA8a3cuN5dCjFlq3VNrak+zSA66fWrt8IWxvwll1dwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbmYhi9e9zfQt+bho6EsAN7P2jHVahjayimHYsD/cDm3edP6qt
	IE/Z5TZ/SoqDhb691kfAWz5vm+Cp89Ufvu1gBOeyPq5Fv3cEZYBgEMw=
X-Gm-Gg: AZFdTZcs+9PjaaZ30jQymNiwadbMX0q5b72+T8mkm5WBbhtY3FwcdteG66UauJD4yl/
	RaCED+yR2W/j2/eWzJjErNGktg7OpQCYB1WRh4QF66G3264ukf5pFT1H6E0hsyKHjry7vscZKpI
	WuuJ6MfsRRFfuacHWmNGO3/FQRaC29xN3BvH25zRsi8sAlJKcM/0j3Usb8y3rsnKsseopS1SrpH
	Ib/wXSwwLBj9OWb41VcnvrzOQfyp65E3GzdJTlVExMHRIKIh+P2et4j8qcCidLxmjvC/8VxsLyB
	o7Ok4xaXHDUbdNEpOPOzJaN4qFRHHVlfF6b5O7WJdzf/5HhYyST4NMeAoNsgZNILb/V9RlY98D5
	AtBP964e3PJa5P4ptFensITfbpCFgpbGXt2xKlO2DREshB7qXMKJEe+n7aMspnI0YP93eXwb1NR
	OWS5ZMC25ZeD8hbqPHrBqNYxg+pxUjWE+HVm/ul+MmyIOBV+MBElVOBQq+FsUSgD1PoiTYUghFh
	ElA2vDqpip2lMeLXXCvmTJWEVFMIipmbjCYv3kSmkfgPtllteuwm9RESzZ0gQyItq5gltvIlCz5
	FY1+QZrhpTMOcZdG7LK8cs9nGVmXUNv02GhLrHh9dDUnmVq9rxbS85sgZ75K50wjDYPfsNMfE5k
	ib/p1qLO6KpkzEgu2+eDqkT8aR56dGr4SihOlkmL1vKky2boL2FgQFkNn8tod6lR1gyemw8F9YI
	HKcoXvqnxxvH4wTuMVcnPWJv0AeMvV621A
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr181250155e9.6.1798139654029;
        Thu, 24 Dec 2026 11:14:14 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:121c:56e5:bcac:230a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm237877955e9.0.2026.12.24.11.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:14:13 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	Andre Eikmeyer <dev@deq.rocks>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: brcmfmac: pcie: Select the PCIe core before the mask read at resume
Date: Thu, 24 Dec 2026 20:14:11 +0100
Message-ID: <20261224191411.2522142-1-dnlbtz@gmail.com>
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

brcmf_pcie_pm_leave_D3() reads the interrupt mask of the PCIe core to
decide whether the firmware still runs, and takes the hot resume path
if the mask is not 0. The read goes through the BAR0 window, which the
function does not set; the hot resume path selects the PCIe core only
after the read. After a hibernation on a MacBookPro14,3 (BCM43602) the
window points at 0x18001000, the D11 core, when .restore runs; a read
through it returns all ones, and the driver sends the D0 inform
mailbox message to a chip that has lost its firmware. The restore did
not complete. In the one run that left a log, the NMI watchdog
reported a hard lockup of a CPU waiting for the PCI config lock; the
machine booted afresh and the image was lost.

Select the PCIe core before the read. The mask then reads 0, and the
existing remove and probe loads the firmware again. Treating all ones
as not running is not enough: with .restore always taking the remove
and probe path, without the selection, the image was lost in 3 of 3
hibernations as well. For PCIe cores of revision 64 and later the
read uses a fixed offset in BAR0 and does not depend on the window.

Tested on a MacBookPro14,3 with brcmfmac from master (a79543c10b20)
built against 7.4.0: the image restored in 2 of 2 hibernations, and
Wi-Fi reconnected 4 and 5 s later; without the change the image was
lost (1 of 1). The same line on 7.3.9 and 7.4.0: 2 of 2 and 3 of 3
restored, against 2 of 2 lost without it on that machine and 3 of 3
on a second MacBookPro14,3 (7.4.0). 10 of 10 S3 and 10 of 10 s2idle
cycles on 7.4.0, with a PCI quirk that cuts the chip's power in D3
(sent to linux-pci), reloaded the firmware as before. A hot resume,
with the firmware still running over the sleep, was not tested.

Fixes: 4eb3af7c1df3 ("brcmfmac: Add wowl support for PCIE devices.")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
Andre Eikmeyer's series "wifi: brcmfmac: pcie: S3 suspend and resume
on the T2 Mac chips" (2026-11-07) changes the same function. Its patch
3 takes the remove and probe path when pm_resume_via_firmware(), which
acpi_hibernation_leave() also sets before .restore, so a restore would
go there with the window unset: the case above that lost the image.
With both applied, the selection has to come before that check.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..85e1466 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3098,7 +3098,11 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	devinfo = bus->bus_priv.pcie->devinfo;
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
-	/* Check if device is still up and running, if so we are ready */
+	/* Check if device is still up and running, if so we are ready.
+	 * The BAR0 window is not known here: after a hibernation it can
+	 * point at another core, where the mask reads all ones.
+	 */
+	brcmf_pcie_select_core(devinfo, BCMA_CORE_PCIE2);
 	if (brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask) != 0) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
-- 
2.43.0

