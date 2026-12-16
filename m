Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398860;
	b=rr3glQ1T/5TnFYIyJ5lf6rvYtf8dd0DzrPbHq73qxS0hfub4VhUGgx6zWh2JE0u2D21U
	 5rvXIC9amz/cEKlIO+onBcH4JfvrUwY/O+Hm4OE3RbJWnX9gEhAjvJCkcdWXKh8rNRuos
	 m6GegsYh2RWJS3tEWANHUjHShzeZEMMeKzPZmWXWI+Uf0rDwcVi43Me5YsfKhj2kj+lxy
	 7XJpFQLSEp0LpxQYIroTzXdxfNv0zXJOTljPkPiQP/srwsHODpp0m53es8Q1Vz5SKsncr
	 daiUd3tmhX4JeFCKrxpsZnZ6uReaOr5dNcm3EQFWVFlPG2ad2kzaXBuUB4u87aKelHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
	b=lFhQezbdVPQEqvfnOp/XgV3/iW0kwm2t9nfBiKVGd6kLR7kpX/NKh/Mu9UY0qoS3NfD4
	 fK9sFu7BdklVrSR/qd+yNq376FGxxR0uWhIYRnf5VzymjCmqgUacxEPh8/KefGX2CvtiT
	 gMr2EkXG/Q5zJKgQ6yrguzqRNObanoUmc2jN+BM4dAe8U9E9C4KmsQo9EEKd2kHly6vPR
	 BX3lNKYXgBDifnJGwanUevCH8nbon60TpXFbtqAtLufKPXpoecHDCYMyg7hIsaj2pBJcC
	 1JwPKI+CHwJbze5F8fVs4VwciCQTvQjO7OWLNs9psuyzztthEiZLWhTRyii8ybFTW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTd9eZr2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=heRzHhwm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BB160A2605
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BB160A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTd9eZr2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=heRzHhwm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bRkP3734245
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=icIlQdfMbXg
	sAg67/2dTmp4aB559jHh7yDfj2T/+42Y=; b=jTd9eZr22RH0ylVdBvJmlgBDKoI
	EfTPYJuhcH5T0r9M2h4yoLkZYnG11VLVR0h5oUD8VLXsJwCLzPQnz+tIH9wKKXGY
	PDhDTwVkuC0UFzciZEhpLkJwC2/79TBPRPzao87hOKaoV8v9y27ILtMojhkQK/F5
	6R4867tokjq8sSlZ2CO6MiuowXNrX+vqOZRZj7/+bihsp1KOfFOgkAMyCyO8Wv9B
	EvGKv1wPD8YK2OkC7u/oiUtadHjKg2tTrWeg2M/1LDTLvz8iAqUUyKSQTGqS4pho
	rVQWd6G25wG/0h1sieZtldBzIrPPNwyvUf1OVy9ClqYsWmtDDO4XUZmC7mw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yyb904-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:38 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1084787b3a.3
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398857; x=1798003657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=heRzHhwm6rYl7A51Xqpp1wyXWjAF9RcGaOdoFJlhIa1cnoBxt6w2a6lHeiXp4ZDHFn
         GBawDv1Y5uu8Fl4/agNZt9jzdDr/4RsjEKQAdtIwMzECRCCY0JBtM5RS3TMZJWAKAIuB
         sn3InilosNG9W+LMkNZi9RzKAm+pUIK/Rynw0s0FBcmY8ietHJodKBV9NbcuJrJbBZJ0
         bb7BcUyZXJIpexRU2d2MbxNh02TOxKiE5JBXTxPA0viWiscxpW5YVohHQbzUxlVYiQCb
         oJnhYQ5AQj+qMhCP1tg0Ro31/uweicbJ/nkYnO8YfuhxIpoLc9EGQs9tZdarzcsDE3XM
         EAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398857; x=1798003657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=oHP0IAtpZiZb+LH9s6VNzCWvWYyw4HY3ipaub5jsooB0ZeovUxJwsZfipRgbmeIu9W
         qn432rlPFnj6+5bVv2cMM9sqs+mbWbI8ERXiTKMKQCG82Uh1V6aw7weoCjg5eUKSO21a
         AqvY0CBzm5zyUlJRlinfM3pumxiIKmi9bzLHjQB1nUBi9Orv6/GU11V6GobjcJK84rJH
         lZotPb/b9NaEeydZeeTOOUUM1Js3LfOBpdXB57+UzZELKMf9BlkbONXOwgvd/eQgsJ7K
         2baqA0cMU1vTK7Yz1sqnQPP6OldkRGrfri7GOKpHF7pdtc679mMl31Qj6jQnDBCvBMGL
         bgbQ==
