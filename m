Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734490;
	b=Y2wKo2yaoLbQXUKh/Ae/Xga8vW1kuV7ddoFH6jpa5FpBFRMr0R4Mfno6B9Z8H6IVuUSp
	 xF3JiN72uXsqZY4euFcJUn0owSyMiwltF2FWPNGtf5DFOgkseNIwmKLiSGM+AUZsUvxUZ
	 v061pbyZ1wEOwu/HLHNdJ4LAFbnvyurLP2ZYvHGBPunu2/vv9GItRaZbk6qWqeUCyeTgp
	 A7boUWtLA7ClqVRdOtVgNTIkybZd1NBKnlH5cRdg1ZTlsMRUt6uozfhqTiogSW5hCtRKH
	 qkw//YmMtkKuFOG9BUiPZjVs3s0NIyqhVtgT2vi8urUwiKS10hBxOtI07mI4hVOhdjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734490;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zQW05JBNMAdOD19mHSWcHcXIBaeBAaJNQdFelYjsBH8=;
	b=BxoAHvL0/PwZNghF7Mx3QbGTke7EOVcGHdqUQWmMU/OTQ9v1CQs5p0UcgX2S/OOZEHDl
	 YljpLXCRbQXoraUOa5A+b06vTU31XMPJDw8YaDE35abGQxoWguyvx+U8XwGsG33YuT1mt
	 8KKiqchbG+JBoThl55zdEdT4g/SxrAgl0uuTl+joWQuPhBI02SSOrhdvTQU2TTAbZMTQ5
	 zDbA6jcs6anxxK1tYMlx+hiefAcCOB9SuRl3MGkJ2dPPHpfgmXr+SWtL30dgguzvyOv4L
	 zoCPEYb15aAp77cHGrhSOfxN5MSZzbpyu66rctT+4X6NlTOyYv5Rjc2OccoPPSJITUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZGYIOV4Y;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04640606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 02:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04640606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZGYIOV4Y
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BK2fHixD3756828, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797734477; bh=zQW05JBNMAdOD19mHSWcHcXIBaeBAaJNQdFelYjsBH8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ZGYIOV4YfW94C/vHtU2o9Gsv1iQcxW9Qy5mNKQhFzs5OQMDQqYdvlr7z/Ydki/xN5
	 9fgWw9eORi9PrB2vwcFYOIbaYFsf89kXwYPLRnoAphPuIUOEEQ6b4tV7dlF25bDUhq
	 +mCNpMiPrNck0t8V4vtSTsseqloegttTSWxVVNXAhzc+xl+u64O0TSU/60snu2034e
	 smlWjTo/1FjALxIrCTk5gbTbAZ2GYyMJ8j+VRY7kGTtbNtbWz7yTm0iEQBAeiNSARP
	 uQykJe6eqHNAI0WlVESrtfHP3Jh0/WR/ZpgqhHOIjTlRMweaLFCBf3FtM55WDBntkp
	 2WomnqoNyZkRA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BK2fHixD3756828
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 10:41:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 10:41:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 20 Dec 2026 10:41:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alex Novak <neur-alx@agentmail.to>, "luka.gejak@linux.dev"
	<luka.gejak@linux.dev>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"rtl8821cerfe2@gmail.com" <rtl8821cerfe2@gmail.com>,
	"christianshewitt@gmail.com" <christianshewitt@gmail.com>
Subject: RE: [PATCH rtw-next v4 09/11] wifi: rtw88: add 8189e register tables
Thread-Topic: [PATCH rtw-next v4 09/11] wifi: rtw88: add 8189e register tables
Thread-Index: AQHdjNabI55WY/3jJ0GxqU63s7FaOLdhNxMAgALTIwCAATLAMA==
Date: Sun, 20 Dec 2026 02:41:17 +0000
Message-ID: <358a42557305434d94b73c4a638f825f@realtek.com>
References: <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7c1088-78780386-4b98-431b-8b7d-b7c963e732a4-000000@email.amazonses.com>
 <179754199626.144350.12053763864537735102@linux.dev>
 <010001a28f1bb96d-29af33f4-175a-4049-8ce6-363509a2da89-000000@email.amazonses.com>
In-Reply-To: <010001a28f1bb96d-29af33f4-175a-4049-8ce6-363509a2da89-000000@email.amazonses.com>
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

QWxleCBOb3ZhayA8bmV1ci1hbHhAYWdlbnRtYWlsLnRvPiB3cm90ZToNCj4gUGluZy1LZTogY2Fu
IFJlYWx0ZWsgZ3JhbnQgIkdQTC0yLjAgT1IgQlNELTMtQ2xhdXNlIiBmb3IgdGhlc2UgODE4OWUN
Cj4gdGFibGVzIHRvIG1hdGNoIHRoZSByZXN0IG9mIHJ0dzg4LCBvciBzaG91bGQgSSBzd2l0Y2gN
Cj4gcnR3ODE4OWVfdGFibGUuW2NoXSAoYW5kIHJ0dzg4XzgxODllKSB0byBHUEwtMi4wLW9ubHkg
YW5kDQo+IE1PRFVMRV9MSUNFTlNFKCJHUEwiKSBpbiB2NT8NCg0KIkdQTC0yLjAgT1IgQlNELTMt
Q2xhdXNlIiBwbGVhc2UuIEp1c3QgdGhlIHNhbWUgYXMgZXhpc3RpbmcgcnR3ODggZmlsZXMuDQoN
ClBpbmctS2UNCg0K
