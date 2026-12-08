Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796767523;
	b=GM7FCYXKkEcnlZ6hI518ea+C51gqcWx+HVJ6192VNGnC+ZcsA6N6gdoQpkFTZTZv2gqk
	 Gug6E+1S0WOMNpIop5zrT4ktC3OH11rLaljC12iFO3w2Gf6f4SfoLotFaHpT0A8woAiSd
	 PRy2UYOc+wKVtRs5jKrnwbEtFdXsPl+TCP78S0w0Y2fqq+x9NZZZ859i4+FA0amSuYMVs
	 1jRMLFTacviNyC6szSOg4zEPRk/buUxLvpfHIaXrgVM+x6B47ZdZXmhngVY6G5wmXB0qf
	 JpGgcmvI6WOPuULYT3LtOOo24DYPvb+6QFCCBiGj5Wg41MEWkAoyTW6tes7y+NOxOxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767523;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-CLAM-Verdict:X-CLAM-Score:X-CLAM-Description:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=U9w7sTBQHQmmnXxSohKCywldQUVUSrSNl0eDbSQSJL4=;
	b=xxZHCb1SzKYkXGZegm1RtHnsVfW4snTvHDrLuB0l6VObmjrMbTz756Oiy2kOqLrg3cdm
	 67GZv7TxKD9yPwDGO/oXv9E3s74YvJYhT3RWAijOnpn5QSWBaMZmueNppidlVZv+N/rFo
	 OL2lw/OYWGLZ3Ml8HUTuPHJG8D6LhQU20sx/YqEqojcDOyHqJe9sDHIdsDAiutTG/6ge+
	 ZxzYTyec9AvI7SLmcFffwtB8/MrOrmo2ezDi3fUoOeNDoYKP8SUBwgSOk1UgRXLxNwEWq
	 9CkEMUZfhtF0xjD1jjeggRxWsGOc4g+Vsokj3yhm6EA1WHQ7xnvH4AQoIyamgOCaOjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philips.com;
	spf=pass smtp.mailfrom=bbl.ms.philips.com;
	dkim=pass header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=I1ejLcoC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.49
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013049.outbound.protection.outlook.com [40.107.159.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EE2606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 22:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=philips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bbl.ms.philips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=I1ejLcoC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MrDzL91KgHKhu8+ZdIHcC8gGYqpiyyi49xJYnuLRAh98ypIfc62DrUsAyHoyfrVT9/aPaPvctVFyNPeg8hNs0o+XduHpBYyuCI88juuiMLn8YL2HwVnG7UyMM4DOCLoU5df2giBeQyjd6HwF+xAzJAD1SBHk6ExkZhKOeB49jncf8ExmKHWASIsqohcieGVVOPPf/BPtU76qZnOpWfhCHh4pT/OoH0f8gK6vZifKy7PX2Lvt4wVMemjZ5KNy5woeYTpYAvycl3rt/3wpp3tv65Qd/pYuVo9Jmkwvi8rWntGmSb/my+WYMPk4SmHGI3LLc/AlLWDLXBOYQq93RR8x3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U9w7sTBQHQmmnXxSohKCywldQUVUSrSNl0eDbSQSJL4=;
 b=TgLw9j7TuFGGsdgmKb//KzUl7xAvRgAeGIQaOc2lc2YSTn7S8096WfrTA0tXOrzS9LNPophS2VjilHeG59OqX2lbr3P2+t81drzpbGnh+UxwQ+HSWe1mpJvT2gS+SUGNH13lseOG7/JLAuDfESTfe2/20DS3J1jgPlWjfXBEmkffzKopl+OkQPymaSL8GiuFPO7+i7TN7/Ur4PkNPLiWxEavNM+VAkEXi9XiGbfdKfQP7B4JaHFUrxEBjPs1IdWCWfWnNu3DNATpnlqf/jrNRXhrGKkfOEbGRmYSQmdng8X9Y8Qa4fCN7uFRmU4w39GPM7jnuSFgAHXp5rBtANRPgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 3.248.88.141) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=bbl.ms.philips.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=philips.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=philips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U9w7sTBQHQmmnXxSohKCywldQUVUSrSNl0eDbSQSJL4=;
 b=I1ejLcoCz5t6fhwmxdgjiAGa5FkBKq+lBZCLq2y/UpmNmU+TcF/C0PGqeU14HPI3ci/d1wLyL9WBU4uiGKWxgXk4mxlzviFNJxAYLt459NBuQVDB6q4iOnyRNCpypckVtHjNgaughCg87iypbg6AQPyDKCny5NByupcbrlH7lxs=
Received: from PA7P264CA0107.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:34c::14)
 by FRWPR10MB9256.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:183::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 22:05:17 +0000
