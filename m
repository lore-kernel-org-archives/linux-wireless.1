Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854320;
	b=Dv+C6O4qnJinASWPfmOUYUXQjKQ5VYieb5C2Ek8iTquR3mlcyHVvu0h4amhSnhrySlOh
	 ZJwVhSChUyPsdjdFE3hksx5V7HRZRWML7tKsuJpyI6x4B7IyVGTSDMn6gkCkBwSAO/xMC
	 ZD4tokDLtEG1oLDKBmb4kugF2q32PQrWg3Nv/zIeVC90CUdH/Lklca2HVVq8uNj8+kMO3
	 Er7YzDKRVyQkTArKxUX2GkI3ZF44qqIK7iPbrmUegvRtSs0/Svx9m5HyXvYdp5SrjTCwR
	 zILhTzrn1QqDhml7BMyMjW/f3adWxdPgpbApybl/yv7O+Pa7FYdkriI2rhjaRfuoHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854320;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFsL/4TbVuBsSkbKAiICFdirMEFDySP5V4VfsZfkLUM=;
	b=IUjpd0N451XPQBcNQ3qKdJD1YK3LqIhZhyiNFUHdTuI/WjommmNNSrhshSWIRoRhn+97
	 I+/Pr74a9REOkWWxPA6om8W/vl4O7y8WVYIs1INsvIbrYMCKwAiMVpag3QrZvjRHHmoVy
	 neOsVkmmERDk6fk6hRcjoNqpXD3anzXFBnpzZy0kNRmFdFCzkbZp4+aZXt4hub8pbx/s/
	 IEFb8JHcJ6pp+hr/sJj6IBSetBM8XUROvCBjQNFNstxGH1eP8ZTttzYKO0eu0Yow4sGOb
	 UiFaqkK4yCp7irO70bm8O9fZ14Jy7UMtdWH5hlNAd0nL06226UFIqoAMy3Y/z4Y6W7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=rWAjxIu7;
	arc=none smtp.remote-ip=37.230.174.44
Received: from forward504a.mail.yandex.net (forward504a.mail.yandex.net [37.230.174.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF512606A333
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF512606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=rWAjxIu7
Received: from mail-nwsmtp-smtp-production-main-26 (unknown)
	by forward504a.mail.yandex.net (postfix) with ESMTPS id DCA9EC001B;
	Mon, 21 Dec 2026 14:58:31 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-26 with ESMTPSA id IwcgQXle9Sw0-7z9OmwSZ;
	Mon, 21 Dec 2026 14:58:30 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797854311; bh=yFsL/4TbVuBsSkbKAiICFdirMEFDySP5V4VfsZfkLUM=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=rWAjxIu7+JpFTk/nsKGRwcKPv4bw4B9VM+xwz4dPp10KopDKp2bgNhrEPMuJFcatX
	 Tna4yqYNf427a2BSlPbBDp0zgHTmQ7wltaNiykFKYqVWWAebvKzT7c1RRDdC2jAXbN
	 213mp44z9RHsjPBwjACXBwrnF1k2zwkQcMhLZoF0=
Authentication-Results: mail-nwsmtp-smtp-production-main-26; dkim=pass header.i=@yandex.ru
From: Sergey Armodin <dolph-in@yandex.ru>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>,
	John Linville <linville@tuxdriver.com>,
	Hector Martin <marcan@marcan.st>
Subject: [PATCH wireless-next v2 1/2] wifi: brcmfmac: pcie: clear the driver data when probe fails
Date: Mon, 21 Dec 2026 18:58:17 +0700
Message-ID: <20261221115818.238678-2-dolph-in@yandex.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221115818.238678-1-dolph-in@yandex.ru>
References: <20261221115818.238678-1-dolph-in@yandex.ru>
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

brcmf_pcie_probe() sets the driver data to the bus it allocates, and
frees the bus again when a later step fails, without clearing the driver
data. When the driver core calls probe, it clears the driver data itself
after a failure. brcmf_pcie_pm_leave_D3() calls probe directly, though,
to start the device again after a resume that lost the firmware. If that
probe fails after the driver data is set, the device keeps a pointer to
the freed bus, and the next suspend or unbind uses it.

Clear the driver data before freeing the bus. Also skip the suspend and
resume callbacks when there is no driver data, which is the case after
any failed probe there.

Fixes: 9e37f045d5e7 ("brcmfmac: Adding PCIe bus layer support.")
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Signed-off-by: Sergey Armodin <dolph-in@yandex.ru>
---
v2: add Acked-by, no other change.

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 00ecb9c..4fd8605 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2982,6 +2982,7 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 fail_brcmf:
 	brcmf_free(&devinfo->pdev->dev);
 fail_bus:
+	dev_set_drvdata(&pdev->dev, NULL);
 	kfree(bus->msgbuf);
 	kfree(bus);
 fail:
@@ -3059,6 +3060,9 @@ static int brcmf_pcie_pm_enter_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
+	/* Not running: probing it again failed. */
+	if (!bus)
+		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
 
 	brcmf_pcie_fwcon_timer(devinfo, false);
@@ -3095,6 +3099,9 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	brcmf_dbg(PCIE, "Enter\n");
 
 	bus = dev_get_drvdata(dev);
+	/* Not running: probing it again failed. */
+	if (!bus)
+		return 0;
 	devinfo = bus->bus_priv.pcie->devinfo;
 	brcmf_dbg(PCIE, "Enter, dev=%p, bus=%p\n", dev, bus);
 
-- 
2.56.1

