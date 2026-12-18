Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577147;
	b=KPY1rC336LUhgkP6jIHkak6KJWzoXqC+RR1UcBhGgp82Oz5InAkgmsnhxbPF+I+XYkd7
	 x2uXeM10KJ0yDRAGU2SW3NItSZHN+yTDswiLtQ+vQ2bQ0c6Dmy43uYoUoWoM3Yf2yC5qH
	 Qi4QPzlx8OQ12mDjU4EpUNbOT2MhQXEDNQUFoTpZ2NgRs2GEnyiMs75oqCbrF92v2QGZm
	 OcmvX2h2IFRwXOzKsAG2p8+nOPqeSizGnnyPZhfYEyfoR96POaJgPVlJTgBPGjUWPP83N
	 kN/wM11ZleRNOcezJ11h13SyzPo+umiPqjQbFncq7bDLjJZ3LEBCltDJg83hGYVASFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AUT85du380ijDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=;
	b=aGnJQYdrFrgMcJBrvIg8jhuACEOuSS7r+SnSjCrXgcbVlM+Sl/WaJQ9HBSv3qA2Kfl9b
	 JQk9SJDnghEPC8YaGdrGJEndT1lXHGOAcgBPS6EdLfFtBla7FsC0X+OoBITnNss4ovggS
	 /VxFGapFyP+7v2Lb82enyQJ8hhwh6Sb/AnF1mgzQrTgw/bWO/QcgDLaDpsaHtao6Ip9xJ
	 yZkZVtTOjAYZ71L6ittPFtzUWhB4TKZIFXw3avtjwUSrIXaxPTRIe1Sxc7rW+/O/Zwcny
	 cX5bA20N3zARmM3oQPKIB3VmM1dCM8A3dKLApUpPh80Zu+hZ0LXEA+Qg6pt0/FtALRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOkNHIqJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVlzq09M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9582606A333
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9582606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOkNHIqJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVlzq09M
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KjNb1693206
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AUT85du380i
	jDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=; b=SOkNHIqJhI92sHZWgJ7QRcxTW63
	ikxGkcF+m/ezsjI18OY2eMh2E50TO15+FjSTmbmp7P3p9UdezD7nhja65mqBRFdq
	COGLXyrDZKYpPau8fE6RF6GJeAn1cBDHmuseCyyfbfQg2mmlpOv9qjmUWBmzLoJH
	lzC3Ss4wvg9TMN/Qxc9l47kQNLK2BzCjR6d6jMRnUPYJFuSCmhBbetItnS0mMcaP
	CcvLlkNSCZlWR/r25x1fSJgvx7yI3Rc7dPFVOxr6BAwfOibs5tuZvfgVVYtrmgDp
	sEXWYHqhiPXVOOOiApLNmaVUSyl5H1n3t45f+/BcIudhaTp3O2KCIcY+vFw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp04g1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:59:04 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso2009957c88.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577143; x=1798181943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUT85du380ijDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=;
        b=iVlzq09MhpvcNtF7HJ+cTld7JgaMDpbEm2dWooM5uz9iNJWSL+7nFOZaJsJl43JLg3
         XcCIJrByj8k/uz86XPdlGAxMYfYwgzZUoYebh+KhDhQ3FZyoAbSZsVXFG2zCPlY5X4dn
         RbG2udLPR4JvuGGz7Ftr9Wzc50pWJMsBSb+Xa8JKfE0jtMYHUXTMXHYm3fqyuPX9Uj7P
         Nb46BXj7mCt7xZnQGE6v7fk3Pe/fCAmc2tG2x8+1JDQ73cu+Lr9JHoWgHGt/DHKUuCuw
         1JfL5od1XB+m7gL/YMVV0cnsSbz+XiEFuXeKvlgbUZ1sMvtMQCaqtDf023U0fDmaJu/0
         ZnRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577143; x=1798181943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AUT85du380ijDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=;
        b=wU8jvCDGETSj41kU1Uuha+jc8snQhletJ45EIH7B+xBhA514D3dtmj4K4QoOGguaYe
         wosTJ8P2CyggdyOiqc1J8kmua3lbLwiJAGJaypICtnJGL0sFhC+zBwGIJBqw4LriCXVs
         yI6mM2rmicmnztEvlxgjGhiPJFTXraYL6Rva2bVy6T7QBxK/wGBh9wbhlBpsSNYERV+k
         oRsIuIK3cxE93xjGkYOHOYZuIN59YIdlPk9CP47XKoV/qVREbUJVhL0/u3PmxMLSzWjN
         R3MX9QBHlzl10LTydpEVGqC1NQ3ouitQHrq0bfovZXQG9i7knOImFfxyfNFCuVl1Raci
         cFgQ==
