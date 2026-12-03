Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323626;
	b=TXg7S2EEQThKPQANcUUt4NgZb3tS3jZGiZF+RPOk40Xd6HZvdHrPsE2RdCqWi1tEQF5g
	 2+8o2C/gFc/QquDONZbrYzoIsCtm0KSzYfFTp6xUklTxl57TF0VxAiD2zR3uBYCTHYGU2
	 9mDxchGR0Ab9qSvI/Dy2anbsFVxcMpq6TA9uH1XYfr73PaHhC4ezzmlTpkLPvYlECmhzO
	 QHrXfkRgoPl1Iw6YCzhh/R4JcXFy+OQ2dwftgiZc5b+MSWeJfbiXOlsUdUdSkIxsVOAef
	 ykK+hgNwDH6Kr7N1RhIKJfLKKp25AajyXmkXGdfaO34TDiRpLc5yYk2IWrNzR9963Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ou3Ipimknqjro0vHp82Otdx+xeynGgni3JsuUNSTmOk=;
	b=QndqGqO2IFzkMQkiZ20zYJXKBzSF3/Gm3kZXpvqTIc//4/HsXko+YEa7Ve07BQlxrXmJ
	 NvBgArMwOJZTdmJkIPy77xaTeUVEG5mA0p1mfpR3dtsHkniB+siM4GjL8kSlpEi6pCvh3
	 r/uVF/kQA+xFcw1ziAB+JnP9IDS1swAo8vfy4pR2WJLTWPTx6pE/MzDmXL8dtG8LA5L5t
	 GGXpzNSd/vV+NTwYrtoSI7dwZNPrenabmmdYe+qsSUdeL2uOjxRY8a3mDb9/YJQGwCD0n
	 8lEaMHG/PRxLBRlPMxw6KeOteTzicyQqX9juGMZA0k38H9UvX3W9hHcogy/ffg+a9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjJ4Br6X;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC22606A339
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 18:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC22606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjJ4Br6X
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so977565e9.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 10:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323624; x=1796928424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ou3Ipimknqjro0vHp82Otdx+xeynGgni3JsuUNSTmOk=;
        b=JjJ4Br6Xs/t1n1BKLPtzb4qDzSpVIjAlILvMrjhFABWSGUKSBE44nyaAAdYqvX4dGf
         EmJQp9FJByp0SUXqTY3hM49LlrBce2fE16fSzmPgDKqCp0Km4MODpXtiPdZb+rPuQnQB
         3zLUkTwseg/1VmcS7DmHm2Dg7+c6wFYVRqvguqSvxkTob7yAadoUgREY1jvrNTpCIg10
         loHDc0qxcEIw0shpncKjAxefy+W6dO3tWMsv/9I2411xhSPE0PK5y6jfWU8kcVLsagoA
         IivvbJoGXRGSv67gwR0+3TWeVjRbhRqt94kfLJja2GpbW7ebs242oAKkYE2+1VG5ZcHS
         By1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323624; x=1796928424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ou3Ipimknqjro0vHp82Otdx+xeynGgni3JsuUNSTmOk=;
        b=JLgPp/w629ypXdUzwERcnmYfJw11kK60tfVdoR+YUn0ms6LHNCve6ZrpMht57DCdBZ
         xqEUj00rLGxCLKMKUeomzAwEc4hFz9/bdlLNQ94OkolmXMTm7ZXVBKmBVXDErpRdYLXC
         cFW4Tbyf4Pn0j7BXjr9UCRPQ/wagSU1MZPu3G+8YSPHiJXI+8VMuuIsXf7x/0ryWiLW4
         kPHEKlei6dhyKODFOoaW8V0fnpTIVXJDjU10NNUAkV2+RiqMz/AkdkvVHyuEzaAhiq2Z
         ymyqg/5qLFk+H1322zRFD38XiovgWn28UJZfYUD0/ZPO93Iw3oGIz+5J5BXkbem6WNG3
         piZw==
