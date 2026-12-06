Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796557965;
	b=BE8ApoOq7T+gCvGqjuGjuGiAjMkGjASW0kTkPVe+03O55eggsEM/iA8cGTwxi9ovFMga
	 86ukRdTPYb3fx0dUwhQQk6s7pgbvIGSws/0ot+UQ2naywUsHRLjSukADi83vLXlC8hPwf
	 Y4UZxQu/UTPx0utzn+NBEjVI4TCnQLbSNZjZ+SnJorwGXeeBowMpzoXR41maqRfkkDWuv
	 d4KtHCC7tQqW1sE6MiuOCPSXvkAMNZ6mm9XxFkFIPiUsSqaF8kb/pD8hcI3WvLsjgoUfP
	 tgl3VpL0FZ1uBLxHjgS/Qyqe0dyUxD005fk5jd/7iM4UfaeP8evEYp+yJUjarkJS5UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796557965;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-CLAM-Verdict:X-CLAM-Score:X-CLAM-Description:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5skRveW9+fOv8MnkvEsNm9Svm1Ptfg3MjnzZjmQi9bg=;
	b=p6+MDXaVpz7MKAA008XMB7QGDoSlujkGB5pD3gwQwhiLXtPfsBVMaB3waIP7EIa55e1T
	 WyvbLN5Ug0G8Y3jrih+kfvWAZn3IOVo06Xy3u4UwIPOP+ebChpG75Qg4HKM74EfBFFaNz
	 UW6GQOSBnXm8udU80DKJBWTKtUCdN2OxpY4FW7+SURl+CKIKrit8+pl7J0dyIaZumJXmQ
	 O73m+DP4WuXXg3QgsQ8dvhFqie1dE7FBCLPk12swIiF9SIWPZIvJlmC3PR1UOVsBRkeaz
	 BZKkC2snZGvioE4WsvzxPf+Vmd61HEJVK38Pw9KTrGTh83jmCQ5FSdyxUdR1brXWCyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philips.com;
	spf=pass smtp.mailfrom=bbl.ms.philips.com;
	dkim=pass header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=MHaFVxZU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013047.outbound.protection.outlook.com [40.107.159.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CF5606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 11:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=philips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bbl.ms.philips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=MHaFVxZU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IoeqffXZJL3QFP3QVTNgyCJMujb8TJR5q8XpL0zPlMJk8sr1uuAUdXr8nZYPEkKdOr1+qlmoZiNKQpkS8ziQ22BHTIwOykYFZBoPt6i+FGnw1VkxueO1OWPsVhNStgF0zXpHFlJRUeuZlWugrGrZg5maVXwJFYITu7YQXEEMo6O+hYBR6/OzIOxH873nP8soRioFS6KGLhozYN4NsvLAV71t2YAanOL6AZTeTzDtDPePnBu9dLUQ8NYc6hVvE3Tv7XQWnfuj5Ph+RMZpjuP8C0TtKSkdsxxsrKUJM4bFuEXDJbr+jV83+yW3/HzRYXyyxONl6WO0ml4o9b4es+DTTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5skRveW9+fOv8MnkvEsNm9Svm1Ptfg3MjnzZjmQi9bg=;
 b=sHHglutIaOkWfFm1JGSwhNTlDXoA9OpB2LsPdrIgFRlT5iDfw9jIZR4P4IQFo0FKVm0U0IxNgejLEJs8rV5In/fXrIu++0Xq/RvGdq+GzbIbOHAmi0NVcNesoyWwFOmPyZftjdNt/Zzr3lb1fqtjeWHzrM42cjyWiJhKETKjh7o5E/ao0n2pGQ+p77lARnUDZ1moL/66eCCVRXx8mCkhp05NMOYj7zBy46M4VTMeUIQt5jJzomWgvAePiYrFs5YLW1kZKH/iTNP8PRa941g+Qa0HoSbXQuel+Z1h01fVCk/LcsxbjD4O4m2ZcBZWUw1NEG96whT312NH4q0haRxy7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 3.248.88.141) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=bbl.ms.philips.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=philips.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=philips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5skRveW9+fOv8MnkvEsNm9Svm1Ptfg3MjnzZjmQi9bg=;
 b=MHaFVxZU8gTU7LlgIhV1+HrwlFu1104F0iy5D16v4R9R2LU74WWr4TKdgPkk3ASsbVHIiCXVXXwcLjS0szN7k7OKHou/4VxvLaFA1UT74fpXkZ4UxV8JUggmxOFDJucwcEA3MuXTXTwhDgJSwnU3VECI83DhM7VAuaXx0hCKc+U=
