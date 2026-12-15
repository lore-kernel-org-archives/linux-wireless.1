Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319710;
	b=DxZuJD5JlTqE/A+nGC33PBxpf7Fp1n+pVcdNEncf6tCj7Zie6HWWanVSntoJyUfs5Vtm
	 scpCKqPc2m5WPjVHBsr8YLOkZq7vIM8lQADSP50KSw+/gnoEi20+OeqdSp0qgPZzCaHba
	 Hqnmli0vtUXtdxsLAtlND9pCFaZkXBCbaScG2OqllGUeAd5fce+8ASa/wxgorZ4nVlSZn
	 ejU+FxRLeBiYwAIp7tZ8Fm79ujTaqR2JkMVU0DtHVBzkfyplwdI57JKrIeeuAZF2pOSyT
	 YZp/bGQMgSxOdoXqR/rsftdRQDgsr66m8ui3RQvCBV0Q9fDHv9gnu57iA92NXpv7mtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319710;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UqlcxnMcR8dpQqcpMrN6PFCLIAZ9gCpe/OfZI7C9WDg=;
	b=TUUhADNrhwS78X+9zUiejvHp5I0Z6S/4Mu/FDVdC8WvpbZaAbfAIpNP4Kj00xWZ2Rz7j
	 dx/TncSK9+4fqZIDH3XWaxvJ4J3HBjfUjPk/u4Enegnstjmpp3sGVAtHKEgg11bK2JXJW
	 gR7W0AR5Q5W6gqphsPuX6UCjNEdlug3149vtwYachSNHNC3BOd1BWbJ1wp2H+Q6AEDT93
	 ZobTurs7nkOc5UmWrOhVlOXPM9LlAS8Ufjj6rYcFm2mO8OynAZmsGP8aKeOeEyXS3H1Nz
	 F89O5lcMR6jrZa/dW1IftNvAx8JQXwubsMtptLCJZXoGbFgmmYODuyuyqQgQtlldhcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UJO5kM6x;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1877C606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 07:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1877C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UJO5kM6x
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BF7SOKg83809942, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797319705; bh=UqlcxnMcR8dpQqcpMrN6PFCLIAZ9gCpe/OfZI7C9WDg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=UJO5kM6xSd5/JCpLHmfFW1NPwJLHXYTd9Hu/FtiIlNZK4WtINwEckjN0Un/qchn6G
	 eT+++r4F4Po1N8yfesZAehsCSnFW02m5NMpcLWu3AzpwhSf1jVtx/0Nhlk3zZjVffc
	 fcjkKjrue7PIzMdCGf+iz8fzIdM8T6gx/fDvDo5uXSd0hc1dnbjqSyBRFgExJIe8uw
	 V7PwzoTUjR7516jNhyxoJiNf/lChDW9Y02wUwkGI4SlDiavb3SKZ1zW8DGNvkTekay
	 raOdyh6mq0lQR/0ps/SELfU1p4C7jRxMMWcN1UDshw3INrMFcJ919w7sMiqUtQsS3L
	 7nKYCIKciTEiA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BF7SOKg83809942
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 15:28:25 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:28:24 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:28:24 +0800
Received: from RTKEXHMBS03.realtek.com.tw ([::1]) by
 RTKEXHMBS03.realtek.com.tw ([fe80::8451:22aa:4043:1ecd%9]) with mapi id
 15.02.2562.058; Tue, 15 Dec 2026 15:28:24 +0800
From: Zong-Zhe Yang <kevin_yang@realtek.com>
To: Andrea Pesaresi <andreapesaresi82@gmail.com>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw89: chan: run RF calibration after a
 channel switch
Thread-Topic: [PATCH rtw-next] wifi: rtw89: chan: run RF calibration after a
 channel switch
Thread-Index: AQHdjChOcNvvtMKs1EmA/62Zry7rmLddsVLA
Date: Tue, 15 Dec 2026 07:28:24 +0000
Message-ID: <15ad76c6632e43f79122679f43e6886f@realtek.com>
References: <20261215000732.2212542-1-andreapesaresi82@gmail.com>
In-Reply-To: <20261215000732.2212542-1-andreapesaresi82@gmail.com>
Accept-Language: zh-TW, en-US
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

Andrea Pesaresi <andreapesaresi82@gmail.com> wrote:
>=20
> A station runs the RF calibration of its channel when it associates.
> When the AP moves the BSS with a channel switch announcement, mac80211
> reassigns the channel context of the link and rtw89 only sets the new
> channel, so the link keeps transmitting without a calibration for it.
>=20
> With an RTL8852CU following an AP from channel 100 to 36 and back to
> 100, both at 80 MHz, uplink TCP dropped from 734 to 105 Mbit/s and the
> AP received HE-MCS 1 instead of HE-MCS 9. It stayed so until the
> station reassociated. Running the calibration on the same association
> through the diag_rf debugfs entry brought it back to 634 Mbit/s and
> HE-MCS 9. A second client on another chipset kept its rate through the
> same channel switches.
>=20
> Run the RF calibration of the link once its channel context is
> reassigned, as on association.
>=20
> With this change the same channel switches leave uplink at 649 Mbit/s
> (638 before them) with HE-MCS 9, and the RF calibration history shows a
> new entry for channel 36 and for channel 100.
>=20
> Fixes: edba3f107844 ("wifi: rtw89: implement channel switch support")
> Signed-off-by: Andrea Pesaresi <andreapesaresi82@gmail.com>
> ---
>=20
> Notes:
>     Tested in station mode with the same change on the out-of-tree
>     morrownr/rtw89 driver and kernel 7.0, where
>     rtw89_chanctx_ops_reassign_vif() is the same as in rtw-next. On
>     rtw-next this patch is build tested only. A channel switch in AP mode
>     goes through the same function, but I did not test it.
>=20
>  drivers/net/wireless/realtek/rtw89/chan.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/net/wireless/realtek/rtw89/chan.c
> b/drivers/net/wireless/realtek/rtw89/chan.c
> index 6a4ea1c3f..9338f0598 100644
> --- a/drivers/net/wireless/realtek/rtw89/chan.c
> +++ b/drivers/net/wireless/realtek/rtw89/chan.c
> @@ -3546,5 +3546,7 @@ int rtw89_chanctx_ops_reassign_vif(struct
> rtw89_dev *rtwdev,
>=20
>         _rtw89_chan_update_punctured(rtwdev, rtwvif_link,
> &new_ctx->def);
>=20
> +       rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
> +

I prefer to invoke rfk from the caller in mac80211.c.

>         return 0;
>  }
> --
> 2.43.0

