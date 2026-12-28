Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441331;
	b=3d6Sx066LoqMUeD+c1j8I8kZDX3rjHXT2ky/4DBZ4Wxr4FfMJqYiPfgSbwoeKYrxsHZs
	 pcdvDqAzCBstvKI0tbNyaVO6u2l0BvLa4y6Ync6C0RclMpCfUoc57v1uHw289bFt7VYcP
	 Ca9LlTfWtK1QNtgMr3k5dOKzIwhAG2cs0jpoWy9RrrsZzGDkuRsaSIMDEfvSeegP/ZScM
	 d/UR9MfUqUEvpWTxzWggefriCYs2rz/oDWZkooNCi5G7pEz27eMqBtYknEXxxCH0kYRNE
	 QD3/3FhXtgRMnbCIvTk6XaQv++Z/8Xn0Ra9PrxCFPvMjLCYLK9AFjVycGn6kra6y8zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441331;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hmjw2x885zxDI8pUh2xzWXeWAgOf8l2wv6bktYCe0Ng=;
	b=esxVvYSLDTdjtMq7e93x5YTjDfbMP42s4NzjlxCfuky+O12GhvnkRLIEcq9rw/beb3OK
	 uP+nnpML170kOG6SA3W+6pAV6ZiD6kTYYRa4QyTu2Bi98K5QTH32Hz5XahL9Dq92fNP1I
	 IazIAypcYISe6t/qc8PXALyyoKiqF6f7sYWhjYa53dJBib8B53uUy7YN3toQz3CpQUGD9
	 Kz6NsQ9qOMszpIwyW/ITjpzeEpnQv7EwGH2gSkRXB0gjDTUfKPg4foZNzHswsr7qB/EDB
	 sPE5hDplYS3Z1m7eSG1siSgSMabza5iKoh2ibOm5tSGMddkdDc9JHZdBpVXyjouE9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nj9tK3Q4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C1A606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 07:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nj9tK3Q4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS71ulF62235794, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798441316; bh=hmjw2x885zxDI8pUh2xzWXeWAgOf8l2wv6bktYCe0Ng=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=nj9tK3Q47dbOPzlTGLQiNhl1YNDgKEnyiI/jrw6rwkgw3eK9cdjrDyTHDcpe7hhUJ
	 lVaPvnMem7VlJocyvKqHMdF6RglDsfyxz4zxI91ZES56TpsXrbi8HJvyZ7/zYCYQNQ
	 JD7VzOhOpcpnhkbwhcV86MecyU7VFfqUEi8o94BWsvjZblWpjHzT/G8Yq2GSfs9KBp
	 kUSu/r/WX02uddTMkDvIGzyJPK2VVqSa2Qa5aeHVRoE0P9BPd9ehFYIjxjnfNjqr9f
	 CDV4Gy3pWCKWBOYIH1iyKc1XPYmzok8r0g0VgiseAxl61mDc+HZVV6tFvsf4WCn59F
	 xoM/E+vDbNp8w==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS71ulF62235794
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:01:56 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:01:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 15:01:57 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "sanjusabu@proton.me" <sanjusabu@proton.me>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtlwifi: btcoex: remove redundant branch in
 btc8723b2ant_ps_tdma
Thread-Topic: [PATCH] wifi: rtlwifi: btcoex: remove redundant branch in
 btc8723b2ant_ps_tdma
Thread-Index: AQHdld1J2GzN5NQgdEmMo7e4CzsX97dyBezA
Date: Mon, 28 Dec 2026 07:01:57 +0000
Message-ID: <1e9fb1052c354d32a573a3bc73a4cd1a@realtek.com>
References: <20261227-rtlwifi-cleanup-v1-1-91e31b875ef8@proton.me>
In-Reply-To: <20261227-rtlwifi-cleanup-v1-1-91e31b875ef8@proton.me>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

U2FuanUgU2FidSB2aWEgQjQgUmVsYXkgPGRldm51bGwrc2FuanVzYWJ1LnByb3Rvbi5tZUBrZXJu
ZWwub3JnPiB3cm90ZToNCj4gRnJvbTogU2FuanUgU2FidSA8c2FuanVzYWJ1QHByb3Rvbi5tZT4N
Cj4gDQo+IEJvdGggdGhlICJhMmRwX2JpdF9wb29sID49IDM1IiBicmFuY2ggYW5kIHRoZSBmaW5h
bCBlbHNlIGJyYW5jaA0KPiBzZXQgd2lmaV9kdXJhdGlvbl9hZGp1c3QgdG8gLTEwLiBSZW1vdmUg
dGhlIHJlZHVuZGFudCBjb25kaXRpb24uDQoNClRoZSBsb2dpYyBpcyB0aGVyZSBmb3IgbG9uZyB0
aW1lLCBzbyBJIHRoaW5rIHdlIHdpbGwgbm90IGZpbmUgdHVuZQ0KdGhlIHZhbHVlIGZvciBjYXNl
ICdhMmRwX2JpdF9wb29sID49IDM1Jy4gVGhlcmVmb3JlLCBqdXN0IHJlbW92ZSBpdC4NCg0KPiAN
Cj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2UuIE5vdCB0ZXN0ZWQgb24gaGFyZHdhcmUuDQo+IA0KPiBT
aWduZWQtb2ZmLWJ5OiBTYW5qdSBTYWJ1IDxzYW5qdXNhYnVAcHJvdG9uLm1lPg0KDQpBY2tlZC1i
eTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNCg0K
