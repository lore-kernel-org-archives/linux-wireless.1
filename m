Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191773;
	b=j+SMLxHTl3FTB0Z7Jd6QVUBWQYmLFRwae23LYgym8aE2vY+e4dgYeYsLBATzT2q87C4p
	 s4TPlznN6WNfp+74JiBEpooU9tnWlt2sYZva3XtQul4yywQZzx83W/Q+KiJ/T2ghKLLbG
	 6GvBRubXKwjCIubvfwDks1Au67R+ujw0VIxF/WdRrkN0Xqb7c0ykkAc1j3tkUDisoLIq7
	 yufzUUhN3l1ShNRarw2/eEWBdDlRv7E70CTQ3ASKMMUMPaxbDz4uIG6fcqA99Kn+Byp7n
	 LwnQFszBZHehNOIPLMLjcCrWloNcosCK6eDCbTsnKAd+OuQl9M8mSIjeeNL+cPeFxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
	b=xnjWuKSSFcCSV1WZ31VSurUPfmg7WaHlYJr0TXl6AKLl3hSMQFT2bOiZUJ9EqNeWEDxF
	 o0p2BeuRSLXuB8/UHM77jc2cozxm7D7t9tzIUi2zgSXB2f46ZqPg99adnzP1eFrEOiji3
	 Yu28fOPnNfgIutjHyTdbWsbcIoVS2bW1ce3o4vHQnrjBQ5hHFdBxsmGd+iZKLiopxXqYM
	 tusSTy1YBBEQPJ9TVMgHRe/w0U9i+n6ixpbzyPZ06U5n3OSNSKZ9qKUzuzQyOR0TkUZQ2
	 XiqEkBQeova59v0l0vL3xF2K6qg50qMc3/+HSbgeX5fw7ZRZdEJnsTzvLLpFuwtR5Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIccORUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elAnBJGE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D41606A687
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 06:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D41606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIccORUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elAnBJGE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uCCg1675521
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 06:09:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=; b=XIccORUbEOgisAaP
	0WK3qYwIlHBL9chLjjOvXTb1lzHlamcrHG0zFOtwZRkTpqbAMQPlyc33zJtIl20T
	wZ5Tfk5cOcyaWgEapQ5OUlk7Tv4BACFBYEW4SbmJbBK63fOl7vf0/dYle4dZ4pGJ
	+P2QlQs04Oap9SObxDCPY8ccYIR7FQVKXadgqJIYlHkcarwJNAyQVK2NGrG58xO9
	jnHhZfb1MrT5t8fWBxbMEuGTqqJOa9TQEn/HtUZOvMTyLIG4MKR/17Q3Iezo9Ql2
	rhuI7vQ1F/V80qd+R2ChwjI9uSU9d+RZ502GTE/iQCCzU+a/vfn7gDfJ9mR63OpQ
	oisR/A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3h9tv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 06:09:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so659455eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 22:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191770; x=1796796570; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
        b=elAnBJGEnHeHWS4Hz10kOoQJGtLGQus+Vcl+ZDpce/mDbzO3wvCxNtI2iCv2DsMThg
         o5LVMvfrNNETM2tAtXVTFNvKScCkqzRdrckKOeZn6xxaHA8kywIxRaYShMDbViUoWOVX
         KuB5RHi5Zo1ib5qmRdZLORZWdiuARhUZVqqIbMIZWGMHH4F6D0Djvy2ceEkM1ZC8XKZ+
         xQAzNvz9yw5ctDKzpEafrtw8Z83+TFYY5Y7q70UfPSxu+C2+eqZykDBO073ukBNpYVmC
         8wLAMSZJ0TZNYE2TWFv1iWokNAQeBicFfihT8gYRMqSuTtFbSdoDCguIMlWe6aYyQMxI
         cxrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191770; x=1796796570;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
        b=mOXuEgKGuWdarmbIjLF8OUngI9cic+VTpB30B5twQzu68jYmmxyfujWYpE8DUUCSro
         LcawaOBhJZtelXDOYRuyMhcGgttW4awc5EItclsl1lAF7PvN1KsGhxZ1cr9X8kEiI+TU
         z7jgGZFxZDJz9XX0DjRN/Ku21XPvy5y6HpGzWmnGDLArSBPqY/Sm270ky+GWFn2No4/c
         6L5KzrqZvRvtqTjDB8dhvCVY7BglnezTrU0iEwroX1pQ08rBurm4I/ssdUDQP+DfQ0aU
         6i2WOlRpa4ztcHCEye2D3d7nhkgOxCb15ri9HEmQt0BtiZQ2OnKRVZSosbmXgrVnu6TZ
         PvBw==