X-Gm-Message-State: AB4q+uHgTYn/FMPKoibCGSeE8mjsd03SdjsnPT7GmMXhmzRxx86FH659
	UZKdKIgyzHXQq6o+WMD2nMmP/SC56mFnHlNGmqzYneQsJmvsvtSnGyg7rIWyZqS/boeFqypm+z6
	30YYzXS74XzHW2iqchGnpJxBFhfDSy5g+2C0wkNpPxlQfrmEeSpji5OAqwYXRQ/ZdvtMvMQ==
X-Gm-Gg: AZFdTZfqoz5+nj6MoOh9zHiYY1MJzk022+2xkwOIGHmO8iQw8NLYKfTebKj0dG8Fjzi
	dBujyLIqU+O9znn05HCWiJh9sX22n8eyumn5NpkvRASr53An0Lvk6CV/sBshMwdBSmXuvrLAVxn
	pEYEG/WyMAm/s43A485H1DZzclJWENGvMKVqsQxTzDyuCQTB0ywXjDKvSfpnZ1Avo4ahaaTNQqP
	JPqGI1vEsqPFSeZw2WK4iA16/QY8gFDw6XcJLCQLi84a39iY2GDiHA/YGObAT+0Wn1iD37uawSY
	SxFMXQK129RaqgS+bFEI84QrL+QXAYDVpYHZONIuYtiCINzkdFbP78fizpuEkLxZpjw6+48u4H8
	MyLo7XWWI2ulFCVNVAmgFxgl3emI1MQeQ37f0psUOgMMPG5rwODcL6Aup6DZMxyxsDjieHusNL6
	z9TnW3//P0yKrGpPs1xf0QwJG7CjzZ0F62WO0DwN1jZSP4V135fs1TmCvM1Vt6QSuyy0eOGoqe2
	HRi1Q==
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr4193198c88.17.1797577143244;
        Thu, 17 Dec 2026 22:59:03 -0800 (PST)
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr4193185c88.17.1797577142629;
        Thu, 17 Dec 2026 22:59:02 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.59.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:59:02 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 7/9] wifi: ath12k: abstract pdev lifecycle behind arch ops
Date: Fri, 18 Dec 2026 12:28:18 +0530
Message-ID: <20261218065820.2192534-8-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: hKNyqTSP1RX95IEMempyJ3PLwSeRpHLu
X-Proofpoint-ORIG-GUID: hKNyqTSP1RX95IEMempyJ3PLwSeRpHLu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX8Felt7V7NWpy
 I6xN25CHGR8RqeND0UMUvqN2SH0ZF0QtRVtn58FvTCzXTyj6uXDXFcuDd59wV5QZMjQ2ziBAxCo
 dNuDpXw2GG49ZS9HWcppGofYpZZB9XLM4CVWLoiH5ZNd/NX33EsI9mXlz/NL5J1Hv5X1wSGIwSu
 iAZBUcgsvFgUVvFYxdj33rXwLok79OXq99OXDO85AoX7mvuF6CgQQDHWiX4rztG4tYG4F8ZHMH7
 Wf6UIZZYmvdtla5OM4IoNJq2iU5hXGQhD31gjTAa9JkV5yeyw/WMJM8HdX5bb877Y/7KCLIA/P1
 DNSOsWeAcmvcJ5xZWh8gvwP6npVXZT/dlBBRRJvlsDYScXC9vG50f6llxtK+SYnRXjVxEi8ErUw
 izljwxh1QbP3U0aywx5EPlOJwwV2N+7K7M/FeWPjpj+yI0RHgvna2mpX4OZt5uOQgnU+tg3PqGK
 tOBHDztIqo9f2bbBzMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX/7gjsPJkjzct
 yxZFf3lZ/hG5NbLqML6vQ8ljaljzvqJ1TqUxyyAyx5rhXOHNj6mIRvTororoEMSNkoUdCsAp+ed
 Ru7ZP+fX3FoJT/HSNmDFZSouiGXIiHM=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d9b8 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=K4UjSxdSS9xBj5_KRcIA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

