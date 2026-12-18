Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593998;
	b=Pv4/30pR8qAFh6JplrMuaCcI9ilYGc0Ngp9D+pXcbc3ncWw17bRtw101ZhuUc9xu+JlI
	 S7D3b5cSudkEg44+iCjhDM3kmdboFbv50FCJVgKbhBRe+5xJoky0CQrtG5vBYXBsUXW08
	 2eAwaa8EqoTjwVUvp1vtUlegwWd5RxMdN3NcKG7q3ZBkUbtZoiyRqQqybkY4WgiO7T63c
	 2u1jYrXATu+9kGTurA18MeCGeu+lsLwCSr1FJToAoGr/hc9m4GruAIqwgM5Clh3e8SP/N
	 L4bhgRskrlCHMSZFOayb4j2eM1JgayqilrnIUm6tCZXJENKiD2nKjxA4+OHypgy+cBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dboqn4aDuJsKgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=;
	b=B9Lh0TYDnix8R78keSkSRnlWoz0LJANprxJKyodTiCrv4Hlc1MrneqKrIVZt67XWLGbG
	 s0zVdDrE4/v4WtQApwnQYljX4PUeR9EJOnLts5hQMgXiTzsTf2iOeJqVWEANuSkH8QGuy
	 Yrqks4M8b/Y8irhQOPjYwYk1RbVqaJTry0V2arCvDvPZBD0sbvZ9JalR0jcN9jz57iOfL
	 1nRPkJN4w6Sloiax2vUJuuUy84rYfJk6nCp23e223tny/+VEYGjIzI6yJbANmX37SHOLa
	 O90ALXQiMc6fE/KPJ2IRl4ur+9UpV5JNoQJlSyPtsCOvBzjCu68vOjyLXUsrVi0+ftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntbQFIUx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTToPuS8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E64606A32F
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E64606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntbQFIUx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTToPuS8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pss81844289
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dboqn4aDuJs
	KgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=; b=ntbQFIUxl+QEySsobRB9G76YbZd
	ARJ8uc1q4YETbl5JqKyb+ucPXi1K/v0FYpwUr0plEc8+ZCouo7j95g3NTznB5MoK
	qbVHNnjeimST17zMePA2mhbkkYqE5+7fVjrKEqOjxPDGALT4egx3Rrfk12TYz6lA
	ndPUaSjhNP421hMw7INv7TJOpl97E01VrwLOWbhpGLUbn7z97j8IVIwi5C56NKs1
	Uooy64qcc9EzCcLL/W4EAtY339Mee/myhzV/eoWhzanh0YkcN3cuJFhfiFxR6hFo
	mXFkhS7e/vljL7z2t16BZEyJU5soD/V14yVDdtlEJjzlHZLn11ozGq5cElQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1940-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:56 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a489564e1so2019636eec.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593996; x=1798198796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dboqn4aDuJsKgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=;
        b=JTToPuS8zf7W9ilcOk0KRNRirvXejS3KSvtllhppuRk1V6txiwrvOpSptsa37RnL7e
         CTsfZAbAbgdhxLsQf3CuWBFlpkt/DYoxDLpMyOha6oTmuc5gwE8/QuLqdJ6ttaBaWmfk
         ZYKO9oKkR52vai/sPLBv5zzEtIqgA8Cx/yV3C/XpUjE2faPJseQsxCA0zFt4EyHVR5mi
         NEr12P8d4I/naBUWg7V6FTwf1ZMKe4CpRM+AoYAMNYDJ5Zgu2V3LTUBKrkN2bf1uciwX
         hW4Zc+YLhOGXnkKgYhuGaF6Hr+Jfmhf4rBoRf0BaXgx3HSPrB7kCT3oFth6BkwxJMptm
         oj4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593996; x=1798198796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dboqn4aDuJsKgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=;
        b=qdta8hPUJFvNNq1fpSQM2K7d6Vm6U35wGvI+nUX/rCPOQ3c9XFsro5WJujmd7sNA3o
         sjjvnO6IE6SVEC1e1V07q1ZnOc+BoiAxSLIx6hN1BF3xQdDXn/s89SDeJauwskGKAPoN
         ZH3T6hfjoUOU/hyCC0L8M1IpvjXTRnIC19rVjcaOhiKs8YgCfxas2m5NeVbuEq9jBuJO
         6sHkUB2dyojVTmLnp/BYYoB1061pxBnEMrAVZun+RjOi2N4wfcMIsz50xoUDwUuL1/T8
         wTbJUYpMy8AGihALTlw94inl7cnaizYUUj2GavprvnyFBCdExkCZUbcycG0gzSIhSNKi
         k2vA==
