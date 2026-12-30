Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641827;
	b=0plQVX76wnY/KKLayPe/5F/rJxTW3+7amTtbgxp0upmKvyv38sSFrq6Laxane1LMbhPv
	 IFf+Ll5dOP3Ip8Hmb9ndW3Ij4oQNcKo91SDxrESjIyJoOqkCgbY1T4s6QFGxxed6eM8Lu
	 xP5KA51IhdBC9DL5hxelmR9MdJwZ8j7Trfmq/c1s191Wy9iCnczSmxyFOSJ0djQmC9xMA
	 vABhNDGRCwb5kgUxltfAcTFIcsofVHHB4UKSHTPGHXZMHrN+sNOq0K6GWR0WCjZ7oGPui
	 P2+wLsxevuq/mCRKC3AZV57RabVJQx5grRTTFzkKix9RQsIkt+SCO7Of6TCabtfCNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ib+zTD0LIsHl32N34wYfHlLpue77HLo9RS8NI0LQu1s=;
	b=BvYkneTiSrdBxhwNtMIFQAVMMiPYq6vPMc4mbyQvF1u9lsT0kVOMl15VpOv9qEolM3Ex
	 fwftHd64M/LA51X+nYsc3Ja+7OzgScAYft91aKWlMGOCGo/RlWnQRfOfaCY0uD94u7YC/
	 0tizQmTlrNMyYYmLMu0DB4nMo6wlJLNs2Q5fC9AAmikh41zLr14WIt80ycpVnHV9XgU4q
	 7A6L/c8bVFuGaHk4Av8XexEHOXX6xKUt0nOa1NTwSkTK3z7YT/Ru0lRLWIBJ0asQiRXUx
	 ya57mZL8q44fVdbJI2IlaKl5qBUxfEGBdRW0RJfPTFCyrZBYlFzGBRutd87TJgyYktA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXIWiVEp;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93160606A69D
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 14:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93160606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXIWiVEp
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4067732f8f.0
        for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 06:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641825; x=1799246625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ib+zTD0LIsHl32N34wYfHlLpue77HLo9RS8NI0LQu1s=;
        b=dXIWiVEpYrnnmgaiyHPZDn4GS3XrhLpRsG/yxX17hVTCxNY69EMX5E5gVUNkJUCLq5
         lUvK18rIgXCw0PIHA8pK/dbvMEKpOl9spMs2i8DIp8fPrhzAufEGLUGGCS6KPupEVBLf
         255QGvqyCTNjjQ8bt5EdTTgVOWq26061xavTTNaFh5DH0Y5n2YlQuOIgGELZUgxFmGpl
         QwQI/gjDNP1CjN48WvYeJVIoahEHryJOzkkwdcLa7Jlg1EC2qtD56eUTYBqXd8cvAMEL
         raMqPSFbzQjodr384jh9DqlO6Tgymswgs4hmQR8f5xWROzp74pj2e0DOXud4wyBDqZi6
         ro7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641825; x=1799246625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ib+zTD0LIsHl32N34wYfHlLpue77HLo9RS8NI0LQu1s=;
        b=ZPO1kDsgLHcHhJlzoTbVmUnMKLwBttUgcFMRoaE5ro1AQPxOnachswMWUdi6c4KZf5
         IekMBMsUZOz8+P3cSAVNEUv06TNhoXyyExeBQC8hNQu8Or3XIlHZ8yPQN9JKwvHBqUHy
         pGVq93SaXdVSwwBmnZToKSjwbyAQG7RLaMlz/GteJYxuaxAZeawrHzPpvsa2zzd5FjNT
         h2g9mBcV0WCGAur0ZadYBMLnK7zigtJ23e5sY65kZB2EnWKf/v5PrBMSJvZb8Fu2wsV5
         H090cLjAAc4s1L1BCH7II+wDvnKDlHU8GK+JO2qFK9GrU7Ioo6t8qDI9TuOm6KsuzrNp
         4E/A==
X-Forwarded-Encrypted: i=1; AL+hErEMoUhXPPbxXYZpwLriAQ+y66+kfZ9mTL/HlqtKBGOkfB8Vvt6vAhrO5+Szc4wtBLfE8UB5CJYFtAxkhpZkYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIkkhzGFFCAQ3xC8q2Fks21Ju/Bt9IYo1ZLzhDs075qsCq4z2E
	VMk+LMAi25ahBZef1KejpnsL07yvXeCvIE6V9rRsMZ3l6B71FRbiF67P
