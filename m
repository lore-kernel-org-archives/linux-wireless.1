Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577150;
	b=f1zQhJiE6q3lhd9ZfgkqewTw2fFfWWAovQfc8eF4WEh2utcO0IWSlhV89r49XbQu4CrW
	 KVIiYDVQhGGXX1GSlpUyIm5iVygFOty7O4T8BUj8zuodS+JEvXjHhv9Y8Zw0Mnsz9H+km
	 ZUSJZlic9wnV/+iboHOBmfZTqgIoJ37Lo2M+6bHsV82WkWPZvMPaToESguIZLcmEFDMeV
	 8+e/KVtJNoThbRb63iR1U0ZjOmNbVrwfSFZsYxZ02Zpf2a9wNUhTkGOwobv+MhRnDHlYz
	 rDZXH6NvX0otibbomdAsWAF7P9frSMEL3bXXYEKPtD+bizD1MVTbA/vUpY8fmAxMZCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6Te0Qf4IisJAdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=;
	b=nucPiS2GKKGyqvw/3XsgRhP8ztB4IoITVtfZEUifLMyCtNmSY752v/t0JVDDqEU0Lavn
	 VXZTCOgTcW8X+T13sZuBMaLfWO6T0753jVohJAhLs7Tya9MeDJtPX7XPlrkb0ixzkTPaJ
	 9iz67WWJP+cJkrKBUEmDlzTX+Zjd/zohCoMvxD//EcdTuiXLkqfuiJ+BaRb+Cu1FAJtzF
	 F1/pA4Io5J75xmpg4taevFIgMGaQUmW9PRh9BR6khsQtSKuRMuznv7MMl8+8eG6FuhcHR
	 Jptfw5qkh/gEshvi8oshefcw4llVf/8AX9vLp/mmSMWM20U8UfQkbE05+bh0mDmqOTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yb2FFUa6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PVtpk4mI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B76606A33A
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B76606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yb2FFUa6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PVtpk4mI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6Kdhn1693164
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6Te0Qf4IisJ
	AdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=; b=Yb2FFUa6YTvRIgMirewSuTmEwrI
	HmOb+t46iVmJhUiH51FtEIdlVdJ1tQRqgbNaQ9rAfLQ4ZmbCj7l9/0wz5s2V1LDt
	Fh+cq7WI0DMNLrM8gtLR8Nq7rEU9dO73Un2pwPToStEd775oBKJopzLHjSRwFkIp
	hd+Azuan5kpMfxlsiZuuKPHpz5F6E20lxjskN0WD2Z3dFYZTEdpfgNyd18Pykc9v
	3z3cedrvKt/m2WyfSG6iUgHfrD8qNb++EqQ3htuNK/JY0nSeSm7vwE/tusP3wa6N
	kMJ2K1xnykXTfvnF2nITaGIvT6HVquUGHTRho8BV636FpdZkT6W+3NK52fw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp04ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:09 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso2010079c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577148; x=1798181948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Te0Qf4IisJAdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=;
        b=PVtpk4mIwYjDpqMUrBOlUVBZKb3fSUlEwQYPaD8R9LA9cqctQHGiJqs826BHo+ZcaR
         dqIh6UDrIBp/3UwJjabfpwIO2hPrLj12DMd7E3MaqkUCwPxKnNJCAWZXiOWljMngQP1Q
         9xQ6BVY4DIRDZAQuhuofttDopZQDoNpvP7yh6iaaSCPMnwqufukm5fTP0U1CvLLcYhWm
         aNSSu+th3FGsP8iIdmfoGMpThFiciobV7AXY9kFu/S7u484Zpyp11azK/EJ0/AxLR+5p
         O8ftScPixXqrdeGw1EKY+Ng3F8q950T35M4KzLlt3iaPu9YV2WlmF3D3HMd8ILlg5fGe
         18bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577148; x=1798181948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Te0Qf4IisJAdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=;
        b=FnzM80TD+y7PSomn+GNVvykXF5oBWyNDjYyrDWwQj5Nj64twV4fnJDkOuEOPhAsjbg
         4ZBjZAokMvDg3tYOR9yjw0sGVaPEHO2uy5cosuxlSiPIvt0WLk2fkD28DXc78FISRQ85
         vdXaHhOX3l3Pbl3nBBodYhykSwhhH6teD4H+ytcj/qioi5Y0W55hHzQo/lkM6zBO+fBC
         p0EAUJiplbFLX9FD8NdNnAMYz1aMlbshAdV6791s47wlT2lKhv4JFyQ5+cTLX7uboUjq
         cFcoi6mDmaPdfkwbbOGIALhm1XpxpbN1ctP75eo+8dXCW2htd+fUDHGLVycJnSYLy0Ir
         7Y8g==
