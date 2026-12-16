Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.91.60.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379811;
	b=HfPSP+w6Gu7tOHqCORyP0iXdlnydUtuhudTff47QN3Qd6Mmuqf6DuwrtT7UKYb3VJ4TG
	 oWONmZVGt1aOFtERLPDqjVDFRh3YVV4a0LKuri8iZzLM/eAh+vRNdMLduG3PdCFEkyAqw
	 JDa9P9ojEpHuoAGdzH58jgGggJDB0SZb9Ndh4SJYRGtHWfoXypQJFPmXo9Y5bk/UxIb51
	 1dgXCdvBuPxIE8vsE02KCcOVhf5F6wfScbY1zezDkEyxRHS4g45qtPnrhPen7EJdLOGVn
	 yM8prE3Ku6dHSfgjDsEJmCP1JTgyGavnvCmh3V+3+3yHmkRY31uc8rabMlGPkUdPFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Content-Language:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=UeuXblD7FIULJfJjdV1vZnU2XDIAa5e+gdrou0no6W4=;
	b=LrO20GFt9B1tHw1CSDgFIK9wFQ10yLjJo8L6ESeDeQ3RUjGg5Q72A2Pq80yEpo5uedzV
	 4v5GtDquUf8iacokLYXmNNeGv+W8o+VZePbCBCMYjbL/9reYs+fS/KiTDO9CDp0Rt1T0R
	 7BzUuYO5f5naFzVdERiNTMyhVAqaiN3UoMcieGqQHjZVTqF55aSs5LWeudwI409XoGRqq
	 i3SnLmwhvtREeT+ANSULzID1ssXcBQYLCWtOKgS+EUeXrwiragy5f2IiWLJ3ZubMePzwm
	 9HGEu0O+ZcgrGOt92II9BTl/l0ZAnh5gsRioLXL7KqW0NO3HoMht4jUTRFkEqD41zKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toppas.net;
	spf=pass smtp.mailfrom=toppas.net;
	dkim=pass header.d=toppas.net header.i=@toppas.net header.a=rsa-sha256 header.s=7jcp5q9njhi1 header.b=iWZi7LTh;
	arc=none smtp.remote-ip=217.91.60.52
Received: from srv47.vanadin.net (srv47.vanadin.net [217.91.60.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25025606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 00:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25025606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=toppas.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toppas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toppas.net header.i=@toppas.net header.a=rsa-sha256 header.s=7jcp5q9njhi1 header.b=iWZi7LTh
Received: from pps.filterd (srv47.vanadin.net [127.0.0.1])
	by srv47.vanadin.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG0A90s3866261;
	Wed, 16 Dec 2026 01:10:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=toppas.net; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=7jcp5q9njhi1; bh=UeuXblD7FIULJfJjdV1
	vZnU2XDIAa5e+gdrou0no6W4=; b=iWZi7LThUkm3YZ5sQOxV8D110MG0TBYTKnc
	mh6GiQJeDi6pih2d1dtlekqsHmbyCwLdt563/WvvO5kHVZeRg8UGO/EffxQfVssk
	CvbhyEWEjck8UCrl4R1L2AESG1pUATwkDoyS1yYa68WGlMMnl37GxtB7eRr3E3eJ
	UmEE6SzwG4GLCRbz7oU2h3978uDU0zqkPObva86ZjYL0MUYMv4GJQvhdkwOfcEzh
	X/Lf0yg17Apvv4q1XQ2FICKV7J7/7y/tnbLZxN+cM12AWyT95FbcMagtgf9LIgXI
	+qHX2ajbdx5gh0zDKtFYcAOzq/7FuaBawpotijDSVrBVti6mfQg==
Received: from mc.toppas.net ([10.8.1.2])
	by srv47.vanadin.net (PPS) with ESMTPS id 4jhjexr0f0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:10:09 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 63BF41E19CA
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 01:10:08 +0100 (CET)
Message-ID: <ef7b9e09-9730-423f-8c44-80fb2e976d4b@toppas.net>
Date: Wed, 16 Dec 2026 01:10:08 +0100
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
Content-Language: en-US
To: linux-wireless@vger.kernel.org
From: zweimal@toppas.net
Subject: [ath9k] AR9300/Osprey 2.2: when is RX buffer reuse safe after an RX
 DMA stop timeout?
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

We're working on an OpenWrt port for the FRITZ!Box 3272 with a discrete AR9300/Osprey 2.2 on a Lantiq AR10 PCIe host. We have a question about the hardware guarantee behind commit 466b0f020850 ("ath9k: fix data bus error on ar9300 and ar9580").

During a baseband watchdog reset (0x04000609), RX DMA stop timed out after 10 ms. The final AR_CR poll returned 0x24 with LP RXE still set. In that same reset we then observed HALT_ACK, completion of the MAC reset, and a successful PCI configuration read from the WLAN endpoint. Our instrumented driver made no RX buffer publication attempt during the stop window. We kept all 512 RX buffers mapped until power-off.

On this silicon, after ordinary RX stop has timed out, at what point may the driver safely reuse those buffers? Specifically, does the confirmed halt/reset sequence rule out any later DMA write from the old RX queues, and is a same-function PCI configuration read sufficient to drain writes already issued for both packet data and RX status?

A pointer to an erratum, HAL comment, or the intended recovery sequence would be appreciated.

Thanks!
Simon
