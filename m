Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363896;
	b=Itn7qBD4izByQhBAZ6lX1iluv0ndG44sG6CPWuvZVXjgD7wO1AezO1f2qUdcDHZcmk3d
	 wZAHBRWz8lPlD9ZO/gASGQGwvuK7WYKYGXsF8FkZRs8GMFZp5iD1UEsK8a6SNpvacnZY/
	 eZq3dUsxj8wK1MsKGYZcAfy6rHZHH3f0EVrGbnoBVltvgyzBoeuNqUZAgm8ySjqx6VSrO
	 IX6aM0tquBZ9ateiH5Dy9ba34Yc3bsAQNLegbb/krPXWZue5/e2zQMUZ41iAS9Nbk1zof
	 s1f9zc0tNaFIDIERaNBtrJrzvQJq3Mnl5m0RSLiDUyJE93IyWFlE8UBPG7HPybjUh7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363896;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Message-ID:Date;
	bh=iyRkbAjXj9+w8PnlYtduCj5PwTibzkTAyDMLVaxpBms=;
	b=rmghaVpIVfLA/hdKFe7PEWEpQf+TWP32Jm6LZ11NO46P6PK7BhqeaKs/bdO9IRLUHSho
	 V7CKHAmK0YxgcjlSKcumWT4mTGstgSN7jWyk5g3iXQ086dLS8q/SuLwR/BzBrplRbgGPm
	 mWk314GXn3tK4xl/HKSnUxZAETzTgGQWRYw+0qpQNgiBL5jkMJcGjN8IJ0vL3HkjNYgjc
	 //0S5wxSJ7MvfuN3pKSOzhuso3TbBnjeVOXs+Di/6pHNXOdsFXvJMnetx9NnoTZJW+6NZ
	 ioL8M1bBIbo42lOGfHFatSaOHAgeAlwFJBjLmud8zBqIk2M8Gw1pLnIgrQunKibMnCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=n7aHZH7z;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E085606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 05:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E085606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=n7aHZH7z
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B45wC0h92571643, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796363892; bh=iyRkbAjXj9+w8PnlYtduCj5PwTibzkTAyDMLVaxpBms=;
	h=From:To:CC:Subject:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Message-ID:Date;
	b=n7aHZH7z7UdJsUkyVKmzu1HZWkeihITwTxD/bWLhs6BPYsm2idJc1/QhS8YT6Snal
	 7DjxXNIAdCUkZOcmPF0/TyybOFCbTzojvLkTRhbNIttc7CjI9myU6g0+RA0I0xgpwO
	 0biiuI03dVQOfQmzODwixOhOpPpzJj1+DMnYQ9cgFRymqTD1mhZ6DWhTEPJHajx15P
	 VZx0/rWHVTkWe1ZN5zmm3RCQa1KVrmwtGuw1EEJ8weiXMtAW9Lw1ngcYbFMzx0cYqw
	 sIr1dqcuaSIuT+7UEycftBxkjdxtS7bnWpxzfhJhGEN606EmOuKGiA9PH4bytfV4qX
	 n8LAuDA0JAAsw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B45wC0h92571643
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 13:58:12 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:58:12 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 13:58:12 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?q?Antonio_Mart=C3=ADnez_Ram=C3=ADrez?=
	<antoniomartinezramirez@gmail.com>, <linux-wireless@vger.kernel.org>
CC: <pkshih@realtek.com>, <hjf3108@gmail.com>, <hemanth.selam@gmail.com>
Subject: Re: [PATCH rtw-next v2] wifi: rtlwifi: rtl8192ce: report no signal for frames without PHY status
In-Reply-To: <20261201094926.19406-1-antoniomartinezramirez@gmail.com>
References: <20261201094926.19406-1-antoniomartinezramirez@gmail.com>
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
Message-ID: <e83bbfa6-3a8d-4a19-8590-dac4e477527b@RTKEXHMBS05.realtek.com.tw>
Date: Fri, 4 Dec 2026 13:58:12 +0800

PT91dGYtOD9xP0FudG9uaW9fTWFydD1DMz1BRG5lel9SYW09QzM9QURyZXo/PSA8YW50b25pb21h
cnRpbmV6cmFtaXJlekBnbWFpbC5jb20+IHdyb3RlOgoKPiBXaXRob3V0IFBIWSBzdGF0dXMsIHJ0
bDkyY2VfcnhfcXVlcnlfZGVzYygpIHNraXBzIHRoZSBQSFkgdHJhbnNsYXRvciBidXQKPiBzdGls
bCBhc3NpZ25zIHJlY3ZzaWduYWxwb3dlciArIDEwIHRvIHRoZSBSWCBzaWduYWwuIFRoZSBQQ0kg
UlggbG9vcAo+IHJldXNlcyBzdGF0cyBhbmQgY2xlYXJzIHJ4X3N0YXR1cyBmb3IgZWFjaCBkZXNj
cmlwdG9yLCBzbyBhIG1pc3NpbmcKPiBtZWFzdXJlbWVudCBjYW4gYmUgcmVwb3J0ZWQgYXMgYSB2
YWxpZCBzaWduYWwgdmFsdWUgd2l0aAo+IFJYX0ZMQUdfTk9fU0lHTkFMX1ZBTCB1bnNldC4KPiAK
PiBTZXQgUlhfRkxBR19OT19TSUdOQUxfVkFMIHdoZW4gUEhZIHN0YXR1cyBpcyBhYnNlbnQgYW5k
IHJldGFpbiB0aGUKPiBoaXN0b3JpY2FsICsxMCBhc3NpZ25tZW50Lgo+IAo+IFNpZ25lZC1vZmYt
Ynk6IEFudG9uaW8gTWFydMOtbmV6IFJhbcOtcmV6IDxhbnRvbmlvbWFydGluZXpyYW1pcmV6QGdt
YWlsLmNvbT4KPiBSZXZpZXdlZC1ieTogSG8gSmllIEZlbmcgPGhqZjMxMDhAZ21haWwuY29tPgo+
IEFja2VkLWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4KCjEgcGF0Y2goZXMp
IGFwcGxpZWQgdG8gcnR3LW5leHQgYnJhbmNoIG9mIHJ0dy5naXQsIHRoYW5rcy4KCmY0MWJmNTZj
NDE3ZCB3aWZpOiBydGx3aWZpOiBydGw4MTkyY2U6IHJlcG9ydCBubyBzaWduYWwgZm9yIGZyYW1l
cyB3aXRob3V0IFBIWSBzdGF0dXMKCi0tLQpodHRwczovL2dpdGh1Yi5jb20vcGtzaGloL3J0dy5n
aXQKCg==
