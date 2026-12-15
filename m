Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797320145;
	b=FIAMNwDYIv3dQfO2XqExbKi9Pt9KCoMrJAABTLZ5AWG+JruSwTBO47CtedbCbMRDlEX3
	 DL4aZ+JWDvCrtn+Q8+dIGoSMEW+FXJ3MSmZgdZ3Ke0l3lukva4VWVfTIj4AXpFe2WLqsP
	 0Q+u+yLXZ5eYJdzsgfQ+EW7J0DIhMNKWnawi9CZalM5T8wG3v4HDRKo26hW8nulluY4co
	 G+WMVMy+9G/EaS28Qq/klt+wE1LEsL/tmXVlUHsh1L01KiC0kQpB8N+cxJZvu9ti85w7b
	 FiAAn+UrKQThOoCWpkEkVwRcdTN/uuCVBkM+NKRiDB7/wo6N7HOSco6fB5P4BacfvKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320145;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kk9bkU65K3Sj41JzAzYW1+v1mP25LD5xhJVc3RPE+rA=;
	b=GavxmefPNCOtuEi16+ydO+zFQcsjU+EZ7SOKFdK4xZ6YE4sArSjDk1bYS42vltHWXaXO
	 467ZgPS/e6+nMKNAYG6K1yKIWATumnn+mb7il/7HY6jmXaCM6aAmW6Y4VVG1fts5/5wra
	 NxlBm8ZV803paqqQA9Y7+UWJMQhrdXwrBQxV/8X7Le52ZYTxB9+IUpT8kDP3CcubXgOZY
	 8R9JBXXe1Yc2O6ijSsMYX7baXXHmBACa6HIhNE0g5pURxheibXe+izkrVgoSO/6hK3mZu
	 qc5WrGFLKTKQcyWnv8un3TfTaqnFlu80MO6Drx/1d3ubsHwlKXEnROtrtezUamjLW9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=phytecembedded.in;
	spf=pass smtp.mailfrom=phytecembedded.in;
	dkim=pass header.d=phytecembedded.in header.i=@phytecembedded.in header.a=rsa-sha256 header.s=selector1 header.b=UUAxVB0r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.57.77
