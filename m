Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798608633;
	b=R18sod31j8Gh5Ni9qyj814HSAhvhzrgTAMtvGVmmvs3jMxCpfOilfPJWKiozeftMpyLI
	 481YAY1ksLm4ud1YI5EWqEJ/qQDH8JJL6gEk9vKXM9Vj51aOrL5CCMtYrauTOf3a4CHEz
	 NAnLuJjjZixprfYJcMhf01VAKWLReztSsnvInjhz2QndXwqLC1xIBwrzmgD5k8EbQgQ+S
	 g6MTuv5qkWFDSbdnz9b26mnYIQrsx9IUwudPBCNa0JMm4hsbv4tNbdJ5LfaqFu8v5Fq7L
	 XPjoy1FZ01SJrpCmEqTrCJqC/BUoiJ/5L7Q5NbH15Bs8Lh5iWOAuQz3s5fTjlJZpdyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608633;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Disposition:Status:Lines:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=b4qAjCsDMLY6o/sceorgGasHrtOPB6hPc4joRXVbSAw=;
	b=J8H7v1dPqFdItHU9c3M6lsspy50NiG5vADe/J5MUxSSxqF0BSIsr1gu5KiDZzKgtKaFq
	 wzZdpqr8uIM+4V8oScgOOMVX0HRBM6jS1AuYjqfyFFMMLhiun0mWVYm1w/UIau9lCfrNP
	 +PTOyK6UDJkXiusy0FdcEuYCY9x3ySti07iC9M5asjNgNNszxj54ngIGaC/8aHMMLIrO1
	 ElCl5S5XrgAcyrm4h9w/OCq8kXW8a0yXvkEorJMnsjtvgM6gA8pp7AJdEWfmPe4L09TPQ
	 rKTHD7GscskkmjQ9D4neTHH++7Gn3W73p3oPAoIxSP1BpoEwdyRfl9/BjJkVpWYsnUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xhGEds6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.68
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011068.outbound.protection.outlook.com [52.101.70.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E7A606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 05:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xhGEds6s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h0JYce5xaqialsPqulAuec39xBtt+8Ajx3tOkXz412M0luHpoSSKxPdOtg687sTX30GrU+d2R9iQF3TIdyJvCnewpO9T+GWn9lzYfG0YsNxi24W09OF3VrphOaW4Wu3RXqEoscWSoeXs4DfB4ImPnN4/ywRn+Mwjuf9QntmxAiAaeE4UZLD2DIMCJu0PsPtAph22fxvBNkEDmCFsESFxvso6pSAubQ5MKzTf029d1W/iyI/cS51wGIXOC12NzSTO1W19+b7udV04OmtqZXy2EspMBdc9RdOAZEnzZtgREu4ppgBI0wAD+daw+m/C1jAytr3NmlxZ13QGl3uKN7zMSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b4qAjCsDMLY6o/sceorgGasHrtOPB6hPc4joRXVbSAw=;
 b=P8jIvrLDaOoDy/1qGRtfwe+W4vmjY19KvmzQ2HAiqNery3V1sfQOnxqyVDOKpRZ4BAIaP+g8y4XUJueCTRrt9ce6IS3GKORGDhvxqoSMkyz+U9J1VrFNK1LqUyw0UvDlZeJFU9xIJZOQzMtPa0yXz+VrtNzPVoqu/tNeEAwghlZJA70JJIVrLyy8r+jBhp/AxmisH9yhJLh+ZroERIZS0Apv73KEC+QCaqQ18uxTtN5HSl67aywpDbaJVfyi88K/Wg05jOlMZKSufgOdt9K23Wjfotp6f1tPz4OhGaXyAGSgOEqc2ATp1wyy83GBw0rqnAT7r7Wa8y1Yiz0ZdB+BQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b4qAjCsDMLY6o/sceorgGasHrtOPB6hPc4joRXVbSAw=;
 b=xhGEds6sOowIkbkFNFf8PLxFNAo6Im7jW2Upf8QNAlBGDDpq2MG39nNZ3euoVVQpZY4PuKjLmwfgdBeGFIVVMy5ubmw+4B6WvSEPsb+3tVxospbNJgKhoIW8H65BgsOK9J25L4XZWC/8rQG7QxOT0Jnghs9+z9F5uiDrmBK3RlVIJ84XPdiyhdpD8M/EIwc3PAcy/zTTU9oTd0Tctil6u31D+9bUSzs+GrxXP/4lBUEHXBzhvUjQUO6rjSsdReL6HXF13cRDAR0Cu72EI09nVDhTVLonyBM/Ix7DUDaAVMV5dMXDEe+E3Z7Mt2St0fvuVnplBbvgxDbzxM6inlv9aQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by DU2PR04MB8981.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 05:30:27 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:30:27 +0000
From: jeff.chen_1@oss.nxp.com
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jeff Chen <jeff.chen_1@nxp.com>,
	"jeff.chen_1@oss.nxp.com" <jeff.chen_1@oss.nxp.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"francesco@dolcini.it" <francesco@dolcini.it>
Subject: Re: [PATCH wireless-next 1/2] wifi: nxpwifi: add firmware TRPC command support
Date: Wed, 30 Dec 2026 13:30:09 +0800
Message-Id: <20261230053009.1188248-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <899aa00f36de4427bb155516e512761d@realtek.com>
References: <20261230025720.1122573-1-jeff.chen_1@oss.nxp.com> <20261230025720.1122573-2-jeff.chen_1@oss.nxp.com> <899aa00f36de4427bb155516e512761d@realtek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0004.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::13) To VE1PR04MB7280.eurprd04.prod.outlook.com
 (2603:10a6:800:1af::22)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|DU2PR04MB8981:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4db72cbf-bf96-4f4c-8838-524b4f8bf90b
