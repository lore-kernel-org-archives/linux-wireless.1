Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.112.30.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234571;
	b=y5cqPf5/W64iGk38Y42kKiyJuUbm8PDFZkrP5cx/Db8dFMCSdya52z9uMCG2E6sdCacR
	 qBu5zzSOsgwTXEjUl1ZCof2kBCbC3vFEPK9GHL0zGKJlxlmsEEftIQoRgRMBGVLptKVnX
	 Ce3PBgA8NqurfPUJc3q/5kRewbCP9FYkk6AtXGuIMm2dT1Pl+q3p4OZeSFMI4SmNjC33t
	 mNw4M9jTTwJADSMkqdd9XRktYKx1sRwqTEOX2bKyDw3ChLHoAVsHDqd6/96iDCmp1NKZg
	 jUznO80+928t1w4Vv6fMiyFmdTYs43dwuR1Qn8dD0HAG2oXd3gwTZ2KwdoFA4Ptn1+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234571;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ONOtTa0fMCSFykSQUUlDwQvQ/fnnvxSP/QgDTo7kS1I=;
	b=AYOJpIxy4c3NhRZ19txDULqKhMlbP6UQrzVa5PqjUdQGQFKfP5rsEOca5mqJ7sX+tf8H
	 716JOnA0LwGKmU8KNjjs8tCduwUkgLhzAdFrWzENHvVZEJg3Jdzc1qa81z5HyO0qBagP+
	 O/NXvnA3NEZ31Z5YOT4EfcMq/70WJSP9DYEq/1zn2I2xUT4C0v06DXGOzsCSGcSYtoZX4
	 9i0dZ+SvAMwuvFVGegJssYdn9566g8QnSmiDCIpJB4yTlJK/eI2aRz1fn+fgAE9T8OL+N
	 fUhJDwQXOdCyb5cp2j/zht4oh2X38LyDZvcO7vKOmhzDh2yjSQXh2m44y+dH9KE7yVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=wens.tw;
	arc=none smtp.remote-ip=140.112.30.76
Received: from wens.tw (mirror2.csie.ntu.edu.tw [140.112.30.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8688C606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 07:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8688C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wens.tw
Received: by wens.tw (Postfix, from userid 1000)
	id 4F7385FC27; Mon, 14 Dec 2026 15:49:22 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Ankit Dange <ankitdange37@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
Date: Mon, 14 Dec 2026 15:49:14 +0800
Message-ID: <20261214074916.1544409-1-wens@kernel.org>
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

TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) designate
ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
conformance standard.

Set ETSI as the DFS region for India.

Also update the links to the reference material.

Reported-by: Ankit Dange <ankitdange37@gmail.com>
Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a86422d20d71.ankitdange37@gmail.com/
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 db.txt | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/db.txt b/db.txt
index 1116f4b..bdadf46 100644
--- a/db.txt
+++ b/db.txt
@@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
 	(5945 - 6425 @ 320), (23), NO-OUTDOOR
 
 # Source:
-# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band-gsr-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
-# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-1048e-dated-22102018
-country IN:
+# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
+# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44bcd5f2d238.pdf
+# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):
+# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934d17d0015ab5.pdf
+# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26, Dec 2024)
+# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec2024.pdf
+country IN: DFS-ETSI
 	(2402 - 2482 @ 40), (30)
 	(5150 - 5250 @ 80), (30)
 	(5250 - 5350 @ 80), (24), DFS
-- 
2.53.0

