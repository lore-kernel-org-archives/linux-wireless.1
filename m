Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908726;
	b=V+RB6JNOuL7qS/qbNnkTki6ZyPKeIYyjrCJpqGKVJ9e8m9xdmPGCOVauCcDoDPcuIfST
	 l7onQodw26o+8kqz5c9qO/CJyLEnqSbVxz5uRSw3klpLTKcpfshbmY/gr1NWTvUZDrKIJ
	 PQgVSeqL600ILoY8Y4iSYMFL6YT3q1qRSOW4jkAzugHl1D+FjcOCEaeW1GpVw3hdbwquV
	 KQAUNPRQYn1p0W74FyywlbukMocIHpGeRMW3WN7r5QLK3hpzVu8zNx7goywU95kCaGm/8
	 Rfob7giGsxGhw8F5mXYX3hXm/+uH0UhHV12ySr1eUXlZutDckgtYqg5ygtSZaTUclEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
	b=c/aH7+kmx3qBXSULudKlAz4lp/2sBfZggGRWDhpjmnPqhOdgVXlC8dif2njkMLguUGiG
	 77jkb6xeiQKrb2MaArjduu/mcI2uM3ESt0aa1VYi64waH+VuWCXrM8AyYWJX/M1DlV+kN
	 plIrYNNmHe8P2ru27+zTRLIRw2vlo6vpnDsaZt/GnegmMw0bmk9tIs6bURQPiFV1q8Jpr
	 6jJzqK6mkV4rpMLnBnqCvhPOXzZ+0IYsCkN9hc/z8ecVuIZzjU3m5OLZ8WE4Et4cNMsAo
	 pRyk2ZR3YkZtQ8ETYcy3ojdFszXj5N0NKQ8cw/t7YWWPSHJ+I8NJ9j+bxparAGmvacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3j4ffQN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE4D606A321
	for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 23:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE4D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3j4ffQN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so5431067f8f.2
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 15:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908724; x=1796513524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
        b=V3j4ffQN0Q234e14Rzb16gyl5/qSDAEFfgHHgTCnYYLcp8gBxY6cBYs4ERWT00NObJ
         G+eSdIxwNeNZ9eZH+867gOpv4Juisw3GookkH5ftc6FjA5V5NxiKMxuaA7mSRPW05OMb
         Pd7KawFY9IpR314AbBr16uskHps3j7Uabd7fmcOtpB9ecaFTYlMrMjqSEGS67QEs2TNd
         76PlFhuQbzPcGURN2MvIB2JSdOKllKzubTy7dqD9EHFwXNj1AUAAACQpffehRVkOPuja
         Vvnc0hpVAfJRwlbzYFQtNCX0xNVHDEkDaAU6FFhTmzHz3iCsT5wD7QV5Ckti/na9jUfB
         Cicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908724; x=1796513524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggv2Qi+HXuuuJJl3nV88qdfs5JqOReglAjB9p0WG8wA=;
        b=kgYzaGzLZ4blBgEWttdxXBXSuxNnSsmlpW/okVge17mffWHskTG223aOChBEZJDDtK
         HXTto+KZkohK+nnR/7MT3oldJ3nuHyoXxE0V8MK8rRerlfq6qDZ7P3kIJgix+ldAIwxw
         ZMFiIEpruFiOffwGFsZOnPfF8MQMlv714qhprD7UpKJrxO9145L22U/LzhtXKRKw3s1p
         FvjzjQxgY1KTZhR36lMmN+e8VL9RJ4ua9rg/jIcPR+2crmYbgZte+vFULVuJUyYebeD5
         4J9azoVSmhni/a38PuIIpeQUVP50zpeUrTXHdB7m3ipFgTFXwrXXLNnTmILzZBT+Rz8g
         4DLg==
X-Forwarded-Encrypted: i=1; AL+hErEaMQ9w+eUTOsWECyCObK7UXTBs0CMxWK4Cow61ARX9WIOIxpt7ysK/94L3Ak9n0l2L4A831VSpk4X4L809IA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kiV3N4Ef9j//PpY8Whl9zWC2rJTIOh8iBTRXObsmKIxXBdxlG
	5Wgwph12hXISOgKjjc/7mbgKcP0zRjPfsE4zsA2B2n6QnQQKiKHGU6zC
X-Gm-Gg: AZFdTZfPj1gY+mpZ1IevXNEZfk/BHmMGVRcTajtjLs4ZECsQW1LoMGNLH5V2OT9ddWw
	/tJew9KUS1igqQtbFffsS18YkT02DQfrpfKisLX+2rdxEqxnN5XVrNjm2iZK5xdn13XirkXVpw6
	TAW1PGwQQQjf+ONOc7XyXTRckFpBbgQ9CMSd77pzjCs4pxg+6TgopvZzCLQNcIzB3HDLpoPDFVQ
	njXPnClqOzMNdpIiWo+3R90Yk95HPHc8A1YX9W1aOP91bGYRbbzsIz2mt5ItJWHjttSNYDRrEal
	GuAeWib7sbteib/e0HO/4zR/bA5kBIAA2Xp3AYMbSTYrZL1jRL/tA0lZnCPNS8rb52PzSu4fqTi
	wXGnr1qDjZ2s8b9Q2Qq8ZYzbwBrJsq+X+KRkUpzv24ECX8EZwu63IYDczPJNesU9dIcO6BLnAiW
	CSfClygSgkR3gnvAZNaucVxSoCz5oFFyS9p9rpArhJbLErUPvzJFsyi2lLJIka7Md1WDE2ORkHg
	G3Q+YmAgYOknDy6eH8YtlEzFY3SgxMqQFs2CGT+U+FIsgykbhgZFy8W5l51B+gH3Y8PCKUrKfB5
	jqeSRfWJPAcJ+Nw6y7qjemQQUBHeIaOQC2pIKCQpTyn0cMJMsbP9DEVa9tOu6UJ2b3o0PNUASrk
	=
