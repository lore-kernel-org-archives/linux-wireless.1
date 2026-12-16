Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391614;
	b=sZvX8X4+BxA4xJnwAAbxInR9dic2bXfzQ+hewSG0c1YtG4PtQzvV3Ovc++iOPSBeN+7W
	 dfmPfRPCzjMDEsFqhIgUPGJIsxiGSkzrxsOj/sPLDr0OvagbVHb94NEWHQmc/3k3qkLWJ
	 JPmCS+KTHHxS6EmeeIQOuIVE/R7qd3eGpm0wSTU+iJr0dnpdmly8ndHzsONayPAPSXC+d
	 RP3xFtQ7phEBXb/xBrbxe4ZzdQAlwel61B0ZRpHeOFbOKc9IktoAW1aHsLOr+LUXh5GdV
	 k+vI0DsPCjxnMqrx5PD0R7azzeH8RpMwaJmKGJWgHn+b8N4FVKwCgPldH/hHPlgB0zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391614;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=qaMggwbzTikcV2eLoaTXcJbSCm2nUL7J1ZUmQbNQ4EU=;
	b=kq48d3GYv15CJq00kCEE/w2XuezTxGj1cbeUZPOLjvYZBZEGAdufPPLBcRnRCDYCfxc9
	 KhJcY4Ru2lmMsB0o825B/CW0krOtOnlvGTfjAj0tex1s6K8Ef/IEurvc4nwossGGvrqZ+
	 z/Jfg3Tm6EVOtySAmltf4IldFoFoajXo7EKyURGNcHhOizleASMtuYxlMyXAkNRid5PTH
	 WfPYj6wW6hYZs5z169T3/TjhiSK0xbnygQFMDpXzJ5EYsUtJ6CUhiWQp3kc5icPrwhcLt
	 44x5qnpVA5b00ueYYpxtUq0iGsecwwJE7ChNY0b4y+RB44FvG03TlroF+fQ4OO7r5zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VBPERRtO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.6
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013006.outbound.protection.outlook.com [40.107.159.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE95606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VBPERRtO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qbm36z145+hSWiOitDQOUi8Xp2qhag3WLUgcxuPEBZJgOgEvVSEZoJ0WIs+VFOVCvYoFu4YnjHpOUT0sG3CVe37gb0wc5qOMeQYZtqSCsSmRv9LRXgUiXigwZ1I603Mb/dV0QWEKMp16j+/FptCstlQkbd/QefhN5cdIUBPeIjnelolA3Vab0yTChoLQYOjTnlDkauQt3c8XPzjgrpyKsqKtYrqaKuft6G055WpkZpT2J8l+z5/ntuZysApS59MPUGg2OGgZIQeVnMON7aeoRCoaXjrEWD/69L47ZzyX+fuGJo1iwdvBy8DdvE3f3hYxb+fAAjBtFRBwu1UGTAX8RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qaMggwbzTikcV2eLoaTXcJbSCm2nUL7J1ZUmQbNQ4EU=;
 b=hdXlx38IqzlLyTwOvKQ9CYsTK0W3RCXlRzTnwmVZ7QP4auTjXmstKD86tO+BD0LK3TtWMrBDOt5XQz032pcn/XMmAu6OW1qGqw+SKuTY52M45dodlRpy0VSCnhVVtN5Tpg6lJwtHo5hPNEV6QaoNU7uSukL/mp1zZNMrTKHH1vPK6fpkhVRUflK3MF13WxHsOqf5U7XrNC2Pn4LYT0LNtm26y8S2ELTu8xMzZwqgvW9yTWrDvBNmhXuQImq/nm682dZ4ILSUvfniyqk35PuN8N/nLhz559IrE0s8I0jpZ6x/xscOlX8m2m6XJ7DJAOP9MergOWRrTzDRGSq7KU5oyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qaMggwbzTikcV2eLoaTXcJbSCm2nUL7J1ZUmQbNQ4EU=;
 b=VBPERRtObHn5ByfQImeLTcJlYr1bEXJ6WZd24MCIncg9rqSlb4hSirAR/t35E/rk+DF96WXQB8AoVwOHinZdJGzyAvAlV9EKf0JGjznX8fevemTEsHvjzwGm/sz9W2NOkPaK+5lBDtyLsrHVIYKuYWvid8hurtl6dy7Mt+eeH3cCsc2aQEIZXYkEBxtc6OETxgTsrS1Ncl7sVAii9v6Vm7L88z+nJnWi+phDk2LNVMMt/6MXr4SlE/HrPiHi/ZWT3jFHPqS1KyQ34OlmlWUuAPBckvUDBEg8uxbcaft4/nyv+x06nvqZbmjQxJ0jYOg5JFY8ypKwPaBTuFPvjaFRDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by AM0PR04MB11878.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 03:26:50 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 03:26:50 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net
Subject: pull-request: nxpwifi-next-20261216
Date: Wed, 16 Dec 2026 11:26:33 +0800
Message-Id: <20261216032633.310815-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0022.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::18) To VE1PR04MB7280.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|AM0PR04MB11878:EE_
X-MS-PublicTrafficType: Email
client-request-id: b542f289-e587-4dcf-aa74-c9c493c982ed
request-id: 32aa9444-467b-4d8e-dc62-08df5b246c2b
X-MS-Office365-Filtering-Correlation-Id: 32aa9444-467b-4d8e-dc62-08df5b246c2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|6133799003|261026140227099003|261021121427099003|10086099003|3023799007|261022105027099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WuGhRUKCK9Dg/IGIGLPMrWpfTYq7Sw3U6i4//gpX9DmkgSLc8nTIPevZSRrkLvAAcb9+ns28Kz0txjEuAOa/vxORidHAWRkKkZr4vhzgcSGGXv8Wu1ovoYaZ2Y7PWpIm4ixJGKP+mZVvdHNNrQHTv0EMrtPs4dtZuZ0quO+X5QUfsv9ZcaioaEngwLS1ddqZsa+pGJlVPoMSzhZr0qeCqAciX+GA7+POqBXvuBRxeNPMkPKP58imyXAsJWh9YNI7MJhSI+YtH+uWoCIq0qMmfu4Vf/mEYQB+ftN/pD9K5DbkX15HWaBWOMBt5aAbl4gICTabCdxX8eb5PqBz8/iPGCJTTQE1SXNJ4chya9TP/Kaw8gMSBa7fHqMNRHU8Tz9qhOi7WXrJXRrJnFCrN/7nvm4+MMK5HCsaHqB6swTV8aw+4ES7mTGMtd0W5ouomo+MPcykcXuWMmfwc4j4M552PpgC/si3JsfnRL3r8QYga0fLu7pmk/x2rflLuueRXTzqseqqh2Xg1jESoWMaBjLsec0zfZBm9lPQ2WbYhfOLni7TxkfK4EQFUTSm9buguQzRNdQRq20PjLoKbGmL/dPuUm8qNHtskBE8iGrCtQcyV0ol+Fd9GdqL3vfHo1sUieEILdyFq9neKEDLmg14mnGQPEVlJjO0xYsMdiOWBFaeMs4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261026140227099003)(261021121427099003)(10086099003)(3023799007)(261022105027099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5qck93dj/0Z9O58UDWgE5OUww9Ibp8ZMwrJ5JdM6JV3Fj/dv1pSLqDPtLWOS?=
 =?us-ascii?Q?klEt0ot0JGiYCIsVl/FceV2FuN0QMgaBSXotmlFmuLj5PenGb3taSnyAj3fR?=
 =?us-ascii?Q?D9NES+EQarF9QEmRqgVHg2hHD0CUStzRHQIRQg2s5OgBeilnl5hDhwt+0vS+?=
 =?us-ascii?Q?ftqrdVSoYI0/sXxpCp+Z4OGKYqg/Vpj8Lrd+spRHArAx5MWW9BjtcqKzWt/A?=
 =?us-ascii?Q?vnMDOQAIQGXwNzPETxKMev8zwg0lWXJEqLzrNC4bJJObu2/X/d/dFItaggwc?=
 =?us-ascii?Q?wZ0PxAA6CquB4DFAEoDwz0LqRFfKUZgZWdvXbMhtAiZctrHF8h/uwSNQWkob?=
 =?us-ascii?Q?hc9l1xz0/QXjTwf/zsbiDriinhtQQyVEiBjBgOPGE5nMQk07h5/AFBw2YT85?=
 =?us-ascii?Q?RsCBetFaLcOlNIcLfUmN5aTdKAGWphomYDzgv9y/2qNqz54om8iTEDQ4GFHS?=
 =?us-ascii?Q?OQIy4kbwPzRLdS6PyLo/cO7AH1bkR12uC+Bba7izaJWZpvtEtBv+tr+eWa0a?=
 =?us-ascii?Q?rwwgmbooYB4hj4fYJ6JR9eftOx5erm0MUIZhhOXfTTYLUljwEL9kKczo+La0?=
 =?us-ascii?Q?+BWwRDfBNwctEIBoYikV2RaKFwVywuAnQFtHyqc9IBkgQdObjnQSo/ah3+ec?=
 =?us-ascii?Q?3+NnG0bvFZ7zyIkB+bwdC2Lt3gq7dWerVfnTd68mhANsZ1snz13rgiNNtRZ9?=
 =?us-ascii?Q?hginDFiMZFM1Ka31zhIRXXq3BoQ7XpS5rboiuL6Sb0S06Y7UD0HXXewD5et7?=
 =?us-ascii?Q?mhWpjT0bA0U+YYO2IZZSVXxemjCAimDp10Nwa2cWdbMajeD/WJmtzRVMnT8o?=
 =?us-ascii?Q?lTxkiyCcV+67KxsbaQPLcg4S7qNw1PnoV32UgNXAHBXEYQXRHabzPCMbDfqi?=
 =?us-ascii?Q?yRYubDYdRaGZiJVyyNBRa2h4PMcveoGQV8e34v5Oa+/PYeGBGxAQ6p6s2taM?=
 =?us-ascii?Q?XCmIcJnpsN26biPuu9KrAL2rT6xGV++UxZXLlSqtRZXJM0B76CRN0E2BO7Mg?=
 =?us-ascii?Q?Sy4/O/K717d4F8Zy/xHG+glU3Zeo+q/n7MHYShe7yaiYJrQOXmPPFqozSlrV?=
 =?us-ascii?Q?iRhxwUlo/ag8ysnXZ3ZxGjjqNszKg6In5a/WwxRYYal/E/JB+UytIRmiaWVk?=
 =?us-ascii?Q?6zNmk5VF5cDiFPm2yNprzZJBi6A3tTSYrskjd/7vxBbhMfs4PZnTRojVF/N7?=
 =?us-ascii?Q?0fOpQHENh1P0YNnAaLthoJCIxHPkHUT2jgqjSJBzP4E8gHvyKh3eOI9cMCAj?=
 =?us-ascii?Q?riDhmJzgz6d7A08/fFQSGdVi17PdvkDjxtetD30q2m56ChSCZiIHONOjizDM?=
 =?us-ascii?Q?H/sWeCLDV+gaffDT/h9K5y48LYhIiZnzKMaPoW+H2CwZu6W1RbOLYQZTGpMj?=
 =?us-ascii?Q?zJCvmWXoU4LQE6hgQS0aGD3KLjIZ7sPAGL1U8XdcC4pQ3ffH8wUR3x9lK2E8?=
 =?us-ascii?Q?sJ2AIKCK576TNzFLsqr2I3YJ5FR6aSAFwi1PR12VhnS/2pB/Q42yp5VI+bbI?=
 =?us-ascii?Q?dhg9FJvarncqLI8b9Gi49tRgh8AgyZT4qZgH/kUHs8yPtw0goUab0DrzyKo2?=
 =?us-ascii?Q?qOJ8A0wl4XX2F0N+139dRNUaIjYM4TyXV35Dzj5j00KbxXJ6rxrGZ79OBQRG?=
 =?us-ascii?Q?uYloTMUEe0wXr3ZL8BPc/ALfdz+ubiDhSXtoshxGYaFJD3jeVRi7ByNxg9Fp?=
 =?us-ascii?Q?o57sxhFG9VFY+abFo4iOpjtlexYHW9T/eXvzVW41Kb5TDsTTCB1ImvNnJbn3?=
 =?us-ascii?Q?3OW4OqjISzhV65TgTdUBXq1zqI+G9Szls68IJxKZ7CVZVEvipvbt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32aa9444-467b-4d8e-dc62-08df5b246c2b
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:26:50.2822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QWWXiH3FKdnaqg+9I38Dh6X0Ime1AGLaH+HQexFpyr2ys43OI5GdBqQlL3Tf70F7/Mbyy6ajQUEMRuF+v/MAEnUVNLN0dxKKpvhuXHgcEGF3+pNbr4VyTXGmipQYvbVD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB11878

