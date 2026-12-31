Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798756798;
	b=cm9zvCm8PDfsU390mvG9TeZSccsv0XklYT5TKL2csNMFpYei155CqyUJyXdbNq7A8AdY
	 vEjm7IUfuC4Tw8KJh0Ib2yIMlbDa+Vs/4f9k2FBe2PjcGN55+v3IR+JEn1oTyEgv6xFKn
	 xc4zzQIHcdN7YPBER7lPpvZ0wzAJ14Lwhbu+dx9n/euRyexjNZCw+6a4wH1kk28cTiAPV
	 wsRITKjT4718eXv71BlsWgFKsbe2jiaYRuz75qCC1q8u0o7Zmhxw+boOq+XmI+6wG0YBk
	 Nr37/h5gG6Tu7N9uzTydl6wQr/wGqchy+MmBzxPx/MtAso19+U1tVPNO+8MX8CtvFMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756798;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QaHg6Hkm76ZuEJb8v4Iw2UzFQu8WEaJi0LtwQt1b7vU=;
	b=qg/5t7z6bTLzenSIBwZq38r9R2QpzDp21dEDSWrFXSaSNG2zPsSn6jGMRVu+2aJicDto
	 3tFhzv1ghVZHgpyh/Lgoyh7rd60+nb/t2A2T3j976x1efBo43VcRxtDbyumfG4n5vORu6
	 VamtUZtGnO7pjEgrXGBDwMW7TED89LowPNhu8CYvs84wF1jMp9LEqGuxGIfJlnXYeK+KI
	 +VAos0mjZaNqK4o7VVM4sf6IBV4p/r3VNWAJQQD7v9GnIQdP2vwsfab+zrA6wHDDcteKF
	 /3O96MB8zJ/WeHDLXreEuEu9PDNMWPw4WZQKxmeuKFaHK/B+Pgn9eW52VMudsFYfFWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sabel.com;
	spf=pass smtp.mailfrom=sabel.com;
	dkim=pass header.d=sabel.com header.i=@sabel.com header.a=rsa-sha256 header.s=selector1 header.b=UnSRpLcj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.73
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020073.outbound.protection.outlook.com [52.101.69.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C1F606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 22:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sabel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sabel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=sabel.com header.i=@sabel.com header.a=rsa-sha256 header.s=selector1 header.b=UnSRpLcj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zI5dBLPZdcjy0nELJWVaN0oNWSl7SjfrRRyihWbyELYVEWMSLlcOJN6RjAOaW3J6vKWwufldbmnw96BdmRgGADIE9ryUmbTNTGN5uLfb4dbK3LX35VbN9hfYr6r0qoQ9oGdqedqgUXwdJr1R/eKwiU+UyC4hwPCm3r8c02nXfS3g2IeVLofBbxNNYRfWMYFzYEa+EQn+jCoI+8Q4FIruBg4h4Yj5I2iOy4BE/b/7v+0DGzPFH1+i0U9oSab0+jvEFh/zRwzsHoCOhhio/qfq1p9CE1nCR4lqJNtj8aYti1db9Xq5wLDX6dtMWbt4UYCoTk0AIcKULYMz6MOlsFp28A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QaHg6Hkm76ZuEJb8v4Iw2UzFQu8WEaJi0LtwQt1b7vU=;
 b=goGM/bSZnBzaPHVZtOJe7js5INdWfNLfZRoLv6uAOn/fLZbc5D0bfhz1RLXmGef4QvPD1OlwI2ubh25WLWepXu2w0gAziQIs7hVWEMS455lkBpWzdd3kUVM0aiMemVlejjr3ABUjMus8ozSLbRvk6OaOxMPWaV8DdnRJaJaqLs5qVjbLnobzFzM/uUzS66J/svxAUq690PPcbJHxjNeuUJxT48nDQZtUYnI/roiBp4Rs2zXjophRy2Y01Xjdqt0MDI2peGMhCCReUbsXH6GX8EtNM4I7SNHPYN9nrK3Ccv/gl7AYC0TFOHT8TDTpABqRvk9qdy3mHydlOcH+2Y3n7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sabel.com; dmarc=pass action=none header.from=sabel.com;
 dkim=pass header.d=sabel.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sabel.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QaHg6Hkm76ZuEJb8v4Iw2UzFQu8WEaJi0LtwQt1b7vU=;
 b=UnSRpLcjAT9Uk32VzbJwKyc4y2Qk9c+3nqmHtHhYc2+BOVvsxFFDMGeTL3oLqrOXH5hrNhsHxEBnhFQN0Jh77/qEUBrXQ36ZS/5guSo2MLCVml5uj3XygisBcjaACSfYKCH2Qm/SyZ9v6MhO0XUOj2iXFUS3QJJNbIvJEGNga8E=
Received: from AS8PR08MB10172.eurprd08.prod.outlook.com
 (2603:10a6:20b:628::19) by AM6PPFA1AA5300B.eurprd08.prod.outlook.com with
 HTTP via P2P; Thu, 31 Dec 2026 22:39:53 +0000
Received: from AS8PR08MB10172.eurprd08.prod.outlook.com
 ([fe80::7a0e:4ca:5701:4ce7]) by AS8PR08MB10172.eurprd08.prod.outlook.com
 ([fe80::7a0e:4ca:5701:4ce7%3]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 22:39:53 +0000
From: "Donner, Bernd | Sabel" <Bernd.Donner@sabel.com>
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>,
	"ryder.lee@mediatek.com" <ryder.lee@mediatek.com>, "shayne.chen@mediatek.com"
	<shayne.chen@mediatek.com>, "sean.wang@mediatek.com" <sean.wang@mediatek.com>
Subject: [BUG] wifi: mt76: mt7925e: intermittent MCU timeout and IOMMU faults
 on hibernate restore
Thread-Topic: [BUG] wifi: mt76: mt7925e: intermittent MCU timeout and IOMMU
 faults on hibernate restore
Thread-Index: AQHdmXcVHEEcfZR+dkG1/AH3cxGtEg==
Date: Thu, 31 Dec 2026 22:39:53 +0000
Message-ID:
 <AS8PR08MB1017295F97EE770CC71BC10D2812FA@AS8PR08MB10172.eurprd08.prod.outlook.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sabel.com;
x-ms-traffictypediagnostic: AS8PR08MB10172:EE_|AM6PPFA1AA5300B:EE_
x-ms-publictraffictype: Email
client-request-id: 5a4e87b2-8677-4353-979c-f9204bf45f58
request-id: 484774ba-e914-46cc-8606-08df678efcf6
x-ms-office365-filtering-correlation-id: 484774ba-e914-46cc-8606-08df678efcf6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|10070799003|376014|261223233116899003|366016|23010399003|1800799024|5023799004|11063799006|56012099006|6133799003|38070700021|18002099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 jzXdVobt5Ih6XmNxzMsU0Wi5dnMy/HRBjfHgcmFILH7/Gg6k094tPjTeoNzSOC+HdX5WMbCGyjbFJMCjThxQVudJ3axRpo3XMUjDpRWN/TlG0obNhirNIu+xR5e15kgiO1JdnRg9+x4HDhLWHUGF7SDaxSNe5UvMX1yN7nf1lk/YJhe0BGT0WQkntv9AIVHTDA29I3WCGT32huuUB+72EhejFIb+eGUCdh6OBoRiRMwPBLy2J0U/nKblVAolGtfWfcJK0d1waq0iQZunKl5Wc7qiYuAyrWj3KtuB14ttZD5bab5etOOgEZ3D2YVfxVoPRVWzVKddEzyNaD0dUc0ZsVEDozHtFU+/tJkhhkymj3okU/nR23CAKLYvwp7OTt/mQ0jwBaLnG0aAkukS7m44VJDW2mgScKqR1AYa9czCUj9FNIrfZTrNcH7LJu0BiO/cFbYFZFbUXYdHwrow64dv03Upae8+OF6Aj0TEbzkWUssROwOJ32M5pxk8sn4P9IvHg9L2+HJZInen3qjpSlDYrxPkje6N8LtIBa5aJrLpeQRkU7zk3hC6/4y2qoe3cBTqtdUsEMAsARPlm27MKs4JDlqlWJY1T+ItYh3K/SHw3L4h2e6BkTgMglNB4ARc9KgvrBXyIaMoCmH3zxeZJ+eieIdtU3BkSZ+w4I+nREndq/5TLeKmBgTDFiJkQ8fUp6WNX0+S8xCIEmH/v2+gdpd2c98/KiA9XvD1yQoEffgRDPs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(786006)(10070799003)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?3A150aOVX/ziVpq5aKy7kR0OBqPEWIpRLEgWG+fgAZrqq8GeVa+RZf1q/t?=
 =?iso-8859-1?Q?HRiKFq4yOB4pqbPqQ+qyTcG2PO2eMXsIlTqkw+HTsmKw4YTuZvTY8O0DrM?=
 =?iso-8859-1?Q?YNlp3SswT5cIfLYGFDq+hNl7qIoliOBExor5cX8xQUeSJFYfHs8NQLyrKU?=
 =?iso-8859-1?Q?YsW9U+WDR8Yd/wljqKgS7xGJz1sLeY8Sk/NPEk2P90OwZouIVfCX35xrcf?=
 =?iso-8859-1?Q?ZFkvT3xmxvgsqpcKtU/MaCe5UryQJAB3BuCx4KQBoPWnKumRQk9Ybo8RQV?=
 =?iso-8859-1?Q?UGtX4kII+lKL6CkbAGtEniVre6EGrfDgvkewnG5ZE/sIjUTe4NRzFirpGC?=
 =?iso-8859-1?Q?Mj3yAOzioOR5DP+mLibh1y5gEpl11aFZYaYCeEUcvZfYeQ7kx3m6Yfdqo4?=
 =?iso-8859-1?Q?/GJqQCmVww1NK8UDsKnQVZrkqpD6aWUVXBpO5VjRDiPT1Mf6Kv0YpXkTXk?=
 =?iso-8859-1?Q?oxwAZGgvV20uQH1j0T9qxMo5Ys8ZJpGbpRYZUpNzgsygyQ759zjyVsJGjo?=
 =?iso-8859-1?Q?zUL44sr8lisBOQZVdSwbZnko51DXYLDKy9ddHjhI0YJ0Jo37tmagirlO00?=
 =?iso-8859-1?Q?yaALfWRaAne1M/U3zF3FbjKgUkjTARxhRs0djFgadGf4BY4V7LdzAQOaFw?=
 =?iso-8859-1?Q?kAW2cx6FD+qPz8ahdt0CUnC1ifyX0JizQ7RLphnWCuSpP2F4u1ucNKQQkK?=
 =?iso-8859-1?Q?toATcrlC0Ksjk3hhrj+53nNj5JbSzCQSOfgpXTlRohpa2hdaCJ/EXGJN8q?=
 =?iso-8859-1?Q?ALaGBDBWHLl+2Jw1SAbm3ujDA4yZgtGAj1aF0BhsQ16jx1OR0Cs3IA64b/?=
 =?iso-8859-1?Q?YhUhuY78+VnRpwXtssKjxcit7J5V7W/Ttp7QSwMrKyu/jQa4RnwSxSoDf/?=
 =?iso-8859-1?Q?h7dcLS+qPdcCEkQpQlO0+w+vu7xQnHqwEhhGp6KvnYgNsBjbV1VeFvxamM?=
 =?iso-8859-1?Q?D4WkcnDny5w5FrJMu6Ui78N2OIycL111j8DwpiM498w0dNo7uUZl9rIp1f?=
 =?iso-8859-1?Q?rxdqSDkrzrcOLYmGTSluR6R8SX3nBoGZjm8V1MhvQdNByuBgrZKNcmQPub?=
 =?iso-8859-1?Q?UOBljuyA5pW5JFJbhb86B9DVq21is5ZDqxBqr7KbNHWSCiQNdKU5ANjWsc?=
 =?iso-8859-1?Q?3+cOEDjoKO2zeefdmumzR6SVxmucQBtG9MHXKfhw1zWzqAALEVlW4FRPry?=
 =?iso-8859-1?Q?oS8ql2t3UuR9SmRfHv2aAG0eYWhtQgIYQIvC0ccGxm1Sl2IX4tU7In9vih?=
 =?iso-8859-1?Q?xdqjnQjnDElr1nE7bgKnFm433E3mjmRi5qvdyC2hDZgj13GhHv2nCm3WTq?=
 =?iso-8859-1?Q?zGJDNNSGQYXWTNCi9bxZH3pmGM4GUQVjeYOZuPCFPwWUTQqZqxjSbfEhwK?=
 =?iso-8859-1?Q?8hgrtvQjmIg/ZbN0KoF5cjqcJc0Uy+VIX4rD09B5pBKRArwk6M3sHGHEK9?=
 =?iso-8859-1?Q?4CUoSk2sfog0aR6H62n0SNYSA1tkkcRSu/Gvqa5aMZ13yFdkq1PmLL+nEq?=
 =?iso-8859-1?Q?20j1NrAa+c5YNmtYd7FEpgQWFjfJzYhMbAGQGaJB5020vDZCjQChYCj15R?=
 =?iso-8859-1?Q?4G2A34bD63P9d7N6gwBmx48BHotu96jrbMFj2bFIq6/s7dPm/iPJDoS4wp?=
 =?iso-8859-1?Q?CAZTtyLWd5D6lMDG7um9ocljJZZkXvBL8ZnLUnmiYzdLFWEzyRetUukiL7?=
 =?iso-8859-1?Q?walFRv+6GtVs8xGx8Rki1xUX/uv6lLOD7LrSudz2+6lr6l9UFvSf50Hm1+?=
 =?iso-8859-1?Q?/Q4vbOOgcoUsf+UbzBQHWFTLttBZgBhQcESOes5teirV+sqS86ZusfiMRi?=
 =?iso-8859-1?Q?YrkZSFDcq6L5O3cyjG2TxNYeAcsxLISgMUzZlOU/9SqaM3MgH7wbfZSN73?=
 =?iso-8859-1?Q?JY?=
x-ms-exchange-antispam-messagedata-1: Z5k6Ua9xhncMtw==
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: sabel.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR08MB10172.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 484774ba-e914-46cc-8606-08df678efcf6
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 22:39:53.6504
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 349ca699-5f4d-4b52-a165-ad25170d3cf5
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9iw4IeYhzoa4oO3QXT19PWW10LdfO49MwWaumOaO+iWXytoyPgZg2wssujz2Bje7esq2Uso3939VUSjjQssujA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PPFA1AA5300B

Hi,=0A=
=0A=
I have been experiencing intermittent Wi-Fi failures after resuming from hi=
bernation on my Framework Laptop 16. Function graph tracing of successful a=
nd failed restores suggests a possible ordering issue between the mt7925 re=
set worker and mac80211 reconfiguration.=0A=
=0A=
System:=0A=
=0A=
- Framework Laptop 16 (AMD Ryzen AI 300 Series)=0A=
- BIOS 04.02=0A=
- MediaTek MT7925 / RZ717 PCIe (14c3:0717)=0A=
- Linux 7.3.11, NixOS, x86_64=0A=
- WM firmware build time: 20261016233029=0A=
- Hibernation mode: platform=0A=
- PM async enabled=0A=
- AMD IOMMU active=0A=
=0A=
The issue is intermittent and can be reproduced by performing repeated susp=
end-to-disk and restore cycles.=0A=
=0A=
I captured two successful restores and one failed restore using ftrace with=
 the mono trace clock. No trace buffer overruns or dropped events were repo=
rted.=0A=
=0A=
During both successful restores, mt7925e_mac_reset() completed before the m=
ac80211 reconfiguration path entered __mt7925_start().=0A=
=0A=
During the failed restore, the following sequence occurred (selected ftrace=
 events, abbreviated):=0A=
=0A=
18867.099311  mt7925_mac_reset_work queued=0A=
18867.099313  mt7925_pci_restore returns 0=0A=
18867.099317  mt7925_mac_reset_work enters=0A=
18867.099318  ieee80211_reconfig enters=0A=
18867.099319  mt7925_start enters=0A=
18867.099319  __mt7925_start enters=0A=
18867.099319  mt7925_mcu_set_channel_domain enters=0A=
18867.099541  IOMMU fault, IOVA 0x28d0e0=0A=
18867.099546  IOMMU fault, IOVA 0x28d120=0A=
18870.104377  __mt7925_start returns -110=0A=
18870.104381  mt7925_start returns -110=0A=
18870.104392  mt7925e_mac_reset enters=0A=
18871.016310  mt7925e_mac_reset returns 0=0A=
=0A=
The corresponding kernel messages include:=0A=
=0A=
mt7925e 0000:c0:00.0: AMD-Vi: Event logged=0A=
  [IO_PAGE_FAULT domain=3D0x0013 address=3D0x28d0e0 flags=3D0x0000]=0A=
mt7925e 0000:c0:00.0: AMD-Vi: Event logged=0A=
  [IO_PAGE_FAULT domain=3D0x0013 address=3D0x28d120 flags=3D0x0000]=0A=
mt7925e 0000:c0:00.0: Message 00020015 (seq 2) timeout=0A=
Hardware became unavailable upon resume.=0A=
ieee80211 phy0: PM: failed to restore async: error -110=0A=
=0A=
An earlier failed restore recorded in the same kernel journal also shows th=
e same two faulting IOMMU addresses and MCU message timeout.=0A=
=0A=
My current hypothesis is that, since mt7925_pci_restore() queues the reset =
asynchronously and both paths use the mt76 mutex, mac80211 may start reconf=
iguring the device before the actual hardware reset has taken place.=0A=
=0A=
In the failed trace, the hardware reset does not begin until approximately =
3 seconds later, immediately after mt7925_start() returns -ETIMEDOUT.=0A=
=0A=
I have not established the source of the invalid DMA accesses or confirmed =
the issue on current mainline.=0A=
=0A=
Is this ordering between hardware reset and mac80211 reconfiguration expect=
ed during hibernation restore?=0A=
=0A=
I have the complete ftrace captures and kernel journals available and would=
 be happy to collect additional diagnostic data or test fixes.=0A=
=0A=
I ran the experiments and collected the traces on my own hardware, using an=
 AI assistant to help with trace analysis, source code investigation and pr=
eparation of this report.=0A=
=0A=
Thanks,=0A=
=0A=
Bernd Donner=
