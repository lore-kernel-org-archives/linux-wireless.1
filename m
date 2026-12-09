Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784010;
	b=f4T+GorlDiDA/aA1/qj0uzoOP0EYsk+ahQy5scbrSK90UYi1exeEvm4IiX7gYO7Gl1A0
	 sb/+YmX2p1C2on67tlYeBRsbYedEHw3IIKRnUBz8n1fFreI/XFO90RI0loxFpFxyAdowo
	 pq3mk6Go4Ch42YsIbVY8kzyQlyfKT7rBP31FsMZUyRq3ECKlu7Leo5EeoHEjusOJdsoJM
	 N8Wlwh2EKV3eC0Bqvpva4xphCQ2Ypck/3uGVMaXA2v7r4vWZ9y9T27/5M+TDoSuFezWr1
	 aShl6uOfDzKjloivl2Aixelxo7G6ULAy0KhzPT0QHxf2tgY8ecsehmUmuimuip2cvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784010;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NyVY45+xMeZl25P2dg+U4dYZcinVEnCSgSFDFPgh+ZM=;
	b=S/9whLinSganitkxVIjh9AxAT34801OGBBFtpjtML6maQ5ELp5EI15EQFi2bmqFa52Yu
	 M4Yqwb1IQJQu5AWDm6LKQSLCzlX6pCnx4LO/B2zlQQEU2cjFtIMqr0GbQQEvvgW7QhjfO
	 36VEYCHOObUctGZ4TBOeuAAAT8Y+Nr8+TnTsc5bxyWexH9ECffiZEHYsE2nJAU9Qn5mdS
	 IsmF+CDRkAXQfJVc86qBs8PEMk/BUzQrw5YBB8a5fiRFVEW1KIr+H8+1+K00K7CH34GuJ
	 Af6KdQIiBysiUEOOgbSZY9gSOUEQ6FwRSb1h0IMvMD1/ZIdssVaS0+ZxaHe+pqq7glA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V3cY1qOi;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962BB606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 02:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=V3cY1qOi
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B92dn4Z32419517, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796783989; bh=NyVY45+xMeZl25P2dg+U4dYZcinVEnCSgSFDFPgh+ZM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=V3cY1qOiGIpGqsm4uHE7jyJXFMkLlYZ9fZVZF/jaMkl2Qx61fJht7e18OP+/JRk/+
	 DIbO5bsmWP+bDaUkemZENHGvuRZTfMDquy16kc+N06eQdjIyGAxbp3/wcv7YeFLJX7
	 R9iPWJ02vEJ1/HamJr9pCez1Y8ArS7gGegl7uL1T7r/JCLXVmOUHJEGTbkjYZNfY1U
	 8k2PSoOy36aLpXbPrSi4VfFH00iZ03xsQIhXX74D4/OJe09ftpslwmqde0ODgISgY+
	 h7HnmoauedWWkKBC0Bxk59Vrkt5YWPxC0N2CDIX7nOl0HFsbXvslHgj/TN5mEKxIop
	 W+m5YTMSjYRbg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B92dn4Z32419517
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 10:39:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 10:39:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 10:39:49 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Bob Beckett <bob.beckett@collabora.com>
CC: Luka Gejak <luka.gejak@linux.dev>, Bernie Huang <phhuang@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, "matthew.leach@collabora.com"
	<matthew.leach@collabora.com>, "kernel@collabora.com" <kernel@collabora.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to leave
 crypto to mac80211
Thread-Topic: [PATCH rtw-next 3/3] wifi: rtw88: add a module parameter to
 leave crypto to mac80211
Thread-Index: AQHdg2LpmN0bteMhSE6vwmV7jsgFu7dMfhsggAZvSwCAARTvoA==
Date: Wed, 9 Dec 2026 02:39:49 +0000
Message-ID: <3cc5135f8fb74dc19eb8ae648830516f@realtek.com>
References: <20261203-bob-rtw-next-pn-guard-v1-0-49f5fb2b7473@collabora.com>
 <20261203-bob-rtw-next-pn-guard-v1-3-49f5fb2b7473@collabora.com>
 <2f87b62e747e4d478511152841f99fb9@realtek.com>
 <20261208175418.1256749-3-bob.beckett@collabora.com>
In-Reply-To: <20261208175418.1256749-3-bob.beckett@collabora.com>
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

Bob Beckett <bob.beckett@collabora.com> wrote:
> Hi Ping-Ke,
>=20
> On Fri, Dec 04, 2026 at 07:42:21AM +0000, Ping-Ke Shih wrote:
> > Robert Beckett <bob.beckett@collabora.com> wrote:
> > > +module_param_named(sw_crypto, rtw_sw_crypto, bool, 0644);
> >
> > The module parameter is deprecated and discouraged API. Please avoid th=
is.
> > For debug purpose, adding a debugfs entry might be a possible way.
>=20
> Thanks for looking. I understand the general preference, but I'd like to
> make the case for keeping this one as a module parameter.
>=20
> It isn't meant as a debug knob. It is a workaround for users whose
> device gets the MIC verdict wrong. With a deliberately wrong key
> installed, the RTL8822CE still reported a few percent of the MPDUs deep
> into long A-MPDUs (from about the 3rd-7th MPDU on) as decrypted without
> error. Patches 1 and 2 keep such frames from poisoning the replay
> counter, but they can only judge the CCMP header: a frame with a
> plausible PN and a corrupted payload is still passed up as valid. Having
> mac80211 check every MIC closes that, at about a third of a core at
> 600 Mbit/s on the Deck, with no throughput loss.

It looks like you are debugging the symptom with users, right?
If the issue gets resolved, is it still needed?

>=20
> The users who need it would set it in modprobe.d, and many distributions
> build without debugfs or don't mount it, so a debugfs entry would not be
> available to most of them. There is also precedent in Realtek's own
> drivers: rtlwifi has swenc in rtl8188ee, rtl8192ce, rtl8192cu and
> others, and iwlwifi (swcrypto), ath5k/ath9k (nohwcrypt), b43, p54 and
> rt2x00 have the same switch.

I think these module parameters were added many years ago, currently
we don't suggest this way. If you see the check of NAPI [1], the
module_param is highlighted.=20

If debugfs isn't suitable, maybe sysfs?

[1] https://patchwork.kernel.org/project/linux-wireless/patch/20261208-bob-=
rtw-next-pn-guard-v2-3-8bf529dfa26f@collabora.com/

>=20
> In v2 it is read-only after load (0444), as Luka asked, so it is the
> same as rtlwifi's swenc. If you'd still rather not take it, I can drop
> patch 3 and resend the first two on their own.

The rtlwifi is old driver for me...=20

I'd not take module_param. Please drop it.=20

Ping-Ke=20

