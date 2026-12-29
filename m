Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518745;
	b=xHO4ecHmh2RFz0pMqnfu4TtxIA7tAvmk466ULs+KmR1OXpDOLlIw0jQJUHk0dR/jD1SN
	 vJ7YJrpP4+CvfONXr8Cro95sjYAU/PEDYaXuAavpzBsA7N01EQ6QCKK3PJNI3/luNIuFl
	 PG3nvli7G2xF22udqBplGkE/SfXjYoXvwCvOf9oiU93DQ2KrMnjKNsgD/nifQnw/kpg8x
	 rzZW/2gLMdSRGwRWgoUb+vGL4obgnVVKXKOCVIHzUCT4kGLxjDRn3za3aFZEEEKIyEjMY
	 g7DFHLA/xZqkgGY3IxyCqvO31RPWxNkqYKD2Ye0D6kDun/OEoK8ooDzpl71M0AriWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ZVkQEfhQCMq1kmvVpUYgRrgssm61vJ6uKXQp+msWg4=;
	b=RwJfvMg+F3wHHfnHFqede8hrO44aB0xde9Uq5GwIXenBiE5XNwapaa5mwiey27VKcnf7
	 dogwh6qP/Ka7HW4Iz4zf9rot7l/ExGaucWW4mxzYuu+85Lsyl+ADHOPWHI7MaltFP5Kpr
	 P6uWTCaiEMfCoKRogC4JXq6lTxnVGMmGFV5pPRPc52pB7Aza8vfhsnxoM9boqR9z+2cW9
	 z4L7bji0ynnpwVaGMM+wpKxFSTWVNW+xfNB1frYGlR+Q0oolXlbgeuS58uICj13Yt7lel
	 jCfycHzwXED/+YelpraQY0OKcUyzT9W6c2ps929C1ZYx5TXpNroDvLXWWNNFEuz+Y/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7g0HA7g;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF236606A330
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF236606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7g0HA7g
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9b6a8629eso922234a91.2
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 20:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798518744; x=1799123544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ZVkQEfhQCMq1kmvVpUYgRrgssm61vJ6uKXQp+msWg4=;
        b=v7g0HA7ga6L/PsBaUzof1zNu6St0ZjOpzE/cw/OjKfVlvmnzNFjz2EFTWsgX5SHEW/
         CBTIflYvH306jGPsGYpBDGZ2v+S//vpKetsybIlwNAGnhDpQ6PMRJr38ltY4f9JW7vHd
         lqdqfVdM8DAnmEX3SU1d18bWCIKui0v/erx1cuDFGdc0R99MaDUnq39O3mcpPdLLsTFH
         kV0Mcx+vhDWVbvbOww0dsD1roE5Y35QS+0zi5WrhZHYHuXglfJ5/vLn/pJfdBOIqwYbJ
         XnzZE1wHTqBIJCcWxnnhURXRF6y97QVIFdvNE31+x/iLGgyiPN7JTr62gJt2mVHCFN9T
         SpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518744; x=1799123544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZVkQEfhQCMq1kmvVpUYgRrgssm61vJ6uKXQp+msWg4=;
        b=Gw+ELubOSqK/nX0tTKakeTpU/J9RLjlmyi5xXVVHZyLcvHLgbf71WkGPxZrNtCd/8R
         WwRF8cOc9r58eLc8yV4sGpSNSkML2gGWU/u9pq2fLkIJkDXZrdj1840DUrP2tYhgKDIW
         bbDBknoAsBHb1sCfYCht/4UYoX1rYMCdaPiktujzrUJzXlafTPUAvmtOEmrhDFwgh1IX
         yEKfiCqh9ktnYPsBPteV0kw8fU2F0T+gvd3OD6psMo1KID7eU35Bxw7qUsPUk8BMXcNd
         mhslq12Qbll4mryA7prOH26bdzLKgFqD1p3I8jbrJsdtJfCDXcWlJPJpQG3bCd+u/R9E
         zXNQ==
X-Forwarded-Encrypted: i=1; AL+hErH7oX60gUxK5l0v+zlRceR+gVDwnJdquf4gLe/9wZn77UNZXqdO8x4Mt/BSvhMkDm4cXd3uWiR9xnWsJTV+CQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uERHhwAr4nyqoA04yGxsC4T/MBtr50IpDE3ZtrXlbSnpAaCl+qa
	ME4FT0HGGVcX7PHRX3pBDv/SFSY+uCNQJojmohLDYVJY+A8oDnclu8M+
