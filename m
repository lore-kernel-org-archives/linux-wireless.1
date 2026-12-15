Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322418;
	b=tPrN/co12EFPcbOs6IYd+bki1a7X5TKuKJmBDyptdmZOGbnEKzj2beZlD2LBPs0PZLXm
	 CqDHFQQ+6hXAs8xT9JqoPGa1RRxdny33qVg/qxf1x4nvCgN5MtIHy8MU5rWdLmQaufKEq
	 gXlE36UDZlZwGI0+50/y2Kj67a9PjSBEYL+TwCAdDt6ORz3ubUGIi1I2vZi8PSWrZ46SU
	 pqTNn3b7uyPfBX2MxGXIQxqILVCVH6JeTm9fp3AMFZMbZPuvELGgN8Js03O4O2czOzO9Q
	 6lhjbqQ4EUUjMPItfnre1KAOdJLH393Uj/0XEsl7dEyGqzE2QyB5xuqD3k8CTJOBkKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322418;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=;
	b=DDLjxxJPAGYoYxbtIkmXqSOgY02+T5Ng40KQ7LeUpQqitQL1WWyxRmdjEcoKZhhLTMnB
	 un0y/xQR43rFKqyigPW8RJrmPzmr8Gr1O50uWZkXmBBfYHppCkrz2p1TGY2qWpTN5E4UJ
	 VU/nNNiz0V7qSrYaIULnOMoR/MZOsMfPmTNFzButL97VJ15Xit8uMSjPUXQZyaNJgQu+2
	 4AkbFLeWS96RA1H9u/Vk8XgHli+1UnktbBdszhrRmngmm0jmtJVOaBfAfOiZcGYfqPD1T
	 vkpQJCkQBkqcSO8+IHMw0TEh939lT5CZPJSwDcOtqnA87SU2MVzLK5/ULJRL3b+4DuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OqeBvJA5;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ibIVk+m8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25142606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 08:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25142606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OqeBvJA5;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ibIVk+m8
X-UUID: 693d15b2f85f11f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=;
	b=OqeBvJA5QcRGmH0lFulXVymAPsVFQ60atsStlyFTIGg1+QrDQNtcJaLECEw/b2SzeE5qFeU67yUJJ4AGDZBK8VCanU28dNFuuUV6CpG1V8tcQ5fL7tDJraXA/InxEZu2spiR40pE8h4gScmYMM2ri8ZMysTO5c/Xb3VV6zNR3cE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:637e2e64-998d-4ff8-bb1f-30fad7447bba,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6e35d98a-04ee-40ef-95bc-e8a74dffca2e,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 693d15b2f85f11f1a7aecdb2598be72c-20261215
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <jeff.hsu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1719049021; Tue, 15 Dec 2026 16:13:29 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 16:13:28 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 16:13:28 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vpITXdt7J2pSGe/aQPuLI4JFx8AjBxwyCr49XElLM/GVRcXKIXUxS29Ik5+2e+yBTgcSh8kG292ngv7kCrRlVt1RisN4264aprt7FMfnt+t0udYxH0nR5acYJSR22mB3fxBsx6PyEJib2hyhTpSFAmtli2M2U1DdJT1Y8mVkoIIyffcDjYJdjgCztSP7Kxy8Rtxe3S4AWkjlqLtMlCfUilxqJRp4GTNlhBykB1+IdBo57EzFyL3aySeK8Ahglwtr4kxPs3ks4Uysaq18bSdv42E6yH9uQSPnkdva7qrolBhLoRFbHIeJbc7ArWYBJTL27yHDGDZctNXfPMbT3pvy/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=;
 b=RpM+vDF6M4uCZTA6IrBtL09wbhcTz7nxJosuDxQ4fqmJQ34FRNzkUEvH2ViO6NUuuApCNR5SgXdi7zQK3n+RMF0Gk93R20RzYCOYzAtfgdjhO3u3A1APrKFATIYF5Io/t21oqJhki/UD8JZDON0d1PYjS/Lo03OrY1DuryMD9z+LMvRrQL/aK5aeXOareuyWqwhv6NiJfvCW9G2DfX6idRxdq3dEUO+PTsUK+U5VWZu+oyM4bbu7E2CE87tPhvq0rNMMBqrPqsQrsk6UyMGM6b4QvOcyjsoCXVbbecR1KiyG0CI0od6rv7M9WbVWBVcBEIvgy+DHg9o3nasCWBSyVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v2CDtmBIlS3q8VGsyoz4N6ersf2lwmzAS31MDLH9NE4=;
 b=ibIVk+m8UFTGI4jcB+OBl/sZR2XovgYKm81kB91LJec48UM/x5i0VqeJ0sMm+Kln/qjjMOp0ZL6qfNfmw0xTJGCI4NDClG2mi947jdZmJC1AXRuMa3Py/ulmZWHRbm2ZrqY1fvg92IoZs/aLpQCwldkpx10Ldd+PxCDIeHHZMAk=
