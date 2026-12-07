Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637312;
	b=wgjms2VB+K16herUZk7Ng9Y4G8mjShggNgKnXBGGVAKuXoFMvFNixNaB6SjYwwrBmuFM
	 sU2N2Jb9EiKo9hSV6smSeNo3N7lots6nUPrNcZ7sq9XWzHsfUeo4OG0aE7B8trxbGZ3Sv
	 FCtaS2Y6bJCAm4sWX95aj4tU/6/b4OhbpLtrDvqVDR5jGrgmyOi8vJ8C7sAfp7iY73hPO
	 ZlUo9qVcMHJOBYYnqpphWCEZhSYraO8b7GekGsCA2tkZCu0a2s5+UnmEd+/aiAAsISlDa
	 zZasE5CG83g1TFRBewdDJHSVqZlge73bYzznnOPRiXbcohd3IYLb1xh68FCJ8H5Y72w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637312;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hTyQ1jtgrRYHkjP9Q3Xyr8ZbXScuui3+oqPx1BFXi9s=;
	b=lf0JuYSCVAMOYbuld/YzkTbNi85T84Os+ra1naTdD4dMyEVUFNbflSMwUI33ZzKaxaQs
	 7PBvvpphaYMQJesvqrsW0vnn8vWRt+elDdlmtunIM4KOgtqHAgHAqMmoW1wIX/3j41W0x
	 AEXQxFTQ+rSSvvviomJDAGYS5kC5Ln7Jysj7yoIgdePMfmjqkDnR/6DNRU1azoHMeSJo1
	 1K+p1QIw/HFAx7H5OGIi9mF0truJ6fd2gmvfmDVBom1hw/AJtQB+W21OuwWQXfsB/jg3x
	 lRe7ryohzv+Nvf4dFV0+mxQRbNivPw9U22xNYaFg/2meCbX78mfUvV8iTc3Kf1B5pnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=selector2 header.b=LOLQYe9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.124
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11022124.outbound.protection.outlook.com [52.101.53.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE1E606A31D
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=selector2 header.b=LOLQYe9J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CZLpS8pMvhQxYWs7PJWrHEWxS+GWSlHQBiaLk84TT8mGPqO39LzmamTSU1qGYTFd/Ev0k2DIhV6MMDET0W+oRm103EClnxwEWRdmU7pZ3AT+5/WufikEeHw8ePyfBKjz2qzpfReXzHBc37VyvnVIhGQd6Ld50jUKFV0P2M/0GThP/a8cd0OrsdXLI/shfN+yELDZ6/DQV+EbafPUt6KcWP2HsCwhK3g3gOdP9QfvPPIyBgTmaT/SN/mtRMtDNmkJ8ukjP40DT/4UhlNyErAkiJVXr4AI/SnPb8G+ugcs+tHTB6V2WkIfFN7yG6zL2RscX1klhnhl8wchfZL3plQyOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hTyQ1jtgrRYHkjP9Q3Xyr8ZbXScuui3+oqPx1BFXi9s=;
 b=OxA6OSIovzrzyJabmHwCGqfGtoMbyT1ae2Ifrl/vDn6c3ka2wnRCUaMD2DBYvBQx3wUpjOhzD34GxBj0bW0mRSMzAQdUuYohGhtqdmzJLqPDlDqbmhmbQAV8LQMeS1H52p7ygPaLAPj7q0P2jM2P18K3EzBhsQuZEkOFo3J2s1PgNuWCZxP/WhQfRrO8soOeYh1Jp8nPMXzp4nVbDIOsk4xGfU1mRlD64l/mpdMAD34TrkRH3y9qCejmYBwM+4oulvNRbGNykVIPi9qPJxVCw95IHA42PT90wdgwlYTfzl0hr6qbxtMKf1YNYR6QnuVSENrGGnx45KrLf69MxYbJ3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mit.edu; dmarc=pass action=none header.from=mit.edu; dkim=pass
 header.d=mit.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hTyQ1jtgrRYHkjP9Q3Xyr8ZbXScuui3+oqPx1BFXi9s=;
 b=LOLQYe9Jh9R3+igDeBto23dJUE44sI2l5vpOs33SKXXXREcP3Bg3CkPWZhdbz74N7kc/dkKHVHhy3Sid0ACD7Zq28IJX3Z7HbcTS+dksf3lOkx4CYQ0ETI3khifp0FA2lDAzZj0YA74eHV115BMM4aDvskTwA3mRdBXkQJPZCCE=
Received: from DSWPR01MB999764.prod.exchangelabs.com (2603:10b6:8:3c8::10) by
 BL3PR01MB6898.prod.exchangelabs.com (2603:10b6:208:355::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Mon, 7 Dec 2026 09:55:09 +0000
Received: from DSWPR01MB999764.prod.exchangelabs.com
 ([fe80::dfc6:61ad:11bf:c31d]) by DSWPR01MB999764.prod.exchangelabs.com
 ([fe80::dfc6:61ad:11bf:c31d%2]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 09:55:09 +0000
From: Anders Kaseorg <andersk@mit.edu>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder
 Lee <ryder.lee@mediatek.com>
CC: Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
	<sean.wang@mediatek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
Subject: Re: [BUG] wifi: mt76: mt7925: ADDBA SSN lags the hardware sequence
 number
Thread-Topic: [BUG] wifi: mt76: mt7925: ADDBA SSN lags the hardware sequence
 number
Thread-Index: AQHdZUO2sk4+H8DrqUWVdOCZi5gbYLdRlwD8
Date: Mon, 7 Dec 2026 09:55:09 +0000
Message-ID:
 <DSWPR01MB999764F42E8692A5E54C54BEBFB4572@DSWPR01MB999764.prod.exchangelabs.com>
References: <3d6796cc-6f45-4bc0-80a3-ceb7af8a3767@mit.edu>
In-Reply-To: <3d6796cc-6f45-4bc0-80a3-ceb7af8a3767@mit.edu>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mit.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSWPR01MB999764:EE_|BL3PR01MB6898:EE_
x-ms-office365-filtering-correlation-id: 69d89d00-6190-4ee5-5bbf-08df54482e2f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|786006|11063799006|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261022075727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 Gq/Dtdbfc8Y997dakFRP83hxV0viIYvdVy1nUlMMp1B1XSRH5SBUEiJh75wdgpbp7bA4ONpOUR0akqlkPV/VPS9qktYOTuZ3RpyTlBuo2i3Ec7GCs5PUbs8sTwf3u7oRNV3PXfjpaII8ytYTtrlc3gwjNqcjZAxl3t+PatyeEjB8sy6HeA0j/dr1Ha1JMNhwrK3gPNk5ph6rBIr4XNWi6BTBltcYCLuFFi7geiHRwFQtDomKZIBsVveeB2KFrOQLj4IvI2H6V1uU4efrjPbVaJSiFWGNKoaH9jJyjNwCCe+HhR8bke59mgrmtGxdSDQcospEG3s/3Ech1a+ow4XrK4POPmCo9+j1LF9s6pXT/GpkBAVtnJ/c3zeFLJdZ8Zk1V201vr+o+npQ1oiQQGxzBuYSu2JjQUCpTwZ0YkOArTozAHyu2WqQrubBAsUMeDXxWf6ipJiET0HHhUbwd/cWvHlfuT6PAvTEOYgomP53q2fl0hz5WhSTXpmJPa3HZe4bFiMix2lD6qF2jr+OtbtpZCHZ5mgLP4tlz3gLwlMdqFoxXc8NwLadL/PrMCJ3VRiAvzrpPYRpAVGygHEvJ0b7m7rholss9o4w0S4WtD3FEFYp6cex62mbTx3e5Twv+yBQNOUHAx1l6wkzzA2cSwvq/6iPoN6p6rwVvyqsoNIeHYU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR01MB999764.prod.exchangelabs.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(786006)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261022075727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?Windows-1252?Q?im72nxzG/uMvib65L4H3/8lOzpYNtn9FyNgVPmOCwp66lpYmTHuxcdxs?=
 =?Windows-1252?Q?7T895FFbjVM/E/aIXpeGSPxwRdjE2ehm6uecr6ZTDyppNdBeMCd4bEMR?=
 =?Windows-1252?Q?E3YBRK0OSjRzTsoa3nUCzHZHS5rrABss77QYqYjyAQV3PEs+hUIjMc8/?=
 =?Windows-1252?Q?GGiVpKA7HLoR2NfRDsLRjfs5KFzMdNzNFIKV6/dhAyQabHkPaUhFst4E?=
 =?Windows-1252?Q?d2yigud+YSI4qSy/dca3k8kTtZyRdmw2eDfPLzmBvrX6RxEP+AIsLo8F?=
 =?Windows-1252?Q?q5LbFc1Lb3vq5HLbdzK6KlOq6Ip3YFrisi5tzrmmVo9ksKAnly5zrn6+?=
 =?Windows-1252?Q?LZF2f8s6iFsgx+XGou0ZGkrA+T66N4DWg9cHt+LiE+VJEfl5gfvjEkzn?=
 =?Windows-1252?Q?WRqkVu+gC3kLil0sgj6WXcFomKNa2NMQ+Et2x6Rfm1b3oB7J117Qk5RV?=
 =?Windows-1252?Q?SIZgNu2epzw8i1LWqDWkPKGg4ru6zRv3ZEo2hGJsSqBP4NyoudlVDgPh?=
 =?Windows-1252?Q?DXj5rWPKscKtVsbQy/ZNoMmewP76v1npirQbFx8qflzyhAJOS+3HAv4K?=
 =?Windows-1252?Q?yxPae6DMiSNKAAGm2bS+6p0SxrdxzrCMdS/suAyd9QnDtjLS1m/KU/Kg?=
 =?Windows-1252?Q?2DMQk4aFTRAgjCPYet/bbotB/1YpuRc5p3v8d98OWajwysbXvN4SZTlB?=
 =?Windows-1252?Q?8dwhLsvgoSYtGpBQgriv/yCgjN5ewddfk5oXQJOXs32buTTVatJfLVwe?=
 =?Windows-1252?Q?pCVc50aLVYyCs9NmhNkxo5O0eF9cFnJkoyMtCYxLvKShz81HvqKEHR7N?=
 =?Windows-1252?Q?XU3nHAK/jKojQI+k7jU5F9vjEIuPGYfJ9GxcGI2lvmUy56mytoihhK+F?=
 =?Windows-1252?Q?sYHaYU6Qnk0YRfziAfDI8W3D3bRT8IlikfCpvUf/E+fsUWYGxsr5Xe8T?=
 =?Windows-1252?Q?3xlhkszPMqR0eDS2umrLAJT645VMrVdTP8HG6f16XR0lSWjLV404NTxp?=
 =?Windows-1252?Q?3s2djPpINUJeSl0NekPpIm5lPh1z6WJ7eXYkog8fXJbsmGYxekKadDqS?=
 =?Windows-1252?Q?q5+wNjGInUWjvZf/ZxpSrMlygVMlrfgZRBhPp7d3NlH4pH82H9hlNI7J?=
 =?Windows-1252?Q?ZRqGVLBoACRWXTfcr1PWD6lfpWn98UA1mHErkhQDaUWfzNy6DL3gcRft?=
 =?Windows-1252?Q?h8wFVXTS6VAdnYECpHSm/eSpbKuoJMpk28g2Y7a0MUcLFSS+AYrDaj8X?=
 =?Windows-1252?Q?3snFX0xdKzKnXEBcVhOXnqNdfC9sDhZtLtWbsVRZAGz70JvEsDa5D9Sg?=
 =?Windows-1252?Q?aopg90J72sk0QSB2EfGmhz2vsGenJYfkyw8AzGIiJmgDtLPBlVahhiGi?=
 =?Windows-1252?Q?FkzEkeydE19cw4ptOgN/WM+11vBnGH6G4sspM0kr2HNVzduEkD1WjAYw?=
 =?Windows-1252?Q?MRJgk+hgWJ/kkl2Pa2VXzZ9gpqtaytwSZ1+25MqrorY1GICpLKL49K8E?=
 =?Windows-1252?Q?YBJLbIwTa/m+/AV1xyDj90W+f0nlR6tC3engPv5DBSNLXiVFvsZQ7JVP?=
 =?Windows-1252?Q?2BIxC1XUQXDIpAtY1cTDlGt9OBdWs3QrCDgLuM0zEe72yvwM/hKrqhDc?=
 =?Windows-1252?Q?6Ynff81O7y4StRu+qKVcHE4UOfJ9NHmRkjAaRu1WD97qf8mpTLVue1Ac?=
 =?Windows-1252?Q?M/cormFSf+7qmnrPaWE+4uJR181ZIdM0E/AUxpXUSMI91A81+SXyJkwv?=
 =?Windows-1252?Q?zZkSootp8FbHpfctC0bswbSD9CpFHKL6FldlAWaHYUibwpx/3nA2P/fc?=
 =?Windows-1252?Q?dUOthZMHB1vudOKqPNOq0a2ePj+aAEA9ofKHYQGTXlnMFDjl?=
Content-Type: text/plain; charset="Windows-1252"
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
X-OriginatorOrg: mit.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DSWPR01MB999764.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69d89d00-6190-4ee5-5bbf-08df54482e2f
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:55:09.8559
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 64afd9ba-0ecf-4acf-bc36-935f6235ba8b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e3Sc/lKQrylbR7eBR4Ac4nL3slfgXiE2v4aWpedtHtKzJ59UR3vNx+kqTqdxUjrs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR01MB6898

Follow-up: with firmware 20261126 and Devin Wittmayer=92s series [1] (backp=
orted to 7.3.7), the stall is gone, because the firmware now sends the ADDB=
A itself. With 20261126 but without that series, mac80211=92s own sessions =
bring it back every ~15 s. mt7925 still doesn=92t set params->ssn, which ma=
tters for older firmware.=0A=
=0A=
[1] https://lore.kernel.org/linux-wireless/20261204020518.10166-1-lucid_duc=
k@justthetip.ca/=0A=
=0A=
Anders=0A=
