Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796891230;
	b=bL5uLQ2ZAi4oWjx19BBdN/mif+x2iDcDRi6ziMH/AdER3/sjzSLwahRQ43mOlHHBrIQx
	 koPmBR1h6yXUN/Y3aW8nu1acQFUlfWoYfZLa3eiDDkTRHehhduMo9s7lW0cI1h1mTo0nt
	 IxoCzsM3PxRvOyAkPQoJirc6rsBfa9zyWFkRXpLe4/iGIVjRIQ8OuL+YixgZ5nxR94dLF
	 Kzi4pTM47s698+IYwImSxg5RAG3SwuWd8z8nV0OvRc+lwUcLZWBZet4CZ3mgyNux1WkWX
	 DY2krryMDJxwf1Sxw4ErpzUX06shJ0I55L8pfzWqyRCrMz0fgq2x1n2lqJ5v8Q+BLlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891230;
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
	bh=btkxWdBkhnCSL189h3D8Xncsb0brR6Ibn2UiH+zMDbQ=;
	b=U/fgd3SnMxzSBajg4nocsscAjbXQDw3dQ2OQZXX6OfoHsMEpctu/3iuwvUPz20sOv4XD
	 DhZMGyirZC8uRVBNNdJD/BNKI57WCFXroMOeOdK/L2iPBHV61jQSukN+FnFyodkTIpYJL
	 t780hqI0crT3k/rqL75CZiyjj2QMwefajX0BP97x6qAPXQiU8hMudrr49wnWYbPmYkD8Z
	 /hl0cGMmVXrnyaEm5H4YRp52FXa2DZ3VP2+P+YFAWs/fTSaC/4pfDZs8JwavMqYrdVtpt
	 jYllH+Mofqrfrn5PU8pBiwWbt9Lz1mM/YFvFOENEE+7ihpDewEdD/SUxaLHwRD5Q0Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O4DsU9jj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E17606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O4DsU9jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796891230; x=1828427230;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=btkxWdBkhnCSL189h3D8Xncsb0brR6Ibn2UiH+zMDbQ=;
  b=O4DsU9jjiCyzKu4s6g424zUJo1fhPC7G5MZYVJ5nyb48sknXfmzxpHRv
   qYpbewrsQXfF4OqjzLIf7Aeb8eW2vnvvIC8IU9rhgTIQpwoeFKp3hl3ud
   3PwLdtdTleP+/4WPU5jCGi39XWjVgw93+aJWZCjRo66Y/yN8CFPrluewo
   bxj9gtw9QbbT/2sUp2PFIcn32eH2lKCs473uUcu3aZEEd+tC4olUGVgyu
   dr1d1ppXEPx52c51zURF4HTooXOS0mmo8ZeNdABjfFfQLPC4TltHM7PL4
   zSTq2FixGjaSRdWHSG/+cAKT+eYDA/di4exvX+wz6k//SycqWKRdO5YP/
   w==;
