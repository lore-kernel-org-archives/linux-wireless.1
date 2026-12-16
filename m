Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405203;
	b=An/kutfxrES857cL0Q3mb/uT5vymbOT3uSCix1DOldWp+4GbCn3ZGLJz1/bnadEyvctp
	 daJCf/WZu6W2/YwX6CaRVoC5ZSeMPrviTJMBzryP7xlzJ641dHiJuFjOWiQRBFIgsMCPk
	 LjA5vmxZ6mfxYa9grA0RiMaqc1nK0IPxkA0xGLbNmpAvDsyOFGKlJkSjW3GPERVWyxaBR
	 6h1luSscjUkSCFTg4KR9SevwUk5BI2PJ26GlwxYcW83eoiEz/F5xv2+iR7JQMVa5h5kx5
	 dEDq0f877Z/yypoEZxh1wiehVUpe3TCpR1X4mPgourQFio3MJLDIl3DMT6JQ87EGJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405203;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=8iEjmnrJXMP44FqoZv4N0w5n3KXaVZc5xxzzrb2rXjc=;
	b=ikXt9ApXzb0FLDmSK62Iz++7yWvWNA9aKH+LPSSRYqk1cZdGKR5AbK0wTKGDHyZUzC7J
	 OanfJT7+55ANRvpy2knF16FFE0C9C61inkTL2Pa+BfEWbWjcyjKyLmTd2an1CrpZ4qMBk
	 p5SJIN5yfwZQB0Rs4N53atZvUizK5uuPPF3MZDRAT27+t8UXGLy7YtS7XQhoEj4zwJQvK
	 F3gO7djNndHYaiGe44xe/dD7ny5dufVhBPQXc9Y2yQj2iAhiEIWNXYRV4Armbg0YMm/bp
	 X33KFXMYxpSu7l+f1H3g3vbtRBpgygZNFR5y/Hbi+29668Df+RfoZpbYMpuekpD1U1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="sjdJlz/N";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47484606A33B
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 07:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47484606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sjdJlz/N
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG7DJT50564367, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797405199; bh=8iEjmnrJXMP44FqoZv4N0w5n3KXaVZc5xxzzrb2rXjc=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=sjdJlz/NgK+SNA/V+7h1e13Yagakf9gHnllsG+168h8xnsuBBRq/lrOU2Jab6047M
	 lB0AZHRHLeekGXMGKfScLTpQM8ghuyCUIJH86Qps+LNqrDwN39m+E6/golol058O5k
	 sTMiOgOYW2j3M+h6q3nkNbEl2+AjnveqGpDl/tXcN0h5uE1bA6I2o3t3u4ygsFqy75
	 MWVAdfLMcDbd3LAzmeJz3x83p6c5fQDR6jLRfjPyDvXZrtxRvI1vbEJra06TM5dkRa
	 RhqkMtlf+57z414vpUOSvSOFkuXrlHZ56mvpxnCYedGs+ehaLq1d+UP/ImxZkkFe0r
	 A3QxRjpwA+KzQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG7DJT50564367
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 15:13:19 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:13:19 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:13:19 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Wed, 16 Dec 2026 15:13:19 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: <linux-wireless@vger.kernel.org>
CC: <kevin_yang@realtek.com>
Subject: [PATCH rtw-next] wifi: rtw89: ser: clean up pending forbid BA if any when core start
Date: Wed, 16 Dec 2026 15:12:15 +0800
Message-ID: <20261216071215.52188-1-pkshih@realtek.com>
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

From: Zong-Zhe Yang <kevin_yang@realtek.com>

During ieee80211_restart_hw(), __rtw89_ops_sta_add() will invoke again
rtw89_core_txq_init(), which will directly re-initialize rtwtxq->list.
If some are still in forbid_ba_list, they will be self-linked but still
reachable from forbid_ba_list. Then, if the sta stays this state until
it's disconnecting, rtw89_core_free_sta_pending_forbid_ba() will get an
infinite loop and cause a soft lockup.

Although rtw89_core_stop() is done before ieee80211_restart_hw(), and
it even does cancel_delayed_work_sync(&rtwdev->forbid_ba_work). However,
it only guarantees forbid_ba_list is cleaned up when the work is already
executing. It doesn't when the work is just pending.

Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
---
 drivers/net/wireless/realtek/rtw89/core.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index a2e67167d233..d6df5d50c853 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -4960,10 +4960,8 @@ static void rtw89_core_txq_reinvoke_work(struct work_struct *w)
 	queue_work(rtwdev->txq_wq, &rtwdev->txq_work);
 }
 
-static void rtw89_forbid_ba_work(struct work_struct *w)
+static void rtw89_cleanup_forbid_ba(struct rtw89_dev *rtwdev)
 {
-	struct rtw89_dev *rtwdev = container_of(w, struct rtw89_dev,
-						forbid_ba_work.work);
 	struct rtw89_txq *rtwtxq, *tmp;
 
 	spin_lock_bh(&rtwdev->ba_lock);
@@ -4974,6 +4972,14 @@ static void rtw89_forbid_ba_work(struct work_struct *w)
 	spin_unlock_bh(&rtwdev->ba_lock);
 }
 
+static void rtw89_forbid_ba_work(struct work_struct *w)
+{
+	struct rtw89_dev *rtwdev = container_of(w, struct rtw89_dev,
+						forbid_ba_work.work);
+
+	rtw89_cleanup_forbid_ba(rtwdev);
+}
+
 static void rtw89_core_sta_pending_tx_iter(void *data,
 					   struct ieee80211_sta *sta)
 {
@@ -6814,6 +6820,8 @@ int rtw89_core_start(struct rtw89_dev *rtwdev)
 	wiphy_delayed_work_queue(rtwdev->hw->wiphy, &rtwdev->track_ps_work,
 				 RTW89_TRACK_PS_WORK_PERIOD);
 
+	rtw89_cleanup_forbid_ba(rtwdev);
+
 	set_bit(RTW89_FLAG_RUNNING, rtwdev->flags);
 
 	rtw89_chip_rfk_init_late(rtwdev);

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

