Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820721;
	b=mk81D5p1SZT992VX65ozSy/Lb0mnQ7unsrLmNO9PO4RRKRwGo+NkwTvFNxchW2WCiqaL
	 MW2iT0Run0X0DQAdOvsSD3eW+Gc9AZIKeuqfaoSz7E2AbuS2TW3+YwRqu54CYfZ8L0hT+
	 i4i3cGxu60tgGsuf0U9cXbt1gZX86XXSey5P8FptXetsAWmKIxmMpME5TtbseqmNVh8G5
	 sD6ViDuE8syyuZfMXvbBVQq3vyAjhjwQlbTyioBrDUvaT5FOpD2zRAKUQhzZIDVKRZZZ3
	 luRnAYRpOX2koe6p+VTYvqkitqK2ES11mJsg1BqXHsqeiwgQPPUClbudbizO9BD64cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820721;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+dgRLni5VST3deuJy6+RUpO0eAuwJi9UjREaJYtKDmI=;
	b=jUwY/mdXW2WC0qBzGL22YA+cKZFi/boPWXNCBCJbgahH4LMFW7HMEsLMjaAbrtR7Rs/W
	 6PrLYYbhlFBqsUUz+2GGLh/pHsyNSPPIqy8HnIVX+c3+rf37MvSYcOUcZaPDzvUjxAUoO
	 0L7exmMgWFhUUQYeqZUoy0ACBLyDOuVIAplu8wERNaa40Q74LJLjCpDDbHEJy8zuUCaQv
	 rps1DXfyVJYjdOQKo+kwITyw7tRUB1ERn85j15SXd+qZLYQ1wGwoqO9t5MYpOFj38YRg+
	 Yu/h1EZdu6pFthU2SqqORA4fVEZWpnN3UMxMH9tlnxvTnKuhf3dwwS8yOnB2x5Mph5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MMLDA+Me;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BAE606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 02:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MMLDA+Me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797820716; bh=+dgRLni5VST3deuJy6+RUpO0eAuwJi9UjREaJYtKDmI=;
	h=From:To:Cc:Subject:Date;
	b=MMLDA+MehRX8XjLdO5B0vEHQN9sKeWF3SixB2/4sAle5j0YOoVj466pSBwWNch0PN
	 Lv7KRYqC91Tzj/lxtsN55pvMZZfAFwyUT4tClakH/mpGv7gsaNDqFgdXUW5z6fqiJT
	 h2KfdjTLWTYw96wIWD+16Ig9avshYm0v/niSj9pU=
Received: from server36.. ([2001:da8:b000:6213:ed1f:401:9e6:bf4c])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 9A20D6C1; Mon, 21 Dec 2026 10:38:34 +0800
X-QQ-mid: xmsmtpt1797820714txa5zdizp
Message-ID: <tencent_967E9CCF15B7E41229399F713157A305E007@qq.com>
X-QQ-XMAILINFO: Nx5J06Esz7r7+ETGgmKiyUPiCEAlu7+s/L5d+ZlCiLv8HEUesCwdzTOcaMIK8n
	 FNjSrWhkOvlB8St11JBQJPJ7u3b56/6wwse4dFnKFdFsi1ikmrcvLzEyq3rCVOsUN0p4TJhZCgWl
	 Xr4CplLKWgvuX4eDLlfJ6vGpNXsuzwJjAwN3N6NDXGEwO3hD10dYewcSHnqsJAlaAjLutvbY/+d6
	 +hcJ1J0hsLeYdHmWOQ5FgltS05gHdfRy+xtHJ4qlw+BGIzD1y4iZVNlx6PsFeKsOCz/dr/SPIvom
	 SM+rt3nC/KffyQnMJzoRiPQ7ploumtULNaZkm9mpb/CuOXhsScAnS/CQ9Axt7TDKCSbbHt3KrMky
	 FAS+DgfzSNJXtQ3ZWhtwdlPl9po1w97PVOvCQUwZTmyPFNW4mTG9O0vyfU1ZAu5jsuuexpQF8uKH
	 eT8iWsA67BDVJdI1kR+PP1C6Nv5COYWulxeOHnvYD/YItVzxq7PtSacxY1cQ/9xPWoBQS283Id1M
	 XkNU9Fz1LFKmjCbhI55nDulYWj9kDVfJ6gYY5Zg7K6Hd81V6q7Z0cVEoNDB6Cv2Pq1Dg2Z2/lbn4
	 4CQJX9Tq9ME6DJeJjXkNvaHRDDQC2n93FUKaI4EpAther1TpriTqdIopeK0/HXndckr688YG4Rl7
	 NgK013ZL7JTG4Pfy6HrZSELi3AFenRAXv0CCs3XHy6S9R4xLQOjlAV1iV9LVfRIFF+dUOpfo+/DI
	 D92J9Z4gkuEro2y1RPdIOLp1uv5u8IAe0M5OQ0YK5PuoJs6Zl0pSaBoAeOMMzgrt77l9rpiTfC8r
	 5u8FKP2m+2fbb1Dj8iixxnjREWYxdovwmApLoi+fu2Pk9MJw83MwUpaZFFH2/1OQUEBfCgfARYt/
	 /FXy7nw9kX+pS1vdFnBiEgxz1nAbvDcy3jDKUP10yEWJc4w4fJ5pAOEjH64oAUbkMJL2XY6541YW
	 vEHr53GwV1wIdBqeO5TDgyV4/WsOyM4swmJ/KU5jTXRKweAAvi2/2o5Hlem7WvXGirA5b2vIsh2Q
	 08KD7g/u0EPmOgD8lKMiSo2LXSn2k3zPH34OiTfMvEbnuf++F3ZKg9HnZ3fOqb6r2JmkRLbQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Syh-Xiong <1850029304@qq.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: rtw88: Fix TOCTOU in rtw_bf_assoc()