Received: from MA0PR01CU012.outbound.protection.outlook.com (mail-southindiaazon11021077.outbound.protection.outlook.com [40.107.57.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5925B606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 07:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5925B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=phytecembedded.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytecembedded.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=phytecembedded.in header.i=@phytecembedded.in header.a=rsa-sha256 header.s=selector1 header.b=UUAxVB0r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gTmeQeyOecIShzYqYplRPvNb1I+lfPmrlifAVrBvABhe/yJd1vF4f7gXtopXYsAK7Eu8e+rUdkHyx/pNFC4xYicNNKryaVEvho1MxR3/i4zOtLRraAHgKVQtoDGL7Tv6Y9rgRqvAuD6SMCBs+ifhC/XkMd+wUbmCWUIFJpOSd7ninlvgwRxKPxX64GYff7Jq07HPSP7Q7bQfhXUO9EpDR4zzoLqqTPX22m25cBf32pAY+FZGQmC20ChKqMMxlbkkGw/x3XPvtI9g4tm1xEFpRA4OhPqFCsMTtsr4mtb9DVCUjvCE+rHLSpIHM/4i8BYqi+8mKsI3kPByKO7f0pDQAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kk9bkU65K3Sj41JzAzYW1+v1mP25LD5xhJVc3RPE+rA=;
 b=YbnhFfOfc4hkhyqkOahJ2cRy2DbXE1NC8K1LG731CRtLfR+6fe6SQdPdOXWNQmZwMPHCEFDFY8Pgm6oF7opnOZy2Q1qXzhYt8dSc1qkOI0XPN9U87LgCNkVht8wbfm4fkvE3tLUrEvpS4XAHmu4Sm4OP/LJhTmJ++4imTi5A+Kve/B1QC6aCb+sgAmufjxg8OsL01sLGzzwxpfpdSjTT9zi+Dvrw1BX28Rdm1XPORCEo8zCOuYAGWpOOqGUaMkwUpj8BrqSjhHu6VvTPBEqm+jw6M+6tjuFFbOFcINsgNS14N+teu9Giri4YVbXluRE4AvYSSHp92zjyTBMucNWgAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=phytecembedded.in; dmarc=pass action=none
 header.from=phytecembedded.in; dkim=pass header.d=phytecembedded.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytecembedded.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kk9bkU65K3Sj41JzAzYW1+v1mP25LD5xhJVc3RPE+rA=;
 b=UUAxVB0rRIyz2/b2n/UN1DFYHoFDRlR21g2Flo38wGddwA1aRoVU8olnDDdvC/pMeTloAjlYHN9aoHSev8essIbkdAC21XaG7rvc3CL/yfNBHIUZurF5+tJkRpNSyt9GA/eC5rnX7qBQ9u57vjOpzVmtVO8oxVR0rImup1BaGDY=
Received: from PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:9c::7)
 by HY0PR01MB834277.INDPRD01.PROD.OUTLOOK.COM (2603:1096:1c0:3::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 07:35:39 +0000
Received: from PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::ba46:4895:6cd3:db80]) by PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::ba46:4895:6cd3:db80%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:35:39 +0000
From: Harish Kumar A <harish.a@phytecembedded.in>
To: "pkshih@realtek.com" <pkshih@realtek.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: [PATCH] wifi: rtw89: use short LPS timeout only for USB and SER
Thread-Topic: [PATCH] wifi: rtw89: use short LPS timeout only for USB and SER
Thread-Index: AQHdjGaGy4eWyI/AYkWCJ2cxh9m0sQ==
Date: Tue, 15 Dec 2026 07:35:39 +0000
Message-ID:
 <PN3PR01MB75361D5D85F421DE0F46B68F885F2@PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=phytecembedded.in;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN3PR01MB7536:EE_|HY0PR01MB834277:EE_