X-CSE-ConnectionGUID: MYqGTYbPQauiG/Qx1dp1kg==
X-CSE-MsgGUID: CnELf+RcSL23UyRbrOimsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5800386"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5800386"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:27:10 -0800
X-CSE-ConnectionGUID: QpVqztvhQS2NPLXHevrWWg==
X-CSE-MsgGUID: eTtBt5Q/TO+AxvkSeMfUhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15416885"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:27:10 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:27:08 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:27:08 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.7) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:27:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TAYHCtYM4Jrp1NKxjU1DFEro8PsRPNmdbpK8aHCJjJrdJFxra8aEbBbYZqz+h37PHfna1MwXHzFnhMYTIQSR1vTGYUHliktkRLeKh4FWN8j22R53c2BiNzOKeCT6LTsmV5RhhuPfdD2hCJtQjFsKzQol40s7L78QtNqE+Aw+3BcH2TYHQUgn1oqBmSrWcvLSGEQ68uqg2KwVlR7NylvKY99wSlamV1FJLECLtXX3JupD7t5MF23pZzURrgOjRpk2o3qda1JwNAeT447vWJimcH+jepLiJq0VThCMpmphvgR18trda7AUmOeybbNue4FocinsUKjBSdE6ClqGe4i78w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=btkxWdBkhnCSL189h3D8Xncsb0brR6Ibn2UiH+zMDbQ=;
 b=VwFIQu+6SndMNpLpmg35zosEFMaS7P/LeygW8GhvER4JiNXvwkhHqJgnvN6RFBlqQJvX8fEZjxUANZwkMlopUJiSVXkS/h6ozWgI39I1xol750EYrplfpkhST7UAcuhpFYhLo1srbuwqJjU4mfv0bPAVfGjgSPWaRkt5btZFEGqYFLMSh8Hkyl4NZgnHDEwdbQ3sPz91uvbxJj1uoOFTiM3nZIAMOBYb9HCdCVjd2T7FwR6wU+Uk31x4+0upOCwccbP/gFBqAItMm3NE+8VR2HkW2bJS5CdsFqcVaDxTG6xbHqqBvxUswN5pSOHNmqAKk3kGCkGDkFr6AfJKBQnWjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by PH3PPFA3FE8A23F.namprd11.prod.outlook.com
 (2603:10b6:518:1::d3f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 08:27:04 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 08:27:04 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: "mikey@bongfrog.com" <mikey@bongfrog.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "Berg, Johannes" <johannes.berg@intel.com>
Subject: RE: iwlwifi: AX211 ADVANCED_SYSASSERT in SCAN_REQ_UMAC on resume
 from, suspend (~1.8 per wake, 2855 events)
Thread-Topic: iwlwifi: AX211 ADVANCED_SYSASSERT in SCAN_REQ_UMAC on resume
 from, suspend (~1.8 per wake, 2855 events)
Thread-Index: AQHdiBpuLgvuE7bIO0WTti4At981NrdV7/pg
Date: Thu, 10 Dec 2026 08:27:04 +0000
Message-ID: <IA3PR11MB7213134DE27FA3CEFE92581EB8A3542@IA3PR11MB721313.namprd11.prod.outlook.com>
References: <8ecb0013-ffb9-47af-be89-9e089bbdb4fe@bongfrog.com>
In-Reply-To: <8ecb0013-ffb9-47af-be89-9e089bbdb4fe@bongfrog.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|PH3PPFA3FE8A23F:EE_
x-ms-office365-filtering-correlation-id: 9d5521f7-d6d5-4152-4f29-08df56975f3c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|18002099003|22082099003|261026121527099003|10067099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: rTE2OunndCLUcaG3WBXTAkiQHGCRQXTn/qIlkSVR7kiffeaP/gDoXK8mvSMhjFpn8+3fItHFfdcxl5m9x9W9sB/5SqLtzL8iq7Zc5rr661FWPf+GWn1pFgLvceWXfA5Jf8GUnMwGl4NL7LwPcrR/E9LuGv6+whjoLwvcwDgZdmNfzFKbobPzkceN/BPa/3Ws6bYJZvFsQyYRnIuelpbnvv7NhpoTHi6o+cRlV9qjyKAwBizuvAHkmSui3kVzH2mzQQE9L9iVi3xmdfr6Lh1B5WSlMeFn6ssxrLAsE5tKcpYpY0+S4KJaejhOIZ7gMTvD8KpsX4BrLcqBpz7m/Zldpt8DhqUGCId23C/Imx1zcFBSiL+3ylPafHX7ium/C0GixlpwF2u7XC1ZQoa9IU1T2xCyWMUx9J5zRhktwNjtK2cIS7XfEQjNnAIEVCyxQIcgGW7UQHFfd4uL5elkdglom2d0jUAeCv0iFeNnAZXOfEgtS+helW8gdUNQv0M9+ZtlJ4kjXTi6cWhjzN7gHB7TFtkACNCGLodTn3pVY253Tw9Yej8BcI5rKmCdLSKku8dck4ejvlEE3Y8WxzitjtilBSeKxPdkKaG/jUWRcW9nUDeCJ6cLrxwAabc6D2LFMJHpIVUxUleA8fdHmRBST7lopskdjVo9SF83VhlC2BAB+i4LPkiKLxph1GzpvebGR72QedW8PsJu7efw7nSD9PmezDkBJOQta141sJVeDwe5VgE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(18002099003)(22082099003)(261026121527099003)(10067099003)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bmJtU1ZXQ2ZaMUJEZmFpYk9FQnRYNTNROXYwZ240cCszTC9vMlZTYlhsS2Y2?=
 =?utf-8?B?WjVSV1MwOGZKNDFiMnFibFZ5OWNpZCtPM1ZqOTExSldVeDN3Rm9HNWhwWTVT?=
 =?utf-8?B?MUtRbGdYeW9IT3dsVU94aFo0SDBxYUhpU1RlNHRMaDZjbFNVZitlL0RlZFhS?=
 =?utf-8?B?WmxOUmZBWmdYcCs1M2tBcG5oSXA4RjFSeEhzUnZzR3BBWUljQ2llQUNNRksy?=
 =?utf-8?B?V2k0dzNvVUhFemFVVVFBa3pQNUFGeFA2TjBMN0pRdkN1eWdacnRLSHR3aEtM?=
 =?utf-8?B?MmNUcEhtQlphRnlCd0pZQzdwdnJHa094V2VEY3h2RVRDL2VNc1lGR0xORE9G?=
 =?utf-8?B?M0I3MXYxSEttNWJkR3FDTzZJT3J4ZWt1Ynl2M3JmZ0QwTDVPbTVJYlYyOWt1?=
 =?utf-8?B?QS9TcGRpb3FDUVd5dGd1dm5vUG9OOWo4b3FNalBxWUI5SjUvK2VCdXI0Z2dv?=
 =?utf-8?B?ZzJrZlFoVkl0WDhkRnRCV0llQjlMSXhSN0k4c25YT1h0MzQxR3M2WDU3VUJi?=
 =?utf-8?B?cVNlbTI4bkViYlY4VHR0OUhLaHZvREZ2SG5LNThxU2NLYm1rY0pzNHYxTWF0?=
 =?utf-8?B?TkN4Ly9xMWltZU9aMHovT0V1ZGVLbkxMMStFUUVmZk81Qy9EOHQvTGVJUE1k?=
 =?utf-8?B?ck9zeWlzRWlEN2pJZUkvdlEvc3JQWVR0RmRjMmpwZk8zOTA5Q25PMEdQdXYv?=
 =?utf-8?B?MS85TTlHQVo0ZEF3UCs2dldqYlV6ZmRSTUZWb1pCMTlJL0ZRRTdvM1JQcGE1?=
 =?utf-8?B?SnJPRk15OS8wT0swWlBhNkxkdVBQN0NtZnR6cGdhSG9uR3FRVytndERvTmYy?=
 =?utf-8?B?elh3aEM1aGROSVJjMlVpbTJKbk5VdDNSNlZYUWQ5M1J6YkpnNER2QlU4T1po?=
 =?utf-8?B?Y1lnTkd2OWZCd2JySnJ1SU1MLzBFSDdBSktodTI5MnUzTVhFMUkvZ0pQQlU3?=
 =?utf-8?B?a013RjJnbkJhUGFBem5JMmhkU2JjZXhJVExScFBHbWFTRFc4bEZraTQzTGJx?=
 =?utf-8?B?WHp2K1kya05JR3pXMCtTTVdPMTVlWVlZRnEvKzRmNDF2ekNjd1JBN01yTzQ3?=
 =?utf-8?B?bFN6MVJqdjVORFlzS3k2TnZwbXJzSjU1RkVlK1pIeXFERFdmcjBxRmtHNTUy?=
 =?utf-8?B?ZWpIVVIzTW1BNUpOYVlOYnFCajRua0gwSWY1Q2xwVTgzd0orT1hzZlVGRFo2?=
 =?utf-8?B?TU1KQ0xBZTEyUTdid0M0ajVSdWdUK1ZJMDVvdDdGWTZnYjE0TGczcFJUUzJL?=
 =?utf-8?B?aFVRNDdHTkIwTGFkVnZDM3VYUHZRSWtpdkl6WGkvb0doQzZlb1d5QllndTBW?=
 =?utf-8?B?cFdYQklabUdwc04wQ0hjZHZpOFhsZFl5Zm1QbXdQM2pXWUFoeEE2RzdsMmxE?=
 =?utf-8?B?UkcvZDA1c3BiUjdIMXNHMnBRQzBtU0gvak1mZUE5bTRiWjNaVHRZVlFSNlVz?=
 =?utf-8?B?NzdSNElobG81OThTU0JHSjYzSE0vcm5CaFVueElPRGNzVnNnb3YyQUg4L09s?=
 =?utf-8?B?TjNMTWZVaFZRZDBjVGw3Yk42WUl0VFdFUEdwb1FwYUQ1VkpzWGpjL0duaERQ?=
 =?utf-8?B?RDBab0thZkZsVmgzM0Q1WnRCRUhDREliVkROVHVFc3FXU3lkaW82TEhkeHdi?=
 =?utf-8?B?NGo0d0tRbVdjRzQrU2lwOEhWVEt6dzJFd3V1ZUlNZk5VR2M0TktZNmVPdlRy?=
 =?utf-8?B?MnlHSjZKY0xqeEtZTW9kc2tmOStTKytpZFl4cDdWa0xMbU1BWkU4cW1oZEZS?=
 =?utf-8?B?dTdhT1NRTGkvTXR1My8rTnU2U3ZQSVNDMnRsUWtJYlJQOFYyVXNjaXM3SzdU?=
 =?utf-8?B?WlJkWndUL3c5eFBZTlM0RGF1Si81b3BiRnhRSGpmczR2Z1R2WnBYNm90K1oz?=
 =?utf-8?B?QjR0VnRmdXdhdVZKTTRnckFFZzFTTWdmV01FM3M2U05zNERwRVlTYms5N09Y?=
 =?utf-8?B?SjNXVExMLzY1d0xkZ2N5SE93bmRSbzloNEpzTGorYTY0UGtzTFhTN3NiYnRP?=
 =?utf-8?B?Q1NMVCtZSjhTK1N0SElmamUrc25vWFNvZTJMcE9Iek9pdVdpT1ZZbnBNVXpR?=
 =?utf-8?B?bkQ4L01UM29vc3ZLMzBiZU55N213UHVtdmg0OUNEUlkreWFHUlNNVm00cFZn?=
 =?utf-8?B?M1hsLyt0UHpUN1R5Ni81NXZDc20vYWlGY1VCL0UvZkdCSkY5L0hiMHVYbi9y?=
 =?utf-8?B?YUZON3JQaUtDOTdQaFUxTFN6R24wS3VES3FRVUlkUkVDeVBkUlI1Y0gvU3Ax?=
 =?utf-8?B?RHR1SEovSlNqeHh3Q1lWRlRrR1d5b3kvSzV0UEFiRlpYamRQNm9hcllnQ0p2?=
 =?utf-8?B?dndFS1lsNG01NUxTM1lpdlhDR2pYWmx4UFAyVTh0Z0M5dUl4cE55MGdoYVFo?=
 =?utf-8?Q?R93wxbgC4qcg+yns=3D?=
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
X-Exchange-RoutingPolicyChecked: Kl0rXktqKrsktCiqLCC+MJrm4VqNRS/egDVC8iYBsh9xH0K1in/1s2yhH91rdShuh6wxz2swtki6fj81+oRr0JXXBBtXzbvxywRn8hr1tOn5iYXo+CpMykiWdlqF0gPh4unls78lS7E4e5ypLysVpnV8xy9AYhrV4gNq8nEb8cI4VvGnSRyqGMApPJZCzrk0b78xobhSYoLtErBDO5tQH0nGKCVc8QIksdFO8W9yAj+VloiDrdLfVVi+y7xh5hsTlznjP2PplGcBXBmpUU+Zfj0Jz/TnKvJIVWeMdIKpLJ91qMKXQwTjW46yr7BUmTS3DwHc+R1eW9ETrXZAOr3CuA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d5521f7-d6d5-4152-4f29-08df56975f3c
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 08:27:04.7652
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 54hpZWg0SaJhrjfSY5dqonajDBEfNgNxitkIRjWOMwMOQK9iHupo6f48Jy4KJLUCT5tZv2LmKsdPjjGT+bZSnPpDmZD2W/7KTUAlszHP3KLV40y40OwVcKZPi3JoNO0J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFA3FE8A23F
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTWlrZSBEZXdleSA8bWlr
ZXlAYm9uZ2Zyb2cuY29tPg0KPiBTZW50OiBXZWRuZXNkYXksIERlY2VtYmVyIDksIDIwMjYgMTA6
MTggUE0NCj4gVG86IGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZw0KPiBDYzogS29yZW5i
bGl0LCBNaXJpYW0gUmFjaGVsIDxtaXJpYW0ucmFjaGVsLmtvcmVuYmxpdEBpbnRlbC5jb20+OyBC
ZXJnLA0KPiBKb2hhbm5lcyA8am9oYW5uZXMuYmVyZ0BpbnRlbC5jb20+DQo+IFN1YmplY3Q6IGl3
bHdpZmk6IEFYMjExIEFEVkFOQ0VEX1NZU0FTU0VSVCBpbiBTQ0FOX1JFUV9VTUFDIG9uIHJlc3Vt
ZQ0KPiBmcm9tLCBzdXNwZW5kICh+MS44IHBlciB3YWtlLCAyODU1IGV2ZW50cykNCj4gDQo+IEhl
bGxvLA0KPiANCj4gSSBoYXZlIGEgcmVwcm9kdWNpYmxlIGZpcm13YXJlIGFzc2VydCBvbiBhbiBJ
bnRlbCBBWDIxMSB0aGF0IGNvcnJlbGF0ZXMgd2l0aA0KPiByZXN1bWUgZnJvbSBzdXNwZW5kIHJh
dGhlciB0aGFuIHdpdGggYW55IHJhZGlvIG9yIGVudmlyb25tZW50YWwgcGFyYW1ldGVyLg0KPiAy
ODU1IGV2ZW50cyBhcmUgcmVjb3JkZWQgb3ZlciB0ZW4gbW9udGhzLCBhY3Jvc3MgdGhyZWUga2Vy
bmVscyBhbmQgZml2ZQ0KPiBmaXJtd2FyZSBidWlsZHMuIEkgYWxzbyBoYXZlIG9uZSBjbGVhbiBj
b250cm9sIHdpbmRvdyB3aXRoIHplcm8gZXZlbnRzLg0KPiANCj4gSGFyZHdhcmUgYW5kIHNvZnR3
YXJlDQo+IC0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0KPiANCj4gICBBZGFwdGVyOiAgICAgIEludGVs
IFdpLUZpIDZFIEFYMjExIChNZXRlb3IgTGFrZSBDTlZpKQ0KPiAgIFBDSSBJRDogICAgICAgODA4
Njo3ZTQwIGF0IDAwOjE0LjMNCj4gICBJbnRlcmZhY2U6ICAgIHdscDBzMjBmMw0KPiAgIERyaXZl
cjogICAgICAgaXdsd2lmaSAvIGl3bG12bQ0KPiAgIERpc3RyaWJ1dGlvbjogRmVkb3JhIDQ1DQo+
ICAgS2VybmVsczogICAgICA3LjMuNC0zMDAuZmM0NSwgNy4zLjYtMzAwLmZjNDUsIDcuMy44LTMw
MC5mYzQ1DQo+ICAgRmlybXdhcmU6ICAgICBtYS1iMC1nZi1hMC04OS51Y29kZSAoY3VycmVudGx5
IGxpbnV4LWZpcm13YXJlIDIwMjYxMTI0KQ0KPiANCj4gRml2ZSBkaXN0aW5jdCBidWlsZCBoYXNo
ZXMgb2YgdmVyc2lvbiA4OSBoYXZlIHBhc3NlZCB0aHJvdWdoIHRoaXMgbWFjaGluZSAtLQ0KPiA4
OS5kMjU3OWQ0My4wLCA4OS43MzViNzVhNC4wLCA4OS5kZjk1NTZmYy4wLCA4OS5iMjBkY2QxZi4w
LCA4OS5hNjcwMjNiMi4wIC0tDQo+IHdpdGggbm8gY2hhbmdlIGluIGJlaGF2aW91ci4gTm8gcmV2
aXNpb24gYWJvdmUgODkgZXhpc3RzIGZvciB0aGlzIGRldmljZSBhcyBvZiB0aGUNCj4gMjAyNjEx
MjQgc25hcHNob3QuDQo+IA0KPiANCg0KSGkgTWlrZSwgdGhhbmtzIGZvciB0aGUgY2xlYXIgcmVw
b3J0Lg0KUGxlYXNlIG9wZW4gYSBCdWd6aWxsYSBmb3IgdGhhdC4NCg0KTWlyaQ0KDQo=