X-Gm-Message-State: AB4q+uH4/QPKcXHH38deUIeY6E+4YaBM89pz34lyQ3R5rITGRyXj9cr6
	p2Oo54lkqshZ77j3aKqzAs6lXkAXAbFNOpAA0Ji37LETZZyTG2tgY61g8r3vUDgjkI2kFsqWSd/
	s9sLpw3yyZpdE+RsNXHElBDsgGnAxwYGrdiPB72woo1R6HrMWR45M/Y6fhdVDaRiXLTpiGg==
X-Gm-Gg: AZFdTZcQeqikREnSVM2S6Ity/x+KM+emqjXRYIB0cGJ5v75csY/VK8AHm8hSkBnYnWr
	ZHLoJAZVyf+tpiYdzcgI945sbz5aVO20zAsBY75whldsqVkXgKUU3Yq8nkdvgSClye/rXHx0yV4
	YykI2/Tc+MU4H+M35H6rjeu+9YMLejgE7168GDTlTwhtH/zxuq6jEWEZ9CN9YLeHoRH0tobH3VO
	+XSwzZrOASbqKhKf+VcDHc/g0nhXT1HJ5nbLBplU5ftt91f4X1baG4hHGGxrlhDzmuqXd6Vgi6w
	0qfxt3IqEBPWGojjiO0+XhaYLjNDNFbcDpN5Kne62ljWpG5E1CZpd0gxdfDmZArDQMf9l3MWMrk
	6umTTXsjte8j/MhGTY9i2/xuqsD3pG07BXWDXfn6ISfvxizbp0Z/1P2YHHGjR2+M8LtPsNPGsfV
	/GA7tNIF14sjkyFyW0SAhbEQ5dbsL5UEKFMLBVS4gJXgaWS4w=
X-Received: by 2002:a05:6a21:329f:b0:424:6c15:5418 with SMTP id adf61e73a8af0-428301f58bcmr1484957637.24.1797398857259;
        Tue, 15 Dec 2026 21:27:37 -0800 (PST)
X-Received: by 2002:a05:6a21:329f:b0:424:6c15:5418 with SMTP id adf61e73a8af0-428301f58bcmr1484934637.24.1797398856638;
        Tue, 15 Dec 2026 21:27:36 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:36 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 6/7] wifi: ath11k: reject a second DFS AP on a different chandef
Date: Wed, 16 Dec 2026 13:27:17 +0800
Message-Id: <20261216052718.796129-7-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b22214a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Ex0ZyWzSmbX-Rv-65fUA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: kaKJdAFGqtX5zHHHkN467QgGXTm6tsGs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX6jqV9uE+7N64
 TjZ21jk1HIZzrwRgrcRfgBebuy7kdheKNF9FGmD3U9dBeoqsu8Bd7gWQH34UGDrdaYlzd1hripb
 x/p+fBMfczovwE+egCoS8cJSOLy1jXj8oYRjj3dgIKE4QiOmTZHa9g5LJq+fYAk7vVpvlF8ckEQ
 AL9lCAA+zyMOOTu4kEaoozWQD/kf13cFy5QoarVTZfDLwVgsJp645Jxi/54Q0O0KsmHVFdLfWjO
 sx6nuJcnp/GMuHPukvenuQK7TX51809qcj5pXlMQaLAo234qmrGObyqqakfbgyEKpW8UVxjLW2M
 027GiXVQhkK3wpsQrRxOJeMX2kc4H7ZErhUQ0viatK/zlnfC+e4s1gpiYdzTzvb8Jih25TQUnNT
 SlSFuTOq1icI8k52/lk5jbEG9MlLHeSFXB1s9c/26tN1OAWkSRgs3mQ1XI5ZCIRwAESl9zOf0pn
 2b+1O1caT5hEu6m9gfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX1Sif4+twY8mk
 iMgcylvHaFpUrtcTivnHSNiCgGy/mMS/puBob6Cp6bY8XMdyW4/t0lhJuEDL4bULIlRuHN7NW2R
 jUP5dg1LA7+wa80U2PuvAcrIJz9a2dE=
X-Proofpoint-GUID: kaKJdAFGqtX5zHHHkN467QgGXTm6tsGs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

Allowing APs on different channels also makes it possible to request two
different DFS channels on one radio. The hardware has a single radar
detector, so it cannot monitor both DFS channels concurrently.
Channel switches can create the same conflict, either in the requested
configuration or temporarily while the APs move to their new channels.

Allow DFS APs to share an operating channel context, but reject requests
that need radar detection on distinct DFS chandefs. Check the complete
proposed configuration, including APs that are not changing channels,
before disrupting running interfaces.

