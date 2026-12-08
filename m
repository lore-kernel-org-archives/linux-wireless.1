Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765651;
	b=nH8op+pcGBw3eYcaoBclbqQR4ryJmpDI+2wY0Py5RJPgivyLUVXUMQGf1y59oQAtTiuR
	 7jJzYGUhcddDHHuNcZhMbWPuDLesZpZfDsdsRCfvr1r6odPSOm9JM7zf77cN0fuEWyRsa
	 KZ4OK2pYoP1Qks5B5YbRASYte6SQFuqoGbNXI+6DVg1iKtPYy2AImY3Kgz+KVeco8+B1k
	 5NAGHB8RbjjeOMtgoRl5b7W+m1akEr4DSEfXxHeSctXQSQIeUJF+8euGFZVAyvAqf0rkO
	 Ksqq/ZFxbi5uLki233/OJ6Q9Stl858IfmRgwc+bT8Tz83ZnK4aImtKkTQyS5XCCzfMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765651;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-CLAM-Verdict:X-CLAM-Score:X-CLAM-Description:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	bh=4keQXP1NBMvPvGmEfHNi4G7akOa2sl24N2fE+QXNT50=;
	b=z7hoLGrvcSbhcm7/sy5kT/5Gf9DZ+oyZMCdcY0OfnACfht7uWch1m2ve/riZUhtdTm0B
	 KQ+jqH784opZnImfFbEXkWGk0ZLRj9zav28iKWrWP+YJU+5lK6odDY/l7ZAB8uaQpCCmB
	 daE3OUa/hVlsHQuN5nIOD92NLIptMgJYaRQCCOXLxEjWa2EzsmUtF90upjhz2jf4svFPo
	 IRG5U3biInEDJaBQlOcxnXA4UNU5HO2RrrS1NP31pJY+HW3H79rotfQlNzBZlqHfyo48i
	 zTofDfyts+FZlOZ6PrPXaUEUdgkw5ExUrIDqbD1//czE/vzSc0zOUfyyFsjpTxxxrUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=philips.com;
	spf=pass smtp.mailfrom=bbl.ms.philips.com;
	dkim=pass header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=PGaIMkbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.7
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013007.outbound.protection.outlook.com [40.107.162.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E480E606A32F
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 21:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E480E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=philips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bbl.ms.philips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=philips.com header.i=@philips.com header.a=rsa-sha256 header.s=selector1 header.b=PGaIMkbz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m72AxTt5nxtw+9GlRGXQFEUFq+2zgnlubv0I8AXe6M0sE9gghqkfodIOJ9YwVrrcrRxaoUUFZ/TOOlxbsJ+I5uUNeEBEnJ/qh3CEfHndZFpyqVKULsgyaqfif+ZIOY6Qls1eQAobM2PSyueYfctT4jytVOv78/mfEAlwKiOt2oX++eRtops+ZwIymecfFfY7+LR056bmEv/OyvRPkiTwCGA7SERrwfTW7p/ksKhrRczeWV38wbXj0dDZA9i937PADjuiVrzR59CQMVANmtAS2LZoAaGygdrErTvDq1NpRne372s/cMeDpCGBPUm1LLGGjZbqcvvv7nSEDjqTy7i5HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4keQXP1NBMvPvGmEfHNi4G7akOa2sl24N2fE+QXNT50=;
 b=QvWziqsTpzX47t7iaqIItxnYw8uCXcVU4Ut5WAVVPQgczltzQEIHgeqDIAOip04TwB8vmWHia+iHbJrT4so34tZBWvtpGjBXDJ0jYh+mZSTVUucZ8xQOSQT3AxiDDehneth+v1dnDpaM0Us+ckL9Cn6fNUbx8i59tZGCz3jTeOE7GL61Pd1Zhak1CfoXGSWywpdnujRnGoKCF6tk75yZuzdyELjxfQ0IoDmIuswykeAVvNrNDNXmL+EnzEghDD/D2M3Ih7BMiEsCSmevKm58kRn1dBiOz6rX0jZkYnUx5uSQMhcTh4ww+43s8ubVf2UKPJbML75XT8qArnnQGLLLAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 3.248.88.141) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=bbl.ms.philips.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=philips.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=philips.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4keQXP1NBMvPvGmEfHNi4G7akOa2sl24N2fE+QXNT50=;
 b=PGaIMkbzngx7GgcAnq81Hr+0MD/+rS3v4tBOZ5Aiun9wzw5aRfNrxIAQ5hvvnCSi0RGHWUScSWNXSUvOfgilfrEF4x1mmVMUblVN+aXOIofQBUqLtZdxOitylhMX36HVpCvFGtiadq61rp442sNnV8PYts3ooFwn2kA0Okq3EiQ=
