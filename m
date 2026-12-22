Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965385;
	b=iDI3BoV0YHAwz17xpo2lODN+WDMOWDfNY5pTiHpk+Yd3g9IxOdxDzmvQc6gBKnD5gR5y
	 waI6+Fv8WSN8xj5+1JgnWqqol8PUDD7Kj69iokEc7kVKAi23BizYu6Jw91S4L8wce/9Rn
	 hl1OAa2KHLThqGSg7bwHPYw2LKQzH2EyTOTkOxIrJpO53Vdd1BkOIRMZlYT12EkT+7VmP
	 lMpF9b/vDceAScyINbPEHcQds4tDymQtd+4C9Wlzzqe0vAgY97bLj+sNslaWjTzBzu0MH
	 9KhtwDAYW9fVMajTfvi83e8OnCyvj4EDUXPmgqqJhw/xPxuKKmBV8fTugYgMF8fFfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yO/8CFEkDJJf5GJFPikY8oRzVl9th40ggj3jQ9cqXns=;
	b=tycrfK5L4hQvqpt/cvEL1y1tFvz3EGxrHIlIPKKPkWYRqOjqHzqchdMWmD6vBHth73SG
	 ou5oMuSh/wr/Ar1ZnXW4KFiu2a2tRHBvYMkfR6W2YbWxaJ7n16HctbGv7J0BspkkXKL2M
	 dXLFlVbcsIrqpx0WQ4H9PXRZzrexB+GT1Igrj1IasN1fBV5H786yB8cnhX96MWEozwROR
	 gLVQwJXVpMj13R2cDJpEDr9ta0SofI8O4aE8g5UdbAkXd3OuThHd6cUw9wGwQF37plDrr
	 zm52lfHbKYehK0mB0/3gr42doNHraBKkPfJDzx2kvEWR4XN8g3G8jvDJiPnHD9ppzgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp8WMZWv;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD76606A33E
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD76606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp8WMZWv
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so823989f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965383; x=1798570183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yO/8CFEkDJJf5GJFPikY8oRzVl9th40ggj3jQ9cqXns=;
        b=Kp8WMZWvAf96gsIaDSdypaPDxFLwNJyzQus4jInQsO2uvMAr0HrwAocYIu9IGT8LkY
         UYS78dn+FGZHlP23nwYNnEo2lx5zqLsBbx2qZL/yxV9uAP2VBx5ogctFzxE0ZDqvL1l5
         Y3dAempCaEOP4vyEwaVbOu7AvAJjMxAqSl2dtXtSsU9/AM8fE0Js6HD72NJ+IWqL6mZR
         vSkAaXjflLHvDoxAsYU/F4vCIqXzJjA1I6R2YR05ESA5iCd8iTELZIzviBSBmHVURrmV
         2dhoi+yBHfNhoVyvK6aUrfrFpBVXiovNTxTf1j6oAU1pB8Sytjum5aWtBtIHpsLFw9Ch
         p+iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965383; x=1798570183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yO/8CFEkDJJf5GJFPikY8oRzVl9th40ggj3jQ9cqXns=;
        b=ZGCGw8UzQEOtum6/cSmmsmiyxrnx8Ehwpve3nzWicdEjxAh/KkIMK0yLFPSlOqmDhL
         npqBMqNz5ipmi5hY4Cnb3JPfsbkgmhUsSKFKXlxEzX3wP2/tCKyMCTj99H8JsfSi5fYa
         u96uIjnzBdNucRZcz8KAp9uO8vnSHmXvzxAbql+XD84C14Zm+WEOJMjjmtVOo6DN8kPK
         pLgcRSeTQiy3Y/GE33D+eRtjdzJcGk3fjcmd/Vl3IjfilBtgl6NK+xCk01y6pAzwbXGw
         Qg9U4jlvSVQG8h/DiFO+7A3+H2+T3xzqiaTZu0W5BqQXy4NGEGD6qcBNjVn1F0l8g5Dz
         eUcw==
X-Gm-Message-State: AB4q+uGVD9UzdNjroxsMnXoI94hld/nbNW2qGUbZHeK7ESQ1uqRjqoNN
	HO+COpPFUiTXC7lMAlSMF4dTeAvhINsbkIIoZGErrBcwFglnOxklNHmB
X-Gm-Gg: AZFdTZc0xfR6sO6V2mA0dAEPb9XNaTSwcLLx0GiCCoXg75RFu7ppy/5/r9S5nkvm1fw
	oHHLELACt5ENwpLTMWFXH3RRSZdDGH8SJ94849B+opZOEJFmtuuU8vfdVXQfJrWtl5VEEekOi1g
	YxOivRHXxRLalRgzMzV6BDOAmsjAugAUxbX2FYo1qa+X0hwoutS3xzcqylx7WvUGILDktb1+yzs
	So1942SYJTk1UV5gWqXACDlFspZu+A/3PgyoazCszxWWIf3LK7lAunuCx8NXwykil+YTBVQafQT
	hRaU33sUf1fHEWA8KO3edZMK1JvA/i7Gw/Mep6f9DqMKAC3zZE/CIHB9sjcj3suChMKsHFli032
	53FkW4VUBeZAOu8c0/WV8lbOfFQT/FJSSLHWCybbAvIMsubLFlJH3TeCDSY+Lnjql2VgA9rtVW+
	Z/dL4bYG6ZK6sHWELe/uD3UrpNPYDtlgZVcRURNDEF7MTw43HT03hDmB7cqLbEHsg+D1JSTe0x/
	5sgErwxyDLJHtXqyrhjV240yELkwwFcOTucntpuOFd2NJbmtG6J37L2q4rpKQpdAKoSd6wkY1At
	aPZai7wn5C482k2e3bxA8O8eNUzg34UZfb2WuBKHo3N+20e/M+slW3j7r4EF2ki/AuwZpQe8EVO
	vX8iECmfNxswN4plPnK7xZdQRyA6mXuSianAVR2r4Qlv7djknnmsDYYP5lgT/7BKCthPpz2gcjG
	SXhIRfwDlgKbaSloYkV2BqzLKxDmyqXeZuyDZs/koIESzAZUG8j6ezdV9vcwjnFUly/h01ltU5k
	yiN
