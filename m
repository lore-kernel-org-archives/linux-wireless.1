Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798917183;
	b=M/Cma+TPQa/VXIx2+01N7K8aX4gH7xJEml59wHVI9xwKuttNPhlfxqyGcAfvnqGV2cvb
	 STN2i+a6zyY8Q5ZV1kefU7PJ8QHfF/gPZMxWfBj+SQr2fJbMbOAmnrW0i01kEhldoazRC
	 L3eyCvXUtyX7kwxTrao8/xT/eTO8frDxk+JAbIplQevykplfoHWBuziKF4XKEgxIYMgXB
	 UkkmNxP1+eIEB1xgGOmNbr1m2bqslOTNyqyL0VN7thjYsbXunrsZThYykXZfRRuq3Ehch
	 tLhfwiJUrs+pOYMffFfe/uMTAQdw6XRFUhaNmNYIJ7DthEp0q/qQqexolVvPAG5oKcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798917183;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EiDZK1DxBxanSTHqLob/ci1tk8BSB8yjvb4r0/VFon0=;
	b=0JLOMvdnq1KGeE46iJ6fOhMjXqOla/eur5Ed7u8JMDIF6jv/CMSkoYWDiIRKgJ1n3hGW
	 MElg/m5D1pLMyZ7WrwLOJSMR0exorErbYpz3ZeNEirwPp/9WFdo/BzPJL0eCLG4roSrIc
	 vhDjlfJ2HX2uPl8vuqb+CBb1Yz8eX8Xa68wgJ+dGHyiEaQe4GA8shyIDmm0ZMvE0bVi3O
	 I/TWZineGh3GxDJOC1XHA4OmHoFj+kfpaBvtwEJ4+HfjPwfq8asRSPoGnvRroA32r/9EF
	 9tB4ZqQWuF11FtWBf3jcBLLOZXgmCkpPS0hQtyYXupen9AooHphz+ky8Cohoq2m87jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKDCqWWJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA10606A69D;
	Sat,  2 Jan 2027 19:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKDCqWWJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798917183;
	b=veANMgBOPpTr8hW+ILLevApCyufr1Zby7nOphYZ12pK+3zmQjNsGgKWYVDHnt6nNauQS
	 lqqbMEgQQrq6MCaJ3AgfokNpf16G+OUdpsWks/Ua33h6OY4GhGqo8jbEe/XZwhIopTsjP
	 4VREG+TB6nYEU8XR27/j0SMmuqIzrx3QYtg+6j49OjVsCJl9NF++7LtBVK7oAnIOwGU7v
	 eeufogOLMqTjZU0d2TOQXIK9w0+nEAIjqgiUI4T1qnxvQNAVwkWYtvVzMpo1TRoMKEVNj
	 /RspvflEDWXPbeepnv6WKPjS+NhJ8v67ApbZQHkGGrwMQBao2gpt1nkapJa0CIqjLhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798917183;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EiDZK1DxBxanSTHqLob/ci1tk8BSB8yjvb4r0/VFon0=;
	b=uQbMwQrlbpIij8rhXgNOdGAtv+NTXOvchclXXXyGl7DoeJR0XY1QtvbIK+UCRjtNKfJf
	 4StC8qWbysdeF4b0bKQEyCOTfgrYHRMfAUMvdqW4iJY/O3o21ySnQbtrrzJGtq6B2hWFu
	 cboB6hTyQ14SSIFNz7PxnDghSDIszXnmBGS2MXGc36ZjlNu1t5u/X5z1toAZfFL6psqnC
	 DFwzTWxKZxzMEyBvEMZCuc8YAQXQ8yov2N+A8U7nMWmE15sYku1BBcGD6PhMvTzIWVA5q
	 bTno0BHcFsl9ZWBXxN+0br08earCGNyn7d4uEKA+aDeXRv1xSQgRwSVpZJGiJu+UKXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E10D21F000CA;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798917182;
	bh=EiDZK1DxBxanSTHqLob/ci1tk8BSB8yjvb4r0/VFon0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LKDCqWWJbaS2Y2UBzZqMlvGmnJ4/Ma3hKLeqy9exJyrcBoZWSnaKMSQ+Lieh+YkAm
	 GWB7/A+pSGd+Y+HxBPriXeko4Pg64Ufj0ALGReu8pFNlHOlq4dngcMUkxQTlKFptsO
	 tlfokjDWdkFiBhfFCajoCwGBdr6ErqOxhXEZCBvA0hqqE9i7bQEIEDM5ioKAH6b0SY
	 q9vQtKjYrLaZNTNcPJSLEidzfwwvcK/EmTFzzPGeOCHgn4vge81F/rh885WHRCbjMI
	 g1c+pTDr7IPnLw88lth152R6rF3jobsAR3kRv3dmzWG7xVpOe03ztkLVhU1ecPn/FN
	 FCs/sJlEvS3XQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70DB7596D5;
	Sat,  2 Jan 2027 19:13:01 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:13:00 -0500
