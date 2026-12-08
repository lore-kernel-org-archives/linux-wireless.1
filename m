Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796767675;
	b=lDtzup+Y0is/sgDFqcWvesQiBqhikbcYuddw4wvjvT/DAfdcyOQ99U0mA2PHsygZLMTs
	 BvtoYNn8qiCbLOr3c8NDI9wdxMXmv/GePiFjlxcDOYpZBi/rcKUn/FXk57KJpZP0Pg1S7
	 480zAEWad3tkhC+7MLY4FAxLXo1wKgUeWmvC1ilmTOSmdmYIXOrJL2+jdr7kfoy1OVWUt
	 HVQMi2n5jXA4BLWVb7+c3BWc1toQ1CsdJfQnUGw7ChUudu9jxcrGouek6Ty2U9q4xbNzs
	 t7riR7AQRhWt8/p9f0XDB9477GyTtg33bmatblSONDh2A4YjkbPWu7FKcR2/YNR6ELQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767675;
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
	bh=2/4SFwlE9SVhcycwJ72v9fMPIV1IfPMnJFFNIpi9mck=;
	b=jM0DdFcjFeoYobwlwLyYvVeyONVvOM1VCs+7N2IrOxT5uXD15K8Jui5TleSra61dMsYO
	 UM8SrMRt6kmuSmczauhPSGeD3wifCPnRhdYgowYH6pzAwI0+SkzUSiLatrONF+X5LGlTn
	 WZdY1D7e6YogzUAOFeZUIyJMOQ1Fiuy2MahJSh6S5bAq1O5LTx9JzsTBMAjXuAOQTeYlf
	 bjoDyOEF0JbXCLSNysKGpOPSYxV19eyHU1LfTG5f9Ufgkp/iOqyeU+OCXCj2pkE9y+VpE
	 B4ywJE4VYZRI7HFmAQ+1xmF1wq+36hb+D00SdjZwOiZxpvqtYq/o3lPljavAS++YI8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philips.com;
	spf=pass smtp.mailfrom=bbl.ms.philips.com;
	dkim=pass header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=RcOvZI8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.27
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012027.outbound.protection.outlook.com [52.101.66.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99806606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 22:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99806606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=philips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bbl.ms.philips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=RcOvZI8C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cwjv2LC2HIOsvY1GmuNOvIh7D3a+abtCoN63WcuVH2m6OYadcf1Ihxtq1s5n+79M7xhZjE3uJHrzyFNxHE0TI4d5mptBN5aADQcXUp3vMBPL8OzCWoZWe6rx3Rx8Y6xKxtwlPd1xog6+cCROCxgezNTTYp8ZzpYR6YYhTXmQjX2H5Sztv2D41Dj+5IGYP21qewnYyjPp35VD+ldpsyxiw58eqIVVXLVUMqJN1UBc3htrECqg4mpzTqsC49KSQXAm9i0r2vq/U0J+LBG3ja+iZLj1okTj4lSlQOYeCvm7JRyyo3DWnZmJ2uUbOKtU+Jaba0sP3nlc7LMJDwk+mH+ThQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/4SFwlE9SVhcycwJ72v9fMPIV1IfPMnJFFNIpi9mck=;
 b=Vt3xnk3E+6clvEBm5d6gAirtfpCFkf9oW3A3rZWzTViDhdSDyD1puZc/AcsJq2XYHRkJvzVeOXAWbwMIpugkt3d3H5wv89sJFkE16dBWo/xgASescFtkppik255K38TnIKrxHxKUAEX2v+aFVJkFmaUB1FwrrjdeJLHdJ8Ilp2+CqhglCy3AkVGo8WOiJVb6Q/fNZeUCzqQzGfVl76HJMEMOfFWwoeJQG7zEmJdum3Qr0aYhHb9YkgWfze9V/ZGLYLO72b8xmTq4vVF42j7uM2i4GsOVAR5yPvbvXIdw39rtZa1YGF8W3y/3bDVQFnCPf/sTVTBvjTdhuTmgIP8+Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 3.248.88.141) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=bbl.ms.philips.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=philips.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=philips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/4SFwlE9SVhcycwJ72v9fMPIV1IfPMnJFFNIpi9mck=;
 b=RcOvZI8Cp/Hr+02lHYXwud4mo+3qrSbp4iFKk9OGaNbKXyWPG+ZnlSiY7a5qvBba8DCH8/b1hwj7FQ9WuEj4oI+ZhqFHQ4GX8+SYsRB+3Ff0MeWATStNMAjU9QWwA4/4Hatr8bs97DzxCW+d1QyCV5vgXfY/1WNwRVKJvKz5mT0=
Received: from AM5PR06CA0025.eurprd06.prod.outlook.com (2603:10a6:206:2::21)
 by DU0PR10MB9197.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:5dd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 22:07:50 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:206:2:cafe::ad) by AM5PR06CA0025.outlook.office365.com
 (2603:10a6:206:2::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 22:07:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 3.248.88.141) smtp.mailfrom=bbl.ms.philips.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=philips.com;
Received-SPF: Pass (protection.outlook.com: domain of bbl.ms.philips.com
 designates 3.248.88.141 as permitted sender) receiver=protection.outlook.com;
 client-ip=3.248.88.141; helo=ext-eur1.smtp.philips.com; pr=C
