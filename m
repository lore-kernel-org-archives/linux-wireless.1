Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369379;
	b=KUGw+/hcMd2y2yuDpFzqd79oKmKqgErmojzlOVPeti4UT2qaTG240dzlDwZFGVipJwgt
	 I3DB0QceiLwiSyB2IpVU+ciDH8ZdtONjc7EyP9sAMCHTXBtVNjf48cSAZO8L8rBLAL5AK
	 ikOTEuBwe4tnH7T/70sc66PZ4iCpO8TrwDGQMBWoFSm6RTmUGQ63z5NeGo9zLQ9h/mcR2
	 3goQKvcuTvA/7Ch46dMqRgsjGJNgRvcvbJlpXW/XzaigxpqHX+GUW3pSeMvAYEGPCV5HA
	 ExdYwHw2tsoIJCe9WQNJknbXmn9S2yRqM8XTY/7qsv18SlcAex8kIq1ishCDP4K15jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369379;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=1skj4XRnnfP6pflCQeWQy09sBsUWJE5eHGGH6JOxKKA=;
	b=b8KEB83hfNmarpRdfpdBG+sDbGP22vjcDLf709G6DgwIl3FTDhTDskjXAHLj0S5lGzvO
	 gONabKC8u1ajtQL5A7XWEy/mVp6fmNfDSebH8REVo8AFngHnYqzwDLOoG+lwHfPcivQjI
	 aFv/M6wyc+8rlqR0s+icmEfOlhxaqng2pFdl7nkBmtPnBjGazFbE+R8aWER9NoN6Vf1x0
	 4mtg5xPOiQEqXUKhEIEp0KvrmECNCN4b3pvMkqgP1p7fNSVn4+06KGyCa/Sn0eC9onDvK
	 LevFvahEsAABXBc6Vek7PHYavP/ugIro2pX7+p1yYEx+j+SlnTaHtsuX3NgW8bfdOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SabrANLk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCD8606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 07:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SabrANLk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B47TbyP62626947, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796369377; bh=1skj4XRnnfP6pflCQeWQy09sBsUWJE5eHGGH6JOxKKA=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=SabrANLks+g6lk7vd9XAEZ018VN6l+Foenl9CNMO3WeYQ3QeBqmlTOTa/CazyOWwf
	 Oz/9xK0+0tMIwa1k+qZIRg0WN+LjPWqk/m0ykt6xow40t4Fwk4aUjAycNr4XjjwK+e
	 CjZ189/GktHBHRYb+pBJPQr50Kp/WxZ/8XZJeraVx/txi4T9GRyoRkxbAd2R6pBtKZ
	 c1mp8mSdfo3j9YLObT+lP7K4fn8ndsQuk0xrazqkaOMFG5lj7tOCo33ypkOuHjELMJ
	 /nkrSmhyouUHp9pURTq7yD5rUQ7XglWWMvd9kQRpbq5EbVcd6fJnAPvVWT2+zqCrwB
	 ZirJFFah/Jgtg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B47TbyP62626947
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Fri, 4 Dec 2026 15:29:37 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:29:36 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 15:29:36 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 15:29:36 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <gary.chang@realtek.com>, <timlee@realtek.com>
Subject: [PATCH rtw-next 2/2] wifi: rtw89: protect TXQ scheduling with RCU
Date: Fri, 4 Dec 2026 15:28:58 +0800
Message-ID: <20261204072858.56688-3-pkshih@realtek.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204072858.56688-1-pkshih@realtek.com>
References: <20261204072858.56688-1-pkshih@realtek.com>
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

From: Chin-Yen Lee <timlee@realtek.com>

The TXQ and its associated station may be freed while the TX worker is
still accessing them. Move the RCU read-side lock from
rtw89_core_txq_push() to rtw89_core_txq_work() to cover the entire TXQ
scheduling operation, including TXQ acquisition, processing and returning
the TXQ to mac80211.

Signed-off-by: Chin-Yen Lee <timlee@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index b4d72403e0b0..0f30aaa6502d 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -4816,12 +4816,11 @@ static void rtw89_core_txq_push(struct rtw89_dev *rtwdev,
 	unsigned long i;
 	int ret;
 
-	rcu_read_lock();
 	for (i = 0; i < frame_cnt; i++) {
 		skb = ieee80211_tx_dequeue_ni(rtwdev->hw, txq);
 		if (!skb) {
 			rtw89_debug(rtwdev, RTW89_DBG_TXRX, "dequeue a NULL skb\n");
-			goto out;
+			break;
 		}
 		rtw89_core_txq_check_agg(rtwdev, rtwtxq, skb);
 		ret = rtw89_core_tx_write(rtwdev, vif, sta, skb, NULL);
@@ -4831,8 +4830,6 @@ static void rtw89_core_txq_push(struct rtw89_dev *rtwdev,
 			break;
 		}
 	}
-out:
-	rcu_read_unlock();
 }
 
 static u32 rtw89_check_and_reclaim_tx_resource(struct rtw89_dev *rtwdev, u8 tid)
@@ -4944,8 +4941,10 @@ static void rtw89_core_txq_work(struct work_struct *w)
 	bool reinvoke = false;
 	u8 ac;
 
+	rcu_read_lock();
 	for (ac = 0; ac < IEEE80211_NUM_ACS; ac++)
 		rtw89_core_txq_schedule(rtwdev, ac, &reinvoke);
+	rcu_read_unlock();
 
 	if (reinvoke) {
 		/* reinvoke to process the last frame */
-- 
2.53.0

