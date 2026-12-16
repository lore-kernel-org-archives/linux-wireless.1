Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398855;
	b=j7Sk3L9oXjhkeObS7KqH+n4ANLfqYbe1V3uUY4OpvrbJawpybtG3sOsb8aOeWggmAAlZ
	 6lJbY9Pv08b0xNcW3np17LJ9ob0BZWmJSWw/c6LP66VGuKYlx9vaPRlTFxIRsIlCh1/qe
	 hxSBaRO8Nlo/fa+L0+D6ftFrVVN4OZHM5oSO7umXeXR9YEuin703MUzkesvcl3Z+fG3MP
	 /UJyAf2b7dlh+zRK2rCxQj3LNuz+cTSwqiCxju4wD5ldX8+nBmGRYAr7BnZoPewXEQZ50
	 9CnKnqN4NVli4bFkWkueox8W2s+HBuhxzfriU7wEaOegOh8DefYvvcEqHcSSYXQ7ojQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
	b=AZiz+wbccrTcGz8YQSBj4zmpnWH01sVjFjODpn5snC+9TQgrwjfhEIyyiG2O+SNtVnoT
	 vkVtv4rQC1p2jrzS6CtjndHSZNbDUU/8RS9pu84BoCgtwXazy6bTWC7uYnj/WNC8Q+aoT
	 hVeLbq6TL0VFTYaRv9cfSNN/qD2OUOIRX2zaXorhKddArtG4Ejmv7Qc45or1jdlKSRPxM
	 b/LBBw0G58UhUn9XN/TqqYJ+Ge53M2bYvDKQJ8du63AxnsPRbYaD6/MZQIKTdsnA3lnWj
	 rlKVGIryC/Xbu5DwZOvHuliImmPtmqelBofCT0dSqjhCjLSY/2ZY2bwakT/ZTpN5UVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARVvFVem;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NiLr/D+a";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF217606A690
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF217606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARVvFVem;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NiLr/D+a
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1rhos2956229
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZiGjkaFmJSa
	byqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=ARVvFVemh6AwRGBrA4xefP8YMcQ
	8aQUXvEHMwJcWLLT13mraSmYrryi2Zz/a5WAejK6LCokUKfWwKg4mPBkI/ZI3Bkm
	98pqLdCEOjVVVMCKPDpt6Bja+j8AKxIvU0n7pGYunMaJXqyuI1KMyUMJWLHmjowh
	XIRo7sygoCKB/H1e00mi5PkTL8fzmmYt2c+pHqBBKOQonA1TXKkj8dozJzVbxVG6
	ercRYpxpQr2vu6jxSDmiIRPORxh/8Ng9WFx2VZHzY60klbfpoywMkZESBKr2xKa5
	7gwv97VwINNJ8CfqpQka3qC5uYIHX6rlcpWrbSLCTUPj0tCjNXaOuDpxAYA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs0qnt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 05:27:33 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138f05715so1526401a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 21:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398853; x=1798003653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=NiLr/D+anLbSdp3Tp/oudCeBkJWx2qE8M/8FyyhCNXB2rabyXuI5pzplLVvtoKz4+z
         i4MAL438RKGtbQSKEf87GXj1KaIyKrmN+/OpGt+aEvXrGHPGtsXMziE99wxgc9z+YawC
         Bt8TI7sS1SYN0yuXAKSdBR39h/8tiYRx3u4qgHF++QECzkJRZDbg0maYzOOqTNkFyav4
         s7THbdMgMK/bPOEc9e9xf7VRyZvIvFpI6sNCcdmWnzKpvgKBCLK09r+AAlhVr+mAOSKH
         1kB0KUr2yvIAMWc+bEH9Rp5JV9Hcy23JCos1hl/f/YwQw0sgTSgaECFfUTgz8ylsGr/T
         NYAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398853; x=1798003653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=X9oXzZo3RHp5e8DyaPeVnvVnW/I+q6VH3ua+sHgVwLx9xrsrX4fooY4zvSmf897b+R
         Cd50w6llhJQZOiO+XmKksf6x+KJAfUUo4JUiIRFMDlES5bvL1k+0Vt/FH9r5ruUiMk2v
         Xg4pfsN3hipOIXlbkcE6eltZp2LDyad2R9KQhXHIyidG7/9TKtHK3RJKr5ohlfSUD/Vo
         qd6l/mR9UTaCJQgoHn+U6b9SFy6df2XL/JXPgafJX4dbdNaL8W96mnnd8YLU7kPvyElJ
         3VbcJEfsI2V+jWwFQ0JMUPab5WclgamALQn7AUXLj48TBien3JQRiMrLAv1uyAdyBH9d
         MPQw==
