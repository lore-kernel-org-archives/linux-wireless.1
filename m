Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765204;
	b=uzemWiNxCnxxQJHDTolFr4mi6TqrSI4E9Cib5Z4QcG6creLBWL6Io5+v2n37c8Q7OkoA
	 K1C4Ei3DzxU141v1gff8ujnxYPNBdo5Tiz51f5mRCur5FNcg1dzvJtFgLiBqOVS51HD2o
	 IcU/MV2n5KKjx5wXLumZHmS5+BUuXUAkLUAlXqfL8lrx/GyJFsNjmS8flr69thy1tPUOI
	 w+8eiYbWyx+iS3aaOIE5u6OqHWB29AMrUEWKOR+QBlYe8hdg7LgZFgh4RGu41Z/lCPhtf
	 DdzLuGo2hjEv91ykfsne7PdPeSd2xuCZ2JYRMU1jDddG2Zx9vSBoWMMPcbmuH1UIT2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765204;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=vF1NmJFOvt3YXQmJ1/L//c0Yqz1RculqndeqfSwkSaQ=;
	b=201xHLVVk5fjgTXlPwXVuhji1Wq3v6mk5Hmc3qt4qEpL83INnoA4kJUnIjruQMNt72g8
	 APdifnCtanTbqvKgjKxUXoDAeW0Sv5drHoYCiiXCtLLlavywL8RtYLneps0wxvGD25LJe
	 1oqdsF+D81j9PiBlQnBkVmLTNIKjslCARje6H30S9oCzqczR77aXMRzohOgGOnco09en4
	 Y86f77uPpqCoH77q2iniWrpCW9wiQ3Xs0VnVYtMcWa6xIH9EtL+Q+SIucX1u9vkSA+eAg
	 lyQbIJx7ScCJZUAHdNPAO2sIhmMew94yef1gVmF+fLQXDoy4dJGX0dIlVJsGCk/fPAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="IwCWxD/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A441A606A68D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 21:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A441A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IwCWxD/f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765204; x=1828301204;
  h=from:to:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=vF1NmJFOvt3YXQmJ1/L//c0Yqz1RculqndeqfSwkSaQ=;
  b=IwCWxD/fy8aVnZH4hIAb0T95sXbvYNpZzhSOzSTeLR3JGyk5samGTFro
   5+xkp/sJdTcyrloXAFWdn4haK/gxejbhX0J3hTwBWUhGccxeRJqga4BEr
   zLKAkAm2+1jDp9sDaM75T6AFw9i4CK0zNC6LVwydya6gR1OW+KIVzrsVp
   JC1TOGx+ziav9oGVaHpQJG3v28sy++Swfb88xMKyIiYqTP/qfsab9Ycub
   cQoCP+PMtejOiAnHbddKXw1A+ZWu5YO4FUD68xZT1HkyCek6Vpjx0AFry
   M31SdkomcPsKWo47XIBbGxNOMmsflbLBp1OR/87RWrbJqEYyD8AscyhGc
   Q==;
