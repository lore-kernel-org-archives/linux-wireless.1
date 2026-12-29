Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527156;
	b=Ncz5IJpaSJAH4UILNmTR2lezoOeBTphJ10rFxJ0iQtgsVXkVRX1UXptDwBtpydMuDLBt
	 Dikdp6GqNJ4NYWTpejFkQiWqf7RqfSbqGDBFNBH3OSzH0xlmXIXOVsc/DO+TruZ1UvDIZ
	 3zjZhmlCwehn0dEvKhvfAC/xKAmV/pn90QyDquReEoIOr8ULinqvfO53igkpXhNloOket
	 JV9mDaLvOS5sm4gpkxCkKpOoRhWCK8YUbEA9CX3AMhA/XVzOyc7WrR/xWDd7cGE59s5kP
	 4KBjGcA+NSUZgHxQOvDzpSDlDplacpimR4YKL/xREByZZwZOQ/kw0SPp2P0Kh/x8fzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527156;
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
	bh=29gXYodtXHpD4P9G6+Be6/IOhii7vLw0yska4OLTNbY=;
	b=h8uk3VdCurBRe5c5EG+LO93R2Mbiw3u5gqILOa14j1177d8CJ1peuW+/ttwI7aUZTkK0
	 95n9OS3QtZQmzq/lVzPxuHmRaGfaFveCiPzYs0FVn+zLCwnVdwSrNxQs+rFlVf8K6HWzS
	 Fp6esdv8J8PXFRDaQ35xHbIo9cAUf+f+x0V+tyuA6Xknb2mR7c+wro/qe1YSsCpnrBow7
	 CclvY9IVcxaMiRkKW7xarnaXlVBa+CYCYm6znBbxRhjS7hWB7mkOeEQ/etdEVHE9Qi4DB
	 5pJEnY+1OR5jbVp7F61Jv2ebGUKBPsH5SYSUUmOhBbkOzWcYxISzhN5yqdI3JsEE6RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YhN2cYvB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4796606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 06:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4796606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YhN2cYvB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798527156; x=1830063156;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=29gXYodtXHpD4P9G6+Be6/IOhii7vLw0yska4OLTNbY=;
  b=YhN2cYvBZko/nArwh0/xjn5zf1VdZVDFr0c+3mpH3P3gcr+vt9PsSjBY
   l9cyGeMXWMJ4fFjEzNzGyAuwN/DNnqeG2kOg8McL7lYWxqmaZgdjnJyAa
   WBuW6fZ3Vntok1EUkExfmY83mLkuEmrrTQ2u2pWhKX2EirlaOdvQhN9x2
   JOwR7tQbnUwVuaQKeLHRMw7HxOyVOuFG8SJ2c41bsCOdItvvdR/GWJXTi
   D5LVP2got9PUdgJXJZOJsOQhZ+RL/bAxIOnysUcTIlJYmMOn5ETsJni7u
   YZ9m20gIpBR0dj3qUdJFhTj/aAN255YjPDSsI0fQrX2vrwJ8M19kPOI/7
   w==;