X-Gm-Message-State: AB4q+uFJaKMEcMx0ngC5rACibknjpNxBOERWlr/CqOB+a7pj2e7AREKD
	TD2VCvSWzFfxHj1aKezRPN85G9Zse8QMxqhZ/xMhUs+WFEERSHgrWHoMrXsmvxxHRn6j7CeX936
	KIk29iCfVSHJZja1AZb0Il30NxxYg+VVpaj+vkTwu9klXM+2o8SD8eerN5Uq7XxbkPxzxZhjNti
	lpGg==
X-Gm-Gg: AZFdTZdDaaMUqQsH3ckhUMe/JbTbHolxdQA3PQT3Z7Z0fXYS5eNS6Pp7xidvpgxTeRj
	zf0+Y6uJhkX7XlNWF0ffBMLOsQxj3Lty4UbO0ZRwO4Nr29RO01mhqMPf5BTDiDMTohcQrPcDX66
	GDuxCj1uJ0CheI2ZPG6bG1lU763SCnHu4IiPKWm4ZnPA8d31zFMVXoKOrslP/v5yEzQ7xf7mu11
	ROssaI8gp9MFgV5gzCFxcepyCNxORx2qHedyceXnTnC8iPQ0rvV+MWoDQlaKOLfbUuN3GAAh0QD
	MVGnGTb8ArqmrZc3I0bf8Y1Ua4f2ewusOMr0qOdDED1BXW7sUEeTIy3rHJLB73JLKzqfIAjGrG9
	mTxpGoQrqWbAF4iGbVvmnFHvqlyOpEpRpHX2b6hN2tyl3k0YHilO20/UYdV37wQLTvjZYeWVctf
	ykguDZ49tHS2mgmdLhyRWnHTZNKypcEaC4djRFEr/HIej6iIo99fTjIfFdHGx35J2A8g2X03Ltw
	tRPhg==
X-Received: by 2002:a05:7023:e58:20b0:1b7:fa12:62b1 with SMTP id a92af1059eb24-1bc09e4636dmr3874549c88.6.1797577148118;
        Thu, 17 Dec 2026 22:59:08 -0800 (PST)
X-Received: by 2002:a05:7023:e58:20b0:1b7:fa12:62b1 with SMTP id a92af1059eb24-1bc09e4636dmr3874522c88.6.1797577147565;
        Thu, 17 Dec 2026 22:59:07 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:59:06 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 9/9] wifi: ath12k: allocate DP hardware-group storage in common code
Date: Fri, 18 Dec 2026 12:28:20 +0530
Message-ID: <20261218065820.2192534-10-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: hXG6b_eOSKRPkXZXxjXPq6ttCRSnFqwa
X-Proofpoint-ORIG-GUID: hXG6b_eOSKRPkXZXxjXPq6ttCRSnFqwa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX2B9AwcGnwjMB
 /i94a2/KmDG5fbtVkdAa/5WENXlsCCbAclglryyUeayEF6DArDtBXpuEvQ/zjzZn+XlbFWi4T/I
 6JX080fhOlOuzIakkoGXpz9byK4ycbRghhLOdMjVZKdQxDhQh3jGMlk/44NA40j0HbymDaMr/rM
 9A3dvzDYlbMj8QjROvIOajGgr61pgiX8iALk8xo6AG8FEX+HXM1eIwzh59ZvVbfqrEg4BtDpCGd
 lguegczl2mfEBE+g/Dvs8Woq49xQWhguA+99qaJQSbxez6ld56heSTw7IAu67djrJVfCYTGRfZA
 KPmHUuarutVUdSNX2flyFpidKfiqeGwJtfepbP9K9mm05z1TJbD08a1mHn5foUlcKYY7DNFjkkL
 QoyKlHKsWcG9r1swJoueRiCZpVlwcesYv+MjFYtgePLcoFs+KbkBX2dA5ZUCSxrPnqhwa4pX6p4
 uP6OB0BgARW3RKe/sVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX1hLqdp44tL17
 frU+//wqXL/wSAvPWyw4YIWTyIG5tBcIqcU+oe62wbJKjlJvrjo4v5d2W1Sck4DLx5Lz2hlPGlv
 tWJWz7iObB1QbmDrxR4+ek73mJGl2K4=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d9bd cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=W9KJuuIsif3T41Ir3Z4A:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