request-id: 034fad84-6238-4109-9774-08df663602ac
X-MS-Office365-Filtering-Correlation-Id: 034fad84-6238-4109-9774-08df663602ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|19092799006|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	HsEYIqiW1Qgfa6XteTUVsgMvpJhu2vQpnqBiznBgs/S14SneW3EqwecLpOfmzsjJnbkkR+NUs5sGZkhSdCneVT/ySmWPv/+FViQKICjHNnZbjPu7sCh6vJeUvtV6pir1XP8LPx364KK8zNqOBwnBe7l1US0Ty0gVkG3ug739HbyERP02L8vyXyao2WJyOe0NY+9Ek5Ky+B2p1pVVv+bwpmZsGW39HuDMZx4ddb71/v35vAdXVtFHjQuyANJT5pB0u5nilFrZgQk8X3/x4xuhen3cDrRtfSN0KnvBMYDRaHZdxRj4O/0ZgOiMFHCHd0o9FKjr5j8fL3s/h/uz0456jFRrRdfTqP9gHEboMEzqbIOzNVeqnhbFKCTgsPUe/+QlIwMDZtXMI/qvsm1vd2+a9KgOfGnWJtf6VuKMc00HEHytaf3St2kIOv4YFio+puPrSq9GrEKqJZJNVRV038uNUkXiCPC6T9AGNWlJh5bmlCeosfkLVBxIf38C2wJlJho3ynlxXYzQ6cQZzol0e6ekOfEnP8LHlYA0xSwqoUnMxAFcR8P5gvp2qKmmYctwiKJx1BNQd5Bt0mbMjRf5RnFPHPvI6X0PNxHw7+HV/AynjerZpfkQzHAVjZun/CRULCNjUukoToiadU8mh5+PEhusDqUHYV1D4AK3HXh317HlmL8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(19092799006)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IxWfVhLBay0dgoGdMfny6U6xvkAbwwMJoecX7FiZDI2TJQB2JNABy0wi76Ed?=
 =?us-ascii?Q?gDrRFZbTECv2zkljuiSIEntscAPWEc8WHOadR5FPcmNdyE2nVgbmzQ941b8P?=
 =?us-ascii?Q?NTf3zTRRt+5ABq9edkxT1XtrIWFYzhoCSLNOmNVrFY4t9S40P9NfCzpw1hg/?=
 =?us-ascii?Q?ZRSYj1U/o81Y7R40byvVdRxZQoTOlrg7LtW1WhzgVg638iD70ri3bfDg1J+K?=
 =?us-ascii?Q?bDMrdtY4Zaax3jG4bYOPOgGEB9PxeeGEGmPa3ELSqWZbwlcR3dIofTQY0EHR?=
 =?us-ascii?Q?9jAm5fbnRCWK5yvopSi5xFr2JJHw6GJVYfzcOP5yZrQVn7bMPiUZPAkKCZ3w?=
 =?us-ascii?Q?+BsXjLbla4Q4kLR1XJVpUu42WBku2bF615eY6wz3HlUtdplF4POKKLHZJUT+?=
 =?us-ascii?Q?pRNTtzzW3crftTBiIUn8Fj3jumsyU0xvO6UQ2ty4rO7bl9DFIppyAm+4VqJR?=
 =?us-ascii?Q?OrA6wsxA8sSjzhYNeLalq/rZXfmh/+DOkxF1NxlYYmYzBjbjr0B38sBJWAXl?=
 =?us-ascii?Q?6KxgzMj+YszRiEJOga0QzkkwVpCA/aT3XAjoeA+9f/u643ddby0NFkh+ziFo?=
 =?us-ascii?Q?tnTruzve1rjbJiXebzRulP/d9zjUKpBINO3fWrZ/Baw3a/FQUeZrrJYwf+HD?=
 =?us-ascii?Q?v/wmEKrtDuAQd/jv0YDBIQLVrKnrp77xspyu+NHERZPFkYdcuZsTpwH1Lltf?=
 =?us-ascii?Q?6l0kXeXgM0c7cDEHx0tRmfUq0X4bcBgBAvcKWykp+ihfca78EBwCKHqJ7cxr?=
 =?us-ascii?Q?yXg0N45QbPM2VJLPyXOdc9jO1qhtowbr9APEIxOurIUFWib81xjKAOT9xLZh?=
 =?us-ascii?Q?kSbYH13gp1IGEsST5Zn1RWTmyNlXWPfOISUJHWqKqShjXBQSrkvRBUWzjoX3?=
 =?us-ascii?Q?SHiJRwfsE+dxkwSQKcmXmVQnzc092HBqwPUu53GlLZos3ql8hO8ytkFG34TI?=
 =?us-ascii?Q?BqK++DnEXoj8zDK9te2yVDc69X4TI8fbpL0O+6xkYrFQkH8jisbjWsb+C6Qj?=
 =?us-ascii?Q?LpVsHAjrrLQ8TkkovsyTKxVwOHNJNBBaIzjfHyR5Ay5GwfNgxDlT05irUmmy?=
 =?us-ascii?Q?49DShkuzqzxTyR9byrTdaGiKq0+BdQXBqhmEwPkNpNU+F+h60IjsVn8YKxC+?=
 =?us-ascii?Q?e70QSa4kUOaPzPy2OfSVSZopxTwg0jE+6NOB+7eBY2nHrxVWoaD3CNZhRCTP?=
 =?us-ascii?Q?ICTyhqUWPvdINCQKpSIZy3OEsXXDxH+H4fyNqirY27sTsa+S+E/6l/+vQ/cS?=
 =?us-ascii?Q?wXo1t+wlHLwntMQ64dKm0des/FFtSIOzoDhYnup7/I6rE8emE4xgKB4Y4dar?=
 =?us-ascii?Q?MR+yj2gg3Yw8EV1z6T2rXioMYJj7nYUI4DKUTBvew+jRtmfBmvx4E5MDgHop?=
 =?us-ascii?Q?CtJbyBjo/IFrnYysZRPTDcqpyB1NpSmesosWTTK+zqJzgQCU/9wxX6OezzaC?=
 =?us-ascii?Q?ViUeimtK5TLezzeo9Fpa4fz26wx24UtWz1em335gdijFvXZiEb1rMF24pX4+?=
 =?us-ascii?Q?p8quLZBiHa27KLRFqBxFPgEDTXJ6yFRMjkvZ1cqTpL8qXAYa8ecnB/CQG/ty?=
 =?us-ascii?Q?BqiUyg4UR9A4TZQaCgq0gw5wNUQtQUQwE4UuYE6oM9B41JlHsCmTqBTaN/N2?=
 =?us-ascii?Q?/cm8idDEcKBH2o/1GOR/1ww5QznDO3fnOfucWyCZDlqkPk9Lm67tgSCwGOV8?=
 =?us-ascii?Q?qwUD4+XUnDllUaBiIu6KJPRwJ6vX+i1OAUQerxprFa+Lzj4CgOjERf6x46VP?=
 =?us-ascii?Q?zSZbXtdRkt5wxlcKmoxig5ECc5KU4HMYInjG8ZCJ7SMWq0ogfnR0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 034fad84-6238-4109-9774-08df663602ac
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:30:27.4896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: goT896S82arhpUTG0ezS35bSQvO3b8w7z4AZtUL0KhZhcUhtGMOtROC16y7P2Wn1vlpFYV3tZ5feaDOSWYNqjlg+J6wl5NyyMWxM+Vo85AH8Hx1kr+EvZWlEWfrxEOYT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8981