X-Gm-Gg: AZFdTZdlRNI1h1MeOx/MU+GzCcqP6tRpzDIMFxewi6KKVnPAWvwVK2ee5yh/Jffj5uh
	EKddrskBO5+cauSL+xl3FKldZBdWypyrS6EkxEARFgKsr187Bv8eRgLCmVbUChyR1TPxck5FRrf
	rDbOwud2d2x2lQrhXSXchc3V2SZnIHU9hw0ros6rh7n79hxdpQiTxK5Z1NTE4NRdN4p257dTGkJ
	7ULXSa/lo0VpuokT5/hWXv7QYH/quUlodRzuLrKbdQZfHW5Y4IYnzJTgYofKGvCsiBo5tu+NmDb
	r+Gs/LphfG3JnXUUfQB0sD8EaJ4HCqM/ZWNyKHs+sb9XAQ1JWQ8aLgw6YHjDnex9zC3wbUWmLTv
	5ppbb8vx1ihUVnckRWH0ooAcamsxMtk90YwoWc/RsWvAxuhqUS1z9Cz50bYLcOM6ZdCLCVkVU5W
	Wu+dlW+pPEXMXx8yaB2qDApXTNIKLG/Yy8J0+PpKYV/vCno18QWnCa9cYhzC9TWRzQkJBapXNpw
	/31RxPQp82jdzTeESqNnsoZpdtylhahpsAflbI/SnLj+K54Vs/gYi0okujJ07z/wUowREm6LhqW
	7IjrkU/SBexgMhrDkPU1PzH6Nmzo/hwEfSPC8qtdN1kaiMbWoXXhGqek
X-Received: by 2002:a5d:5d88:0:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4effb7b538dmr44385371f8f.6.1798641824975;
        Wed, 30 Dec 2026 06:43:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm65321046f8f.27.2026.12.30.06.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:43:44 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v3 2/2] wifi: rtw88: keep the TIM download clear of the TBTT
Date: Wed, 30 Dec 2026 15:43:41 +0100
Message-ID: <20261230144342.3746453-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230144342.3746453-1-mehmet.fide@gmail.com>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A reserved page download stops the beacon function while it writes, so
a beacon that is due then is not sent: with a station in power save an
RTL8822BU AP lost 50 of the 300 beacons whose TBTT a TIM download
covered. Hold the TIM download back as the CSA downloads are.

Suggested-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    v3: new, from Luka's review of v2
    
    Station in power save, pinged every 0.25 s and pinging every 0.35 s,
    neighbour as in 1/2, 2 x 300 s. TBTTs with a TIM download in the
    8.5 ms after them and the beacons lost there, 1/2 alone -> with 2/2:
    
      8822BU  300, 50 lost -> 29, 11 lost
      8821CU  287, 52 lost -> 29, 10 lost
    
    rtw-next without the series: 280, 53 lost and 264, 48 lost. The
    downloads that still reach a TBTT started ahead of the 10 ms margin
    and took longer than it (median 8.5 ms).

 drivers/net/wireless/realtek/rtw88/fw.c       | 29 ++++++++++++++-----
 drivers/net/wireless/realtek/rtw88/mac80211.c |  2 +-
 drivers/net/wireless/realtek/rtw88/main.c     |  5 ++--
 drivers/net/wireless/realtek/rtw88/main.h     |  2 +-
 4 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index 48a905d5968a..7634b969298a 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -1862,7 +1862,7 @@ static u32 rtw_fw_csa_after(struct rtw_dev *rtwdev, u32 interval)
 		     rtw_fw_csa_guard(rtwdev, interval));
 }
 
-static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
+static u32 rtw_fw_bcn_dl_hold(struct rtw_dev *rtwdev, u32 interval)
 {
 	u32 rem;
 
@@ -1919,15 +1919,28 @@ void rtw_fw_csa_stop(struct rtw_dev *rtwdev, struct ieee80211_vif *vif)
 void rtw_fw_update_beacon_work(struct work_struct *work)
 {
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
-					      update_beacon_work);
+					      update_beacon_work.work);
+	u32 interval, hold;
 
 	mutex_lock(&rtwdev->mutex);
 
