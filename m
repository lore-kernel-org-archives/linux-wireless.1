Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707692;
	b=miG/u3KHj2AcNlmxZhao3EZBQTP0cJx0Ciraalz+8Mn0GpdXDO+8R5wJ5hT2tPUIV8/e
	 Q1wyNO7v6x28ruqwInkPOUQ7p8Ex74j3xqYcY6weDinSNz8w2lp6bTDnqhprhs06FHvVA
	 WDCuVvOck6VkzkWLBrJXsjrXsmI3QfIuOA6dR4r+gHiQKYfAOTYqxFxjVNYQUNkZxjoSq
	 3klji3KCr1qG9VZRtI3lpbIJ8Vpi3L4EjNUfcoTU4h+m7tvyrDIwg0w1FdBoG3St8hXOz
	 3DmVQ6li2HjqhIpZODGHxi2il7Rq4F/u0A3jXKFnsAb00G0erVb55fTzGbUmQm1SjOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707692;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=qKwOzCS/yITQ6e1+X8kBfqLidTwQpzJFIsXWffOGTP8=;
	b=TZC0OPMU7LNaplqAw2pLiVCiNC40YWeid1WSfrKfXyRzryrP/uFH+rz4Sl/kHZJ8ALBu
	 L+0C3u/iJdt5mJ43b3sS9R1dSFIEFFhXaBoScECFVrsnG9NydHvu9DmIG8VtZ2bavNGjr
	 vSW7hp8beaO9gI1WQGpHoi7PyFwxZrKRlF+GYOFAqiKXlKOoeIy9OKPttCJuwBQaCkuXB
	 NJ6qbTQRKFTVwKUwGdubewH0Pzo1trw7gv9w/cG6103a352kNi1zTXnvnMk7andfyPNq8
	 EDrwP73DFbhTF4WsDh881qcqS0eUCJ3hoTqE75mUQ/zxu9sX+53y5ND421RVV7P8rMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lqqB4DMk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458EA606A68A
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 09:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458EA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lqqB4DMk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV91H3E0686825, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798707677; bh=qKwOzCS/yITQ6e1+X8kBfqLidTwQpzJFIsXWffOGTP8=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=lqqB4DMkWXhAvwNmepjR2r7M4v2Pokmo+Y+jU9PIb+PWPPCVYYH38xq/8qhxC+7aB
	 vqtQkpTHsTJnLR1ZP+xxm9VhJQENwOqgX/8PrAa65uROEImrSi4ShqtGB0yecISdE4
	 N7oCf/hj+lG8kdHWeFLYoxfnUCZGTGPPIYblnJ8iaD73GcD9SEqfGJDhuN95JfBrk1
	 hEqYlerEmzn2R9u/DRa5R60YXS8D4LWfSWLcE00Humm/rpEs+QyYRcMCtcy3VDAKbG
	 QongcYdov/HzRM1kjUBeTCt9jjmNycfRRUOUyHU2+3VLCbLeUziFsBYzfOvTyF0pEq
	 +o1TW71o1DfEA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV91H3E0686825
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 17:01:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 17:01:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 17:01:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 17:01:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH v4] wifi: rtw89: release PNO packet offloads on setup
 failure
Thread-Topic: [PATCH v4] wifi: rtw89: release PNO packet offloads on setup
 failure
Thread-Index: AQHdmPssepenkXMYc06mcsDIl+Jccrd22LUg
Date: Thu, 31 Dec 2026 09:01:17 +0000
Message-ID: <edf4752cf8ab4bd3b18d88306a751c79@realtek.com>
References: <20261231.rtw89-pno.v4.85b1892bb23c8864@jaeyeong.cc>
In-Reply-To: <20261231.rtw89-pno.v4.85b1892bb23c8864@jaeyeong.cc>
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

SmFleWVvbmcgTGVlIDxsZWVAamFleWVvbmcuY2M+IHdyb3RlOg0KPiBQTk8gc2V0dXAgY2FuIGFs
bG9jYXRlIHdpbGRjYXJkIGFuZCBwZXItbWF0Y2ggcGFja2V0LW9mZmxvYWQgSURzIGJlZm9yZQ0K
PiBhIGxhdGVyIGFsbG9jYXRpb24gb3IgY2hhbm5lbC1saXN0IGNvbW1hbmQgZmFpbHMuIFRoZSB3
aWxkY2FyZC1oZWxwZXIsDQo+IHByb2JlLXJlcXVlc3QgYWxsb2NhdGlvbiBhbmQgY2hhbm5lbC1s
aXN0IGZhaWx1cmUgcGF0aHMgcmV0dXJuIHdpdGhvdXQNCj4gcmVsZWFzaW5nIHRoZSBJRHMgYWxy
ZWFkeSBhbGxvY2F0ZWQuIFBlci1tYXRjaCBsaXN0IGVudHJpZXMgY2FuIHJlbWFpbg0KPiBhbGxv
Y2F0ZWQgdG9vLCBhbmQgc3Vic2VxdWVudCBzZXR1cCBjYW4gbG9zZSB0cmFjayBvZiB0aGVzZSBy
ZXNvdXJjZXMuDQo+IA0KPiBSZWxlYXNlIHRoZSBwYWNrZXQgbGlzdCBmcm9tIGEgY29tbW9uIGVy
cm9yIHBhdGggaW4NCj4gcnR3ODlfcG5vX3NjYW5fb2ZmbG9hZCgpLCBjb3ZlcmluZyBib3RoIHBy
b2JlLXJlcXVlc3QgcHJlcGFyYXRpb24gYW5kDQo+IGNoYW5uZWwtbGlzdCBzZXR1cCBmYWlsdXJl
cy4gUmVtb3ZlIHRoZSByZWxlYXNlcyBmcm9tIHRoZSBsb3dlci1sZXZlbA0KPiBwcm9iZS1yZXF1
ZXN0IGhlbHBlciBzbyBpdHMgY2FsbGVyIG93bnMgY2xlYW51cCwgYXMgaW4gbm9ybWFsIGhhcmR3
YXJlDQo+IHNjYW4uIEtlZXAgdGhlIGxvY2FsIHNrYiBhbmQgdW5saW5rZWQgaW5mbyBjbGVhbnVw
IGluIHRoZSBoZWxwZXIuDQo+IA0KPiBUaGlzIGlzc3VlIHdhcyBmb3VuZCB3aXRoIHN0YXRpYyBh
bmFseXNpcy4NCj4gDQo+IEZpeGVzOiBjMGJjMWJjZTEyZTQgKCJ3aWZpOiBydHc4OTogd293OiBh
ZGQgV29XTEFOIG5ldC1kZXRlY3Qgc3VwcG9ydCIpDQo+IFN1Z2dlc3RlZC1ieTogUGluZy1LZSBT
aGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IEphZXllb25nIExlZSA8
bGVlQGphZXllb25nLmNjPg0KDQpBY2tlZC1ieTogUGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRl
ay5jb20+DQoNCg0K