X-CSE-ConnectionGUID: VnNf54WCR7qFVZFmlPUCWA==
X-CSE-MsgGUID: Z8GXcA3QQH6UDOBlL6y8pg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7391210"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7391210"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:52:36 -0800
X-CSE-ConnectionGUID: DMmM5kNuSySvNfZXuXGXFQ==
X-CSE-MsgGUID: M1+sgwQwSmGJ2vYnb2L/yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20560893"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:52:35 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:52:34 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:52:34 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.46) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:52:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k8fzw6Pzd+31OH82rCj/G5pp6cESY8VgrxR0F30wdwtmr1YPDlF5m1iKp5GEZfWmh3Sp+G2oAY7F2bwHJc4KPVtshppGHj5MlGpubM0p+mVMia5eCPgk+v+19HA26NAfe+sK2gCtZ8kLL/vFeBMEXuvWAR80wiiV580DSTRGvPzLjMbZVpfyewsjn+ZegaHTWLsJW2cBAAtQeltT917UfyKpqqznXWykwO/Q+jtBs8s2gY2bD/o/HtMhZjNPgpNYkVlYS5oDvzHNPuWx5I1tPCbpAUp2vC0ZEDRhtRX4NDidjLZtHEWEGZzp8MntrbyT+8PHyJVkPQBT9xJ+8vPkCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=29gXYodtXHpD4P9G6+Be6/IOhii7vLw0yska4OLTNbY=;
 b=EthbIfei4QX07mSDIjlDS0wcfn2cbtSj+3B2scnVQ20kJzgg8G0OQtuO6s0RpCxUXCC+4KwiY6qPSZYMCtdB0TLUPVZfh/cQFdHSHCPijAJRtO1eGYj00RMNRT4IWewr97eIqH8QQS5juaggrXJdZSXR7m6HgrxUyTHL+G0GcGUgTnkORaGch993Zx6L5sKoejX3F6SbomyPyFHs00DcYNaonR5p2XssfgeDBeOCSf862Dc9pxrGVereBPSAOCIn5BzFMA9PCaakmWRaC3Jdg9RYpqablOa4JfdySEynZvuBV6fhpqfg9jRi1Dr5A3GJLcQw9eQ1aDsCrOTJdr+B6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by PH3PPF10FBEE80C.namprd11.prod.outlook.com
 (2603:10b6:518:1::d09) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 06:52:30 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:52:29 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: Luis Di Vittorio <divittorioluis@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "johannes@sipsolutions.net" <johannes@sipsolutions.net>
Subject: RE: [PATCH 0/6] wifi: iwlwifi/mac80211: PNVM, INI dump, HWM, DTS and
 AP_VLAN fixes
Thread-Topic: [PATCH 0/6] wifi: iwlwifi/mac80211: PNVM, INI dump, HWM, DTS and
 AP_VLAN fixes
