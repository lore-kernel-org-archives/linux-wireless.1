Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577130;
	b=oay9fcA8GCRWstjYuey8Zl8vZhMfFvWNJn/+oJIoZZAdHkhgYEYZjMIxq0LOaYJiXtgr
	 tkFX1RBcyYF4OsUdt7RiVVults+ovL9x9WfT0nYSPt9WD+bLsLib5sisQml+0mTTB365a
	 hAn/gtqxtc4hzH/NBJt4TsFW9KTEAlsg+MW51FYwJNocgHGMxR6kozwAG9cKh996/CuOd
	 Tl2yPnxLa27T3bjkxNjR3Xusz+K8dMSP81kzgA5PYr69vr3cEAHoSGel7ONSRTR3lhzEw
	 k1sqGgcMNFUW3DlRveg32N01CpAiLCJXQnOg0hPmqJm4Ispjz0p+biX90g1qXtDjfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ59QbNmgw=;
	b=BnfDBU8HUbELLPsVqjLEQfPJ+415cnlRt+5zG0RSqHNplItkmBybNVLb2zSHXIOEYVJp
	 Mmc6VQ1nZjysdTQNd52eQil69S5vPzawwF7mBgy4cS0+TYpBwS2FQ9CWnvx9Z90oQjyOU
	 zvGhC0q9jHmyRhKwvJBSE+acUD6tsG4ntPgW9K+PPExauYLVL9XsfM2BFIrZZfX63mrdV
	 4C38wHEHB4fpjj0AvInBeuU8aTMzxyOE9KxgKZk87v+5ssOY4083486BbMEP8WLWo0J3I
	 Hbfn0ipipIljgKwPcCk7MquSIghFyq/rm6Lz2LxMbuS5TMeNya+LktPFwB+8HsmEOPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMrT34RL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OH7oFCuu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E346F606A683
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E346F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMrT34RL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OH7oFCuu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KdTU1693149
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ
	59QbNmgw=; b=mMrT34RLGStMMoH3p/mwX9ozsDk1oBf6kyLDJXNRMjDyVlpZy4m
	PeBpxkbgzkZDNqMD7dPgrCCiOtZbjUFA0TsyAWkbInXs+Oj6Nub2G+W0wcFblUfm
	i1Cu1s/PFNTb5Uw7oF+ooOa/SzYEn36z34wXibm/7ACkXsfmVUKJS4Y7LIhDnRZy
	8d2gHLf6XxvTsKegIL/TXEysT8qs7E1haQqzl31gXaUsWuh6k2O/4UubLVU9o3al
	3AFJ9u1toC7zIl6WGjBqj6z8DCfS80QOcz9dm53p4SrxbDT/Q9j8Ai0yeq5Pz74j
	U5JNa3iGo/Hr3W9k4fiRDoGb+0tkIJtUoiA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp04en-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 06:58:46 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso817220c88.1
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577126; x=1798181926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ59QbNmgw=;
        b=OH7oFCuuOwA/IGQ8aZHLC0Hda7Mdzo//b1QCWFHMFIKBb9o6JZPksDoqyEL+mc2NIP
         Powqwa293deWptQd8tSZLk9/giVi/f2dLLJqHoIWFSNJmBvxsaUdAzVsEzd4ZjuSBWwf
         K2nSC0nyvj09UVSvm6rKZixV4EwYBS/dS21PVIePcSC5bJGB7Rt+lYieipbzhvqYNlMZ
         5wau0sBY0Nkt1ZPBiCaBrJB4IKgxldwdjU0QFaTm/gLo1/VU8JMLoptMbWJ8OPRIQGNC
         dTpSsKFP6pzXkWR9a3+kl5yat9Ash3IGEQFqqyJ0NUIDxAGCYoVxxJJe9groHRXnB70L
         eEaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577126; x=1798181926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ59QbNmgw=;
        b=PhB4FUjTbpA/qaiLU1w9CMmKTUXNyEFvseVw7chHcbZLNB91C9QwPszeWtgswKjof3
         I2REqOzD1m3k6ldQpF/EWNerI6h9l0F0k//TfmgR9PJ/Q0ob+whbFSwiPa44asnYTiH7
         zWm7OONLzN9xcNnC/7hgRUoSK/gy+DcbOWVGWOahaJ0Ve9bUq8eie4D7e93tOmUYMnSh
         F50SKBU3+DN771QOdZqVA4/E5YJCY7ATv2jwe85Hf8KObmtwoXl+61p+T/v3dDPtR8xz
         WcPMrwmPLZQCLXP49WvkEUKNvnhFezWHVTUCsJSUXEZrJjI05GgMD67xCxqAsNtLYiAq
         c6Qg==
