Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.112.30.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611385;
	b=y4HWTTmygMzEeYA9x5Zt0G3h7qmhYEmVZcGyBX3K5pEU6qOhSQkbAhJTsggKQLpnoJim
	 K8/HvSzkBq0aJ5yzMH8IhSW7jQ6YgXtltmUDJGXuPnivUW54mWXDaK5mu9LFSRxPn9XFt
	 89v9olV/4y85dSr3XlDgEljhx9aunPy4zY4sQRhG+WwyxaRSt4voD1oFRkGlZ8ApdEfds
	 wtKopYznn0Q1LJPmot54pMLWoIK6+e9CLKfFixEZPjrjuJIb5u9b0j1zbfK8hTk+r2mHw
	 Hi70bb4IIB8M5ohjVaigLSUDq+kc65HuEyIERXFgzrcgxpUYcAnZ8xwqmkKY6M1hVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611385;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R3KUCOLhuZar3lc6QSOqczupNl/ba5NKQFVhnDQj3e0=;
	b=uTkPwe1OdhZdEcRj+8Z8Zw8nznzvCJg/KtbjzwtKwlh+RZ2Y5+NYn3dLVlAr1cJGXPR5
	 JFB8GuMRRVfELbikbIRaocdMoCQTGeop+9JRhtpnDwJuJSY7KvbmWUFNC5VCfKod89kw4
	 mouZyErcxyFJzmxPEu1uqiDwyQin3jab9M7Tt49yQdDMAVZVyHXMTw170y4mRmmYwELpf
	 A1X2+K/M0r1Ut8ROg1yPKNt2RjKSzjCvLtA9DaszcePKvHi3vmSySYSCotQajXT7kZuXd
	 cb+fil/yLoSayPRHIH8MpztVhn9wkIfIs21fwpnUkmPrPHo/DFdgEKLitSj/W6hD5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=wens.tw;
	arc=none smtp.remote-ip=140.112.30.76
Received: from wens.tw (mirror2.csie.ntu.edu.tw [140.112.30.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC7D606A690
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 06:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC7D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wens.tw
Received: by wens.tw (Postfix, from userid 1000)
	id CF0CC5FCB3; Wed, 30 Dec 2026 14:16:20 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Aashish Sharma <aashish.sharma007.as@gmail.com>
Subject: [PATCH] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
Date: Wed, 30 Dec 2026 14:16:18 +0800
Message-ID: <20261230061619.22539-1-wens@kernel.org>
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

Add AUTO-BW to 5150-5350 MHz rules so that the two bands can be combined
and used together for a 160 MHz wide channel.

Reported-by: Aashish Sharma <aashish.sharma007.as@gmail.com>
Closes: https://lore.kernel.org/wireless-regdb/CANTG8c2Zr-WD9EiwbpAoksE99TuMngKtkM5jqJDCLqLMCftRUg@mail.gmail.com/
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 db.txt | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/db.txt b/db.txt
index 4ea0d91..69f8fc8 100644
--- a/db.txt
+++ b/db.txt
@@ -1043,8 +1043,8 @@ country IM: DFS-ETSI
 # https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec2024.pdf
 country IN: DFS-ETSI
 	(2402 - 2482 @ 40), (30)
-	(5150 - 5250 @ 80), (30)
-	(5250 - 5350 @ 80), (24), DFS
+	(5150 - 5250 @ 80), (30), AUTO-BW
+	(5250 - 5350 @ 80), (24), DFS, AUTO-BW
 	(5470 - 5725 @ 160), (24), DFS
 	(5725 - 5875 @ 80), (30)
 	(5925 - 6425 @ 320), (24), NO-OUTDOOR
-- 
2.53.0