X-Forwarded-Encrypted: i=1; AL+hErG1jPhvghZ0Nz8ditIMbj4c3GBnW9ym3/aItuO8PKc6yMg9Tg84iInIH6mFIW9yiibf0pU2y3d0c3KF41wP6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8OkB0eIpx0+N0rUjLjWsX5Aiuwok9TW45631qETsM/GNjrLEGK
	X8kxCrwpAT/mMB3c3kKLv2BYEXUcTGm1Ln19vm5MS/dH+OcBqu2WvGnl
X-Gm-Gg: AZFdTZdHnju3WZUjCKVxsXWovG4wImtJTx1QIUDzB8yDB1EqNvGspi4Eq0QDb7FDWOg
	n2A38IRhSyHquvfppqNaWW+67PFkiNMVlVUXcQlRzchE6D0DS3bOAf7rkJq6bHlu5RUgZfD/V+A
	WujTo0hkEjxTrEbshw61nahMhHbZD+9pqU4+HmMmGQ4Kakr5wzDAviJ7mdFFzM3t0yOvu7eVMly
	rGFrZbQzq3jxFSY89FImxJi2cTqN60f/2EssONybLAvhq/5WUDGS2UDz1WQxgiujaeYCJqXsGzY
	VmOLyiE4JyBi2XNhEHCxHN901PFYSWvY3n6G0uzSTbHCCbL3nt/hNFgN2Qw+9RBastKoC8ZUXEP
	WyqxGGd8rYX919dc8eBZNV3yYUqmuv3AknlD3527ZiVOewIM5kSE29Fww0K998g7ElQ4vpQwqyr
	FtF86NZ127H3YN4KhNXXZbh7kjJDFcIw6AelaCECkxyIAD1wR2/n4SmIDPrssN4G/PjukMKfviX
	cswweXUgRHMoebeqhwgZD9sMpXXo8efuKInO/mkmNBTdOYSFc5tJKTTPGw8eMpiiz0PpKNt5c86
	GxxZmetynWntO3RKEiSDZL2DT8NeoeM73Es=
X-Received: by 2002:a05:600c:198b:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbc483edcfmr268036305e9.4.1796323624011;
        Thu, 03 Dec 2026 10:47:04 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm868004f8f.12.2026.12.03.10.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:47:03 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v17 3/3] wifi: rtw88: time the countdown downloads from the TBTT
Date: Thu,  3 Dec 2026 19:47:00 +0100
Message-ID: <20261203184700.3636262-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203184700.3636262-1-mehmet.fide@gmail.com>
References: <20261203184700.3636262-1-mehmet.fide@gmail.com>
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

The countdown steps run one beacon interval apart with no relation to
the TBTT, and a download close to a TBTT keeps beacons off the air. On
an RTL8821CU and an RTL8822CU a TBTT during the download sent no beacon
or the old one. On an RTL8822CE a TBTT up to about 100 us before the
download also kept the next beacon out, so with a count of 2 no CSA
beacon went out.

Read the TSF and queue each step min(10 ms, interval / 4), but at least
5 ms, after the first TBTT that is at least min(10 ms, interval / 4)
away. A step that runs less than 5 ms after a TBTT, or less than that
margin before one, waits until after the TBTT. The first count is now
downloaded by the work too, not when mac80211 changes the beacon, so
the first CSA beacon carries the count after the first step, as with
drivers that fetch every beacon with ieee80211_beacon_get(). The replay
after a hardware restart still downloads at once.

A late download delays the switch by a beacon interval instead of
taking a count off the air; stations that took the switch time from an
earlier count then switch up to that interval before the AP. At short
intervals a USB download, 6 to 17 ms, can run past the next TBTT, and
the USB chips then send a count more than once.

The USB chips raise no TBTT interrupt, hence the TSF read. The beaconing
interface is always on port 0: rtw_core_port_switch() moves an AP
there, and an IBSS runs alone.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
---