Received: from KL1PR03MB7850.apcprd03.prod.outlook.com (2603:1096:820:f0::12)
 by SG2PR03MB6585.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:13:25 +0000
Received: from KL1PR03MB7850.apcprd03.prod.outlook.com
 ([fe80::82cf:b39:95b4:2dc5]) by KL1PR03MB7850.apcprd03.prod.outlook.com
 ([fe80::82cf:b39:95b4:2dc5%7]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:13:25 +0000
From: =?utf-8?B?SmVmZiBIc3UgKOioseaWh+iAgCk=?= <Jeff.Hsu@mediatek.com>
To: =?utf-8?B?SkIgVHNhaSAo6JSh5b+X5b2sKQ==?= <Jb.Tsai@mediatek.com>,
	"nbd@nbd.name" <nbd@nbd.name>, "lorenzo@kernel.org" <lorenzo@kernel.org>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	Sean Wang <Sean.Wang@mediatek.com>
Subject: Re: [PATCH RESEND] wifi: mt76: mt7921: Add flag to control if need
 DMA re-init
Thread-Topic: [PATCH RESEND] wifi: mt76: mt7921: Add flag to control if need
 DMA re-init
Thread-Index: AQHdgfnTwqKDjKypGUKF4FAaetpHBbdMuGcAgBEb9AA=
Date: Tue, 15 Dec 2026 08:13:25 +0000
Message-ID: <8cce8ef26844d4d94cc88651046b01d949031770.camel@mediatek.com>
References: <20261202010935.1057906-1-jb.tsai@mediatek.com>
	 <b143d7b6-dfad-45f3-806f-c7312956e09c@nbd.name>
In-Reply-To: <b143d7b6-dfad-45f3-806f-c7312956e09c@nbd.name>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KL1PR03MB7850:EE_|SG2PR03MB6585:EE_
x-ms-publictraffictype: Email
client-request-id: 5170bffe-6cef-4858-a498-9949870d1203
request-id: b605ecb9-a799-4533-756f-08df5a834b17
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: u7NO6IU5yLkAEtfALxmFrS4A6QF/h6J/KVTpAH3SIZ/148wF7Zhh+YHYTt3vsy1C8nq3JFQofeeTtP9K2ZalBAfrE7WTRS9s3gyc0Qv5eEz19vyq8w8n4cDFfDOIKtdmmlTcF+d1wOMayw0hSbLwyXobwLv6/pCrhGB4pUZErSrpK9JUykcD/dbIpBKSGDpy6vGgZ51rfh2WJyj+zPwrCy24RN0ze1SiRZwCh1FIxv2pTcN88QYIDpM7s2az/sZ2cCjHMK5vOat+c4S2u2j0gBXXsvk9ZZHgPGV3BQueskSMd+4kk8rzcOSM0YEEEn8bPPJ592Irgt9CcFEbt5zGKJk9fPD7/ZakU/OYEkWhpm6kEgIyMSuRdCi7AV5CVvDjy8EnK5N5GtJV8ZskHvUNssay7RD5ew9j3i75Is9IgrPQNobOU0Bqr38AuR4qMS8Nc4rgAjUCjHx7/g00Sfjwbp44Fg6v1lTdbvMkBFCISIRmxPtD/mhl9hzlrfozM4LqE4cqEDWdYw/Ed69ANDZZ1Gay4JbkPWdZWjIE0GqTbLHFqyAMevo332Pt+z0YygajF8fQv2qm4VH5v2/Lpoh4ch6NbT+fFEIibYEjORGDAhsiN1npKJNZYsb7+bgHWYrEf47gAtLcm5nZwfv4TkVqOHmCQjSLCH5E6qMAzcRKs+0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?c1JmbFp2d1NpR2dkRy82OG1NMEJoUXNRRzZVcHlnbHlETGtrYjFiaGpZL2x0?=
 =?utf-8?B?ejZPREIyOEhLUDhsOCs5NUhjOXRwb3FjNnpMYVZVZ1crTVM1ZVhNeVUwK3Ix?=
 =?utf-8?B?bmcyN3o4MHlXQmFiNjl1YkwwbnN6VFhuSWc5OFZnQ1FzSEhxajgxSS9raVlC?=
 =?utf-8?B?NnJoVmRCeDczNWVIbEt5S3FFUFcrSXpKZDhlcXdRcmdZcWl1cmlsbnNDSFZJ?=
 =?utf-8?B?NTFMNTVaUm14SFVvL3dyWnY0VStnUjg0UFA2cWFpQUt4d1I4QU54MTNJMzJQ?=
 =?utf-8?B?eGlwZ0tYUzhleUNsT0pSTEM5dHdmSW5FRk4zbmZOcStRLzhvaUg5Y202anpi?=
 =?utf-8?B?SkpXY2orYzY2Z21aNVVnM2sxbDYwMk5Nd2VrWG9LT29HZlI2TGhhMWQrZEQx?=
 =?utf-8?B?OUJFM2M3NFFYRndacCs3Zk5Ba05MZ3E2cEozMW1KWWtEYXZIbS9UenhKT2NK?=
 =?utf-8?B?TGNSeGJMYkZiTkNhT3E2WExYQmZPNU1OTEJoREtSQS9MK0ZEMnZHTWswRUx5?=
 =?utf-8?B?SXVlNXdtYW1XVXVLQnZTOUFMSXFmNUZnQ2Zhc0c1cGhkaEd1YnZJdkJrQURZ?=
 =?utf-8?B?UFUvSFBSMnhTOXlGU0ptYTVVOXhjam50M3pMSTBrSEszVVRpVkhiU2dIUlFE?=
 =?utf-8?B?bGIzRzg0T2ZtRGxRNW9PcnYzZmV1V09vRDhES1l6MVNQKzFTS3FQL3BlN2Jv?=
 =?utf-8?B?K2FzUUtlVGduWUlVOHVDeTFJNnVTZzR0S0VuOE1GN1lEUEgrODVQcnpyKys1?=
 =?utf-8?B?dTlwTjBJMytzSmpFUEhYdUtSbitFOVYzbEtSM3dac0F6UWJKaTY2bGV1Z0RR?=
 =?utf-8?B?Mjg0cm10ODRjanNiOHVXQlNGaU91elpsUnc3aTZoOXdtcDFVbHBYS2NQRkRC?=
 =?utf-8?B?ajNzb2tVQWJnYXpNdmMza1RtdE9yQ0pXbm1Oc09HNFRlR1lKUDI0QUxwMGg2?=
 =?utf-8?B?eVZQQ1N6WXpuSVB5bWxtaG9USURBRHhRbWZ0Wjk3ZjVwRXRvQ01qZVVsUVdG?=
 =?utf-8?B?QXFCYUswSHFJM0FLMXVrcGhndDRoa2p0bklyUWdSaVFDcy82Z0FkazZBKzZo?=
 =?utf-8?B?SVFhQnpKRHNBeXRsUEtQTHJwby9CejZhTHl5cE15Z3BGT3dxM0JTaUEzbThx?=
 =?utf-8?B?eFo4dHliUW9ycUppYWs4ZEE0SGQveSt0U3dRdkdaWEVRTGFLZWlxTGVyVGEw?=
 =?utf-8?B?czFZZXBuYnJiSDkxM1JHQzdPMk5GMFNSZ1l0UFFBVy9DYWpyajVVeGRseW5Y?=
 =?utf-8?B?b0VYdERrQXh5VDFUbmk1bkh3UmVQUng1QnR4d3ZnM2NrT2VhalZvMG9ad1pq?=
 =?utf-8?B?eHl3MVcxaDNTREZObU5XcGIyMCttSVZiQ2RrQ1JEeUZQVkV0aHpJVjRGMmho?=
 =?utf-8?B?cGx0YWxGL29XZGY5VjZkSzZKZVh3bmh0RDRSUkRQZ0xsUVI0MXY2T2lRQzlo?=
 =?utf-8?B?aDBzVkt4RHBjajRwS2F5N0tMbzVwcUlXTUhSb3RQdCs1MHB0Nk9NMTgzbGlI?=
 =?utf-8?B?czlxc1RmMVhSWlRDQzFUSmVsSVh2eGxQN0QyVldNK0NQTTdVdUxoTlNZckYx?=
 =?utf-8?B?a093VVU1M0NrMjRrblg2ZjNqUDNHM3ZTNGpoY3dpS25RSW12K0FmbWdYbjB5?=
 =?utf-8?B?N1lBSjZhejExSHl3MnVQdzRFSDBPNTN1aEZhK2NtMVY3Sy9JeGN4WmpUalFI?=
 =?utf-8?B?V3Fzc2tzUWRUY2F2cmhBNForemlmb1lraWJLRVdLdEh0d3lrUS8yVG0xdlVn?=
 =?utf-8?B?ZVFtY1R0TERoc3RkUjBlS1UyT0Rzam9nL2lyNmdJWXUraWxYSmY0SmV0OFhI?=
 =?utf-8?B?U2JJTHdhRVpiQ2hsRUx6MjdHWmxtOVRoZ0l4ZWgra2RTZWsxWHBTRmFnek5u?=
 =?utf-8?B?eDZuNmUxWFh1NnA0ZXduSFd1QURhVVBoL1ZDSFp3U1Z2RGI4TnBSZmd3NlpW?=
 =?utf-8?B?K1EzVnVNZUtPRzMwVEpFQkNiT1YyeHU1MHNIeVFKNFNQc2d5YVJEejRPUG5M?=
 =?utf-8?B?ckhtdUFkWWtzeXJsNm5JNUJ5akNGcE1raEN4UDhMMGRtTEg0S2N4M1BwNit0?=
 =?utf-8?B?d3NzMG9hYW16SEp4cjlveXZ3TW0wZllNbGRFMG8zb2Y0cUNuWUZTZE9YZ0VY?=
 =?utf-8?B?VXArbitrUVRXUmRxQXZ2UE5oNTJwR3N6MGRST0hGNkdKakY3RUJ1R2RaS2s2?=
 =?utf-8?B?RWtiUDJTaHZSYWJVSlNkSXBYYmRxYmkxSVlWN1Zudm1xNzBZTHNCaXRkRzhB?=
 =?utf-8?B?NHVzL3ZoSEVieVB1b3IwbFQ0NkxtZ2IwNWJJSlBNQXFwS2FQeXZmSENZUWdE?=
 =?utf-8?B?bjdJNmVGWVN4QzBVM2JOb3JIRG41MnJWa21uRmMxY0o0TlBxQWM3Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <67F608ECC842BB448F84490D5DDE7B3F@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DnE6A97JWjv+A3YnYwGraigD20fe4c/LUz7VmHzU8M18pyKKAFgq+49gkrbcgktcofRr//6oqiV++7BkfE9SGDsjbyyYKWbNNl59LRRNH3lhP3JeIx2QKmX6MuGlVH29MTxHmXla6rjoCrxMCY5BQoQ2c3yyZMkdmclETtUhSznIG/O6yuaabk0RoKRlsMPqmrjqHxEfXy4Blhs99CCqGQgLMyPOPXSoQxrW3dJckKnZ6z1RjHHg1roW4ad5X5fTFQNmrEvdLP2RXsmzxP0PGnSzLIoUC0cCR7v6YK3/71NZptEFhS4Q7FmT4xFqtC9488slkAdsrY03FdlfCVkWDA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7850.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b605ecb9-a799-4533-756f-08df5a834b17
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:13:25.6662
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ok24STPQW3rIOFcthLv4jxpCpEV608hH9Lsyd4Pdc2gEWNXKf679rXB3AwkyEGfxC1FHAP6/AUwBC4XbEVJPJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR03MB6585
X-MTK: N

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDExOjU2ICswMTAwLCBGZWxpeCBGaWV0a2F1IHdyb3RlOg0K
PiBPbiAwMi4xMi4yNiAwMjowOSwgSkIgVHNhaSB3cm90ZToNCj4gPiBGcm9tOiBKZWZmIEhzdSA8
SmVmZi5Ic3VAbWVkaWF0ZWsuY29tPg0KPiA+IA0KPiA+IEFkZCBmbGFnKHNraXBfd3BkbWFfcmVp
bml0KSB0byBjb250cm9sIGlmIG5lZWQgZG8gRE1BIHJlLWluaXQNCj4gPiBtdDc5MjUgYWxyZWF5
IHVwc3RyZWFtIHNvIG10NzkyMSBhbHNvIG5lZWQgdGhhdCBmbGFnDQo+ID4gdG8gY29udHJvbCBp
dA0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IEplZmYgSHN1IDxKZWZmLkhzdUBtZWRpYXRlay5j
b20+DQo+IFdoeSBpcyB0aGlzIHBhdGNoIG5lZWRlZD8gRG9lc24ndCB0aGUgZmllbGQgZGVmYXVs
dCB0byBmYWxzZSBhbHJlYWR5Pw0KPiANCj4gLSBGZWxpeA0KDQpIaSBGZWxpeCwNCkJlY2F1c2Ug
d2UgZGlkbid0IGFzc2lnbiBhbiBpbml0aWFsIHZhbHVlIHRvIHRoaXMgZmllbGQsIGl0cyB2YWx1
ZQ0KZGVmYXVsdHMgdG8gd2hhdGV2ZXIgaXMgc3RvcmVkIGluIHBsYXRmb3JtIG1lbW9yeS4NCg0K
VG8gYXZvaWQgcG90ZW50aWFsIHBsYXRmb3JtLXJlbGF0ZWQgaXNzdWUsIHdlIHNob3VsZCBleHBs
aWNpdGx5IHNldCBpdA0KdG8gdGhlIGNvcnJlY3QgdmFsdWUuDQoNClRoYW5rcyENCkplZmYNCg==
