Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177749;
	b=DUOYoDMuer2z802+OVx2gwMeZ/nZUBXE/97eH8BSH1JZZmAKguTsCnEO7RQHBBBCtv3h
	 wrhWFIkmQAZqut6qIcPQymXLIwb5YcgmSGHlXDJEppd1FzfFwi6DN6UOaBS3jABBT9lHl
	 MP5RrEG15mqyMJT+1DX8IWtaUb4uj2v+X9qUQaBI/4t0JUORnypBd9N+1iREb0LP5dRFU
	 CRkCaw5enc2h3JewUukrdCpJvB8UDkDpleuwhQZLf/o/tVnAJsY+4/sNO00hGQ6VaDvRK
	 M7m6B0bqnhBaiu2TYTPX4GlTHYgueIcqZvRSkcm+6qiTT59C7JDf2cIcSqohtsGyNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177749;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VFIPHEqRtCIPS/Cza3AQQN8ZhOGzSq2q7MGXjpa4KsU=;
	b=aPY1vC/VIY0ixiHy1C4BBlhw5dTYTNwDnw9tKhUgRH572fyigyN/BZ0S4CKfx8nnUHrH
	 TnmTZCjWaKgqKH/Ie/6U++B6eyWJyf6xze3rKMuw0cZxRTHf6RxbXIGsp10UOnUmRvzIv
	 4bbix3ng3mrNS+9/KG5E7xZfNqQ463LjrUDS0acqrPS45H7sAcm08bk18UIfxOM3/lpxy
	 GKAUnCC6NBTSdWF1C0jKWsOxuLhfBQpkw7iuqT//pyndodz+11L49bSZ9LoBQIzWICaji
	 hGoLocTCFj3haKpp+ciGWj0xt3/uAFEyUAFHvub3sUxJJ/gnuMTJaUq9D3tOKUmwiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Od7w9ZyN;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410D6606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Od7w9ZyN
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B22FcYvA588766, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796177738; bh=VFIPHEqRtCIPS/Cza3AQQN8ZhOGzSq2q7MGXjpa4KsU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Od7w9ZyNkwbJ3360mvud9b8xpptLsmRjub+bT2PpG0JzkiAtG/e9HL4DJlLkEYnNf
	 V1nd0/EuNV/9ZI38may44zntYXc8Etho7PgEhZ3LeXfOmX7X3PqwzRc6OpoUFyk29W
	 huGC/aBgfrksFhpmsJxNp99Z8kjFmsMdwT2vLWHSbtBB9cCl+J4eObj5o163pM5dw+
	 VlKzeO3/vVKDYyJDXvYsAoEka/IUbHVmTlVMLiqQFj/rVz5hLRZp3x2R1eD5i99Dix
	 LK3VUcPeLsNC/81ySo2D5kALPMTq96zFgObmbB12BHVdsA+9wbBPhlMPUOUhbJ5CB4
	 4lmqWFx1GEqMg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B22FcYvA588766
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:15:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:15:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:15:38 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:15:38 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v5 1/7] wifi: rtw88: 8812a, 8814a: enable STBC
 for HT transmissions
Thread-Topic: [PATCH rtw-next v5 1/7] wifi: rtw88: 8812a, 8814a: enable STBC
 for HT transmissions
Thread-Index: AQHdfpk/ugqdZ+fiY0W51dNyDEYs9rdJCMCA
Date: Wed, 2 Dec 2026 02:15:37 +0000
Message-ID: <fa376a76fb6444ac8dac744cf1047716@realtek.com>
References: <20261127180034.1058591-1-hjf3108@gmail.com>
 <20261127180034.1058591-2-hjf3108@gmail.com>
In-Reply-To: <20261127180034.1058591-2-hjf3108@gmail.com>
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

Ho Jie Feng <hjf3108@gmail.com> wrote:
> 8812a and 8814a support HT STBC, enable it. Previously, only
> VHT TX STBC was advertised, this patch enables STBC for HT too.
>=20
> 8822c will lose reporting TX STBC capability if efuse reports
> only 1 path, but this is correct, since in that case it doesn't
> actually support STBC.
>=20
> Tested on RTL8812AU with an HT only AP, HT STBC packets were
> captured in monitor mode.
>=20
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