Received: from MI3PEPF00008550.eurprd05.prod.outlook.com
 (2603:10a6:102:34c:cafe::3e) by PA7P264CA0107.outlook.office365.com
 (2603:10a6:102:34c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 22:05:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 3.248.88.141) smtp.mailfrom=bbl.ms.philips.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=philips.com;
Received-SPF: Pass (protection.outlook.com: domain of bbl.ms.philips.com
 designates 3.248.88.141 as permitted sender) receiver=protection.outlook.com;
 client-ip=3.248.88.141; helo=ext-eur1.smtp.philips.com; pr=C
Received: from ext-eur1.smtp.philips.com (3.248.88.141) by
 MI3PEPF00008550.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 22:05:17 +0000
Received: from smtprelay-eur1.philips.com ([130.138.84.184])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 256/256 bits)
	(Client did not present a certificate)
	by ext-eur1.smtp.philips.com with ESMTPS
	id apsbx8wR1f0UDb3JFx6ZCZ; Tue, 08 Dec 2026 23:05:17 +0100
Received: from mail.bbl.ms.philips.com ([130.143.87.230])
	by smtprelay-eur1.philips.com with ESMTP
	id b3JExpEhCbtn9b3JExiqrU; Tue, 08 Dec 2026 23:05:17 +0100
X-CLAM-Verdict: legit
X-CLAM-Score: ??
X-CLAM-Description: ??
Received: from bbl2xvg1.bbl.ms.philips.com (bbl2xvg1.bbl.ms.philips.com [130.143.220.100])
	by mail.bbl.ms.philips.com (Postfix) with ESMTP id C49BF1800B5;
	Tue,  8 Dec 2026 23:05:16 +0100 (CET)
Received: by bbl2xvg1.bbl.ms.philips.com (Postfix, from userid 2884)
	id C02B7FE0207; Tue,  8 Dec 2026 23:05:16 +0100 (CET)
From: Vishal Gupta <vishal.gupta_1@philips.com>
To: vishal.gupta_1@philips.com
Cc: jeff.johnson@oss.qualcomm.com,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH 1/1] ath6kl: synchronize scan request completion
Date: Tue,  8 Dec 2026 23:05:15 +0100
Message-ID: <20261208220516.3685233-1-vishal.gupta_1@philips.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261111143037.688461-1-vishal.gupta_1@philips.com>
References: <20261111143037.688461-1-vishal.gupta_1@philips.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008550:EE_|FRWPR10MB9256:EE_
X-MS-Office365-Filtering-Correlation-Id: c6cf93de-ba45-45fe-7266-08df557757c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|56012099006|10067099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|261021121427099003|261028144727099003|261102123227099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	vlyoZ7FdXQ4DsEPvIiJpUCPL5QNN8SGRluYQwlsNHBAmuUglesRrCPUPcc8R6e2QYhIM92IONEkMPq8VM1dZhO6+8JIe4beeGSbS6bj3SZ3OoD6Q3/khSlkuTVMq6bz4wA7g4rV1NhgH4aOHAo+iJh1CGLRPq6sVqVzsC9frLF0WQ7W2Vue05oSOvYvdOY9komhmWcf3Ig9fhZ5SQIZdnFehqcg8Wl7MW3A/c18OU3tdsGgVFUGS3q0WF4d58Ihs5VovLJsL84lGVYU4HKico5HsWQztGaxXb9x2OP43e/+27N0L8Rx+InZ+JJOzqHtDqrLOSjpcWqpAY4p0pos7uguhzzpwCJcRULGbuTxeUnPDQB5KymDAkFbReUs8inU1/IzEvqam5WwH+jTOBSK/FJlMZyUUMpLO0YR7BQtHHRweY+kBHR9qkm0MKdZ6BCsKKmzzhZ/ZV9Er7FE6ToOfuDEyWpckAdd3iRwYu12Oj++X6JBZI6OBnGZZDuEBADPuxpncSIzdvh6uf3tbG5wIIjbZ/OjbbauvYAKLTSos5nDFHMoRxuJe21cVxXOvI6e5Bz9U1ivkrB6jkYMKRSmcpStBAOjk/3QrEAqGRc7jAC/HTAmNdBYIwxyS7tvklj4UC3P/XSmiUYoitpNPFdJM1igwTyVIVka4upukAPn8JR8=
X-Forefront-Antispam-Report:
	CIP:3.248.88.141;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ext-eur1.smtp.philips.com;PTR:ext-eur1.smtp.philips.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GOFhoYUQ5dqpGKo7wFY9FHDUye95TClmVpr1GYQqj2AEFv2Hh/bH2WpQ2lmZ1u2CrfIwUWqlv2mX2zX+GJGbXkd2+GXNVQJ9GExblcPb7OsSzxBesam1Ddan1+on5mGzZ4Jq7zMe7D2N/eE8ZG4lHDO3/SnNqvTcaT5H2hgMB/WInxu3KT3U9QQS6wlV72aLnGjo0dVREAf3AdFwx47azUj65pntuc8i0YfAG6myGPEkrYiB2PPxkA7iT0nmd5+VvIKgtp578kdrZyOml7qwDI+6VBAvNOLX3K+L1slpKBcpzVNuFoZeW21hpSqQvwsoIbASAFscKikuRP/1gGlU+eG3FKXCPvcFjcxJMgIauBjDuRgPbLr1u96fY4DrPViXCSY/D082deWE0gQBN9RGkkvqY+BamA+AECPXTRLQedyoRW1ACjvhzDN7J/3EBQmX
