Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840973;
	b=ni+4sJOPGoRAXagp+Kwo4DsEqmv70RAV8C31fx55W7qoxuRAWWbiFrix4AwXZjazXXaS
	 svqhQY3L+wzun87fpw75um6FsParNwmQ2AWfOcGndybIIlkeh+7y153vTka3smfWzV/Ju
	 kGS9VPRCf6eqlLIoaowlsd/PdJxpJjXSXUSZaF44h9pRCXXxwzNqAvJS8TR7Ga0bd3hLa
	 sNpzld75myV4gp0zoBOzyP1/efeGcml+67VKD4RgAmf5+yaQZ3kVzjxNov0uaVlV/rUVc
	 pFnIdnQdMgQfEaFYb88v+OcvHCWSgE9NuGEVxCuUQGIdoavI7pGXz1pROULD0mNxytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840973;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LJeMgXGax0X48I6iedPztfZn9/5AWf3aBMQmVrNSJ2M=;
	b=QkdsJ3T/lBUHDc6arExRBKMCEJ7sSU57UFmnuIJFLhZjSt9bBeXpvr520G4Ku7stKUdr
	 SdrVTMBdzwDX8/2YQg8uoSFtH0c8igmiM4SnqpC7zBk7UuTeb7SgITh5HNBhyd3bugzjr
	 XyyncszLWUqW5rTPKoPuUuhIUvqK525ggLM2XhfJ7hnWPm0AexmDAjqhjmoJJWIH6LtbC
	 ZLtTO0KOs1gUHivHwJLjr++hPEyGEKmggxZI7vjY51LkwkUIfRyTazS9P9VtscrX/RAnq
	 HCRIZlvdk9AGpwbjRgAQDDccXaPKwvQXKVTlR3jUgcpRWjJmriM63rck3260O1Wbkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aT+Dq5iL;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CD6606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 08:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aT+Dq5iL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797840967; bh=LJeMgXGax0X48I6iedPztfZn9/5AWf3aBMQmVrNSJ2M=;
	h=From:To:Cc:Subject:Date;
	b=aT+Dq5iLYTQdGnWoG4vJS7NgA2T4IpxRu+7orB+sYNmTrs2TGqKAzYkWvehg9BxHF
	 SBKAt4M7bwbxQKg0OTMlOnuVmu7SaDgwOxogMPR2e6hJ+VkNIMnTEpP8FPt8Y+Nqh1
	 r7Sb3HDhWTbx50nNyqFjYhbmzcKwRjBQRAcQtXaA=
Received: from server36.. ([2001:da8:b000:6213:ed1f:401:9e6:bf4c])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 40516A23; Mon, 21 Dec 2026 16:16:05 +0800
X-QQ-mid: xmsmtpt1797840965tbbzuj9mb
Message-ID: <tencent_199D5B6209875CFAF89B6BDC8256BFE9E706@qq.com>
X-QQ-XMAILINFO: Mk/FYBttBrlYsp4lw2eNtavcQp2gL0khoZntlRC2MoI29vqqzw+v4MsGWPSHHj
	 4bYPptQwq4d6JZUAO000i2ijMap/1ZhzBcGwhCnWpfKZw4YIMcs97Ft+SAcbrw+ayQOBvvNM7OFl
	 D3pj0TfpqUyzKOUWBDgI81/8liFt5yEWkaftDRXnqfqhG5zva4jTETX2ZFAciFI+Ty22JTXmNYjp
	 jhQREuJSV4l3YxV/Isd6COcUpn2UlVVjmQG+NLEQNAobq69/3SrqLtghOZXAB8CbByF7zDoDekmP
	 eE87/H4uRJ39TYuOCbG+jjM1MFb9tnGKAAn+MeT6hjZ/BXV80Q/Oe2lCBQ3gGsutocHQ/+74pZnQ
	 EUvsQmOICBkls4nvUQeyX9D8QGtBpJYezXpyeFsQEOQqCw9kvmFEQLrWXqaqxB5QFDm50HgkJVzV
	 g14xfe7/O3Ru3GHhnIyWSQsjJBWFYmDE5sgjymPRQkLrSSrQTtZibf+GQGJ46Y8wSAsEvjTzsz86
	 XNZnZMenS2WWZ+JnPwciH9iiPZIGTlN+Bo451zogY4l4EIe9WUpwxVj7fYmde0SXzv89ntGEF8Vb
	 AukPT6Gtvc4JhUhC7KgL50xSoO4WyiVVHS0jLl/ToctobP22Xg2WES0IZU9ljV9Tf9f9aFu1BwSk
	 d4YVtyVET4wbPK+XVAjRJYRg8Dx02+qUjz50j/WDPIuZA8kv7fbDc0WcigorQudIrvjI2kLtxLmD
	 HJBDPbSXeJhH1Un0sEoqtJdgO8ifxmbGGydRNPkYHeXjjogvD79CyZ8+ldVRS3Uc1kpPItC3qbuM
	 adqAslh7zIvo3LRuToagoX1QUrgFeXpxwiSh50Dd36m/Z2AlcwIOvUS1vgLQZdpQY5O+xHR33krf
	 Oi/WxpDsNvGeeOL4jq7wq3Qh7knXFfaDcRfiVyVnKm3iLRGiG1YYQkHrsmqyunnTG2TkHNDwP7qX
	 OvrAJbP/PaDaU1VofYunleYYKhJt8CLLNadFK39komubZNX/9xj4JGeUwf8OWoWek5qV0j3gK204
	 tvkSeJWGFcL0TdKrwQe5yfjGp1mVJhnRgTBLSzYcmUN+f7zTK5HLOsjP6Go8JLta2WOojc7yZrg7
	 rRxs0TZwtOwcfU8VuZIPgSr1jFcg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Syh-Xiong <1850029304@qq.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH v2] wifi: rtw88: Fix a time-of-check-to-time-of-use (TOCTOU) bug in rtw_bf_assoc()
