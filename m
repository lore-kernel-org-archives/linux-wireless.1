Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009441;
	b=yvBkX6fmg242LjQOuoJvcV3WrsErkAoOnLYVKtGjOaQgckp7nycdzmCdZKThmMV93lU/
	 pvWrvP8iByNZDV5NbAwiDCQadyfAA6W3l6qgPMNHEK0hlWM/TyRQmoktYxZNAlWyVP/Sf
	 JhTMkoPuIUYNl4ZBATPbU8u/BdPd1kbWiIqrodButw0EIh8Vgjf3+juM/IniBzThMl7hZ
	 L6u4Ndqb7FkslMylEZD5knocyCz4P5DaDlKCAECG4doXU6XnSfaTP2ttUNGE5zLs4ZpLb
	 Y7NVjnpuFMVbga7RzsPWqnwzgMpH7pf+9waVKQZ7deU3IVIHKl/M3EXKTeOcRO+YYew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
	b=V64cJvRjMpyiedDoge6XI9lRplyw0tZwpBiPTloS1iD9NO4ssf0qAwX8RxUjW6HcmnSm
	 MnX0YM+yiDy7j6hRZvcqDCg3fO6Y7E5040jfKX5RX1OO3Z30d1H6tcChoNSGZ1zUHZwBJ
	 1NxqAkZX53iHrdac+GYS+ymGYDd8FSOUW26Aex9r4nwhVNBcDi7rUAsIyR9fx9zOviqEx
	 6GV8UgF1/fzFVeZjp7q0zRFZ5LCOpowFZxWF+xWLsURjEm2DZ1wzvrKyJVrO/vhrEbBz+
	 F1hHJSPC9TNvGhcOn0G4Gm06Dsn5+sKbWTT28INBlCatQBp2+4O9YzlZ9Ve21uAjZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lL33XfkG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i0X/KnVW";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B153D606A69E
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B153D606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lL33XfkG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0X/KnVW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41NtM4190661
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=icIlQdfMbXg
	sAg67/2dTmp4aB559jHh7yDfj2T/+42Y=; b=lL33XfkGQr08JJ1vDaUQ2Q+P5cb
	hPHhNYbe/lXcZE4+Tl65mthY0kgy1olC8sSU/LDR6cAGLR0u49rTTHrQYRORjr7Q
	L+wpY4/ApfR15H8J1iAK7QQugIXw+9J4ExEUyebmqnDrFrXIZxaD5QN7XVu+0OdS
	hlkmmJrB7zES5fQULwa68mZfDEyrVgUqKKt2uObMmjPbuOBeKHYYBPpXulH+XgwC
	10erB4TZKVx3YNV+6SrCFH0culNIZ4MFmWFS94yW3vRAwYKflK3+YAb+0RoFVyFm
	9y6jYFPHnJWCjuhEzzEPV19F1ZIpUBU5FGFhTa43xh1Z1ACKjdIOlZ5HH2g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53j1mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:03:58 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f716ab12f6so22038755ad.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009438; x=1798614238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=i0X/KnVW5lKAKP6NGMduw2337L58I4oJYw//g4dFnwcMegpeMsa+4cdvn95lXDHFtb
         Z8KZCqFoak04mRcqXfbCerqp/LJl+3CWIMmxfw8CU1n7yPW4QZYPTwCP6knU6x5cqi5G
         CUT2lI26mq/KP4WgyRyLGBRj/+w8vu/U1W7fytpjRM+DSl0wyQ8YrZjpJAEIDGA86d/U
         E3Pbfi1kp/hxD+rWzwPZokqd3H31rRd/ooffsZyzeWzJByxm47W/QyUSo0m4vXxbEOIR
         uPS6KLDPoeqpjOIsqmrZzYGE1NheFSn9CVDZ93ujh+RMbV7aCQsz91u/BIQY53usSWpq
         bABg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009438; x=1798614238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=icIlQdfMbXgsAg67/2dTmp4aB559jHh7yDfj2T/+42Y=;
        b=CgiHXUw7F4QEngHoBuil6CoqKVQn0rGbrSsM/DqHP1/enlkES2PoL1yrG7Q9crU83o
         /a6d++C9b1zB6OdGDpLNLv4gzrpBBvXX/ET+vTW6a4dKbwBWqMI2tF5guETUJOEa261m
         F3ApBivWzoNcKfiOzsAUGGEp2f7QQqOkzQ4PwCJ++0kUBvnwOlmIa3BcDzL8N827hODP
         7rPgpvlaXRE2sHSOp1KAj1UijvO829Mz0UXByLeDgboqgj/2RZNhAeXnHQ7ogTnUz8Uc
         lWRJeW+UuWkji6+7azXj1c3aSeFpx5zAcp2cy0TNvkTkYEYiwdn1nGrIoEpNvzROp3qH
         9RlA==
