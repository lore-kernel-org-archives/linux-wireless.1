Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803369;
	b=C3GVm6o7OYBctd0uolS0Re8n6ymbQYcW1VND/I9QklbSNTU1G8358pCpxdkGsErUC/L1
	 /HHDI5+8ewUzVs80TW7I5spP1FMVAII5NIOZIf4s3UQ5EONyZUn2/sUCqapw0TFMSMi3z
	 5CTsCMxlw0fVbd2ml3LZ4zFRdoi9nnQd1cI4VOuhN+y0IEycqhAmlReADSwnhvdAeZLWr
	 atIpwMEsDLnE/SxKKaV0zcJ0nFtWPKNZpFfDAgfdBAArFNcFPdFZNzHSkr5p5STQl0JT1
	 rYhPcjThGDLLZ3YCtNufcwLvjuKTRrk478zNuC7/NQyY3zeXVO5giIuU7jC/2CTgtZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803369;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pyAcJu0sNqihewSiNqymVRxbqEizmZDD5Ys+NPOgqT0=;
	b=QSgDaEqiZ+3+gnXi3R+ng5jeMsJNwAY9cTCbuJw2TlZTkP3u/nKz6yTT3wD5rwHuzipF
	 /uUBtRf0Us58sylKjYwisY6pDsjGOOVe712EqKT1BEuTsJmYjxDAKEtTMSwdmE3aTFAru
	 OAXsoe3j2Gv60BvZTYtXVWzUfQCjPt6mo1SFevKO8chDDQKsvIz5P/+9BYfL4pwsrKz/O
	 tGigcKNnj3PefTBLa4EW9UOooPaCnBZnNH/3zqUvJnsrilGD3Zh+158+kNA/PNoGYKVSB
	 L6jBJrkyTMon9PajbBjOHJGczvwo4M1DMC0nQByPlvz291iEzodbAUibpQrPbCd4+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=B9OgXVse;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6194D606A680
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6194D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=B9OgXVse
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B982hAhA2599440, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796803363; bh=pyAcJu0sNqihewSiNqymVRxbqEizmZDD5Ys+NPOgqT0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=B9OgXVsel7CooglO4cNYn7hhdtTAZSBgl9ithtO6HZFCa/5N1jmHkCIeqby2r7NsK
	 uK6u6o5AzrN7MMIcBguReBK6bgJDYvLYZmcWoPq6agVpxymK8DEEpEpfNrKf9mypA1
	 FZkJ1hWk1fm9x1HA2CGkarmXEELvvswmQf6iTIZU9zMObsdqlek4Hy9XZSgOYsR/PO
	 ggZ22qMgCRCllCkWL0javXOSuRvC347kxWZTNnjtVsH2N5R3ksiwpefZOwKeqixfwL
	 ZIfwYARoMtiUrzqf4ZqKet5C2wuLn4sMxgti9WnzYMBuFc3xvg3CE0YwHPbbjRz4E3
	 6LsxdEgExlj+w==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B982hAhA2599440
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 16:02:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 16:02:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 16:02:43 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Topic: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
Thread-Index: AQHdhiHBoiwpeEautUiz/Oq22+l5OLdRTPvwgAElz4CAAY+OoP//h64AgACJ2oD//6VzAIAAiJbA//+R3QAAENus8A==
Date: Wed, 9 Dec 2026 08:02:43 +0000
Message-ID: <59ca6ecbb3274653ae2441bbe6a772b8@realtek.com>
References: <39c1a0099bad4bdf8c63e7d19b54edc4@realtek.com>
 <20261209075828.204629-1-a2321117678@gmail.com>
In-Reply-To: <20261209075828.204629-1-a2321117678@gmail.com>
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

DQrkvZXmnKzljY4gPGEyMzIxMTE3Njc4QGdtYWlsLmNvbT4gd3JvdGU6DQo+IEhpIFBpbmctS2Us
DQo+IA0KPiBUaGFuayB5b3UuIEkgcmViYXNlZCB0aGUgY29tcGxldGUgZXhwZXJpbWVudGFsIGRp
ZmYgb250byBydHctbmV4dCBhdA0KPiBkMzY2YmNjZDAxY2QgKCJ3aWZpOiBydHc4ODogcGNpOiBh
ZGQgcXVpcmsgZm9yIEhQIExhcHRvcCAxNy1ieTR4eHgiKS4NCg0KUGxlYXNlIGdlbmVyYXRlIGFu
ZCBzZW5kIG91dCBmb3JtYWwgcGF0Y2guIElmIHlvdSBkbyB0aGluZyBjb3JyZWN0bHksDQp5b3Vy
IHBhdGNoIHdpbGwgcHJlc2VudCBpbiBwYXRjaHdvcmsgWzFdLg0KDQpbMV0gaHR0cHM6Ly9wYXRj
aHdvcmsua2VybmVsLm9yZy9wcm9qZWN0L2xpbnV4LXdpcmVsZXNzL2xpc3QvDQoNClBpbmctS2UN
Cg0K
