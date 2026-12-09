Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852601;
	b=1lzCqNSsJ1JSfluSnhYmJJw1PNv1WMcsJqjn/bM5tUDs9ujvL7SiWyWPSw/mWV0FIJTh
	 Wz3IJ5NWGTTSWHNG5bWULrSjTQsleTaYg/T2CwxzBNdex3q3eFSEJfuyuaw/8XzpObFN5
	 w4DC7JNqDwSpqBkDUUiwssXj3U488DMRMTR6v2egUFeXaKNvXfkJB65UHxoYJKnPNr0Tf
	 c+Nv9uN1EDUswudqz1hhx91FOqYLyBMgp2Z3RFzLatgXxnqKEuNeIU151f5NZCeIFSrup
	 ixEDRTbiR0KpV7ixddUvR3KPqk/0lIulpPzj0oe6VSDQr7gLcJpDmFnlyWUwu5zb72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852601;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=YG2CAJ0mAGCvisy8TGj2FbQ09Dg7HRP/WkWvrDPDPIY=;
	b=FUY8SZO45NpV6bJb+Jmwj4nGrnXKuSLEpI/UhDwaBlVdwAqe/XCrvn+04dFD8Suo73YU
	 9S5GsX3oAFs70HvWePlB4wo6FtZv+IBsx23uOmM9XOLxIAI7CsqoKOOBcJG+HGGgQphb1
	 mCcvTQuJ1dtpDG9KrDRmyIYDW6QOjvbs68kJ6/4ixlxzrl/MNUAWov+9w85Eby8+v6fqC
	 rI70LQ11lL/ukV9o0pzqBE1eOp/WBSUQsD9Aab/MkKNJ3kVAGhY4ZrRHNEHBoSoIETqpQ
	 jo6m5qb2VP5UtgaUOnQciY6elrbcAJDypaMJA96dwPiGU58dtI5FatAQamE7IgFqCRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vollbio.de;
	spf=pass smtp.mailfrom=vollbio.de;
	dkim=pass header.d=vollbio.de header.i=zalex@vollbio.de header.a=rsa-sha256 header.s=s31663417 header.b=WqOK6ll7;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF00606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 21:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vollbio.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vollbio.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vollbio.de header.i=zalex@vollbio.de header.a=rsa-sha256 header.s=s31663417 header.b=WqOK6ll7
DKIM2-Signature:  i=1; m=1; t=1796852597;
 mf=PHphbGV4QHZvbGxiaW8uZGU+;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=vollbio.de;
 s=s31663417:rsa-sha256:pGt9nu2dhWhNym1/bUFi3I22GzME
   VyoitPTdfoxGLDpzEVw+VSLV/GeTplhFo1WHMKyYLw3UEdXyMRWcAWS+E4hl3HmJzIVNj5FnH1O
   BUpmZdvvoOAmov0y9BERnLBQbOi9hzq4P04nya6HR25rV162tjXwth3IThf0PDIo2RYw5P3ERww
   BuFueLfJru3TAu9OY6b1wklx+OS3QFbAMfbF+gTYrNAhf8YPv0gIOLz8d/za6dQ99uqV2ClbClm
   Es0b+0+YmjWDErMhjs+X+FlY0kV2YxmPyg8w8rvnjJmsNkK1rSM+oNe2uZd4JcQkDZZzjf1Kueo
   kv6CQL0l70eP+w==;