Embedding DP group state in the hardware group fixes its size for all
generations. Wi-Fi 8 needs additional private state, which the embedded
structure cannot accommodate.

Let each architecture report its private DP hardware-group storage size
through an optional callback. Allocate the common structure and private
storage together in common code, and free the allocation through its
hardware-group owner. Without the callback, allocate only the common
storage, as required by Wi-Fi 7. Give DP instances a direct pointer to
the shared group state and keep its lifetime tied to the hardware group.

Release referenced resources during architecture teardown before freeing
the group allocation.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c        |  7 +++++
 drivers/net/wireless/ath/ath12k/core.h        |  5 +---
 drivers/net/wireless/ath/ath12k/dp.c          | 28 +++++++++++++++++--
 drivers/net/wireless/ath/ath12k/dp.h          |  7 +++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  8 +++---
 5 files changed, 45 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 7546d7de5b1a..c2efe535e44b 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1937,6 +1937,12 @@ static struct ath12k_hw_group *ath12k_core_hw_group_alloc(struct ath12k_base *ab
 	if (!ag)
 		return NULL;
 
+	ag->dp_hw_grp = ath12k_dp_hw_group_alloc(ath12k_ab_to_dp(ab));
+	if (!ag->dp_hw_grp) {
+		kfree(ag);
+		return NULL;
+	}
+
 	ag->id = count;
 	list_add(&ag->list, &ath12k_hw_group_list);
 	mutex_init(&ag->mutex);
@@ -1962,6 +1968,7 @@ static void ath12k_core_hw_group_free(struct ath12k_hw_group *ag)
 
 	ath12k_core_free_wsi_info(ag);
 	list_del(&ag->list);
+	ath12k_dp_hw_group_free(ag->dp_hw_grp);
 	kfree(ag);
 
 	mutex_unlock(&ath12k_hw_group_mutex);
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1..df428954e4d6 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -925,10 +925,7 @@ struct ath12k_hw_link {
  * wiphy, protected with struct ath12k_hw_group::mutex.
  */
 struct ath12k_hw_group {
-	/* Keep dp_hw_grp as the first member to allow efficient
-	 * usage of cache lines for DP fields
-	 */
-	struct ath12k_dp_hw_group dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp;
 	struct ath12k_hw_link hw_links[ATH12K_GROUP_MAX_RADIO];
 	struct list_head list;
 	u8 id;
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 7d043366877b..9b7bfc8857c0 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -4,6 +4,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/overflow.h>
 #include "core.h"
 #include "dp_tx.h"
 #include "hif.h"
@@ -22,6 +23,27 @@ void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp)
 	dp->ops->device_deinit(dp);
 }
 
+size_t ath12k_dp_arch_get_hw_grp_priv_size(struct ath12k_dp *dp)
+{
+	if (!dp->ops->get_hw_grp_priv_size)
+		return 0;
+
+	return dp->ops->get_hw_grp_priv_size();
+}
+
+struct ath12k_dp_hw_group *ath12k_dp_hw_group_alloc(struct ath12k_dp *dp)
+{
+	size_t priv_size = ath12k_dp_arch_get_hw_grp_priv_size(dp);
+
+	return kzalloc(size_add(sizeof(struct ath12k_dp_hw_group), priv_size),
+		       GFP_KERNEL);
+}
+
+void ath12k_dp_hw_group_free(struct ath12k_dp_hw_group *dp_hw_grp)
+{
+	kfree(dp_hw_grp);
+}
+
 int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp)
 {
 	return dp->ops->rx_htt_setup(dp);
@@ -1510,13 +1532,14 @@ int ath12k_dp_cmn_device_init(struct ath12k_dp *dp)
 void ath12k_dp_cmn_hw_group_unassign(struct ath12k_dp *dp,
 				     struct ath12k_hw_group *ag)
 {
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = ag->dp_hw_grp;
 
 	lockdep_assert_held(&ag->mutex);
 
 	dp_hw_grp->dp[dp->device_id] = NULL;
 
 	dp->ag = NULL;
+	dp->dp_hw_grp = NULL;
 	dp->device_id = ATH12K_INVALID_DEVICE_ID;
 }
 
@@ -1524,11 +1547,12 @@ void ath12k_dp_cmn_hw_group_assign(struct ath12k_dp *dp,
 				   struct ath12k_hw_group *ag)
 {
 	struct ath12k_base *ab = dp->ab;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = ag->dp_hw_grp;
 
 	dp->ag = ag;
 	dp->device_id = ab->device_id;
 	dp_hw_grp->dp[dp->device_id] = dp;
+	dp->dp_hw_grp = dp_hw_grp;
 }
 
 void ath12k_dp_reoq_lut_addr_reset(struct ath12k_dp *dp)
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 54a426010292..9066e8f63d9e 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -434,6 +434,7 @@ struct ath12k_dp_arch_ops {
 			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args);
 	int (*device_init)(struct ath12k_dp *dp);
 	void (*device_deinit)(struct ath12k_dp *dp);
+	size_t (*get_hw_grp_priv_size)(void);
 	int (*rx_htt_setup)(struct ath12k_dp *dp);
 	int (*mlo_init)(struct ath12k_dp *dp);
 };
