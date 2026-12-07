Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609165;
	b=MGol7fZWXxDTlUn6FHZvSDX2CJ7fLoCAtO6PvYIHeunK8Rq+exIIBfc1g8n6bVnZ5YXW
	 b63If06++EoxiMED2zhhPovOg6EB0V2/yNuF/XiGAz4nPC9Wqb+TExu7f+fUROzkWTnj8
	 bjsGef1q9cSzDz8AWiUEvvdSfm8409X+Ch7D5m+m5hXiZvW07nuJ/Aava6Lk3Sjn7IMOR
	 /drF4ig8lSVbOY5x3IkqQxGMKrmCF07u1qTe6t3QrwhMtgFtcRpOYbfABDGKH39HIV8ho
	 aglCSEniE6DFmiADelumNJpYvStQBmGZjxVEccGr4YPnTPs28sJi9vFGgoqGsbTLU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609165;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7WJ0Dy0Xhc7BfoiRNW1trSirn5OTN76Gtv2xULu1Wx8=;
	b=cstYAtrnl8KlaPLoVl6XbokO7XlynUB9arbkjtXounzlnMyqgfJgXYP64jlfLTEWVxSn
	 AzTEQFPY2nbE8CXylLGUs0n/KRnHSQPX2QjRbKbg4jxA+LYiow8Lt64fQxyig6WAYr3j9
	 ID8Mem/iu4sD37Cs5iZ7ITTqFeWulSgTSNBum05bNY5mWaeUvoZPXusQ5yUwABcxXhCYC
	 rBxj46vWuErt+H3LBiAuVWvigH4oxXli9Qd7rW5ugf88S+xb4QawYIF/5yX+qOwrCQm25
	 TooGQd9Vr5JpE85oDA78Bfm6V4mvXQfnFkAKoDrhOcpE2AWfbzpWeZjKa9lJg2eRreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jfZ0wg10;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51198606A321
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 02:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51198606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jfZ0wg10
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B725p0qA553841, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796609151; bh=7WJ0Dy0Xhc7BfoiRNW1trSirn5OTN76Gtv2xULu1Wx8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=jfZ0wg10E2HsVTFtRk0dpY18V8MVCwOwPEovipwNU0zgcOcFepweUEBSLTza19XdP
	 sv48duT0kg8saPqG9bgcKtb5caFEF+03E0NVjFr8Avf+utrxUVmBFq3gA/U3mgDBia
	 GG7eStOLlmkMNsGpKufAJENeYlUVo9sb5qqlvRoj8CAj0qI83LOgJUYEs/7W+3fJtW
	 eWL8SvLlvpgrGJjasox0UZ393Q0Oh2+lARjkGFCMvzLLwTucJEDwOjWt61+QJnITud
	 BUr6KMTk6mrBSWNpmVxNv/9CcB7Ota7KCcAtmDVveOYJZSSmQL42IoFwoEXsH5UIoq
	 GKEIfjdhllmGg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B725p0qA553841
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 10:05:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 10:05:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 10:05:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 10:05:51 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "maoyixie.tju@gmail.com" <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, Praveen
 Kakkolangara <praveen.kakkolangara@aumovio.com>
Subject: RE: [PATCH rtw-next] wifi: rtlwifi: pci: reject oversized RX packets
Thread-Topic: [PATCH rtw-next] wifi: rtlwifi: pci: reject oversized RX packets
Thread-Index: AQHdhWrEfNwRf5PAx0KiCPrIqPVp0LdQ1APg
Date: Mon, 7 Dec 2026 02:05:51 +0000
Message-ID: <6bcc050fc42d48a59430c38f43d5b017@realtek.com>
References: <20261206-rtlwifi-pci-rx-len-v1-1-b42986e5ba4f@gmail.com>
In-Reply-To: <20261206-rtlwifi-pci-rx-len-v1-1-b42986e5ba4f@gmail.com>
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

TWFveWkgWGllIHZpYSBCNCBSZWxheSA8ZGV2bnVsbCttYW95aXhpZS50anUuZ21haWwuY29tQGtl
cm5lbC5vcmc+IHdyb3RlOg0KPiBGcm9tOiBNYW95aSBYaWUgPG1hb3lpeGllLnRqdUBnbWFpbC5j
b20+DQo+IA0KPiBUaGUgUlggcGF0aCBjaGVja3MgdGhlIHBhY2tldCBsZW5ndGggYWdhaW5zdCB0
aGUgc2tiIHRhaWxyb29tLCBub3QNCj4gYWdhaW5zdCB0aGUgc21hbGxlciBETUEgYnVmZmVyLiBB
IGNvcnJ1cHRlZCBkZXNjcmlwdG9yIHRoZW4gaGFuZHMNCj4gbWFjODAyMTEgdXAgdG8gYWJvdXQg
NyBLQiB0aGF0IHRoZSBkZXZpY2UgZGlkIG5vdCB3cml0ZS4NCj4gDQo+IERyb3AgdGhlIHBhY2tl
dCB3aGVuIGl0IGRvZXMgbm90IGZpdCBpbiB0aGUgRE1BIGJ1ZmZlci4NCj4gDQo+IEZvdW5kIHdp
dGggYSBDb2RlUUwtYmFzZWQgc3RhdGljIGFuYWx5c2lzIHRvb2wgdGhhdCB3ZSBhcmUgZGV2ZWxv
cGluZy4NCj4gUmVwcm9kdWNlZCBpbiBhIHVzZXJzcGFjZSBoYXJuZXNzIHVuZGVyIEFkZHJlc3NT
YW5pdGl6ZXIuIE5vdCB0ZXN0ZWQgb24NCj4gaGFyZHdhcmUuDQo+IA0KPiBGaXhlczogMGM4MTcz
Mzg1ZTU0ICgicnRsODE5MmNlOiBBZGQgbmV3IGRyaXZlciIpDQo+IENjOiBzdGFibGVAdmdlci5r
ZXJuZWwub3JnDQo+IENvLWRldmVsb3BlZC1ieTogUHJhdmVlbiBLYWtrb2xhbmdhcmEgPHByYXZl
ZW4ua2Fra29sYW5nYXJhQGF1bW92aW8uY29tPg0KPiBTaWduZWQtb2ZmLWJ5OiBQcmF2ZWVuIEth
a2tvbGFuZ2FyYSA8cHJhdmVlbi5rYWtrb2xhbmdhcmFAYXVtb3Zpby5jb20+DQo+IFNpZ25lZC1v
ZmYtYnk6IE1hb3lpIFhpZSA8bWFveWl4aWUudGp1QGdtYWlsLmNvbT4NCg0KQWNrZWQtYnk6IFBp
bmctS2UgU2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPg0KDQoNCg==
