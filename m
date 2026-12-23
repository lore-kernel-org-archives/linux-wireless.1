Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011128;
	b=luLIXcjAsnNudR4/kYYDPgIVlAoTz+XHLBDHv/sQVtVAOd4K8Hcl1cDpLlioHaNADhvI
	 1NvxNuIzEC/qSvK416VrEVXMr2GCCe7bQ2fPJS8NaWtcfdA3Q+DiAABOPtXxf1+9TgYdu
	 no2TTlF7/PJUpLavsP6afVHs/yrSa1sqUwkXipBlP1eZy8MLlpn/EEDOKn065kGJie9UV
	 M+cH61w/mOuPDs6s1d3xTGByAcIHXBFF0pJWkTzQXkJDS/hZc6mRHNSERTcIh/okUHSoQ
	 5j09jACxPqvSBIoH/oa1InexLlSwmtvFvNhTuxyuUMQeS3SKPQZHsisHZ9GDEz340LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011128;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=c7ACChGP3bcxlqqNfVC9LrUHk0j/p4b/NZZTBbFojzI=;
	b=xTQMrfbS5H/CN+1EfseFczNmnljRU1+W+/DECSdq0guGpO/IFd3JNN7NZoqgf/VEU4yx
	 f80NhGl7hBLA6Z17TfQQDgXoEpMry1Iy2P8c3S725IFdnsMf4e3/4b6wNFbp4gcytMHYw
	 rMXQGNAM8uL44FWGDYWhEl6MZVvjpCnkdIS6klTAxUb5LN1ybp0yA8bzaVOrNQL7uZEKu
	 PiGrpuknYFd8bxLO13Dyn4tsSpv/A4c36bU30BGCTf9Hc8v0NuTzPM9rN6HdaIKBnlc8O
	 8yurEfXLpS8BX8cRCNOd7nyZzIyptJcZaUEXRs0TMlxCduNUuGUKkZo+jLHBOz2pTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Nk5hLbKw;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDAA606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BDAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Nk5hLbKw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798011117; bh=c7ACChGP3bcxlqqNfVC9LrUHk0j/p4b/NZZTBbFojzI=;
	h=From:To:Cc:Subject:Date;
	b=Nk5hLbKw5gxedkDvAIchHh93+7wUazhrfuYtQJNwuBB0osSjwiokpMtU6KXkSNAP4
	 mJybQKnnv4o6PMcFwTgHt2FJvq1saHsBzRAJAozMhZvcsmQRlaI/+34DCX6s+ngU+F
	 qOLJmxp+vKxAscmo+Uea+6x4xhPyMRpP41AwOl6w=