X-Gm-Message-State: AB4q+uFQyBlAHLHQt1CGUCYpPSnfohTbARFNCLyE8VpKqzQbJV5ruvjk
	Bs11R3S0kAlfJXnKj/e9iyxeUV3L2J+90Q4DP4/dBcnrGLGLexBSKAIyy9HnufO37B9sX2/zF2m
	mwd9n3Zu6icSQPQyHNn/Y11P4YKq7a1Kh9FL7fujL7eK+Wm6YzUJGaUR8QQBH65Pt5mVhCXoL0Q
	5Zuw==
X-Gm-Gg: AZFdTZdneXzG/FBkVwppAdPexTBzBeyGAKNc2ed52Ug68ZaNikrQOZswtp9N5JjwqGR
	2bLOwbbckkWtJO5dlgc7j66T8JdWNGTr7wfCali6B44XuEHXcbcCz59sNFuoc4UOA9Y0ooacSaz
	IZAi5e/DJsx0Gus8r+neFhAA1sl15ET7KeSYQ6zd1uIqgPUdcpep+rjxtR9IhWkVra6GCgLqJfq
	nqAWjKvyOulgDQysh6nA6pCDM7/RcbwJ+068HcFi1AWUeXprP3FyxSf0MjxnH2hk6NPCZFUb2HT
	kl6OxTe8UTfJbUoVOgJvRVCvpgw52D3jW9phjXEMyUjgJuAHfXs7SQ5obdYv6xUQoq4hnOIiOUp
	/BymSEXu3UUx8901R2tf+jOHfrgxS7/ccR7I9+dcAfetLhWr0gLcQNxY/H+xRkhcgXO/pGmBO7J
	MxQGL1phUt2Ja3bNkDC8/qu7dcugdyx4L45x3BDeICzfE8mxY8BWk7gu5SrlG7gCfFljFxw4lsC
	Fbx2A==
X-Received: by 2002:a05:7022:b14f:20b0:1b6:29a1:ea2f with SMTP id a92af1059eb24-1bc07d5d087mr4135801c88.11.1797577125586;
        Thu, 17 Dec 2026 22:58:45 -0800 (PST)
X-Received: by 2002:a05:7022:b14f:20b0:1b6:29a1:ea2f with SMTP id a92af1059eb24-1bc07d5d087mr4135782c88.11.1797577125020;
        Thu, 17 Dec 2026 22:58:45 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:44 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for multiple hardware generations
Date: Fri, 18 Dec 2026 12:28:11 +0530
Message-ID: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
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
X-Proofpoint-GUID: bF052yDdY1r570v2oiKsKgywuq_OxxER
X-Proofpoint-ORIG-GUID: bF052yDdY1r570v2oiKsKgywuq_OxxER
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX76keaS4A46Hd
 +sQGpsakfHuh3AiV3Ie7OXi4MRVMGWo3gvgTNlbtHFNfcOZZW2qe12vmNxi9hIHyYdM2gewWGSf
 yE2NfZDszAAz4NjEzwLCu1Z8x23L+slV4EsjYynzpi1Qyiq8iH5LdE8s5cxNtfe/GnMhhOO9x47
 vIMYQFW2hfCPpN2Bm8OB7qDm0w1sXVTF6uoejxKsXmTXM4LemRfodNrwSe/ouqiamQhhZw27y2+
 Jsmmh4LBmVQCtML9qMSXJO4cTQjqot3ojujS+wAaZ55q8NPbS1uNhrSIlEahPTPW/QX/mDVZ+gk
 PJzd3/XL1/Xk6FSjXNxhU4u1FwLb+9dHzRUEI9USUpQavP0Kxc1Wa1yrRBexeLcxhIhXPdf5lk/
 JUj4xlsTxVeE40/+C0/IxQo6deEdX2OME6OW4bv1OzNL5/8W6ikojIL2aLthZRapcVwedbPY9/v
 oYgBtDozLkwrY8lY7ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX0+W6DutKmmWl
 ysg9APRlLOX9h8X0UpS7wQ84e20B9nh+FUu0Eh2W97i+/Jy2BakpWOIghSCAVCtq260hQjn2cyK
 xfU8Ekqf9qOSVawVGPHFseVsPoYx/4U=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d9a6 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=WP7xtfSdZ0J8w1N0rdwA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