X-Forwarded-Encrypted: i=1; AL+hErFyVEImZH1W3a1dIVK9OTyRSC9rNsMcss/aYU1ASmlhQ9BrUoaliJkARvkswRPjZev6her1UAWiLUY+w2+FVA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FuVx4HamoAkYsdsgHcBL5xOUUDwYiOZT4jmw9BRRRz8GAw9jw
	F1gIFg1wuuYsRBy0a0+bfVdXCsp6iibLv3W4aOpHVLPWEZnZ1XYoaJJC3wLap0wPtQTdYl10b9h
	ANHE3qHxbWUH0pGvP6AoYh5TB2hNfclnW9/N5I0ifN9DcUlkYaNC6zjsV3xGSDT3BFzwKFjUsC2
	xRphr8
X-Gm-Gg: AZFdTZfyZ4s2oLy3qdG/DqoLiKMWROBK9zuGpZ/9+rnMimIaXQ4G+FHrjTFrsOkQgxg
	RxtcBLZ4aY+Z0ARVXqMK19EDO/YREdxTQYJM6LxcwynkbuVENSa+gDBlh6LrPdegATErsVRoiCX
	rBMbVXkJejGclDHEQ5HNoV30l9f4ULKQIcecqHpBROEC1LpX0r0T8quCZGiQ4q0q1zCV5pGWUur
	SWSzWLRARZmYq/rwtL1KBAM5lCtJyBrHS+wdK95wLC7hsorlqChpQxNkedMxzG2CzS2H8vxUbLy
	Ms39ub9Eq/ODxsPLml7nYrXSLepbyuxo8HWq7u1KyP6YYDXZstCosENR2o/wZ8igxEuX2BOptOn
	kajdqwixQgwHJwAQuzMtju53gpmBxBALr1+n5yRNHdkZ+nFSntVV4f3E9wOq6QlBT5SqLe+XItI
	Jck4zRhGRfwN/ieNs1ey3JdSy7
X-Received: by 2002:a05:7300:c01a:10b0:387:3032:8cfe with SMTP id 5a478bee46e88-387303296c5mr1738973eec.25.1796191770211;
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
X-Received: by 2002:a05:7300:c01a:10b0:387:3032:8cfe with SMTP id 5a478bee46e88-387303296c5mr1738946eec.25.1796191769640;
        Tue, 01 Dec 2026 22:09:29 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:14 -0800
Subject: [PATCH ath-next v5 05/12] wifi: ath10k: also wake remaining
 blocked waiters
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3900;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=zcY7Z+UmXlidNbnpORgEts8p+rHqYVuMUK/Zd2gZ89s=;
 b=uzAoY3j/Sa+yZPWll/e+dp6s31CNoDVJ+4OtIcpjg/gVQJxGbPoH4U6zYlF/3QgnEHTMDiHwG
 F8JGCDCdjRHC5LrPngHSFuWUjqTDvSM3ysI+Vd2UV38yr5ch5y37xcy
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fb61b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=IOUMnZVgalWeg46eWFIA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: aGTbbDAMVqv3iDw63uayGr1BMc10DkZw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxEqbA1QNuQPL
 GnaeaAwreRquoqveu6R/3deR+UMtIcoRHXB9ak3svg7n8HLanSi53UT7MletlVi8THNCDHl9HKO
 czAkFkQh/Xbg4OtW7ClchJM9arir40c=
X-Proofpoint-ORIG-GUID: aGTbbDAMVqv3iDw63uayGr1BMc10DkZw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxmF0VhxwT56d
 24Si0OS98TRMnuv2QqEVcygcnle42JqVlJ0P0QvoHoZM007ql35dMYRnaUY80uATjU80dDoGf5/
 nwq826nfC10NTAI/1G1lOCxRGWmtV3jTd/OJ+IwCfYazvHA7A1AUdj/8NRqBJ8B2fMCi4nuiKhE
 YlWQNT79VKN44YhtgYRvmFIYXVCBtT4FNUb/67IzecA1s6u3sfj5hoT+tItTg/uYROUo8GfvCWH
 wctFM7gdc1w6IHpZk+PofDRTTEYuuPXSUvkB+3/AJuoI0e61M/aM/tL8atgGRRjOr+D7bNSRhKX
 8XlAogrnSkRqcptuGvVg8sOs1x91QDxTVnBCcqLXjH0eSgMuI9zRO3zNQJDxjPgelkU7T9HMwUz
 WUgSMN3wSSPV8mAEMuRcj8G1ZHQcMhhGqQCbqIDfjhvkOyG1sEryHhSHEhxmntdIFyhnYEUURQW
 7fzlT6Zsa1/uoVenqdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