X-Gm-Gg: AZFdTZcKMNmfRfhHvXSseqaG8W3KZNkKj5XMCtmuIyJZy2iDY3FQlc9FFBH9uYeMq5h
	X++idWbnJSkydMpWgN8773YA1z1dCd2A2NQJJLVfymAjTsFzR0OE21yTy0tRd5PS3YJARCVTRnD
	WGlkajHmlfj/58HXoz11ZnMDZ0mAeSIkNjs5/4rcJXHVcLCAsyElGAjSd3sLLMjxW+OdT+ypdGV
	Pp9d1M+ATIXwnE099vIjzTwUbCtEEtIX6q96bTfcNl3d0qupi5SgrMR/XiVJXOthrtIR1pxbAJo
	Nw3E4QZDo53bLJJ4WQjFzMqEd3Egr/YagYt3gh/w8saV8oPIOzC40J97Wq8pVH5YKJFQ7Ip5wMh
	CUHih3/wWBqO8R0hqH0c05SR4VL3PnEg1c81o5plDLqS7hDus+eqLMlA5rf/elm+WTwuEmckS6k
	gTVpchCFfnmWCcl9vzmIrnUPbTAraDgYc938LvS2NG71s5gcMXcu/jL9YyNarnJSuKRbJqP7G6X
	tvSfcFkwolHhdzWPXwzkGjGUarsorhjpreAsWhuOkKa0+ukP3EZKc6y/6qTDW4l2vjwNRBeN1Sj
	LuDfrIqZjpMRWsWJkCQnmu8f+qMZRJjp7LDXVnpDX/yvRcCDd4lzDZkduNJlng==
X-Received: by 2002:a17:90b:4487:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3bbbb7dc856mr28755406a91.4.1798518743883;
        Mon, 28 Dec 2026 20:32:23 -0800 (PST)
Received: from gmail.com ([219.142.237.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm30640128a91.2.2026.12.28.20.32.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 20:32:23 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Yan-Hsuan Chuang <yhchuang@realtek.com>,
	Kalle Valo <kvalo@kernel.org>,
	Chin-Yen Lee <timlee@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] wifi: rtw88: Fix deadlock between WoWLAN suspend and watchdog work
Date: Tue, 29 Dec 2026 12:31:56 +0800
Message-Id: <20261229043156.30866-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

rtw_ops_suspend() holds rtwdev->mutex across rtw_wow_suspend() ->
rtw_wow_leave_ps() -> rtw_wow_leave_linked_ps(), which calls
cancel_delayed_work_sync(&rtwdev->watch_dog_work). Because
rtw_watch_dog_work() acquires rtwdev->mutex, an AB-BA deadlock occurs if
the watchdog timer fires concurrently with suspend:

  rtw_ops_suspend()                    rtw_watch_dog_work()
  -----------------                    --------------------
  mutex_lock(&rtwdev->mutex)
  rtw_wow_leave_linked_ps()
    cancel_delayed_work_sync(wd)       mutex_lock(&rtwdev->mutex)

Cancel rtwdev->watch_dog_work before acquiring rtwdev->mutex in
rtw_ops_suspend() and remove the cancellation from
rtw_wow_leave_linked_ps(). Outside of self-rearming (which
cancel_delayed_work_sync() stops), watch_dog_work is only queued from
rtw_core_start() and rtw_wow_resume_trx(), both serialized with suspend by
mac80211. If WoWLAN suspend fails, mac80211 falls back to drv_stop() and
later restarts the device on resume.

Fixes: 44bc17f7f5b3 ("rtw88: support wowlan feature for 8822c")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 2 ++
 drivers/net/wireless/realtek/rtw88/wow.c      | 3 ---
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..83198aad908d 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -908,6 +908,8 @@ static int rtw_ops_suspend(struct ieee80211_hw *hw,
 	struct rtw_dev *rtwdev = hw->priv;
 	int ret;
 
+	cancel_delayed_work_sync(&rtwdev->watch_dog_work);
+
 	mutex_lock(&rtwdev->mutex);
 	rtw_fw_csa_stop(rtwdev, rtwdev->csa.vif);
 	ret = rtw_wow_suspend(rtwdev, wowlan);
diff --git a/drivers/net/wireless/realtek/rtw88/wow.c b/drivers/net/wireless/realtek/rtw88/wow.c
index 9de9144e7e04..1d43a8f404c6 100644
--- a/drivers/net/wireless/realtek/rtw88/wow.c
+++ b/drivers/net/wireless/realtek/rtw88/wow.c
@@ -575,9 +575,6 @@ static void rtw_wow_check_pno(struct rtw_dev *rtwdev,
 
 static int rtw_wow_leave_linked_ps(struct rtw_dev *rtwdev)
 {
-	if (!test_bit(RTW_FLAG_WOWLAN, rtwdev->flags))
-		cancel_delayed_work_sync(&rtwdev->watch_dog_work);
-
 	rtw_leave_lps(rtwdev);
 
 	return 0;
-- 
2.34.1