The common ath12k DP and HAL paths encode Wi-Fi 7 assumptions about
RBM selection, descriptor geometry, REO routing and resource setup.
Prepare these paths for QCN9575 (Wi-Fi 8) through chipset HAL parameters
and architecture operations.

Make SRNG setup unwind its own DMA allocation on error. Existing callers
already release the allocation through cleanup or device teardown; this
establishes the failure contract used by the refactor.

Move RBM selection and REO hash-map computation into the Wi-Fi 7 HAL,
make descriptor geometry configurable, and use completion-ring names
for the TCL mapping.

Correct DSCP-to-TID table programming limits from 32 to 48 for QCN9274,
24 for IPQ5332 and 8 for WCN7850. These are functional corrections
alongside the DP and HAL preparation.

Move Wi-Fi 7 device resources behind separate init and deinit operations.
Keep peer tracking, REO command lists and pdev allocation in common code,
and give Wi-Fi 7 ownership of its rings, tables and TX status buffers.
Run architecture teardown before common cleanup. Route RX HTT setup
and DP MLO initialization through architecture operations. Keep the
partner RX cookie-conversion loop in the Wi-Fi 7 MLO operation and share
the lower-level CMEM programming helper with common device initialization.

Run DP MLO initialization after MAC MLO setup and MLO-ready, and before
mac80211 registration. Firmware does not require partner RX
cookie-conversion mappings before MLO-ready.
Preserve initialization during recovery to restore partner mappings.
Keep the existing startup-failure cleanup: the caller stops the entire
group and device teardown releases earlier successful initialization.
Clarify this ownership in the error-path comment. Explicit DP MLO lifecycle
restructuring is deferred to a separate patch following reviewer feedback.

Allocate and free DP hardware-group storage in common code. An optional
architecture callback supplies the private storage size, defaulting to
zero when absent. Use the cached group pointer in Wi-Fi 7 RX paths.
Defer private group storage definitions to the Wi-Fi 8 implementation.

Depends-on: https://lore.kernel.org/linux-wireless/20261218061733.2138292-1-praneesh.p@oss.qualcomm.com/

This series is rebased on the master pending branch.

P Praneesh (9):
  wifi: ath12k: free SRNG allocation on setup failure
  wifi: ath12k: move RBM computation into the hardware layer
  wifi: ath12k: make link descriptor geometry configurable per chipset
  wifi: ath12k: move REO hash routing configuration to arch-specific
    code
  wifi: ath12k: rename TCL to completion ring mapping
  wifi: ath12k: move DP device setup and teardown to arch ops
  wifi: ath12k: abstract pdev lifecycle behind arch ops
  wifi: ath12k: align DP MLO initialization with hardware group startup
  wifi: ath12k: allocate DP hardware-group storage in common code

 drivers/net/wireless/ath/ath12k/ahb.c         |   2 +-
 drivers/net/wireless/ath/ath12k/core.c        | 100 +++--
 drivers/net/wireless/ath/ath12k/core.h        |   5 +-
 drivers/net/wireless/ath/ath12k/dbring.c      |   2 +-
 drivers/net/wireless/ath/ath12k/dp.c          | 351 ++++++------------
 drivers/net/wireless/ath/ath12k/dp.h          |  37 +-
 drivers/net/wireless/ath/ath12k/dp_htt.c      |   1 +
 drivers/net/wireless/ath/ath12k/dp_mon.c      |   4 +-
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 156 ++------
 drivers/net/wireless/ath/ath12k/dp_rx.h       |   8 +-
 drivers/net/wireless/ath/ath12k/hal.c         |  28 +-
 drivers/net/wireless/ath/ath12k/hal.h         |  83 ++---
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 311 +++++++++++++++-
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  12 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  85 ++++-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |   2 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  29 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  14 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |   1 -
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  25 +-
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   |  23 +-
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  22 +-
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  36 +-
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  17 +-
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   |  21 +-
 26 files changed, 824 insertions(+), 552 deletions(-)


base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1