Common pdev and MLO setup directly call Wi-Fi 7 RX HTT configuration
and partner cookie-conversion helpers. These hardware-specific calls
prevent other generations from providing their own setup.

Route RX HTT configuration and DP MLO initialization through architecture
operations. Move RX HTT setup into the Wi-Fi 7 implementation while
preserving the existing pdev allocation and cleanup.
Pass the DP context to the RX HTT operation and derive the base pointer
inside the Wi-Fi 7 implementation for the existing HTT helpers.

Keep partner RX cookie-conversion setup in the Wi-Fi 7 MLO operation.
Expose the shared CMEM programming helper for both device cookie
initialization and Wi-Fi 7 partner mappings, and remove the exported
partner setup helper from common code. Move the descriptor type enum
to the common header with the shared helper declaration.

Remove the stale TODO requesting HTT setup verification for QCN9274.
The RX HTT setup has been verified with working RX traffic on QCN9274.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c        |  3 +-
 drivers/net/wireless/ath/ath12k/dp.c          | 41 ++++-------
 drivers/net/wireless/ath/ath12k/dp.h          | 14 +++-
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 72 -------------------
 drivers/net/wireless/ath/ath12k/dp_rx.h       |  1 -
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 21 ++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 71 ++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |  1 +
 9 files changed, 123 insertions(+), 102 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 7196d0fae308..3199f4be22f2 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -23,6 +23,7 @@
 #include "wow.h"
 #include "dp_cmn.h"
 #include "peer.h"
+#include "dp.h"
 #include "qmi.h"
 
 unsigned int ath12k_debug_mask;
@@ -1158,7 +1159,7 @@ static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
 		return ret;
 
 	for (i = 0; i < ag->num_devices; i++) {
-		ret = ath12k_dp_partner_cc_init(ag->ab[i]);
+		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(ag->ab[i]));
 		if (ret)
 			goto err_mlo_teardown;
 	}
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index c2b15e682e9a..7d043366877b 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -12,11 +12,6 @@
 #include "peer.h"
 #include "dp_cmn.h"
 
-enum ath12k_dp_desc_type {
-	ATH12K_DP_TX_DESC,
-	ATH12K_DP_RX_DESC,
-};
-
 int ath12k_dp_arch_device_init(struct ath12k_dp *dp)
 {
 	return dp->ops->device_init(dp);
@@ -27,6 +22,16 @@ void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp)
 	dp->ops->device_deinit(dp);
 }
 
+int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp)
+{
+	return dp->ops->rx_htt_setup(dp);
+}
+
+int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp)
+{
+	return dp->ops->mlo_init(dp);
+}
+
 void ath12k_dp_peer_cleanup(struct ath12k *ar, int vdev_id, const u8 *addr)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -844,7 +849,7 @@ int ath12k_dp_pdev_alloc(struct ath12k_base *ab)
 	int ret;
 	int i;
 
-	ret = ath12k_dp_rx_htt_setup(ab);
+	ret = ath12k_dp_arch_rx_htt_setup(dp);
 	if (ret)
 		goto out;
 
@@ -1279,9 +1284,8 @@ static int ath12k_dp_cc_desc_init(struct ath12k_base *ab)
 	return 0;
 }
 