When changing DFS channels or bandwidth, release any conflicting old
DFS operating channel before enabling the new one. Keep ordinary
single-DFS-AP and AP+STA updates on their normal restart path.

If an update cannot be completed, report the failure rather than a
successful channel switch. Keep the driver's view of active interfaces
consistent with the firmware operations that actually succeeded.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 205 ++++++++++++++++++++++++--
 1 file changed, 189 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 2546112c7961..293f89e48e2a 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6761,6 +6761,92 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static bool ath11k_mac_is_dfs_chandef(struct ath11k *ar,
+				      const struct cfg80211_chan_def *chandef)
+{
+	if (!chandef || !chandef->chan || !cfg80211_chandef_valid(chandef))
+		return false;
+
+	return cfg80211_chandef_dfs_required(ar->hw->wiphy, chandef,
+					     NL80211_IFTYPE_AP) > 0;
+}
+
+static int ath11k_mac_validate_dfs_ap_concurrency(struct ath11k_vif *new_arvif,
+						  struct ieee80211_chanctx_conf *ctx)
+{
+	struct ath11k *ar = new_arvif->ar;
+	struct ath11k_vif *arvif;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (new_arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+	    !ath11k_mac_is_dfs_chandef(ar, &ctx->def))
+		return 0;
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		const struct cfg80211_chan_def *running_chandef;
+
+		if (arvif == new_arvif || !arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP)
+			continue;
+
+		running_chandef = &arvif->ap_chandef;
+
+		if (!ath11k_mac_is_dfs_chandef(ar, running_chandef))
+			continue;
+
+		if (cfg80211_chandef_identical(running_chandef, &ctx->def))
+			continue;
+
+		ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+			   "rejecting DFS AP vdev %d on a different chandef from vdev %d\n",
+			   new_arvif->vdev_id, arvif->vdev_id);
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static int
+ath11k_mac_validate_dfs_ap_batch(struct ath11k *ar,
+				 struct ieee80211_vif_chanctx_switch *vifs,
+				 int n_vifs)
+{
+	const struct cfg80211_chan_def *dfs_chandef = NULL;
+	const struct cfg80211_chan_def *chandef;
+	struct ath11k_vif *arvif;
+	int index;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->is_started || arvif->vdev_type != WMI_VDEV_TYPE_AP)
+			continue;
+
+		chandef = &arvif->ap_chandef;
+		for (index = 0; index < n_vifs; index++) {
+			if (vifs[index].vif == arvif->vif) {
+				chandef = &vifs[index].new_ctx->def;
+				break;
+			}
+		}
+
+		if (!ath11k_mac_is_dfs_chandef(ar, chandef))
+			continue;
+
+		if (dfs_chandef &&
+		    !cfg80211_chandef_identical(dfs_chandef, chandef)) {
+			ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
+				   "rejecting channel update with different DFS chandefs\n");
+			return -EOPNOTSUPP;
+		}
+
+		dfs_chandef = chandef;
+	}
+
+	return 0;
+}
+
 static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
 {
 	const struct cfg80211_chan_def *cac_chandef;
@@ -7611,6 +7697,10 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 
 	lockdep_assert_held(&ar->conf_mutex);
 
+	ret = ath11k_mac_validate_dfs_ap_concurrency(arvif, ctx);
+	if (ret)
+		return ret;
+
 	reinit_completion(&ar->vdev_setup_done);
 
 	arg.vdev_id = arvif->vdev_id;
@@ -7820,19 +7910,88 @@ ath11k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	arg->next_vif++;
 }
 
-static void
+static int
+ath11k_mac_prepare_dfs_chan_switch(struct ath11k *ar,
+				   struct ieee80211_vif_chanctx_switch *vifs,
+				   int n_vifs, u64 *stopped_vdevs, u64 *up_vdevs)
+{
+	const struct cfg80211_chan_def *dfs_chandef = NULL;
+	struct ath11k_vif *dfs_arvif = NULL;
+	struct ath11k_vif *arvif;
+	bool shared_dfs = false;
+	int ret;
+	int i;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (!arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+		    !ath11k_mac_is_dfs_chandef(ar, &vifs[i].new_ctx->def))
+			continue;
+
+		if (dfs_arvif)
+			shared_dfs = true;
+		else
+			dfs_arvif = arvif;
+		dfs_chandef = &vifs[i].new_ctx->def;
+	}
+
+	if (!dfs_chandef)
+		return 0;
+
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (!arvif->is_started ||
+		    arvif->vdev_type != WMI_VDEV_TYPE_AP ||
+		    !ath11k_mac_is_dfs_chandef(ar, &arvif->ap_chandef) ||
+		    cfg80211_chandef_identical(&arvif->ap_chandef,
+					       dfs_chandef) ||
+		    (arvif == dfs_arvif && !shared_dfs))
+			continue;
+
+		ret = ath11k_mac_vdev_stop(arvif);
+		if (ret) {
+			ath11k_warn(ar->ab, "failed to stop DFS vdev %d: %d\n",
+				    arvif->vdev_id, ret);
+			return ret;
+		}
+
+		*stopped_vdevs |= BIT_ULL(arvif->vdev_id);
+		if (arvif->is_up)
+			*up_vdevs |= BIT_ULL(arvif->vdev_id);
+		arvif->is_started = false;
+		arvif->is_up = false;
+	}
+
+	return 0;
+}
+
+static int
 ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
 			   int n_vifs)
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif, *tx_arvif;
+	u64 stopped_vdevs = 0;
+	u64 up_vdevs = 0;
 	int ret;
 	int i;
 	bool monitor_vif = false;
 
 	lockdep_assert_held(&ar->conf_mutex);
 