x-ms-office365-filtering-correlation-id: 1036a893-3186-4a88-d879-08df5a7e0451
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|6049299003|366016|56012099006|5023799004|261009223027099003|4053099003|38070700021|18002099003|261102123227099003|261022105027099003|261021123027099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 caArMMuQf++8AFRPCGLq/dBKvEhy9NdW9TOHqedZLm658m3dlR6iU29Fvuw/kjyTh/SEcRLXR8hPJG9Ai+Se9XkpphQV4MtnOD9ODlfeVumgvjAMaKst9UnFU0gT8WqmU0oh30/mh7b1vC+xXzYEdUf6E7lJDk1leRfItldlXRyOlkFo5j5Fktl8Qc9CjEnDhWBeuzflTrznLy/NNAc4DlrvGjX6lQjurQCQSlKkerHXCFdPiBgR8RXS2GACgJKey0WrYN3UgkM0dPzKZiIjRpc9y0yfl/GFWPVLuA6YX6nsIMJaklNB3fT5L+LN/1MxBHjlLj2MSqlVfTD/oZc3lzQva+JD/4LKc76pENswa2NaZy3ky2qxx//v+yrTVV+ye3sbkzmriE8K4FbT8p88FXe4mmZk/oHylObJaENEkC4rgkEiQp/aQw8wdqn88dOwIUYAH2fg3+vw2ZhAgnKQp7WVszNtjjXfvg9lPcYASaIw5r/qstRRMenc3GI/hs7X4LjcRNLiy0npH0hxqIVQvo2PMy0ooVfTEY9MojgOnrbAo6WxgRA+r+768Fei8DSweYdbwxJGksw78MVITknWp+SYXXgR6BjMTlZsbqZcrLGuikEirWGur7nPvHKkw1HqJJJYFin+dfDeb4q6cK35v3B4z/ASl3fUizx/vuwqjiyp5j4UbY8f5X//gvUIhKMlj+LsPuokAA3uUKlwbhxf24xw90Z30q76Mgsfh4PYu3c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(6049299003)(366016)(56012099006)(5023799004)(261009223027099003)(4053099003)(38070700021)(18002099003)(261102123227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?SYMf8drzSSiiOpCV+C2drCK3rho0ZqfGtqDzcNfUAfMHouPRoHZ9lklPd7?=
 =?iso-8859-1?Q?EwoEePxV1YW14tAIXvV+933cdQF1awXobZ0O4mlm0WSmwtCCnwKB1vZdZQ?=
 =?iso-8859-1?Q?Vb877HEcoOa+yS3K1oMZN+q05d/3M1FzT0/xf/blpW6CwKnv/8u88zS64C?=
 =?iso-8859-1?Q?+mEjvjjgsA4f48RRZ/bqV3yMcSsaRBgdEOvcxnjbANzU9XIrkdriyoEGZ+?=
 =?iso-8859-1?Q?tLJBl9HQXeXNbo5RdlJWgKxLCV9vvx4RS3RMElyGF9LODfDkbTfissGlzA?=
 =?iso-8859-1?Q?d65epr50nVlKKzUjGXqEvOXiAI62oFT0c2zRBP7ZPrgSNRzewjZztDmZ6k?=
 =?iso-8859-1?Q?E+9LUfoC9RchJ/6ztBR/0lpND8KsZmlejned7I52ambtceatahkv8mBeEj?=
 =?iso-8859-1?Q?cvIuAlJ8dSKDB7sq6UURT2O1aQrEsbVHVvvf+NJDsjznMINfhxtsQHynqm?=
 =?iso-8859-1?Q?Yuz4+onoSltX7tJExdYtf43Gn90KH54lvOHJPcU7fMmSY5W5sUgKxLvMvq?=
 =?iso-8859-1?Q?iyvc3JrWq84As3D1bcUc7JTqE1eM/2v66me83NolqNy2BFarlLuz592zHg?=
 =?iso-8859-1?Q?/l6ZTrM8UjmreCXbPfXksVCDAZ8/6IBkqXHpp/pSSfIhB5LnwAfxVmvfRE?=
 =?iso-8859-1?Q?u7eFana+B+LlWnVC3AceVstv+ECpvuZ3Z7e4YT3BmhyJnjHhiaFBffS/CA?=
 =?iso-8859-1?Q?/zuTGm0KsoWmpfRZUDssFT8MgN3DqseesOmYPN267lUKKddkKzwaF8Gl6N?=
 =?iso-8859-1?Q?b3vvL1x4WLW9eLGFrBHoEd4e0HM37J2TigXSMC1smmPUixQEocJypnb/R0?=
 =?iso-8859-1?Q?XggSqxMOFOGOHKUB6Ms28MnghfjVn6NT2dxltcnEl+J8PWD3DaDu8T7jYN?=
 =?iso-8859-1?Q?LKJ8AannvFCHjommWUEzCKUZDVsuKZOJk2QGLetw7chSv1MmJh+n/IeQLz?=
 =?iso-8859-1?Q?bUnOKpGniqxyt4T//WMgR6jHb3quGAFLAldgLSsdz94PbINvjRpLf0Z0y+?=
 =?iso-8859-1?Q?fMtVeAUegPPOPQp8H9fWaHe+Lw5W+84aUooYq92Tvr6lS2VQ9BxNfscryi?=
 =?iso-8859-1?Q?QEID8PM3tZNsfPk1t1L0sVUTuYNb0ZjtaJySvl4AQD8H9akUIMg/60XSNr?=
 =?iso-8859-1?Q?lPgO9v8YfAz7kcMGBj2GxwRhmqzTWwntWtXBf64u3prZUhYYIAAxa6QSTF?=
 =?iso-8859-1?Q?ebTwSuoBBQFTAx/X5xke0qaId94CmMRTMtfZRxutqRqvhIsyut963VCByI?=
 =?iso-8859-1?Q?/MbBPT2fewNqJf3R4I7PpiMEd5tDsOhSjLzFyOllWgfoopsLrX9FRnZOmE?=
 =?iso-8859-1?Q?4NLm6qjex0iPsemg2FFqwKrotZqA1aIBrrFA/+bikrdrfQCqVmX4L66Ga6?=
 =?iso-8859-1?Q?mSauAIt9CaQkkF2W5a9fOCAahnbgMH89kSXdex/3C74gLofl4mBN+TBLeE?=
 =?iso-8859-1?Q?+B8IKjxNHXqK2CN/PPk5wJPi2tRM5A5oaY8gUFkBvIiKhN23nSmtNgtOIk?=
 =?iso-8859-1?Q?CbnhiDrJKZkEgaiQCmyTXF3jkajQgU98tbogsmgOUPuvh7rHJX6D3dZqyh?=
 =?iso-8859-1?Q?MXzSB5qVeFckba7aRrTE70dYGYCtQQPmngDdnDTeo9AWV6XLOYfGgJYijj?=
 =?iso-8859-1?Q?MfzIlCeftNGkpuyLJydRhecYqAU/M4v+vuEnoSPwrelxzyKQvC8VAv3Scc?=
 =?iso-8859-1?Q?m/yvN7KNBHDgT+8O3m3Nt7yDPGtf60+rx6t7bIDT17EyDw4C+B3OgjEMTN?=
 =?iso-8859-1?Q?S0I+KfNc3/dg9aLymk/TEeHwiAkrHeKZ0Ji/L6fwxD+9l9i7J+P2adnjck?=
 =?iso-8859-1?Q?qKxEUZ48kA=3D=3D?=