X-OriginatorOrg: philips.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 22:05:17.1119
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c6cf93de-ba45-45fe-7266-08df557757c7
X-MS-Exchange-CrossTenant-Id: 1a407a2d-7675-4d17-8692-b3ac285306e4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1a407a2d-7675-4d17-8692-b3ac285306e4;Ip=[3.248.88.141];Helo=[ext-eur1.smtp.philips.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008550.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9256

Hi Arend,

Sorry i missed to reply you. Some how your comment is not visible
on patchwork.kernel.org. It is visible on lore.kernel.org

>>> Regarding your first question "but why? I am not involved nor maintaining ath6kl"
on patchwork i see this as a warning msg:-
"wifibot/cc_maintainers	warning	1 maintainers not CCed: arend.vanspriel@broadcom.com"

>>> Now your second question "In theory or do you have a kernel backtrace showing this fails."
It happen on kernel 5.4.x as the code is still same so it seems valid there as well.

The issue can be reproduced as follows:
    1. Configure the client STA with valid connection credentials.
    2. Add the client STA to the AP’s blacklist so the AP rejects
       its connection requests. The client will repeatedly scan
       and retry the connection.
    3. Leave the device running. Eventually, a race may occur: one thread
       clears scan_req while another dereferences it, causing a kernel panic.

    [<7f0edac0>] (ath6kl_cfg80211_scan_complete_event [ath6kl_core]) from [<7f0f2c70>] (ath6kl_scan_complete_evt+0x40/0xa0 [ath6kl_core])
    [<7f0f2c70>] (ath6kl_scan_complete_evt [ath6kl_core]) from [<7f0fae68>] (ath6kl_wmi_control_rx+0xe24/0x1a5c [ath6kl_core])
    [<7f0fae68>] (ath6kl_wmi_control_rx [ath6kl_core]) from [<7f0e61b0>] (ath6kl_htc_rxmsg_pending_handler+0x82c/0xd70 [ath6kl_core])
    [<7f0e61b0>] (ath6kl_htc_rxmsg_pending_handler [ath6kl_core]) from [<7f0e1ff0>] (ath6kl_hif_intr_bh_handler+0x4b0/0x574 [ath6kl_core])
    [<7f0e1ff0>] (ath6kl_hif_intr_bh_handler [ath6kl_core]) from [<7f0c315c>] (ath6kl_sdio_irq_handler+0x38/0x88 [ath6kl_sdio])
    [<7f0c315c>] (ath6kl_sdio_irq_handler [ath6kl_sdio]) from [<806404a0>] (process_sdio_pending_irqs+0x60/0x1c4)
    [<806404a0>] (process_sdio_pending_irqs) from [<80640b7c>] (sdio_irq_work+0x3c/0x64)
    [<80640b7c>] (sdio_irq_work) from [<80144c38>] (process_one_work+0x1c8/0x424)
    [<80144c38>] (process_one_work) from [<80144ee0>] (worker_thread+0x4c/0x528)
    [<80144ee0>] (worker_thread) from [<8014a140>] (kthread+0x14c/0x18c)
    [<8014a140>] (kthread) from [<80101118>] (ret_from_fork+0x18/0x24)

After review from Jeff Johnson i have updated the revised patch.
https://patchwork.kernel.org/project/linux-wireless/patch/20261111143037.688461-1-vishal.gupta_1@philips.com/

Regards
Vishal Gupta
