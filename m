Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602573;
	b=gMS5KBqK7EbIrfloajBxIYZuu1fzpQ2UlEiS5yX8DUWD/GX1qhVkOdAq+sZPxzUGUpzv
	 BjupVZoatIVTtb9sAMYwGiFXWcU4+bRv8bY4gRABl2et8IqT7/HmEVj8N0Fnac8ICpRKD
	 KYwizHk3nf9LvU+vgNVVeax0Neq7CT3aKDEtJZsROIjXRx3J0ynl3eGASscgETIgmVb+s
	 Ktn27kz/XIUYa5H2wDHd7hP8BsGEmxmVEbi5KmD2mLeqm5ox1kaZjbPDC3ezHpV48A5L1
	 WA6bRKn4R6nWPm/r36sSzvhcXuzLAZWEGRfqol2tJDU3E9nMcavM6NCdwKxVHEY1f0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602573;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=o1bPtDpecSbaNk1B4Q0KWlDINLRw8XPM7Hmo7uqDaMQ=;
	b=i4r1pPXZ4pHz4IiUwoE3BJ5ubq9N2eyFI53iZmz2AqGvpupFI24s06AQcG+y4jWhqKbw
	 w6I52ZvX/ZWiwbwTnYDUoXk/lWLwalmlFi2JKk0mmI5F+OD70kOSPj67HruJy0s013YpB
	 rhANI8HAOjnu80ZQXQFBaLjPBN8g68YMOX/bIbVbKzfpem5aZLlYTF50rRt+Jvi7rnZQi
	 g/v+alyBN3SRCBPTRNAwdMTQ7KjUTIWZbIDq2Pm7HrlVxyzRxcFpOveUTcQhbw5U6REtk
	 SOIzR+AvcSAuAwXgJlM8d+llM6g5nrfSjaPVnZ0ocKSIkBQg1+spPRXnkC8MyW0tx5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=diQ5RqYU;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631AC606A685
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 03:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631AC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=diQ5RqYU
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU3n2GB13828070, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798602542; bh=o1bPtDpecSbaNk1B4Q0KWlDINLRw8XPM7Hmo7uqDaMQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=diQ5RqYUqpqG84fv7gt3UiSLXOBRpfC2HkYk9GyuguNrSdHO53lOfT+aojLwp5Kjt
	 h+2sz8r4NXvM7EMHZOXmpP04104Z/B1QvjxX+uaJgL4cLrR2rOLDIc4VbYtWWPKMIo
	 61A1Bv0PymK7QmORjVULJwL2nwAZBWa9AZjRFO7SCUK41V4xnwnS5z3crmGe69sF3q
	 0LsDLlNG1U3q/gL4/O3q87op9XQEDn5N0Fj6u4N/KvEs9I/ea8lnNnYXRA9lw2l9EL
	 WA36DIwUNw5ccBb22Ua042cWAPbUNloJzKwksEeRKhRyIH1W6TWYQ2Zn2AFzobqtaL
	 xG0/obgIkXcUw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU3n2GB13828070
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 11:49:02 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 11:49:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 11:49:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 30 Dec 2026 11:49:02 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "jeff.chen_1@oss.nxp.com" <jeff.chen_1@oss.nxp.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"francesco@dolcini.it" <francesco@dolcini.it>, Jeff Chen
	<jeff.chen_1@nxp.com>
Subject: RE: [PATCH wireless-next 1/2] wifi: nxpwifi: add firmware TRPC
 command support
Thread-Topic: [PATCH wireless-next 1/2] wifi: nxpwifi: add firmware TRPC
 command support
Thread-Index: AQHdmAmbXQZQSSCq7k+svA/kCPDUebd07ogw
Date: Wed, 30 Dec 2026 03:49:02 +0000
Message-ID: <899aa00f36de4427bb155516e512761d@realtek.com>
References: <20261230025720.1122573-1-jeff.chen_1@oss.nxp.com>
 <20261230025720.1122573-2-jeff.chen_1@oss.nxp.com>
In-Reply-To: <20261230025720.1122573-2-jeff.chen_1@oss.nxp.com>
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

jeff.chen_1@oss.nxp.com <jeff.chen_1@oss.nxp.com> wrote:
> +static int nxpwifi_ret_chan_trpc_cfg(struct nxpwifi_private *priv,
> +                                    struct host_cmd_ds_command *resp,
> +                                    u16 cmdresp_no, void *data_buf)
> +{
> +       struct host_cmd_chan_trpc_cfg *chan_trpc_cfg =3D
> +               &resp->params.ch_trpc_cfg;
> +       struct nxpwifi_ds_chan_trpc_cfg *usr_chan_trpc_cfg =3D
> +               (struct nxpwifi_ds_chan_trpc_cfg *)data_buf;

No need casting from void*

> +
> +       if (le16_to_cpu(chan_trpc_cfg->action) =3D=3D HOST_ACT_GEN_GET) {

Early return will be more readable and reduce indent.=20

> +               u16 resp_size =3D le16_to_cpu(resp->size);
> +               u16 resp_len;
> +
> +               if (resp_size < S_DS_GEN)
> +                       return -EINVAL;
> +
> +               resp_len =3D resp_size - S_DS_GEN;
> +               /* The firmware response contains action, subband, and TR=
PC

First line of block comment should be blank.=20

> +                * data. Validate that the payload length is within bound=
s.
> +                */
> +               if (resp_len < sizeof(chan_trpc_cfg->action) +
> +                              sizeof(chan_trpc_cfg->subband) ||

resp_len < sizeof(*chan_trpc_cfg) ?

> +                   resp_len > sizeof(chan_trpc_cfg->action) +
> +                              sizeof(chan_trpc_cfg->subband) +
> +                              NXPWIFI_MAX_TRPC_BUF) {

resp_len > struct_size(chan_trpc_cfg, tlvbuffer, NXPWIFI_MAX_TRPC_BUF) ?

> +                       nxpwifi_dbg(priv->adapter, ERROR,
> +                                   "chan_trpc bad resp len: %u\n", resp_=
len);
> +                       return -EINVAL;
> +               }
> +
> +               usr_chan_trpc_cfg->len =3D resp_len;
> +               memcpy(&usr_chan_trpc_cfg->action, chan_trpc_cfg, resp_le=
n);
> +       }
> +
> +       return 0;
> +}
> +

