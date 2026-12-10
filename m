Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879610;
	b=OSeCupf2uGs4r9yUbGpe++U1dzjwvkKUj8y0eg5Wl9x25DqfpS/cSnyxMDSQOmez8sfJ
	 eG1mkzOr4CX2QAge+7/hyZojxLEwabJZVjc/yQlunMwJLl0KHJcc1XtQk0RoFa4WCM6xM
	 CLNxVkOHdQhyRJxi3XCoZP155nw6Hzh1NGRSakS/kIFi6yj/1o5vBSDUCiwtEdMqHypky
	 b4SiLqbxvMP4a3iwzzqztWo/ipkNTcuVurVlMV9/wNuKQI3kbtXrhQL/D5uY1A64adz0C
	 +dFO4kKf7UTaBoA6UPGd9lPGrjax1ZXjhpQKSEXmDwHre5UttfioG/9tZwpa/0lBa1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879610;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WmdBer4RxJ8qrO55jCPZwzClREGj6Sx/UF5Et19m0Hs=;
	b=o2uH5bMmPBio9YucThSCtbmv08xNGK5xwp+8hniviUDgq9TlXRp0S3gEoqhe8/hf+W1C
	 MCBGdZECYXUCF/tO97tgMya3Eu98iy9pm+dxjO1hP30ivThg1osHdhhleLoGy5PX9uf8m
	 AuWMYzdHD+Gq6k3JLonuvNUBWPiFHfyrpM94IpJDEmtIfxG5fFPZ2FfB/lEmcWEMUHkm6
	 uaDsVB7NXn+lpV+0t3/DIrDxZrgt3rNQQA6ltLMoV/WMcD5Ft56/H84cMNV0ejncAwG2t
	 FUcQ4AhlXxDUFY6chBMtKeFO2lOpJ9zXgsy9DNkmGHu0LoQMmAhBoAaUIua8wP3uK+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=dmI2mf6e;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90AD606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 05:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=dmI2mf6e
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA5DP1Z03371143, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796879605; bh=WmdBer4RxJ8qrO55jCPZwzClREGj6Sx/UF5Et19m0Hs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=dmI2mf6e1/uc89oUHAnRn5cz8ERM3rW7uxlg1GTh7rysg1xAwtlSgk3C1o24NKdL0
	 Mk8s4u8AC2FUhQOkVCOQ8htyrkKpk85UygBwqcuIewQtywOAJSO1iRnVXF3VTm9h7q
	 C2FM75JVqZbTBiNRwag7Ll+hID5JkXL+rUPLKZSPhYMTtA7HmpauZZDhZGgKGFF46O
	 lnukLXJD9Jgi1pWOL5pFYnaeJDd9NlU5XmZ8/4EYQhEkdSJRxwxagSSV8x8yz4iGDP
	 t03cWNnhy9i/g4UF3LVi9Hx96C9hpfavVR91D20wZZVh5QgntMaByF/icw80KXlWrH
	 /UAthdKKWuW4A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA5DP1Z03371143
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 13:13:25 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 13:13:25 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 13:13:25 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Zong-Zhe Yang <kevin_yang@realtek.com>, Josef Schlehofer
	<pepe.schlehofer@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v4 2/3] wifi: rtw89: share HE and EHT
 capabilities with P2P interfaces
Thread-Topic: [PATCH rtw-next v4 2/3] wifi: rtw89: share HE and EHT
 capabilities with P2P interfaces
Thread-Index: AQHdh/Hvrc/Vw2vqlUythPmd93/Ge7dVE0aAgACnAvA=
Date: Thu, 10 Dec 2026 05:13:25 +0000
Message-ID: <2f0e1b8308ed4748a08bcfcefe4eea42@realtek.com>
References: <20261209152812.61713-1-pepe.schlehofer@gmail.com>
 <20261209152812.61713-3-pepe.schlehofer@gmail.com>
 <e19591c932e04ce4bc1c534c28189024@realtek.com>
In-Reply-To: <e19591c932e04ce4bc1c534c28189024@realtek.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Zong-Zhe Yang <kevin_yang@realtek.com> wrote:
> Looks good to me.

For patchwork:

Reviewed-by: Zong-Zhe Yang <kevin_yang@realtek.com>


