Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175704;
	b=Z5i6Vy7tkISX02mPc2R05PE+FAp2FkHzgcs70tk/otCligCoFPJpqx4CZYy198/QMA/M
	 8LDFysHUoFDb14i09j72MKQ5VkJjebkjccriD5ear6NFLppPD1ae65Ftv5elN8Z+XMnlA
	 /diQC24R6xt3xP7kvYeHedi2ZlpQb5vB0jSRpZqE3bM6Ui4pigYKeiI6VHeYv2htJS5eO
	 OU71MZxHs4vy4seeVSkvmh03SVIG7/kctEk3k0X7G0gQD2Z2z4wJvTXc4EBR4dAJPIz55
	 hjFhBvCBNldXX7y7riReKrq+AaxY+mZE+mJsYE4z/e+f8Sjtf7CBHqhpvU4pIXRmbZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175704;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OaBOzx4wdmS3ujSG6JHBodBObCEngwRaPlF8rwoLGv0=;
	b=CbXC0d/xurYu+/U1FHnn5b4DgMp33qaWzEJSYV85Pjw7LCeivS6JVZk5ZVcNgfGxu9MI
	 IvkaDqnZbxmlMkX7vgdurr2/BRv+8piIbuP1tb3eP+N7UjRekH2uTpAIRA2lpvHH/tMPW
	 Nsb6K92XBDH+98g5Dle1+P7pwb8uSnfLIH84qcngOTzs59dkZEk0Ryq+5rZZrLbDbq4ri
	 oWA4aeaEk7y1wI6MUuodeQjWwfYi8JEmHcXfdPH1GG55f8EdCLdrSeBDMX+waOO1AhW4t
	 zQLBkdTFMCfXWiT2ShjQTNn906Akjv0wvUxD0R9SkVA/pOp0cfTZwSFQzLr1SqNpjuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QtArBF3Y;
	arc=none smtp.remote-ip=91.218.175.168
Received: from out-168.mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367D5606A320
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 05:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QtArBF3Y
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fCClKx0g7nAM4L6kuoasju52s+Iw3e+MJoCjtQjShBE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175700; v=1; x=1798780500;
 b=QtArBF3YrHfUm0GFKLmK5gg7QJd8+a2xYw0AwI4dURY1Yo2asPBI7ZERuKqMerS0S7R7J3CH
 4ZRCo2eMwMFCbBdm64+KGYRkw4lQTkIdW7N7DvcijZK1kEzUPE2HD/3w9fv7p3VRqJ7216HY21t
 p76TB3mAboGSB3B1w1okip6g=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f3481fdc12b62dc4;
	Fri, 25 Dec 2026 05:14:59 +0000
X-Mizu-Trace-ID: f3481fdc12b62dc4
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	trijalsaha2012@gmail.com,
	marcus@means.no,
	luka.gejak@linux.dev,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>,
	Jason Huang <jason.huang2@infineon.com>,
	Carella Chen <carella.chen@infineon.com>,
	Darren Li <hsin-hung.li@cypress.com>,
	Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
	Daniel Berlin <dberlin@dberlin.org>
Subject: [PATCH wireless-next 0/6] wifi: brcmfmac: fix the recovery after a reset and resume
Date: Fri, 25 Dec 2026 06:14:22 +0100
Message-ID: <20261225051449.432140-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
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

These patches fix crashes and hangs in brcmfmac when the firmware is
reset, when the setup of a PCIe device fails, and when a PCIe device
does not come back after resume. Patches 1 to 3 are for the reset and
the setup, and patches 4 to 6 are for the resume.

The bugs were found while adding support for the BCM4390, which follows
in a separate series, and the patches were tested with that chip in a
Pixel 9 Pro XL.

Trijal Saha (6):
  wifi: brcmfmac: clear the pointers of the wiphy when it is cleaned up
  wifi: brcmfmac: do not wait for the reset work from itself
  wifi: brcmfmac: pcie: do not reset the device after a failed setup
  wifi: brcmfmac: pcie: send the resume message in the up state
  wifi: brcmfmac: pcie: fix the pointers after a failed resume
  wifi: brcmfmac: pcie: handle a device that is gone after resume

 .../broadcom/brcm80211/brcmfmac/cfg80211.c       |  5 +++++
 .../wireless/broadcom/brcm80211/brcmfmac/core.c  | 12 ++++++++++--
 .../wireless/broadcom/brcm80211/brcmfmac/pcie.c  | 16 ++++++++++++++--
 3 files changed, 29 insertions(+), 4 deletions(-)

-- 
2.56.1

