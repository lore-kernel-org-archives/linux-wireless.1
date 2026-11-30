Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003639;
	b=qmmGlACvCj0XlA8Eev0uh7xWdqd7fTUT4otiWAHs2qQVURDZqSVv0eulf+bA+FvTyuCq
	 SXnM2JfewXgi5CxvocN34vktXF/T91vugFejxF0zuThkbE4jo+hDsHScT2m1xa/ZnY33n
	 zozLUWoU/uRWEJ7cZWGQiHES/0K7mjoOv0rIosYif+p4/zXm/vP7qEFJx14w9ZixuSPd5
	 oZT9kwX5XWqr5FZIw5yd3uvzK86nI7caw3odEyIneMA2g7MYDK8gqe4hz3Ie4HzpMIWrl
	 tNPixvUF+x69FdzEGjMvYp5c93KH7/+3HIyKaCkkrWnrs7eq/DRg0ci64ANgAclwt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003639;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=M3vQd9hS7QhVUmEw905gIRuv9m/pm7joxAL/4QZjEtU=;
	b=lTMvOCO4OLkHzulukEDZaQN/zfdBBpZ/A7tVk751IDE18ANCnROhaDH0h9xBxl3B8hby
	 TlgeoJYLBVGMXwAgI8PS17VXDfNz/YlPColoYJI032FqKDOKIoeW+u8wSN8+mk9PGOi/W
	 25zoVKzZMVVfQ5TlyaqbgO7AGJq99qVb8S6wYfEBD5XkLYGFnUWxCN4FZCzK+DuFdZydw
	 IV+S3q9s/xIyn0jVNN5KE8X0tSeNCsUDuAAn3LSpP7yS+iKdyrKOOktIGpLwt77xSa3k5
	 JUhFfRFPWGcCyJ53H2fNIv4fkW1O4gfGsWJ9EtY6lhwZiT79JfilaCvefSr5VC/INqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="YhG5CPd/";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196A2606A32A
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 01:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196A2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=YhG5CPd/
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU1rSMb92969636, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796003608; bh=M3vQd9hS7QhVUmEw905gIRuv9m/pm7joxAL/4QZjEtU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=YhG5CPd/TgNx7hysa1ynEBMbQks7OY4xBlY5Wvjmmqj9s2VsrfJ5/HRX07iYs7cW9
	 ln+3X/0wkuRtgt/e053gnG32cBOeYvfV+u4a2N7smxgtbjE7e++9LGplhEG6LA4Noj
	 BwWm4tzCT9u2HuC9OWSmGnGo3129gySZcM5r2zlnNIuxcf5Els/aY/bnpoP2B1a6ze
	 CXyk+LgzW/Mhr8yZrmqQN96Zt+1eu6xKnZGzcBiz7cyL5YCIWlYYVFztvpERjJ0vbC
	 FIi6435Rjg2PHk8PKsDO2mdScOUHMBIH6fxOEfLsmbOwesfMF1oOlxit3Y0HlHWlFr
	 jqmPvOLeqMuHQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU1rSMb92969636
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 09:53:28 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:53:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:53:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 09:53:28 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mehmet Fide <mehmet.fide@gmail.com>, Shreyansh Khajanchi <hi@shreyan.sh>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, =?iso-8859-1?Q?Georg_M=FCller?=
	<georgmueller@gmx.net>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"mehmet.fide@screeningeagle.com" <mehmet.fide@screeningeagle.com>
Subject: RE: [PATCH] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Thread-Topic: [PATCH] wifi: rtl8xxxu: Enable AP mode for RTL8188EU
Thread-Index: AQHdaEhpWqRVzw+aqkmzkIP8D0CnC7cYm7VAgCbZtACAAcr9kIAABvrAgABdewCABGS3YA==
Date: Mon, 30 Nov 2026 01:53:27 +0000
Message-ID: <1a5381b8e1754298b634093ca05a4955@realtek.com>
References: <f8385f6638854ee58f9c7204208be49b@realtek.com>
 <20261127144412.1877968-1-mehmet.fide@gmail.com>
In-Reply-To: <20261127144412.1877968-1-mehmet.fide@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-1"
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


Mehmet Fide <mehmet.fide@gmail.com> wrote:
> Hi Ping-Ke,
>=20
> > > Do you think it is acceptable for normal use with these functions onl=
y?
> > > For me, it is fine to merge this patch, but don't want average users =
blame
> > > AP mode unusable.
>=20
> Not with this patch alone. It sends 0 to 8 beacons in 20 s instead of
> about 200, so a phone or laptop that scans passively hardly sees the
> network, and in my runs a client in power save never dozed. With the
> two beacon fixes from Georg's series (REG_MBID_NUM and the TBTT hold
> time) there is a beacon at every TBTT, and a home user then gets:
>=20
> - a working network, open or WPA2, for clients that stay awake
> - slow links: 0.6 to 14 Mbit/s TCP. rtl8xxxu fixes the initial gain
>   at 0x1e and has no DIG, so 62 to 73 % of the frames to the 8188e
>   are retries; with 0x2a to 0x3a the same links do 25 to 40 Mbit/s.
>   Station mode has the same problem today
> - a sleeping client, such as a phone with its screen off, may not get
>   its unicast frames, as delivery follows the frozen DTIM count: in 3
>   of 16 runs none of 20 pings arrived
> - a sleeping client misses broadcasts, so ARP and mDNS (printer or
>   cast discovery) toward it can fail. rtw88 APs have the same gap
> - "Failed to read beacon valid bit" in the kernel log
>=20
> The sleeping clients were rtw88 clients in power save; phones were not
> tested. So I would call it usable once the beacon fixes are in, with
> these limits in the commit message and a DIG as a follow-up patch.

Thanks for the detail test.

>=20
> > Can you pick this patch with modified commit messages to your patchset
> > after it becomes PATCH (not RFC)?
>=20
> Yes. It will be the last patch of the series, after the beacon and
> macid fixes, with Shreyansh as the author, the limits above in the
> commit message, and max_macid_num 64 as Bitterblue pointed out.

As I see this is existing in Georg's patchset, I'd mark this as Superseded.=
=20

pw-bot: Superseded


