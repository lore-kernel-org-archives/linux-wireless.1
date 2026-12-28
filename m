Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441595;
	b=XMea/sta8ABMc51ZGGq35fe1uKRi60k3/LrI5XjPj363PrK85XiuxO5v3sp3Q5q8SK10
	 fnrFdXDzU4DvihzxLBoUl1vjiGp7SSbATBChtrGCGmhEamUr7FDJhZU34vFJ//DIK2Bcn
	 jbKhkVj+GAtwnOdIHE2/6CXDS4s1ME+PY6jjX2XrkMI44Kiua6UOB9djFC14O8ODdznrX
	 lb+qEakaEqAxtKdW4bBAcPw7p7mBARk/hLxtvuCxiwS6b0pG+LnoEoPG8rewZvwxEmeK4
	 fW4qRVlcv/2ZWaxC66LlsRrnDGuFRsbUqlv4vP91svkC8I2n/Aivh99AmzCpw4DMI+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441595;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=euvpt8tSVJ5KtPJEZsfsQ+TJVUDcVSEFLQY6d3dO+fo=;
	b=A5wjlVNZb/GIMJq5sUmTvAMbCgEnFjnGloIVvNMQ4fdvgcJVgZHLvGvgoma9Y719XEtO
	 YOv0NbWBTkJq1ummm1CxclBNnu7lafWeIASMLNe4lcGcg+FL/tEAo/671dpAI4icAAk3r
	 N1RNf8HsgXsUTD3VlN0INxXZ1Re/Bu9A0swj2nymlGb6/zdUyfX838HCfNIdgUabQ4wmP
	 Pqs35gycLMD+fTR/4QZeSy7t/6qxNVWyiNOBrMe3omKq1rs+Tq5KzpLkazT9ooW3Zb0Tp
	 hXm+iwrJLAN/lZSrwIP51cokJFNXHH2H7fFsYJtWjhcQ2SApUkxBbH1YyK197Jp9QpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Q8c4V2Ay;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BC7606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 07:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Q8c4V2Ay
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BS76TXP02237275, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798441589; bh=euvpt8tSVJ5KtPJEZsfsQ+TJVUDcVSEFLQY6d3dO+fo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=Q8c4V2Ay33sOoPaYZP0kDmy2b6OVTLMcSZzlbR8ShOsdrD5GtxRmve7ekxkuwQSJP
	 8o+q6o8EIs7UV7bWZ0hXGLiuX9jv8m1nbAXbYg3nWgihplumPE1iJ1gnywT2YVVvZk
	 891Gr6RTpPLUu45iiTrpV9VLLrmBCMtfMNfpjlVfkj76MZxHrl3D0aWKGtX6K1o2U2
	 UhTKQRnY8jqE+69gnZ/2VolhTKSk0B1SeQzy4Mh/swikVwpCzVyg5MKcVfHwmVgiZw
	 RcMdMzjC8M5MjBnviG+WfPNOqZrhBkszbYEBtgXrfv2Mw7e914KzYorn00oUr18fkG
	 KXLZMERlB2o5A==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BS76TXP02237275
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 28 Dec 2026 15:06:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:06:30 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 15:06:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 28 Dec 2026 15:06:29 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Gwanyoung An <agy0304@gmail.com>
CC: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: usb: fix VO/VI TX failures on
 RTL8822BU in USB 3 mode
Thread-Topic: [PATCH rtw-next] wifi: rtw88: usb: fix VO/VI TX failures on
 RTL8822BU in USB 3 mode
Thread-Index: AQHdklw2PiqTf3ouZEq5lU0V9BQVJLdyDgRA
Date: Mon, 28 Dec 2026 07:06:29 +0000
Message-ID: <be64ad77f35a4594b4c297f2b8dd3f3a@realtek.com>
References: <20261222213345.49155-1-agy0304@gmail.com>
In-Reply-To: <20261222213345.49155-1-agy0304@gmail.com>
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

Gwanyoung An <agy0304@gmail.com> wrote:
> In USB 3 mode, best-effort traffic close to link capacity makes transfers
> on the VO/VI bulk OUT endpoint of RTL8822BU fail with -EPROTO. The
> endpoint then stays halted, so EF traffic and EAPOL frames are lost until
> the driver is reloaded, while best-effort traffic keeps working.
>=20
> When one endpoint has filled the shared TX pages of the chip and its next
> transfer is held back, transfers on another endpoint have to wait too. By
> default this does not work in USB 3 mode: the xHCI trace shows up to five
> USB Transaction Errors in a row, and the transfer fails after about
> 0.45 ms. In USB 2 mode such transfers do not fail.
>=20
> Realtek's driver sets bit 4 of register 0xFE5B before it powers on the
> MAC, if the chip is in USB 3 mode. With the bit set, these transfers wait
> and complete at the first attempt, without a transaction error. rtw88 doe=
s
> not set it, and the register reads 0x00. Set the bit in rtw_usb_setup(),
> which runs right before rtw_mac_power_on().
>=20
> I found no description of the bit. Realtek's header calls the register
> REG_USB_DMA_AGG_TO, a name that older chips use for an RX aggregation
> timeout, so RX was measured as well. The bit was switched on and off
> between runs of 4 seconds, at SuperSpeed in station mode on 5 GHz:
>=20
>                                     bit 4 off     bit 4 on
>   BE load, failed VO/VI transfers   79 / 320      0 / 320
>   EF load, failed BE transfers      125 / 1345    0 / 1366
>   slowest VO/VI transfer (BE load)  0.8 ms        25.5 ms
>   TX throughput                     17.4 MB/s     17.3 MB/s
>   RX throughput                     26.9 MB/s     27.3 MB/s
>   bytes per RX URB                  20439         20471
>=20
> Only RTL8822B is changed, because it is the only chip this was tested on.
>=20
> Claude Code (Claude Opus 5.6) was used to find the cause, to write this
> patch and its changelog, and to run the tests.
>=20
> Fixes: 315c23a64e99 ("wifi: rtw88: usb: Support USB 3 with RTL8822CU/RTL8=
822BU")
> Link: https://github.com/lwfinger/rtw88/issues/473
> Signed-off-by: Gwanyoung An <agy0304@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

> Could Realtek confirm what the bit does, and whether RTL8821C and RTL8822=
C
> need it too? Realtek's drivers set it for them as well.

I can't find people who wrote the code, but at least I confirmed it sets
under USB super speed as what this patch does.

	} else if (adapter->intf =3D=3D HALMAC_INTERFACE_USB) {
#if HALMAC_USB_SUPPORT
		if (HALMAC_REG_R8(REG_SYS_CFG2 + 3) =3D=3D 0x20)
			HALMAC_REG_W8(0xFE5B, HALMAC_REG_R8(0xFE5B) | BIT(4));
#endif
	}