-static int ath12k_dp_cmem_init(struct ath12k_base *ab,
-			       struct ath12k_dp *dp,
-			       enum ath12k_dp_desc_type type)
+int ath12k_dp_cmem_init(struct ath12k_base *ab, struct ath12k_dp *dp,
+			enum ath12k_dp_desc_type type)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
 	u32 cmem_base, val, addr;
@@ -1320,24 +1324,7 @@ static int ath12k_dp_cmem_init(struct ath12k_base *ab,
 
 	return 0;
 }
-
-int ath12k_dp_partner_cc_init(struct ath12k_base *ab)
-{
-	struct ath12k_hw_group *ag = ab->ag;
-	int i, ret;
-
-	for (i = 0; i < ag->num_devices; i++) {
-		if (ag->ab[i] == ab)
-			continue;
-
-		ret = ath12k_dp_cmem_init(ab, ath12k_ab_to_dp(ag->ab[i]),
-					  ATH12K_DP_RX_DESC);
-		if (ret)
-			return ret;
-	}
-
-	return 0;
-}
+EXPORT_SYMBOL(ath12k_dp_cmem_init);
 
 static u32 ath12k_dp_get_num_spt_pages(struct ath12k_base *ab)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 884f01af844a..54a426010292 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -26,6 +26,11 @@ struct ath12k_dp_rx_tid;
 struct ath12k_dp_rx_tid_rxq;
 struct ath12k_dp_vif;
 
+enum ath12k_dp_desc_type {
+	ATH12K_DP_TX_DESC,
+	ATH12K_DP_RX_DESC,
+};
+
 struct ath12k_dp_profile_params {
 	u32 tx_comp_ring_size;
 	u32 rxdma_monitor_buf_ring_size;
@@ -429,6 +434,8 @@ struct ath12k_dp_arch_ops {
 			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args);
 	int (*device_init)(struct ath12k_dp *dp);
 	void (*device_deinit)(struct ath12k_dp *dp);
+	int (*rx_htt_setup)(struct ath12k_dp *dp);
+	int (*mlo_init)(struct ath12k_dp *dp);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -669,6 +676,10 @@ int ath12k_dp_arch_rx_tid_delete_handler(struct ath12k_dp *dp,
 int ath12k_dp_arch_device_init(struct ath12k_dp *dp);
 void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp);
 
+int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp);
+
+int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp);
+
 static inline void ath12k_dp_get_mac_addr(u32 addr_l32, u16 addr_h16, u8 *addr)
 {
 	memcpy(addr, &addr_l32, 4);
@@ -834,7 +845,6 @@ ath12k_dp_rxdma_buf_ring_size(const struct ath12k_dp_profile_params *p)
 
 u8 ath12k_dp_drv_link_id_to_device_id(struct ath12k_hw_group *ag, u8 drv_link_id);
 void ath12k_dp_vdev_tx_attach(struct ath12k *ar, struct ath12k_link_vif *arvif);
-int ath12k_dp_partner_cc_init(struct ath12k_base *ab);
 int ath12k_dp_pdev_alloc(struct ath12k_base *ab);
 void ath12k_dp_pdev_pre_alloc(struct ath12k *ar);
 void ath12k_dp_pdev_free(struct ath12k_base *ab);
@@ -861,6 +871,8 @@ int ath12k_dp_srng_common_setup(struct ath12k_base *ab);
 void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab);
 void ath12k_dp_cc_cleanup(struct ath12k_base *ab);
 int ath12k_dp_cc_init(struct ath12k_base *ab);