Content-Type: multipart/mixed;
	boundary="_002_PN3PR01MB75361D5D85F421DE0F46B68F885F2PN3PR01MB7536INDP_"
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: phytecembedded.in
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN3PR01MB7536.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 1036a893-3186-4a88-d879-08df5a7e0451
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 07:35:39.4517
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 416902b3-b49f-4856-a6a0-9db9f123e62d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XXdW/qRFDUwLAacrACGk3t5fTKxK2kSsvrkNt1RP+kHpUAj+zrbaD2hGAzUcP6mdtWBhjjY3YBI3FFMv6E9LNei8oSaAHGqH9IPnqwx5sE8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: HY0PR01MB834277

--_002_PN3PR01MB75361D5D85F421DE0F46B68F885F2PN3PR01MB7536INDP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,=0A=
=0A=
I would like to submit the attached patch for review in the rtw89 driver.=
=0A=
=0A=
This patch updates the C2H acknowledgment timeout handling when leaving fir=
mware power-save mode.=0A=
=0A=
The short timeout of 5 ms is retained for USB devices and during SER recove=
ry. For normal PCIe operation, the default transport-specific timeout is pr=
eserved, as certain devices, including RTL8852CE, may require more than 5 m=
s to acknowledge a power-save leave request.=0A=
=0A=
This change is intended to prevent delayed acknowledgments during normal PC=
Ie operation from being incorrectly treated as firmware failures.=0A=
=0A=
Changes:=0A=
=0A=
Introduces RTW89_LPS_C2H_SHORT_TIMEOUT with a value of 5000 microseconds.=
=0A=
=0A=
Applies the short timeout only for USB transport and during SER handling.=
=0A=
=0A=
Preserves the default timeout for normal PCIe operation.=0A=
=0A=
Build testing:=0A=
The RTW89 driver directory was successfully compiled on the updated Linux m=
ainline source using:=0A=
=0A=
make -j12 drivers/net/wireless/realtek/rtw89/=0A=
=0A=
Runtime testing on RTL8852CE hardware has not yet been performed.=0A=
=0A=
The complete patch is included below for review.=0A=
=0A=
Please review the proposed change and let me know if any modifications are =
required.=0A=
=0A=
Thank you for your time and consideration.=0A=
=0A=
Best regards,=0A=
Harish Kumar A=