+	ret = ath11k_mac_validate_dfs_ap_batch(ar, vifs, n_vifs);
+	if (ret)
+		return ret;
+
+	ret = ath11k_mac_prepare_dfs_chan_switch(ar, vifs, n_vifs,
+						 &stopped_vdevs, &up_vdevs);
+	if (ret)
+		return ret;
+
 	/* Associated channel resources of all relevant vdevs
 	 * should be available for the channel switch now.
 	 */
@@ -7842,7 +8001,8 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 	for (i = 0; i < n_vifs; i++) {
 		arvif = ath11k_vif_to_arvif(vifs[i].vif);
 
-		if (WARN_ON(!arvif->is_started))
+		if (WARN_ON(!arvif->is_started &&
+			    !(stopped_vdevs & BIT_ULL(arvif->vdev_id))))
 			continue;
 
 		/* change_chanctx can be called even before vdev_up from
@@ -7857,28 +8017,37 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			if (ret) {
 				ath11k_warn(ab, "failed to restart vdev %d: %d\n",
 					    arvif->vdev_id, ret);
-				continue;
+				return ret;
 			}
 		} else {
-			ret = ath11k_mac_vdev_stop(arvif);
-			if (ret) {
-				ath11k_warn(ab, "failed to stop vdev %d: %d\n",
-					    arvif->vdev_id, ret);
-				continue;
+			if (arvif->is_started) {
+				ret = ath11k_mac_vdev_stop(arvif);
+				if (ret) {
+					ath11k_warn(ab, "failed to stop vdev %d: %d\n",
+						    arvif->vdev_id, ret);
+					return ret;
+				}
+				arvif->is_started = false;
 			}
 
 			ret = ath11k_mac_vdev_start(arvif, vifs[i].new_ctx);
-			if (ret)
+			if (ret) {
 				ath11k_warn(ab, "failed to start vdev %d: %d\n",
 					    arvif->vdev_id, ret);
+				return ret;
+			}
 
-			continue;
+			arvif->is_started = true;
+			if (!(up_vdevs & BIT_ULL(arvif->vdev_id)))
+				continue;
 		}
 
 		ret = ath11k_mac_setup_bcn_tmpl(arvif);
-		if (ret)
+		if (ret) {
 			ath11k_warn(ab, "failed to update bcn tmpl during csa: %d\n",
 				    ret);
+			return ret;
+		}
 
 		tx_arvif = ath11k_mac_get_tx_arvif(arvif);
 		ret = ath11k_wmi_vdev_up(arvif->ar, arvif->vdev_id, arvif->aid,
@@ -7889,8 +8058,9 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 		if (ret) {
 			ath11k_warn(ab, "failed to bring vdev up %d: %d\n",
 				    arvif->vdev_id, ret);
-			continue;
+			return ret;
 		}
+		arvif->is_up = true;
 	}
 
 	/* Restart the internal monitor vdev on new channel */
@@ -7900,16 +8070,18 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to stop monitor during vif channel update: %d",
 				    ret);
-			return;
+			return ret;
 		}
 
 		ret = ath11k_mac_monitor_start(ar);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel update: %d",
 				    ret);
-			return;
+			return ret;
 		}
 	}
+
+	return 0;
 }
 
 static void
@@ -8599,17 +8771,18 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 enum ieee80211_chanctx_switch_mode mode)
 {
 	struct ath11k *ar = hw->priv;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
 		   "chanctx switch n_vifs %d mode %d\n",
 		   n_vifs, mode);
-	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
+	ret = ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
 	mutex_unlock(&ar->conf_mutex);
 
-	return 0;
+	return ret;
 }
 
 static int
-- 
2.25.1

