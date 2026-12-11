Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977194;
	b=4JDKNetgk0do6DLcStoY/1g571p5XLO3+l3Cu/6wHvu3PJ8q/CXMfeoPQHWoGCTOuyPC
	 hCfr6X9snd2o/Qk2vRZEMDI7GIOxF3Zfoz9HigHZ9HPM4zHmEFofrkCNOyFysXygCGc8j
	 XflD3wvvivgGG4DTHvRhmw0BVCgcEkPvkhuQ9g1rAvVtLwfN8h9mgF4b23LfSvjV0qrmX
	 kAU8j4ICNdDxSw8nb3SHa6YkZa+CfkABh7Pab8ytKPoSB5uD4IPaIUBNN32Z5KwD5O4Oa
	 i+k9dX1wO3dmmgtQPvzkjebmEqz8NWHjzwOJLdyzI6sDcDzOHjhM0N4mt7HsP7Z7BrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977194;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=EBXLwgVrT6O8qwVhMNrN8hPkc0XOaykt8+mrIWeYQSA=;
	b=O4m7kvKMj02JQYRTzttITmymIc8APANqSf+FgHgOw0ypPdgnDUGH9CoanChSj//FspIh
	 V1R7PnFU/7cfIXOenFC4vDdm3V4VFdoy64Kz1aE7h6HvuXbHivPjVjdWrsgUN0MeEqOVa
	 jI1vbSUhoceb1cEqFnq+AIagDqBbs2sDT4QJ2nufXiBget4dWSt3agLPEmZMK3om6B62K
	 BtQ9hkNVqYCCdRdDPTnunYxYF9t3Adaw0iwNNgdaJwnhulP3Pf58cIvnOsrby3cQyK3U1
	 ezNhGoZA/HDLPRo1D4DZ1sYXlLhTkdBYiE6AhNX0UOl80aIpoaDIR7y78JQ0cdsmBpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oWHlsl9D;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AB9606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 08:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75AB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=oWHlsl9D
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BB8JfNF2174606, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796977181; bh=EBXLwgVrT6O8qwVhMNrN8hPkc0XOaykt8+mrIWeYQSA=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=oWHlsl9DFVwCR5yvDZwecr2dm71FqEyV6aift0LjIIXhag7bEv49Fuo+8/Q2yNR2y
	 ymSIcGQplI+b4xJKltLzCRwV6Wmfs+pI//OE7FnwltGgiMa9gJsRJPE1Yc0/S67rax
	 HhvVDY7J0xqd7XGNUVW/2DWWCjVQYTM4aIUVUe2FET0hdB1dkT4HSK9A3sPaOe/1Yu
	 h3jxkQ/av2b4UEnnO8qDG6do2PysR/WW6aWt+I1dC/NgjY6gZde6sGTqzQrBAKvftv
	 FCcloMFLCQEhJr/VJpHz0T8h1eRjdMPBVkIeeBAtuApe0Vz9zcc8N9ilHdnicKrviO
	 eKybMRc3JZ9ZQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BB8JfNF2174606
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 16:19:41 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 11 Dec 2026 16:19:38 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS03.realtek.com.tw
 (10.21.1.53) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Fri, 11 Dec 2026 16:19:38 +0800
From: Kuan-Chung Chen <damon.chen@realtek.com>
To: <johannes@sipsolutions.net>
CC: <linux-wireless@vger.kernel.org>, <damon.chen@realtek.com>
Subject: [PATCH wireless-next] wifi: mac80211: initialize last_seq_ctrl for non-QoS entry
Date: Fri, 11 Dec 2026 16:19:05 +0800
Message-ID: <20261211081905.45576-1-damon.chen@realtek.com>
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
Content-Type: text/plain

last_seq_ctrl has IEEE80211_NUM_TIDS + 1 entries, the last one is used
for non-QoS frame, but __sta_info_alloc() only initializes the first
IEEE80211_NUM_TIDS entries. As a result, a new station's first non-QoS
frame with seq_ctrl 0 and retry bit set is wrongly dropped as a
duplicate.

Initialize all entries of last_seq_ctrl in __sta_info_alloc().

Fixes: 9e26297a5645 ("mac80211: simplify RX PN/IV handling")
Signed-off-by: Kuan-Chung Chen <damon.chen@realtek.com>
---
 net/mac80211/sta_info.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index 5c95ffee257d..bc885899536f 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -738,7 +738,7 @@ __sta_info_alloc(struct ieee80211_sub_if_data *sdata,
 		sta->airtime[i].aql_limit_high = local->aql_txq_limit_high[i];
 	}
 
-	for (i = 0; i < IEEE80211_NUM_TIDS; i++)
+	for (i = 0; i < IEEE80211_NUM_TIDS + 1; i++)
 		sta->last_seq_ctrl[i] = cpu_to_le16(USHRT_MAX);
 
 	for (i = 0; i < NUM_NL80211_BANDS; i++) {
-- 
2.34.1