Message-Instance:  m=1;
 h=sha256:
   NP4e3jixMShnVAfO8p+RLyTYIQue1xOQh4Mwb1U3s2g=:
   YG2CAJ0mAGCvisy8TGj2FbQ09Dg7HRP/WkWvrDPDPIY=,
  sha512:
   rWNEVQPYEKaO6E1WmQ6VxFJrsddvLHwM4w9VRDzMu/qDDXIJRI7Kyi8OVj1wuiq96GzFyjq5TpyvDYtAZZvWtQ==:
   S40GiNwj0WlA4HePK20+sRDHiYtn7TsqDxcwo/vy9p3kXPhLI0/AOo7RfJIJFLbiXWMFkuC70F9JIAmDbVhPkA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vollbio.de;
	s=s31663417; t=1796852597; x=1797457397; i=zalex@vollbio.de;
	bh=YG2CAJ0mAGCvisy8TGj2FbQ09Dg7HRP/WkWvrDPDPIY=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=WqOK6ll7I60uXWuKIKD/pHU3CS2OiiwY/C9oU0oIMt0t/4W5UTIlcUbZklPii5yI
	 fjyxjevmlmxYrb5VPho49MNS8voFlUiO85SwfDQEuiywY5r3LDJ/p65D9NK8On+zl
	 O/QdrWM/Bu0Plw0/GYOnDWIvJc5PTk8AmRilcWfvz97Otby8zqtLJ2yRIuv+71Lfb
	 DfMGio8t9Bq3wtvknCc1XhwWeSXV2ophlUNFcVmXwEtePNpHaznm8vkW+hv+gWq2G
	 ZPxZINfy7gxEoxSP0MyIFOqJCMfoZvDJOL6qCFfG93ck/vbpliolq6vv0GI/SMTWS
	 n/GvSCPerm1d4fHR5Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MXXyP-1xwYeI3527-00Mu7V; Wed, 09
 Dec 2026 22:43:17 +0100
From: Alex <zalex@vollbio.de>
To: mayo.roettger@gmx.de
Cc: linux-wireless@vger.kernel.org
Subject: Re: [Regression] brcmfmac: BCM43602 (MacBookPro11,4) fails with DMAR
 "PTE Read access is not set" in 7.0.0-48
In-Reply-To: <bc905c5f-b7e3-470a-b89d-e983619acd1c@gmx.de>
References: <bc905c5f-b7e3-470a-b89d-e983619acd1c@gmx.de>
Date: Wed, 09 Dec 2026 21:42:23 -0000
Message-ID: <179685254360.14720.15079084960438100500@vollbio.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Provags-ID: V03:K1:dD4Jk40HATK3oBwz+4zg6kLWywbp71OlAMC+IqzN6CXW9EDtx4J
 V+0xGrhk5I0Muc1ubxDbdoh+FWaHzsF4s47N/hcEvIi9TsbcUopwZjZTic7BdbCPEN5OVSB
 z9zujfDUe4dxaYuFYs3DK73hl1AnUrEohuoLwNZ+4gPb8WfrFzXXt0BU5NLtMCLzTszvtr3
 zGXeUSAb6OEDMOqHQxyUg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:NkL5LyvoS7s=;9f9hp+a0Px0pUlZVIPMEGhmFh8H
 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

Hi Mayo,

I observed a similar regression on another Intel MacBook Pro:

- Model: MacBookPro14,1 (2017)
- Wi-Fi: Broadcom BCM4350 [14e4:43a3]
- Subsystem: [106b:0170]
- Working kernel: 7.0.0-30-generic
- Affected kernel: 7.0.0-48-generic (7.0.0-48.48)

I observed the same DMAR read faults with reason 0x06.

I inspected the matching Ubuntu source and successfully built
a local brcmfmac module incorporating the existing upstream
correction for bidirectional RX DMA mapping.

The patched module loaded with IOMMU translation enabled
(DMA-FQ). However, Wi-Fi initialization failed during the
early-boot WCC vendor module request, so the DMA correction
is not yet validated on this hardware.

I have published experimental tooling for hardware detection,
backport compilation, initramfs integration, diagnostics
and rollback:

https://github.com/alexander-zerba/zerbai-bcm4350-linux

The revised initramfs integration still requires a hardware
retest. For now, I am using the working fallback kernel.

Thanks for documenting the regression.

Best regards,
Alex
