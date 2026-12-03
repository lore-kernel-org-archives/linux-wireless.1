Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272633;
	b=gkcKqsgvi6IuUKzY9wzM1tARlqceIUseyaFKbPgm+rOOIXvTgVDQyQ+Nek8IgFQD15CZ
	 lEBxZc5x+dlYJOwQEUfjKnNrDEHaMi1wnLOuymcAew6N5EMGxrgL5umx6P+P3mRD3W7Pg
	 3vvW0+vgmeTkM5XaVWRVGMVTS7SJSluoJIxySzHvnup67besDqWoJBjYdWkPylP1bcXh4
	 7wibotE0Rcopwm7OSY1IKWyFbyj7lotFNyTUFVGPNyhVoeTt31LHEoY1GEbMIZ+DTuXTR
	 4zc3HXs/QhPbAvzfVtXEgN1QB4HM84dDkXYFDljIbFjnnAuCB2VEYdzj/0wqw7cq+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4OgyP4KHo=;
	b=MmqSjZ3rcZj8kk5AIaYC9MaKnvmRAtMypNyXr2Ekf9zYr2QXdjAFnqfUu/UAW4DivJxJ
	 Ec/edije7WXkC81kX9Wr+r4e7JuS3n/6Orna+pUMK47hNtfTyYfIAyJ5xfdEgK+Boguu8
	 X72hPohJDJbdFEu+Y6F+KfwMb7vxi76EyP8rTZZFQLJLzaCAFO46A4Gw1G/NgPoZu9CDl
	 buuYY6HvVKdOE7LdlJnwU0ODjL4tPMAGG/YNg9kU/DB+/ieziIcitcty1z4p+moVJF9GM
	 onkRnJWbcU8BYTBGhVIbkMaUUHJFxtwnRady1UTUzxVNMxWrXHadahYp8L8is6IQRpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYZXoMVD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HOxWI9Em;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F914606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F914606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYZXoMVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HOxWI9Em
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3364lT2727173
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4
	OgyP4KHo=; b=ZYZXoMVD4iH941WAkSobWqK2zQWpziLiZ1f/z3jV1o5h20J/DND
	kieJQHwJFoq+c8ePeZBDFGuXtVBUWyQq00Umm9ol2NJKrvne1kpA0AjaCoAgtpNW
	8t4eNUuCSoBt7Wdt6oRa66M/RUyZ6vNFehXWTY0lw6uyvvATUsmmGHmQKcWMN/YJ
	J3++kE7MXUVFq4X5UNqVbb6+h0+PQwvBRGtvI9z+TPT0HT0GZ6GSwvyKsOixuJK3
	DEulp455ubkwCgjAU2ETXZDTa4jANo+RJ+xeosYzZDZQrKKZvCsCqD+iubsx+Kr7
	ShlYq3LhLo1crCm+r3ShkUdjMg1ZRXmkjeA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyubnm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386177b0516so9286840eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272631; x=1796877431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4OgyP4KHo=;
        b=HOxWI9EmA/HsBKZIl9zbKuZ60jAi0trXY3CUwTI7uCXLwdxjAxanYKX9DwGpRXc5wZ
         biKL45YRAbgZpxhnFbGKX5jxjppTt/7iEE0YNpVFldIAVL/TM80Lesd/FUNUmeQZBOQb
         ZN+h5XgGfzX9t9dx0GoHIW9xgDEyYif7S7Kw3aArbR7V8xafVVHtj/eJwsEVOnsni+wD
         x2rnqzmffq+Q0xjE6ghRF/CEOF2sY/DSc0OIDGHOFPThp5KUT0AbbY0bAp/TKplvtkwF
         9IOhZhOrS69uE5drQ1tb/9CbercoVZm94FrOgS5s2Aav3siYfF/b+rdNpNmQybzU1zGb
         ayAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272631; x=1796877431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4OgyP4KHo=;
        b=UuXYrBxnI8eOFDhbTp5NThSRUWldBvcdWQybnlbDhGQvqh8b+YL1OZXzJ7raTzhQ2u
         HX7Io4I82HB+Xdf6X7vqIUJXhaWQ3vu3QgVedDu/eIpcLpN9fygKxNExU6UNsi5g+S50
         WB6ryhj/tuIFUTwupA9cOeLrVXGKwjpwxRyLNR7g9AF2tFzI/clUijyqOdMtxrL197DV
         HbGot3ox4krIoh5w8NqAZojjBXe74aDB6ab4HJJt0DOStVhbwoaj7Xl+Nk3M2BqUjptx
         NmACpGO2G9Aq+0VOA5LXZJ3Xw/wjwrnvLWhcyV1ox/nx2//0n/Hr+5AS30TbzHQ7+w9U
         ASQw==