X-Gm-Message-State: AB4q+uHrp8rpsBgDzLpUsYKraw5UGTdr1GKB2ETGHMFjsVnrWDVN2dCh
	Osq053ZSpjwoCgwW8OcYMP1qiSEQ/p7RPDWZAOYp4zEeNo1Kn1QSYXnKd3RtNxGKneBo38rLcsw
	O581tr2xqJEjHuBiwhPBXwvri36gmwWMd1lgi53trTxKhhADY2bj+P5X6+ipKyRreBjNlow==
X-Gm-Gg: AZFdTZdEYBfoFrrlv0dqu5gTmhnH37/9hCJBt7cBd9lqyjCnhXTh/OXxqokIroQ4FY5
	nVXIsJ1PrzZpr23jKzUQz2Z/sUuRemuyRqd6x9/FaTOSmrZ9NQwCtS7j/GeL8gY+wgAkqT5LUGb
	/Wph1l86ciRrMbSauKbb7rzUgivFndDM1Gwow49ua5rDt4iE7RCpds15YGjG0tyA3q5htgnZKfZ
	wXuVlmSc9mUUZ7NY8djlNWf0r85Z/nBTvvLrjs4HdFkCKABNCAKqp3k/ZFs6DS5IXnH9ceieMsa
	kaR4iFt8of6Qv4WpvtXxSSPTjaOtswLvjdg3t0p2lDFW7l4SrDK2UNV1EgW5y4ZJtUgyvjoLsLE
	zMiLb2Sr94AXn2QAt7t4xzO01lzJidZlskK/Jof2wKmI/FQ3Ay3Hr2W9aDPzw2TI3SnZyARS7rz
	pd8UK9hYmB8Hv9VWZ64m+DavOxCd2g8SoYrVwHBKumS5mdApkARWvMWs4HYCxm7s47KNVvSUTLY
	4Um
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1710868eec.30.1797593995415;
        Fri, 18 Dec 2026 03:39:55 -0800 (PST)
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1710829eec.30.1797593994637;
        Fri, 18 Dec 2026 03:39:54 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:54 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 13/15] wifi: ath12k: select the QCN9575 compact RX descriptor layout
Date: Fri, 18 Dec 2026 17:09:05 +0530
Message-ID: <20261218113907.2492733-14-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: R-dBZQOphz95-wSIyRJe8VK8CH8S4Ogd
X-Proofpoint-ORIG-GUID: R-dBZQOphz95-wSIyRJe8VK8CH8S4Ogd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX60g0qp7os8rz
 vpYluxcNem4NIuatcOsfIXB3MtmoluIvxkYVo/9NrZP8JOwVrOHIPBfLc9Dvk2TiJUgQf163qvm
 QYkh1NP9+JWUlXHximaeZMfS5sbt97syEe3WYGRbCY09pJi0/44Dc9Y9n8lkXnIeoLs6bWsaUac
 Nm9BVVGiurCrjvvPx5X03691pMA99P4BxzdVzeJf27Z86YsO9AOQXwpRRq0uRNcrtVmYLCXnFZ/
 mSiFvOcC2Hfw6Y+APQkYSTOVt4eKAlaPV1YnJsvIu8B1RRDsJu3bbmumVTfcADlQwgDnDKX8BpN
 LL9MibFsbu1cUV+Mf823LnVE4oWSxdW7orMmdTFlnmuf8vAuAJGrcZ8yQW8PdmzJjz4smsLmkwA
 CzpvdcBQy1ZqSo6RHt3mCviCTan/haSAmMP6uGyF5yUlnf1wr2kEGdyDVUwG0esC8oJ5SVJvVlG
 g3gPgss2wNPnGBLLUyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXyioYadilwFVP
 VMvB3gQtgTyjyPpdNYDDuAUz6XX+ihG/gqOFEzaWCsZR64G+8Bb/Gnx5l+k7AijOtMh7CMIs6et
 3m5AR/PnQdyYYpGnkyTSoQfsZHiWdfE=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b251b8c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Wp4EDPKZOxQ-2j8xvjsA:9 a=FJplFmu-bi3v9FsC:21 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

