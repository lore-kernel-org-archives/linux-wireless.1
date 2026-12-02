Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178268;
	b=uKfQ4+/36dydAnpd6KWr18TBvt1+0H2MzuLEIa5uBI8N1/nszbHPi5D11loe04KKa8lI
	 5rP0hwTxO24lsPgQ4cUgqmpruEafNKKucd8BzFp1lsP2J2lmjBEExFDJqRtyfLfry415t
	 PxnLWC5xXtx3g6Ani6fI7e4s7pUP+NaHqgDdCjOIYLCH4eyCBme35XphS/qMa6ouxLNNZ
	 e1Y3mTBB15HZ0Lg3Wi8KcdxGRJXjsjls50RcR5SLTH9jfvMy7/uIhNzTx4EFGuza/3t/T
	 cA9isIKxamTMpUZ+Pf8PBnzHRWRDcU/nTu7xvYqvr0M/3ZCmUuwLpnne6hw/4HFaxSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178268;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vNol+lluHbNCCibPcN5Olh6HnKWaT9qG97CPWZJhWtA=;
	b=32UY1aVrOpq/SA6U5stnrp6EHQNv7hjR8r2g+UT4t5jsUUe30vlXXrG8+NB9zAS69QJS
	 sKiqXWWyzlfbyeokupF0fY2BOwO0zidOmqjIf4IHSWR86MnvZBPync6vV0YpVYXaMhVEI
	 3l4thz3CXVp3ZFthP94TjmCk+dMEm2uv0aG/d9SGkqlgCzt0fv8imolOdTvzL7arJ5Sjk
	 +IwLtYPWMtgBjOIlESc8zg7Neb17IitjmI2D2qcCnUoOdc+R5sIG6RNHIh5RXEitXXPHt
	 RoOzc6HHrz6O2h6AuXqghWNBqOuokjSngBqSKLTh2KOTsB7JHaO4vSjy4l34o61mAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DzWiL8kp;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FEE606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DzWiL8kp
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B22OHuxC592843, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796178257; bh=vNol+lluHbNCCibPcN5Olh6HnKWaT9qG97CPWZJhWtA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=DzWiL8kpw+v5nwoyzyv9DWzwMxOLpCl54mlr8HHOlV9INDN02hzVSYZ2kjfDMuyVR
	 pRjw924vGk1tX1VPsK3cMFlmGLf/jaTK1XqKPLvmjfr2zdJ3IPGgDzMM5ZvUN0vX+0
	 KP4L1IxskCTTKqm09Ydp2xE/EpCqfk4GkVJ9CDWEQTiJ6oXLPW6XRXlJQF+CvyuWTo
	 hncI9TZab1G/B5Z54w42tNIsGeaYMue/StgPnLe3YZwqwWlGhNQklnnBypNXhFkpWD
	 jKi4HXNuSg4Dy2GbEKBcszU+/nyxzfkLZnioIwKBERgnCTeY8M3Lx7NTl+drLZyu7c
	 1MFr3N+EtpUCw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B22OHuxC592843
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:24:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:24:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:24:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v5 4/7] wifi: rtw88: 88xxa: receive VHT SU
 beamformed transmissions
Thread-Topic: [PATCH rtw-next v5 4/7] wifi: rtw88: 88xxa: receive VHT SU
 beamformed transmissions
Thread-Index: AQHdfplGF/ldIntjT0iA/CIxyzhPN7dJCsmA
Date: Wed, 2 Dec 2026 02:24:17 +0000
Message-ID: <0647984238ad45769907a1f52381e26d@realtek.com>
References: <20261127180034.1058591-1-hjf3108@gmail.com>
 <20261127180034.1058591-5-hjf3108@gmail.com>
In-Reply-To: <20261127180034.1058591-5-hjf3108@gmail.com>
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
> RTL8812A, RTL8821A and RTL8814A can be a VHT SU beamformee, but they
> have no config_bfee callback and bfer_su_max_num is 0, so
> rtw_bf_assoc() never sets them up.
>=20
> This adds the SU beamformee setup for these chips, for up to two
> beamformers. This is done by enabling sounding to the AP and
> setting the correct CSI report parameters.
>=20
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

A small nit. Otherwise,=20

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

[...]

> +void rtw88xxa_bf_config_bfee(struct rtw_dev *rtwdev, struct rtw_vif *vif=
,
> +                            struct rtw_bfee *bfee, bool enable)
> +{
> +       static const u32 csi_rpt_regs[] =3D {
> +               REG_TX_CSI_RPT_PARAM_BW20,
> +               REG_TX_CSI_RPT_PARAM_BW40,
> +               REG_TX_CSI_RPT_PARAM_BW80,
> +       };
> +       struct rtw_bf_info *bf_info =3D &rtwdev->bf_info;

(move below here to be X'mas order)

> +       u8 nc_index =3D rtwdev->efuse.hw_cap.nss - 1;
> +       u8 nr_index =3D 1, grouping =3D 0, codebookinfo =3D 1, coefficien=
tsize =3D 0;

reverse X'mas order.=20


> +       u8 slot =3D bfee->su_reg_index;
> +       u32 addr_bfer_info;
> +       u32 csi_param;
> +       int i;
> +

pw-bot: cr