+int ath12k_dp_cmem_init(struct ath12k_base *ab, struct ath12k_dp *dp,
+			enum ath12k_dp_desc_type type);
 int ath12k_dp_reoq_lut_setup(struct ath12k_base *ab);
 int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc);
 void ath12k_wbm_idle_ring_cleanup(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index 25c1f915defd..e320b5b7a38c 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -909,6 +909,7 @@ int ath12k_dp_tx_htt_srng_setup(struct ath12k_base *ab, u32 ring_id,
 
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_tx_htt_srng_setup);
 
 int ath12k_dp_tx_htt_h2t_ver_req_msg(struct ath12k_base *ab)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index f9554daa3e4b..f7e4385430cb 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1613,78 +1613,6 @@ void ath12k_dp_rx_pdev_free(struct ath12k_base *ab, int mac_id)
 	ath12k_dp_rx_pdev_srng_free(ar);
 }
 
-int ath12k_dp_rx_htt_setup(struct ath12k_base *ab)
-{
-	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	u32 ring_id;
-	int i, ret;
-
-	/* TODO: Need to verify the HTT setup for QCN9224 */
-	ring_id = dp->rx_refill_buf_ring.refill_buf_ring.ring_id;
-	ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, 0, HAL_RXDMA_BUF);
-	if (ret) {
-		ath12k_warn(ab, "failed to configure rx_refill_buf_ring %d\n",
-			    ret);
-		return ret;
-	}
-
-	if (ab->hw_params->rx_mac_buf_ring) {
-		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-			ring_id = dp->rx_mac_buf_ring[i].ring_id;
-			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
-							  i, HAL_RXDMA_BUF);
-			if (ret) {
-				ath12k_warn(ab, "failed to configure rx_mac_buf_ring%d %d\n",
-					    i, ret);
-				return ret;
-			}
-		}
-	}
-
-	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++) {
-		ring_id = dp->rxdma_err_dst_ring[i].ring_id;
-		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
-						  i, HAL_RXDMA_DST);
-		if (ret) {
-			ath12k_warn(ab, "failed to configure rxdma_err_dest_ring%d %d\n",
-				    i, ret);
-			return ret;
-		}
-	}
-
-	if (ab->hw_params->rxdma1_enable) {
-		ring_id = dp->rxdma_mon_buf_ring.refill_buf_ring.ring_id;
-		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
-						  0, HAL_RXDMA_MONITOR_BUF);
-		if (ret) {
-			ath12k_warn(ab, "failed to configure rxdma_mon_buf_ring %d\n",
-				    ret);
-			return ret;
-		}
-	} else {
-		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-			ring_id =
-				dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, i,
-							  HAL_RXDMA_MONITOR_STATUS);
-			if (ret) {
-				ath12k_warn(ab,
-					    "failed to configure mon_status_refill_ring%d %d\n",
-					    i, ret);
-				return ret;
-			}
-		}
-	}
-
-	ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
-	if (ret) {
-		ath12k_warn(ab, "failed to setup rxdma ring selection config\n");
-		return ret;
-	}
-
-	return 0;
-}
-
 int ath12k_dp_mon_rx_alloc(struct ath12k_base *ab)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.h b/drivers/net/wireless/ath/ath12k/dp_rx.h
index 011d61b8d447..94b6a6b8ff63 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.h
@@ -234,7 +234,6 @@ int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab,
 				   struct dp_rxdma_ring *rx_ring);
 int ath12k_dp_rx_pdev_reo_setup(struct ath12k_base *ab);
 void ath12k_dp_rx_pdev_reo_cleanup(struct ath12k_base *ab);
-int ath12k_dp_rx_htt_setup(struct ath12k_base *ab);
 int ath12k_dp_mon_rx_alloc(struct ath12k_base *ab);
 void ath12k_dp_mon_rx_free(struct ath12k_base *ab);
 int ath12k_dp_rx_pdev_alloc(struct ath12k_base *ab, int pdev_idx);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index 6cc98fe96959..391393c31b59 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -427,6 +427,25 @@ static int ath12k_wifi7_dp_device_init(struct ath12k_dp *dp)
 	return ret;
 }
 