X-Received: by 2002:a5d:584f:0:b0:4ef:d1e5:4a3f with SMTP id ffacd0b85a97d-4f00dc0262dmr5653793f8f.28.1797965383205;
        Tue, 22 Dec 2026 10:49:43 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable+noautosel@kernel.org
Subject: [PATCH ath-next 2/7] wifi: ath6kl: do not hold ar->sem while interfaces are removed
Date: Tue, 22 Dec 2026 19:49:36 +0100
Message-ID: <20261222184941.63865-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
References: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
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

ath6kl_stop_txrx() takes RTNL and the wiphy mutex with ar->sem held. A
station query waits for ar->sem with the wiphy mutex held, and ethtool -S
with RTNL held, so either can deadlock with the removal of the device
until a signal ends its wait. A signal can also end the wait for ar->sem
in ath6kl_stop_txrx(), which then returns and leaves the interfaces
registered.

The removal only has to let the current holder finish. Wait for ar->sem
without a signal ending it and release it before the interfaces are
removed. The holders wait for the firmware for at most two seconds at a
time.

DESTROY_IN_PROGRESS is set before that. Check it wherever ar->sem is
taken, once the caller holds it, so that a later holder does not use the
device. This includes two debugfs files that could use the freed WMI.

Fixes: bdcd81707973 ("Add ath6kl cleaned up driver")
Cc: <stable+noautosel@kernel.org> # part of a series, not tested alone
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/cfg80211.c | 11 +++++++++++
 drivers/net/wireless/ath/ath6kl/debug.c    | 10 ++++++++++
 drivers/net/wireless/ath/ath6kl/init.c     | 13 +++++++------
 3 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index c91560d55..9fe846329 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -848,6 +848,12 @@ static int ath6kl_cfg80211_disconnect(struct wiphy *wiphy,
 		return -ERESTARTSYS;
 	}
 
+	if (test_bit(DESTROY_IN_PROGRESS, &ar->flag)) {
+		ath6kl_err("busy, destroy in progress\n");
+		up(&ar->sem);
+		return -EBUSY;
+	}
+
 	vif->reconnect_flag = 0;
 	ath6kl_disconnect(vif);
 	memset(vif->ssid, 0, sizeof(vif->ssid));
@@ -1801,6 +1807,11 @@ static int ath6kl_get_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	if (down_interruptible(&ar->sem))
 		return -EBUSY;
 
+	if (test_bit(DESTROY_IN_PROGRESS, &ar->flag)) {
+		up(&ar->sem);
+		return -EBUSY;
+	}
+
 	set_bit(STATS_UPDATE_PEND, &vif->flags);
 
 	ret = ath6kl_wmi_get_stats_cmd(ar->wmi, vif->fw_vif_idx);
diff --git a/drivers/net/wireless/ath/ath6kl/debug.c b/drivers/net/wireless/ath/ath6kl/debug.c
index 84403aab2..6e9c5e254 100644
--- a/drivers/net/wireless/ath/ath6kl/debug.c
+++ b/drivers/net/wireless/ath/ath6kl/debug.c
@@ -106,6 +106,11 @@ int ath6kl_read_tgt_stats(struct ath6kl *ar, struct ath6kl_vif *vif)
 	if (down_interruptible(&ar->sem))
 		return -EBUSY;
 
+	if (test_bit(DESTROY_IN_PROGRESS, &ar->flag)) {
+		up(&ar->sem);
+		return -EBUSY;
+	}
+
 	set_bit(STATS_UPDATE_PEND, &vif->flags);
 
 	if (ath6kl_wmi_get_stats_cmd(ar->wmi, 0)) {
@@ -1173,6 +1178,11 @@ static ssize_t ath6kl_roam_table_read(struct file *file, char __user *user_buf,
 	if (down_interruptible(&ar->sem))
 		return -EBUSY;
 
+	if (test_bit(DESTROY_IN_PROGRESS, &ar->flag)) {
+		up(&ar->sem);
+		return -EBUSY;
+	}
+
 	set_bit(ROAM_TBL_PEND, &ar->flag);
 
 	ret = ath6kl_wmi_get_roam_tbl_cmd(ar->wmi);
diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index 6fb9cb00e..f0e636019 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -1890,10 +1890,13 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 
 	set_bit(DESTROY_IN_PROGRESS, &ar->flag);
 
-	if (down_interruptible(&ar->sem)) {
-		ath6kl_err("down_interruptible failed\n");
-		return;
-	}
+	/*
+	 * Let the current holder of ar->sem finish. A later one sees
+	 * DESTROY_IN_PROGRESS and gives up. Do not hold ar->sem from here on,
+	 * since others wait for it with the wiphy mutex or RTNL held.
+	 */
+	down(&ar->sem);
+	up(&ar->sem);
 
 	for (i = 0; i < AP_MAX_NUM_STA; i++)
 		aggr_reset_state(ar->sta_list[i].aggr_conn);
@@ -1944,7 +1947,5 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 	 * configure NOT to reset the target during a debug session.
 	 */
 	ath6kl_init_hw_reset(ar);
-
-	up(&ar->sem);
 }
 EXPORT_SYMBOL(ath6kl_stop_txrx);
-- 
2.54.0 (Apple Git-157)

