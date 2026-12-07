Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622448;
	b=mTEdXZKr/IEoUZR1iqnBgTHyx3VcHhBIsJn2VVtm8H62sXBCgp0Kn6CDIJTuXRrhDs9F
	 qy13r8RUxiuaQ02IzRvBBRmeLpH+tJ27y7gVeivZv7w7UW6IOdG+07tIOYe/keUQDJNjH
	 OD7NELFHQ6dm5dwPBSZgonUSSDKObyJKmiueoRNblVVwL5u5IIDLzVXIbS2xiHoetqxzc
	 ey4SrWSIyJo3UYPwZ8wSDr3HwQaJiRG86+J+ouVf+xI9soLp/klzltHe5zILgjDSyyMKm
	 7zekyPRAMmvHuxNLmugU5THTOy9bsJIbCVRYv8sYlVC3vRJe0p9kMDm078sx7OL6VQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622448;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=qg2+lH3uzG8icO5ThTfb/TToMX5raumCbgow/VBpDKU=;
	b=MVL6MfInNUDFixoKUnuY7cqBjcqo+VsCblBxaVbx5yzu/Vs6KAOZPnsyS/foh9uE+cSx
	 tTM8difvjWaeZA4/ptPQAxml0fm+iNjONlxtMnB1bKFmjgYrtl5qUxOY/NMh7OAUv6x3+
	 3UwnZJ0ygvkxmgbYoZMW8gLkN4bBxLvkGfpHbqgkGTcyzwjktJ1H1tfTaAd3lwLyAEULM
	 0sUv/3yMy6abSOurW9Vd71tqcS7ZkYr7lUaVLYZI7bSh+KDJPGtsME4Dt2zgd5POqULi7
	 jHiF4ZsBUdo3s+R4HGb6PAt082xldU0rO1ObwMMJ0O3Ae97V9m7c4IOp9RsPJI9mBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=AhvEPkdJ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A153C606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 05:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A153C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=AhvEPkdJ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B75lMe35674709, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796622442; bh=qg2+lH3uzG8icO5ThTfb/TToMX5raumCbgow/VBpDKU=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=AhvEPkdJn9Z6sf9Me0UHtqezJQ3eRgxA4T9v7kHbOwlOq25LhGYtB7OHzNlb3sjN2
	 Pqdi0Ci1W43Ptb58/Uqg8G4NjNVoZxyLwpXW0pFpyduVvX90FHtjNIutIjdYf1HivL
	 nFkBrfmP7qIuNGJud+lu8eI4Ro1fEXgZvTXfHLXQcxH5Qq2pmAPnWxiEjH1VeP9C/5
	 XfLOwIV95bDNkB2j+ZWg4nmff8CCghdGtJUOMcOiOZMArgDC343EYzr3+n2jMFEl4c
	 lNjXobnFV2yVgsIyvpSKuVvGNWTbIw3pYUm3xXewfYxvI2UVph+3jTORMf2EwoNmEv
	 USsLkLTVqDBXg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B75lMe35674709
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 13:47:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 13:47:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 13:47:22 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ho Jie Feng <hjf3108@gmail.com>
CC: Jes Sorensen <Jes.Sorensen@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtl8xxxu: Advertise RX STBC
Thread-Topic: [PATCH rtw-next] wifi: rtl8xxxu: Advertise RX STBC
Thread-Index: AQHdhgRIJM74Z9oQvEinb8VnWLFYObdRDy0g
Date: Mon, 7 Dec 2026 05:47:22 +0000
Message-ID: <a032559579ea40e4a94fe962e4bee2e3@realtek.com>
References: <20261207043311.618844-1-hjf3108@gmail.com>
In-Reply-To: <20261207043311.618844-1-hjf3108@gmail.com>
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
> The vendor drivers support RX STBC for all the chips.

I looked up the vendor driver on my hand, but I can't find the info
about RTL8723A and RTL8192C. Could you share or confirm that?

Ping-Ke

