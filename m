Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539413;
	b=dBxg4HHEgYmxAUfQdl3M5a8tHIQ4rppsQwl/QZ8KKZCVSSOPUP1jhNWyzVoAYJ7j4isQ
	 eOqsyAc2iBrDtis/EGeq1rKWeMlTFO0dhZPcBW7snqzt7pjIy9Geli8OaBJc+fZhR793f
	 DXQl0v7+LHb96gHaoJ6/+EUYojIi27xnbdMQOpGt8V05go17p8Zmy2abdx5thQNaCDbEe
	 uCviWRftXPLSJfDW0UhNRSLzxJUPZtZCO6hewW9UsktHRriehTgjAH1RpgKfUypiHqUb1
	 pU7Y73dPwB7JRkAqTU8X/Y8ru9P5sXhuTIWWPFFOs9hlXdMYM7VEy8iicsQPzFzAU3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=MbnJ9bfpMMRA/6AjYcobN2Fp1uvG7dLMtddoe5YjMCc=;
	b=bZojbemVfw6+QFuKt6xWj42kOrhGNrc/4h54xXJOal4ic8z7ZtimPhTSKb8QVZ1PJDw0
	 NSA8ZsKskW3yCeLofv1bCRScfu9rHsRjQYMo8lLOHV76thb92y1ok4Qh8lf0q43dy5iS7
	 LJV8z2UOpKzYr1xwpjzjWIKBbLV8RhzXT4I1MIOMHKDJ+njg0AXjg9H4jepHzETpYQEiR
	 Fe0iADf1P+c2g6M/lqhn5I/y//zeNeJlM9OCVNyk3mg9VoYhdLI71OW5A/TV2/m0VcpEo
	 U5vqWJFpY5cRN/vHT3sjk+qgbrb2kgnzK96rrqO/pVzGbUVPsgs5Xxovrtuj/97rTUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P6OH0Uxd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B55606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 10:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P6OH0Uxd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798539412; x=1830075412;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=MbnJ9bfpMMRA/6AjYcobN2Fp1uvG7dLMtddoe5YjMCc=;
  b=P6OH0UxdKUSfkYaguSkEkeuxspnuEHqlcCoV1pav+tUDsAY0T7TRyzf5
   DSzU7oJNiWOhmjxv+2JSiLOKMX0pStdqbKLq2lKntuClw5vHqEwUPyirj
   y5RhFof7RgcPc15+rT6NcPw+YnQTmbs1uSORalGFfwJp/J3cJY8Tbf7tR
   nOvtcOkWyPt9WKgXl5pWbitZsTRrjJG2R0KFcelCd+q3m4OlIj3ehRh8s
   EgOzrJPybwRVxFxDhFEFm+X7jlubV0nwJpFEOSN62SdqBA+XGE940mNXq
   cAHgvYbJQFyQCbvaZPPbNcfj0pR2s5TvYhyc3cSZriiIxcBASLtwZIvSE
   A==;
