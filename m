Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798914520;
	b=cgIl2ruZpf7oWi9GnJuXL7e0pulXdfnmOQjcYcR2rk/lO0NDNcalEqm8WmqckJMwNWF8
	 Q6KRAZRmOaSAWKK6sE71p9MMotROx5Z2n0uNAbAe1Y8rPuVBw+0aF9r0MOIBB3u0Oj2TG
	 grYxjYSBw3OitAuJi2z9+7hwnYKvDIu38t9e1gvPgMrZJc+XOnLQ05h+NXbZfpeaNvcSg
	 LOcjGs8vk+kLSYWoFRc9URlVFV6d7Gt22c03+S22oOzyoHW1MVdGf3LsTl3oNfetG89Ij
	 H081nfO8MG0kOuMqLEQO/sdDAoUG7TfzbHCoImaMkWVkVIlCCqk2yXYESl3hrq04Jjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914520;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=USn/EC7bBTHQKr8Y8IEejvyKBKkRd8lv57KfNzoZePU=;
	b=WIPu6aVtfhrlTQeaPUBdU2fhlps6IEVSmpbwibYl/lzyMAASI7E20ONVvz9/D23QgQQn
	 nXL1E0gQRvLaQtuu9tRtz/eT8xi876VyUQj2/GR2Xl1sFidADf87av3AlZ40uKDzCeJ3i
	 13zk19HQPrHPlAXmnpS5t6X+rztWGVaiPTxD7HJpIoTAxgVk9Z8WZoMwDepIDzrWB91EA
	 uwcc5ajTFf/UtG4AXobqLP0KbXoGrRtfnxYNuwpTQ/Y4soGVfp+V2HIn67pYRfxIDPNB4
	 6IyHQr4HuZuZJp87t/byp6HfF/QffPHqvmoIGVsFobymFE+HnaeNquFeyAqKQz2BPRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=qs8q6Cf0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.70
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0070.outbound.protection.office365.us [23.103.209.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E778606A31F;
	Sat,  2 Jan 2027 18:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E778606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=qs8q6Cf0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=WX3JLVcKTx/hJcx/JJsZt7/CyMAuw1SJS/QT8J5Y1EiT6wuoXdTrBKMS5l8A/SNtAKVQ8OpoqcDWb3U7jfJnZMNbhp7K7U7K6/bC5nqrcWirpnmuttDzZjksY7w9ON0rayk+47iX+smz5bdkkUUZWCnhY2i9ELpy5a1SBnG3qcD2j/eImrwcz9IHlfFpfIYdmVAHkjQ2R+WH+Xt4D7BxENO83HKcrnQudRwYZqwu3tu0yVNoGCIPj8jf+cicGZnr7WG3XCViaUDmvVYa+MJ9vp4lP0hU4QiDGC7k7fgO5LfY+AOZQ90IOGfPSCKUAY6fnameZGU9awmoI6ygcR6D3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=USn/EC7bBTHQKr8Y8IEejvyKBKkRd8lv57KfNzoZePU=;
 b=zXAad+rxjH8DJP3Q9pu0N+qJ1B8SkgS4yaiNE2oAYh6Og7GiLEjjzI7Y1jz+vzPiAxS5uIhgphZ6gHaigzBRQFPJ/phJ6AeMzApDJ6wQ1k483XVkzgDEfse5QUgu1e7wnrttogeC+VnwNVpxAipkT3Lk37CBN8alJMUey0GoeWipMRt/tUhzg7kGZECQhEuK0nBYE3zR0bUbYwYr+C7T+Nc7/nF2lII+h4Lg2zzJOM3K2ElJMPzfPaw3R8yXCjGufXbSkn5pChZzRIvNCK93So1MY9MUjtMWqbpAIwL+fVv5uUmDNp0gonKi+9pjte8PnkvVjOa73afex/oG5hATDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=USn/EC7bBTHQKr8Y8IEejvyKBKkRd8lv57KfNzoZePU=;
 b=qs8q6Cf0HZr/wWuoARjnGeOX7nke5OigI42d5oKcGZzWNiCCBHdU1K++QU4TxY3fyRL4Vkc07ZmsEpNukHC2f9ZMp2pHsRH6rZEh7aJphwPrypQft8GoQFD+tx0esHjsOVZM/xeLRGhO/HmfRt+NufaETGGihBs4FxF/YtX92YTbfhVxMs5ba3he1ws5oxrEpFePcpyzqEknv4xEbi2kqjHagZDxdrDHU7DMV2WbyzkMhxeOy//Rqhbw2dT1PN47FGNOc3PZHdlSPSnuHAFBVRu6DPQqHHd7xdKq1NsuabYdXniFx4oXn46bvZr1qSyoei/coh3Z8MRiHCf2H5dC1A==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB2667.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:653::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Sat, 2 Jan 2027
 18:28:31 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sat, 2 Jan 2027
 18:28:31 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"mirco.kober@intel.com" <mirco.kober@intel.com>, "linuxwifi@intel.com"
	<linuxwifi@intel.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] wifi: iwlwifi: pnvm: check SEC_RT TLV length before
 subtracting