Received: from AM0PR02CA0114.eurprd02.prod.outlook.com (2603:10a6:20b:28c::11)
 by PA1PR10MB9491.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:557::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 21:34:07 +0000
Received: from CPH1EPF0000051E.eurprd04.prod.outlook.com
 (2603:10a6:20b:28c:cafe::15) by AM0PR02CA0114.outlook.office365.com
 (2603:10a6:20b:28c::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 21:34:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 3.248.88.141) smtp.mailfrom=bbl.ms.philips.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=philips.com;
Received-SPF: Pass (protection.outlook.com: domain of bbl.ms.philips.com
 designates 3.248.88.141 as permitted sender) receiver=protection.outlook.com;
 client-ip=3.248.88.141; helo=ext-eur1.smtp.philips.com; pr=C
Received: from ext-eur1.smtp.philips.com (3.248.88.141) by
 CPH1EPF0000051E.mail.protection.outlook.com (10.167.241.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 21:34:07 +0000
Received: from smtprelay-eur1.philips.com ([130.138.84.184])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 256/256 bits)
	(Client did not present a certificate)
	by ext-eur1.smtp.philips.com with ESMTPS
	id aoXKx8sWif0UDb2p5x6WAe; Tue, 08 Dec 2026 22:34:07 +0100
Received: from mail.bbl.ms.philips.com ([130.143.87.230])
	by smtprelay-eur1.philips.com with ESMTP
	id b2p4xpDuObtn9b2p4xioeq; Tue, 08 Dec 2026 22:34:07 +0100
X-CLAM-Verdict: legit
X-CLAM-Score: ??
X-CLAM-Description: ??
Received: from bbl2xvg1.bbl.ms.philips.com (bbl2xvg1.bbl.ms.philips.com [130.143.220.100])
	by mail.bbl.ms.philips.com (Postfix) with ESMTP id D13551800B5;
	Tue,  8 Dec 2026 22:34:06 +0100 (CET)
Received: by bbl2xvg1.bbl.ms.philips.com (Postfix, from userid 2884)
	id CEFEFFE0207; Tue,  8 Dec 2026 22:34:06 +0100 (CET)
From: Vishal Gupta <vishal.gupta_1@philips.com>
To: linux-wireless@vger.kernel.org,
	jeff.chen_1@nxp.com
Cc: francesco@dolcini.it,
	johannes@sipsolutions.net,
	kees+treewide@kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Gupta <vishal.gupta_1@philips.com>