X-Gm-Message-State: AB4q+uHiKGGNnU+8BdXN/HhT5CODyU93XqXzhq7kg/GYt0gsEfW8IE4K
	Ley95Q0kQNsbdbr2sjuk9Cu2yqE8Rbv3pDXp6Z3R/3YNB9R24lXjivOm6t2Kqw5kWowxw0hnLBS
	PnBsGvihpe1g/whctalrJdTMGY8qE87HsjNV2/YrpFUU2Hwm5iTl4Sr6bRwX0XagqzuzyXQ==
X-Gm-Gg: AZFdTZfh326eFWzriofnZE5pEZi0EhhRgGJlkMSBoj2mw5pgvtsFI9NwhkqaFPbe/eo
	HhbjRf+pnualsBvtHVHSkiJ6NTNwVd1wDaM4D4wN7efEHFQF1wjNqIELVkZN9sf5X4S1urKdr5C
	q5s0/BXd3rXl73hUtYG/dS5zsMOwhR6sYNCiaFQmph0UiUcoskEgF39hBpQJjvZHp3NsyoIITLR
	I0JROaBi5M8VlTLYg0E9zEjZGdiYVJehko8qdGgkXc4rQtYHXGkR4TdCzaUE4ztipwM7j07EABy
	1H8lf5QbPtRVXMW5b1Ek5Q9jkY51OVGkf9xFbnRmt6rD6ZAtUCA8s7+fZsJeQKqtg0GK9m23LTH
	NuB9+nZLjfXecKqepU+6RmlIz9pt7HAEmFyH8ElXFe1j4aqmrgvNFnHdNS5/GAW0DS8pY1k/jFd
	IbpIjiuE/V7c6AKH7Z3goMj0c8cBlMZHsocSS6TfedCCWziOY=
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr42066655ad.19.1798009438081;
        Tue, 22 Dec 2026 23:03:58 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr42066335ad.19.1798009437469;
        Tue, 22 Dec 2026 23:03:57 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:57 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/7] wifi: ath11k: reject a second DFS AP on a different chandef
Date: Wed, 23 Dec 2026 15:03:38 +0800
Message-Id: <20261223070339.2177493-7-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX1GgtcTLYkxQ+
 wZhECi9mr8y6n/Z+6cwG16pU4J7YL2WYf/iT00JxoAupY4Jt6cToPVRZSvYqpP9GgxagJKRW1+f
 nk5WKquHYs6TEx0hGgV3uEXyMIaXYHOGgq+vtzKIB+DjCI/9iXGBTAFu4kybihfrXuRGOe/KLpf
 QDIq2WRZ7s23t3kcUmGaaH0u7wFU+dnuMS9Ry2lRPVlW3wEA4Wu7dMv8U8BzJ0GvWysYji7OSmg
 a2CgFqZm0nNMyBteuXO0Wv1hwkjoBnnyZDeHFtywysuw5y6LU7yjX5d4rCZomFFQgmVkOFhlZgL
 8OjbZnzvdw+DqUwuLLhwqHiSYVVp97Pf+6llyJ5QcXJ1fdP8v0+j5y/HbjdvZx4xPo7VLFZkgXt
 rEQF14nxkKXwHoSMIOFAAtlvi4+QwlqjasdGez3qwsyNO8ecqEPcv0DB66CzrxNN1YyWWBnmhsM
 wwIgvO4veNSE6ape5yQ==
X-Proofpoint-GUID: ipO66GDHo329lkCTVNMSIeAovXwXV91Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX600tQEnOT61r
 Apdq9vUnTVxax0c97PPiqc3oceVRZPjweHII9usYVj/RsGqrlfVxSKx2rkGRWTd1i+dLejWPGmd
 EUU3Au+GxhR/Rjt32iOa5mRLPJ8llbE=
X-Proofpoint-ORIG-GUID: ipO66GDHo329lkCTVNMSIeAovXwXV91Z
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b725e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Ex0ZyWzSmbX-Rv-65fUA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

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

