Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289050;
	b=bX8Yq+BixfcYvZh//lnG1W1Ny8QWZ4zBhlLc+sL4PVnyYCgiNPaaBNUnt3fzEtJF7iCt
	 wbt3+FhbECg02HDHFMX2+6xLQnkPCFZcrFVhCgi0ON4dmfRfHFNuhyOPN+1SyFr3EXssm
	 bs5B1b6wpZ4FttsAbGloRRpZNKuU/wFBl3T6dP3fPD2ppzo/tSkFr+z4BU836GL6AdZJx
	 Huy538kLJjxO2fzshGqykYJ69vcYytRPACJ047SiuxHFXax83QpzLoXaQXD7RhjljqQiQ
	 eVrj478oxK4uIisNi07mjSGdBIhj2i1Y1WKeqp69MxRpIfYZe33pc+E4PSfUY5b1E1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289050;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=k5Jr6CZ2zbtOSKtNe2wWWwm6hsaBPbb6FDPHJEw4VK4=;
	b=cXgOteXXNSuftouObsbcRK/+Z5Y0BNADoqT9aO7ZNFVKNKnUN9lWYWXdthMxG0wnnBVw
	 gAg0n/dcd/n+Hh7n5aW+G8VaKSaRkiaDb4fmT9VUNiIutnK/NFYkv5uYgy1LU6T0WXk4p
	 zlGDuLiQmvjXvkQB9n1hM7cWVIKa3ctMq4urzOwaqhLw/GebWXdzsjHRGfBpuNNDOrmF2
	 6FkY+snWuG29zn1HBNSHsoq6PN12wCu1+FiBteI/SVUbK3c1TSx0fP5ilIg+sozjtN5xK
	 /bGiCVfh4YSySkibDGeHan+HxvWhvEAtt1afJxSQinvEnkTXqbATBNV2aBvCVcz1Z0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=P4ghU4c4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAC1606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=P4ghU4c4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B39Aj7Q21783488, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796289045; bh=k5Jr6CZ2zbtOSKtNe2wWWwm6hsaBPbb6FDPHJEw4VK4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=P4ghU4c4yI9UTpUQFKUmn5LVfYgMfx90QyTDKpmKtsEV2sl86IHS9wElfpfrlfBl2
	 CSHlnsebAO3uRuzYM9hZhUWAupJ9AJib5hnbqNDrwM6VUNvuyKCEaweI2Cl4L41s9g
	 gEwrbBSiQv4YmcdAW1LoJH7y7oHPEnnvlyvJQiO7vBClIxgvsIqH8+ulKnKdQ/169+
	 /WnZcVXe2SrtIlJynK0CEOrUXAhrIoddiNs/GCTFvt6NJeX8T5BgGcsIMQNoTQfq+5
	 rVgyzwyS2eekL2qYMaZpzudQupg7HENM6s9kNRZlIpfAw0PrmEJTvaCyYvfDSl9uml
	 zvJoROk4XsYNw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B39Aj7Q21783488
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 17:10:45 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 17:10:45 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 17:10:45 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 3 Dec 2026 17:10:45 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2 3/4] wifi: rtw89: fw: check C2H event length
Thread-Topic: [PATCH rtw-next v2 3/4] wifi: rtw89: fw: check C2H event length
Thread-Index: AQHdgjxB/bTGMhYIykWmvcT++hDUG7dLB4fQ
Date: Thu, 3 Dec 2026 09:10:45 +0000
Message-ID: <fae61a8951504667b428931dcb8b9c52@realtek.com>
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
 <20261202090507.1613331-4-maoyixie.tju@gmail.com>
In-Reply-To: <20261202090507.1613331-4-maoyixie.tju@gmail.com>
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

Maoyi Xie <maoyixie.tju@gmail.com> wrote:
> @@ -3449,6 +3449,9 @@ rtw89_phy_c2h_lps_rpt(struct rtw89_dev *rtwdev, str=
uct sk_buff *c2h, u32 len)
>         const __le16 *addr;
>         const u8 *info;
>=20
> +       if (c2h->len < sizeof(*c2h_rpt))
> +               return;
> +

Prefer unlikely(len < sizeof(*c2h_rpt))

Because validation is=20

   c2h->len >=3D len >=3D sizeof(*c2h_rpt)


>         /* elements size of BBCR/BBMCUCR/RFCR are 6/6/10 bytes respective=
ly */
>         cr_len =3D c2h_rpt->cnt_bbcr * 6 +
>                  c2h_rpt->cnt_bbmcucr * 6 +
> --
> 2.34.1

pw-bot: cr