From: Jeff Chen <jeff.chen_1@nxp.com>

On Wed, Dec 30, 2026 at 03:49:02AM +0000, Ping-Ke Shih wrote:
> jeff.chen_1@oss.nxp.com <jeff.chen_1@oss.nxp.com> wrote:
> > +static int nxpwifi_ret_chan_trpc_cfg(struct nxpwifi_private *priv,
> > +                                    struct host_cmd_ds_command *resp,
> > +                                    u16 cmdresp_no, void *data_buf)
> > +{
> > +       struct host_cmd_chan_trpc_cfg *chan_trpc_cfg =
> > +               &resp->params.ch_trpc_cfg;
> > +       struct nxpwifi_ds_chan_trpc_cfg *usr_chan_trpc_cfg =
> > +               (struct nxpwifi_ds_chan_trpc_cfg *)data_buf;
> 
> No need casting from void*
> 
> > +
> > +       if (le16_to_cpu(chan_trpc_cfg->action) == HOST_ACT_GEN_GET) {
> 
> Early return will be more readable and reduce indent. 
> 
> > +               u16 resp_size = le16_to_cpu(resp->size);
> > +               u16 resp_len;
> > +
> > +               if (resp_size < S_DS_GEN)
> > +                       return -EINVAL;
> > +
> > +               resp_len = resp_size - S_DS_GEN;
> > +               /* The firmware response contains action, subband, and TRPC
> 
> First line of block comment should be blank. 
> 
> > +                * data. Validate that the payload length is within bounds.
> > +                */
> > +               if (resp_len < sizeof(chan_trpc_cfg->action) +
> > +                              sizeof(chan_trpc_cfg->subband) ||
> 
> resp_len < sizeof(*chan_trpc_cfg) ?
> 
> > +                   resp_len > sizeof(chan_trpc_cfg->action) +
> > +                              sizeof(chan_trpc_cfg->subband) +
> > +                              NXPWIFI_MAX_TRPC_BUF) {
> 
> resp_len > struct_size(chan_trpc_cfg, tlvbuffer, NXPWIFI_MAX_TRPC_BUF) ?

Hi Ping-Ke,

Thanks, will fix in v2.

regards,
Jeff


