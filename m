Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365154;
	b=axdVJVAUfrJp5BBJSN7c2/504yO8vL4dbFcVVFu8sHnegpzX82wbuis7DfoZzkpsEehs
	 fdjPRWppvgqo4fPG56APuNqWPYikLHCzouocpkQsMmeL0lzY9tbUc89QzZIpBkbbgnE3b
	 KNYY8PMEUHlIPUD0WUHLuWCT2xH0g0S0nZANwB8NhPbR4B6Rdg6MUqMcevjBLeHqNgHgy
	 Xqif/Ld3UI77IlJt0Hz3aUUaunCXQdWkkaMxGo0CTCrwJvM3ZuTVsUT7A/XE/AtmvNAZ+
	 LUWwUsfEsKkimf43b927jc/ZX6gwV7k6bV1BK+u71/TrO7YF085kC9ubMEOtMZ5MtnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365154;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=/wY1Lu5zp9Ng/k2NzUJjmKrA9iJbAlKCTaaQ0aqaPxU=;
	b=qEQW+t8c04scPVPTDYOuzEEC+DEtTilYzsb0WPB1rOT9/cYWa7OnXVmkgKj9EDP6w1UP
	 QvryPzVzniqckwzdqON+tW/y8KixdCyuSnyLqRuZ6WMzi7z1Zm11qBMgJV6YKqHoTP49z
	 xxD3i1bxYI7HKxx1LIZ8h+kx+vcL89SnSzIUgnzXUOlx7ijxsw8t43Ws9UIAmpfHb/9lI
	 ELVMKWrbLdpt1ZjraYgW8bdje1UrBYOVNp4ZImSH7mJx5SfM2cFn48KpZVO0E2CEvi4DJ
	 GKd36Q1iYtyFrjBRZzUEl3FavhtXaP23Xs36oBkEbGgTNwpHg8jRqNocKhWKCtItRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rxoNs4bn;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55AD606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 06:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rxoNs4bn
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B46J1Jv82580312, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796365141; bh=/wY1Lu5zp9Ng/k2NzUJjmKrA9iJbAlKCTaaQ0aqaPxU=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=rxoNs4bnULoCrCsV1NzqchntebroxAJwmpBMFU1WVxTvjJ0YR3LWk/OP/22f1eTZ4
	 Gt7cQAyBiK5vgVRLolbCJUu7Bkf5Yc39CxerWqcN2EGPT34Vgb1ICzfNtv3du2COP5
	 jdEaE8cBWsytHZaQlF4RbST6QSO24QH4rgiEOH+SdHsQkipC8QPsG2eb1YAH8FUa8f
	 m3onsRpRUUnba+47gn1NAbAkK2pCJ5A23gEepgGbLxWL/FISji4+JCK7WkHDT3owsB
	 BXBCCbqHwvs9yiy8dS2uevX9Evg3RLtAv38YhcFdu0qI/aWkifxVWrj3/mUyR6TnTm
	 8kl02DdP3ZuVw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B46J1Jv82580312
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 14:19:01 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 14:19:02 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 14:19:01 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 14:18:56 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: <linux-wireless@vger.kernel.org>, Bitterblue Smith
	<rtl8821cerfe2@gmail.com>, Luka Gejak <luka.gejak@linux.dev>, Ho Jie Feng
	<hjf3108@gmail.com>
Subject: Re: [PATCH rtw-next v7 1/7] wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
In-Reply-To: <20261202172503.1699801-2-hjf3108@gmail.com>
References: <20261202172503.1699801-1-hjf3108@gmail.com> <20261202172503.1699801-2-hjf3108@gmail.com>
Message-ID: <818a0805-a221-4762-9c4a-f20a770070d2@RTKEXHMBS05.realtek.com.tw>
Date: Fri, 4 Dec 2026 14:18:56 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Ho Jie Feng <hjf3108@gmail.com> wrote:

> 8812a and 8814a support HT STBC, enable it. Previously, only
> VHT TX STBC was advertised, this patch enables STBC for HT too.
> 
> 8822c will lose reporting TX STBC capability if efuse reports
> only 1 path, but this is correct, since in that case it doesn't
> actually support STBC.
> 
> Tested on RTL8812AU with an HT only AP, HT STBC packets were
> captured in monitor mode.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

7 patch(es) applied to rtw-next branch of rtw.git, thanks.

183000091a01 wifi: rtw88: 8812a, 8814a: enable STBC for HT transmissions
77e58a56d007 wifi: rtw88: skip the dynamic CSI rate without a cfg_csi_rate op
d49f8ee517f9 wifi: rtw88: correctly expose beamformee capabilities
57bde188517b wifi: rtw88: 88xxa: receive VHT SU beamformed transmissions
cc1bb4a6c1e0 wifi: rtw88: prepare frequency-offset correction for more chips
59f7888c5e7c wifi: rtw88: 88xxa: correct carrier-frequency offset
48fcf5dc0e4b wifi: rtw88: 8812a, 8821a: respect peer A-MPDU size limits

---
https://github.com/pkshih/rtw.git