Date: Mon, 21 Dec 2026 10:38:32 +0800
X-OQ-MSGID: <20261221023832.3783900-1-1850029304@qq.com>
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

rtw_bf_assoc() looks up the station entry with ieee80211_find_sta()
under rcu_read_lock(), saves a pointer to the station's
deflink.vht_cap, and then drops the RCU read lock before dereferencing
vht_cap->cap. The station entry is RCU-protected and can be removed
and freed concurrently, for example when the peer deauthenticates.
There is therefore a time-of-check-to-time-of-use (TOCTOU) window
between finding the station under RCU and reading its VHT capabilities
after rcu_read_unlock(): the later access can be a use-after-free.

Fix this by copying the VHT capability field into a local variable
while still inside the RCU read-side critical section, and using the
local copy for the beamformer capability checks and the sounding
dimension calculation after unlocking. This keeps the register
accesses in rtw_chip_config_bfee() outside RCU, preserving the fix for
sleeping USB/SDIO register access.

Fixes: 8a1e2fd8e2da ("wifi: rtw88: Move register access from rtw_bf_assoc() outside the RCU")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/wireless/realtek/rtw88/bf.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/bf.c b/drivers/net/wireless/realtek/rtw88/bf.c
index 7313ecc5c82a..4452e903d301 100644
--- a/drivers/net/wireless/realtek/rtw88/bf.c
+++ b/drivers/net/wireless/realtek/rtw88/bf.c
@@ -36,9 +36,9 @@ void rtw_bf_assoc(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 	struct rtw_bfee *bfee = &rtwvif->bfee;
 	struct rtw_bf_info *bfinfo = &rtwdev->bf_info;
 	struct ieee80211_sta *sta;
-	struct ieee80211_sta_vht_cap *vht_cap;
 	struct ieee80211_sta_vht_cap *ic_vht_cap;
 	const u8 *bssid = bss_conf->bssid;
+	u32 vht_cap_info;
 	u32 sound_dim;
 	u8 i;
 
@@ -56,13 +56,14 @@ void rtw_bf_assoc(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 		return;
 	}
 
-	ic_vht_cap = &hw->wiphy->bands[NL80211_BAND_5GHZ]->vht_cap;
-	vht_cap = &sta->deflink.vht_cap;
+	vht_cap_info = sta->deflink.vht_cap.cap;
 
 	rcu_read_unlock();
 
+	ic_vht_cap = &hw->wiphy->bands[NL80211_BAND_5GHZ]->vht_cap;
+
 	if ((ic_vht_cap->cap & IEEE80211_VHT_CAP_MU_BEAMFORMEE_CAPABLE) &&
-	    (vht_cap->cap & IEEE80211_VHT_CAP_MU_BEAMFORMER_CAPABLE)) {
+	    (vht_cap_info & IEEE80211_VHT_CAP_MU_BEAMFORMER_CAPABLE)) {
 		if (bfinfo->bfer_mu_cnt >= chip->bfer_mu_max_num) {
 			rtw_dbg(rtwdev, RTW_DBG_BF, "mu bfer number over limit\n");
 			return;
@@ -76,13 +77,13 @@ void rtw_bf_assoc(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 
 		rtw_chip_config_bfee(rtwdev, rtwvif, bfee, true);
 	} else if ((ic_vht_cap->cap & IEEE80211_VHT_CAP_SU_BEAMFORMEE_CAPABLE) &&
-		   (vht_cap->cap & IEEE80211_VHT_CAP_SU_BEAMFORMER_CAPABLE)) {
+		   (vht_cap_info & IEEE80211_VHT_CAP_SU_BEAMFORMER_CAPABLE)) {
 		if (bfinfo->bfer_su_cnt >= chip->bfer_su_max_num) {
 			rtw_dbg(rtwdev, RTW_DBG_BF, "su bfer number over limit\n");
 			return;
 		}
 
-		sound_dim = vht_cap->cap &
+		sound_dim = vht_cap_info &
 			    IEEE80211_VHT_CAP_SOUNDING_DIMENSIONS_MASK;
 		sound_dim >>= IEEE80211_VHT_CAP_SOUNDING_DIMENSIONS_SHIFT;
 
-- 
2.34.1