Received: from server36.. ([2001:da8:b000:6213:a00f:43e9:a344:9fa6])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 7F6A8862; Wed, 23 Dec 2026 15:31:54 +0800
X-QQ-mid: xmsmtpt1798011114tk8dz4vbm
Message-ID: <tencent_109D5C431648FB293F71DC604ADCE414C609@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25Gtq/EWKSesU27TN6Uhk8jCRK4E+JqoecyUaL8PocPbUuoVZ5iF/
	 //0rwm4MzaQzAEGESG6ij6Ce3/hLUJPw8Ad0NKCUKTuz57QuocDzDy8hSCMnZioVmhWPugj+PIWS
	 h2PP/KENLUGwPdnV3nUOhL+fg0yLoSbqlesN5s3JyxSLDpIPZg2HGzCuv1SI5lZT4GvVJtQjWmxq
	 aTcPKYUNZGnBB32JjlP2uAmPVuEuuKGPf5GrOuHoh4/RqnNOVOZKIo/qR5MVzVyve8yiDbjtH3DS
	 x68nM1RSkjWKV6/9e/9ml4hVoTTSRjBKKLAa9nRV/QRFHntx72cvp7K2iZmLOyA/0INMfNYblinI
	 ed41w+mU/gg7V+fZ1qw0JydexoZ5z7+BZZBnD+lLoXF5ve5Zb96QWeCtdG6tp1Tug3H3vOg17reE
	 vAM0U5EWstMc+doQ81qs0/+lZv+rSigM5sV3lkbjawoihRvJSHZ0GFTamSo3uBoHuwy6CeRElPjv
	 d7TIMxscVQTPUetwHUu13O32MDSJiOpjfIQTeiXIgJedKJ/iZTl5+OzDgNI1bhbRzJ91/tPnB96F
	 dB6MLvYvlMR0vjHje4mdaWPOi7AFO/RU6jfpzJULlk9HT/dbEVMAMpP2mRis07h/bP2OAgBONuQb
	 ty00jQL9NzbgHp/BxSuXMx1oFMS6pMpUH7eGaJWKxgekw34loil9esWVmqI25ykJfPWWmKdlCtlJ
	 lBOaFtiehX8R8UXi5cb+b0hETNZm0YK76/D6jjkJfEoMbX0AhJt0+FLxyzo6+90eKiT1x5oe5uQp
	 UCYbF+r0y0ONhjt1E1GBm7DDUS6xiwQSMtMbaygnaYveeK8/JYFG8X1qlXYqOFhJOL3Mkvq13tdp
	 FknE7kbbMwvv81gSvVFJiuHbbXM4ymExehtz6jANsuLkO81b2OuCdY0ubV5L8ndGZEGx6wHQgGnV
	 IxrH7wzPQ44blN4D6rjJgOq/0q+E/oShlfc+P8eYX/F56Jh6gDP+082cFdmTyfsXOJ6zdS1klsVT
	 wpZzQFHEhjVEVN16f5e2u1JoCF1b66mC93VCIyHtN5F26fWMTLUOJ31/WHuVxUdPQ1lAD5snq0tB
	 6uvg4k
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Syh-Xiong <1850029304@qq.com>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: ath11k: fix TOCTOU use-after-free of ap_sta in ath11k_bss_assoc()
Date: Wed, 23 Dec 2026 15:31:52 +0800
X-OQ-MSGID: <20261223073152.2284868-1-1850029304@qq.com>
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

ath11k_bss_assoc() has a time-of-check-to-time-of-use (TOCTOU) race on
the AP station pointer 'ap_sta'.  The pointer is obtained with
ieee80211_find_sta() while holding rcu_read_lock(), i.e. that is the
"check" phase where the station is looked up and assumed valid.  The
RCU read lock is then released, and the function performs several
sleeping operations (WMI command submission and a wait of up to one
second for the peer assoc confirmation) before dereferencing ap_sta
again in ath11k_setup_peer_smps(), which is the "use" phase.

ieee80211_find_sta() only guarantees that the returned struct
ieee80211_sta pointer is valid while the RCU read lock is held.  A
concurrent station removal between the check (under RCU) and the use
(after rcu_read_unlock()) can therefore free the station, so the later
dereference of ap_sta->deflink.ht_cap and ap_sta->deflink.he_6ghz_capa
is a use-after-free, and the capability values used for the SMPS
configuration may come from a reallocated object.

Close the TOCTOU window by copying ht_cap and he_6ghz_capa into local
variables during the RCU read section, mirroring the existing he_cap
copy, and use those local copies after rcu_read_unlock() so that ap_sta
is never dereferenced outside the RCU critical section where its
validity was checked.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcd..8afa91dc6668 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3118,6 +3118,8 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 	struct ath11k_peer *peer;
 	bool is_auth = false;
 	struct ieee80211_sta_he_cap  he_cap;
+	struct ieee80211_sta_ht_cap ht_cap;
+	u16 he_6ghz_capa;
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
@@ -3137,6 +3139,8 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 
 	/* he_cap here is updated at assoc success for sta mode only */
 	he_cap  = ap_sta->deflink.he_cap;
+	ht_cap = ap_sta->deflink.ht_cap;
+	he_6ghz_capa = le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa);
 
 	ath11k_peer_assoc_prepare(ar, vif, ap_sta, &peer_arg, false);
 
@@ -3164,8 +3168,7 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 	}
 
 	ret = ath11k_setup_peer_smps(ar, arvif, bss_conf->bssid,
-				     &ap_sta->deflink.ht_cap,
-				     le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa));
+				     &ht_cap, he_6ghz_capa);
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to setup peer SMPS for vdev %d: %d\n",
 			    arvif->vdev_id, ret);
-- 
2.34.1

