Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886258;
	b=4mMs/00sBntWbxOks33kzAcLeU6t73ujE9SrPqQA4qDH33eXW0Xz7p9MFnC23A2vXJtp
	 FEERtQpf/TkKyJ9ktKO7vz88ursIH3Ff2V20vIYr5RUrmNl9Zr/Un4TmBtyK7xNSvHBbn
	 1tNfT0bbHMzmKT1TfgzpLam3/c44Dk9IfoIgzL1dbYH4SEYkcNLuslDVOVc0LVBRv8xfW
	 zLgpJIuotzJR9Alq9s4IfgUWCtZp6TcV/JUehyHSpxLMAwUIfGdhi7KjJQhR+lezPsYK9
	 /okKKwYLQuJkk+kOj+jIHHrloGvzjPPjm0QzvkHSpt7fByuf6IbMmWVXUVq1Mrbi3ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886258;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hjCx01R2eVFMvsBS+/CoAiwE0wfc9wYfYh6o6lJbO4Y=;
	b=rR5g5KFcLuNzoODUuubb7URLj0zjq4RqKXvW85g8s/hCUA1Bve9np8zhAJwit8A//mkV
	 dM8iehDGig/MJy3zQO4aHwIRjLEBQlEHPHtivi/pMLtY2BpZwsFLf8X7XeRVdMQJoza0D
	 wEDqS7MAyOXEtjOCQQaVtnAA6dCrXkj26fO7tvIuSe4qumwxpUkRLTHOI6YfJW1lW6mtu
	 22jUG/FK59x9t97tT9Zkyv13Aa8U05RgQnN36Y8C/gSekduhkT+vl5Ub0YXtzCG1drZjq
	 0+U8yMZLXs5c5xv1x4H1vjHzMnYNHhs/ccXMuYGehBMe2rNVPyaTwjL9LslaeRDDIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LruFx5X0;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DDF606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 07:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LruFx5X0
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA748wX43454659, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796886248; bh=hjCx01R2eVFMvsBS+/CoAiwE0wfc9wYfYh6o6lJbO4Y=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=LruFx5X0dMDLq56ym9Tn0PO3dPJWNQzrehmSVhLi8uLla0jB/xVnzFtslpKsHbelv
	 YVoB6A4tneh9G70oujlfmcPC7i5TqwjBhwVbBcN2XnuSKhU8/WMx8AIYLJNLFIXJou
	 bFX2+qau1qHsIWimDSXow3+NZBObF4EIlNTimhNwtsNbioq7MQCWJNBijLoJCec9vK
	 iqLJkW6L/0ZDIO4ieLSpJOQz0AIErfjvPTY31w0CbH5Ep3x2s7JjjautDLnc0tx0mM
	 dYbIveNFCQPEw32rqjs7HM0W8AUk8lFFgeIH8vD7aGKeCTCU+7iyQWbKcW3iuI3lCV
	 16NQFNQjn09Xw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA748wX43454659
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 15:04:08 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:04:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:04:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 15:04:08 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Swapnil Shinde <shindeswapnil028@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Kalle
 Valo" <kvalo@kernel.org>, DeanKu <ku920601@realtek.com>
Subject: RE: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP
 coexistence on RTL8723D
Thread-Topic: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP
 coexistence on RTL8723D
Thread-Index: AQHdhoeyCX+6eym4eky8eg5hRaJmNbdV2BGw
Date: Thu, 10 Dec 2026 07:04:07 +0000
Message-ID: <42667082cd4f4d1586b99281dbc23e55@realtek.com>
References: <20261207201514.33435-1-shindeswapnil028@gmail.com>
In-Reply-To: <20261207201514.33435-1-shindeswapnil028@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="big5"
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

