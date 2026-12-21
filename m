Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897420;
	b=tOf11MEdagpRWnGpYf0kClLA2EPHtrQ13UuoXmcUp9PavBFHvYnTIQCySO7v9OIWL7UF
	 g91Td6hKi/8md0XBun6/aJ3UTiui+2NlveOYlkYkPke7poY/9F/opr6eVuiAOagSnGYiN
	 t086UESnBFvhxxoxBm3Buiw0F+H6bV+yzCGYA88GjgxPeovN+q0SCK1Z7Pk7coqSJPG8v
	 e3B749GWNEhEHTNZJHRbcG5tE9jW9LKgUIw59xTsfRelzg1G+jDNBEaIP88CPuwAlzl03
	 nXNQPp0Oe2gb4C/xyuvaaHWMjuXpJoCMsmWg7t6rafcTy+xhJEaELtMQB0rHya3hC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bU8A0xeizFVmchr/emCj4/tlaFoHnySgXO8v/OkWVMM=;
	b=x6zebZmaqYdX8GEim0sAaocCFe4Mq4glLE5pd6pcKfmYgtqcZIb/iTjlZd6PJ20aFNTQ
	 6E8oUHYIyRT8g2U2Z6RiP86QnCITMYwaynsIGfs41hjwBQmOqz9r5m3nJT9lG7wy7PMBv
	 NpcdOuLGwk+fD8OWKMYwNqFdfzsMHewBv/Zwb0hHshIXE2mkCC0uOAy0kydGlcl7GwE/1
	 vVxYtIfsOw70kVXDcaf/hqbBDTYV3s++vKZyGp/gGfJnytDLtfk6BHhecuvh+rFxwW8md
	 mT/ikyJEeyJtnJhQxjzjLZzi1FFZQ4H0tdmELtAvL4CsgrvhEnhSFrkuPEYvofkjMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4S7Irov;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C91C606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 23:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C91C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4S7Irov
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so206199eaf.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 15:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897414; x=1798502214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bU8A0xeizFVmchr/emCj4/tlaFoHnySgXO8v/OkWVMM=;
        b=V4S7IrovFLXqEjJ9fmEDf6A2OjE76KhLKlE9MVbQ/5vqfgICNa88NVzoN29Qocp9zL
         LETEz9h3dqfcisp1aN2OXv0uK8SAnLI8oDfcSlDij7uRIG1gcqsk5AjOoHC+QBXoihM0
         Il5JlDyhloVZfY3gePz1Ew+ZQ6+gNJ1RFSDktQLGvxMF1BMCPI0Rj15L1crOKBupxpqo
         mVQHReObJ7xs8frAJmHi5IKBDuMkEnWV1Fx8sLD1cCZYLhkp+easM82RIzCqzqlgYEQE
         63VeAERVpU5tIGNFzsrcoLNLNzzAzz/bH3EYnCkwqkPC3jZe8m8eZlBoScxGf4+rHpn3
         hTGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897414; x=1798502214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bU8A0xeizFVmchr/emCj4/tlaFoHnySgXO8v/OkWVMM=;
        b=BJd6gfqxWboxJtBCQ0xSg8nK4M95lhd/R9pIoNhueAluIuW1eZyx/YHiftmqx8UK2I
         mKYhLbs/ah4CckV2j91b8M/Ou8iGeUtQERyXR/N8n7npn+SYZ4C4oHZLh5rsPtFE54wX
         0h21sR/LC8V9PL1SO3frl2lRczS2zfI+fH/vsX9hHEZDhJCo7u+RFVSxrCDR0/3p8N1n
         cRC/Au3Lwb/wSBv+yrakBRFTy/JBjHK25dEmQg8HSMGQD++9eg1s/qQyrAXwZinOgya7
         HwsPRou1FK6FFnUNUNYOCx+q/fjF4Uk4qO0xYrakSInub+RfQUKxVU4bISRzPoIG3jeq
         o/cw==
X-Gm-Message-State: AB4q+uFtoj7/x6rYZSEJjJB+Wwl9vQzL/pmOt/LLN3V+wgPuCFEBzYLX
	RoDLDOWrZiYEIArPBJ+EeC91xqDFPHlBnnQb8l+wSZNttEFYHucJQoieMho99t3o
