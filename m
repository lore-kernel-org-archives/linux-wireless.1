Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117439;
	b=mX2uHk24KHsd2w+0Tb+mIT8iqi+Z3Q5HSjmYkMLyZcKdOYmdstm1uzc5iPi3TypZ40Re
	 kqXo4qHbdRvz3tX3gPjuvTHzBpIqzLTtcQ9zo3zaMuFn87NZLPHNeY/u6fGlAn2fE/OTb
	 ds55N8WwBcs4le8B4RTwczp4jWxVKjcDzUunUaMjeEaDsXjZA+RZkMcTEv9RiSlwRiKiJ
	 vBqC1pCJCCbLMwf6pcxkRdiDfZO2KaaQxrsx8YGtLvFByeHaiXfP0/TP5uSNFqmpA4v5H
	 3lHZowMEt6dTpVAmwM27FY8T87cuk5VtBpGfv14JuGURylvlegVTXU8b82pG0NcBY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117439;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6vB7qS22IhmYREBRtQUrMDz+9Hn6+9ssMbZiaRIt4As=;
	b=GHWHivTteVUV77DwnDIYzPrYQ7QTckBACkQuIjLBSdleScMKEa1ch6KeSpr9hz/jFEnn
	 9nJ768mecMBp3ci37VxLOCMlZCwC1ZCmJqzCjm8D6d6Ils4XGAOKqDjpJARXtc15Sf33g
	 EtHQul3KQ//Sjsbt8wst3kLLo2Yck1UTKtNo02UX1lIOrDJ16ZSKjIlajZQSV+ETrIB2l
	 QRFitQbjiaIYrV25VhgwakrEKheBdxGDrw1xNvT34L9EXLWc96c7qwCZIFRI0e/84PfM+
	 x/vAQv3hDoB19KDJ6BAlnw3kVCKiJTCt9oVzEX7IMek+e7qTqSCahQ7oqoJoSdyE6VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TtWAQGGP;
	arc=none smtp.remote-ip=203.205.221.149
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com [203.205.221.149])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDDF606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 13:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TtWAQGGP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798117428; bh=6vB7qS22IhmYREBRtQUrMDz+9Hn6+9ssMbZiaRIt4As=;
	h=From:To:Cc:Subject:Date;
	b=TtWAQGGPwizOlUHhCmUBV5iq+8UGj5dXav4RADEnbBc4194dzQnQEpAScNnjia6LU
	 2S15Q8f3vu8Q82M3ZDY/BRUvj7LxJx0sR4eqeYusUrLpnCoJ3hlpqGR3KT0nXFVsmI
	 //uwrzY4OGjAw6FxtJVd0+/y5EI4pNK064jyatLM=
