Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362539;
	b=NO8Ra8lGYj61MvqqUR3QDBe1lpprL1yKI78ZHdDndn0WLlMWhIrh+8xaoxbpwm4odfX8
	 P3l4TfIw4KZVPMGLo79RVFl//lVBvsDHdYhXbRo1Fch1IIJC5UoftYMQ3rm4jzDsc0oRJ
	 kT93yeE13jkwrRXIhYYWBYN3/L0veOsjQ+82vENgugQDCTtpAsjx6J/htSMxecO+kwivy
	 8jmrbY/skC3awIjXWNxiFyrhtsk7ch+X4eEW8ejJAsnYbjlEucCzXcaz1XdYsNcfhhUTU
	 mXK7i79QkKVxpBQuIqAx/KnSEQnIp3/CqyiAQBGgkJfoy4pcEUjjtbwtyuQlJCtnfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362539;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:In-Reply-To:References:Message-ID:
	 Date:MIME-Version:Content-Type;
	bh=Ysyd5sIb8eXXg7JkaIR8MTuwIe7/PH3PSiySkI4wvds=;
	b=Y5qjeqWg6IvunxxXPjmRv2WSQa42pfmzaPRFSr8ecykQWsh4e7HjCoGC0D3uHMsJMNuM
	 LD10qHJp9Hl4fijOSDfeiRaEUw5FFhS3TEuZO0gADsxid76djIfUACdZECB37Wd5yM3Cz
	 pgbo6naeD9gD1t48L3zKdbXtO74uBGznegeQjnnKIeUAxLLHSqghmjGIp9Z5EeVB7LOdL
	 mfPdFqSbImN/v24/q3WTvLR6Mt+cuj+yM2hQmdzExrs3fBdX8WxBgVk//8S/y63kZrKzd
	 u+ypjRWxk2yl53yNtarHH5KMAhlA/UXBColSBrpUZVuy98W/crF9iLwcSmNmiPAL1jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rWJOvp81;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6A0606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 05:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rWJOvp81
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B45Za6U22562739, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796362536; bh=Ysyd5sIb8eXXg7JkaIR8MTuwIe7/PH3PSiySkI4wvds=;
	h=From:To:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=rWJOvp81pR8sn8cfcjdLiNAroKXcC1TTkeHt1LkWGWRTwTDFM/harlQ9WMn1/ceLM
	 O3QFwvPM1Lu5H57Nv1JqLxgNNxQshD08GqwPv3zF08ablCBxCxYZqo3AUlWFCxKRkv
	 cmzqHgHvipsy/S3VzGGCmw7A5srj00OdjtFAY2o/BQv86mW5YRo8WvxjooeAlDMrDm
	 oi6Rc5qMipB2zlKYKGMWiy72Y89OQzeRC6bS+Ws9xz3miD6cRBRd2175i7GVsak98H
	 VPoGdZ4oD8/1Gr7lIGcWiT2sBhq/wOea+Z2VP573Rr84LI/nvKXKh66W9OPZtGKKZv
	 8LWOG3sNB7Yew==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B45Za6U22562739
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 13:35:36 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:35:36 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:35:36 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 13:35:36 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ping-Ke Shih <pkshih@realtek.com>, <linux-wireless@vger.kernel.org>
Subject: Re: [PATCH rtw-next] MAINTAINERS: add a generic entry for Realtek WiFi drivers
In-Reply-To: <20261125003324.6951-1-pkshih@realtek.com>
References: <20261125003324.6951-1-pkshih@realtek.com>
Message-ID: <3b2ad53b-76f3-41b8-95a2-449b086ca4d0@RTKEXHMBS05.realtek.com.tw>
Date: Fri, 4 Dec 2026 13:35:36 +0800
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

Ping-Ke Shih <pkshih@realtek.com> wrote:

> Add myself to manage all the Realtek WiFi drivers.
> Since RTL8180 and RTL8187 are not active, keep the status as Orphan.
> 
> Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

38c48d4282cd MAINTAINERS: add a generic entry for Realtek WiFi drivers

---
https://github.com/pkshih/rtw.git

