Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113785;
	b=sEFK4enTNvC1WnbHB5jdjU7ln588SWmfOPo1iFCP81EBYoPQDe/5QlOApDVG5X9j162V
	 n9gZMEYpTUMFTPLanRbbpXqiCndHq8X0FE2A8fIyXfEaK78v8kkNIujmBIOCNGwkOM7Yb
	 XwTnnCGg4G5lOdYERNCQ8vEipMNs2RJAfBvxSbeCHzBeM0rJbIHi6Pyc7lMgmn2c7xkFl
	 uThgfb0ZBPPZzLMsqseBF91QGzVMr6uXqMkU6iWWro6hAk0w2U8+rML06Oz/z1yNAXqdj
	 Arg7EdbmYOrA897/eMM7v1wm9g8MdY1vFKAeUw24SFxT/VRMFaOR9xR6e2VsVIvtHQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113785;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=nwydwFt5c5kUSt+KEHqheCkxRvuyp19MNPz6oo12c1k=;
	b=xF5jG0N04Lch8WQ1ZzONctEeGR2DbkYDFgzytYi5rKmI0ajHpW4Ai/FvDM0ENHyMuPA4
	 mADSfv4EJbH8FfEC5a/Tc5MGtri2x4BWp2lodkgNX654NLdbYrF3MGMnb9W1zit2c1aRW
	 K+BjA9HnsL+T0qLsPD7gCQ8tiM6djaaNNmwEB8C6M+Eg22qlXzAlcGNqL7diuzQA2x1Cq
	 Xl0krTZPWyrkH4f8w+AR9YP5SH+rap0M2LwqBvbeJWl489AFKVWRlSz2X04Loabqq+RnH
	 vOIcDC1mjpPio+2C1T2fhydFu7UJhatMbag0MDky5TBvP3Zfd+dmqgqDqUUWltBNL6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HPw1rbCY;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BC4606A327
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BC4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HPw1rbCY
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B18TfqV64095206, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796113781; bh=nwydwFt5c5kUSt+KEHqheCkxRvuyp19MNPz6oo12c1k=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=HPw1rbCYiqlEmTZji6NH7vOd3jGC6VzdtvRvKox/v/3yyGUXRSEzPqmwCiFcqfKL9
	 aKRQEhyT+p5Lfa79IA1C9z1pd6xRPfd3rNZPuQAJtwX4L3Ot0LRhj725kQDOxsu81O
	 giKplhqbdWRHKR+mBu2fqqcTMZhnvI+j4Ax9aO5HzdIgJJ32P6VcSAHMFlSsLbCCs4
	 zriqoGyXeAXlSRYzgu4wDAVOb3fbDGdN/udAocOl5Xri2Yt2JGI/4sfiXKaXr34bXk
	 NTbrnFlypbUB6it76FxXRjy44gudW/FAOC67rQsbLwZNBGcEzSj12j4+d8gZ+Z+KeM
	 p2WDwyOJ0g5vw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B18TfqV64095206
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 16:29:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:29:41 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:29:40 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 16:29:40 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>, Bitterblue Smith
	<rtl8821cerfe2@gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw88: usb: reject oversized RX packets
In-Reply-To: <20261128055454.4121906-1-maoyixie.tju@gmail.com>
References: <20261128055454.4121906-1-maoyixie.tju@gmail.com>
Message-ID: <56192939-fe05-4988-bb4d-c53db9f14fa0@RTKEXHMBS06.realtek.com.tw>
Date: Tue, 1 Dec 2026 16:29:40 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Maoyi Xie <maoyixie.tju@gmail.com> wrote:

> rtw_usb_rx_handler() checks pkt_len + pkt_offset of each aggregated RX
> packet only against max_skb_len. If a corrupted descriptor claims more
> than the bytes left in the URB, skb_put_data() reads up to about 11 KB
> past the received data.
> 
> Stop the walk when a packet does not fit in the rest of the URB.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under AddressSanitizer. Not tested on
> hardware.
> 
> Fixes: e9048e2935f7 ("wifi: rtw88: usb: Copy instead of cloning the RX skb")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

6b94f519cbc9 wifi: rtw88: usb: reject oversized RX packets

---
https://github.com/pkshih/rtw.git