X-Gm-Gg: AZFdTZcOV6lrzfPY5pI6k43vaIz87+l9j0t/959ROKtLkcqz251dPNq86GTtkp/zJB3
	oUvZCT4dpjjf2fDcL9edEHM0umUyCDcKUS0OlDZ+IC/3x6cXQbLH3BCOyIES4g9M8YRFqjinUlQ
	y3wIQ05xlMPQ50jaVbcIP8j6iBFl9/3IT32VZ0vkdZqndLtOoGCBIOHCQz16+M7cW9S6SCuv3Aw
	4yaEA9DA0P38fxvQue4zxfyRohjQYq+gKXYbV7XgW94+u+2xlnSxvO4ty0i431UPXMOPIBXDQGi
	bf//y4x9QQ5JAsH6xgIzd6v5EzE2HhJ4KRmUD6CtCMdntSeqSRQ6oa25HbxARuTxAujsXySlWyJ
	EYyqpmatc/1d/XIC/x86zeWl7RCoWYDok2V+z7u4PDjUFVXVUWi5BXrmwylDok0q7VWjdIRoKqT
	FHdOyvw7r+oPBEupv8PVqkUdGpAKTqDvxlbFeF256yBpZ/TsvPwSX+KdxQVjg84mkJTmCxilIKM
	1a/NrvbrICyMhmzlrkzUJqokcPAY/I/0685SFkyuEHUuFDR6tLSHim11TTHCWSQJ0I8b88GfMAf
	r2XetjICqW0aCanr6Y373KL+dp/YkDqQtUeMDIPoQ6Xn3yXZIVLkRFkbkaYt3hCC4F4Z68/MfLY
	2yDD0xhmo3iYVRMYytv2SYRzJkuJXzadqioCpN4o=
X-Received: by 2002:a05:6820:1893:b0:73a:5d51:51e with SMTP id 006d021491bc7-73ac49a4f1bmr289483eaf.33.1797897413997;
        Mon, 21 Dec 2026 15:56:53 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm6567013eaf.2.2026.12.21.15.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:53 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	Michael Wu <flamingice@sourmilk.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: adm8211: disable the PCI device if requesting regions fails
Date: Mon, 21 Dec 2026 23:56:48 +0000
Message-ID: <20261221235648.1021172-1-bailuyao1997@gmail.com>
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

adm8211_probe() enables the PCI device and then requests its regions.
Every other failure after pci_enable_device() ends at err_disable_pdev,
but a failure of pci_request_regions() returns directly, with the
comment "someone else grabbed it? don't disable it". pci_enable_device()
and pci_disable_device() are reference counted, so disabling here only
drops the count this probe took, and the two checks just before this
one already do that without asking who else uses the device. Returning
without it leaves the enable count raised: when a driver is bound to
the device later and unbound again, the device is not disabled any more
and stays a bus master.

Go to err_disable_pdev like the other error paths.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no ADM8211 card. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c by binding the unmodified driver through
new_id to an emulated PCI device whose BAR 0 and BAR 1 are 4 KiB memory
BARs (QEMU's vmxnet3), with a test module that answers the signature
read at configuration offset 0x80 and holds BAR 1 with
request_mem_region(), so that pci_request_regions() fails with -EBUSY.
Without this patch the enable count of the device is 1 after the failed
probe; after the region is released and the driver is bound and unbound,
it is still 1 and the bus master bit is still set. With this patch the
count is 0 after the failed probe and after the unbind, and the bus
master bit is clear. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cc0b88cf5ecf ("[PATCH] Add adm8211 802.11b wireless driver")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/admtek/adm8211.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/admtek/adm8211.c b/drivers/net/wireless/admtek/adm8211.c
index e94a6b180314..cbcfaa23c522 100644
--- a/drivers/net/wireless/admtek/adm8211.c
+++ b/drivers/net/wireless/admtek/adm8211.c
@@ -1818,7 +1818,7 @@ static int adm8211_probe(struct pci_dev *pdev,
 	if (err) {
 		printk(KERN_ERR "%s (adm8211): Cannot obtain PCI resources\n",
 		       pci_name(pdev));
-		return err; /* someone else grabbed it? don't disable it */
+		goto err_disable_pdev;
 	}
 
 	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

