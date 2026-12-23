Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016693;
	b=ajuEoZGN79NyU3ZLJQz5Sbod41y1GAJaZuLK/JAeESIwSFMNfVcLGdK4QhvpWHbFU3bi
	 VaTXNJqp9e4RT8VK3w6cCdGjLIbQVGGgmus4iob6wZ+3FCX2Hu72QhsNWdG/MPlc/DkoW
	 NKEAWOp0S5O+qhzk/kuhQkP8+u0fjb8+yEhzRktabtNU9cqbuL/U/84/Iopjd5ER2MPHE
	 WM/PbeMYqbWIkJ/BjjXHkuqKEx12wBVWNFVfoSP6zMwehbBI9mkNQuzu+YzinbZaIQI9z
	 2D3152fQJRuPPZ1UAB/E/y/NKVuk56bh3NEFzV134K9pAIEFAVFiWFxwCQA5KqVoFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016693;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Bz0RvKMUQuHkvGL8YASLI+NEz2JqPnb5xk7/Nxr03Z0=;
	b=sGz8kfdRu/BgSY8P4GNV8Rkpabpq3666woSVkLb2hJmPUMtWEpS3vydIuWCG+6APAfnI
	 B4064QI//Ofu80TLpbmeT+n7EpLK3XtVr76m9LsDkxGXbz2GjAQmFBryuJFUTDPWksrXC
	 pChUksvXKsEAXrYUeYD+Sjd3rkg5JJqoccGsKzJEgMxH7y5KWj2dbzXE7bynbKHbbvzkQ
	 jSjo1+UvU6rFA/0IvKe5v9qj/g3y7ZNLu77SB8l8YKRtdG1RG7mIoOatxKCOinFVWMlVw
	 5+GD98YSzKwD+w/TH5wFMXOseKsuw05HAFwbEsquxAg5q5MQvBhYMBY3JebGeg/aGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M7fXj+9E;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0B4606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 09:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M7fXj+9E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798016687; bh=Bz0RvKMUQuHkvGL8YASLI+NEz2JqPnb5xk7/Nxr03Z0=;
	h=From:To:Cc:Subject:Date;
	b=M7fXj+9Ey1QiEYvqlDM1KajOr5aZ8veS2hJf4lDCP8ctGxBHaqkmgGTLmuUzg69dD
	 xpM9ZS7i36fWxAyGjoHUV3TkeD3n0Wb9Nms9x8MqPTU0Ml6+JXndBo3FhYImHLP9Mx
	 /JcfpxH0UXeZtzo+Zb165hz77y1HwIDg1xbgHZgc=
Received: from server36.. ([2001:da8:b000:6213:a00f:43e9:a344:9fa6])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 12D2EE24; Wed, 23 Dec 2026 17:04:45 +0800
X-QQ-mid: xmsmtpt1798016685ts4v8p6x9
Message-ID: <tencent_900FB8422E80F42B7F42B96597FCCAB18C0A@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznGpV041rEFFkbor/gyPwkeJ5XpSZINnWiwHJpCajLw1g5ekW4gh
	 inzxxy0uBCzFdADpZjEsj8Z6pUgh4s+Pqu5kc6UlSciMRpD/PB+5NSdUyxZRby7UxPV3+acJU3Cx
	 vrdjZpvma63vqFiJN/lVH9EGqO1WVOw6AlZwS7t0QAftWUQNxKfGTujVjMHWlg6EpIUPKxHhqYOQ
	 cGH+CVLQycafyT+BWG+Hu0pDOqt+ySNJY/vLkzMhrngWUpGN14KAlDdKNaf8j9skGyRQ5IxdWV8f
	 fhkZl2IsEQz948zFrg/eJUMH0huAEeQQ92IaD2m0KpAbjkRmFz7iLjEC7bgMcy10d6AN7tyKPnzB
	 f0VqBDb4KtWKviawmZs57e0qxY5/LBPP6WhVa/rOk1XKdf8mN8xyjM/PAuQpobvYS7bKv4idLEqo
	 5+NWFHimVzWUxKgoXZr4ASDMO3IAgqUlfTmzDAlP17Ec71XJH/g49xqO4WSUzH+HOSAKY5h8Cv3Y
	 +C+8yAm1JfOEOfb3HaL/xOZtM9wahU9BdWDnUGANYYbBYB5ijXwzpCh+5rNNntoW8p6ofame8Uhk
	 RhPrtVBcCQdoX35daQsF3CHNjRUI0tmAaE53ZtX4KhW7fLVumOHiUFLOaP/jixVm6rgQ7fljqtBF
	 WH6TXpqYfGKvm/E9NW5qyLT8HwQjvWhFn/+WnOkLJmqftaTVCZwxEPfU3hxMhtozIiELHLdXMjQF
	 EazxzfAnLlYfDf2KaB7PJwbgeLyeUXoaebfbV8AUlr4ot/VIUEUsk5cpNVyzCYVZ/6RvwhqqoT5N
	 BGzdbQtqmxypUA9ZGNYoApZmSoLd6jkGEtxrrsc1XV7dA69Wp99ADs5s/FJKkNgJ5Wm6m3tp2j60
	 kTw+dOP+XpbU1GEh7/ykdxggvXCFpDnHG89ZUHzg4e3BcDTSI77+WsxUr1+35KSCl34PJsMY43tn
	 irL7suY2A4qokaLwO+jLywsSOUmY5FeUOpS+qXQQzaL7JEfH3bv5G2w+lbO8f3epRUCIhYV6ch9m
	 h/XJc/XU6T9N1/IxpihhOJTf4pic0+aE6SKSTAYIB+HGHUfrfbyzjAkpr+mXBUAW6tFvR/mAxs4w
	 SwzFjRz4YpgFeukaw=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Syh-Xiong <1850029304@qq.com>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: ath12k: fix TOCTOU use-after-free in ath12k_bss_assoc()