X-CSE-ConnectionGUID: oUDsqfkvRT28K8c67elSdA==
X-CSE-MsgGUID: RsVaWtYWR1ajRIIgI71HsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5590391"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5590391"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:24:41 -0800
X-CSE-ConnectionGUID: dDKzGT0DQceMrzps9odY9Q==
X-CSE-MsgGUID: /oKpNo9xTz6QDPusWfuh0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16820517"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:24:42 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:24:40 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 13:24:40 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.35) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:24:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MRjEBO+yN8zlSaf11ZHiqfsMxgBNITS6sxfZEE3z7VzQovyumaXi5k/fjdMivzN6eKd9A46BwBXtEHY0oDy5vF9DnnfBuxkPGM3Mr+PhrIb0huC4XZZ/fJDOF+IO1yHolPYLN7I3ijOyb0mkMcxOEc5xxOw0RMBlCOUk8Db8DHaAht3x2U2bWxcy5jIrVAlOL8rRmm6aG4c6LZeZ2qZnY26gioTZcDtEcD53slJfU7KJHmHKPH4jsbDFPWbxdA7+a7TXWq91bDd/mUJIJiyXBZQZGZNbspRJpkbvJ4Zmk7b5JAQ1GBM7clPd5MMUedJii87pVpZ4PX3Siei+Z+n4yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vF1NmJFOvt3YXQmJ1/L//c0Yqz1RculqndeqfSwkSaQ=;
 b=N9B5esEZJP55A3hL+f9p+h8ra/aADP3GeL4DRzrhYMu7tEzWBkGN92nZB7gYrTkj4hx4LbqV4tfq//LM4wkjbe5Wxg0F7/FzRwk2KOsHa1Mi81VEb1eZQaDsuLXJZDHKgVAduihUbeGmNiQzNQCpeZXtufQWiQESFjoacYKEsqwsO8ekYwpCP7izuXPyqf63mLCSIdyoHH63CPxsUPQOBnbVr44yvc1WMrShYo0241A5wbHdbZXfrbn0aM/k1w2YDh0wqA89fItqFnO5g7di3Kh0uyGgJOLh4uxLNdiRCE2551rVLCLl80vFbINAq2FIihi20+12YG70JVAbs2/nOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by SJ2PR11MB8401.namprd11.prod.outlook.com
 (2603:10b6:a03:539::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 21:24:37 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 21:24:37 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: "Berg, Johannes" <johannes.berg@intel.com>, Linux Wireless
	<linux-wireless@vger.kernel.org>
Subject: pull-request: wifi: iwlwifi: fixes - 2026-02-08
Thread-Topic: pull-request: wifi: iwlwifi: fixes - 2026-02-08
Thread-Index: Ad2HWnSFbcwudQVUTV6sqqszLvoiZA==
Date: Tue, 8 Dec 2026 21:24:37 +0000
Message-ID: <IA3PR11MB72131369035E1E0BE8A93028A8A3562@IA3PR11MB721313.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|SJ2PR11MB8401:EE_
x-ms-office365-filtering-correlation-id: f6631965-ebed-4d5d-c61a-08df5571a99b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|261009223027099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: X0dsCmAdkwfdLH0TtOvM580Dh0x7ojwd7uSaRIaKwn4//LMg/a6I2sQzD/PnVyrdDcU+7DJaHVqbMkA/09znCMe6eQH+gz8B2oH5S7Btn5UKZvawG8wiP/om83Cn7FRTY6jPkmt2dqYcieXdOm7LkAtLWwT/tDIRsj66QMKcC6sxXeKsITaZy/J2tm/8VFbbKyxo4aIZvxFR2U+1uhqRGAuDESJskL6cOkOLs6o/m096MESTbwR91P1Dj01GMPBovhl3vEeqMd/55f0APotG1O5xVMnWwkGS1B1kZohq4yN9hoypjww6vfsWEuVU12a5XE5TTQFNSnYrjIZydA8fIn4uXbo53z1H8IgjDIhUHrq783UhO70SvF6CyKp8LhRuteZt1f/KcIBeiz+IG0ZXZgqRSq0uRIFFXmEECYIOW57nif0X4zHSXNjDluLHRSnBCcwPfSXRWr7klpyaqY+LqGiz0LoXvpT/MnLbPryykG70eoLrwDWB5j1WUqiX6GJRST7Zo7Yc5C9U2EDnRSPyRqZNtz9ZyM3qHqoXpLHL563D/ulJDISrcZOJgy4ZwoR4TwQ7eQ+hhyRodeyVDMNRc0EMAgD3Tka4tjyi4ny/w+ZIsnXl3xhzd40LUWUjWITQXcFlm+ou6JtOtZATTDGuQs+2cMRylGsAkGypFsmjG+eoy9spQFUZs6qNUSCV40yO
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UVBKRUhUUFF5RU9XN2FUM0FQQ3U1K2FmcGxZcWpTRVVHbWhsNjBVNjZHVXJT?=
 =?utf-8?B?Q1VnZ3I4d0lLREowTEl4S01rczBwWFkrelhNS2dGcURmMmYwaklrMS9teDd6?=
 =?utf-8?B?UVRkZC91UlpOY3U0WEFVTVgvaHlBbSt3ZGw1b1hlWE5GK3U0ajdOSGpadDd0?=
 =?utf-8?B?MG1MTkxKcWpQa1JwRjRiWDhYclBTK1g5a2Q5MktoSUpGYmNVOWFHc2kxZlZP?=
 =?utf-8?B?dDhvOFNZeDNOSTRVVmJjQXAybzZIVGJRN1dnRGc2R1RWeWEvUjhwcHZ2Y1JM?=
 =?utf-8?B?dVZpVHpkeDRJcithQk0ydkVZTmJrd0JPNExJbDArakt5RGpPV1V4djZVL0ZI?=
 =?utf-8?B?SmhqUE1IT05ZaHhBQkNvUnJvcHFvclR6VEdEK2VLRTMwSGEzSzNlT0V4dGN5?=
 =?utf-8?B?b0g0NmIxKzNXTUdIRGFXODNNbzhMZjB3bG4wZmZncVhlUlVPSXp3M2dBdzQ3?=
 =?utf-8?B?bjRrQVlnNytWdVZEbElHK0p3V3U1bmpFK2VueEo0cHFDd0F5SHo2dWFUWjRH?=
 =?utf-8?B?U01UbWJtVzFEeFIvd1BaTWN0Y1FBYkxLVmFOQ2xCVWxwZmRYSWJFRWdiQWZh?=
 =?utf-8?B?eWJKUjlKTFBNeUhZTWkxS3dYS3pRdVUxYWdaOUFkWUlmbXp3RWtsNlIxOEk2?=
 =?utf-8?B?ZUV3QWRBcEFDRXJiK0JjU0pXMkgrWjRJSmVibnltY0YzcEZyNGZQSVJEYUpK?=
 =?utf-8?B?eENhQlhId0lvSjJwTVdKa2RXUmdiMlZiaFVGYmozaUJIOXV1TjF5cVY2RC9O?=
 =?utf-8?B?c29EWjJsamlreUM5bFMvZ3dObndZampjdlJiZXRSUHhPSU81d2VPKzhRNzBk?=
 =?utf-8?B?UFlnbFJsTUs0T2wvTFhCWU9xWGhjQjdhN1ZuWFVjc1dLbDJzdW5DUGFQUStl?=
 =?utf-8?B?TjVQMGdYUUVETnY2dHVZSXdHRWRic3NsclMyNGpOMkN0Y0NRVWxHNkVORXp3?=
 =?utf-8?B?SER4N3VkMFhvVmNwMG9kUzVDS0pFQ2dkWGIvYnVOLzd6a0RIdGVhcCtkcVc5?=
 =?utf-8?B?MkpYai9zT0pPa3c5NlFtL2FlUnhWVy90S0U1NGVabnhuTkNWSTl5eUlHRDJm?=
 =?utf-8?B?bC9uNVgxYWJacVZYV1lsQ1c5RDBNMllJckNjV2dMRHNaNXNmWnNTSGlNT01J?=
 =?utf-8?B?aTBMTEU4VVlhWjFhZ2tmV0pIanNsNDRBM2V3MU5NL3BGSHRGMXlJOTUxLzhv?=
 =?utf-8?B?c2xqdERTZDNEbjl3YzdsOVJxNk9LRUVlU0owWWc4RGs0VlBlT1JvT1BYQUJJ?=
 =?utf-8?B?OWQxN2xUTUt1UlNVb0RIS1pWRFU5R1c0MUtXeFpPYStlU01CVUc4L3czY0xK?=
 =?utf-8?B?QURFMXdYNGVZYkhmUjJGREdUdmdUSnRIYjY1WmlITWpVTzVGd0NjSjAxNDh6?=
 =?utf-8?B?aWZTRmZ0Y3A2NzZDT1FkYzFmQWNIYjJhRGJKRWRyOTE5Q0ltTlNSc1MrMGtv?=
 =?utf-8?B?NVBKMXhsY09WVDJPdkZIRWJxYTNMVGgvcWhiYVlTL2EwdVNGZjA1RVAyVytJ?=
 =?utf-8?B?cUVHSTI4aWUvOURGcmJGM2RYaHJGQWtzZWhlWUlaaDIwT1pRU2kyQnhsR3dD?=
 =?utf-8?B?QTd4c242TVMrSXpsclBLZkdJM0RZRnJpWlc2SzIzbWU3WVVJaEg2K2IxcHQ4?=
 =?utf-8?B?WmxFRkNwOUFoOGQ1TE1OZ3h3RUtvVVlVMk9ZeWprRjEvQXFYQlJTMkt5MEFJ?=
 =?utf-8?B?VHFzR3dEczBQbHljejlZR0l1NUxJbFp1Wi8vZ2Urd0wrOCszSUM1dlRnbFBH?=
 =?utf-8?B?WEp0UjhWWE1iNjJQRGRGU2EwODBSZnl3TjhPQjM5ekFocXMxY1hkUmFPOUR2?=
 =?utf-8?B?V1VyMG9RaTIwSmJoa1gyRjlwcWc0RGw1TzkyWVdIU2dzWkZ1RVRxY0V4OTVK?=
 =?utf-8?B?bWZ0MnVNU1U4QWd4eEZRRVBoWGdjL0RMMUdyNU9lK1p5VkpCT1I1dVJYQVlE?=
 =?utf-8?B?OTVSZmh0NGF5OHBvRUlUL3ExeFdNOFRaL0tTMFNGR1hjR09xajN6YWxDN3NQ?=
 =?utf-8?B?SmtMaSt3Q3E0c08xNVNEN3JxbXZLcHV3aHV6QkZHYll6MVhJQU1HWEx6RHBJ?=
 =?utf-8?B?UGdwbm41VldmeFpXTENhRThPa3JVMTl6ajh1RmlwQStjb1A4akVZMmRMZHlr?=
 =?utf-8?B?QVBBOXRkZ2tkTWVEMWt4NlhMSmE2aE4zejFpcmovajl4MldzcjRsRGNSZ0pX?=
 =?utf-8?B?V2c4R0p1Y3ZGSUdUNHN6N0x1TzgzR2lOYnZuSXVKdlczWmJHcXRUYmhGRUs3?=
 =?utf-8?B?Z2FEUU14UG9mM3RzZE4zejRkYTJjRGNFVXBSWFRXZ01yaTY4eDFXakQ3TUdz?=
 =?utf-8?B?MCswOHAydndNVE1yZG5ZZmlKcUJEcWJPSGtQWlp0UFpLcUM5TzZXTjA1VUNk?=
 =?utf-8?Q?E4bDocEcbfzWEy98=3D?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked: Hfdz0Oat32smtSYlX7BLFolUFwvUGkYUybOruaZDvwC2PBWEnr+DuiLOhmrpo/iM4Fa/MQj/YSBtszbJogRrW28avlHPM6XSYPeanUHs5UjGR5v7ygHiVR3VLOLEwdfRR/EL6NKh14rMnSho95J2d2sXCvSehM61vbHULNfuz9AmD1byRk1q6DG1EIet1MSUJXygE+lQDtcVBAxtg5wy5yN3j1uv0Ig7+e3Ovvo5R2SMOWiqooJH9GOjhyEc1MjNYRfsLZ6+CcoXbMEXq1D44GOB8d97bjmIZVFTgMyd/0hyCCeCndKbkceMEiO3OR35NbhMDsEfXcqwnpiK1/jjTQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6631965-ebed-4d5d-c61a-08df5571a99b
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 21:24:37.4581
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: phA6FERq+pKTq99g6rdJvjd75SbhzBzAclsvZUVSdDEQ1VX7lx0yR8Q25SEpn95/S/RZAhXhaK3JWO+eO00DXms80KOwvn6WHjQhkYyimdIAQE4T1Y7f5emL+VToaZb7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8401
X-OriginatorOrg: intel.com

VGhlIGZvbGxvd2luZyBjaGFuZ2VzIHNpbmNlIGNvbW1pdCAyZGNkNDY4YWZmNDAwZjg1OWQ4ZTUy
MGU0MTgxNGU3ZmQzNWUzNWFhOg0KDQogIE1lcmdlIHRhZyAnbnhwd2lmaS1maXhlcy0yMDI2LTEy
LTAyJyBvZiBodHRwczovL2dpdGh1Yi5jb20vbnhwLXVwc3RyZWFtL254cHdpZmktbmV4dCAoMjAy
Ni0xMi0wMiAxMDo1NTo1OCAtMDgwMCkNCg0KYXJlIGF2YWlsYWJsZSBpbiB0aGUgR2l0IHJlcG9z
aXRvcnkgYXQ6DQoNCiAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5l
bC9naXQvaXdsd2lmaS9pd2x3aWZpLW5leHQuZ2l0LyB0YWdzL2l3bHdpZmktZml4ZXMtMjAyNi0x
Mi0wOA0KDQpmb3IgeW91IHRvIGZldGNoIGNoYW5nZXMgdXAgdG8gMzNhZTViOTI1NzU3ZDU1OWE3
NGMzNDYyMTg4MWI5ZTk5NDI5YTcwMToNCg0KICB3aWZpOiBpd2x3aWZpOiBtdm06IGZpeCB0aGUg
SEUgR0kvTFRGIHJlcG9ydGVkIGJ5IGEgdjEgZmlybXdhcmUgKDIwMjYtMTItMDggMjM6MTA6MTUg
KzAyMDApDQoNCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0NCndpZmk6IGl3bHdpZmk6IGZpeGVzIC0gMjAyNi0xMi0wOA0KDQpU
aGlzIGNvbnRhaW5zIDIgZml4ZXM6DQotIEZpeCBiZWFjb24gbm90aWYgc2l6ZSBjaGVjaw0KLSBy
ZXBvcnQgY29ycmVjdGx5IEhFIExURi9HSQ0KDQotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQpFbW1hbnVlbCBHcnVtYmFjaCAo
Mik6DQogICAgICB3aWZpOiBpd2x3aWZpOiBtdm06IGZpeCBiZWFjb24gbm90aWYgc2l6ZSBjaGVj
ayBmb3Igb2xkIFRYIEFQSQ0KICAgICAgd2lmaTogaXdsd2lmaTogbXZtOiBmaXggdGhlIEhFIEdJ
L0xURiByZXBvcnRlZCBieSBhIHYxIGZpcm13YXJlDQoNCiBkcml2ZXJzL25ldC93aXJlbGVzcy9p
bnRlbC9pd2x3aWZpL2Z3L2FwaS90eC5oICAgIHwgMTEgKysrKysrKy0tLS0NCiBkcml2ZXJzL25l
dC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL212bS9tYWMtY3R4dC5jIHwgMTEgKysrKysrKy0tLS0N
CiBkcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL212bS91dGlscy5jICAgIHwgIDQg
KystLQ0KIDMgZmlsZXMgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgMTAgZGVsZXRpb25zKC0p
DQo=
