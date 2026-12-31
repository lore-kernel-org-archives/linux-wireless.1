Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681869;
	b=FpdypSG2Tx7R7glXYycd70megIXToEC/KCeYjXjLl9/j6TerzosypulM/JXEveAS3wLu
	 PGKCzMoz6MEZZL63i5a12wM2ouu7VpdtAjfQKEapCul/S87AkXqMJ4AcTyPyjaOjBgs6X
	 uscqlMqZj3REJiL3Ycz6Xl/O4wYcOuVtUAu6dPQGwCWo9gdoAoINljeOd/NlIS32nGv5n
	 B2rjssGZHFBpshbXsegqFJHQ83e9Ozv1OHMMntb8Gow3shNNecP5bwA/xXdAcp1U3CWfA
	 vm4+DRSz14PQXx9ZyL97IXaF6sgkxpKb+yq9FotvMD594wmswQg/SFAWAAV/HvMqKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681869;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=BiXxpoMnkQNBEtCkEdJzUZVijb4ICNgCDoqgaeDuijo=;
	b=oSdTYMWiBi1tgorzFSWpWwokKYElN2WR5nHc8O7j9k2BgNSZws5t8r+WqF/Q7wGGXol+
	 XK5pceGh3uGLXunNiLt4xIKlJVHZjr+Nr0O8/Fyw+Mz+IbU2voiE5rI0cdDNMiNsaG9OP
	 EtLelYKtfIY+80PZPzJs+nXwK/DqqJIskYfRPqxi71wsNor2Zg+y9KbQ5+rP9VxIBOjhl
	 SuEwUGq6hSKMcSFp+0jXMdbM3Brdl962tVITiYoP47c6lYFr4khmlguoR/NVZnmot7hlG
	 JAEMs2RJ/C7TRieSXMcDBisi7F5zox1GtmbDfjKFBjJYN/HyW8AfKWZL9xzsn2ie2Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="tQ/htWB/";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C83606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 01:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=tQ/htWB/
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV1owwiF448175, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798681858; bh=BiXxpoMnkQNBEtCkEdJzUZVijb4ICNgCDoqgaeDuijo=;
	h=From:To:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=tQ/htWB/9cYjmn0HC4jZ8GLI3SXb0TmD3yNUaHE2z4iLxNlueMXKUz6vZ0ySXBiFS
	 NYxn+HZVRRmcAtK6GfvdYVR7ePI0SCDA8LXZKhAA3UwpXeALRv8A2OJHo/rHA8TQb6
	 paXRNsmrIMpvvC6NBwRZp9/mZP3DIlq91RKM1vBQk8fB4CZhYjvhgW6evSBrKWIvr3
	 fH0KGRCYv11zgw3P1ZePRBTN2dKYnpoBGVenJGIowBGnCXuvLq2JtoAClAS0PqIuT5
	 ORf9y2Ulu+IkNCBFcQPQiKOskRS6bRb6INNcJmEtagZZr/eJCXahiqr+nyswfmtEtt
	 mQLksD3K/dwdQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV1owwiF448175
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 09:50:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:50:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 09:50:58 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 1/2] wifi: rtw89: 8852cu: Add ID 2357:0151 for
 Mercury UX30H
Thread-Topic: [PATCH rtw-next 1/2] wifi: rtw89: 8852cu: Add ID 2357:0151 for
 Mercury UX30H
Thread-Index: AQHdmKp/CElX3bErY0iEx1lCxpCTn7d2YVkQ
Date: Thu, 31 Dec 2026 01:50:57 +0000
Message-ID: <29f945f3f15949fe8e94df49553b32d7@realtek.com>
References: <4edec7a6-2c2d-416f-ae7c-af85cc252c7f@gmail.com>
In-Reply-To: <4edec7a6-2c2d-416f-ae7c-af85cc252c7f@gmail.com>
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
dGhlIFVTQiBJRCBvZiB0aGUgTWVyY3VyeSBVWDMwSC4NCj4gDQo+IExpbms6IGh0dHBzOi8vZ2l0
aHViLmNvbS9tb3Jyb3duci9ydHc4OS9wdWxsLzEzNg0KPiBTaWduZWQtb2ZmLWJ5OiBCaXR0ZXJi
bHVlIFNtaXRoIDxydGw4ODIxY2VyZmUyQGdtYWlsLmNvbT4NCg0KQWNrZWQtYnk6IFBpbmctS2Ug
U2hpaCA8cGtzaGloQHJlYWx0ZWsuY29tPg0KDQo=
