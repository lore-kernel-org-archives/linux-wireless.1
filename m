Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030064;
	b=BAXV1yyf09UczcMIJus9LPFs3VIy+52LwWBuVe4kRfPT1ffFnNEwMLnqDwnKDvnI8W5m
	 LoOZaoX3bgc6OHnCN846aHUop8Oats0np6SKlFAFymPHYbaX75GsMjaAcFxK4VqdTacUt
	 XzA2PtGlvfwDNkxaKsr7e5q/68wbBbMJC91UxvYgayF09LbpzlGR1FWNLJccQYmpB7RNZ
	 +qLh3vR3wSKGDAyujG1dfMFvvyI8xiyICoAhonvtVPRLNuWtIt+H0bRM6iviFq4Lsi7wN
	 eKzD2hTDIF5kmJcyurTTovK4/4+Q8kyYOpNmAMusuZyzvRrLQgEqqyq7fHuU97IJWeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030064;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=J+ANDi7mOW/JIV+v0PcF5FGCQQdACWnXpaCyabQd8Vw=;
	b=EFlRqmO2zsK5z8Vn4VMr8C5UihpoL/YEAiL+mUlftsPEGRRVvMNCLgo9sV1Ldqef1rQ+
	 7+CGiNBPuw0xIKfjFFj7p3BLR0/DKuBQa8oZ9EpHtJQO57ur86BPS8taeDTXlO5WmJKPp
	 0+HEy1D3ypM0Ir8WjFnoPw/94wRpGI2ZDwX0pguXrXqA4PHSAuHijkKdoQD1HTVISQJ/n
	 2OQq1WcKESIYTyKx/EPJZOMhzTJhpClZej8tcx2OT2f0qVbdlhaVfjAgI6x2lECElmrXs
	 TW9vV30K7FyU35V9UKpaHVfywORWOLDezoj7QURKUgDyVbRnFUD6GXGbQuVHH4W88RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AvdBHXAY;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C48F606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 12:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C48F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AvdBHXAY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798030054; bh=J+ANDi7mOW/JIV+v0PcF5FGCQQdACWnXpaCyabQd8Vw=;
	h=From:To:Cc:Subject:Date;
	b=AvdBHXAY3Y95xMrikQIiSdu/iQTQdb6/h0hNHvADvwlZHOcX9IakjbZb8/VQQEtvF
	 o4jQtVGzjYCRuIIWA3iPF7fN5x74C9WOxBFPwgIsvbQBrOz1eTAjvgljNSNf8Ixpad
	 wqXc0DM/+5aDzvr8q7s8A3RIIPJeTAAXwRFA+lg4=
Received: from server36.. ([2001:da8:b000:6213:c16a:61d5:7386:1bd2])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BE03A29B; Wed, 23 Dec 2026 20:47:32 +0800
X-QQ-mid: xmsmtpt1798030052t492fziww
Message-ID: <tencent_B6FFF9D3DF2DA16459CE779CD47563C1A805@qq.com>
X-QQ-XMAILINFO: MQAOa38Yz/8/+GGjVJhfNnfrdcj1OZUJnj+ZHz6VVzcmaj2gVTdHEI+4ZJH32N
	 vbREGo4BVrgF6ycrkZecraU0lHk+SU5P1rmlNnuU0ZtK7VNW6iImBnQYR5slCyGG2k9xlFC6dMF4
	 00/FwOitFpKFGrzM7YsnvKAZWvH2bPNYm7WdtQcXxXsq0feRAOmI+WzlXJrKh/eSWc/WSBrEqUrb
	 rW57aPUj38Zo7x+eoLol1xNF3RFw08zDBJkUC1l45aDUvUR/3VQTytT7AD5fj4+s8OWGHmY4xtpo
	 X/YNCY/AzcPhuaKclMyt7WllACvcqhBGHDzqLN4jHFeA/GVyRdWY66FNgP5a43PnOiXlAlDzznUz
	 0+vwGbJEJqx6JbK6t5aAlGn0q1TjHN00yLI80O7b++KEPGK27PiA1pEje5ODMB1d2r70FoSVwT84
	 AT30Y0vRUVVhW2Fzo4dhc/6FONQ0VQ6/luVBqr9bOHsKf/FydDyEfZD4a6g9DT7Lk7tKcAkmg8tt
	 iYzElHdAqkEekb1fxXTog24hI/KTWYI8MuYfWJ8g7ED6tqL3QC5Bq1PpWffxaOwDWkFFlVQo9E08
	 61iaqopqf+v8dyVWIEoLofDdlpMg+gg+IPfEIQOB9y9Aa9sA2c/cpQ9TkNBgfRJ5G7QWK1S+79dP
	 DiwMWSPqnsj2A1yeOZJidTsNLFjWPqvqz25LNoSlC9BpCo0CbS+Uh/YIl5naxiKt7JFsFreTIYCK
	 6YsKejF9zu/cxNdozb9V3cSAkK1GX8o4+26qS1uSDNExWtGPc+6gCMiUcZuOnW5/xUn0LmmSmyx1
	 UOkXLXq3RfzahRw1TnebFCVSfBTh2tX0cJRVjYyaqymoC/1ZYUKelfa1rhUC6kdmZ+03pMTgSraz
	 yzw2iX1bZwMFm2OZHKcDECW3WxXcTT9lH+S9wzeYVLZxUOEFbkwzyTwf7heMwcR+QzuDtR55vBvO
	 4GLrlKyTY0cueC4kwx0hagq3UtW39PSAUhgTAFjZUxKBTGmc9QKBm8QVHv1MH6984HvTpD8AQZgG
	 L00ockvf223Pg5ZSBVGiWwRH1WLEuNRM7Ab8E5sjSQ+V5kb/jXZh4EBuSgpszl0cmIB+tQge+CDd
	 4zzmKJgS9FoZlPj0SAsmmalFLIJg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Syh-Xiong <1850029304@qq.com>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: ath12k: fix TOCTOU use-after-free in ath12k_mac_op_vif_cfg_changed()