-	if (!rtw_fw_csa_active(rtwdev)) {
-		rtw_fw_download_rsvd_page(rtwdev);
-		rtw_send_rsvd_page_h2c(rtwdev);
+	if (rtw_fw_csa_active(rtwdev))
+		goto out;
+
+	interval = rtw_read16(rtwdev, REG_MBSSID_BCN_SPACE);
+	interval = ieee80211_tu_to_usec(interval);
+	hold = interval ? rtw_fw_bcn_dl_hold(rtwdev, interval) : 0;
+	if (hold) {
+		ieee80211_queue_delayed_work(rtwdev->hw,
+					     &rtwdev->update_beacon_work,
+					     usecs_to_jiffies(hold));
+		goto out;
 	}
 
+	rtw_fw_download_rsvd_page(rtwdev);
+	rtw_send_rsvd_page_h2c(rtwdev);
+
+out:
 	mutex_unlock(&rtwdev->mutex);
 }
 
@@ -1936,7 +1949,7 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
 					      csa.beacon_work.work);
 	struct ieee80211_vif *vif;
-	u32 hold;
+	u32 interval, hold;
 	u8 count;
 
 	mutex_lock(&rtwdev->mutex);
@@ -1945,8 +1958,8 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	if (!vif || !vif->bss_conf.csa_active)
 		goto out;
 
-	hold = rtw_fw_csa_hold(rtwdev,
-			       ieee80211_tu_to_usec(vif->bss_conf.beacon_int));
+	interval = ieee80211_tu_to_usec(vif->bss_conf.beacon_int);
+	hold = rtw_fw_bcn_dl_hold(rtwdev, interval);
 	if (hold) {
 		ieee80211_queue_delayed_work(rtwdev->hw,
 					     &rtwdev->csa.beacon_work,
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 8e0b4383c198..96f33d0136f5 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -614,7 +614,7 @@ static int rtw_ops_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
 {
 	struct rtw_dev *rtwdev = hw->priv;
 
-	ieee80211_queue_work(hw, &rtwdev->update_beacon_work);
+	ieee80211_queue_delayed_work(hw, &rtwdev->update_beacon_work, 0);
 
 	return 0;
 }
diff --git a/drivers/net/wireless/realtek/rtw88/main.c b/drivers/net/wireless/realtek/rtw88/main.c
index 6c142b4f2672..5f786c9d515b 100644
--- a/drivers/net/wireless/realtek/rtw88/main.c
+++ b/drivers/net/wireless/realtek/rtw88/main.c
@@ -1564,7 +1564,7 @@ void rtw_core_stop(struct rtw_dev *rtwdev)
 	mutex_unlock(&rtwdev->mutex);
 
 	cancel_work_sync(&rtwdev->c2h_work);
-	cancel_work_sync(&rtwdev->update_beacon_work);
+	cancel_delayed_work_sync(&rtwdev->update_beacon_work);
 	cancel_delayed_work_sync(&rtwdev->csa.beacon_work);
 	cancel_delayed_work_sync(&rtwdev->watch_dog_work);
 	cancel_delayed_work_sync(&coex->bt_relink_work);
@@ -2187,7 +2187,8 @@ int rtw_core_init(struct rtw_dev *rtwdev)
 	INIT_WORK(&rtwdev->c2h_work, rtw_c2h_work);
 	INIT_WORK(&rtwdev->ips_work, rtw_ips_work);
 	INIT_WORK(&rtwdev->fw_recovery_work, rtw_fw_recovery_work);
-	INIT_WORK(&rtwdev->update_beacon_work, rtw_fw_update_beacon_work);
+	INIT_DELAYED_WORK(&rtwdev->update_beacon_work,
+			  rtw_fw_update_beacon_work);
 	INIT_DELAYED_WORK(&rtwdev->csa.beacon_work, rtw_fw_csa_beacon_work);
 	INIT_WORK(&rtwdev->ba_work, rtw_txq_ba_work);
 	skb_queue_head_init(&rtwdev->c2h_queue);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index a2afe45a83fb..e6b9f4d717da 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2102,7 +2102,7 @@ struct rtw_dev {
 	struct work_struct c2h_work;
 	struct work_struct ips_work;
 	struct work_struct fw_recovery_work;
-	struct work_struct update_beacon_work;
+	struct delayed_work update_beacon_work;
 	struct rtw_csa csa;
 	u32 bcn_airtime;
 
-- 
2.56.0

