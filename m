Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878675;
	b=nx5P/TnnbdB7R5urF385PCnPnBO07X0ycz8xnCcWp8A/H702RC8HXJxWREG7ZE1rHpwU
	 vHXFC+2oaF/TxP+vV+PKnQvK040leVhH3uFjGMl5Ym1SHwcGnREooKEmuiMC2qJH92pvJ
	 DMn/QCGbugPnLkRb2Yjk3kfjl3nigol+RSoHkV9d2vxcuFq25DzbyitWIZYg7Cu6I9g35
	 bqKfuRuUn1JFiMcL+BRaV3EpZWnv+7ZGYL+d3+iJLjbqTWzJ+aQaJ+LSsncymcqI70HBh
	 t8tO8pe9R2ayemQvGwv/KJbFKmec7EOR1v6dzTzE64nMO5E5+iUjVlmXPP/2Q2O6wVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Content-Language:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:Feedback-ID:
	 X-Infomaniak-Routing;
	bh=eLO4swFXDSq22j0OLLyFEQOn16c/TDeI2YGPiHGZs28=;
	b=P96TH4htaqbswHf2nt9HHr1O633kyCA66xFqtygi2FJ/3i+ye4/DSGS6EAHvaPIalBBA
	 +crizpXRoGOYLOA3BGMxLLOZh1NSP5q3WSAfxKZ4P9WrmrwNWJBnaAG39pgdjc5nuJ8Al
	 yX7jEv9T/51DvagKkvSQLoX4AfZvkxYJufhERta2+DWRi+c0q9rDYPlgRVg9N4rtMAXDv
	 ra1upUVzz7SqX1H2Hxk4Xn2swZiJgV8Q4DMahKA9TTg5kZFdvLVJozpujU0f2ilePdDVx
	 RPNxLOACaX1fy2Kbyo1qtEp8I60P1tcNt/2cwEgFFcyw3xgBPwWDd+utEd0dcRzraqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ik.me;
	spf=pass smtp.mailfrom=ik.me;
	dkim=pass header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b="mGY08P/6";
	arc=none smtp.remote-ip=83.166.143.170
Received: from smtp-8faa.mail.infomaniak.ch (smtp-8faa.mail.infomaniak.ch [83.166.143.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6676073B59
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 18:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6676073B59
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ik.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ik.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=mGY08P/6
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jtRxq0g67zvsj
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 19:44:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ik.me; s=20200325;
	t=1797878670; bh=eLO4swFXDSq22j0OLLyFEQOn16c/TDeI2YGPiHGZs28=;
	h=Date:To:Cc:From:Subject:From;
	b=mGY08P/6bKKI+Vcv9PQO8cMkRwRLp6Bk3vrhgUFkmYXovtIlORVuAQI6+5C2M/9r9
	 o6iMl+jSrF40XkV72SeBSa48myypsfZPQOoCwyN2wUirmo4lA9NB2QcmqEpi5HsbqF
	 xRYK2O6G0hB2y2p340nngDXtDwDpRK5lgtvB0bL4=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jtRxn6pSjzS21;
	Mon, 21 Dec 2026 19:44:29 +0100 (CET)
Message-ID: <f2d0ad70-8083-40dc-bc9a-a05274dddc42@ik.me>
Date: Mon, 21 Dec 2026 19:44:29 +0100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: mayo.roettger@gmx.de
Content-Language: en-US
Cc: linux-wireless@vger.kernel.org
From: =?UTF-8?Q?J=C3=B6rgen_Ivarsson?= <jorgen@ik.me>
Subject: Re: [Regression] brcmfmac ...
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Feedback-ID: :4f6eccc91625854:ham:44e363fb92c7784
X-Infomaniak-Routing: alpha


I can confirm the same issue on another MacBook Pro.

Hardware and software:

Model: MacBookPro12,1 (MacBook Pro Retina 13-inch, Early 2015)

WiFi: Broadcom BCM43602 (PCI ID 14e4:43ba)

Subsystem: Apple 106b:0133

Linux Mint 27

Kernel: 7.0.0-48-generic

Driver: brcmfmac

Firmware: BCM43602/1, version 7.35.177.61

After upgrading to Linux Mint 27, WiFi stopped working.

The kernel logs showed the same DMAR/IOMMU errors reported in this thread:

DMAR: [DMA Read NO_PASID] Request device [03:00.0]
fault reason 0x06 PTE Read access is not set

This was followed by brcmfmac errors:

brcmf_msgbuf_query_dcmd: Timeout on response
brcmf_run_escan: error (-12)
brcmf_cfg80211_scan: scan error (-12)

Adding iommu=pt to the kernel command line restored WiFi functionality 
immediately.

I can confirm that this workaround works on MacBookPro12,1 with BCM43602.

I hope this additional confirmation is useful for investigating and 
fixing the regression.

I would also be happy to test a proposed kernel or driver fix.

Best regards

Jörgen Ivarsson