Date: Wed, 23 Dec 2026 17:04:42 +0800
X-OQ-MSGID: <20261223090442.2399594-1-1850029304@qq.com>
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

ath12k_bss_assoc() has a time-of-check-to-time-of-use (TOCTOU) race on
the AP station and link station pointers.  ap_sta is obtained with
ieee80211_find_sta() under rcu_read_lock(), and ahsta, arsta and
link_sta are derived from it while holding the RCU read lock.  The RCU
read lock is then released before several sleeping WMI operations,
including ath12k_mac_peer_assoc(), which waits up to one second for the
peer assoc confirmation event and may wait additional time for peer
extended and MLO peer map events.

ieee80211_find_sta() only guarantees that the returned struct
ieee80211_sta pointer is valid while the RCU read lock is held.  After
rcu_read_unlock(), ath12k_bss_assoc() still dereferences
link_sta->ht_cap and link_sta->he_6ghz_capa when calling
ath12k_setup_peer_smps(), and reads ahsta->is_authorized.  A concurrent
station or link-station removal can free these objects before the use,
resulting in a use-after-free read and potentially feeding stale
capability data into the SMPS peer configuration.

Copy ht_cap, he_6ghz_capa and is_authorized into local variables while
still inside the RCU read-side critical section, mirroring the existing
he_cap handling, and use the local copies after rcu_read_unlock() so
that no station pointer obtained under RCU is dereferenced after the
RCU read lock is dropped.

How discovered: manual code inspection of ath12k_bss_assoc() during an
audit of RCU lifetime handling in the ath12k drivers, with LLM assistance.

Triggered: no.  The issue was found by code inspection and is not known
to have been triggered at runtime; no KASAN report, kernel log or
reproducer is available.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d..61607a94a2b2 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4070,7 +4070,10 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 	struct ath12k_link_sta *arsta;
 	struct ieee80211_sta *ap_sta;
 	struct ath12k_sta *ahsta;
+	struct ieee80211_sta_ht_cap ht_cap;
+	struct ieee80211_he_6ghz_capa he_6ghz_capa;
 	u32 hemode = 0;
+	bool is_authorized;
 	int ret;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
@@ -4112,6 +4115,10 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		return;
 	}
 
+	ht_cap = link_sta->ht_cap;
+	he_6ghz_capa = link_sta->he_6ghz_capa;
+	is_authorized = ahsta->is_authorized;
+
 	ret = ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, false);
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to prepare peer assoc for %pM: %d\n",
@@ -4155,7 +4162,7 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 	}
 
 	ret = ath12k_setup_peer_smps(ar, arvif, bss_conf->bssid,
-				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
+				     &ht_cap, &he_6ghz_capa);
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to setup peer SMPS for vdev %d: %d\n",
 			    arvif->vdev_id, ret);
@@ -4190,7 +4197,7 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		   arvif->vdev_id, bss_conf->bssid, vif->cfg.aid);
 
 	/* Authorize BSS Peer */
-	if (ahsta->is_authorized) {
+	if (is_authorized) {
 		ret = ath12k_wmi_set_peer_param(ar, arvif->bssid,
 						arvif->vdev_id,
 						WMI_PEER_AUTHORIZE,
-- 
2.34.1

