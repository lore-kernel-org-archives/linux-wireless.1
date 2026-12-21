Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823043;
	b=xcfYb7QcGe1sv/T1kPTG+rIKqOSbDkZF+NidojjbyuYLNqinnqTN01xXuzbpFTw85orW
	 c1AkIvqeVoacocjZ8yTX1lo1ruGkaL+Jt651NdmJdKHwZbLhvUKbZHaMMGA3H2X38T17u
	 GJFfJcBRh0r9+BSZuGGq9hwbrHhdv+GvFcOoXn2XN3qL+ppg5ZrHY8TkNLH7G628Up4xs
	 qFWVTo3F96fX1A7B6btVOLQgXkX0EN9ERvIWMS8WrdETK1eK8bpjJ02t4MtQOG7DnBtNp
	 po1OjXrmn0W115QsI4/AlRRWYp5i3DjZYntpnrSSJ3Vc41nsF9Wk0D1Cl5sLMc8BUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823043;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gQU8peEQNpSelZq0mM4U+VV3nLVSg2jrSH83JkcGLwc=;
	b=izBXi3/b9516l2xcJ3yXqBy8EhPgo53qGgsPHTMNEaBMIlZGNWBobwbASPGdyDn1DR4A
	 P4OAVxDCWoo9W2/zv4Q4erFZg3jUROjxhnCpf/bKgx/HFee5hXlcvfDdzFDf8IDjuuBsw
	 DpOAlwppWWaIKrIz6dNO7I360iZq3pgFJQrIG01o55FPutj5CKMqhdyySAAcM7Zpbts5b
	 qIoXWhJTM49rIt3K0J+TyuOejfBfF+6Rk0eToyyH4X8xAU4nD9UVLfCf0KrZcXVDS8xcs
	 iq0hC/fZ8UtelPjoSXawppzvV37PAE2Jne1QYDO5EbuKCBGg+TLGOTe6lcgN6z4f0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SRMuqP1w;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19172606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19172606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SRMuqP1w
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL3HBoG4308343, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797823031; bh=gQU8peEQNpSelZq0mM4U+VV3nLVSg2jrSH83JkcGLwc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=SRMuqP1wyUtDUuRZG0DOfz0jTFPmND27K95mHYjGE1QJrvHYHRyvKno+2mPgjwCMD
	 shInn+IUMvchZe2TzopiyMFSEYQhw5jFP2jv01X/CThGqBX7rDEyL6tKSAYI541/rK
	 lpqb5HjJ3u8G6pyDIy0U7xGSMJU99zCf4u2CdMra98x6l7UWP8NXxqp/+7VLbAvKpn
	 x6hwtiMe0fx/o7IV2l7mGY0GQePZYMiFodQdN7SD0mLQFGOtD+/4spHUd+OKe1FHv/
	 OBp9ljlwQhCRipEO08cUfujE4tes0i630sXeHfkoN0eSYHnoOS+nEn2Bagihsk0d0W
	 4VeNzwEoFZcRA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL3HBoG4308343
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 11:17:11 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 11:17:11 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 11:17:11 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Syh-Xiong <1850029304@qq.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH] wifi: rtw88: Fix TOCTOU in rtw_bf_assoc()
Thread-Topic: [PATCH] wifi: rtw88: Fix TOCTOU in rtw_bf_assoc()
Thread-Index: AQHdkPRqepJxlWVjKk2sKlgvHyWUn7dmz4Eg
Date: Mon, 21 Dec 2026 03:17:11 +0000
Message-ID: <5005e7defe544a06b14c5c5614e6cf3b@realtek.com>
References: <tencent_967E9CCF15B7E41229399F713157A305E007@qq.com>
In-Reply-To: <tencent_967E9CCF15B7E41229399F713157A305E007@qq.com>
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


Syh-Xiong <1850029304@qq.com> wrote:
> rtw_bf_assoc() looks up the station entry with ieee80211_find_sta()
> under rcu_read_lock(), saves a pointer to the station's
> deflink.vht_cap, and then drops the RCU read lock before dereferencing
> vht_cap->cap. The station entry is RCU-protected and can be removed
> and freed concurrently, for example when the peer deauthenticates.
> There is therefore a time-of-check-to-time-of-use (TOCTOU) window

I have never heard about TOCTOU...=20

> between finding the station under RCU and reading its VHT capabilities
> after rcu_read_unlock(): the later access can be a use-after-free.

By the change log of the commit 8a1e2fd8e2da, it wants to avoid RCU
because of USB/SDIO. I think this commit log can be:

The sta's vht_cap should be protected by RCU, and the commit 8a1e2fd8e2da
reduces RCU region because USB/SDIO may sleep during IO. Make a local copy
to resolve issues.


>=20
> Fix this by copying the VHT capability field into a local variable
> while still inside the RCU read-side critical section, and using the
> local copy for the beamformer capability checks and the sounding
> dimension calculation after unlocking. This keeps the register
> accesses in rtw_chip_config_bfee() outside RCU, preserving the fix for
> sleeping USB/SDIO register access.
>=20
> Fixes: 8a1e2fd8e2da ("wifi: rtw88: Move register access from rtw_bf_assoc=
() outside the RCU")
>=20

No blank line.

> Signed-off-by: Syh-Xiong <1850029304@qq.com>

The changes of code look good to me.

---
pw-bot: cr