X-Gm-Message-State: APuU4Z8cvM6wybPNeDFKUZXh/Wfm+VXq3NF0NeFrrOC40GzmZ32etmee
	GojXxQOS9GAZEywVGH8NfviE7ihVxctG5F9jZRBVtcqUg+EhCH3v9XZ6Git0eugAXSKop+1TVXM
	kswjDeysr0Sq8QHWU88meMOrTr2/E6v6GJqHd3T2lXof1hFihzhQgX46l8olYi/b6Qt9SWQ==
X-Gm-Gg: AZFdTZceatATa2wqYCTPv8Y48wc5ZqMjFAnAWzPXqaK8aDQBrE8oLK55laRX9WH1wtX
	pphQZymSGjdq8p4IBJpKvgJO2nGUHmrsrZ3N33FJX9vLS1vW4/exE6/PFXxhQ+RHW5ewe+zo2yR
	1XH/fdVXjV67dCb42tt0dF+zV8k7TkWqrL3PrwAiWjVVYNZDKN7cafw9VfBw0PEgMMJuNoMT80t
	BiDWcmBQMlKkBvqEaB5DwNLzmLVN2bmPbVdQrP4BEF8fp+rQiVFYI6nVTyp2b4s304K+Xjipkpu
	o8eAnJsQBSuU7LEHch7qnhR9L/7QK74h7mr3E1Wv1rvtkaKLewQ83bAYFaJKxXJvw5sVqyYEN2j
	1kH7kJAs9GJECMTZSXe5J6f429gWql9JuRe1Ve3TEkTcg7bdhEcwEAIH0FA/Zm36e96jH+oyk6K
	0RPPn+bnDGShMZVMkpbgNRA675IF29erLAS3usbSkt5N4TVL4Fj9ONzIVKZAyXSqd3B4dGd9mIm
	qXHjLs=
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr43467111eec.9.1796272630790;
        Wed, 02 Dec 2026 20:37:10 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr43467093eec.9.1796272630233;
        Wed, 02 Dec 2026 20:37:10 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:09 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 00/10] wifi: ath12k: Prepare ath12k driver for Wi-Fi 8 Control path Changes
Date: Thu,  3 Dec 2026 10:06:55 +0530
Message-Id: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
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
X-Proofpoint-GUID: IwH5bXosUxDflWv-sy9AlfLvXWLgV3Ng
X-Proofpoint-ORIG-GUID: IwH5bXosUxDflWv-sy9AlfLvXWLgV3Ng
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b10f1f8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=WChZmFRhkEACdj0NmxYA:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX/JvdWOvVKuzD
 CyIZ51Z3PtNdho9iCPGJ7r2I/t5myuNEN/Xtevuz0It+qWSS8QNV90IeUsjK2he/z5/dDiUjDAu
 uAO8046p318+hIa7bFSC8owSNAYal7M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX1uWkwoojYV6n
 /+uJCKaGJ655z4nB7enLhMX61eMfvA/GZGEbQBNLO1nNr4+P1l/nUryhh9smDLONok5HODQnV8s
 T4jX2hZJ8JnLdEt8kOG5lUsilXQtfVOBx358zgxPKFO4614y/tPt8GDXz7ud1SjQlObD+wm2QE2
 wIBMkAmNEQjGfSukH5dNyCOQtcOJ9yZgrdqzhvwme8G1iE2ATis9WO0u38wzp6RZezagp6FYfpW
 +b2MkpK6/gvk1T7lw4p7GSlkWqEZ+FypTeLk0Rljg7wdR15ux5caZTMbZAeQp31sqeF6iIpxFZ3
 JoW26MkYLnvYoIdrwisK0KUhVW2hdNp3LoUG27HC295zVI+Nlz87ywusJIuthhwfKOEwQfJsU24
 PVuWpBmFAvx4zaIB1TfuHCzk0u++b/USkJFByznBRiGaa94RMXuohz7NByEGKm14sYGZF0vAe6R
 WDz2nTmCWbdQybJIN7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018