Thread-Topic: [PATCH] wifi: iwlwifi: pnvm: check SEC_RT TLV length before
 subtracting
Thread-Index: Ad2a5t5Vbj1WcUzWQB+mY1K94WO54Q==
Date: Sat, 2 Jan 2027 18:28:31 +0000
Message-ID:
 <PH1P110MB1363AF3319A24007596C65ABDA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB2667:EE_
x-ms-office365-filtering-correlation-id: 7c13e232-16ae-4f41-a306-08df68fe340d
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|41320700013|1800799024|23010399003|56012099006|3023799007|38070700021|18002099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261026121527099003|261026140227099003|261026135527099003|261026130827099003|261021135927099003|261021130227099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261021133027099003|261021123027099003|261022115727099003|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 o3ZNEsSyZOcP7UmGb0YUVgdv8/IfiJaKivSD89/A22kz9lf7aXHRkgHuNHr53bcxZAMn/ylZ4vKBFR7f7PK8Pd/cPJ2C42YYyqE/qI+keSsMRoT4GpGbkbkL2hlxzgb0YqAI5rXHf0bjlHv6V04xqx8WX8MzfbM3uJbJqzeDk9IGprZFpZUVUSV0lo+E8AWiEdENI/mUyGkNS0j/fo6SKyv5aoMjA21RiBZoK67czU4AUpV0b4PHMogw+Z0pXDrfUh+6d+N2EseYipSwMf4xXIx8q1s7x6PCmHNL5LYMOGjkxctWceOFG+Ax3zqKm/dn63EJhmB2d+qaslvsiDqsZjQwW2Pa341N4stnPsS3jgwNuoMZhbvsDW6vU+BBSI79C90FKrJnk2uqUqJx2tciRPLj4N9770W5fr+usTygHoTZpzsAid/AQXZdsiRyBscNth8i6Ig1BwP8s/zPHL12Lp31crkFlUzhvB7TOxhupFoMaWPS0AXojD1W0hlpQxcCosiYxQxC0G851dD6LrINYKORrzsbhScRwr0tkrNNGy43XsNHvvo3MK9sry17XwIy+wGeW07frTWVvqM6r7l/EST9XE23SJeeAxOyxjLsx/ZZSipxk6QWot8LFnlaE+IG9YZ1C0HhLCl91V5C98eaRAJyCSEo3Seq8rqll/eMDN+EkGqw4vizHyeVf/Q0uvvr+zXI280sNudpNBc+7Z+JIWpyLDBUZ/SVGVh0mSma4KI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(41320700013)(1800799024)(23010399003)(56012099006)(3023799007)(38070700021)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261026121527099003)(261026140227099003)(261026135527099003)(261026130827099003)(261021135927099003)(261021130227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021133027099003)(261021123027099003)(261022115727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mmaoo3JznXNRoaXhd5z8NvR+ENNACmNPvWCAbVwRa6DeHsjHuWeU36Ny4nkT?=
 =?us-ascii?Q?phIxg0PvEM1YtiqRngPEsZb1A1RCdpsGNiqn/eznqBx5gDZd2GEQJt/ds0zz?=
 =?us-ascii?Q?qpe9b039rCPNHO1u3gv+mZA6lwjwM2Nn0RQC53zDqT1EstuMtgbhgQLKQsFn?=
 =?us-ascii?Q?uCAE8f00JUu2gFQ2yjpVBYPZAySPJFhaFRyzffuVH5uLwk3nmGcHAdj5KQoZ?=
 =?us-ascii?Q?iOw6s3nvMM4C6AYwVqmwwBVZ+arK0kjeUSN6UVbdOFTz/3LlamRldTbevcLa?=
 =?us-ascii?Q?0pH4XbvlA0/ZO7/xZJlUstJHDbWSdWc/ndTmgUXSvMppXXzThMsi8PryOa6e?=
 =?us-ascii?Q?iXsSJnAI3NEONSNmwT3UNjKGC/EJRtGOyL6aEaagxlVSGCzERS2P6WwKE4Ef?=
 =?us-ascii?Q?N7rFXNcGzQbjU8YFLSPOa2n+7B02aqkC72jl3Fd/pyrF/cATJOFz6FUWo2qG?=
 =?us-ascii?Q?DS+EMHL7Rny796WTowdw0gJYcMrCuff39X+2u12AB+d7Gm+gIIISKQWgTd/R?=
 =?us-ascii?Q?6U4jRPNQdLF92YoEKkaKrooeJXi7awYqnomu0swlzVDELhAoNkdb3/KjQHvl?=
 =?us-ascii?Q?xVVXE7FqubnOUin7tvjAzv9wu6H+sp/pzWqfiVbMJGEWK1tzKxEp7EAyz2bS?=
 =?us-ascii?Q?n91GZ2bKFYzqwdL7rVc6Sy0D+j6XYntCcLZjrPaUr0RXWVOh9Qkmgg+6fUgj?=
 =?us-ascii?Q?qNFWhRnK2Q6XlOzciR9Fqea2iofpEUJ5oxTmM3CyPpnMr16FX99seFZF/1Fm?=
 =?us-ascii?Q?q6RoLpUKtFgPyH0XXkXYvqIx99WxBgbRj4l3obyruxLyPEJ7YQ+VuVeDtDOA?=
 =?us-ascii?Q?vX3pjiHxzIjJXUMzT2Z6Rwgbp7GphOurYoiL18dJjDGvX3vJioDEY15G/Te3?=
 =?us-ascii?Q?RkFS4UruSazJsYO1ghtsv/3v05XPGtEoei6fxs6HjgNt/WazFDdrC0GL8LdR?=
 =?us-ascii?Q?8HfuYY4GRwL3PKyIN3tAox9ODO055k+4uiQoJ9aVS8bDPYNvSS86r0S98eHj?=
 =?us-ascii?Q?9nJh2QScc1Fqh3lq9m3fXpyzhVqMp3EZK9f5MuJ6sVEUdTXDFk9+z0Pl+uif?=
 =?us-ascii?Q?BmM5q0rW6tl3XHT5Mf55XS94kxcnoY+23REoG67Ai7ut8rYiSxfz/X4WMvsA?=
 =?us-ascii?Q?paLRtMrZYcCbKuMpfQt3HC7uzDGCnNtEo3G8FY3ObuBsy7Yk1rMgS6eY7cMw?=
 =?us-ascii?Q?oOUjK2WzH0UdgMtq0JP2Ik+jvE2xuRMPmhI2oiFGJypArvf1P9jR+TIhMs4t?=
 =?us-ascii?Q?D9Q9YRv76GyJaQDwMEhesiEmIZ0oohWApjWKfGDoOhz8Q6Hf6555mcJrtDhl?=
 =?us-ascii?Q?AyrVRejwtQ5bIllCbmi+W2WqDZqt3dbr3H7PUi+ErGK2xKkC59Z4BDZQco0u?=
 =?us-ascii?Q?gvAt5R1lSnEG7sh6IUIeeaxnVXJio7nEh48sNk3/F9y9lzc09BIdDgT6kRO/?=
 =?us-ascii?Q?7WBaLiXQ5ZvjBKLHr69gnG6gZPB4/7drRGMDMH34TfllmXoQnvpvWTLROiOR?=
 =?us-ascii?Q?VrV8dr8Uag15MTXei7lMWY3Eyu0Nkmn6g9zggCYorbrCcobZT8Hfw6SstlSZ?=
 =?us-ascii?Q?9YDZJUin65ZwSiiZNLWxjdRmWQlHPlLt3Hd524Pf/jXYMU4xvrJcftJ+WRjI?=
 =?us-ascii?Q?bUgzGoMI3StdDG5eNHFM4Slqdg39UZyouDsrL4PSWzhjDLTbpw4EqiEduawk?=
 =?us-ascii?Q?zTiQ5Q=3D=3D?=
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
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c13e232-16ae-4f41-a306-08df68fe340d
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 18:28:31.4154
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB2667

iwl_pnvm_handle_section() computes

	u32 data_len =3D tlv_len - sizeof(*section);

in its IWL_UCODE_TLV_SEC_RT case without first checking that tlv_len is
at least sizeof(struct iwl_pnvm_section), which is 4.  tlv_len is read
verbatim from the TLV header and the only check it has passed by this
point, "if (len < tlv_len)", bounds it against the bytes left in the
parse buffer, not against any per-section minimum.  A SEC_RT TLV
declaring a length of 0, 1, 2 or 3 therefore wraps data_len to
0xfffffffc..0xffffffff.

On current trees that length is stored into pnvm_data->chunks[].len and
handed to dma_alloc_coherent() as an allocation size by
iwl_pcie_load_payloads_contig() or iwl_pcie_load_payloads_segments().
The ~4 GiB allocation fails and both call sites return -ENOMEM before
their memcpy(), so the practical result is that PNVM loading is
disabled for the device.  On 6.1.y the same arm instead does

	tmp =3D krealloc(pnvm_data, size + data_len, GFP_KERNEL);
	...
	memcpy(pnvm_data + size, section->data, data_len);

where size and data_len are both u32, so a preceding valid payload can
wrap the sum: krealloc() with a new size of 0 frees the buffer and
returns ZERO_SIZE_PTR, which passes the !tmp test, and the memcpy()
then runs with a ~4 GiB length.

The same arm also reads 4 bytes unconditionally, to compare them
against the deprecated 0xddddeeee separator, before anything has
established that 4 bytes of payload exist.  With the TLV at the end of
its backing allocation this is a genuine slab-out-of-bounds read,
reported by KASAN at that statement.

Add the missing minimum-length check at the top of the case, before
both the subtraction and the separator peek, so that an undersized
SEC_RT TLV is skipped and parsing continues with the next TLV.  The
check mirrors the one iwl_uefi_handle_tlv_mem_desc() already has over
its own 4-byte header, and the IWL_UCODE_TLV_PNVM_VERSION and
IWL_UCODE_TLV_HW_TYPE checks in this same switch.  No valid input
changes behaviour: a real SEC_RT section always carries its 4-byte
offset field, and the separator TLV is itself >=3D 4 bytes.

Fixes: 6972592850c0 ("iwlwifi: read and parse PNVM file")
Cc: stable@vger.kernel.org # 6.1+
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---
diff --git a/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c b/drivers/net/wir=
eless/intel/iwlwifi/fw/pnvm.c
--- a/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
+++ b/drivers/net/wireless/intel/iwlwifi/fw/pnvm.c
@@ -110,11 +110,20 @@
 			break;
 		case IWL_UCODE_TLV_SEC_RT: {
 			const struct iwl_pnvm_section *section =3D (const void *)data;
-			u32 data_len =3D tlv_len - sizeof(*section);
+			u32 data_len;
=20
 			IWL_DEBUG_FW(trans,
 				     "Got IWL_UCODE_TLV_SEC_RT len %d\n",
 				     tlv_len);
+
+			if (tlv_len < sizeof(*section)) {
+				IWL_DEBUG_FW(trans,
+					     "Invalid size for IWL_UCODE_TLV_SEC_RT (expected %zd, got %d)\n"=
,
+					     sizeof(*section), tlv_len);
+				break;
+			}
+
+			data_len =3D tlv_len - sizeof(*section);
=20
 			/* TODO: remove, this is a deprecated separator */
 			if (le32_to_cpup((const __le32 *)data) =3D=3D 0xddddeeee) {