X-Received: by 2002:a05:6000:4616:b0:48d:e61d:68da with SMTP id ffacd0b85a97d-4abb3678783mr48359635f8f.20.1795908724404;
        Sat, 28 Nov 2026 15:32:04 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:32:04 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 2/3] wifi: wcn36xx: track WoWLAN GTK offload validity and skip with MFP
Date: Sun, 29 Nov 2026 02:31:56 +0300
Message-ID: <20261128233157.966718-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128233157.966718-1-vlwwwwww@gmail.com>
References: <20261128233157.966718-1-vlwwwwww@gmail.com>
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

wcn36xx_set_rekey_data() sets vif_priv->rekey_data.valid = true, but
the flag is never cleared on disconnect or checked in wcn36xx_suspend()
and wcn36xx_resume(). As a result, firmware GTK offload is enabled even
on open networks or with stale KEK/KCK data from a previous association.

Check vif_priv->rekey_data.valid before enabling/disabling GTK offload
during suspend/resume, and clear it on disassociation/BSSID teardown.
Additionally, skip enabling firmware GTK offload when MFP is active
(sta->mfp), as BIP/IGTK is handled in software by mac80211 and older
WCNSS firmware cannot safely offload SAE or IGTK rekeying; waking the
host on group rekey frames lets wpa_supplicant and mac80211 update both
GTK and IGTK consistently.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 35 +++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index ad8a4bd91..f7e0a4aa8 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -835,6 +835,7 @@ static void wcn36xx_bss_info_changed(struct ieee80211_hw *hw,
 					       bss_conf->bssid, false);
 		} else {
 			vif_priv->is_joining = false;
+			vif_priv->rekey_data.valid = false;
 			wcn36xx_smd_delete_bss(wcn, vif);
 			wcn36xx_smd_set_link_st(wcn, bss_conf->bssid, vif->addr,
 						WCN36XX_HAL_LINK_IDLE_STATE);
@@ -906,6 +907,7 @@ static void wcn36xx_bss_info_changed(struct ieee80211_hw *hw,
 				    vif->addr,
 				    vif->cfg.aid);
 			vif_priv->sta_assoc = false;
+			vif_priv->rekey_data.valid = false;
 			wcn36xx_smd_set_link_st(wcn,
 						bss_conf->bssid,
 						vif->addr,
@@ -1102,15 +1104,19 @@ static int wcn36xx_suspend(struct ieee80211_hw *hw, struct cfg80211_wowlan *wow)
 
 	vif = wcn36xx_get_first_assoc_vif(wcn);
 	if (vif) {
+		struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+
 		ret = wcn36xx_smd_arp_offload(wcn, vif, true);
 		if (ret)
 			goto out;
 		ret = wcn36xx_smd_ipv6_ns_offload(wcn, vif, true);
 		if (ret)
 			goto out;
-		ret = wcn36xx_smd_gtk_offload(wcn, vif, true);
-		if (ret)
-			goto out;
+		if (vif_priv->rekey_data.valid) {
+			ret = wcn36xx_smd_gtk_offload(wcn, vif, true);
+			if (ret)
+				goto out;
+		}
 		ret = wcn36xx_smd_set_power_params(wcn, true);
 		if (ret)
 			goto out;
@@ -1138,10 +1144,14 @@ static int wcn36xx_resume(struct ieee80211_hw *hw)
 	mutex_lock(&wcn->conf_mutex);
 	vif = wcn36xx_get_first_assoc_vif(wcn);
 	if (vif) {
+		struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+
 		wcn36xx_smd_host_resume(wcn);
 		wcn36xx_smd_set_power_params(wcn, false);
-		wcn36xx_smd_gtk_offload_get_info(wcn, vif);
-		wcn36xx_smd_gtk_offload(wcn, vif, false);
+		if (vif_priv->rekey_data.valid) {
+			wcn36xx_smd_gtk_offload_get_info(wcn, vif);
+			wcn36xx_smd_gtk_offload(wcn, vif, false);
+		}
 		wcn36xx_smd_ipv6_ns_offload(wcn, vif, false);
 		wcn36xx_smd_arp_offload(wcn, vif, false);
 	}
@@ -1160,15 +1170,30 @@ static void wcn36xx_set_rekey_data(struct ieee80211_hw *hw,
 {
 	struct wcn36xx *wcn = hw->priv;
 	struct wcn36xx_vif *vif_priv = wcn36xx_vif_to_priv(vif);
+	struct ieee80211_sta *sta;
 
 	mutex_lock(&wcn->conf_mutex);
 
+	/*
+	 * With MFP active, BIP/IGTK is handled in software by mac80211 and
+	 * firmware GTK offload cannot safely handle SAE/IGTK rekeying.
+	 */
+	rcu_read_lock();
+	sta = ieee80211_find_sta(vif, vif->bss_conf.bssid);
+	if (sta && sta->mfp) {
+		rcu_read_unlock();
+		vif_priv->rekey_data.valid = false;
+		goto out;
+	}
+	rcu_read_unlock();
+
 	memcpy(vif_priv->rekey_data.kek, data->kek, NL80211_KEK_LEN);
 	memcpy(vif_priv->rekey_data.kck, data->kck, NL80211_KCK_LEN);
 	vif_priv->rekey_data.replay_ctr =
 		cpu_to_le64(be64_to_cpup((__be64 *)data->replay_ctr));
 	vif_priv->rekey_data.valid = true;
 
+out:
 	mutex_unlock(&wcn->conf_mutex);
 }
 
-- 
2.43.0

