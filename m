Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178606;
	b=2xf1+njuqbxP8DPZASfbN17t7s5RriNR0/OFECibuDLtiyoEd2pat8u73kXGR2Y2zXDf
	 /cndrg6TpWcK+KuGqFnbUH1lwAqLYzxyL5olWnZ1G+/xvT/io8gWtHEcpf+WxCGeigOlc
	 Njoaa1CrbSltTnXk8iyZx9EDArAmgV7m5oFjIu2IGlFPfkBd3SexUyxaUxHloMRibdSn+
	 JWw95lOa0AlCYmP6hIYZXceqp8MJAuwi4ONm1sMtzRBFk/BRxwSKFbzZa7W9b4Vnt4cLv
	 Z3eagvC9Ey6nC5fyuXJQfCzGpaUi8FvPt9Law7/U4vFXWa8yIs8ehJ+HGxctpd+61xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178606;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=k8Useh0sDQXYLy5IpVn3zVT15EHXJ12QRITaZOdeHoM=;
	b=EeEK+mlMv4ecZO3IDkoe9MCc2elca16fBOfrbklEMBLjV+H1KU1aK4IS2/hnCcQ2QGil
	 W0mLnmGEaPZIBmJR0XQC0h3qSD7SsqwSpHiMkY5gN/gDigCGoOcLyPNLpScMTIrLRu7hi
	 /q/ekboe5KjS0FdO1FfPUIOW3hcfRxNzu0hzYQsR+wfRuHoesGxljFRxFHHz73ICLPTn+
	 JtOlWfQl6ypXq5qcKdZLBlrzawb6UybtiLH4u4ao4/tqwvCKpnCfQjLTtSMnvOyarEUjx
	 szRwmXhnktjvqtlvhKc+Bpy6ob9d7/vfoNYzjikG33c+Gp92FEVm6iGOgWFCQ0+RwiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Q2qj5UYp;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C22606A684
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C22606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Q2qj5UYp
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B22ThdwE595581, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796178583; bh=k8Useh0sDQXYLy5IpVn3zVT15EHXJ12QRITaZOdeHoM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Q2qj5UYpeZm3jiUtQWNLU36iab6JPQiVOAeL3z90eZt3ECPl3cgPWE34OlupdSqsl
	 7OS5TX6QOUzdGn0y9AwndKd3KMX6Us6C4SxVFEPrzgsboHZe4CTnzNXqJ6UmyGzZgA
	 mjjMl7Y+rT3dGdsPGlCVpHtibUWyg1NRwvAr7Hfg8SCYxX+SbyfGWQE4XpnT0dFpvb
	 tdUvA/oE0GLDqYcdHOpi8D8UBMs5FPuQ6vq+BnviqrdrH/EOh6xAQnFBQ9KxlIjrE8
	 KB7XDXvGp+jIGCc0V5RGdwEcosRwlu9q99nYJJpYD0bNGdBULV50oXCpoixucYp7bw
	 xPzABQTTALLEA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B22ThdwE595581
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:29:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:29:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:29:42 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:29:42 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v5 5/7] wifi: rtw88: prepare frequency-offset
 correction for more chips
Thread-Topic: [PATCH rtw-next v5 5/7] wifi: rtw88: prepare frequency-offset
 correction for more chips
Thread-Index: AQHdfplIri2a+7S/WEasgXnuSIOTdLdJDG/A
Date: Wed, 2 Dec 2026 02:29:42 +0000
Message-ID: <08d220ef0da142ac9dfa786ef1dc665c@realtek.com>
References: <20261127180034.1058591-1-hjf3108@gmail.com>
 <20261127180034.1058591-6-hjf3108@gmail.com>
In-Reply-To: <20261127180034.1058591-6-hjf3108@gmail.com>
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
> Promote chip specific functions from RTL8822C into the common
> core for cfo tracking. These become helpers which can be used
> by the other drivers.
>=20
> Crystal register writes stay in the chip code, while common
> tracking logic is promoted. This ensures that the chip specific
> portion stays within the per chip files.

The logic has no change, right?
Please mention this explicitly in commit message.

>=20
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Otherwise,=20

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