--_002_PN3PR01MB75361D5D85F421DE0F46B68F885F2PN3PR01MB7536INDP_
Content-Type: text/x-patch;
	name="0001-wifi-rtw89-use-short-LPS-timeout-only-for-USB-and-SE.patch"
Content-Description:
 0001-wifi-rtw89-use-short-LPS-timeout-only-for-USB-and-SE.patch
Content-Disposition: attachment;
	filename="0001-wifi-rtw89-use-short-LPS-timeout-only-for-USB-and-SE.patch";
	size=2448; creation-date="Tue, 15 Dec 2026 07:35:30 GMT";
	modification-date="Tue, 15 Dec 2026 07:35:30 GMT"
Content-Transfer-Encoding: base64

RnJvbSBlMWUyNGYwNzA3Yzk4NmI1MzIwYjY0ZGFjMTcyMzVmYzYzY2ViNzdkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBIYXJpc2ggS3VtYXIgQSA8aGFyaXNoLmFAcGh5dGVjZW1iZWRk
ZWQuaW4+CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMTI6MTU6MTQgKzA1MzAKU3ViamVjdDogW1BB
VENIXSB3aWZpOiBydHc4OTogdXNlIHNob3J0IExQUyB0aW1lb3V0IG9ubHkgZm9yIFVTQiBhbmQg
U0VSCgpVc2UgdGhlIHNob3J0IEMySCBhY2tub3dsZWRnbWVudCB0aW1lb3V0IGZvciBVU0IgYW5k
IGR1cmluZwpTRVIgcmVjb3ZlcnkuCgpOb3JtYWwgUENJZSBvcGVyYXRpb24gdXNlcyB0aGUgZGVm
YXVsdCB0aW1lb3V0IGJlY2F1c2Ugc29tZQpkZXZpY2VzLCBzdWNoIGFzIFJUTDg4NTJDRSwgbWF5
IG5lZWQgbW9yZSB0aGFuIDUgbXMgdG8KYWNrbm93bGVkZ2UgbGVhdmluZyBwb3dlci1zYXZlIG1v
ZGUuCgpUaGlzIGF2b2lkcyB0cmVhdGluZyBhIGRlbGF5ZWQgYWNrbm93bGVkZ21lbnQgZHVyaW5n
IG5vcm1hbApQQ0llIG9wZXJhdGlvbiBhcyBhIGZpcm13YXJlIGZhaWx1cmUuCgpCdWlsZC10ZXN0
ZWQ6Cm1ha2UgLWoxMiBkcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5LwoKU2lnbmVk
LW9mZi1ieTogSGFyaXNoIEt1bWFyIEEgPGhhcmlzaC5hQHBoeXRlY2VtYmVkZGVkLmluPgotLS0K
IGRyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvZncuaCB8ICAxICsKIGRyaXZlcnMv
bmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvcHMuYyB8IDExICsrKysrKysrKystCiAyIGZpbGVz
IGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9k
cml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L2Z3LmggYi9kcml2ZXJzL25ldC93aXJl
bGVzcy9yZWFsdGVrL3J0dzg5L2Z3LmgKaW5kZXggZTRkMzMzMWZjMThmLi43M2E5NmU1ZmMxM2Qg
MTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvZncuaAorKysg
Yi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L2Z3LmgKQEAgLTEyMCw2ICsxMjAs
NyBAQCBzdHJ1Y3QgcnR3ODlfaDJjcmVnX3NjaF90eF9lbiB7CiAjZGVmaW5lIFJUVzg5X0gyQ1JF
R19IRFJfTEVOIDIKICNkZWZpbmUgUlRXODlfQzJIX1RJTUVPVVQgMTAwMDAwMAogI2RlZmluZSBS
VFc4OV9DMkhfVElNRU9VVF9VU0IgNDAwMAorI2RlZmluZSBSVFc4OV9MUFNfQzJIX1NIT1JUX1RJ
TUVPVVQgNTAwMAogCiBzdHJ1Y3QgcnR3ODlfbWFjX2MyaF9pbmZvIHsKIAl1OCBpZDsKZGlmZiAt
LWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvcHMuYyBiL2RyaXZlcnMv
bmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvcHMuYwppbmRleCAzNjM5MjkyZWJhN2EuLmJjMDky
YjBkOWRkZiAxMDA2NDQKLS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9w
cy5jCisrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvcHMuYwpAQCAtMTYs
NyArMTYsNyBAQAogCiBzdGF0aWMgaW50IHJ0dzg5X2Z3X3JlY2VpdmVfbHBzX2gyY19jaGVjayhz
dHJ1Y3QgcnR3ODlfZGV2ICpydHdkZXYsIHU4IG1hY2lkKQogewotCXN0cnVjdCBydHc4OV9tYWNf
YzJoX2luZm8gYzJoX2luZm8gPSB7LnRpbWVvdXQgPSA1MDAwfTsKKwlzdHJ1Y3QgcnR3ODlfbWFj
X2MyaF9pbmZvIGMyaF9pbmZvID0ge307CiAJdTE2IGMyaHJlZ19tYWNpZDsKIAl1MzIgYzJocmVn
X3JldDsKIAlpbnQgcmV0OwpAQCAtMjQsNiArMjQsMTUgQEAgc3RhdGljIGludCBydHc4OV9md19y
ZWNlaXZlX2xwc19oMmNfY2hlY2soc3RydWN0IHJ0dzg5X2RldiAqcnR3ZGV2LCB1OCBtYWNpZCkK
IAlpZiAoIVJUVzg5X0NIS19GV19GRUFUVVJFKExQU19EQUNLX0JZX0MySF9SRUcsICZydHdkZXYt
PmZ3KSkKIAkJcmV0dXJuIDA7CiAKKwkvKgorCSAqIEtlZXAgdGhlIHNob3J0IHRpbWVvdXQgZm9y
IFVTQiBhbmQgZHVyaW5nIFNFUiByZWNvdmVyeS4KKwkgKiBOb3JtYWwgUENJZSBvcGVyYXRpb24g
bmVlZHMgYSBsb25nZXIgdGltZW91dCBiZWNhdXNlIHNvbWUKKwkgKiBjaGlwcyAoZS5nLiBSVEw4
ODUyQ0UpIGNhbiB0YWtlIG1vcmUgdGhhbiA1IG1zIHRvIGFjayBQUyBsZWF2ZS4KKwkgKi8KKwlp
ZiAocnR3ZGV2LT5oY2kudHlwZSA9PSBSVFc4OV9IQ0lfVFlQRV9VU0IgfHwKKwkgICAgdGVzdF9i
aXQoUlRXODlfRkxBR19TRVJfSEFORExJTkcsIHJ0d2Rldi0+ZmxhZ3MpKQorCQljMmhfaW5mby50
aW1lb3V0ID0gUlRXODlfTFBTX0MySF9TSE9SVF9USU1FT1VUOworCiAJYzJoX2luZm8uaWQgPSBS
VFc4OV9GV0NNRF9DMkhSRUdfRlVOQ19QU19MRUFWRV9BQ0s7CiAJcmV0ID0gcnR3ODlfZndfbXNn
X3JlZyhydHdkZXYsIE5VTEwsICZjMmhfaW5mbyk7CiAJaWYgKHJldCkKLS0gCjIuMjUuMQoK

--_002_PN3PR01MB75361D5D85F421DE0F46B68F885F2PN3PR01MB7536INDP_--
