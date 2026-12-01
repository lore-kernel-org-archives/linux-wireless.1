Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112529;
	b=nxLQ5UfEyaaWPhZwSW6eKFkCFJuiPWAS568/EPpzgqT225cxJ36+tbVYL6uxzPpDOI5Z
	 CkK8zp7n1wWFH+lxZb/6Q8ItGRIyMIxR7BOLliPlesn03UyX92V/cot4USGggPGvBQCGG
	 ra+d6AhKd3VFdqowJwUd3U9wJf8X9Xq4/XGqwu5zlAg4V+aaZ5+fewL8lVzSmPACj9z5J
	 VD349CUrbc0N531x1PPyZ4iuf8tS/wQvxk5jLOoRZaC8s96BrxOpCnJqXYpd/o0r3Yb5H
	 ad0W/lbuTz0i5yu7l0yX2K6MAv5RaJLXZAtf/YKFwJr1UR2MkLq9HqoSM6tmOAF10rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Amr9BebHaqzqyJfnLdVaELEwMg5E8gVf+EyINbqnxQ=;
	b=T7jbidftu9ZGuCkOxrPeApgV6ZldbDrEc9qMDNRwP8wFznCFbi4RujDz9wA75rWR/HGJ
	 O/Mat7dDYlLTH7ao5OhmTMbSNiERdjlcIY/II6EcgSo78qzSYeLMAh2NiQKFjUrqE7egc
	 zIJEVUxPSj7bgZsIDwLJw+TAbvg3ryn550gz809gIVVvgj/5uY8e+V5MO8jv8m5NPfcWL
	 lBsaMo8QSIvbF8LcxZjdUSUGmGGD0U1keoBR/a3qqu64OsRPsECCfPlYFC7ZuY3vytERy
	 pW+RkEBkeYWlEoVTR7D70QL14uypaemV8ZVSt9kqzBJe4f5/Gh45C3c5jekoAhgPTbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbwteFqI;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA26606A33A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA26606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbwteFqI
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1904210366b.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112526; x=1796717326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Amr9BebHaqzqyJfnLdVaELEwMg5E8gVf+EyINbqnxQ=;
        b=hbwteFqIUQgmAVgsr+VZCTa6JgPJU393ddKrtrbPlse2pr1wD3M+vI7tS7AoTh3Me9
         0TT1q9IwdSYnXJsaE7H+/9dLUuiW0q4vGSYUnn4KTWU7+6xEnpzsy0RLSDTuXjBwKvLy
         rG6EdN/sGh7lNv0j88+AH+PlSbdYSfrhqK7VEUZBy8yapCXNXLAMMHwW200njT/AFql3
         DOsRDTKXSg5sVaOrfSWG+5rLbf+VMnLzn5FhkEnj/I9PoLUYyApBYzLS0cTghH9vJA19
         lY7AWuv6JPLvVuZ7NsvOG+cD1ygOjJd92wxy0ocgvQWi+il2Q2VXOn/4TFzBOUDa1SxV
         CY+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112526; x=1796717326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Amr9BebHaqzqyJfnLdVaELEwMg5E8gVf+EyINbqnxQ=;
        b=j93Y2Rivm3b7rhu0GFhuzPhfDWSWT7g3qrPp1E3HI7VXPY1UetJmA1hXWoX9cctxpa
         hpImfTwcxe5Is4DMJYH8Mpq6cWNLleo0iOLS+HDHmfWcUW+ivnANgEdKNYiQ+/HKy8ps
         VGBTATcDx+YNRfStBcSSlyXTovbPhkn96I4jIfdD/nyquGpSxEQySwGHWZSGyJGKzNKF
         AtThIp+5G4iomO4lh37Hqzz4DW7PqGFm2yWFDpaBNzzBVTRPAeBT2amCyGLkCZ64/Er3
         KXg1mPr1ymiUnZp3ZNlV5yDlU1Fr1tJdKeYuaQe3lnAQmZggPku1YRYYi1mutpL7Pao7
         168A==
X-Forwarded-Encrypted: i=1; AL+hErEpPSK1vGZwndFjeWi1pTfCyBIGIeRBs9MlzXKffcoQW40TCuNTYvmhNZEaycysvIh+x3SgnorGdLgWyfszMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5tXUF9dbHWg/8inFWgaXGmnRI2Bd+kdjuC3ET1yM5X+6L0lhf
	CT14bzjAbQcR0UhUyBSyPynL95Z6gwVDUZLcBwylmZJht3bjvKmzDvIR
X-Gm-Gg: AZFdTZdr6G+99bjhGzrE1iPHQfUJrqhfxHwtZEYElYl24MCL/mn6bTvHQZnw0AwgukV
	XfPFthfd7kgraBCeXnhcR3Bz8D3+rj+fSMPKK5jL3V62z31rLIv0/yzAuJDt44BYSnXhaq6FRcE
	CS+9LyLV3051+r4kMTseJWHifSA1Oi4w9rNK1/WVEiUbtVG3c2mfiiu+m1CEmBbVQFB3lGeP7K4
	R4Qq42ZIU+JwOWnkgyaSLSKX3FzoGR8LEJkr+CYK4kBgh90aeOac9d09G2dXkw89fVQh4EcPzeR
	fXjeocRXLgZbAb3WOMVdwxG46TQuSEsHfwGucut7VZGudXvRZoVRbGSeYmUdq1mCgIygxqZOUhP
	ce6Bphf/UPGfv0HQs3tzyWDU0TrMRQ1eFe4TnkcX3aJvEsNlz8oVfwkKKiRi6sdknHxIxHxZMOP
	Qj9K/hCsU7M47/rUXp2E11kobyaHb4TtdvQVJY0eruqV0xH+7VQ1XDpEySxFvJ90hzmT1CuBeuR
	HkaoNJa4mSDcRc3g+dPMccni8F8tWGpYPdl4ib/NGKihrnhjMjJASFqjt5xxbAVRnz7+JDcNOF8
	PaUyi20SuaPHV276p+Zq8UexpLC4SqiNFsNr4ADD15noD5+6DUSIXjJv
X-Received: by 2002:a17:907:1b09:b0:c51:e1d8:5748 with SMTP id a640c23a62f3a-c51e1d858b0mr1098848866b.3.1796112526357;
        Tue, 01 Dec 2026 00:08:46 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm76148685f8f.59.2026.12.01.00.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:08:45 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v16 3/3] wifi: rtw88: time the countdown downloads from the TBTT
Date: Tue,  1 Dec 2026 09:08:41 +0100
Message-ID: <20261201080842.1733777-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201080842.1733777-1-mehmet.fide@gmail.com>
References: <20261201080842.1733777-1-mehmet.fide@gmail.com>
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
index 6e1c071bec7a..4ab5b48af7c0 100644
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
index d0be5e11377e..e263609f5bb8 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -2065,7 +2065,6 @@ struct rtw_hw_scan_info {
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