+static int ath12k_wifi7_dp_mlo_init(struct ath12k_dp *dp)
+{
+	struct ath12k_hw_group *ag = dp->ab->ag;
+	struct ath12k_base *ab = dp->ab;
+	int i, ret;
+
+	for (i = 0; i < ag->num_devices; i++) {
+		if (ag->ab[i] == ab)
+			continue;
+
+		ret = ath12k_dp_cmem_init(ab, ath12k_ab_to_dp(ag->ab[i]),
+					  ATH12K_DP_RX_DESC);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.service_srng = ath12k_wifi7_dp_service_srng,
 	.tx_get_vdev_bank_config = ath12k_wifi7_dp_tx_get_vdev_bank_config,
@@ -445,6 +464,8 @@ static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.peer_delete = ath12k_wifi7_dp_peer_delete,
 	.device_init = ath12k_wifi7_dp_device_init,
 	.device_deinit = ath12k_wifi7_dp_device_deinit,
+	.rx_htt_setup = ath12k_wifi7_dp_rx_htt_setup,
+	.mlo_init = ath12k_wifi7_dp_mlo_init,
 };
 
 struct ath12k_dp *ath12k_wifi7_dp_device_alloc(struct ath12k_base *ab)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index c7ef797b4ff2..1735273cc3da 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1646,6 +1646,77 @@ ath12k_wifi7_dp_rx_null_q_desc_sg_drop(struct ath12k_dp *dp, int msdu_len,
 	}
 }
 
+int ath12k_wifi7_dp_rx_htt_setup(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	u32 ring_id;
+	int i, ret;
+
+	ring_id = dp->rx_refill_buf_ring.refill_buf_ring.ring_id;
+	ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, 0, HAL_RXDMA_BUF);
+	if (ret) {
+		ath12k_warn(ab, "failed to configure rx_refill_buf_ring %d\n",
+			    ret);
+		return ret;
+	}
+
+	if (ab->hw_params->rx_mac_buf_ring) {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
+			ring_id = dp->rx_mac_buf_ring[i].ring_id;
+			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
+							  i, HAL_RXDMA_BUF);
+			if (ret) {
+				ath12k_warn(ab, "failed to configure rx_mac_buf_ring%d %d\n",
+					    i, ret);
+				return ret;
+			}
+		}
+	}
+
+	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++) {
+		ring_id = dp->rxdma_err_dst_ring[i].ring_id;
+		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
+						  i, HAL_RXDMA_DST);
+		if (ret) {
+			ath12k_warn(ab, "failed to configure rxdma_err_dest_ring%d %d\n",
+				    i, ret);
+			return ret;
+		}
+	}
+
+	if (ab->hw_params->rxdma1_enable) {
+		ring_id = dp->rxdma_mon_buf_ring.refill_buf_ring.ring_id;
+		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
+						  0, HAL_RXDMA_MONITOR_BUF);
+		if (ret) {
+			ath12k_warn(ab, "failed to configure rxdma_mon_buf_ring %d\n",
+				    ret);
+			return ret;
+		}
+	} else {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
+			ring_id =
+				dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
+			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, i,
+							  HAL_RXDMA_MONITOR_STATUS);
+			if (ret) {
+				ath12k_warn(ab,
+					    "failed to configure mon_status_refill_ring%d %d\n",
+					    i, ret);
+				return ret;
+			}
+		}
+	}
+
+	ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup rxdma ring selection config\n");
+		return ret;
+	}
+
+	return 0;
+}
+
 static int ath12k_wifi7_dp_rx_h_null_q_desc(struct ath12k_pdev_dp *dp_pdev,
 					    struct sk_buff *msdu,
 					    struct hal_rx_desc_data *rx_info,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h
index 3da80da19ced..916e3d0e0a1d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h
@@ -59,4 +59,5 @@ ath12k_wifi7_dp_rxdesc_mpdu_valid(struct ath12k_base *ab,
 				  struct hal_rx_desc *rx_desc);
 int ath12k_wifi7_dp_rx_tid_delete_handler(struct ath12k_base *ab,
 					  struct ath12k_dp_rx_tid_rxq *rx_tid);
+int ath12k_wifi7_dp_rx_htt_setup(struct ath12k_dp *dp);
 #endif
