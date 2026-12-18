Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593963;
	b=1eS9grHLLVBDsDnSNk9AydEsQRHuUMv3JV2SvleYRLwlAtWkn8uISNL9MYy4N4/1ENBA
	 UwB+IUVxJA44LzMPFteN0l2UC5C6eTc7lSzoTztUGAHLfclp7YZE5gFNwBJcPycdodjZy
	 vYd8qCoO+FMNPuVt+Hb28dbqC+3aGxIh1BNYPYsCcJuqE0YfWi8lIbeYyPbX29jACHzHF
	 s7LqJRA0+YeMTNWXg6FTeSmwwjB36UNqITzGFN93SdnsLUa1ZqgEjel4Yl4f6lyO0ufN5
	 qrIkcxS8u6snvU+z0NLQ55lFMTjU2vzPb2GTBDJnNSilEBzhxX6zTn4E8cWnBJDVXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafgfqojPBuM=;
	b=gGLFKe6nve9ZCbd6JHh1gJinkTqAFj/1a19UqFsXvRP1JtX49Hkqqe5hNV75FWznySft
	 HIm8UShsNM5ct3ctsVcbd/rxja+BgLrZrYTxZcG74fY6cn5MRFKkrfmIwaDaiHA/DbzSm
	 hvcwqrtb4Wo3XGnz4g/nW35w5R2BcfOLWjBEfzg1ZUsMyL9RxCpxA3KxQ2XFdBiz8TZTs
	 uSWVItrV4Vt1XX9DmwHKbRRm6XDt7lF7fxlndFcoJicJheyt3VcShtVSkd06UpeDEhoY3
	 NZER9mf5w+2VOEqZsENCK74Os2pzkYGpOslKebQf26cY0iy6UKd62OUhekWCM/pPC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ppC/I4Nr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kSUabXhC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093E4606A331
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093E4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ppC/I4Nr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kSUabXhC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qg9J3768032
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafg
	fqojPBuM=; b=ppC/I4NrWwn5kWKqy4jDlbhMeGyrOnlQi7Qy1Mn5cnV8DBWlD/c
	cox+uzB1GiJ5MvhZcSFOg/491HKfc3InNVp9nwrkcN8QnfvnOb16f3UIYf3hHkQU
	t/sBMzGUb0xlnZkaucIVIHOrCx7OE+1RVPUCtVHQvVYujYe/nRtb5uLoy7Rlh8x6
	RTXIvxDOMnRYIOxxlXCZOhPG1Qxjfux/QVHy/ZUay8NJb00lyODwuVPuDo0j5Wey
	3pqX773kKkLTt1avEhnrx79QI0RRcoSJBSdOaKGWmHc23zhGu4sspTPU0gC+GUrr
	rbeqoqXgb3hnmV4s9MwyeyPMv/GTBJQ9oDQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vhp6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:39:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1797002eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 03:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593961; x=1798198761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafgfqojPBuM=;
        b=kSUabXhCgx89HVs8DeLtv3Gd2z4PTjFf19Vo9UkiOFIJlnk0XP0OOleSy5c3aCan5i
         UbKwIG5p4v0MaC8tZiIv0Y7Ennw31NYfESwuq8KC9R+wmcJMy7OSlIeClU4x1GCJYsKC
         F9YnkbxE4uEkppeBCo2td2CXuvL97GyvH9dFZ4Bh3PXYDmj2MlGpkkR2ifVOxuHKnKld
         HbPzJcWKke07Ssyrb+opOnY0hFE86wcuRSwxyj+ZXW2e234egq9+BqX00cXo0/5YkCcu
         t5AsKdEvH1N1M339z83qmsNP78H3Z1y/u3S5UFSLlJQH8/tWZ2k7vFiekNnCL1eCvntF
         8nKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593961; x=1798198761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafgfqojPBuM=;
        b=YjKnXkqaMRAHSviE8cM3Wh8KlJ2iUnSq5c9QGoZ3YoHrOnA7KJZ1/GdWvdbeMgj+Ib
         oL5nIJqV4nk+wAJVb1JAMb1ysY5m+qthLmhy0B1cVb3+hTF3eF6KdIQw90DCc4DMY8DC
         SDeH84ntI653d+AozlcFWUsuZlO3UH5wNXjp02lc6bOolSjAur8PRnsBLpydWKeVgCym
         Zfc0J+YlSRXTq9sopx8PyV6a5YCkCrYOPKfpYDnF1+LPGjoS8kMe9gaMf4r/KSfE7opz
         KL1wqCJHj0YkkLRCP2GtkC7UZZRtV+Vn9xoQ0rquw4nYcKScG+lAlgNAGVtCHso0wGlc
         gvsw==