Received: from DU7PR01CA0024.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::26) by DU0PR10MB6274.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:3ed::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 6 Dec 2026
 11:52:39 +0000
Received: from DU2PEPF00028D0D.eurprd03.prod.outlook.com
 (2603:10a6:10:50f:cafe::7e) by DU7PR01CA0024.outlook.office365.com
 (2603:10a6:10:50f::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 11:52:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 3.248.88.141) smtp.mailfrom=bbl.ms.philips.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=philips.com;
Received-SPF: Pass (protection.outlook.com: domain of bbl.ms.philips.com
 designates 3.248.88.141 as permitted sender) receiver=protection.outlook.com;
 client-ip=3.248.88.141; helo=ext-eur1.smtp.philips.com; pr=C
Received: from ext-eur1.smtp.philips.com (3.248.88.141) by
 DU2PEPF00028D0D.mail.protection.outlook.com (10.167.242.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 11:52:38 +0000
Received: from smtprelay-eur1.philips.com ([130.138.84.184])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 256/256 bits)
	(Client did not present a certificate)
	by ext-eur1.smtp.philips.com with ESMTPS
	id a9P7x74lif0UDaAnGxxm20; Sun, 06 Dec 2026 12:52:38 +0100
Received: from mail.bbl.ms.philips.com ([130.143.87.230])
	by smtprelay-eur1.philips.com with ESMTP
	id aAnGxlx6Gbtn9aAnGxcA7m; Sun, 06 Dec 2026 12:52:38 +0100
X-CLAM-Verdict: legit
X-CLAM-Score: ??
X-CLAM-Description: ??
Received: from bbl2xvg1.bbl.ms.philips.com (bbl2xvg1.bbl.ms.philips.com [130.143.220.100])
	by mail.bbl.ms.philips.com (Postfix) with ESMTP id 5498A180082;
	Sun,  6 Dec 2026 12:52:38 +0100 (CET)
Received: by bbl2xvg1.bbl.ms.philips.com (Postfix, from userid 2884)
	id 4DB64FE023B; Sun,  6 Dec 2026 12:52:38 +0100 (CET)
From: Vishal Gupta <vishal.gupta_1@philips.com>
To: arend.vanspriel@broadcom.com,
	jeff.johnson@oss.qualcomm.com
Cc: linux-wireless@vger.kernel.org,
	uwe.schnick@philips.com,
	vishal.gupta_1@philips.com
