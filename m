Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175740;
	b=AByqnZPScYS6u8cwPt5cnywAxbG4IXTMAtp+iMdc6g4+dCkNz/F1+SihXEIl5fgY84YQ
	 bKfxM4xGQdlM0UNSNvZQTgG+WDgh96Vart835qAxQ9HOwRw08Y+xhcoQpu0naanvXrXAO
	 iXSp2+awhnJKApp3CnWufXADnwnfCzA+Pw07q8wGOmscJPWpkVS0H9Tb/pwTuUJzi9LlR
	 UVT/YDYptwJvx/xA8HVuNIgMWh/9avQhUNP1US4TgrEArHQT+J5GKQGOPNM8J8A0VMo3z
	 rJixWWt+41krbBxtFkCzspijL9FSzWfEcp2KkJbLo6SJX5pe/7R5tLxjOvJfTBrpH2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175740;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eohnl5xv5sFLHIPXk9C8LQ75y+tD7ZVHnY4t+X1kAEs=;
	b=DXLQuERtlZDAqQpwZdXkWQF4AuYlfRXyfW3EAUnYBm+ke6T/cf2RFxsU1VKImsmffvtf
	 MUGD3YAcCC57pU0/NsXxxearJ8QEg+nIG4PVWdTeqg6FAJdLl4hF2okCB+dfzL/A2o91T
	 yE6cgJNL3atmNYvkTPGZENF5t4Vx1HGDnx+3xtjLM1wPh+Cmz9C3BjonHfBSYHBkBXoMI
	 zvh6R7+/47XA2npCRtZfqEYfZhXjduk5B3rcE0foxhwt1PNCXIs2R0OLeAueXMYhIa/Lv
	 oUibta1ymBhdDBYKXc5JKNxVSjesTDcLLaeU2HEyz6usoFLM3zZkh45qVHL8llUOwrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fDwT5vaf;
	arc=none smtp.remote-ip=91.218.175.178
Received: from out-178.mta0.migadu.com (out-178.mta0.migadu.com [91.218.175.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99607606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 05:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99607606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fDwT5vaf
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PcGq9bqodY4Gql+6ZZzWHhswXbZfRt+2/hsnollHorg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175737; v=1; x=1798780537;
 b=fDwT5vafCKcj+E3rh4WFfOfZ1c/6uMjGnJn2P9r+ZJ5AllgtOqPEvqksbv07C/xKq8v/Kyuf
 Xgn8iuwjgSf/GahqxPoE9dWd0mfz6BzdFiPnfNdDa78a/RCsB4+fOw/a+c11fXDqUcPNkWkFJC+
 wJo72z+to5Fc2rfcN+Qozwis=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b67d2b72c862a951;
	Fri, 25 Dec 2026 05:15:35 +0000
X-Mizu-Trace-ID: b67d2b72c862a951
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
Subject: [PATCH wireless-next 4/6] wifi: brcmfmac: pcie: send the resume message in the up state
Date: Fri, 25 Dec 2026 06:14:26 +0100
Message-ID: <20261225051449.432140-5-luka.gejak@linux.dev>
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

Newer firmware takes the mailbox messages over the control ring, which
only accepts messages while the state of the device is up. On resume,
the driver sends its message before it sets this state. The message
fails, and the driver removes and probes a device that works.

Set the state before sending the message, and set it to down again if
this fails.

Fixes: a83a99d063a0 ("wifi: brcmfmac: Negotiate PCIe mailbox transport with firmware")
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Co-developed-by: Marcus Ramberg <marcus@means.no>
Signed-off-by: Marcus Ramberg <marcus@means.no>
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 06f52711623e..132543a231b0 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -3103,10 +3103,10 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	/* Check if device is still up and running, if so we are ready */
 	if (brcmf_pcie_read_pcie32(devinfo, devinfo->reginfo->intmask) != 0) {
 		brcmf_dbg(PCIE, "Try to wakeup device....\n");
+		devinfo->state = BRCMFMAC_PCIE_STATE_UP;
 		if (brcmf_pcie_send_mb_data(devinfo, BRCMF_H2D_HOST_D0_INFORM))
 			goto cleanup;
 		brcmf_dbg(PCIE, "Hot resume, continue....\n");
-		devinfo->state = BRCMFMAC_PCIE_STATE_UP;
 		brcmf_pcie_select_core(devinfo, BCMA_CORE_PCIE2);
 		brcmf_bus_change_state(bus, BRCMF_BUS_UP);
 		brcmf_pcie_intr_enable(devinfo);
@@ -3116,6 +3116,7 @@ static int brcmf_pcie_pm_leave_D3(struct device *dev)
 	}
 
 cleanup:
+	devinfo->state = BRCMFMAC_PCIE_STATE_DOWN;
 	brcmf_chip_detach(devinfo->ci);
 	devinfo->ci = NULL;
 	pdev = devinfo->pdev;
-- 
2.56.1