@@ -475,6 +476,7 @@ struct ath12k_device_dp_stats {
 
 struct ath12k_dp {
 	struct ath12k_base *ab;
+	struct ath12k_dp_hw_group *dp_hw_grp;
 	u32 mon_dest_ring_stuck_cnt;
 	u8 num_bank_profiles;
 	/* protects the access and update of bank_profiles */
@@ -676,6 +678,11 @@ int ath12k_dp_arch_rx_tid_delete_handler(struct ath12k_dp *dp,
 int ath12k_dp_arch_device_init(struct ath12k_dp *dp);
 void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp);
 
+size_t ath12k_dp_arch_get_hw_grp_priv_size(struct ath12k_dp *dp);
+
+struct ath12k_dp_hw_group *ath12k_dp_hw_group_alloc(struct ath12k_dp *dp);
+void ath12k_dp_hw_group_free(struct ath12k_dp_hw_group *dp_hw_grp);
+
 int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp);
 
 int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 1735273cc3da..82fd868245a6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -618,7 +618,7 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 					    int ring_id)
 {
 	struct ath12k_hw_group *ag = dp->ag;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct ieee80211_rx_status rx_status = {};
 	struct ath12k_skb_rxcb *rxcb;
 	struct sk_buff *msdu;
@@ -687,7 +687,7 @@ int ath12k_wifi7_dp_rx_process(struct ath12k_dp *dp, int ring_id,
 	struct ath12k_hw_group *ag = dp->ag;
 	struct ath12k_base *ab = dp->ab;
 	struct ath12k_hal *hal = dp->hal;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct list_head rx_desc_used_list[ATH12K_MAX_DEVICES];
 	int num_buffs_reaped[ATH12K_MAX_DEVICES] = {};
 	struct ath12k_rx_desc_info *desc_info;
@@ -1457,7 +1457,7 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp *dp, struct napi_struct *nap
 	struct ath12k_base *ab = dp->ab;
 	struct ath12k_hal *hal = dp->hal;
 	struct ath12k_hw_group *ag = dp->ag;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct ath12k_dp *partner_dp;
 	struct list_head rx_desc_used_list[ATH12K_MAX_DEVICES];
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
@@ -2029,7 +2029,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12k_dp *dp,
 	struct ath12k *ar;
 	struct ath12k_pdev_dp *dp_pdev;
 	struct ath12k_hw_group *ag = dp->ag;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct ath12k_dp *partner_dp;
 	struct dp_rxdma_ring *rx_ring;
 	struct hal_rx_wbm_rel_info err_info;