X-Gm-Message-State: AB4q+uFforll5s4sZwcg2h6day/PJGdVWeOmcEg0PGQJPrms0LtRyaaU
	LdEj1rlTac1fObzL/3tRdwRAB39pcYJFeHGIbYgU+/2t+14tPJr11Aimuy0gIzFh1uB9Q2OsuKT
	mDt4NOa2ytDGoRKOh7GzYrK3nCLP94DEFapcZoHQ+Iz7fYDsZY/tKC6nbZhlLiSmtZR+Uvw==
X-Gm-Gg: AZFdTZfafCjsNhu24yo/4YWjjxPZMITPM9HaO3OmfV26OqEQqPh8+Yl9uS/AtpRtzSm
	disy+g2P08SWW7b2Fkjl+B7sZiPq9xHPTYaibNb2/RbzR3IFjzh5rVu/o+0x6ulY0s04EoKWNYv
	y9s7sP1zsjVXpWWma55mfVAQ0ff8odJCpw2HBl6yKY6yZQn9OAKQ53v0zjnT8HllLvShd/pVEHW
	QVLhKqvAbVgGw2Ab1WqZYI0PwlWziC67m8WbYbtDboXELPrbWy2hgqM6z2DyUSxj/k/sUTxB/Mw
	l/VZNo2Pdm2uM6htJt6KYPYhzj1l1CKRg0UDxt4T+7hNj8LnHdlkgGtGMgUH9ne01OhQSzRBeKK
	fhbnkHItQK59UpQWZvMUnTdwn40OFZ+D58omqF3IAgwkKDkRmMHUGLXFOwRLDSpgyYUbG9o7/Ae
	kPFflfv81SBDB8/ZMIFGllCUcD++/gPPglRKU/GHpZPM7T79k=
X-Received: by 2002:a05:6a20:7485:b0:3e2:2b76:bf40 with SMTP id adf61e73a8af0-42830ae82e3mr1603725637.26.1797398852675;
        Tue, 15 Dec 2026 21:27:32 -0800 (PST)
X-Received: by 2002:a05:6a20:7485:b0:3e2:2b76:bf40 with SMTP id adf61e73a8af0-42830ae82e3mr1603710637.26.1797398852009;
        Tue, 15 Dec 2026 21:27:32 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:31 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 4/7] wifi: ath11k: track CAC per-vif and scope radar event by chanctx
Date: Wed, 16 Dec 2026 13:27:15 +0800
Message-Id: <20261216052718.796129-5-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b222145 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=n_33hBtnXxt0KsiDOsMA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: UOrcfgENcSuTFReenCqzJYBnbYUnD2Tq
X-Proofpoint-GUID: UOrcfgENcSuTFReenCqzJYBnbYUnD2Tq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX30L5kWdr1o4r
 Mfkcs7VS6Sy2aqfOIR6PzyxvWmtgjGwV4qv/wPxrk+9yUoz39rq+eZycnZvuZG24I2D7KRmdd2+
 wRc52WUvueskt4oxPbLDQH3pqWrYrYg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX7eucuIrEUkV8
 7mUKXkRbD9DrZ+3sYzyz0JcPOb8sB3iN/ivbyIEllF6nW1YHGHQU+TbjS2FnPuIVZzpm2BHo/0B
 LSchuquhwAPKEt5g6YBNnFO8esYogenoW3zNyKZdwXk7XeLLplSgjgtBxkLbgjzYd95S5/dOKbb
 HchyjfOPxkuLX3JrTMWqz+ZAdvtBVoyBnvpyEJhrWU7TQkcEjkqVNw0C1OgnK0wYSUzMJSrdNPn
 LDRHITqDcO8JO3bZvudTvmuwAp73x2ErGN9kKG6Trl0X4cM1/SVTnkmbuFKD+4bMLtFHXBDv46v
 REkuTLLR4f1KXP/SPHhrEPZvgqXfLAyQY4OCKT5B1xd9l3JOXzmzkCJQz8COkwmmGSog/OvSZ1i
 h78CAxJ1ZBVuRnW3zV3qL8fpnNx4g87ZjnkYOJPMqywUcireGNoCT1mTF5Rv4lvMRLiLaovSKSQ
 J27krx4rbcmPRbc5Njg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

When a DFS AP runs CAC, ath11k suppresses RX traffic across the entire
radio. This blocks a concurrent non-DFS AP on another channel. Stopping
an unrelated interface can also clear CAC suppression before the check
completes. Radar notifications are likewise sent to all channel
contexts, disrupting APs on unaffected channels.

Associate CAC state with the AP performing it and retain its operating
channel. Starting or stopping another interface must not alter that
state. Keep CAC ownership tied to the AP's start and stop lifetime,
including failed stop attempts. This provides the channel information
needed to suppress RX traffic on the CAC channel without blocking the
concurrent AP.