Received: from ext-eur1.smtp.philips.com (3.248.88.141) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 22:07:49 +0000
Received: from smtprelay-eur1.philips.com ([130.138.84.184])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 256/256 bits)
	(Client did not present a certificate)
	by ext-eur1.smtp.philips.com with ESMTPS
	id aoXCx8sU9f0UDb3Lhx6ZND; Tue, 08 Dec 2026 23:07:49 +0100
Received: from mail.bbl.ms.philips.com ([130.143.87.230])
	by smtprelay-eur1.philips.com with ESMTP
	id b3LhxpEkcbtn9b3LhxiqyL; Tue, 08 Dec 2026 23:07:49 +0100
X-CLAM-Verdict: legit
X-CLAM-Score: ??
X-CLAM-Description: ??
Received: from bbl2xvg1.bbl.ms.philips.com (bbl2xvg1.bbl.ms.philips.com [130.143.220.100])
	by mail.bbl.ms.philips.com (Postfix) with ESMTP id 506881800B5;
	Tue,  8 Dec 2026 23:07:49 +0100 (CET)
Received: by bbl2xvg1.bbl.ms.philips.com (Postfix, from userid 2884)
	id 4A6DCFE0207; Tue,  8 Dec 2026 23:07:49 +0100 (CET)
From: Vishal Gupta <vishal.gupta_1@philips.com>
To: vishal.gupta_1@philips.com
Cc: jeff.johnson@oss.qualcomm.com,
	linux-wireless@vger.kernel.org
Subject: [PATCH v2] wifi: ath6kl: synchronize scan request completion
Date: Tue,  8 Dec 2026 23:07:47 +0100
Message-ID: <20261208220749.3690388-1-vishal.gupta_1@philips.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|DU0PR10MB9197:EE_
X-MS-Office365-Filtering-Correlation-Id: 4529a9ef-091f-4275-a87e-08df5577b2b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|30052699003|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	5Z+eFouEhsLwrIidpVIFnbkZTTQbebLj5A0P3zzyZdl5cToxNla67jKEa1aY829Si91/WJk5KGXHzEEyt7PPPz2TbaeDfFTrXMtRYFcW21Hy5F9D0ePb9F9djmOzwq8/fTciphEfkYACd4k4vx7CccuJwNiDGk0+qi3sP4OU4RdAVtn1k5HNvWa4hy3tShLsbq3a1CESGYcheR0ays2yu1Qhss7llL7EFVXEXJxHDZEguyvFSlYgwyKuaAiyxV7fDXhTslfb6kjUTf0iBWWp22iYMVpobK6vk1sEbXF0SSGQRg1102MLQGr4jiilvqUNybK1MMIjcEmKsI24iEJVcjViehosutzNJgLwge1d9crTacWxhRu+RRhNjMd5MHdi6hBinVdBje9epgvJvFlGFpA2Y7fV7mWJN0lKw5vgk77lEyHqe3dwNcUGM7tbGGAcbTCVOo48M8FVzlkLpwo2UlAnS7smtLlPHDHX+s6O41OWhFfP1rV9lFEwSvl40qWXQdw9IvBjgDq21gSSYfbiQA6q4tdr1WeW5iVSD5sG6K6HnG+XXPr6s1ye7raKse8ZbUCnbXT8RI+c0u+oEqPu0OAJHsUHhFDPkVj3qPri+zNEHaurUlHVdP6UV5e3A2gQGcosCvLEIW8NgIkVLt4t4FmgIH+PUi0PLkuxCm+yc7IZ+Wex+69GbIqs81Oq8FTHDRYR9SFujiu+ai683t355Q==
X-Forefront-Antispam-Report:
	CIP:3.248.88.141;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ext-eur1.smtp.philips.com;PTR:ext-eur1.smtp.philips.com;CAT:NONE;SFS:(13230040)(30052699003)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	X90F3ikvxkEX6/gnJPM7+WbDPjuI8IrRl92cug9VDk+tj6ULzBMnfupNlRwWze7cPBplPX4dqIVdFvhLD87WVf2JVNhhrLTuheKaup6/GDj0qVJHi8eKcDYdbS5GpkheRvCmQFt6Y/gY0J7eJRazLCoUXybdxIG4ZQV6U+YRFK+H+BVyBFVqLbxSWww4irhdSbXA5yRj8DkA7N2ADX7DevB6IynclpLGC3Dman87zERk36+Wb3beBVupFUxtMDbG7smHt4tnAH4h4qZfjWX2UuzjbsA1pv+ecdZvpTLwSIsC4JZM0fVpJCSSw9PPeDbgK/JeuHdoK6aHjBUackGPo73ijGp5HxtnWjmSnbpyHl5TZzCtUG53p1paxSKZZI7P9yBFqct3duQaqOFwsJ+L05+60D0YUwMilS1ARE2ki6qU4igaBVf4n0Yg20s/C/73
X-OriginatorOrg: philips.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 22:07:49.7704
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4529a9ef-091f-4275-a87e-08df5577b2b7
X-MS-Exchange-CrossTenant-Id: 1a407a2d-7675-4d17-8692-b3ac285306e4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1a407a2d-7675-4d17-8692-b3ac285306e4;Ip=[3.248.88.141];Helo=[ext-eur1.smtp.philips.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB9197

Hi Jeff,

I’m following up on the revised patch. Could you please review it when you have a chance?

Regards,
Vishal Gupta