QCN9575 supports compact receive descriptors containing selected words
from the MPDU-start and MSDU-end hardware layouts. Datapath setup needs
the corresponding descriptor size for receive-buffer configuration.

Define the final QCN9575 compact receive descriptor structures together
with the MPDU-start and MSDU-end word-selection masks that determine
their layout. Select their size through the hardware version table during
ath12k_wifi8_hal_init(). Include only the compact layout used by datapath
setup; omit the unused full hardware layouts. Store the compact layout
directly in struct hal_rx_desc without a single-member union.
Preserve the field descriptions as reference for the non-compact
hardware layout, including fields omitted from the compact descriptor.
The word-selection masks and compact structures define which fields
are available to datapath code.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   |   3 +
 .../wireless/ath/ath12k/wifi8/hal_rx_desc.h   | 355 ++++++++++++++++++
 2 files changed, 358 insertions(+)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h

diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index f3278e2f804f..ec96ca372cda 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -9,6 +9,7 @@
 #include "hal.h"
 #include "hal_desc.h"
 #include "hal_qcn9575.h"
+#include "hal_rx_desc.h"
 
 static const struct ath12k_hal_rdi_mapping qcn9575_rdi_mapping[HAL_WIFI8_RDI_MAP_SIZE] = {
 	{ DESTINATION_RING_CTRL_SW0,    SOURCE_RING_CTRL_DATA },    /* 0 - DP ERR */
@@ -55,6 +56,7 @@ static const struct ath12k_hw_version_map ath12k_wifi8_hw_ver_map[] = {
 		.hw_regs = &qcn9575_regs,
 		.hal_ops = &hal_qcn9575_ops,
 		.hal_params = &qcn9575_hal_params,
+		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9575_compact),
 		.rdi_mapping = qcn9575_rdi_mapping,
 	},
 };
@@ -69,6 +71,7 @@ void ath12k_wifi8_hal_init(struct ath12k_base *ab)
 	hal->regs = ath12k_wifi8_hw_ver_map[hw_rev].hw_regs;
 	hal->ops = ath12k_wifi8_hw_ver_map[hw_rev].hal_ops;
 	hal->hal_params = ath12k_wifi8_hw_ver_map[hw_rev].hal_params;
+	hal->hal_desc_sz = ath12k_wifi8_hw_ver_map[hw_rev].hal_desc_sz;
 	hal->rdi_mapping = ath12k_wifi8_hw_ver_map[hw_rev].rdi_mapping;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h
