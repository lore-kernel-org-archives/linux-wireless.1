Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836972;
	b=xZcrb3qYUm846JtvMxkvqi5Y2cDImOyqbpLEKViscOVH4M8d+WIYRdT/FRXZ8/L/LCc8
	 lLthZfXAmObtwTw4zCt1X2G224kFVF73ZF1EW6ELY8eiCRH9cg4CJOk7XUmafN4rowN4g
	 p8q/ZX1L+NVsDRhbVjNf0pJIPdyzHUOEG16/kBhv/QJVBVKiorWVDmcPKqfeyPmiuolsD
	 qFqvEqidL73s50GheTnkrf9tSkzff+GPHE925d/dPUKSzs7vk45L9oamPhT+EKoRhDNrC
	 lVC1Wq81b6KcantVv5/Ogfq/O9ptC9SDls9ZvaxN+p5NYIW7TaksRasjbkuBjNVUpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836972;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=lK31p2AEo7UgpKLDJhzTA52btp1NLSB/DEytKgZr3/4=;
	b=OzxgpAWhgW6Z4txGeSPOxGk6x1Kdasa17XXDLe0/Odoix5njw1Azi6nDIAvS8+fU1Fs7
	 VtpR3wmXcQzOxp7F0g/rrbEYbqgDpX6lXw8Ozq0WA0PKAE8qb4/ux2SvkEfqp1IsJvj/J
	 mqMv7VSh4ek46vYFJF4n/bfhV5EvBpDCFpjjAyrypnmBNHQ7sGntdaYUTgceo5jTKEm5d
	 hVuKqIAtEyMqpIJBzG3nLFIESvvQLvumCYNRD7GjjDeucwnXRMuFV5BzzLr/+SNI24EMA
	 4onaIttR/+FYMtSb7wy5tKvBlNzynbFlm4B0z7Gjp2pkubxUQe7JpBMziTFUGvTc/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bzDmYHOu;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A12606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 07:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bzDmYHOu
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL79Q9p8456496, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797836967; bh=lK31p2AEo7UgpKLDJhzTA52btp1NLSB/DEytKgZr3/4=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	b=bzDmYHOuIejZI966krT4fK68kijZ69gYnNKoJVq61XUK8tsGbdVbuahuKf+ZlMCkq
	 PHb2vlAhvWLmzkG/ypKzkNzzdbyc44FRYfWv581n1WlcYntbc4PDEbNOOulAB6p1u4
	 zYUPQV4elZBb2/cGeoratSHk6pynTt9kh5GDBbpew2UO9hTAzj9gKpyH6BKMSTW9Na
	 p1G1ynYZ9Oe1f0CiBWtMDijCoKqeKn7wvg9CnzBjGh5YDah6JEK6+NtgQ2pUtrloPR
	 OGJPcEi2LuGKgllbw7cXw/GgliX3rVjIE6i5idoMGKL75WmRDK+Re7CgcVlCwiGN4h
	 IEPkHXYXZJOYQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL79Q9p8456496
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 15:09:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:09:27 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:09:27 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS04.realtek.com.tw
 (10.21.1.54) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 15:09:26 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <kevin_yang@realtek.com>, <tirithen@gmail.com>
Subject: [PATCH rtw] wifi: rtw89: rx: fill band and freq by link chanctx
Date: Mon, 21 Dec 2026 15:08:18 +0800
Message-ID: <20261221070818.21824-1-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