Subject: [PATCH wireless-next 3/4] wifi: brcmfmac: Avoid freeing ERR_PTR
 settings on deferred probe
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-brcmfmac-error-paths-v1-3-6456e86017d3@gmail.com>
References: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
In-Reply-To: <20270102-brcmfmac-error-paths-v1-0-6456e86017d3@gmail.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
 brcm80211-dev-list.pdl@broadcom.com, Matt Cabrices <mattcabrices@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798917179; l=3737;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=/ZSvvk1KQvMxDveyqwzL6FbRUX4me1fnk74VZ6syFmE=;
 b=HvIiCego7RuZJnIaSL0aaSTKN+5Wz2IhBEyfvyhPc3bop69Vs8wSESvBCFH25RwaZQvrefNDq
 +5gVXaKi2DBDZBoz1MXD8whNUiDS7pxr49nyQ/wfNnLxAE1MYJt/izc
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

brcmf_get_module_param() returns NULL if it cannot allocate memory, or
ERR_PTR(-EPROBE_DEFER) if a resource such as the LPO clock or the MAC
address is not ready yet.

The PCIe, USB and SDIO probe functions store the result in ->settings
and go to their cleanup path on error. The cleanup frees ->settings if
it is not NULL, so on a deferred probe an error pointer is passed to
kfree(). The SDIO code also turns a NULL result into error code 0.

Handle both results in the same way in all three: return -ENOMEM for
NULL, and clear ->settings before the cleanup.

Found by code review with AI tools. Tested with KUnit under QEMU, with a
simulated chip: on a deferred probe all three buses crash in kfree()
without this change and return -EPROBE_DEFER with it. Also tested on a
BCM4390 (PCIe), with the out-of-tree support for that chip: with one
injected deferral, the probe fails cleanly and the next one succeeds.

Fixes: 0ff0843310b7 ("wifi: brcmfmac: Add optional lpo clock enable support")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 8 +++-----
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c | 3 ++-
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/usb.c  | 8 +++-----
 3 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index e0ff122e1..e2df3eff9 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -2490,13 +2490,11 @@ brcmf_pcie_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 						   BRCMF_BUSTYPE_PCIE,
 						   devinfo->ci->chip,
 						   devinfo->ci->chiprev);
-	if (!devinfo->settings) {
-		ret = -ENOMEM;
+	if (IS_ERR_OR_NULL(devinfo->settings)) {
+		ret = PTR_ERR_OR_ZERO(devinfo->settings) ?: -ENOMEM;
+		devinfo->settings = NULL;
 		goto fail;
 	}
-	ret = PTR_ERR_OR_ZERO(devinfo->settings);
-	if (ret < 0)
-		goto fail;
 
 	bus = kzalloc_obj(*bus);
 	if (!bus) {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index d30468cac..71b22e628 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -4020,7 +4020,8 @@ brcmf_sdio_probe_attach(struct brcmf_sdio *bus)
 						   bus->ci->chiprev);
 	if (IS_ERR_OR_NULL(sdiodev->settings)) {
 		brcmf_err("Failed to get device parameters\n");
-		ret = PTR_ERR_OR_ZERO(sdiodev->settings);
+		ret = PTR_ERR_OR_ZERO(sdiodev->settings) ?: -ENOMEM;
+		sdiodev->settings = NULL;
 		goto fail;
 	}
 	/* platform specific configuration:
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/usb.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/usb.c
index b41949a9b..17d9ccd81 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/usb.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/usb.c
@@ -1277,13 +1277,11 @@ static int brcmf_usb_probe_cb(struct brcmf_usbdev_info *devinfo,
 	devinfo->settings = brcmf_get_module_param(bus->dev, BRCMF_BUSTYPE_USB,
 						   bus_pub->devid,
 						   bus_pub->chiprev);
-	if (!devinfo->settings) {
-		ret = -ENOMEM;
+	if (IS_ERR_OR_NULL(devinfo->settings)) {
+		ret = PTR_ERR_OR_ZERO(devinfo->settings) ?: -ENOMEM;
+		devinfo->settings = NULL;
 		goto fail;
 	}
-	ret = PTR_ERR_OR_ZERO(devinfo->settings);
-	if (ret < 0)
-		goto fail;
 
 	if (!brcmf_usb_dlneeded(devinfo)) {
 		ret = brcmf_alloc(devinfo->dev, devinfo->settings);

-- 
2.98.0