This series introduces the Wi-Fi 8 (QCN9575) control path peer management
and association support in the ath12k driver. Wi-Fi 8 firmware introduces
several architectural changes compared to Wi-Fi 7 that require corresponding
driver updates:

 - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
   its own peer create/delete path while Wi-Fi 7 continues to use the
   existing common path. Peer operations are routed through arch callbacks
   so each generation can provide its own implementation without modifying
   the shared path.

 - Peer ID assignment shifts from firmware-assigned to host-managed: Wi-Fi 8
   uses a unified global peer ID space (sw_peer_id / hw_peer_id) allocated
   by the host before WMI peer create, eliminating the HTT peer-map event
   wait that Wi-Fi 7 relies on. A global_peer_id_supported flag on ath12k_dp
   distinguishes the two models. QCN9575 does not support peer unmap event as
   well, the corresponding link peer deletion will be handled in later series.

 - Peer create confirmation now comes via a new WMI PEER_CREATE_CONF event
   instead of the HTT peer-map event. A per-architecture map_event_required
   hw_param gates which confirmation path is used.

 - Multi-device group coordination requires CUMAC (Central UMAC) configuration.
   The driver selects one device as CUMAC via WMI_PDEV_SET_CUMAC_DEVICE_CMDID
   during hardware group initialisation, gated on
   WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT.

 - Maximum NSS capabilities are now advertised by firmware via a new
   WMI_MAC_PHY_CAPABILITIES_EXT2 TLV, allowing hardware chain count and
   firmware NSS limits to differ (e.g. QCN9575 5x5 hardware with 4-stream
   firmware limit).

 - AP self peer authorisation is now required explicitly by Wi-Fi 8 firmware
   before traffic can flow. The driver authorises the self peer during vdev
   bringup; this is a no-op on Wi-Fi 7 (confirmed with firmware team).

 - Management frame flow queues (MSDUQ, MPDUQ) and HOL queue parameters must
   be programmed by the host via new TLVs in WMI_PEER_ASSOC_CMDID. Four new
   arch ops (peer_assoc, link_peer_assoc, get_peer_mgmt_flowq, get_peer_holq)
   allow the architecture-specific datapath to participate in peer association.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Madhavan Ganesan (1):
  wifi: ath12k: Refactor NSS handling to support firmware-advertised
    capabilities

Ramya Gnanasekar (6):
  wifi: ath12k: Refactor peer handling for Wi-Fi 8
  wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
    tracking
  wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
  wifi: ath12k: Authorize AP self peer and use correct peer auth mode
  wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
  wifi: ath12k: Add dp peer assoc arch ops and mac integration

Sriram R (3):
  wifi: ath12k: update peer index translation and ML peer ID allocation
  wifi: ath12k: Add peer create confirmation event support
  wifi: ath12k: Add CUMAC device configuration command support

 drivers/net/wireless/ath/ath12k/core.c        |  72 +++
 drivers/net/wireless/ath/ath12k/core.h        |  11 +-
 drivers/net/wireless/ath/ath12k/dp.h          |  92 ++++
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |   6 +
 drivers/net/wireless/ath/ath12k/dp_peer.c     | 171 +++----
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  39 +-
 drivers/net/wireless/ath/ath12k/hw.h          |   1 +
 drivers/net/wireless/ath/ath12k/mac.c         | 309 +++++++++++--
 drivers/net/wireless/ath/ath12k/peer.c        |  65 ++-
 drivers/net/wireless/ath/ath12k/peer.h        |   2 +-
 .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   4 +
 .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  98 ++++
 .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 +
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +
 drivers/net/wireless/ath/ath12k/wmi.c         | 433 ++++++++++++++++--
 drivers/net/wireless/ath/ath12k/wmi.h         | 157 +++++++
 17 files changed, 1270 insertions(+), 218 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h

base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
--
2.34.1