Deliver radar notifications to the interfaces using the radar-enabled
channel context. Keep the global notification as a fallback when no such
context exists.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h |  4 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 50 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 +++++++++++++--
 3 files changed, 71 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 145b8905cfa9..1c394de8b365 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,9 +395,11 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	bool cac_running;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
+	struct cfg80211_chan_def ap_chandef;
 	u32 aid;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
@@ -691,6 +693,8 @@ struct ath11k {
 	} mac;
 
 	unsigned long dev_flags;
+	u32 cac_freq;
+	u32 cac_center_freq1;
 	unsigned int filter_flags;
 	unsigned long monitor_flags;
 	u32 min_tx_power;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 1a237adaa37d..cdd0b4a1d931 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6758,6 +6758,33 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
+{
+	const struct cfg80211_chan_def *cac_chandef;
+	struct ath11k_vif *arvif;
+	u32 cac_center_freq1 = 0;
+	u32 cac_freq = 0;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->cac_running)
+			continue;
+
+		cac_chandef = &arvif->ap_chandef;
+		cac_freq = cac_chandef->chan->center_freq;
+		cac_center_freq1 = cac_chandef->center_freq1;
+		break;
+	}
+
+	WRITE_ONCE(ar->cac_freq, cac_freq);
+	WRITE_ONCE(ar->cac_center_freq1, cac_center_freq1);
+	if (cac_freq)
+		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	else
+		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+}
+
 static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 {
 	struct ath11k *ar = hw->priv;
@@ -6773,7 +6800,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 		ath11k_err(ar->ab, "failed to clear rx_filter for monitor status ring: (%d)\n",
 			   ret);
 
-	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
 	ar->state = ATH11K_STATE_OFF;
 	mutex_unlock(&ar->conf_mutex);
 
@@ -7664,6 +7690,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	if (!restart)
 		ar->num_started_vdevs++;
 
+	if (arvif->vdev_type == WMI_VDEV_TYPE_AP)
+		arvif->ap_chandef = *chandef;
+	else
+		memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
+
 	ath11k_dbg(ab, ATH11K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
 
@@ -7673,9 +7704,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	 * during CAC.
 	 */
 	/* TODO Set the flag for other interface types as required */
-	if (arvif->vdev_type == WMI_VDEV_TYPE_AP && ctx->radar_enabled &&
-	    cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef)) {
-		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	arvif->cac_running = arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+			     ctx->radar_enabled &&
+			     cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef);
+	ath11k_mac_recalc_cac_state(ar);
+	if (arvif->cac_running) {
 		dfs_cac_time = cfg80211_chandef_dfs_cac_time(ar->hw->wiphy,
 							     chandef);
 		ath11k_dbg(ab, ATH11K_DBG_MAC,
@@ -7720,15 +7753,16 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 	ar->num_started_vdevs--;
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "vdev %pM stopped, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
+	memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+err:
+	if (arvif->cac_running) {
+		arvif->cac_running = false;
+		ath11k_mac_recalc_cac_state(ar);
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "CAC Stopped for vdev %d\n",
 			   arvif->vdev_id);
 	}
 
-	return 0;
-err:
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 38c91b92ad6b..3c423bbaa574 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8449,9 +8449,21 @@ ath11k_wmi_pdev_csa_switch_count_status_event(struct ath11k_base *ab,
 	kfree(tb);
 }
 
+static void
+ath11k_wmi_radar_chanctx_iter(struct ieee80211_hw *hw,
+			      struct ieee80211_chanctx_conf *conf,
+			      void *data)
+{
+	struct ieee80211_chanctx_conf **radar_conf = data;
+
+	if (conf->radar_enabled && !*radar_conf)
+		*radar_conf = conf;
+}
+
 static void
 ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff *skb)
 {
+	struct ieee80211_chanctx_conf *radar_conf = NULL;
 	const void **tb;
 	const struct wmi_pdev_radar_ev *ev;
 	struct ath11k *ar;
@@ -8491,10 +8503,20 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	ath11k_dbg(ar->ab, ATH11K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
-	if (ar->dfs_block_radar_events)
+	if (ar->dfs_block_radar_events) {
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
-	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		goto exit;
+	}
+
+	ieee80211_iter_chan_contexts_atomic(ar->hw,
+					    ath11k_wmi_radar_chanctx_iter,
+					    &radar_conf);
+	if (!radar_conf)
+		ath11k_warn(ab,
+			    "radar event freq %u has no radar-enabled chanctx, falling back to global radar notification\n",
+			    ev->chan_freq);
+
+	ieee80211_radar_detected(ar->hw, radar_conf);
 
 exit:
 	rcu_read_unlock();
-- 
2.25.1

