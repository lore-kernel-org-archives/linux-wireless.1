Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288730;
	b=hS68AM/ocG4F24Z048/K8RH5IQavQIceuajW/oFSLcWBzMeRf75RLsekM3JBRn3hgGyo
	 Fm9b01QEbaORmp+kWzu0rLHyPaCgcUllNKwpPZUpKgjQWbUWyNcg85nsmnHrbMb8LYpLW
	 aEpbDQ5p9n8HwBuCLFkwEOhHBuhoKlGoN2y3lG3LcnGY8p+3zdIsKPUTY2UZ606iUSsYe
	 95d42BecPdrtrzPA+yQO7sIfmZTGm6BwYdILLrhu4OnZyg7BSiutPlg5voMjsOEZyJkH2
	 LcW9A9kSj7yODX/e4juP04+hcDt3hdNVO6GCCq5Fr1K19PSdC8UwNwrlUURZspwrjFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288730;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Gc8Ojah2XOQivKuWF3vw14DS2rC2ADPWWweoaK96xt4=;
	b=bGltNEqnh2Zku4EWXukj+2cZzy1HXSdeLEcVE0FFkhY4o6PRQO8sdNNNVZpLyZJvsDx2
	 7xoD0tNj8tqZzWaBQv0F8FsJ3WcPl71imTaQgkmBS7kI6Nw6aSBYhKHJfx+OfNMwMQlkL
	 2g1yVxfUO6XbiBSveA/algH+bjiJLqmqUcjJxUmq6JMKTLh/Rdq3jylZdu7eZbQ9J8mvl
	 D+L38ozm7N26bI4PZt03DM2U3RHjyj8p4zjy5o6h73YkBJixW/hM4OmfvbiCFGbukm4K6
	 eBWnrbOxaUymdu4qsq7qibtQ2mYKrQKQVZIVv1UQB+DWK80si2kJIDY6V7olPt6mwHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QCW3w7g8;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480FC606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QCW3w7g8
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B395PWg81781993, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796288726; bh=Gc8Ojah2XOQivKuWF3vw14DS2rC2ADPWWweoaK96xt4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=QCW3w7g8GJlpv7ZxM4r4kRQbs8lojAMtHT0jWfepum3Q9AVtoZueIgxMV3VgT+K+C
	 dlDjBEYLzLw5O2Hfh7MdDimewWV/LnCv31FD1kq0REL1UZWHhlOqZ3Ab3yDGwMkjrv
	 2Npi0scWvsgfSR387J090dqMX0eUXyCezRWob0XgWmrjRlvcIXkYZ9kU9yun9VW/w/
	 /PYdGtFIZ3ru4QNxyjYg25ZVq561giIy0VIHFn+QCwGeS1KByd8oYwGwNVeblPk18M
	 6zhCeLJFNlVgR6f9TYWsTJvdavffHeuQ+gS03vuok8XDS9YtNvJeJpywdkx7wd7rkg
	 xv8EZ/SyyTfHw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B395PWg81781993
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 17:05:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 17:05:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 17:05:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 3 Dec 2026 17:05:26 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2 1/4] wifi: rtw89: pci: reject oversized RX
 packets
Thread-Topic: [PATCH rtw-next v2 1/4] wifi: rtw89: pci: reject oversized RX
 packets
Thread-Index: AQHdgjw/MrpDLAOVsUiCNbuKUlbyxLdLBL4g
Date: Thu, 3 Dec 2026 09:05:25 +0000
Message-ID: <405b118715c246289e3b80b4cc2f717f@realtek.com>
References: <20261202090507.1613331-1-maoyixie.tju@gmail.com>
 <20261202090507.1613331-2-maoyixie.tju@gmail.com>
In-Reply-To: <20261202090507.1613331-2-maoyixie.tju@gmail.com>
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

Maoyi Xie <maoyixie.tju@gmail.com> wrote:
> @@ -298,6 +307,12 @@ rtw89_skb_put_rx_data(struct rtw89_dev *rtwdev, bool=
 fs, bool ls,
>                 }
>         }
>=20
> +       if (unlikely(offset + copy_len > RTW89_PCI_RX_BUF_SIZE)) {

You have validated 'rx_info->len <=3D RTW89_PCI_RX_BUF_SIZE', and

u32 copy_len =3D rx_info->len - offset;

I think this validation is unnecessary.=20

> +               rtw89_debug(rtwdev, RTW89_DBG_TXRX,
> +                           "oversized RX packet: %u\n", offset + copy_le=
n);
> +               return false;
> +       }
> +
>         skb_put_data(new, skb->data + offset, copy_len);
>=20
>         return true;
> --
> 2.34.1

