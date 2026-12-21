Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824419;
	b=mOyXaD8qVof8tyIYUOAcGCMIxxlYB0vJ1UyZDJHunMQySCTlnbuA7/EvsENi1wGNJuTa
	 KZX+RbYXajTmTmhbV/4pbAfGoEzoFlnLOocmMhjEx898UTY5ok6Dgj2SXBsCgqq668ihS
	 W1KMC8n84Cr+Jlvuo/uecISeRy/FDDrE67lBB+cnMPZcIuOoXj6dShXiBPYftA8NJ7NVz
	 8Jfb3maf2iGfwMu0b7KOmHF+bz44usyCuMKztCV7xakKZ8hziknWN2I+J3B8JMdGHpGR7
	 V3rwXiKJ8Ks73E32K9HmJaosNI1se/5h1eVcIbrpU4YaY5FUzJvEE1kWgYV14ZkSvMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824419;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jTMGx4RYhIIr69iIj7dom3vUzifxU9haTaYy7qeQfSU=;
	b=BQpKHqE6PLsrOZnJvuwsi3mXbP6DRu53mOrpaYzdWwcUsCMkS9XGLf1Wu4PnczhtXolS
	 c0+hXLJAnUj9IzYICh5EAAqqCiy6mLGNW0F/82/Rw6TORPywy65Acj2gHcJWnwLwTiL/W
	 XMmUftozO4siEJuv0iQTUycu90gDd3nChYpGbHBjTMAFasGZrCCfNnkLw0n1A8FRZ63Cu
	 D+3F1djIj+uJ28ppubAAfk23q3zJuSWX2Lcf0G47fBez/YUX9yxoYrx+gwE5KcXMKuOOS
	 p47QJFNP1HE5jeySHt7ZOgujbszwSv7YJ1ux58EyAreCIRVhMKQp59hOhonnavvaLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=o4bWRvTM;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDC2606A686
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDC2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=o4bWRvTM
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL3eDa05319290, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797824413; bh=jTMGx4RYhIIr69iIj7dom3vUzifxU9haTaYy7qeQfSU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=o4bWRvTMVh+QVaPqsH6uV07qXxGZhWR5CtAsGeLqz0mts/szAxbB/jstgw/tQueAr
	 m4RKAqIdwdRT2fbW5U+fW/dIhk/nuHBnun0flHwaso4TeOEDjYaXZA62ITRsohH3bj
	 DBD6FK8TSZEzaPydMrW6H2Jv9Ol8HfhNZQlrA9bJZ2ii4U/WBt8PVvWD3DD5dJtFnM
	 U7yJZrkUv7Jb+wYwkqmu7DmWQGVGjGKxYEw10PiqNANDt9DFlzQtLQq50CyiXDpbTh
	 lDMG/XJJOqUrMzFiK79hrSqpTioBwYzTPGPLLGxiLpjTFWxPyaG7EYV/4xLEKrrg5t
	 Q0xwUD+BobcVg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL3eDa05319290
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 11:40:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 11:40:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 11:40:13 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Syh-Xiong <1850029304@qq.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw88: Fix TOCTOU in rtw_bf_assoc()
Thread-Topic: [PATCH] wifi: rtw88: Fix TOCTOU in rtw_bf_assoc()
Thread-Index: AQHdkPRqepJxlWVjKk2sKlgvHyWUn7dmz4EggAAIUGA=
Date: Mon, 21 Dec 2026 03:40:13 +0000
Message-ID: <2022a50922704b728f50f7a8d97515f1@realtek.com>
References: <tencent_967E9CCF15B7E41229399F713157A305E007@qq.com>
 <5005e7defe544a06b14c5c5614e6cf3b@realtek.com>
In-Reply-To: <5005e7defe544a06b14c5c5614e6cf3b@realtek.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Ping-Ke Shih <pkshih@realtek.com> wrote:
>=20
> The changes of code look good to me.

Sorry.=20

nit:

+       u32 vht_cap_info;

Just `vht_cap`.


