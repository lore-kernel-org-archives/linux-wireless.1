Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.112.30.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528395;
	b=h113hg+z660990adQiDASkc/KqwyrOtD80Jt4UbxjZ+yOy8EUAWmqmR2VPA9HnLUcCQT
	 SgJb6ZiubHnSiX5vJn5EuzOPmiDJ5VNWTLZ8lDXcb25wNB5aYYGzXD2FhfS37B2IGqdZ2
	 0rGg3dIODdlsfNF2IsVWvGbal7ouH5xuPEoaNHs1yCc+lG2pf2sjFnhYG5hHrIog2FLGC
	 anK5mXuaZ86cf2XEKoC6Lval1FZewDx398S5e7iyeSA7uL9UIwORRGFpIyYL5Vx4MZG+T
	 YynPcRJ5rmfZ3lZCyUefPFUiTjBSewLmmmwUhR6AbB/1mqgDELE7UbOYKXA7hbKbq5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528395;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7HX+JrfUeYWiWa9Rx7RpCrxh/Nd2p/1oNsBfS0MHUHw=;
	b=vjniglpvVNwGPj+Sp1AmNcTm8dUj/5lrsRNfHMwCvgcyVPc2Aq22BOAvTpDWFlY+CDFn
	 IVbU/70Y9Vd9TWj6titTN3PhUKhV6oQ1QFernb1sBxgHb3tAqcuB4YgeEg9PdXBJCcQom
	 90HDY7BUC43DZDy5ssCXxp2ttdRUGuBryuKMlPjyuwyhWTKR6kE+grUIvG4LDku4bLd6r
	 09mQHZHUDxRtg+kCvyranjAyJ3G2fwk73pJCEVBrCNPSeaf75pkLplhICdjwmYZvVDdFo
	 dGlOBcSTiyuPWlz+uczfRW+zXXIypwnUK5x+b04XjcVRhQyXtGccPxjIbB2Hfg2pr1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=wens.tw;
	arc=none smtp.remote-ip=140.112.30.76
Received: from wens.tw (mirror2.csie.ntu.edu.tw [140.112.30.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2CA606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 07:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wens.tw
Received: by wens.tw (Postfix, from userid 1000)
	id 496CA5FDFB; Tue, 29 Dec 2026 15:13:05 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Mohammad Alhomoud <moalhomo@gmail.com>
Subject: [PATCH] wireless-regdb: Update regulatory info for Saudi Arabia (SA)
Date: Tue, 29 Dec 2026 15:13:02 +0800
Message-ID: <20261229071303.3791184-1-wens@kernel.org>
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
Note that the 6 GHz TPC reduction is a conservative choice. The
regulatory text is unclear on whether the reduction was adopted or
not.

 db.txt | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/db.txt b/db.txt
index 4ddf8a6..c7ae25c 100644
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
+	(5470 - 5725 @ 160), (20), DFS, wmmrule=ETSI
+	# short range devices (ETSI EN 300 440)
+	(5725 - 5875 @ 80), (25 mW)
+	# Client max is 250 mW, capped at 200 mW by 10 mW/MHz PSD at 20 MHz;
+	# RI117 also mandates TPC, so 3 dB less without TPC
+	(5925 - 7125 @ 320), (100 mW), NO-OUTDOOR
+	# 60 GHz band channels 1-6 (ETSI EN 302 567)
+	(57000 - 71000 @ 2160), (1000 mW)
 
 # SE as part of EU/CEPT accepted decisions 2005/513/EC (5GHz RLAN, EN 301 893)
 # and 2006/771/EC (amended by 2008/432/EC, Short-Range Devices, EN 300 440)
-- 
2.53.0