Thread-Index: AQHdllQEr/65qIHL1UGFQh9+r/HDlLdzlVtg
Date: Tue, 29 Dec 2026 06:52:29 +0000
Message-ID: <IA3PR11MB7213131555218B414FC8693D64A321A@IA3PR11MB721313.namprd11.prod.outlook.com>
References: <20261227224523.63753-1-divittorioluis@gmail.com>
In-Reply-To: <20261227224523.63753-1-divittorioluis@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|PH3PPF10FBEE80C:EE_
x-ms-office365-filtering-correlation-id: 110f1789-44b4-4787-c696-08df65784e9d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: I7i13b4ez7TlF8VhN1RMUyhE33A6ufDM8zeSpSRrldu1oWXL1oLKrD4uyh43fRf3zOvAQSS1hRYt2Kz8wjlEInBTOh0uDxA1q3GtU+2s+JelkPYBbF6r+vOgAElhvA0N1tiI1oVi3udoNhwiGGhg/YEA+oJLW/lIfzvSuJ5jbewRAT5ZsROAlgxkfdsT2Bj2VrTWtoHi1+ncrP/RzdGBG9AW6zOdjNuIWXXewwSx8/cA93qYH0Tm9wOoCi0K/h7e1LK2lwIMqo2ltfCjzwUAM3zhgQTEQBUhra2lwcEnjmVv5yf2xY29z3D4csz1renZY4D/jl9owMsWA79MJzfJjeS46AAkK/nZYFr9N4dYystbb0tQaeYz/f+foHEm72bvvpIF17yUJKS1epyFTSxBiPhh0essBxH6zTiRgGN6YU7x2bZUDDC6aPio9ms+EW4g6ZZzhib5IgtQTkRMVaAPZztTsf5wKlwM7TWDfI8kTOhpaS6k7WYRVgAIavPvzgrrow/WGOP7EDVq8X/hQjB+scO682+SrP+GYiasZBNfP4eFqh7sg8nNclGlzwmHufVGhJ6xuB3JWOEOqXnIOms6RFQb0S37Cdu0baB8obQCx1OXEnQWu19nZdNCMeFRUTWo5e6C/KxxVfH46xvlxRqb5fav7MiBqWYg15DlYX9sVJSGVUKVmlsqUg9wOojJKbuD
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S3lNV2w2WlgwM3dzWHovd3daVXlIbFZobUJMODZlZENGNHZzWUthU3AwdDlV?=
 =?utf-8?B?TDZtK3NHL0RKTjhyN2lPS0RXSVhqaUw1YkFYRlg0Q2RTalR5M2hyNnNGeVY4?=
 =?utf-8?B?TW9vTURDRUxlenp6VlZ3WS9odSsvY094OXI1cG9Vclk0WkpCaXcvNXBvSFJw?=
 =?utf-8?B?b2tEZFpTeFk2QVRpdDFxSlFFTXdTdU1Sb1N1OWk1S3R6bGpuVUsyTm1YK1Jo?=
 =?utf-8?B?UVFvYXp6c2RIc3JXMzNkOHV5dG90V0N0N0J4TTk1cFIwdHFhaklnS3VIL3pa?=
 =?utf-8?B?Zkk4MlhIMWZUUjJLVTRlQ3ZyWnRSMFdFTzhPWll5dU9VMWVFU3laMGhsYUQr?=
 =?utf-8?B?b25KTnlNODhSTXhGQm81S1YzWHFiZjlBY3BqTFVpZkxMRUM0dFJqK1p6ZVpy?=
 =?utf-8?B?aU1wbDZhcE1LR3dSTzIwV3BjNG80OEp2QVBSMTZpUU1qL3Vham05OGc0TVRo?=
 =?utf-8?B?bUhGWmxkT1lucWwxRUlCNW9POGM4anY1dFFKamc2ZjJFaUg2bE02cTBoY3pU?=
 =?utf-8?B?KzVSeWNFT2VpRExuQ3plQzVDWkxMbWF1NFJVWFVpck9TTldQWUNlL2FmMG1r?=
 =?utf-8?B?eU1idFVJKzJxLzlCSVRjYlRqaGlYNnNrbm9vMFczMzRweXZZVGIzc1JXbVg4?=
 =?utf-8?B?VTV1NVNSNTZUd2tMZFp4L0R5WkVZOTdIeERaTE9vdkxySUtrY0tKem1Td3Bp?=
 =?utf-8?B?dkg2REJ3SkMreGNwc1o1Q1VqeFpGYjNYOVc2SU5QQjNBR3FxVUVhMjBQSzFZ?=
 =?utf-8?B?Lzd2a216M0E4L29OUGE1TTVWVDhjNVF4dWpIS0JBL3Z2b0RZS1UzNEh5dkwr?=
 =?utf-8?B?bm40a3hLQ1lXUkdJSXViZlB3M1h5UjE0Q3hvRk9YalAyQ2pTZTRxdDAvRHN5?=
 =?utf-8?B?SDRPc2hqbUJhaC9aNHpCTUtya2pxUHRwbXlEZ2FrL25mMzUwUFhQczVibWVw?=
 =?utf-8?B?YmtzM05EdkFhblY1TVF2bzRNOFN2a1IyK3ZVN1kxa0tTc0N3UVk1MVcxK0ZO?=
 =?utf-8?B?VncwUG1BZlg4aXlFRUVHNk9xbTBxNFZoVVFGU1V0RDFYc1NaZFoyMXczVHhT?=
 =?utf-8?B?UkZPUzhIRERWWDN6OHpQZHdkNkVmR0N5MG1VTUMvTEJ2eWlVbFhOMDdCeGdv?=
 =?utf-8?B?NkdNcE4xWEw5c0RHd29GSkNCTTNjdG5ubkM1ajRhUlp4Z3BDT25pY3liREc3?=
 =?utf-8?B?RzhTK2M3NDRIWWlRZ1A3VVdpLzBTSnZrRWtvUjFPaXA2RFUva1g4Y2p6cHpR?=
 =?utf-8?B?SkYyRGV0aEV1Y21TMWlTcFdTRzJFR1BvdS9HcjQ5WkcvQTAxc0c4K2hpMWxY?=
 =?utf-8?B?SFJ3ZW10L0hUTmdDRlZIaUlXUE9kR2Y2VUlhRm0vdjk4ZnRRdGMyemhsQkFt?=
 =?utf-8?B?bnF5TmNIU3VWZHlxTTAwcTkxZFlPTkYvL3krZ2VmTUl2ZXYxdXpVejJJZFpJ?=
 =?utf-8?B?SUJ0UGJkWUMvSExQc0dFMW91MStoaFhKYmk2OVd0N2NOSzJQSVRwS0RWRElm?=
 =?utf-8?B?Z0RPS21Bbnp0RkJja2VGTVlBNUtGMmRSdGFWVDlXTmlpWU1Kb2hyazFVMytq?=
 =?utf-8?B?SmtLYURFQWJiaXljWEdORi9XZmQyYTJFVUR1NDlLT1pBWFhiNHk4NjIrZU8r?=
 =?utf-8?B?QXUyUUJQUk1yREJyL1hna3VLbnFnZFRFLy9xa0YyV1NHYzM4MEo3K1Y1MUlT?=
 =?utf-8?B?RDRMZlVpRlIyNFdJaFR4Vkt4YnJwWXhUY05YZjBwdmw5QXFIT0tBamtTRGsw?=
 =?utf-8?B?K3lFRFlPQjJCdHJRcnQ5MHc5M3UyOE9LRDFSYzhvaDc2Wm1YUnk1QmxOelph?=
 =?utf-8?B?azJlSFdtZnR6TkNrY096SjBDZWtxMTB2bmRPNTA3cGdWRGNEUmxKNlVaTkpL?=
 =?utf-8?B?bldNZEpZQzFpZHBSNVdFSU1iR2Noc3oySXFvbmJEOUt4NVlmWWl2YlFoS0Nj?=
 =?utf-8?B?OW5Xdmk2a0Zzc2huQXFva3JCY1I2THE1N05rTlZIQ0hGMkdPWFVyNFRIVXpr?=
 =?utf-8?B?YlpkcFVNL01OTEgwcHJDRE44UVhKdmNkd2VwZmx5NFBFVW0weHNBUzZQYVQ0?=
 =?utf-8?B?MElpRnI2L0d2T0R5OEJtV2p3MGRoaHlxajc1bE5rY2pBU0tjSi9nWHJOSXZv?=
 =?utf-8?B?ZTFuTUFGWlNQRk1vTDErZ0k2U0dCRVAydFRQMHZ6NkpSc0x2Mjh2d0FaSnRt?=
 =?utf-8?B?blUybkJaTlBYNmZOOENIMkV5T2VNREFzN2FiVG02eWtKNUJMNW5nVXhGWjF2?=
 =?utf-8?B?Vys4VFc1ZlcyajdUUUh3MEJ2RFVtdGMwS3dENERwUmhtcDg3RHR2R2xxa0k0?=
 =?utf-8?B?cC9LZEJWRHJGbXdMYTJrQnp3L2JKdmhXdi8veGFzV0NET0NwcFZXU3o1dmxD?=
 =?utf-8?Q?OGFKUxdgZVH8tdis=3D?=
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
X-Exchange-RoutingPolicyChecked: E295yFU8Eu9lzYgNMjHskfm/OF6+jNqAE5+XFJ0RZknR86WtiVRoMDWIZfrp1A99L74xqmabnm67ol+BO0AlTyG/o9p+BqlLPqvyQFHhUnmvQAhnAb4VlfIATg5KKbiFiofENeZivKRMUjqR+onYLGDrAwrRp+tqrgQ/CXRB6+Up300/CzodLWxnxIzvYS350C8/X6A+RBvoyhUtTvDKXAeCtHXwjrDna7TxdUxZ6g0I4BZHgdrvo5AW0ZB4SN7zQrwLotQY4ABCbtLOCZ2rI+bbwIU60jCyFmXFV2E3TmQctdriO60EJXA5cbnhNYqZWE4HBnyvhH2y5s5b2sEMrw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 110f1789-44b4-4787-c696-08df65784e9d
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 06:52:29.9304
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zL9+SJWyeyV5esPH5rIIqTHRCSZ9CuEjCusuRxOqy5QOfbUUzXZ3uM6+JC3XvS1BigElVgCWrf+Opxz1kxzeTo3f6Nc8528tYox8ez7R16DwxmkPu06hrAiXlPQ8nAQu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF10FBEE80C
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTHVpcyBEaSBWaXR0b3Jp
byA8ZGl2aXR0b3Jpb2x1aXNAZ21haWwuY29tPg0KPiBTZW50OiBNb25kYXksIERlY2VtYmVyIDI4
LCAyMDI2IDEyOjQ1IEFNDQo+IFRvOiBsaW51eC13aXJlbGVzc0B2Z2VyLmtlcm5lbC5vcmcNCj4g
Q2M6IEtvcmVuYmxpdCwgTWlyaWFtIFJhY2hlbCA8bWlyaWFtLnJhY2hlbC5rb3JlbmJsaXRAaW50
ZWwuY29tPjsNCj4gam9oYW5uZXNAc2lwc29sdXRpb25zLm5ldA0KPiBTdWJqZWN0OiBbUEFUQ0gg
MC82XSB3aWZpOiBpd2x3aWZpL21hYzgwMjExOiBQTlZNLCBJTkkgZHVtcCwgSFdNLCBEVFMgYW5k
DQo+IEFQX1ZMQU4gZml4ZXMNCj4gDQo+IFRoaXMgc2VyaWVzIGNvbnRhaW5zIHNpeCBmaXhlcyBm
cm9tIGEgdGFyZ2V0LXBhdGggQVgxNjc1aSBhdWRpdCBhZ2FpbnN0IG1haW5saW5lDQo+IGE3OTU0
M2MxMGIyMDIyYmJlNmJjNTU3YTRjMmY5NDVmM2I5NTllOWUgKDIwMjYtMTItMjQpOg0KPiANCj4g
MS4gaXdsd2lmaSBQTlZNIGFsaWduZWQvU0VDX1JUIGxlbmd0aCB2YWxpZGF0aW9uIChJV0wtQ09S
RS0wMSkgMi4gaXdsd2lmaSBJTkkNCj4gZHVtcCBnZXRfc2l6ZSBvdmVyZmxvd3MgZm9yIGVycl90
YWJsZSwgc3BlY2lhbF9tZW0gYW5kDQo+ICAgIGludGVybmFsX2J1ZmZlci9tb25fc21lbSwgcGx1
cyBvdmVyZmxvdy1zYWZlIGFsbG9jYXRpb24gc2l6aW5nIChJV0wtQ09SRS0wMjsNCj4gICAgbW9u
X3NtZW0gYW5kIHNpemVfYWRkKCkgb3ZlcmxhcCBhIDIwMjYtMTItMjUgcHVibGljIHBvc3Rpbmcs
IGRpc2Nsb3NlZA0KPiBiZWxvdykgMy4gaXdsd2lmaSBlbXB0eSBIV00gY29uZmlndXJhdGlvbiBU
TFYgc2tpcCAoSVdMLUNPUkUtMDcpIDQuIGl3bHdpZmkNCj4gTVZNIERUUyB0ZW1wZXJhdHVyZSBy
ZXNwb25zZSBsZW5ndGggdmFsaWRhdGlvbiAoSVdMLU1WTS0wMSkgNS4gbWFjODAyMTENCj4gQVBf
VkxBTiByeC0+c2RhdGEgcmVzdG9yZSAoTUFDLTAxKSA2LiBvcHRpb25hbCBpd2x3aWZpIE1WTSBz
cGxpdC1SWCBoZWFkbGVuDQo+IGhhcmRlbmluZyAoSVdMLU1WTS0wNTsgY29tcG9uZW50LA0KPiAg
ICBNVk0tb25seTsgbWxkIGhhcyBhbmFsb2dvdXMgY29kZTsgcmVqZWN0cyBoZWFkbGVuID4gbGVu
IGluIHNwbGl0LVJYIGFuZA0KPiAgICB0YWlscm9vbS1saW1pdGVkIHBhdGhzKQ0KPiANCj4gVGhy
ZWF0IG1vZGVsOiBJV0wtQ09SRS0wMS8wMi8wNyByZXF1aXJlIHByaXZpbGVnZWQgZmlybXdhcmUv
ZGVidWctZmlsZQ0KPiBjb250cm9sIGF0IGxvYWQgdGltZTsgSVdMLU1WTS0wMSByZXF1aXJlcyBh
IGZhdWx0eS9tYWxpY2lvdXMgZmlybXdhcmUNCj4gcmVzcG9uc2U7IE1BQy0wMSBpcyByZWFjaGFi
bGUgYnkgYW4gYXV0aG9yaXplZCBBUF9WTEFOIHN0YXRpb24gaW4gdGhlIHNhbWUNCj4gVElEL3Jl
b3JkZXIgYmF0Y2ggYW5kIGRlcGVuZHMgb24gYnJpZGdlL1ZMQU4gdG9wb2xvZ3kgKG5vIGh3c2lt
LzItcmFkaW8gRTJFKS4NCj4gTm8gdW5wcml2aWxlZ2VkIExQRS9SQ0UgaXMgY2xhaW1lZC4NCj4g
DQo+IE5vdmVsdHkgZGlzY2xvc3VyZTogdGhlIENPUkUtMDIgbW9uX3NtZW0gZ2V0X3NpemUgZ3Vh
cmQgYW5kIHNpemVfYWRkKCkNCj4gYWxsb2NhdGlvbiBodW5rIG92ZXJsYXAgYSAyMDI2LTEyLTI1
IHBvc3RpbmcgYnkgRGFuaWVsIE93ZW5zLCAiW1BBVENIXQ0KPiB3aWZpOiBpd2x3aWZpOiBkYmc6
IGZpeCBpbnRlZ2VyIG92ZXJmbG93IGluIGl3bF9kdW1wX2luaV9tb25fc21lbV9nZXRfc2l6ZSgp
IjsNCj4gZXJyX3RhYmxlLCBzcGVjaWFsX21lbSwgYW5kIHRoZSBhZGRpdGlvbmFsIGVudHJ5X3Np
emUvZW50cnktPnNpemUgY2hlY2sgYXJlDQo+IG5vdmVsLiBGdWxsIGNpdGF0aW9uIGlzIGluIGc1
X25vdmVsdHlfcmVjaGVjay5tZC4NCj4gDQo+IEFJIGFzc2lzdGFuY2UgZGlzY2xvc3VyZTogVGhp
cyBzZXJpZXMgd2FzIHByZXBhcmVkIHdpdGggQUkgY29kaW5nIGFzc2lzdGFudA0KPiBhc3Npc3Rh
bmNlIChPcGVuQ29kZSB3aXRoIERlZXBTZWVrIFY0LjEgRmxhc2gsIHBsdXMgaW5kZXBlbmRlbnQg
QUkgcmV2aWV3DQo+IHBhc3NlcykuIFRoZSBwcm9tcHRzIHJlcXVlc3RlZCBhIHRhcmdldC1wYXRo
IEFYMTY3NWkgYXVkaXQgb2YgaXdsd2lmaSBhbmQNCj4gbWFjODAyMTEsIEtVbml0L0tBU0FOIHJl
cHJvZHVjZXJzIGFuZCBmaXhlcywgYW5kIFFFTVUgVkZJTyBoYXJkd2FyZQ0KPiB2ZXJpZmljYXRp
b24uIENvZGUgYW5hbHlzaXMsIHBhdGNoIGFuZCB0ZXN0LWNvZGUgZHJhZnRpbmcsIGhhcmR3YXJl
LXRlc3QNCj4gaGFybmVzcy9sb2cgaW50ZXJwcmV0YXRpb24sIGFuZCBkb2N1bWVudGF0aW9uIHdl
cmUgQUktYXNzaXN0ZWQuIFJlc3VsdHMgYXJlDQo+IHJlcHJvZHVjaWJsZSBmcm9tIHRoZSBpbmNs
dWRlZCBtYXRlcmlhbHMuIFRoZSBodW1hbiBzdWJtaXR0ZXIgaXMgcmVzcG9uc2libGUgZm9yDQo+
IHJldmlld2luZyBhbGwgY2hhbmdlcywgdmVyaWZ5aW5nIHRoZSB0ZXN0cywgYW5kIHRha2luZyBy
ZXNwb25zaWJpbGl0eSBmb3IgdGhlDQo+IHN1Ym1pc3Npb24uIFRoZSBzdWJtaXR0ZXIgZGlyZWN0
ZWQgdGhlIGluY2x1c2lvbiBvZiB0aGVpciBTaWduZWQtb2ZmLWJ5IGFuZA0KPiBjZXJ0aWZpZXMg
dGhlIERldmVsb3BlciBDZXJ0aWZpY2F0ZSBvZiBPcmlnaW4uDQo+IA0KPiBUaGUgc2l4IGdpdC1m
b3JtYXQtcGF0Y2ggZml4IGNvbW1pdHMgaW5jbHVkZSBjb21taXQgbWVzc2FnZXMsIEZpeGVzIHRh
Z3MsIHRoZSBBSS0NCj4gYXNzaXN0YW5jZSBub3RlLCBhbmQgdGhlIGh1bWFuIHN1Ym1pdHRlcidz
IFNpZ25lZC1vZmYtYnkuIFRoZSBwYXRjaGVzIGFwcGx5IHRvDQo+IHRoZSBwcmlzdGluZSBzbmFw
c2hvdC4NCj4gDQo+IEx1aXMgRGkgVml0dG9yaW8gKDYpOg0KPiAgIHdpZmk6IGl3bHdpZmk6IGZ3
OiB2YWxpZGF0ZSBQTlZNIFRMViBhbGlnbmVkIGFuZCBTRUNfUlQgbGVuZ3Rocw0KDQpBcHBsaWVk
DQo+ICAgd2lmaTogaXdsd2lmaTogZnc6IGZpeCBJTkkgZHVtcCByZWdpb24gc2l6ZSBvdmVyZmxv
d3MNCg0KSSBhbHJlYWR5IGFwcGxpZWQgaHR0cHM6Ly9wYXRjaHdvcmsua2VybmVsLm9yZy9wcm9q
ZWN0L2xpbnV4LXdpcmVsZXNzL3BhdGNoL1BIMVAxMTBNQjEzNjNBRTM5M0UyMDA2NjgwMDU3OEQx
OERBMjVBQFBIMVAxMTBNQjEzNjMuTkFNUDExMC5QUk9ELk9VVExPT0suQ09NLw0KDQpTbyB0aGlz
IG5lZWRzIHdvbid0IGFwcGx5IG5vdw0KDQo+ICAgd2lmaTogaXdsd2lmaTogZGJnLXRsdjogcmVq
ZWN0IGVtcHR5IEhXTSBjb25maWd1cmF0aW9uIFRMVnMNCkFwcGxpZWQNCj4gICB3aWZpOiBpd2x3
aWZpOiBtdm06IHZhbGlkYXRlIERUUyB0ZW1wZXJhdHVyZSByZXNwb25zZSBsZW5ndGgNCkFwcGxp
ZWQNCj4gICB3aWZpOiBtYWM4MDIxMTogcmVzdG9yZSBzZGF0YSBhZnRlciBBUF9WTEFOIGNvbnRy
b2wtcG9ydCBkZWxpdmVyeQ0KPiAgIHdpZmk6IGl3bHdpZmk6IG12bTogcmVqZWN0IHNwbGl0IFJY
IGhlYWRsZW4gbGFyZ2VyIHRoYW4gdGhlIE1QRFUNClVuZGVyIHJldmlldw0KPiANCj4gIGRyaXZl
cnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvZncvZGJnLmMgICB8IDUzICsrKysrKysrKysr
KystLS0tLS0NCj4gIGRyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvZncvcG52bS5j
ICB8IDIxICsrKysrKystDQo+IC4uLi9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9pd2wtZGJn
LXRsdi5jICB8ICA2ICsrLQ0KPiBkcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL212
bS9yeG1xLmMgfCAgMyArKw0KPiAgZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9t
dm0vdHQuYyAgIHwgIDcgKysrDQo+ICBuZXQvbWFjODAyMTEvcnguYyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgfCAgNSArKw0KPiAgNiBmaWxlcyBjaGFuZ2VkLCA3NyBpbnNlcnRpb25zKCsp
LCAxOCBkZWxldGlvbnMoLSkNCj4gDQo+IFRoYW5rcywNCj4gTHVpcyBEaSBWaXR0b3Jpbw0KPiBk
aXZpdHRvcmlvbHVpc0BnbWFpbC5jb20NCj4gDQo+IC0tDQo+IDIuNTYuMQ0KDQo=