Subject: [PATCH 1/1] wifi: nxpwifi: fix dangling RSNX IE pointer in saved beacon
Date: Tue,  8 Dec 2026 22:34:05 +0100
Message-ID: <20261208213405.3621116-1-vishal.gupta_1@philips.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051E:EE_|PA1PR10MB9491:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 06caa70a-576e-4d61-dc33-08df5572fd40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+AsF1xpTa/a42jThSl8o2GrRDe69Vp40kR0cIz4ZEmHLS4fCvdB9paNS8ryv4JXXuC06glEzjQabfuZoB6XpVUBV+tCJj8g4AX9u4gAdCr70C03j8QpifI3GU5ItHG8+aXyG4uAvxWzUA/xZt2WKMuljqjMc+Gf3FPC98MRDSjW40jZES2ye5O1600grhPBYkZiXM99LIjcswG4WoeoZKWquAPMlxvb/rrlrBX5vYjTjQVP+CtEwS0Ec7dxXIG/n2RyjU88JMrOaY94sT/yxoCRGRfl8+4q5TsmCTGzVawsEXdlkjkhlrZiVRqVHLUntbbqL2WPrusRza9xln9zKhMSZyibK0R18VEXUJejwu4NUq03d9HAcyOqdAgU8qMdYdxvvv4QBBLS6mFB0z5v2jrGcKkJsoMYlL5QBjzRgSpRF90TbbGUzkS/ShuUnCwSlRCppiWL21lILie7e271sLVoMet0FBXL/j3PubvFKBIV+fUYP294xxJ/Yv4iyWCtB5JcUlZVjWCxZfK9IpHMmiBLTlOOlMywGmn3PqDoHCz+yXrmZYAZaQFPey9KhVRPd27HdmqgTsNQ03Ys0AvJ2H0nr8ijOWu1WBHX5peyVfxUCu7OmqmvRz98Sajbu0oDIw2ASOya1mUiSC7qszA30uDR482+uTEPbFOqKCHaDSnQ74OPnldvTp1qB9ay+BWBgTYjcSxrbkFWALEfkVNEYuQ==
X-Forefront-Antispam-Report:
	CIP:3.248.88.141;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ext-eur1.smtp.philips.com;PTR:ext-eur1.smtp.philips.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gdrevO8G5PDQtYbvbXfztfX2l7MUR3O6Nvf9xY8ag03j2FOdZMn2ZXKM2hfrgQ+lfTB2/Sfm/0zYZjZH1feKTdCBo9S7mJsNk2cHyqKa7GBXa7zfDz/CJacAaBkQkzXaAdXnroxxO8l2a61J0gb3zoh50XNC4k+zYdthedoiTow+bvWk90IqSyeKrYkZZiLAZ3s21iXLD7vrcSWDXnH5QW1nLnxYxjdmoOTnzBdkXrSvf534xf83vN7GLF8CHhYB4ENbzLpjBX4qbEwgQ61Jv/xAWMemHUmQV4DViHOF7iKfPkjxGCuJPQf0GM12gU0SJAExCxVYqLztfAlD+Pj5WnYhFCxnIU4JCTAjgi5cPcFPfPsyV261VkT9/IYJhwMI0UpnAU08Cv5xR3+o1yUv7xdMKuVW2nRmEaHNUvEeZpopZ7TcaWqQgaieW5DaLda8
X-OriginatorOrg: philips.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:34:07.2430
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 06caa70a-576e-4d61-dc33-08df5572fd40
X-MS-Exchange-CrossTenant-Id: 1a407a2d-7675-4d17-8692-b3ac285306e4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1a407a2d-7675-4d17-8692-b3ac285306e4;Ip=[3.248.88.141];Helo=[ext-eur1.smtp.philips.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051E.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9491

nxpwifi_save_curr_bcn() copies the beacon IEs into priv->curr_bcn_buf and
then rebases each bcn_*_ie pointer of the current BSS descriptor onto the
new buffer using the saved offsets. bcn_rsnx_ie is never rebased, so it
keeps pointing into the temporary beacon buffer allocated by
nxpwifi_fill_new_bss_desc(), which the caller frees afterwards.

When the RSNX element is present, later users such as the SAE handling in
nxpwifi_cmd_802_11_associate() dereference bss_desc->bcn_rsnx_ie and read
freed memory.

Rebase bcn_rsnx_ie using rsnx_offset like the other IE pointers.

Signed-off-by: Vishal Gupta <vishal.gupta_1@philips.com>
---
 drivers/net/wireless/nxp/nxpwifi/scan.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index e1f7438fceb1a..dca2dba49a00e 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -2703,6 +2703,11 @@ nxpwifi_save_curr_bcn(struct nxpwifi_private *priv)
 			(struct element *)(curr_bss->beacon_buf +
 					   curr_bss->rsn_offset);
 
+	if (curr_bss->bcn_rsnx_ie)
+		curr_bss->bcn_rsnx_ie =
+			(struct element *)(curr_bss->beacon_buf +
+					   curr_bss->rsnx_offset);
+
 	if (curr_bss->bcn_ht_cap)
 		curr_bss->bcn_ht_cap = (struct ieee80211_ht_cap *)
 			(curr_bss->beacon_buf +
-- 
2.43.0

