Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447425;
	b=2mk2eCybEYkjU5e6/4cEm+nziSjac30QW25cAvmYW8hE9o6zdG9dpCxRP5xNvn1IxNCH
	 XiH8bnfwbH88qBTM3DuceY6pgdxCoM5EVstJJzskfyEwHgf+flAfxmmNw5TW87wecZ6vP
	 xPKf+a0+rRMufUrRnpWl+Y4I2+nnuDBg2pyoN+P4VtzY0CACdlf0LLEzn1+pkAI5uIlcQ
	 oXXzVrtH/iq6kl5aYA83HaWIGZ74Bg4d512wqOZqB+KbheFGLGz6sF1VUACcbnKpfRpPx
	 ww+cY58EqY5aKlrVr4kbhXbda3NiKH5z1hFsOO3IaEiDelbp1bBfZR1IxJVK4iCcEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447425;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=smwbhNfTpTpGWGeNx++LZRLI4sLeg651mIUR2XAHZzc=;
	b=McGSgZt5Q3ZIoMa5ULQFs7ADJxw8OCvwWIvwiOB37obYEU5BoFQYroPwFYpbA+5ylnLP
	 oHdnexii9BquJOOsh24IxpRLs5UcRUq4P1jQbiwkTE0rgzQx8rjHFkm6Dk1sgNNGxJExh
	 5+tiaZx1CbjyPg81aW+xBLVRLLXPWLrgahq5wjPpgVhFFAHXeEE5KixC7VclWNCeMpLGj
	 PXkSSqZMa7Xo8YVymcswc8gXPKecJOniy1SVDZt5ja2okAEuVYKTK7F9ZDUk7GTOyimuQ
	 8DgdySH4i7Ti5EW8x5rbBaqLdBA/gMxlHWm6A1YaRzSjsPmDYnL2DcBztaDpAcamhhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=XNB0W87N;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F34A606A68B
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F34A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=XNB0W87N
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS8hfZM32295378, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798447421; bh=smwbhNfTpTpGWGeNx++LZRLI4sLeg651mIUR2XAHZzc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=XNB0W87Nk8OlJH0EihPjsdQKylz90DIwQdPmO61AHZSEJwRDBozqQetdb6eZFa49+
	 sU3zPZhHI3VTMeI4sEiuA/cc3YMDcoU8veiFCiu+gyJtRgsIoXlPYIPyi8SH1RW1xj
	 xlDmvCW46wDmK9JLIU9FpMJdHwGeTSapWG6AEF18oIZWw3ozcNb5Z4QSamqV00fPFr
	 ZnYMEYK/rgWfI6TvcbtlbtG/sxl1Wjb2Ts/b4ZiWmFMVWoSdIQAZGG56CU5hc60/cv
	 ZS1zIhAS7siYVoyF/2UDJZ4ppr2nLqP8rNm3qYyoNkyMJM+aBELbP7He4HvK3SZSfu
	 UBSYaDtzpp+Jg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS8hfZM32295378
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 16:43:41 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 16:43:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 16:43:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 16:43:40 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: G1en-114 <1328216639@qq.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw89: don't return an error after
 reporting scan completion
Thread-Topic: [PATCH rtw-next] wifi: rtw89: don't return an error after
 reporting scan completion
Thread-Index: AQHdk6c7JLcIBzYNFEyOl/Jxmwimf7dyJydg
Date: Mon, 28 Dec 2026 08:43:40 +0000
Message-ID: <5e27ae584c204425ac99d22c9d9e9f6f@realtek.com>
References: <tencent_FC6D014AD7E21F922716693D743059FE2809@qq.com>
In-Reply-To: <tencent_FC6D014AD7E21F922716693D743059FE2809@qq.com>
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

G1en-114 <1328216639@qq.com> wrote:
> When rtw89_hw_scan_offload() fails to start a scan, rtw89_ops_hw_scan()
> calls rtw89_hw_scan_abort(), which reports ieee80211_scan_completed(),
> and then also returns the error. mac80211 drops local->scan_req on any
> non-zero return value, so the queued completion later finds no scan
> request and triggers:
>=20
>   rtw89_8852ce 0000:04:00.0: rtw89_hw_scan_offload failed ret 1
>   rtw89_8852ce 0000:04:00.0: HW scan failed with status: 1
>   WARNING: net/mac80211/scan.c:468 at __ieee80211_scan_completed+0x2f8/0x=
360 [mac80211]
>   Workqueue: events_unbound cfg80211_wiphy_work [cfg80211]
>   Call Trace:
>    ieee80211_scan_work+0x152/0x680 [mac80211]
>    cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]
>=20
> This happens when a scan is requested while SER is in progress. In that
> case rtw89_h2c_tx_and_wait() returns 1, which mac80211 also interprets
> as a request to fall back to software scan.
>=20
> The scan has already been reported as aborted at this point, so return 0.
>=20
> Tested on RTL8852CE by requesting scans in a loop while the firmware kept
> restarting. In both runs 15 scans failed to start: the unpatched driver
> triggered the warning 11 times, the patched one never did.
>=20
> The issue was located and the fix prepared with the help of an AI tool.
> I reviewed the change and ran the tests above.
>=20
> Fixes: 895907779752 ("rtw89: 8852a: add ieee80211_ops::hw_scan")
> Signed-off-by: G1en-114 <1328216639@qq.com>

Please use your real name. Though you use LLM to generate this patch.

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

> ---
>  drivers/net/wireless/realtek/rtw89/mac80211.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c
> b/drivers/net/wireless/realtek/rtw89/mac80211.c
> index aea0627..98cb1cb 100644
> --- a/drivers/net/wireless/realtek/rtw89/mac80211.c
> +++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
> @@ -1354,11 +1354,14 @@ static int rtw89_ops_hw_scan(struct ieee80211_hw =
*hw, struct ieee80211_vif
> *vif,
>=20
>         ret =3D rtw89_hw_scan_offload(rtwdev, rtwvif_link, true);
>         if (ret) {
> -               rtw89_hw_scan_abort(rtwdev, rtwvif_link);
>                 rtw89_err(rtwdev, "HW scan failed with status: %d\n", ret=
);
> +               /* This reports ieee80211_scan_completed(), so don't retu=
rn

First line of block comment should be empty.

> +                * an error for the same scan request.
> +                */
> +               rtw89_hw_scan_abort(rtwdev, rtwvif_link);

How not keeping original place?

>         }
>=20
> -       return ret;
> +       return 0;
>  }
>=20
>  static void rtw89_ops_cancel_hw_scan(struct ieee80211_hw *hw,
> --
> 2.56.1

pw-bot: cr