X-CSE-ConnectionGUID: 2SrfEqS6QdSSo+1ujLSegw==
X-CSE-MsgGUID: YG0jYuZnSx2tTKSl6639pw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7472465"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7472465"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:16:51 -0800
X-CSE-ConnectionGUID: qInEdh15TPqVQ9IvrqUSuQ==
X-CSE-MsgGUID: pIGL0S65QDOY8xqrrMub7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22083163"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:16:51 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 02:16:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 02:16:50 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.3) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 02:16:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SrVg2iVpNwF5HoxBzlf+nH+ZIPwUw4vFL8Dc12bbUbV5tpMRXYXNnbem6o53QzMzGUxQbFE5RFZS4+HHhVqTpxyRHtkXN5A3BWZKpFju0hkxtRCustaX8cekP4OZpZSyH1CBt1Qnb70cA7nbzp+wKTbP0m4CWK8Heb8Da9zWX5BKa+tXLynBQ/6WGIgFsjpQT81HRlRT94JkeCF8iBfyNnpiOILpdVY2zyfwaM2NhQHfjzHex6hpyoXd4ki8QmQT0YMObEnppvPS8YyiI1j8rcYLQMsJG/OAMsnGDUGE8x/3lVn30e58ZtqxhooJ2XKvHH3JY7Gd6dQCtKKM8xEBIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MbnJ9bfpMMRA/6AjYcobN2Fp1uvG7dLMtddoe5YjMCc=;
 b=a50YxFDkqH16voSBXD/Ax8nJxwo2U00PxmnTA5pauM5h6BoEn+lyffulbScAeUhA/AFnKhhsFpIsYagn1mV4j+8l+hDEQr5eyqBq5L0Q0xfkKKPZ10GBI1DufdTKcY9JfJvAUv526Jgt05Jh6/Qm2Ew3lAbUySrfyOe0OM63ZvFTX1Z0LCvk4OcSMyXLlvrv4zp/dfpXoCDUF1IFwru9t54J0TVHb/CMLAA+Iq/vV5/stLDwMFFvHdtp9sIoaYcBWM5v4sqomJj0GWlPIfJvu3fZV8uZ5bN0B4+EPe/sAW5HehkvFa+ArMXDnhom+O+T2EdmuMwFAPCdDpO+JdqWaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by CYYPR11MB8359.namprd11.prod.outlook.com
 (2603:10b6:930:ca::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 10:16:41 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 10:16:41 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "Berg, Johannes" <johannes.berg@intel.com>
Subject: RE: [PATCH v2] wifi: iwlwifi: mld: keep STA ID until removing from FW
Thread-Topic: [PATCH v2] wifi: iwlwifi: mld: keep STA ID until removing from
 FW
Thread-Index: AQHdlyaBjZyZJB36DUCIMthWxZmbjrdzzKqw
Date: Tue, 29 Dec 2026 10:16:40 +0000
Message-ID: <IA3PR11MB7213131EBDA978C1552A39DC45A321A@IA3PR11MB721313.namprd11.prod.outlook.com>
References: <20261229005207.c5537cbb480e.I5b301c02fdf9c0bac9e982b26e68d713e41f15f4@changeid>
In-Reply-To: <20261229005207.c5537cbb480e.I5b301c02fdf9c0bac9e982b26e68d713e41f15f4@changeid>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|CYYPR11MB8359:EE_
x-ms-office365-filtering-correlation-id: 7f0d452c-6e6e-47af-0b54-08df6594d4e1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|56012099006;
x-microsoft-antispam-message-info: wMjvau+enkiKbJhTeIRCFxTo1X/6O6wHR0WlKavqbQkkJymPN5FYNapEZNr46OxSH78O/9VRk/sp1DwiXaHDtT2VGQJhCS2ePH/p10xKORpIII+u/9zrlCZccJru1ldSScfdC9KTGiUfviqEwNRxiynb9+KMyKNHryMEC301f06cQZAPlq0y2LgRx5XVEx1h5+RIUxSb/GBA7sEgJCIWzhvyq/u7+ch3FaOCMr/SvIZMehPwtrPuDyNBVj3T9zuTJLaf5Ll+sws/1LAZT/tU8DbHcXrKjDowOqAHJQ2s8IpwhwnGrqF1bwjlqGyezRmBa186texCfD46v2zlYeC1KXty5plu9iEpCFOGNwImdLli5kX7496aRj8LviaZBYYrXFAFVt2uRyCQH7iMPvD/Gprk5tf82vOSxRmT+vxYNOIy5FK5tOJMm45ab2tbV4FNHetrpthT25R05uD8+Y5DinhO+WXRiRb62Jzkwpx0p5I7UbTI7yI1sXB+DAcLzH36f1+8KHHZvubW50O6EGb6ry+0vDxOxgkwrYIsiMiJSTq56YkRM8Ww3sjWZQ/1ejLnSuLhrbhvfdqhgvaa5uFjPcFI1Pe0AeSnRiydl1ZEodOoAqU2/enIPg2acJ05e1LqJs/QULo5ei1CLDB+ZihpkFsYJEaUHIVCNOEKg+1Ph2hA9oEVfaDKKcf7un96O+l18uJTIC8LsjhKILq/c1oIqZpzDNkWLxm0dbCiUyCHLNk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ek96YWxKMXVhaGplYy9sR1hpVkRjSmN5S3JtZ1ZKOHI4M2N6cGJTNERWOGhI?=
 =?utf-8?B?b0YyWWkzM0VsaUg2Q3dkNVQ0N2pxZ2ljTHJaNlRLaU44VXN3akE2S3JmbzBa?=
 =?utf-8?B?M3JDTDV3NjViSUwvRm5XVStucXZDN2MybnFjam9uNGVsVnRtU2NKQjZvWFc5?=
 =?utf-8?B?djlnRGdXOXZUalk5dUt1TGd4OExVT09paHhrREZQVGpQSGxEUC9hS2EzamI5?=
 =?utf-8?B?RGEyajRiTFFHN09aZktxN3J4aXh3YXk0RFVnMXUzUnhIVDd4cWtYNms4ZC8v?=
 =?utf-8?B?bDdHQmI5Y3Y4WWFxQmRlYU9ISjUxNjh5L29TVUx6bmVLR2xOcERINy95Nmh0?=
 =?utf-8?B?cXA0cy91N3FVbXhXQWtNUVpoZEJQWWR3a1JBSGV5by8xdmNrR1I1ZUhWc2Mr?=
 =?utf-8?B?OG1oN2dNMlg2bEJON244WXR1dWh5OGd1TlFlTS9KZWFWRzIwRUpnblRadXZm?=
 =?utf-8?B?STBVanl4ZUFkeTQ2YjJwWmMzMXVpbGJiMmcvaTVOa1l6OVpnSlRrcElZMGlX?=
 =?utf-8?B?QzlOMUc1QmN2L1hadmZZUjdFbEh3TStlNG8vZ0FCUzR2cW9tekFpTFhmdkRs?=
 =?utf-8?B?WUQzMmVwZzFpS2FiOFlwdHhSVzc0aC9uSnpYZUJGZ2FYTE5VRkFSK2hpMHh1?=
 =?utf-8?B?MG1tMVFIZ2JHSWp6Y0pLUGpwa08wcFQyTEJld3FhSkExSXBWZUNwajExU2tF?=
 =?utf-8?B?QmlVYTBKS1JFRkl1bkxQbDJ3bVhsTWQwRlpGbnJhK2JMcHRxc2lOVlZxeHpl?=
 =?utf-8?B?UEpxMGx3QTEvNUZXczI3L1pQZlBXaWlqcEtVNzNIanV3b0pBN2h4ejgzUE1Z?=
 =?utf-8?B?aWFhU2xRQnlaaVg1SmkveCt3cnR2UGM5VjJhZ0VDSEpNa1FqZWN3Nmh1OGJv?=
 =?utf-8?B?WFpiUFo1OW5QV0l5OFpGeGtjaFJnWkZnd3JRdDNzcDRoYlBoOWthR0xMSGtN?=
 =?utf-8?B?ZTlwYUR0WnN5STNPRHFrWFJLdkFnYzc0aDFZVUJZVkk1cGw4bWtOQ1lLNW1R?=
 =?utf-8?B?MEtrVUR3KytCalhyV0owNGJmeG8wN21UMld1SzAydlRibHQ5aUdLUVN2MXZi?=
 =?utf-8?B?K2pzZFp6eHFEMHpWZCsxTFVqZy9tcGhHWWVRbTFuZEphYjFTaG9yUEsvb011?=
 =?utf-8?B?S2RXVTZLV1lPa0haQWxncmYxcFpTdTVINEZsb3ZBSW1qQ2I0c2RqRGNIbzE1?=
 =?utf-8?B?cmEySDJMY29DVDRRcGJUaEVBR2V6eTRDeDR2MUwxMU9kS1RHV1g5aEdTMGlh?=
 =?utf-8?B?eDhWNGNuVlMwVkI0QjhyUHFtSTJYdGR4VnJwNU9ha3RtUkpRbFlDUWxvUHZh?=
 =?utf-8?B?ZjJEdHhEa0dtZWRBRy9wbjdYZHZ0UGcyQ0pCS3NzN3ZkcDNiS01wV2NISGx3?=
 =?utf-8?B?S0dXM0J2dzFoRnF5M2thdXJTbGlsbkQ5RnZkdFl6OXllWmFjcHY5R205RWRE?=
 =?utf-8?B?OUt5MXBubWQxM1dmYXp4dkJ2Z3YrV2UySENnVmdyTmlYVFI5K0lBay9IQjRK?=
 =?utf-8?B?SENubFNITGJDemx6M3dFLzB2cVhDcXNLUlNCajhlU29GTUtsVkcvNFd5cDV6?=
 =?utf-8?B?dkFKdUgremZGOXUyTXZMY1NVczNCa1d4Zmo1N2FER2UyZnQvMGJMek5wTTlv?=
 =?utf-8?B?WVNlazVsc21hcFB3MmhWblBudlVpSlFwSEl0d0JBbGxyeldOZGZORFdnM0Nm?=
 =?utf-8?B?VWVPVW9wSWJHbXVubHZ2aU5qYVdzYmwweEdFN1Rrb2Y0Q1VLR3RybjdlMjlo?=
 =?utf-8?B?a01ma0ZlMnMvbVZtSGFXNGtGTEZINURnY0xmaVViRVRjVUhjdzJEeTFwSEUy?=
 =?utf-8?B?Z0x2bVFhdFhtTFpTY2srL1J4WEVDTU5Ib3lRVVlXYnBPbU9wUjRyQVkweHl5?=
 =?utf-8?B?NHdlYy91eUpaMWFnUEZueHhKSlNmS1ZvOWlGZjJkN1dJNlZFd1B2SkwrcjlZ?=
 =?utf-8?B?TzA3RERiSktJblhoZXJRUFdiMERmNDdvYmNveXF1WGJQTHYvZGw2aXhNcFlz?=
 =?utf-8?B?REhsL3h1VTJMQnptdG81UlgwNWpzTnc5T3VrSU05UzU3OEhjZDNNMFJLUHZM?=
 =?utf-8?B?bHBZdlBadVcyM0xCVXk3V1VnYm9pNENIbk5WdG1QcHI3bzN6NHVpR1JPaWha?=
 =?utf-8?B?Vzdnczk4S1NpN0tMaWR4bHhqN2I5QitrcEFlTHU0MUdZb050d21lYXNVeFV2?=
 =?utf-8?B?WHFWdnF1a24zRUVxN2dnbks4dm1UMXdUVmJxeWUxZHR1K2FaWVBMY25HSGJ2?=
 =?utf-8?B?WnF1TDRJeWJJbUoxRG8rMnQyTWd6OG9kdHZjVkZ1TjJJMHd0dkJVRjRuUVJK?=
 =?utf-8?B?UVh3ZVNTM0JtYjNwTGw2K0VKVGVYZ3R1MjdSdHM1cVdRdTNCOHR1Kyt1S0oz?=
 =?utf-8?Q?BVEaDgX5lRDylGA4=3D?=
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
X-Exchange-RoutingPolicyChecked: VT/Eh0GtgYcH4GN+g+vO4OrHji+fjkcdyV+W4gWWxlzxQtOVf40jublEpmJGN8pPOg3oMsTQ7cQu4bfY+/I4tsFv4hvFG6cAV8vrKuFL0OKC+jkokDzafNV6ajH5sj1JY1fbKTlagg1AwaKn0pUnSHUjYDonBGoZEXs5NcBauIMsGg0OZ45JdMc/CMBRcKA67K3oI3TeybEBw1ySpjUamP3z0bLPhqdGY7++UHcOLDOMknWv+Ci04E1sf+D1HARFG5R2N9ud6OlTUN/mcc10TOLPnBu+XvK6BLAOaacxd2Pnam0vGFSvA+ebU1JNO7IKHPpcoM5psW90PlUsALt8IQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f0d452c-6e6e-47af-0b54-08df6594d4e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 10:16:40.9982
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4RmcXNgY2QZnnIkK/SxrpzNTOl7Ya4FB2FrfiVB91jbeeJBAUwo1ehGcWfdeeiggW+0hM0BB1Ly6qqxHH6OD3kpY+ZhkEIRgunPfWP1Lm3+38UGrDCGqggxZ/y2bdFHp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8359
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSm9oYW5uZXMgQmVyZyA8
am9oYW5uZXNAc2lwc29sdXRpb25zLm5ldD4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1iZXIgMjks
IDIwMjYgMTo1MiBBTQ0KPiBUbzogbGludXgtd2lyZWxlc3NAdmdlci5rZXJuZWwub3JnDQo+IENj
OiBCZXJnLCBKb2hhbm5lcyA8am9oYW5uZXMuYmVyZ0BpbnRlbC5jb20+DQo+IFN1YmplY3Q6IFtQ
QVRDSCB2Ml0gd2lmaTogaXdsd2lmaTogbWxkOiBrZWVwIFNUQSBJRCB1bnRpbCByZW1vdmluZyBm
cm9tIEZXDQo+IA0KPiBGcm9tOiBKb2hhbm5lcyBCZXJnIDxqb2hhbm5lcy5iZXJnQGludGVsLmNv
bT4NCj4gDQo+IEluIHByZV9yY3VfcmVtb3ZlIHRoZSBzdGF0aW9uJ3MgZW50cmllcyBpbiBmd19p
ZF90b19saW5rX3N0YVtdIGFyZSBzZXQgdG8gTlVMTCwNCj4gd2hpY2ggdGhlbiBhbGxvd3MgSUQg
cmV1c2UsIGJ1dCB0aGUgcmVtb3ZhbCBmcm9tIEZXIGlzIG9ubHkgbGF0ZXIuIFRoaXMgY2FuIG5v
dw0KPiAoZHVlIHRvIGFzeW5jIGRlc3Ryb3kpIGhhcHBlbiBhZnRlciBhIG5ldyBzdGF0aW9uIGlz
IGFkZGVkLCB3aGljaCBjb3VsZCB0aGVuIGdldA0KPiB0aGUgc2FtZSBJRCwgY2xhc2hpbmcgaW4g
RlcuDQo+IA0KPiBTZXQgdGhlIGVudHJ5IHRvIGFuIGVycm9yIHBvaW50ZXIgdG8gcHJldmVudCB0
aGUgSUQgcmV1c2UsIGl0J2xsIGJlIGNsZWFyZWQgYnkNCj4gaXdsX21sZF9yZW1vdmVfbGlua19z
dGEoKSBsYXRlci4NCj4gDQo+IFRMQyBhbmQgQkEgbm90aWZpY2F0aW9ucyBjb3VsZCBub3cgY29t
ZSBiZXR3ZWVuIHRoZSB0d28sIHNvIGRyb3AgdGhvc2Ugc2lsZW50bHkNCj4gaWYgdGhlIHN0YXRp
b24gaXMgaW4gdGhlIG5ldyBzdGF0ZSAoRlcgb25seSkgYW5kIGRvbid0IGNvbXBsYWluIGFib3V0
IGl0Lg0KPiANCj4gRml4ZXM6IGZhODNiMTNhZTRmNyAoIndpZmk6IG1hYzgwMjExOiBkZXN0cm95
IEFQIHN0YXRpb25zIGFzeW5jaHJvbm91c2x5IikNCj4gU2lnbmVkLW9mZi1ieTogSm9oYW5uZXMg
QmVyZyA8am9oYW5uZXMuYmVyZ0BpbnRlbC5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9uZXQvd2ly
ZWxlc3MvaW50ZWwvaXdsd2lmaS9tbGQvbWFjODAyMTEuYyB8IDIgKy0NCj4gIGRyaXZlcnMvbmV0
L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbWxkL3RsYy5jICAgICAgfCA0ICsrKysNCj4gIGRyaXZl
cnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbWxkL3R4LmMgICAgICAgfCA5ICsrKysrKy0t
LQ0KPiAgMyBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQ0K
PiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbWxk
L21hYzgwMjExLmMNCj4gYi9kcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL21sZC9t
YWM4MDIxMS5jDQo+IGluZGV4IDNmNDU4ZjkxOWMyYS4uODk3ZDE5YWJiOGIzIDEwMDY0NA0KPiAt
LS0gYS9kcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL21sZC9tYWM4MDIxMS5jDQo+
ICsrKyBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbWxkL21hYzgwMjExLmMN
Cj4gQEAgLTI2MTYsNyArMjYxNiw3IEBAIHN0YXRpYyB2b2lkIGl3bF9tbGRfc3RhX3ByZV9yY3Vf
cmVtb3ZlKHN0cnVjdA0KPiBpZWVlODAyMTFfaHcgKmh3LA0KPiANCj4gIAlmb3JfZWFjaF9tbGRf
bGlua19zdGEobWxkX3N0YSwgbWxkX2xpbmtfc3RhLCBsaW5rX2lkKQ0KPiAgCQlSQ1VfSU5JVF9Q
T0lOVEVSKG1sZC0+ZndfaWRfdG9fbGlua19zdGFbbWxkX2xpbmtfc3RhLQ0KPiA+ZndfaWRdLA0K
PiAtCQkJCSBOVUxMKTsNCj4gKwkJCQkgRVJSX1BUUigtRU5PRU5UKSk7DQo+IA0KPiAgCWlmIChz
dGEgPT0gbWxkX3ZpZi0+YXBfc3RhKQ0KPiAgCQltbGRfdmlmLT5hcF9zdGEgPSBOVUxMOw0KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9tbGQvdGxjLmMN
Cj4gYi9kcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL21sZC90bGMuYw0KPiBpbmRl
eCBhZjI4YzNiZDVjOTAuLjU4YmZhZmUxZmJiNCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQv
d2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9tbGQvdGxjLmMNCj4gKysrIGIvZHJpdmVycy9uZXQvd2ly
ZWxlc3MvaW50ZWwvaXdsd2lmaS9tbGQvdGxjLmMNCj4gQEAgLTk0MSw2ICs5NDEsMTAgQEAgdm9p
ZCBpd2xfbWxkX2hhbmRsZV90bGNfbm90aWYoc3RydWN0IGl3bF9tbGQgKm1sZCwNCj4gIAlsaW5r
X3N0YSA9IHdpcGh5X2RlcmVmZXJlbmNlKG1sZC0+d2lwaHksDQo+ICAJCQkJICAgICBtbGQtPmZ3
X2lkX3RvX2xpbmtfc3RhW25vdGlmLT5zdGFfaWRdKTsNCj4gDQo+ICsJLyogc3RhdGlvbiBpcyBi
ZWluZyByZW1vdmVkICovDQo+ICsJaWYgKGxpbmtfc3RhID09IEVSUl9QVFIoLUVOT0VOVCkpDQo+
ICsJCXJldHVybjsNCj4gKw0KPiAgCWlmIChXQVJOKElTX0VSUl9PUl9OVUxMKGxpbmtfc3RhKSwN
Cj4gIAkJICJsaW5rX3N0YSBvZiBzdGEgaWQgKCVkKSBkb2Vzbid0IGV4aXN0XG4iLCBub3RpZi0+
c3RhX2lkKSkNCj4gIAkJcmV0dXJuOw0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxl
c3MvaW50ZWwvaXdsd2lmaS9tbGQvdHguYw0KPiBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVs
L2l3bHdpZmkvbWxkL3R4LmMNCj4gaW5kZXggMzJkZjdmNzIyOGMyLi40YmMwYWYwNzRiYjkgMTAw
NjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbWxkL3R4LmMN
Cj4gKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9tbGQvdHguYw0KPiBA
QCAtMTM3NSwxNSArMTM3NSwxMyBAQCB2b2lkIGl3bF9tbGRfaGFuZGxlX3R4X3Jlc3Bfbm90aWYo
c3RydWN0IGl3bF9tbGQNCj4gKm1sZCwNCj4gDQo+ICAJbGlua19zdGEgPSByY3VfZGVyZWZlcmVu
Y2UobWxkLT5md19pZF90b19saW5rX3N0YVtzdGFfaWRdKTsNCj4gIAlpZiAoIWxpbmtfc3RhKSB7
DQo+IC0JCS8qIFRoaXMgY2FuIGhhcHBlbiBpZiB0aGUgVFggY21kIHdhcyBzZW50IGJlZm9yZQ0K
PiBwcmVfcmN1X3JlbW92ZQ0KPiAtCQkgKiBidXQgdGhlIFRYIHJlc3BvbnNlIHdhcyByZWNlaXZl
ZCBhZnRlcg0KPiAtCQkgKi8NCj4gIAkJSVdMX0RFQlVHX1RYX1JFUExZKG1sZCwNCj4gIAkJCQkg
ICAiR290IHZhbGlkIHN0YV9pZCAoJWQpIGJ1dCBzdGEgaXMgTlVMTFxuIiwNCj4gIAkJCQkgICBz
dGFfaWQpOw0KPiAgCQlnb3RvIG91dDsNCj4gIAl9DQo+IA0KPiArCS8qIGludGVybmFsIHN0YXRp
b24sIG9yIFRYIHJlc3BvbnNlIGNhbWUgYWZ0ZXIgcHJlX3JjdV9yZW1vdmUgKi8NCj4gIAlpZiAo
SVNfRVJSKGxpbmtfc3RhKSkNCj4gIAkJZ290byBvdXQ7IA0KPiANCj4gQEAgLTE2MDgsNiArMTYw
NiwxMSBAQCB2b2lkIGl3bF9tbGRfaGFuZGxlX2NvbXByZXNzZWRfYmFfbm90aWYoc3RydWN0DQo+
IGl3bF9tbGQgKm1sZCwNCj4gIAlyY3VfcmVhZF9sb2NrKCk7DQo+IA0KPiAgCWxpbmtfc3RhID0g
cmN1X2RlcmVmZXJlbmNlKG1sZC0+ZndfaWRfdG9fbGlua19zdGFbc3RhX2lkXSk7DQo+ICsNCj4g
KwkvKiBzdGF0aW9uIGlzIGJlaW5nIHJlbW92ZWQgKi8NCj4gKwlpZiAobGlua19zdGEgPT0gRVJS
X1BUUigtRU5PRU5UKSkNCj4gKwkJZ290byBvdXQ7DQo+ICsNCj4gIAlpZiAoSVdMX0ZXX0NIRUNL
KG1sZCwgSVNfRVJSX09SX05VTEwobGlua19zdGEpLA0KPiAgCQkJICJHb3QgdmFsaWQgc3RhX2lk
ICglZCkgYnV0IGxpbmtfc3RhIGlzIE5VTExcbiIsDQo+ICAJCQkgc3RhX2lkKSkNCj4gLS0NCj4g
Mi41Ni4xDQpXaGF0IGFib3V0IGl3bF9tbGRfZGVsX2JhIGFuZCBpd2xfbWxkX3JlbGVhc2VfZnJh
bWVzX2Zyb21fbm90aWY/DQpUaGVyZSBpcyBhIHNlY29uZCB0ZWFyZG93biBvZiBSWCBCQSBpbiBf
X3N0YV9pbmZvX2Rlc3Ryb3lfcGFydDIsDQpUaGlzIGNhbiBsZWFkIHRvIGEgd2FybmluZyB0aGVy
ZQ0KPiANCg0K
