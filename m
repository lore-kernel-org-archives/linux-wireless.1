Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.112.30.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528753;
	b=AYMTBgcyQ2U23hBh7yEus5B0BqvTj9if4/ogGCCz15cKOd+LVaJYNjn7JLZOUKQmfsIT
	 C3KS4zkSuY50zzAmPLjj5rzhghnxUalas8mSFsSMUG0Kawy+YCuZt3ZM2dxD7VJoCCe2Y
	 IK4J57S+KZCspPFbXtrZx2XyCguW7mYOBBwlejCSMSQOIBumPcLiLV9Iia8ZmeD/2QKej
	 fsbQ6ViAPK+tK5TP6UqQ0EVixFAfNZ4Ks4CfRV6NjUWZzMo+S+4KhxzqJBBmSpsCYILR9
	 klsSZwBaTYMirPa09CiCxRXHszCbDG6gMwd8kgr1GF++6QwGt5KXt1byeTJBoOPsk+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528753;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XCEVfE10fYnzxrA7UpFxlHsK5HhXagH1UFlMkdN9CmI=;
	b=NWHSJhN6HvCUygo0OUTNRfb/xdWv6Q8X15ab2SsLi0FoolqsA18Z2XHe8QbUSHcCNM1i
	 nzDUvb/KXR7nTd2QWIM/q0G//MqxtIOlfaEIVtfYyqJlCTcrMbma8Y3ZAZEZgRImPevuP
	 aYGXzhwmeFc1JMEFcsItp6715Sn9Sk8LYeJdB1hGtJOOOKz9MOO3UPFaWZ6BZILoOgu3A
	 ZoF4bNc/FeezEYd/rvrLOBgfcrulJLkP6TyVQTdwVcUh1K5hjSKRIKXlg2XfAHe/JGHMn
	 yw3eP27WQdOCwW13a5DOtkoB4l5wuoNazIM3ekWtzLFODu+1jnGo7tZXr1rua2cTUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=wens.tw;
	arc=none smtp.remote-ip=140.112.30.76
Received: from wens.tw (mirror2.csie.ntu.edu.tw [140.112.30.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E442B606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 07:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E442B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wens.tw
Received: by wens.tw (Postfix, from userid 1000)
	id 696106018D; Tue, 29 Dec 2026 15:19:10 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Mohammad Alhomoud <moalhomo@gmail.com>
Subject: [PATCH v2] wireless-regdb: Update regulatory info for Saudi Arabia (SA)
Date: Tue, 29 Dec 2026 15:19:08 +0800
Message-ID: <20261229071909.3793879-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Mohammad reported that the country SA entry was missing a rule for the
5725-5875 MHz band.

Besides the missing entry, the existing 2.4 GHz and 5 GHz entries are
using old band ranges that line up with the channel boundaries, not the
actual band boundaries commonly used in regulatory text. Also, some of
the power limits are incorrect, and indoor restrictions are missing on
the lower 5 GHz bands.

Update the rules to follow the regulatory text and references:
- Band boundary frequencies and power limits use numbers from the text
- 5150-5250 MHz bumped to 200 mW
- 5150-5250, 5250-5350 MHz bands gained NO-OUTDOOR flag
- 6 GHz band reduced by PSD to 200 mW then further reduced by 3 dB
  for lack of TPC
- Missing 5.8 GHz and 60 GHz bands added
- wmmrule=ETSI added (per EN 301 893 in RI117)

Also update the URL to match the updated domain name, and add the URL
for RI117, which gives the technical restrictions and applicable ETSI
standards.

Reported-by: Mohammad Alhomoud <moalhomo@gmail.com>
Closes: https://lore.kernel.org/wireless-regdb/CAEAEWWvOXxk=Bu0=F233pDiOQh-Yg7upu4d8NrcfyY2DWPKf=g@mail.gmail.com/
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Changes since v1:
- Fixed rules for 5470-5725 MHz and 60 GHz

Note that the 6 GHz TPC reduction is a conservative choice. The
regulatory text is unclear on whether the reduction was adopted or
not.
---
 db.txt | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/db.txt b/db.txt
index 4ddf8a6..c787bd7 100644
--- a/db.txt
+++ b/db.txt
@@ -1890,13 +1890,25 @@ country RW: DFS-FCC
 	(5490 - 5730 @ 160), (24), DFS
 	(5735 - 5835 @ 80), (30)
 
-# Source: https://www.citc.gov.sa/en/RulesandSystems/RegulatoryDocuments/OtherRegulatoryDocuments/Documents/PL-PM-002-E-WiFi%20Regulations.pdf
+# Source:
+# CST WLAN Regulations (Decision 474/1443, PL-PM-002, 2022)
+# https://www.cst.gov.sa/en/RulesandSystems/RegulatoryDocuments/OtherRegulatoryDocuments/Documents/PL-PM-002-E-WiFi%20Regulations.pdf
+# CST Technical Specification RI117 (Issue 02, 2022-01-13)
+# https://www.cst.gov.sa/en/RulesandSystems/RegulatoryDocuments/EquipmentApproval/Technical_Specification/RI117_DataCommunication.pdf
 country SA: DFS-ETSI
-	(2402 - 2482 @ 40), (20)
-	(5170 - 5250 @ 80), (20), AUTO-BW
-	(5250 - 5330 @ 80), (20), DFS, AUTO-BW
-	(5490 - 5710 @ 160), (27), DFS
-	(5925 - 7125 @ 320), (250 mW), NO-OUTDOOR
+	(2400 - 2483.5 @ 40), (100 mW)
+	(5150 - 5250 @ 80), (200 mW), NO-OUTDOOR, AUTO-BW, wmmrule=ETSI
+	# 200 mW with TPC (RI117 / EN 301 893); 3 dB less without TPC
+	(5250 - 5350 @ 80), (20), NO-OUTDOOR, DFS, AUTO-BW, wmmrule=ETSI
+	# 1000 mW with TPC (RI117 / EN 301 893); 3 dB less without TPC
+	(5470 - 5725 @ 160), (27), DFS, wmmrule=ETSI
+	# short range devices (ETSI EN 300 440)
+	(5725 - 5875 @ 80), (25 mW)
+	# Client max is 250 mW, capped at 200 mW by 10 mW/MHz PSD at 20 MHz;
+	# RI117 also mandates TPC, so 3 dB less without TPC
+	(5925 - 7125 @ 320), (100 mW), NO-OUTDOOR
+	# 60 GHz band channels 1-6 (ETSI EN 302 567)
+	(57000 - 71000 @ 2160), (10000 mW), NO-OUTDOOR
 
 # SE as part of EU/CEPT accepted decisions 2005/513/EC (5GHz RLAN, EN 301 893)
 # and 2006/771/EC (amended by 2008/432/EC, Short-Range Devices, EN 300 440)
-- 
2.53.0