X-Gm-Message-State: AB4q+uGrnjPl+gvxJDhJDsfgzmYykqY6zqmG7I3nC3mvzf/1nnSYQQGH
	FQUE/9DEKb/IaeD94yAZ5d14RBIbvGalK61AnDJF6/F1wv6thQitn0zL521ZRkwdScRVwBixmE7
	68qXEk24t63aSM+YMJt11jAK7AsNvVt+pGHe2uL2WlWSuEqV8L/NIdQsfKcAlee9jDFfWAm7EbO
	xRfg==
X-Gm-Gg: AZFdTZdXHG7AqrgcQ7KId7FbWPErNlqBktyRUa7IQ/YZ1UM8jZ+gaJP6azIhXZWNUGh
	v+TIEtGMI8fF2TBe7hzAabZU02UpIGp4rFM+dbvCe8mc1xuTEtYS9GoTMCH1pAMZFzVapJeYwSe
	mcaAznkzQv8x85pt4TeCFr8qy3A8hOKGINMSWGcQ0nODPp+DNfDrzlpQ+HSO2FpsySSTrW4z3+L
	fIdYogtB25NuNRu3GCIrnjjpDtFaxtFYNCr1FPJgTU/LM+1jyXffIDqh39yG52ZUno/Vu/nhU14
	q+zG6aZCRMZI2XFO/04RgOAq2cyUw37UgmVvLxZwlcidXLboSBWd4FIA3je32vOmiWKJreBT88n
	JYLhm4Y2VBQpuRV5oICn2bz2dxn7Pg6JXizDigasNP4cJz/10AndY6oOfCCzAtyQjxFkS9Znepz
	BJTPZrdJVTslAS0Pos+IWoGLkIyWIjc8l0PPbM8hzQW62iby0n11jMxFr7Z9O3CodsE/1A/UB1O
	tZk
X-Received: by 2002:a05:7301:3c0c:b0:386:ea31:7123 with SMTP id 5a478bee46e88-38a7263258cmr6359520eec.25.1797593961187;
        Fri, 18 Dec 2026 03:39:21 -0800 (PST)
X-Received: by 2002:a05:7301:3c0c:b0:386:ea31:7123 with SMTP id 5a478bee46e88-38a7263258cmr6359476eec.25.1797593960462;
        Fri, 18 Dec 2026 03:39:20 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:19 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 00/15] wifi: ath12k: prepare QCN9575 HAL and central UMAC datapath
Date: Fri, 18 Dec 2026 17:08:52 +0530
Message-ID: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: oXzZzDq1zeHE4wVR4-6DrmNIUFUwM62u
X-Proofpoint-GUID: oXzZzDq1zeHE4wVR4-6DrmNIUFUwM62u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3D+/fGcT0wmJ
 Lb8Etcb8ubPTCKd1VQRu9OhMgJ4ZPvv0TZOrEN+TrVpmKkjSNMCRgQhZ7UQibFTurY+1AsLHVOQ
 dI6vHtujV6du5uJLfj9w619G1qj6EiMdZ7kN/Dt8bs/rd0UpkhZauiT3HGwgSo9LuknzJs7Oq7g
 kEepWYDnK/r96SwEOz45E83Os9f36gdrFxZfnya0QJsxFYfX50JKaKSaRczdGrLVeLjzCwSa9Wt
 aIhinPxyZ9D5vZBM4NBQo75FWgLs+bK536o6DoyDr6wmf2fsKRMsL+tj6XWgvqBbi7QachyN/i8
 8K8U9JFP0YKiFvy4PWR8A7TxiFKufblmx1YS4P5eJQgO47PVwM3nuhvbE2wXxFqechux1XZaP6+
 hprkQAw0AKQNuFFnhN92QwK0byPeVjwWUrIkaFRYH7X0ubj2PhFZfhxuwW726DnliUJzH4T0Tyf
 Tv/W44u8MxKGBPadJ/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX64g4GjlxSiPG
 xza9S2VnMSkTZU/CT8gB2ipVZPaYC8/7GrCEZL2ERvIWjMCJLDRsEansdPIdUMnHW3IocJNqGKx
 lbIqiYu0G77isn+e1fKuCdzrb7AYVGE=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251b6a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=aW3HnWEz9EdsSXqhWGYA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

Add QCN9575 HAL support and central UMAC datapath initialization on top
of the common DP and HAL preparation series.

The control-plane-selected CUMAC owns the shared upper-MAC rings and
associated REO, WBM and TCL resources. Device 0 is the current default
selection. Other devices retain their own datapath state and access
those resources through the shared hardware group.

The fifteen patches first pair DP MLO initialization with teardown and
serialize recovery datapath cleanup. They move shared register,
cookie-conversion, DSCP and descriptor helpers to common HAL, select
architecture-specific memory profiles and add QCN9575 ring configuration
and compact RX layouts. They then initialize central UMAC resources,
configure receive rings and HTT filters, and connect datapath setup to
the PCI lifecycle.
Wi-Fi 7 and Wi-Fi 8 use one common SRNG ring-ID enum.