Date: Wed, 23 Dec 2026 20:47:29 +0800
X-OQ-MSGID: <20261223124729.2532107-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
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

ath12k_mac_op_vif_cfg_changed() looks up the AP station with
ieee80211_find_sta() under rcu_read_lock(), derives ahsta from it, and
uses ahsta->assoc_link_id to resolve the assoc link arvif.  It then
drops the RCU read lock and, after ath12k_dp_arch_peer_assoc() and
ath12k_bss_assoc() (which blocks waiting for WMI peer assoc
completion), reads ahsta->assoc_link_id again to clear the assoc link
from the links bitmap.

ieee80211_find_sta() only guarantees that the returned struct
ieee80211_sta pointer is valid while the RCU read lock is held.  The
embedded struct ath12k_sta is freed together with the station, so a
station or link removal concurrent with the sleeping WMI operations can
free it before the second dereference, resulting in a use-after-free
read.  Even without a free, the field is read twice across a long
sleeping window; if it changes in between, the link ID used to resolve
arvif and the link ID cleared from the bitmap can differ, causing the
assoc link to be associated twice or another link to be skipped.

Copy assoc_link_id into a local variable while still under the RCU read
lock, validate it before indexing ahvif->link[], and use the local copy
after rcu_read_unlock().  Also add missing NULL checks for arvif,
arvif->ar and the link bss_conf, matching the loop that follows.

-How discovered: manual code inspection of ath12k_mac_op_vif_cfg_changed()
 during an audit of RCU lifetime handling in the ath12k driver,
 with LLM assistance.
-Triggered: no.  This is a theoretical issue found by static code
 analysis; it is not known to have been triggered at runtime.  No KASAN
 report, kernel log or reproducer is available, and the patch was not
 built or runtime tested.

Fixes: ead6d41116b8 ("wifi: ath12k: make assoc link associate first")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d..063b274a7ae8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4604,6 +4604,7 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 	struct ieee80211_sta *sta;
 	struct ath12k_sta *ahsta;
 	struct ath12k *ar;
+	u8 assoc_link_id;
 	u8 link_id;
 
 	lockdep_assert_wiphy(hw->wiphy);
@@ -4629,15 +4630,36 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 			}
 
 			ahsta = ath12k_sta_to_ahsta(sta);
+			assoc_link_id = ahsta->assoc_link_id;
+			if (assoc_link_id >= IEEE80211_MLD_MAX_NUM_LINKS) {
+				rcu_read_unlock();
+				ath12k_hw_warn(ahvif->ah,
+					       "invalid assoc link id %u\n",
+					       assoc_link_id);
+				return;
+			}
 			arvif = wiphy_dereference(hw->wiphy,
-						  ahvif->link[ahsta->assoc_link_id]);
+						  ahvif->link[assoc_link_id]);
 			rcu_read_unlock();
 
+			if (!arvif || !arvif->ar) {
+				ath12k_hw_warn(ahvif->ah,
+					       "failed to find assoc link vif for link %u\n",
+					       assoc_link_id);
+				return;
+			}
+
 			ar = arvif->ar;
 			/* there is no reason for which an assoc link's
 			 * bss info does not exist
 			 */
 			info = ath12k_mac_get_link_bss_conf(arvif);
+			if (!info) {
+				ath12k_hw_warn(ahvif->ah,
+					       "failed to get bss info for assoc link %u\n",
+					       assoc_link_id);
+				return;
+			}
 			if (ath12k_dp_arch_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
 						      &ahvif->dp_vif,
 						      vif->cfg.ap_addr)) {
@@ -4648,7 +4670,7 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 			ath12k_bss_assoc(ar, arvif, info);
 
 			/* exclude assoc link as it is done above */
-			links &= ~BIT(ahsta->assoc_link_id);
+			links &= ~BIT(assoc_link_id);
 		}
 
 		for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
-- 
2.34.1