Date: Mon, 21 Dec 2026 16:16:02 +0800
X-OQ-MSGID: <20261221081602.4855-1-1850029304@qq.com>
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

The sta's vht_cap should be protected by RCU, and the
commit 8a1e2fd8e2da ("wifi: rtw88: Move register access from rtw_bf_assoc()
outside the RCU") reduces RCU region because USB/SDIO may sleep during IO.
Make a local copy to resolve issues.

Fixes: 8a1e2fd8e2da ("wifi: rtw88: Move register access from rtw_bf_assoc() outside the RCU")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
Changes in v2:
 - Replace vht_cap_info with vht_cap.
---
 drivers/net/wireless/realtek/rtw88/bf.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw88/bf.c b/drivers/net/wireless/realtek/rtw88/bf.c
index 7313ecc5c82a..91ff6e0ec5a1 100644
--- a/drivers/net/wireless/realtek/rtw88/bf.c
+++ b/drivers/net/wireless/realtek/rtw88/bf.c
@@ -36,9 +36,9 @@ void rtw_bf_assoc(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 	struct rtw_bfee *bfee = &rtwvif->bfee;
 	struct rtw_bf_info *bfinfo = &rtwdev->bf_info;
 	struct ieee80211_sta *sta;
-	struct ieee80211_sta_vht_cap *vht_cap;
 	struct ieee80211_sta_vht_cap *ic_vht_cap;
 	const u8 *bssid = bss_conf->bssid;
+	u32 vht_cap;
 	u32 sound_dim;
 	u8 i;
 
@@ -56,13 +56,14 @@ void rtw_bf_assoc(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 		return;
 	}
 
-	ic_vht_cap = &hw->wiphy->bands[NL80211_BAND_5GHZ]->vht_cap;
-	vht_cap = &sta->deflink.vht_cap;
+	vht_cap = sta->deflink.vht_cap.cap;
 
 	rcu_read_unlock();
 
+	ic_vht_cap = &hw->wiphy->bands[NL80211_BAND_5GHZ]->vht_cap;
+
 	if ((ic_vht_cap->cap & IEEE80211_VHT_CAP_MU_BEAMFORMEE_CAPABLE) &&
-	    (vht_cap->cap & IEEE80211_VHT_CAP_MU_BEAMFORMER_CAPABLE)) {
+	    (vht_cap & IEEE80211_VHT_CAP_MU_BEAMFORMER_CAPABLE)) {
 		if (bfinfo->bfer_mu_cnt >= chip->bfer_mu_max_num) {
 			rtw_dbg(rtwdev, RTW_DBG_BF, "mu bfer number over limit\n");
 			return;
@@ -76,13 +77,13 @@ void rtw_bf_assoc(struct rtw_dev *rtwdev, struct ieee80211_vif *vif,
 
 		rtw_chip_config_bfee(rtwdev, rtwvif, bfee, true);
 	} else if ((ic_vht_cap->cap & IEEE80211_VHT_CAP_SU_BEAMFORMEE_CAPABLE) &&
-		   (vht_cap->cap & IEEE80211_VHT_CAP_SU_BEAMFORMER_CAPABLE)) {
+		   (vht_cap & IEEE80211_VHT_CAP_SU_BEAMFORMER_CAPABLE)) {
 		if (bfinfo->bfer_su_cnt >= chip->bfer_su_max_num) {
 			rtw_dbg(rtwdev, RTW_DBG_BF, "su bfer number over limit\n");
 			return;
 		}
 
-		sound_dim = vht_cap->cap &
+		sound_dim = vht_cap &
 			    IEEE80211_VHT_CAP_SOUNDING_DIMENSIONS_MASK;
 		sound_dim >>= IEEE80211_VHT_CAP_SOUNDING_DIMENSIONS_SHIFT;
 
-- 
2.34.1