RnJvbTogWm9uZy1aaGUgWWFuZyA8a2V2aW5feWFuZ0ByZWFsdGVrLmNvbT4KClNpbmNlIFJYIHN0
YXR1cyBoYXMgbm90IGhhbmRsZWQgZmlsbGluZyBsaW5rX3N0YSB5ZXQsIG1hYzgwMjExIHJlbGll
cyBvbgpwcmltYXJ5IGZyZXEgdG8gZ2V0IGxpbmsgc3R1ZmYgZm9yIGRhdGEgZnJhbWUgbm93LiBC
dXQsIHNvbWUgRlcgYmVoYXZpb3IKd291bGQgY2hhbmdlIHByaW1hcnkgY2hhbm5lbCBjb25maWd1
cmF0aW9uIHRvIGNlbnRlciBjaGFubmVsLiBUaGVuLCBkYXRhCnBhY2tldHMgd291bGQgZ2V0IGRy
b3BwZWQgZHVyaW5nIHNvbWUgcGVyaW9kcywgZS5nLiBzY2FuLCBiZWNhdXNlIGNlbnRlcgpmcmVx
IGNhbm5vdCBwYXNzIHRoZSB2YWxpZGF0aW9uIGluIG1hYzgwMjExLgoKQmVmb3JlIEZXIGZpeGVz
IHRoaW5ncyB1cCwgZ2V0IFNXIG9wZXJhdGluZyBjaGFubmVsIGFuZCBmaWxsIFJYIGJhbmQvZnJl
cQpmb3IgZGF0YSBmcmFtZXMgYWNjb3JkaW5nIHRvIHRoYXQuCgpGaXhlczogNmQ1MzFiOWFmMTZl
ICgid2lmaTogbWFjODAyMTE6IHJld29yayBSWCBwYWNrZXQgaGFuZGxpbmciKQpSZXBvcnRlZC1i
eTogRnJlZHJpayBTw7ZkZXJzdHLDtm0gPHRpcml0aGVuQGdtYWlsLmNvbT4KQ2xvc2VzOiBodHRw
czovL2xvcmUua2VybmVsLm9yZy9hbGwvZmZlYmU2ZjQtZThhMi00ZTVkLTkxOGEtZDdlMjdjY2Rk
YjY4QGdtYWlsLmNvbS8KVGVzdGVkLWJ5OiBGcmVkcmlrIFPDtmRlcnN0csO2bSA8dGlyaXRoZW5A
Z21haWwuY29tPgpTaWduZWQtb2ZmLWJ5OiBab25nLVpoZSBZYW5nIDxrZXZpbl95YW5nQHJlYWx0
ZWsuY29tPgpTaWduZWQtb2ZmLWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4K
LS0tCiBkcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L2NvcmUuaCB8IDMyICsrKysr
KysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMzIgaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvY29yZS5oIGIvZHJp
dmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9jb3JlLmgKaW5kZXggZjU2Nzk1NGNlMjlj
Li40MzZjMTc3NzIwNjMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsv
cnR3ODkvY29yZS5oCisrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvY29y
ZS5oCkBAIC05MDE0LDYgKzkwMTQsMzMgQEAgc3RhdGljIGlubGluZSB1MzIgcnR3ODlfY2hpcF9j
aGFuX3RvX3JmMThfdmFsKHN0cnVjdCBydHc4OV9kZXYgKnJ0d2RldiwKIAlyZXR1cm4gY2hpcC0+
b3BzLT5jaGFuX3RvX3JmMThfdmFsKHJ0d2RldiwgY2hhbik7CiB9CiAKK3N0YXRpYyBpbmxpbmUK
K3ZvaWQgcnR3ODlfZmlsbF9yeF9zdGF0dXNfYnlfbGluayhzdHJ1Y3QgcnR3ODlfZGV2ICpydHdk
ZXYsCisJCQkJICBzdHJ1Y3QgaWVlZTgwMjExX3J4X3N0YXR1cyAqcnhfc3RhdHVzLAorCQkJCSAg
dTggbWFjaWQpCit7CisJc3RydWN0IHJ0dzg5X3ZpZl9saW5rICpydHd2aWZfbGluazsKKwlzdHJ1
Y3QgcnR3ODlfc3RhX2xpbmsgKnJ0d3N0YV9saW5rOworCWNvbnN0IHN0cnVjdCBydHc4OV9jaGFu
ICpjaGFuOworCWVudW0gbmw4MDIxMV9iYW5kIG5sX2JhbmQ7CisJdTMyIGZyZXE7CisKKwlndWFy
ZChyY3UpKCk7CisKKwlydHdzdGFfbGluayA9IHJ0dzg5X2Fzc29jX2xpbmtfcmN1X2RlcmVmZXJl
bmNlKHJ0d2RldiwgbWFjaWQpOworCWlmICghcnR3c3RhX2xpbmspCisJCXJldHVybjsKKworCXJ0
d3ZpZl9saW5rID0gcnR3c3RhX2xpbmstPnJ0d3ZpZl9saW5rOworCWNoYW4gPSBydHc4OV9jaGFu
X2dldChydHdkZXYsIHJ0d3ZpZl9saW5rLT5jaGFuY3R4X2lkeCk7CisKKwlubF9iYW5kID0gcnR3
ODlfaHdfdG9fbmw4MDIxMV9iYW5kKGNoYW4tPmJhbmRfdHlwZSk7CisJZnJlcSA9IGllZWU4MDIx
MV9jaGFubmVsX3RvX2ZyZXF1ZW5jeShjaGFuLT5wcmltYXJ5X2NoYW5uZWwsIG5sX2JhbmQpOwor
CisJcnhfc3RhdHVzLT5mcmVxID0gZnJlcTsKKwlyeF9zdGF0dXMtPmJhbmQgPSBubF9iYW5kOwor
fQorCiBzdGF0aWMgaW5saW5lIHZvaWQgcnR3ODlfY2hpcF9xdWVyeV9wcGR1KHN0cnVjdCBydHc4
OV9kZXYgKnJ0d2RldiwKIAkJCQkJIHN0cnVjdCBydHc4OV9yeF9waHlfcHBkdSAqcGh5X3BwZHUs
CiAJCQkJCSBzdHJ1Y3QgaWVlZTgwMjExX3J4X3N0YXR1cyAqc3RhdHVzKQpAQCAtOTAyMiw2ICs5
MDQ5LDExIEBAIHN0YXRpYyBpbmxpbmUgdm9pZCBydHc4OV9jaGlwX3F1ZXJ5X3BwZHUoc3RydWN0
IHJ0dzg5X2RldiAqcnR3ZGV2LAogCiAJaWYgKGNoaXAtPm9wcy0+cXVlcnlfcHBkdSkKIAkJY2hp
cC0+b3BzLT5xdWVyeV9wcGR1KHJ0d2RldiwgcGh5X3BwZHUsIHN0YXR1cyk7CisKKwlpZiAoIXBo
eV9wcGR1LT50b19zZWxmKQorCQlyZXR1cm47CisKKwlydHc4OV9maWxsX3J4X3N0YXR1c19ieV9s
aW5rKHJ0d2Rldiwgc3RhdHVzLCBwaHlfcHBkdS0+bWFjX2lkKTsKIH0KIAogc3RhdGljIGlubGlu
ZSB2b2lkIHJ0dzg5X2NoaXBfY29udmVydF9ycGxfdG9fcnNzaShzdHJ1Y3QgcnR3ODlfZGV2ICpy
dHdkZXYsCgpiYXNlLWNvbW1pdDogMmU1N2E1M2MwMGQ4N2VjZmRhNWJiNmJhNGU3ZTYyYTVhYzUw
NTJkMAotLSAKMi41My4wCgo=