QCN9575 HW 2.0 PCI validation used private firmware
WLAN.WBO.1.0-01142-QCAHKSWPL_SILICONZ-1 and a local PCI device-ID table
change to enable probing. The probe-enabling change is outside this
series, so QCN9575 testing details are recorded only in this cover letter
until that support is included.

Wi-Fi 8 packet processing, including the service_srng callback, is
outside the scope of this HAL and datapath initialization series.

Depends-on: https://lore.kernel.org/linux-wireless/20261218065820.2192534-1-praneesh.p@oss.qualcomm.com/ 

This series is rebased on the master pending branch.

P Praneesh (15):
  wifi: ath12k: pair DP MLO initialization with teardown
  wifi: ath12k: move register-table accessors to common HAL
  wifi: ath12k: share REO cookie-conversion setup
  wifi: ath12k: share DSCP-to-TID table programming
  wifi: ath12k: select memory profiles per architecture
  wifi: ath12k: configure QCN9575 transmit SRNGs
  wifi: ath12k: configure QCN9575 REO SRNGs
  wifi: ath12k: configure QCN9575 WBM rings and descriptor geometry
  wifi: ath12k: move shared descriptor helpers to common HAL
  wifi: ath12k: add QCN9575 cookie and descriptor HAL operations
  wifi: ath12k: add QCN9575 REO aging and RDI routing
  wifi: ath12k: configure QCN9575 REO error routing
  wifi: ath12k: select the QCN9575 compact RX descriptor layout
  wifi: ath12k: initialize QCN9575 central UMAC datapath
  wifi: ath12k: configure QCN9575 datapath interrupts

 drivers/net/wireless/ath/ath12k/core.c        | 115 +++---
 drivers/net/wireless/ath/ath12k/core.h        |  17 +-
 drivers/net/wireless/ath/ath12k/dp.c          |  39 +-
 drivers/net/wireless/ath/ath12k/dp.h          |   4 +
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |   2 +
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  50 ++-
 drivers/net/wireless/ath/ath12k/dp_htt.h      |  17 +
 drivers/net/wireless/ath/ath12k/hal.c         | 161 +++++++-
 drivers/net/wireless/ath/ath12k/hal.h         | 198 ++++++++-
 drivers/net/wireless/ath/ath12k/hw.h          |  23 ++
 drivers/net/wireless/ath/ath12k/pci.c         |   4 +-
 drivers/net/wireless/ath/ath12k/qmi.h         |   5 -
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c   |   2 +-
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  13 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  12 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  67 +--
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   | 177 +-------
 .../net/wireless/ath/ath12k/wifi7/hal_desc.h  |   5 -
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  14 +-
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  76 ++--
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  57 +--
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |   7 -
 .../net/wireless/ath/ath12k/wifi7/hal_tx.c    |  91 ----
 .../net/wireless/ath/ath12k/wifi7/hal_tx.h    |   1 -
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  52 +--
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |  50 ++-
 drivers/net/wireless/ath/ath12k/wifi7/pci.c   |   4 +-
 .../net/wireless/ath/ath12k/wifi8/Makefile    |   4 +
 drivers/net/wireless/ath/ath12k/wifi8/core.c  |  21 +
 drivers/net/wireless/ath/ath12k/wifi8/core.h  |  14 +
 drivers/net/wireless/ath/ath12k/wifi8/dp.c    | 222 ++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp.h    |  77 ++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c | 218 ++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h |  20 +
 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c |  94 +++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h |  15 +
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   | 162 +++++++-
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 390 +++++++++++++++---
 .../net/wireless/ath/ath12k/wifi8/hal_desc.h  | 314 ++++++++++++++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   | 283 ++++++++++++-
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.h   |  23 ++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.c    | 174 ++++++++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.h    |  13 +
 .../wireless/ath/ath12k/wifi8/hal_rx_desc.h   | 355 ++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hw.c    |  75 +++-
 drivers/net/wireless/ath/ath12k/wifi8/pci.c   |   5 +-
 46 files changed, 3084 insertions(+), 658 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/core.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h


base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1
prerequisite-patch-id: c559130f9fc7285d7fa56da93b42ea8186dfaffe
prerequisite-patch-id: f8d116b0817a121454059f48b37272969127f39a
prerequisite-patch-id: 5b8c5c61928fc67aa48696f6c4059903a18af35a
prerequisite-patch-id: c563536c642a93eee9720cc69cdd4fd16ad26569
prerequisite-patch-id: 7cdd19d4ddea2b78b1d1f2f63622304d695c65dc
prerequisite-patch-id: b3f40d1bacf58f3959238f43ccab5d603df2e4c0
prerequisite-patch-id: 1c9ead30a355c4fec16e70cc90d5cea3cc941664
prerequisite-patch-id: c52201be1303870e88f3e70b6602888b91dd6f40
prerequisite-patch-id: 5632018526452489aaa3e28491941e4fa19003d3