Notes:
    v17: no change
    v16: no change
    v15: the CSA fields renamed for struct rtw_csa, no other change;
    Acked-by from Ping-Ke on v14

 drivers/net/wireless/realtek/rtw88/fw.c       | 75 ++++++++++++++++---
 drivers/net/wireless/realtek/rtw88/mac80211.c |  8 +-
 drivers/net/wireless/realtek/rtw88/main.h     |  1 -
 drivers/net/wireless/realtek/rtw88/reg.h      |  1 +
 4 files changed, 71 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/fw.c b/drivers/net/wireless/realtek/rtw88/fw.c
index d85364cdedaa..f13c68e622e7 100644
--- a/drivers/net/wireless/realtek/rtw88/fw.c
+++ b/drivers/net/wireless/realtek/rtw88/fw.c
@@ -3,6 +3,7 @@
  */
 
 #include <linux/iopoll.h>
+#include <linux/math64.h>
 
 #include "main.h"
 #include "coex.h"
@@ -1815,15 +1816,60 @@ bool rtw_fw_csa_active(struct rtw_dev *rtwdev)
 	return !!rtwdev->csa.vif;
 }
 
+#define RTW_CSA_TBTT_MARGIN_US	10000
+#define RTW_CSA_TBTT_AFTER_US	5000
+
+static u64 rtw_fw_read_tsf(struct rtw_dev *rtwdev)
+{
+	u32 hi, lo, tmp;
+
+	hi = rtw_read32(rtwdev, REG_TSFTR + 4);
+	lo = rtw_read32(rtwdev, REG_TSFTR);
+	tmp = rtw_read32(rtwdev, REG_TSFTR + 4);
+	if (tmp != hi) {
+		hi = tmp;
+		lo = rtw_read32(rtwdev, REG_TSFTR);
+	}
+
+	return ((u64)hi << 32) | lo;
+}
+
+static u32 rtw_fw_csa_margin(u32 interval)
+{
+	return min_t(u32, RTW_CSA_TBTT_MARGIN_US, interval / 4);
+}
+
+static u32 rtw_fw_csa_after(u32 interval)
+{
+	return max_t(u32, rtw_fw_csa_margin(interval), RTW_CSA_TBTT_AFTER_US);
+}
+
+static u32 rtw_fw_csa_hold(struct rtw_dev *rtwdev, u32 interval)
+{
+	u32 rem;
+
+	div_u64_rem(rtw_fw_read_tsf(rtwdev), interval, &rem);
+	if (rem < RTW_CSA_TBTT_AFTER_US)
+		return rtw_fw_csa_after(interval) - rem;
+	if (interval - rem < rtw_fw_csa_margin(interval))
+		return interval - rem + rtw_fw_csa_after(interval);
+
+	return 0;
+}
+
 static void rtw_fw_csa_queue(struct rtw_dev *rtwdev, struct ieee80211_vif *vif)
 {
 	u32 interval = ieee80211_tu_to_usec(vif->bss_conf.beacon_int);
-	s64 delay;
+	u32 delay, rem;
+
+	div_u64_rem(rtw_fw_read_tsf(rtwdev), interval, &rem);
+	delay = interval - rem;
+	if (delay < rtw_fw_csa_margin(interval))
+		delay += interval;
+	delay += rtw_fw_csa_after(interval);
 
-	rtwdev->csa.due = ktime_add_us(rtwdev->csa.due, interval);
-	delay = ktime_us_delta(rtwdev->csa.due, ktime_get());
 	ieee80211_queue_delayed_work(rtwdev->hw, &rtwdev->csa.beacon_work,
-				     usecs_to_jiffies(max(delay, 0)));
+				     usecs_to_jiffies(delay));
 }
 
 void rtw_fw_csa_start(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
@@ -1838,7 +1884,6 @@ void rtw_fw_csa_start(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 	rtwdev->csa.vif = vif;
 	rtwdev->csa.retry = retry;
 	rtwdev->csa.count = ieee80211_beacon_cntdwn_is_complete(vif, 0) ? 1 : 0;
-	rtwdev->csa.due = ktime_get();
 	rtw_fw_csa_queue(rtwdev, vif);
 }
 
@@ -1873,6 +1918,7 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	struct rtw_dev *rtwdev = container_of(work, struct rtw_dev,
 					      csa.beacon_work.work);
 	struct ieee80211_vif *vif;
+	u32 hold;
 	u8 count;
 
 	mutex_lock(&rtwdev->mutex);
@@ -1881,12 +1927,21 @@ void rtw_fw_csa_beacon_work(struct work_struct *work)
 	if (!vif || !vif->bss_conf.csa_active)
 		goto out;
 
-	if (!rtwdev->csa.retry) {
-		if (rtwdev->csa.count == 1) {
-			ieee80211_csa_finish(vif, 0);
-			goto out;
-		}
+	hold = rtw_fw_csa_hold(rtwdev,
+			       ieee80211_tu_to_usec(vif->bss_conf.beacon_int));
+	if (hold) {
+		ieee80211_queue_delayed_work(rtwdev->hw,
+					     &rtwdev->csa.beacon_work,
+					     usecs_to_jiffies(hold));
+		goto out;
+	}
 
+	if (!rtwdev->csa.retry && rtwdev->csa.count == 1) {
+		ieee80211_csa_finish(vif, 0);
+		goto out;
+	}
+
+	if (!rtwdev->csa.retry) {
 		count = ieee80211_beacon_update_cntdwn(vif, 0);
 		if (!count)
 			goto out;
diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index c50300d31cf7..7dc7e6102dbd 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -400,7 +400,7 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 	struct rtw_coex *coex = &rtwdev->coex;
 	struct rtw_coex_stat *coex_stat = &coex->stat;
 	u32 config = 0;
-	int ret;
+	int ret = 0;
 
 	mutex_lock(&rtwdev->mutex);
 
@@ -459,8 +459,10 @@ static void rtw_ops_bss_info_changed(struct ieee80211_hw *hw,
 
 	if (changed & BSS_CHANGED_BEACON) {
 		rtw_set_dtim_period(rtwdev, conf->dtim_period);
-		ret = rtw_fw_download_rsvd_page(rtwdev);
-		rtw_send_rsvd_page_h2c(rtwdev);
+		if (!conf->csa_active || changed & BSS_CHANGED_BEACON_ENABLED) {
+			ret = rtw_fw_download_rsvd_page(rtwdev);
+			rtw_send_rsvd_page_h2c(rtwdev);
+		}
 		if (conf->csa_active)
 			rtw_fw_csa_start(rtwdev, vif, !!ret);
 		else
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index 73184e55c614..f10733ddfd76 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2064,7 +2064,6 @@ struct rtw_hw_scan_info {
 struct rtw_csa {
 	struct delayed_work beacon_work;
 	struct ieee80211_vif *vif;
-	ktime_t due;
 	u8 count;
 	bool retry;
 };
diff --git a/drivers/net/wireless/realtek/rtw88/reg.h b/drivers/net/wireless/realtek/rtw88/reg.h
index 877b82640e91..3a2255422d78 100644
--- a/drivers/net/wireless/realtek/rtw88/reg.h
+++ b/drivers/net/wireless/realtek/rtw88/reg.h
@@ -507,6 +507,7 @@
 #define REG_USTIME_TSF		0x055C
 #define REG_BCN_MAX_ERR		0x055D
 #define REG_RXTSF_OFFSET_CCK	0x055E
+#define REG_TSFTR		0x0560
 #define REG_MISC_CTRL		0x0577
 #define BIT_EN_FREE_CNT		BIT(3)
 #define BIT_DIS_SECOND_CCA	(BIT(0) | BIT(1))
-- 
2.56.0

