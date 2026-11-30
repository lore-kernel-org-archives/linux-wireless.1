Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002111;
	b=ed1qszq+08TMsqKYTjjPIvAppokyDvSmkX7zGM3zM/KN9utvEJqICoOrz9w650AZ3tOi
	 2t7cWHxBPdHuU8jdMCcJ4VdTAe9PukNHU62TSZnHcpEuAo8XsPcUUWYockXcNBpupSRzD
	 H8iCUIBfxeEdsddcRRM0EwZpaZgsbOl1fLggr0/TkRnSAQiqIsY6xQG+uav6TTSJo1RKU
	 AZIw8327B5SeAX15BxkrysrJ6TMHHmnM7ydG2vV3wEzp3TjqAj4EYZurIzcH7fHEefZ+I
	 fuc11ok5KZfMiZyXCHKEuwAH5nZl1t/g33zCercNFceNT8+UljTl1hUhWg04uiCQx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002111;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ooNwvDQnGT/yNywjYyFKwd626vI5TOSkdua1tDnYXVU=;
	b=o3hSfJm1DY8NRR/eSzwt8RJav8D0bkkJ9ZXXVpB/XjUJi4FpKTA4PJ8BvH7Gvd4Zvy/W
	 apteB/q+5zwO6DfSGboGwfxD309LUkWLk6ZiETI8cCRy/LfMzB/WcoFvx46Qik2h/L3+Z
	 dbVw4Up2iGeA7OJ9TQ3BucieT7v8S8Tspm8sZ/R59rw0WpLMLHb5LlSUguMvmAc7zBA60
	 +rqCXCAu8ykAQirSDIZLV23A950XDpHYI1JQ2MrLu18z2WjJcVBVRspjH2a9ppV7KB0Hu
	 pgO2vr0qnsmRaSdnm3QLem5HDivsOQ6fGGRMZ8vvBynuTHUMWeDqv/7CXk+Bpb9RlMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hsm0SgbQ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89476606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89476606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=hsm0SgbQ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU1RV7c82951751, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796002051; bh=ooNwvDQnGT/yNywjYyFKwd626vI5TOSkdua1tDnYXVU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=hsm0SgbQUymYj8Ib55FLCSiudLpDsJf1IlI38l5LSK5l02l8ftrVmigod5jg6gtMy
	 3Ff4oaOln5UHCQyEbaGmoGKl+FrnAFWcRUcDAZ+U02uGAgykhca7Z1Srfrvam3MzWM
	 ZkHV+OIeU57AiT1oDthTknDVwD0SCaTsWSrrGshpOIRPVh9V3P5oflPHz8IoKTpqyK
	 nfsuB1RI3B1uoKxt/au2L7+2/gSZ1fPc4Il+6Y6naGF6CHktU93lR4ylg17YqoAarJ
	 nHeoN+oYX/jKSkX+DbTSHckMtmMNfMu9R8OS2Oc62+izCJwaTYXTD61SlBjjeE0Kb3
	 dM9zHuZt4/DQw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU1RV7c82951751
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 09:27:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:27:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:27:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 09:27:30 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ahmet Zeren <niko3x@proton.me>, Luka Gejak <luka.gejak@linux.dev>
CC: Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>, "Johannes
 Berg" <johannes@sipsolutions.net>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH wireless-next] wifi: mac80211: don't mark NO_ACK frames as
 failed in TX status radiotap
Thread-Topic: [PATCH wireless-next] wifi: mac80211: don't mark NO_ACK frames
 as failed in TX status radiotap
Thread-Index: AQHdfqCi8FSX3wwCIUSudaIgWi4CQ7dC84YAgAATkICAAs8foA==
Date: Mon, 30 Nov 2026 01:27:30 +0000
Message-ID: <9aacf8b403be4791b901fac43abdc479@realtek.com>
References: <20261127-b4-mac80211-noack-v1-1-c7e6f7c56d3c@proton.me>
 <414C2697-5365-49ED-A766-98BEBEE37E76@linux.dev>
 <R3Cf8qvLiaJxuKOOCwLhrkUhR16U_YqjkAt1KsZDuOSeGlpkbzdBaBupAy3sGkCpkOcKkREDewDeEMa6UiA1mT3ff1BZBjJf-t9V34Izfrk=@proton.me>
In-Reply-To: <R3Cf8qvLiaJxuKOOCwLhrkUhR16U_YqjkAt1KsZDuOSeGlpkbzdBaBupAy3sGkCpkOcKkREDewDeEMa6UiA1mT3ff1BZBjJf-t9V34Izfrk=@proton.me>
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

QWhtZXQgWmVyZW4gPG5pa28zeEBwcm90b24ubWU+IHdyb3RlOg0KPiBIaSBMdWthLA0KPiANCj4g
VGhhbmtzIGZvciB0aGUgcmV2aWV3Lg0KPiANCj4gPiBFbnZlcidzIHYyIHN0b3BzIHNldHRpbmcg
dGhlIGJpdCBmb3IgdGhvc2UgZHJvcHMgaW4gYm90aCBwYXRocywgc28gd2UNCj4gPiBzaG91bGQg
cHJvYmFibHkgd2FpdCBmb3IgaXQgdG8gZ2V0IG1lcmdlZCBiZWZvcmUgbWVyZ2luZyB0aGlzIHBh
dGNoLg0KPiANCj4gQWdyZWVkLiBKb2hhbm5lcywgaWYgeW91IHRha2UgdGhpcywgaXQgd291bGQg
YmUgYmVzdCBhZnRlciBFbnZlcidzDQo+IHJ0dzg5IGZpeGVzLCBzbyB0aGF0IGZyYW1lcyBydHc4
OSBkcm9wcGVkIGRvbid0IHNob3cgdXAgYXMgc2VudDoNCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5v
cmcvci8yMDI2MTEyNzEwMTMwNy4xNS0xLW93bmVyQHBoNG50b20tcmV2LnV6Lw0KDQpGWUkuDQpJ
J2xsIHRha2UgdGhlIHJ0dzg5IHBhdGNoZXMgYW5kIHNlbmQgcHVsbC1yZXF1ZXN0IGZvciA3LjUt
bmV4dC4NCg0KUGluZy1LZQ0KDQo=