Subject: Re: [PATCH 1/1] ath6kl: synchronize scan request completion
Date: Sun,  6 Dec 2026 12:52:38 +0100
Message-ID: <20261206115238.2630430-1-vishal.gupta_1@philips.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3ef121b7-8733-4179-854c-25dd39fb11a1@broadcom.com>
References: <3ef121b7-8733-4179-854c-25dd39fb11a1@broadcom.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0D:EE_|DU0PR10MB6274:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7a32ff82-8095-4b49-6c4a-08df538f6d3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|6133799003|261009221227099003|261009221727099003|261009223327099003|261009223027099003|261009220027099003|13003099007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	wU8PuHl0gMeoSSCCCrVShvBZuoHew+OfunbRESRGqg2Cne2wpciDrSRAEQa4qUCrS+ntqzMYuk9m5LeXBqWMcXtJoMcsG6bI2/EmW7Me1P7A20PmZZnSAM8UhVqQmqQM4EM3fat2zhiMW/zdWvMDibVB9LmBW4VpXdpyUe7A0O44QWb8vNnJgVw2tKp/BulgEXUJzWsernd1EQjWv7xDkjEsfeFMVmecEAN+YWxyLML3C7QeMksOJ6ARS1le7jJfyyNH2m45yXFcbtxfvDW5zOdLKzLAt0n8LCqYaWY4H2GzuGC40kYSVkfzUK7PiriYxBPynWVeDX/guS/tkwVajlUjQIuxnE2axLpu5NPDmrjZJpAyppJggUNfvpA4Yf9bX6BmEct9Pdc0za0L118p2PQ3hFz0qKT/KciKmkMWs13SNBrde2bNU4l8Y0d0M+WKhUO38NQtN22iIs2aaGAVkVOPhdk0k7T++SyN4lBt2qADNFRojojsXm3oX8PljQixtrv/VV59M3IuA5BZDb5sIRmAs285L9Q12yy+YztZqurg7UgxEBWJhDALwl2IM/B+OnUB3lqQp9ELtajESrodxKvDiMIXq2jDIv9xYW8p/Yt4ourNEVjT9Ei5h15zHruZH3EK0XoCTkJblFGOZZcwDxAB5hC4pPbdnuZcg24W7DU=
X-Forefront-Antispam-Report:
	CIP:3.248.88.141;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ext-eur1.smtp.philips.com;PTR:ext-eur1.smtp.philips.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009220027099003)(13003099007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XBO/OsDbSgTr1hJ3cpI6d6LoSfV2g/nlBRGDrKoM8LCgU2h9oFoTS7iZckUn7qgpZnl5sTsRjUWKEWDzkEA2RpdKDwCcU5m6Z8jV7/APLX68Jpo2Wt+u+LBHLil2fe8TTxYArWjbD/ON4bYFfcIK11PMBr9FNHEznGft4tQLX5LHv4xiU6ssnT6EXLmL0PK4YsEfUeR/ArKENXjS9fbkXG03CvqyKEn7aW/86D+hi0wsPvWVCfPlF5ocY/XtmRDKK1ob4B1/4nkz79tTRfSKpApuf03/Vt2vE25WR1F1n28g0nmXP7wGAxH8K6OzK+JmVvN1gwQhdIO9hUapIDOzoHVYHOrrPbjPEC3mJQS8suAC8Cihfpsn6P0kmQYJRB2uhUOFe42+EohbwNd4qH2i06klRjxcRUcgWnELtE7NEOiplHfmkcwR0qtvCyHFgbwm
X-OriginatorOrg: philips.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 11:52:38.7959
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a32ff82-8095-4b49-6c4a-08df538f6d3c
X-MS-Exchange-CrossTenant-Id: 1a407a2d-7675-4d17-8692-b3ac285306e4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1a407a2d-7675-4d17-8692-b3ac285306e4;Ip=[3.248.88.141];Helo=[ext-eur1.smtp.philips.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0D.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6274

Hi Arend,

Sorry for the delayed reply. I did not see your comment on Patchwork, but
found it on lore.kernel.org.

You asked why I included you, since you are not involved with or maintaining
ath6kl. Patchwork reported the following warning:

  "wifibot/cc_maintainers warning 1 maintainers not CCed:
   arend.vanspriel@broadcom.com"

Regarding your question about whether this is theoretical or supported by
a kernel backtrace: I observed the issue on kernel 5.4.x, where the relevant
code is the same. The problem can be reproduced as follows:

1. Configure a client STA with valid connection credentials.
2. Add the client STA to the AP's blacklist so the AP rejects its
   connection attempts. The client repeatedly scans and retries.
3. Leave the device running. Eventually, a race may occur: one thread clears
   scan_req while another thread dereferences it, resulting in a kernel panic.

The backtrace is:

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

Following Jeff Johnson's review, I revised the patch:
https://patchwork.kernel.org/project/linux-wireless/patch/20261111143037.688461-1-vishal.gupta_1@philips.com/

Regards,
Vishal Gupta