U3dhcG5pbCBTaGluZGUgPHNoaW5kZXN3YXBuaWwwMjhAZ21haWwuY29tPiB3cm90ZToNCj4gT24g
c2hhcmVkLWFudGVubmEgUlRMODcyM0QgY29tYm8gYWRhcHRlcnMgKDEwZWM6ZDcyMyAvIDBiZGE6
YjAwOSksDQo+IEJsdWV0b290aCBjb2V4aXN0ZW5jZSBjdXJyZW50bHkgZGVncmFkZXMgV2ktRmkg
dGhyb3VnaHB1dCBpbiBmb3VyIHdheXM6DQo+IA0KPiAxLiBJbiBydHdfY29leF9hY3Rpb25fYnRf
YTJkcCgpLCBzaGFyZWQtYW50ZW5uYSBkZXZpY2VzIHNlbGVjdCBURE1BDQo+ICAgIGNhc2UtMTMv
MTQgKDB4NTEsIDB4MDgsIDB4MDMsIDB4MTAsIDB4NTQvMHg1NSkgd2l0aCA0LXNsb3QgdGltaW5n
IGFuZA0KPiAgICBQVEEgdGFibGUgOS8xMi4gQm90aCBURE1BIGNhc2VzIHJlc3RyaWN0IHRoZSBX
aS1GaSB3aW5kb3cgdG8gMHgwOA0KPiAgICAofjE2JSBpbiA1MCBtcyBmcmFtZSkgYW5kIG9taXQg
UG93ZXItU2F2ZSBOdWxsLWRhdGEgbm90aWZpY2F0aW9uIChiaXQNCj4gICAgMHgyMCksIGNhdXNp
bmcgQVAgdHJhbnNtaXNzaW9ucyBkdXJpbmcgQlQgc2xvdHMgdG8gZmFpbCA4MDIuMTFuIEhUDQo+
ICAgIENSQywgY29sbGFwc2luZyBSWCByYXRlIGNvbnRyb2wgdG8gQ0NLXzFNICgxIE1icHMgLyB+
NDAtNTAwIEtCL3MpLA0KPiAgICBhbmQgdHJpZ2dlcmluZyBmaXJtd2FyZSBUWCByZXBvcnQgdGlt
ZW91dHMuDQoNCkJULWNvZXhpc3RlbmNlIGV4cGVydCAoQ2MnZWQpIHN1Z2dlc3RzIHlvdSBrZWVw
IHRoaXMgcGF0Y2ggbG9jYWxseS4gDQpBYm91dCBURE1BIGluIGRldGFpbDoNCg0KVGhlIDgwMi4x
MW4gZ2VuZXJhdGlvbiBjaGlwcywgVERNQSBtZWNoYW5pc20gaXMgYnVuZGxlIHdpdGggV2lGaSBC
ZWFjb24uDQpJbiBvcmRlciB0byBSWCBCZWFjb24gaW4gYSBoaWdoZXIgY29uZmlkZW5jZSByYXRl
LCB0aGUgV0wtMSBzbG90IHNldA0KdG8gOG1zLiBJdHMgbWFpbiB0YXNrIGlzIFJYIEJlYWNvbi4g
VGhlIFdMLTEgY2Fubm90IGJlIGV4dGVuZCB0b28gbG9uZw0Kb3IgdGhlIEEyRFAgd2lsbCBsYWcs
DQoNClRoZSBzbG90IGN5Y2xlIG1vZGVsIGlzOg0KU3RlcDE6IFdMLTEgKDhtcykNClN0ZXAyOiBC
VChBdXRvIHNsb3QsIEVuZCB3aGlsZSBCVCBlbXB0eSB+PSA1fjQwbXMgaW4gaWRlYWwgYWlyKQ0K
U3RlcDM6IFdMLTIgKDEwMC1XTCg4bXMpLUJUKDV+NDBtcykpDQogDQpGb3IgMTAwbXMgY3ljbGUg
KGJlYWNvbiBwZXJpb2QpLCBjeWNsZVtXTC0xIC0+IEJUIC0+IFdMLTJdDQoNClBpbmctS2UNCg0K