Hi Johannes,

Please pull the following nxpwifi updates for Linux v7.5.
This series adds RF test mode support for nxpwifi.

Thanks,
Jeff

The following changes since commit 6c17058df51333bde765894cdb421862187d8c9d:

  wifi: mac80211: allow EMA beacon retrieval without MBSSID elements (2026-12-15 13:44:19 +0100)

are available in the Git repository at:

  https://github.com/nxp-upstream/nxpwifi-next.git tags/nxpwifi-next-20261216

for you to fetch changes up to 070bda6dc1a1127ad5cce06aeb2b47c5107bd86a:

  wifi: nxpwifi: add RF test mode HE trigger based TX commands (2026-12-16 09:53:53 +0800)

----------------------------------------------------------------
nxpwifi patches for Linux v7.5 (PR #2)

- Add RF test mode support via debugfs
- Add continuous TX and frame TX commands
- Add HE trigger-based TX commands for 802.11ax testing

----------------------------------------------------------------
Jeff Chen (3):
      wifi: nxpwifi: add RF test mode support
      wifi: nxpwifi: add RF test mode TX commands
      wifi: nxpwifi: add RF test mode HE trigger based TX commands

 drivers/net/wireless/nxp/nxpwifi/cfg.h     | 148 ++++++
 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 711 +++++++++++++++++++++++++++++
 drivers/net/wireless/nxp/nxpwifi/fw.h      | 113 +++++
 drivers/net/wireless/nxp/nxpwifi/init.c    |   1 +
 drivers/net/wireless/nxp/nxpwifi/main.h    |   3 +
 drivers/net/wireless/nxp/nxpwifi/sta_cmd.c | 210 +++++++++
 6 files changed, 1186 insertions(+)
