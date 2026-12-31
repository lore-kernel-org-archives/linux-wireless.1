Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681897;
	b=igPKt4sPu6mg0EsP8uLLG8Hx0cmY/PdGoLj9fRYZL1zIVUeDTs56c+/929mQILk5DA4K
	 JTASXwy46+PR0ClfruczCSWFOhB0/xh7csjZ5MYrqt2MGMQiNgLVdnR63QKXKCfqsupY9
	 wCZK9yLOtaHA0BdSu4sTD/7ZsdYKQ5l0L/rqh219/wggpZ5Qx5Y5xDkrUgLmQloX4QZFI
	 BRLiXi14h8YZikkavaSwX830RfJ6nNCU6hccIvAcRNPqD9/D6VG8ZW0+MjGftEFc1tv1m
	 0jzaLVHaQ8vJm+n/mtcko6Hb7qHJII04tEzA6Uf5vNSDYtiltgsMGdxswJMF9DlxDtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681897;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Uq74JF0W+9dQy4RmSws+32PALplkktpu5dgtT6pcs2k=;
	b=N+qMGl+B3X7SipYoCkIUcmygRf0nayR9OdO8664nGLj3sOT66dCfYPMKP0hYlMbdlMGq
	 ipElP/JjfUbW/mYfw/H1uWIvRMTnw8bPdTxbopE0IIfOnhbi5hu2lbAlrLfbT4A9Qywbu
	 izeQQRY0Ehp49EDZl+gS3wXA8hGxvvGU1ZALU5gEM+d87xwEetGeBjTJnvElCIPkMPbHH
	 g6meCckzT3RJXjhD0PriyJe6g6YKj0OJEqkEB0Zm+7RUGPP7LOh4JHbUO6JsfXxdtYyGZ
	 0WWcYcU7zoz+mIZ0bgc70SdpWaegaUUN49taN/6u8fifDmxW+5rBXaBY6su2RkkHgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=P6iq0FpE;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EB2606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=P6iq0FpE
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1pWhxD448299, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798681892; bh=Uq74JF0W+9dQy4RmSws+32PALplkktpu5dgtT6pcs2k=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=P6iq0FpEPWbs4e0I3yMXzcp5LU+yXX09yJFpRJ3MWUpoo5qMwRMhQiXy/3rfC8gdM
	 pLmR/+J8K3BcbMyW4N2AJEhrsUd6kIFQIEnfyznDW3YC+2cyt/GQnlEuStiARBqxiL
	 46AbHLUtThVJA5MpoStmrIygej2425N+jyaTfRhNERQOzq7PBE8/oKQ49gJQKVuM8a
	 87Hk29rhWlzDYgo5NRoD+BqV+8Ai+JyCE26BwxAJzhF9gBa8p+CsvGSNCVEc5B96Qh
	 i+itQXYzrpALXle5P+8bUcaywz03uR8M7L3oMltXbqEkHPnjB8Ge/ZYNdK8hDwx7f8
	 59SE6qGmFKa0A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1pWhxD448299
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:51:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:51:32 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:51:32 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 2/2] wifi: rtw89: 8852cu: Add ID 2357:0150 for
 TP-LINK TL-XDN9000
Thread-Topic: [PATCH rtw-next 2/2] wifi: rtw89: 8852cu: Add ID 2357:0150 for
 TP-LINK TL-XDN9000
Thread-Index: AQHdmKqg/g/iwskXV06w/Qmq1iOsSrd2YYTw
Date: Thu, 31 Dec 2026 01:51:32 +0000
Message-ID: <b1eabd50c79443cd97f04cc62e9f2175@realtek.com>
References: <4edec7a6-2c2d-416f-ae7c-af85cc252c7f@gmail.com>
 <225b27b9-6a88-4415-a37e-c7f687bda2c7@gmail.com>
In-Reply-To: <225b27b9-6a88-4415-a37e-c7f687bda2c7@gmail.com>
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

Qml0dGVyYmx1ZSBTbWl0aCA8cnRsODgyMWNlcmZlMkBnbWFpbC5jb20+IHdyb3RlOg0KPiBBZGQg
dGhlIFVTQiBJRCBvZiB0aGUgVFAtTElOSyBUTC1YRE45MDAwLg0KPiANCj4gTGluazogaHR0cHM6
Ly9naXRodWIuY29tL21vcnJvd25yL3J0dzg5L3B1bGwvMTM3DQo+IFNpZ25lZC1vZmYtYnk6IEJp
dHRlcmJsdWUgU21pdGggPHJ0bDg4MjFjZXJmZTJAZ21haWwuY29tPg0KDQpBY2tlZC1ieTogUGlu
Zy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+DQoNCg0K
