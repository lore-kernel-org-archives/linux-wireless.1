Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779503;
	b=StJIIvn5owkzHryPFl7p/lF+kXvi8gu4PPUGzCddY6822E+N3Y5V+BlhDgpCd80SLqTh
	 J7HnjvbyEwxwmtYHb7Zk3xn/M8m7W8gftXWt+q4w2ZDFhbsSAltjk0xQn4U9DeNxe2D5J
	 vPes8IBLeFs6lEA6uGDE25+T0LsTUkd2v5P8I6K9J/xUNFpCczMuw8GGj8ayPLmFllOjf
	 QshbOVWFi0ZqYVDtGL+1a2WgFJm5dd8EJhKLVBRxCb6JZzaIG1uw91xnC5t+9TefqM0SN
	 wb0autSvozjX+Auf7+7rmcUZEuI7OeIiOGp+IeVFOdPJ8MT0tnhyZxvtuZdzgTqZJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779503;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jj/5fnt4OCQFfAzmcFwmlmulg05f1uoX1sf9ZzF4ZEI=;
	b=cw8v1AgWS1u1VVvJyurfNtCVDjGSl9tiIUx/Fo7xYYuMOl3hsWKb06fIl0aKu4JfCp2e
	 MPqk7y9s8HeKbYwo56EfZnpNdv2aW3xWpOUjGchSaSmqLFb4ruUhmGqsv2gcZEo/dGdss
	 uwpWCnfOIR96vWZPMqpwb2UsCJV+eILzrKmWI8rS58WfgPdvR+PUEeMLIGR/HYIgIMi52
	 OAFKEbKFxgmod5y7MgpSYTS/mysZ5mgd9Xy5FGU88r4uv7YUnfiom1kJ2Cai7GHTDjwxE
	 OvFK+Z9BCTo4kps5b2Ru8ka3lHx474nkEyL89okt9rGsd74Dgsyi2iQKSFyPEW7Qk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V7dvWrUN;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E389606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 01:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E389606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V7dvWrUN
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B91OvdmE2364838, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796779498; bh=jj/5fnt4OCQFfAzmcFwmlmulg05f1uoX1sf9ZzF4ZEI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=V7dvWrUNVhYawyrjBp8+XuG+cVpTASyev0XVhOadW0sYk8dGI4a0sdF5D6Su1jVaL
	 1ZTW/nZVF/fUklyF8fPDHQ2f3Bu5mwniRR6MrkvitGMePYxd8snyb+M3Tg11eU2kz0
	 fg+kxQc51Mf7P2UwlTtp03zccxwBRbvsdeovrwwDoDjXWQhbLAMMqfMS9W2QizQckH
	 pqmIfWxMB4fHLjnLaB8tc0pFMqDaIY2ktugA71v8uCQKhe+LnpaQc1GopPsFSa70J+
	 Tj53L6OzyAHgPbL2BAa2WFGWy9vE4dZ/YyPSDq/4q50HlUp+jI7cbrGFbj1Pct9hj+
	 MFNGLVfVcgxOg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B91OvdmE2364838
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 09:24:58 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 09:24:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 09:24:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 09:24:58 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Topic: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Index: AQHdhiHBoiwpeEautUiz/Oq22+l5OLdRTPvwgAElz4CAAXAwAA==
Date: Wed, 9 Dec 2026 01:24:58 +0000
Message-ID: <08415111b28f42f9a17306b70f348a0a@realtek.com>
References: <CAD2ExEhy9u1w=igS3=YrJw=xof0C8tcx9AVR9HRNQJbS+0a3TA@mail.gmail.com>
 <2e7f4f3bbec148fa8e9f0e29c772cadd@realtek.com>
 <CAD2ExEgUJeqmy3qr-W3+tNhQAzOu3d-cXqGuyehjxhDkWHVTMw@mail.gmail.com>
In-Reply-To: <CAD2ExEgUJeqmy3qr-W3+tNhQAzOu3d-cXqGuyehjxhDkWHVTMw@mail.gmail.com>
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

DQrkvZXmnKzljY4gPGEyMzIxMTE3Njc4QGdtYWlsLmNvbT4gd3JvdGU6DQo+IERvZXMgdGhpcyBp
bXBsZW1lbnRhdGlvbiBtYXRjaCB3aGF0IHlvdSBoYWQgaW4gbWluZD8gSW4gcGFydGljdWxhciwN
Cj4gd291bGQgeW91IGtlZXAgdGhlIGV4cGxpY2l0IEFSQ0hfRE1BX01JTkFMSUdOIGNvbnN0cmFp
bnQgaW4gYWRkaXRpb24gdG8NCj4gX19fX2NhY2hlbGluZV9hbGlnbmVkLCBvciBwcmVmZXIgYSBk
aWZmZXJlbnQgYWxpZ25tZW50IGRlY2xhcmF0aW9uPw0KDQpJIHByZWZlciBvbmx5IGtlZXBpbmcg
QVJDSF9ETUFfTUlOQUxJR04uDQoNClBpbmctS2UNCg0K