ath10k_core_wake_all_waiters() still misses several completions,
leaving their callers blocked after the driver has given up on the
device.

In particular, callers waiting on peer_delete_done, target_suspend,
wow.wakeup_completed, peer_stats_info_complete or wmi.radar_confirm
continue sleeping until their individual timeouts expire even though
no further progress is possible. The WoW and suspend waits are on the
suspend and resume paths, where these delays consume watchdog budget.

Add the missing completions to ath10k_core_wake_all_waiters() so the
callers are released immediately.

peer_delete_done is not otherwise reinitialized before every wait.
A completion left signaled by recovery would therefore make a later
peer-delete wait return immediately. Reinitialize it before sending
each peer-delete command. Introduce ath10k_peer_delete_start() that
bundles reinit_completion() with ath10k_wmi_peer_delete() and use it
from all three call sites, so the reinit-before-send pattern is
applied in one place.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c |  5 +++++
 drivers/net/wireless/ath/ath10k/mac.c  | 14 ++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index e907ca1aed3e..f47727d461e3 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2542,7 +2542,12 @@ static void ath10k_core_wake_all_waiters(struct ath10k *ar)
 	complete(&ar->install_key_done);
 	complete(&ar->vdev_setup_done);
 	complete(&ar->vdev_delete_done);
+	complete(&ar->peer_delete_done);
+	complete(&ar->target_suspend);
+	complete(&ar->wow.wakeup_completed);
+	complete(&ar->peer_stats_info_complete);
 	complete(&ar->thermal.wmi_sync);
+	complete(&ar->wmi.radar_confirm);
 	complete(&ar->bss_survey_done);
 	wake_up(&ar->htt.empty_tx_wq);
 	wake_up(&ar->wmi.tx_credits_wq);
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index a51eb070d987..576262d0ab6d 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -837,13 +837,19 @@ static int ath10k_mac_set_rts(struct ath10k_vif *arvif, u32 value)
 	return ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param, value);
 }
 
+static int ath10k_peer_delete_start(struct ath10k *ar, u32 vdev_id, const u8 *addr)
+{
+	reinit_completion(&ar->peer_delete_done);
+	return ath10k_wmi_peer_delete(ar, vdev_id, addr);
+}
+
 static int ath10k_peer_delete(struct ath10k *ar, u32 vdev_id, const u8 *addr)
 {
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
 
-	ret = ath10k_wmi_peer_delete(ar, vdev_id, addr);
+	ret = ath10k_peer_delete_start(ar, vdev_id, addr);
 	if (ret)
 		return ret;
 
@@ -5893,7 +5899,7 @@ static int ath10k_add_interface(struct ieee80211_hw *hw,
 err_peer_delete:
 	if (arvif->vdev_type == WMI_VDEV_TYPE_AP ||
 	    arvif->vdev_type == WMI_VDEV_TYPE_IBSS) {
-		ath10k_wmi_peer_delete(ar, arvif->vdev_id, vif->addr);
+		ath10k_peer_delete_start(ar, arvif->vdev_id, vif->addr);
 		ath10k_wait_for_peer_delete_done(ar, arvif->vdev_id,
 						 vif->addr);
 	}
@@ -5955,8 +5961,8 @@ static void ath10k_remove_interface(struct ieee80211_hw *hw,
 
 	if (arvif->vdev_type == WMI_VDEV_TYPE_AP ||
 	    arvif->vdev_type == WMI_VDEV_TYPE_IBSS) {
-		ret = ath10k_wmi_peer_delete(arvif->ar, arvif->vdev_id,
-					     vif->addr);
+		ret = ath10k_peer_delete_start(arvif->ar, arvif->vdev_id,
+					       vif->addr);
 		if (ret)
 			ath10k_warn(ar, "failed to submit AP/IBSS self-peer removal on vdev %i: %d\n",
 				    arvif->vdev_id, ret);

-- 
2.34.1