Received: from martis.localdomain ([101.7.148.253])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id DA07835; Thu, 24 Dec 2026 21:03:26 +0800
X-QQ-mid: xmsmtpt1798117406tlsxx8khy
Message-ID: <tencent_FC6D014AD7E21F922716693D743059FE2809@qq.com>
X-QQ-XMAILINFO: N1S+bQX1UMGdTjvd26zKwDfrOn8rYvCVVHmbL/jgxVOhnvKl+keY6ER84En1RA
	 mrVRcsBQpoD04JK2GOK3nWoVDuPIn+z0bSwbsQl49yMj6rzibYeFuV/sn3NnjXEqTy5gIJ8UnMaH
	 Rbc6KLbqKEoCzsFGYP+pp+pqwjYK7NlCUDRQ6wlxE/V8i0a5adEW4o940wmP9CQDBvZubsfo/ZoK
	 dfdppydOV9o/08jRJCANBnQErKgd+2Hdn0D3dKoo/hz+YUU1Mll2HWIMpEJFXd5AuYff8jevLH7t
	 m3OVtxQa1bGvNk73N/u/MeU2vrsMx6/tVI0ghe73ItE/+Lw7SKNyHWgy1TQxIjNPSiNaDc2fmztZ
	 CFzZyToXU0OXkb0ROHvh+4I9jwxGNALjJPwa5HEu+XsOOmBu71E/Y1D44vvklsJbwEp0FtdzZJFs
	 +cdbV4fgXDSZXB4o64LgE1Dpdbneofx6Hq4CLFnQ+ySSN81rXq16diqZTlygM99mvnbfiRo3is6p
	 KM8W7P+GrlTgs2q6RlJ+++XS3zR1yFRSImRDyZwXMLn7IyxleBQYLHkRCX3T6HjL+isDvZOG/wh4
	 t6VeFbhNHicE1q6yQCPLdcl3MmTzLK828R0JT8Ob45dIT3/n34IwHLASA3+ZDYyuiM9v3oG282kM
	 Fw/IeHtkwLFTvTTsQmGaMf+11fZgMer9bbag3UW+rjOMiF+w85k02eHX+EHr5Aw21HUo4LS7Lw++
	 x6nBVxXPhXJoXqaqaEFUnEFqdWVAkarcX2tU0vGvxeAexOn/l2UaEnVXa4k1DjSBBQvOtE+3JE1+
	 Z8UkCSyZeLPkRfQSSA0A5Gw4LTweMEYxZIyTy041Pe6S2XazZo+Li7cIAqe3E5bB66yGlBHa7Iut
	 HoqnLxivoPfbuJjGiktKJcHnAbxuJQu3XrczRS4QEfyi+21E8AVopi3kNAzESxzfBoI8vBmUGxBz
	 et2FU3c/AlnMu3yfYPDl4Pt/CcUX4DDrdI+P9H8ukFCEoY7yU+/b0/dsnt34d05rwrsqL5TJU=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: G1en-114 <1328216639@qq.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtw89: don't return an error after reporting scan completion
Date: Thu, 24 Dec 2026 08:03:23 -0500
X-OQ-MSGID: <20261224130323.19614-1-1328216639@qq.com>
X-Mailer: git-send-email 2.56.1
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

When rtw89_hw_scan_offload() fails to start a scan, rtw89_ops_hw_scan()
calls rtw89_hw_scan_abort(), which reports ieee80211_scan_completed(),
and then also returns the error. mac80211 drops local->scan_req on any
non-zero return value, so the queued completion later finds no scan
request and triggers:

  rtw89_8852ce 0000:04:00.0: rtw89_hw_scan_offload failed ret 1
  rtw89_8852ce 0000:04:00.0: HW scan failed with status: 1
  WARNING: net/mac80211/scan.c:468 at __ieee80211_scan_completed+0x2f8/0x360 [mac80211]
  Workqueue: events_unbound cfg80211_wiphy_work [cfg80211]
  Call Trace:
   ieee80211_scan_work+0x152/0x680 [mac80211]
   cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]

This happens when a scan is requested while SER is in progress. In that
case rtw89_h2c_tx_and_wait() returns 1, which mac80211 also interprets
as a request to fall back to software scan.

The scan has already been reported as aborted at this point, so return 0.

Tested on RTL8852CE by requesting scans in a loop while the firmware kept
restarting. In both runs 15 scans failed to start: the unpatched driver
triggered the warning 11 times, the patched one never did.

The issue was located and the fix prepared with the help of an AI tool.
I reviewed the change and ran the tests above.

Fixes: 895907779752 ("rtw89: 8852a: add ieee80211_ops::hw_scan")
Signed-off-by: G1en-114 <1328216639@qq.com>
---
 drivers/net/wireless/realtek/rtw89/mac80211.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
index aea0627..98cb1cb 100644
--- a/drivers/net/wireless/realtek/rtw89/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
@@ -1354,11 +1354,14 @@ static int rtw89_ops_hw_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 
 	ret = rtw89_hw_scan_offload(rtwdev, rtwvif_link, true);
 	if (ret) {
-		rtw89_hw_scan_abort(rtwdev, rtwvif_link);
 		rtw89_err(rtwdev, "HW scan failed with status: %d\n", ret);
+		/* This reports ieee80211_scan_completed(), so don't return
+		 * an error for the same scan request.
+		 */
+		rtw89_hw_scan_abort(rtwdev, rtwvif_link);
 	}
 
-	return ret;
+	return 0;
 }
 
 static void rtw89_ops_cancel_hw_scan(struct ieee80211_hw *hw,
-- 
2.56.1

