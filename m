Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125031;
	b=OBPfU2GAKhgY60WqCKuZJeHKinI2i1qDfqOAKufvwqg6yYORNx1iXbNhJ203h5mDy2q3
	 2zOXOUaF6P49nQ0fSrCXb/9xsk/HxZyqIJezxDVqG7jP/k5rxTp0XkjcextVjqFAWs9Bq
	 aTgG60knQClCPpoTgCkj5QDcuCVCCIxaJV92KwT5OG4sSK8XtHX1FKcZ56y+IsjKYn8gt
	 /jVbmx6w2BWwdMtXHc1AYZyYiIJUKWbRmH/ctjlLosHnq/MUz+TcVepEJBmMg9Ved5rnt
	 hILJlt+kFRaeVPXGSLt3BvY9unRx61gqueII/PYEhrLqXFtGLPumH3SmpCmBCXOgDVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125031;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jZnwz/h7cTg0D+LjodVybJ2t8jcQjPWP5+jXeCG66uI=;
	b=kAbcZ1bINI+ksfYShorNKxQyogU8OCIfTJUUU7CNF7PhyH2zZr4puKj0Psr/gWpIdTtq
	 RbWCvVALSUxBpd+haX136ZRaedRkvl45uFxYFdmmiJq/wavDOtfNHQmL9IgFcTeRon0KV
	 wfgf1cgQtwaEsxW7xgRp+fkDjN8ZVUt+M4QhOhrBSmaNiF78FYK+gyONjplLVuc0KQlJF
	 scf3OX/44df9NngKDlSJjqUU0B1NMGX4uE+33zTOI6h6Jm7XtfX6I6AUUKABEqINZtdqp
	 1fGntgVhNc0wfwGRUjvk0WeuUDRJ/0TWUeB3na2n3ukonP0uklEqUrzLvJ8UTE+f3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=v18OrGJk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EAC606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 01:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=v18OrGJk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD1Nk6N21891733, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797125026; bh=jZnwz/h7cTg0D+LjodVybJ2t8jcQjPWP5+jXeCG66uI=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=v18OrGJkRWrbTlj4l2zcZpqWVU0tj63VNZrYB63JkrJnUzQFuGVRq84flwqs6bSYT
	 yQtNhxdce8SCupJV2hbO8t8HPtLpPNbG1vzyRkDFEWvzxyfVpbtb86BHKOVkp0eu5Q
	 XqHzWYYO/xeZGjTnVV/0bDu8BlSJ4Rh3NvMvkorOIH4PRkFqx+4qfjyHX/spjiuMZH
	 FeFZWefpfeCzZi9TVMYmRm6ZwsMSsiR8T+Ye/xlpC/prGoB64igZi6CynqjPKhvin8
	 kA635aO6LQwzKcTiAuoju/uVsn7FrKTZOYQJmtcdALgawYk0jzUDd2RL/a613VQ0qh
	 c+kiDdvkqyoVA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD1Nk6N21891733
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 09:23:46 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 09:23:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 09:23:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 09:23:46 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Saathvikr <bicoll638@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: RTL8851BE 5 GHz Wi-Fi chops during A2DP; coex falls from
 WL_5G/FDD to FREERUN
Thread-Topic: RTL8851BE 5 GHz Wi-Fi chops during A2DP; coex falls from
 WL_5G/FDD to FREERUN
Thread-Index: AQHdifLq2DTLRRLaIkGX6fcmS70vH7daLRFw
Date: Sun, 13 Dec 2026 01:23:46 +0000
Message-ID: <d74daa9214dd4026bdab75fcbe0a0245@realtek.com>
References: <CAKwd_0xXQ3yTBKQosVcvY-XsWLXQnAs7WObR5k6gqbAuaN-6KQ@mail.gmail.com>
In-Reply-To: <CAKwd_0xXQ3yTBKQosVcvY-XsWLXQnAs7WObR5k6gqbAuaN-6KQ@mail.gmail.com>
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

U2FhdGh2aWtyIDxiaWNvbGw2MzhAZ21haWwuY29tPiB3cm90ZToNCj4gSGksDQo+IA0KPiBPbiBh
biBSVEw4ODUxQkUgKHJ0dzg5Xzg4NTFiZSksIFdpLUZpIG9uIDUgR0h6IHJlcGVhdGVkbHkgbG9z
ZXMNCj4gYmVhY29ucyBhbmQgZHJvcHMgd2hlbmV2ZXIgQmx1ZXRvb3RoIEEyRFAgYXVkaW8gaXMg
cGxheWluZy4NCj4gRnJlZXppbmcgdGhlIGNvZXggcG9saWN5IHZpYSBkZWJ1Z2ZzIChidGNfbWFu
dWFsKSB3aGlsZSBpdCBpcyBpbg0KPiB0aGUgV0xfNUcvRkREIHN0YXRlIHN0b3BzIHRoZSBwcm9i
bGVtIGNvbXBsZXRlbHkuDQoNClBsZWFzZSB0cnkgdGhlIHBhdGNoIFsxXS4gDQoNClsxXSBodHRw
czovL2xvcmUua2VybmVsLm9yZy9hbGwvRTY1NjhGNDcwNjI0QzA3RSsxNzk0Mjk0Mjc1NDMuMTE2
NTE0LjE0MzU1NjMwOTU4NjEzMDMzNjE0QGd1d29sZi5jb20vDQoNCg0K
