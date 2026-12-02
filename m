Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177949;
	b=X4Wn8Osvo9ofdDCeb11ERJvEESrVSprLha4CJbLjA2Mfaf/kIf4iCvPMVAouDqajouJI
	 MYp+Z7f513TxjehSA6svtfBAEZqcA5sg7OEp4HgFTKI4BOEchSo5r21dg/36Fz+qxDuzJ
	 gcqyte6//M5VrCsmfgjcEd+2yvPDRk1CysslbgR6i4AOcLAvJDzUcxWQOVYlKGpfUwIh+
	 p+hj+uMtKdiIuaCALW5EhncTYIlsydNrU+wDaNpDR6wxysvHLh3J2ByTdYJTRdwoHHMdf
	 n0rcrgqaXWLyVeXMja22OCvzMoJl3Q12i4b7dY6gUVCKWcRztOaisyzHNr49nQpc+nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177949;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=M9dAZz2apJP7tSrEH7T4SAo617rkHZ9Ac8Fp7G9mSE8=;
	b=gGTPmWfIksqEGRRst6n/pPNiIuPU8qZgCySwpyouGOIz9gDZLBLmkvuuZntNuLtQwyDp
	 N8i+F/Q9xqqIosto9B/sFaktTTQ2VZNUBzwyVy3Bh+ckAM3ZiHm4J23JhtEbtCw6Q0h2D
	 ELPDseQNjELSk36iqkp2Pjh4meU861XrcayeW4n8sNZMwqZGjry25fHsgRs0sy2lytxTQ
	 29dB6wX6Tu49e1sedAjltxXBF2H2pNWd8IVfHGoyQL2Jrrt+li2OTrVL8R9m8gcDKT8HP
	 hEvtQE+7oTyxDdB6U8SDoMeTQXbJyU84SjE70InMQH3y78Rk/7n4KUn9ASq/cgxT8zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=S375CM1G;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F825606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 02:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F825606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=S375CM1G
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B22J0TJ0590316, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796177940; bh=M9dAZz2apJP7tSrEH7T4SAo617rkHZ9Ac8Fp7G9mSE8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=S375CM1G8zzBthnq/RTgwSHCITlk4yIrU9NyUytaoQMNzTJ5cB0EgskwuVvhF+fmP
	 LvDi+YBC6u5SpHJCQ5ZedDQf3ovo6VgHztJYi5gttqY/UQImKSTG5UR6Kq7ldaCzJa
	 DuJyfFkWl5oTNzWv695EVlP9xRSL45Sw6yU85wghEnHdxXQQgJRQKbrExV10BFxRi+
	 JwqyqitDUJggvhF6SUrwe49Em6nQBGbwIbOx3HeZ2NC180x8lDFu6uvRQmalp1Xnlw
	 a4zH77Ugq+EIH9NQDT3BE9AhfwuWxDP4ffcbrvHk52zZg7wzcvRkU3dcc0tbqgDIzb
	 7ZNFVs10JAhbA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B22J0TJ0590316
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 2 Dec 2026 10:19:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 10:19:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 2 Dec 2026 10:19:00 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
Subject: RE: [PATCH rtw-next v5 3/7] wifi: rtw88: correctly expose beamformee
 capabilities
Thread-Topic: [PATCH rtw-next v5 3/7] wifi: rtw88: correctly expose beamformee
 capabilities
Thread-Index: AQHdfplDUf0V9d98a0q61eBDdTGCtLdJCbTg
Date: Wed, 2 Dec 2026 02:19:00 +0000
Message-ID: <323b145c75714c6d9ac8671738188751@realtek.com>
References: <20261127180034.1058591-1-hjf3108@gmail.com>
 <20261127180034.1058591-4-hjf3108@gmail.com>
In-Reply-To: <20261127180034.1058591-4-hjf3108@gmail.com>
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
> Both SU and MU beamformee flags were set on every VHT chip,
> regardless of the chip limits bfer_su_max_num and bfer_mu_max_num.
> This is wrong when the chip does not support SU or MU beamformee.
>=20
> rtw_bf_assoc() also checks these flags. With an AP that is a MU
> beamformer, the MU flag makes it take the MU branch and return at
> bfer_mu_max_num, so a chip without MU support is never set up as a
> SU beamformee either.
>=20
> Make MU and SU capability flags each depend on the chip declared
> maximum instead of setting both flags together.
>=20
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