new file mode 100644
index 000000000000..b088fb793581
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h
@@ -0,0 +1,355 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_WIFI8_HAL_RX_DESC_H
+#define ATH12K_WIFI8_HAL_RX_DESC_H
+
+/* QCN9575 RXDMA selects MPDU-start words in 64-bit groups. */
+#define QCN9575_MPDU_START_SELECT_PN_31_0			BIT(2)
+#define QCN9575_MPDU_START_SELECT_PN_95_32			BIT(3)
+#define QCN9575_MPDU_START_SELECT_INFO2				BIT(5)
+#define QCN9575_MPDU_START_SELECT_PEER_MDATA			BIT(6)
+#define QCN9575_MPDU_START_SELECT_INFO4_INFO5			BIT(7)
+#define QCN9575_MPDU_START_SELECT_FRAME_CTRL_DURATION_ADDR1_31_0	BIT(8)
+#define QCN9575_MPDU_START_SELECT_ADDR2_47_0_ADDR1_47_32	BIT(9)
+#define QCN9575_MPDU_START_SELECT_ADDR3_47_0_SEQ_CTRL		BIT(10)
+#define QCN9575_MPDU_START_SELECT_ADDR4_47_0_QOS_CTRL		BIT(11)
+
+#define QCN9575_MPDU_START_WMASK (QCN9575_MPDU_START_SELECT_PN_31_0 |		\
+		QCN9575_MPDU_START_SELECT_PN_95_32 |			\
+		QCN9575_MPDU_START_SELECT_INFO2 |			\
+		QCN9575_MPDU_START_SELECT_PEER_MDATA |			\
+		QCN9575_MPDU_START_SELECT_INFO4_INFO5 |			\
+		QCN9575_MPDU_START_SELECT_FRAME_CTRL_DURATION_ADDR1_31_0 |	\
+		QCN9575_MPDU_START_SELECT_ADDR2_47_0_ADDR1_47_32 |	\
+		QCN9575_MPDU_START_SELECT_ADDR3_47_0_SEQ_CTRL |		\
+		QCN9575_MPDU_START_SELECT_ADDR4_47_0_QOS_CTRL)
+
+/*
+ * rx_mpdu_start_qcn9575_compact is determined by QCN9575_MPDU_START_WMASK.
+ * If the mask value changes, the structure must also change.
+ */
+struct rx_mpdu_start_qcn9575_compact {
+	__le32 rsvd0;
+	__le32 pn[3];
+	__le32 info2;
+	__le32 rsvd1;
+	__le32 peer_meta_data;
+	__le32 rsvd2;
+	__le32 info4;
+	__le32 info5;
+	__le16 frame_ctrl;
+	__le16 duration;
+	u8 addr1[ETH_ALEN];
+	u8 addr2[ETH_ALEN];
+	u8 addr3[ETH_ALEN];
+	__le16 seq_ctrl;
+	u8 addr4[ETH_ALEN];
+	__le16 qos_ctrl;
+} __packed;
+
+/*
+ * rx_mpdu_start
+ *
+ * reo_destination_indication
+ *		The Rx Destination Indicator (RDI) used to select a REO
+ *		destination after MPDU-level reordering.
+ *
+ * lmac_peer_id_msb
+ *
+ *		If use_flow_id_toeplitz_clfy is set and lmac_peer_id_msb
+ *		is 2'b00, Rx OLE uses a REO destination indication of {1'b1,
+ *		hash[3:0]} using the chosen Toeplitz hash from Common Parser
+ *		if flow search fails.
+ *		If use_flow_id_toeplitz_clfy is set and lmac_peer_id_msb
+ *		is not 2'b00, Rx OLE uses a REO destination indication of
+ *		{lmac_peer_id_msb, hash[2:0]} using the chosen Toeplitz
+ *		hash from Common Parser if flow search fails.
+ *
+ * use_flow_id_toeplitz_clfy
+ *		Indication to Rx OLE to enable REO destination routing based
+ *		on the chosen Toeplitz hash from Common Parser, in case
+ *		flow search fails
+ *
+ * pkt_selection_fp_ucast_data
+ *		Filter pass Unicast data frame routing selection
+ *
+ * pkt_selection_fp_mcast_data
+ *		Filter pass Multicast data frame routing selection
+ *
+ * pkt_selection_fp_ctrl_bar
+ *		Filter pass BAR frame routing selection
+ *
+ * rxdma0_src_ring_selection
+ *		Field only valid when for the received frame type the corresponding
+ *		pkt_selection_fp_... bit is set
+ *
+ * rxdma0_dst_ring_selection
+ *		Field only valid when for the received frame type the corresponding
+ *		pkt_selection_fp_... bit is set
+ *
+ * mcast_echo_drop_enable
+ *		If set, multicast echo check shall be performed by RXOLE
+ *
+ * wds_learning_detect_en
+ *		If set, WDS learning detection is enabled
+ *
+ * intrabss_check_en
+ *		If set, intra-BSS routing detection is enabled
+ *
+ * receive_queue_number
+ *		Indicates the MPDU queue ID to which this MPDU link
+ *		descriptor belongs.
+ *
+ * pre_delim_err_warning
+ *		Indicates that a delimiter FCS error was found in between the
+ *		previous MPDU and this MPDU.
+ *
+ * first_delim_err
+ *		Indicates that the first delimiter had a FCS failure.
+ *
+ * pn
+ *		The PN number.
+ *
+ * epd_en
+ *		If set use EPD instead of LPD
+ *
+ * all_frames_shall_be_encrypted
+ *		When set, all frames shall be encrypted.
+ *
+ * encrypt_type
+ *		Indicates type of decrypt cipher used.
+ *
+ * mesh_sta
+ *
+ * bssid_hit
+ *		When set, the BSSID of the incoming frame matched one of
+ *		the 8 BSSID register values
+ *
+ * bssid_number
+ *		Field only valid when bssid_hit is set.
+ *
+ * tid
+ *		Field only valid when mpdu_qos_control_valid is set
+ *
+ * peer_meta_data
+ *		Meta data that SW has programmed in the Peer table entry.
+ */
+
+/* QCN9575 RXDMA selects MSDU-end words in 64-bit groups. */
+#define QCN9575_MSDU_END_SELECT_MSDU_END_TAG			BIT(0)
+#define QCN9575_MSDU_END_SELECT_SA_SW_PER_ID_INFO5_INFO6_DA_ID	BIT(6)
+#define QCN9575_MSDU_END_SELECT_INFO7_FSE_METADATA		BIT(7)
+#define QCN9575_MSDU_END_SELECT_CCE_MDATA_TCP_UDP_CSUM_INFO8_IP_LEN	BIT(8)
+#define QCN9575_MSDU_END_SELECT_INFO11_INFO12			BIT(10)
+#define QCN9575_MSDU_END_SELECT_INFO13_AND_PHY_MDATA	BIT(12)
+#define QCN9575_MSDU_END_SELECT_INFO14_INFO15			BIT(16)
+
+#define QCN9575_MSDU_END_WMASK (QCN9575_MSDU_END_SELECT_MSDU_END_TAG |		\
+		QCN9575_MSDU_END_SELECT_SA_SW_PER_ID_INFO5_INFO6_DA_ID |	\
+		QCN9575_MSDU_END_SELECT_INFO7_FSE_METADATA |			\
+		QCN9575_MSDU_END_SELECT_CCE_MDATA_TCP_UDP_CSUM_INFO8_IP_LEN |	\
+		QCN9575_MSDU_END_SELECT_INFO11_INFO12 |				\
+		QCN9575_MSDU_END_SELECT_INFO13_AND_PHY_MDATA |		\
+		QCN9575_MSDU_END_SELECT_INFO14_INFO15)
+
+/*
+ * rx_msdu_end_qcn9575_compact is determined by QCN9575_MSDU_END_WMASK.
+ * If the mask value changes, the structure must also change.
+ */
+struct rx_msdu_end_qcn9575_compact {
+	__le64 msdu_end_tag;
+	__le16 sa_sw_peer_id;
+	__le16 info5;
+	__le16 info6;
+	__le16 da_idx_or_sw_peer_id;
+	__le32 info7;
+	__le32 fse_metadata;
+	__le16 cce_metadata;
+	__le16 rsvd_0;
+	__le16 info8;
+	__le16 rsvd_1;
+	__le32 info11;
+	__le32 info12;
+	__le32 info13;
+	__le32 phy_meta_data;
+	__le32 info14;
+	__le32 info15;
+} __packed;
+
+/*
+ * rx_msdu_end
+ *
+ * rxpcu_mpdu_filter_in_category
+ *		Field indicates what the reason was that this mpdu frame
+ *		was allowed to come into the receive path by rxpcu.
+ *
+ * sw_frame_group_id
+ *		SW processes frames based on certain classifications.
+ *
+ * ip_hdr_cksum
+ *		This can include the IP header checksum or the pseudo
+ *		header checksum used by TCP/UDP checksum.
+ *
+ * reported_mpdu_length
+ *		MPDU length before decapsulation. Only valid when first_msdu is set.
+ *
+ * cumulative_l3_checksum
+ *		FISA: IP header checksum including the total MSDU length
+ *		that is part of this flow aggregated so far.
+ *
+ * rule_indication
+ *		Bitmap indicating which rules have matched.
+ *
+ * ipv6_options_crc
+ *		32 bit CRC computed out of IP v6 extension headers.
+ *
+ * l3_type
+ *		The 16-bit type value indicating the type of L3 layer.
+ *
+ * tcp_seq_number
+ *		TCP sequence number.
+ *
+ * tcp_ack_number
+ *		TCP acknowledgment number.
+ *
+ * window_size
+ *		TCP receive window size.
+ *
+ * sa_sw_peer_id
+ *		sw_peer_id from the address search entry corresponding to the
+ *		source address of the MSDU.
+ *
+ * to_ds
+ *		Set if the to DS bit is set in the frame control.
+ *
+ * tid
+ *		TID field in the QoS control field
+ *
+ * da_is_mcbc
+ *		Field only valid if da_is_valid is set. Indicates the DA address
+ *		was a Multicast or Broadcast address.
+ *
+ * l3_header_padding
+ *		Number of bytes padded to make sure that the L3 header will
+ *		always start on a Dword boundary.
+ *
+ * first_msdu
+ *		Indicates the first MSDU of A-MSDU.
+ *
+ * last_msdu
+ *		Indicates the last MSDU of the A-MSDU.
+ *
+ * fr_ds
+ *		Set if the from DS bit is set in the frame control.
+ *
+ * da_idx_or_sw_peer_id
+ *		Offset in the address table matching the MAC destination address
+ *		or sw_peer_id from the corresponding address search entry.
+ *
+ * fse_metadata
+ *		FSE related meta data.
+ *
+ * cce_metadata
+ *		CCE related meta data.
+ *
+ * tcp_udp_chksum
+ *		The value of the computed TCP/UDP checksum.
+ *
+ * flow_idx_timeout
+ *		Indicates an unsuccessful flow search due to timeout.
+ *
+ * flow_idx_invalid
+ *		flow id is not valid.
+ *
+ * msdu_length
+ *		MSDU length in bytes after decapsulation.
+ *
+ * decap_type
+ *		Indicates the format after decapsulation.
+ *
+ * ipv4_proto
+ *		Set if L2 layer indicates IPv4 protocol.
+ *
+ * ipv6_proto
+ *		Set if L2 layer indicates IPv6 protocol.
+ *
+ * mesh_control_present
+ *		When set, this MSDU includes the 'Mesh Control' field
+ *
+ * user_rssi
+ *		RSSI for this user
+ *
+ * pkt_type
+ *		Values are defined in enum %RX_MSDU_START_PKT_TYPE_*.
+ *
+ * sgi
+ *		Field only valid when pkt type is HT, VHT or HE.
+ *
+ * rate_mcs
+ *		MCS Rate used.
+ *
+ * receive_bandwidth
+ *		Full receive Bandwidth.
+ *
+ * mimo_ss_bitmap
+ *		Bitmap indicating spatial streams used for this STA.
+ *
+ * a_msdu_error
+ *		Set if the number of MSDUs in A-MSDU is above a threshold or if
+ *		the size of the MSDU is invalid.
+ *
+ * overflow_err
+ *		RXPCU Receive FIFO ran out of space to receive the full MPDU.
+ *
+ * mpdu_length_err
+ *		Set by RXPCU if the expected MPDU length does not correspond
+ *		with the actually received number of bytes in the MPDU.
+ *
+ * tcp_udp_chksum_fail
+ *		Indicates that the computed checksum did not match the
+ *		checksum in the TCP/UDP header.
+ *
+ * ip_chksum_fail
+ *		Indicates that the computed checksum did not match the
+ *		checksum in the IP header.
+ *
+ * tkip_mic_err
+ *		Indicates that the MPDU Michael integrity check failed
+ *
+ * decrypt_err
+ *		Indicates that the MPDU decrypt integrity check failed
+ *
+ * fcs_err
+ *		Indicates that the MPDU FCS check failed
+ *
+ * decrypt_status_code
+ *		Field provides insight into the decryption performed.
+ *
+ * msdu_done
+ *		When set, indicates that the RX packet data, RX header data, RX
+ *		PPDU start descriptor, RX MPDU start/end descriptor, RX MSDU
+ *		start/end descriptors and RX Attention descriptor are all
+ *		valid.  This bit must be in the last octet of the descriptor.
+ *
+ * phy_meta_data
+ *		SW programmed Meta data provided by the PHY.
+ *
+ * toeplitz_hash_2_or_4
+ *		Toeplitz hash over 2-tuple or 4-tuple IPv4/IPv6 addresses
+ *		and ports used for hash-based REO routing.
+ */
+
+struct hal_rx_desc_qcn9575_compact {
+	struct rx_msdu_end_qcn9575_compact msdu_end;
+	struct rx_mpdu_start_qcn9575_compact mpdu_start;
+	u8 msdu_payload[];
+} __packed;
+
+struct hal_rx_desc {
+	struct hal_rx_desc_qcn9575_compact qcn9575_compact;
+} __packed;
+
+#endif /* ATH12K_WIFI8_HAL_RX_DESC_H */
