Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971335;
	b=Fcma23XDCog9VUCsC6VekcjfaxKr4sgxRYxazECZpw7yJ3ACIv/2YkzFhRJ9WNTiwHvr
	 JBnJCn3so2frVPgvx3mE6TU7XqZg+iU0d+w8f8hR5vcRbplXoVVpghPgl53mCg9Afwrmg
	 4Oeh6YHjwAE6boXrZgsCjyLfkZESsmr9PJ5n+5S1arzSR0kEe59QxMvd6/vAKkvqPie81
	 1B0XSt0JRx6B9NFA35B3QTkm/ceQPn9QZoM7XUXcpW+YIuda6uyYNuFMJrTyGIb9whBM3
	 xFiFS2EL8uW+Hy/f1PlacG9XXKJYGfhxrtrNe/j4FZ7L1eKm/TP01cFebHaErv/e2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971335;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=oXfV+DN9g5rAfQjNF2FRLfuH2Li0A6d+lHrduSjgOLg=;
	b=ssCRhYnYyhzhmy16IC/E1LQ87lpB8/UmEWmVUKY0pzWriNqTrWtodS2R3IgAggnFw09K
	 JPt0+vVwXD8v16lParAVmG3vr5HKC154/AJqv2j1KACGpTCwq+lnca0y0xjRZSktHnoAh
	 QyuR3VqgS2+jQzMZH4Dm61r2a+tarmxPeKfvuXq1qW2cs0GxHj8sBCewlUpRbHpW3u6md
	 zaAOuEql89Po8saKIh+soheqFRgVG2Gu+IVvSIpwLz8D4LwloGPbK4IY7Iuk9R+s0qy3r
	 H/QsRtyqmHsv5cVN1WLwytdP8NplL2/3gI2HVzN431qz+Meqd5TKLGFkEMcm5NlWoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EfwHiN7M;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73ABA606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 06:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73ABA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EfwHiN7M
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BB6g2tsD132018, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796971323; bh=oXfV+DN9g5rAfQjNF2FRLfuH2Li0A6d+lHrduSjgOLg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=EfwHiN7Ma2Uc/rwsE1HzWY6zg9z0ufjferlVHXsT5dl+0cp/e4a+ojYYP420L3Isf
	 S6ostxeEKkHM65Zw+GXYZ9GNZaR/XaFM3hC1Ht51eqX99xVZ7SgMzZQASDGjgvd5FV
	 slWHeDijHH14OxDt5jdN+hd2qLwibe5vqs5CgL1zxr+TgiU9uYkSrc7q8O8VcwWPwk
	 wGR2uO5SbG2v6Pz0cOdTQ1jebrnP3So/khr5Lp6C29hRcTdTKudBeM82m1sySCAuk4
	 CHR1x0rv8Jn2HIKdwkuDIxh4AmjfTa+ctvmBpl6lD9gDpZ/JHWIawifwpefg6Oda+6
	 M/YjG0+8WbIsw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BB6g2tsD132018
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 14:42:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 11 Dec 2026 14:42:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 14:42:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 11 Dec 2026 14:42:03 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Swapnil Shinde <shindeswapnil028@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: DeanKu <ku920601@realtek.com>
Subject: RE: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP
 coexistence on RTL8723D
Thread-Topic: [PATCH] wifi: rtw88: coex: improve Wi-Fi throughput and A2DP
 coexistence on RTL8723D
Thread-Index: AQHdhoeyCX+6eym4eky8eg5hRaJmNbdV2BGw//+emgCAAe4mIA==
Date: Fri, 11 Dec 2026 06:42:02 +0000
Message-ID: <a5c90df86a504391b59afd4b803c964e@realtek.com>
References: <20261207201514.33435-1-shindeswapnil028@gmail.com>
 <42667082cd4f4d1586b99281dbc23e55@realtek.com>
 <20261210090036.9497-1-shindeswapnil028@gmail.com>
In-Reply-To: <20261210090036.9497-1-shindeswapnil028@gmail.com>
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

// Copy Dean's rely from the (wrong) html thread.

DeanKu <ku920601@realtek.com> wrote:
> Swapnil Shinde <shindeswapnil028@gmail.com> wrote:
> > Hi Ping-Ke, DeanKu,
> >=20
> > Thank you for reviewing this and explaining how the beacon-locked cycle
> > works. I had misread byte 1 (0x08) as Wi-Fi's total airtime rather than
> > the WL-1 beacon window before an auto-ending BT slot and WL-2.
> >=20
> > That makes sense, and I will keep the TDMA slot changes out of tree.
> >=20
> > On stock rtw88, I still see two narrower issues on my RTL8723DE
> > (10ec:d723 / 0bda:b009):
> >=20
> > 1. With audio paused and Bluetooth connected (conn-idle), stock
> >    rtw_coex_action_bt_idle() keeps TDMA active rather than falling back
> >    to PTA-only, which cuts into throughput even while nothing is
> >    streaming.
> > 2. During active A2DP, stock picks 0x51 (no PS-Null) in
> >    rtw_coex_action_bt_a2dp(), and on my AP/earbuds that leads to low
> >    RX rates, stalls, and "failed to get tx report from firmware".
> >=20
> > If I collect whatever traces you'd want, would a narrower change on
> > either of those be worth looking at, or would you rather leave 8723D
> > coexistence as-is upstream?
>=20
> Hi, Shinde:
>=20
> Could I have some information about your user case?
>=20
> 1.	What is your platform? Ubuntu or?
> 2.	What is your A2DP device? Did you try another one=20
>=20
> I suspects the is BT keep inquiring in the background,=20
> The same situation happened several times before.
>=20
> If there is exactly issue existed, we will try to solve the issue.
> Thanks
>=20
> Hi, PK:
>=20
> Could you also provided the log capture script for Shinde ?
> Thanks
> Dean

Please use dump_btc-rtw88.sh to capture and share BT-coexistence log.

[1] https://github.com/pkshih/rtw/wiki/The-Realtek-WiFi-driver-notes#4-bt-c=
oexistence-problem





