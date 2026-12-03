Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272658;
	b=XY2JDT2IOZCIWGsgdxfgo/fQQCYf/HAtVDXHwr/ZrKt5QGsb9Ggjc4i/GAsMrhq6W2KD
	 78/JxCExDa5OZTiPdJOAJrIgDcBpOxNZsd4ZqYdYsEBKCl6/B75lJjNUQVtb/OAfh/sJK
	 qTqfGeOtz1hgxVl+9DJQaHGWZxCavxUmrUOybid65hOpaSxLI9Ttv+RD8G9pixs4gbvQm
	 hX/TcfpNRKob6WIQ1xrUu/gfc6xPV4Rr7EQDRxKINWqZde9iHgdpdY39jC50wbj9oylEK
	 Vl2R9etbFqEf7Zy+iVOS97v8TjqVIPSTaOSDx2vq8GZigtID2L6SxOKpcFpdgsz/jIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i0uy6iB8aMnOGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=;
	b=NF2TMKsGOVzamgOM2WhA6cnNahs5hgeocU39qvYrDj9f7QmoVhxaSmAw+VKmzTToktnK
	 ZTfSPTebB8P3s9aw+hRPVYpLopjdtE/e4WGhOKJcLR+5jlr0FUNo6arwB6OfgYZIGuTET
	 vidg0OThusm0q9Pb3WjVq9j8gcHdfyrq0cW0N8HE+U7KciE3VSXdxCS76ybR03opvm7ao
	 rmZyz5REg0dH9mjQQd7vL4j6oU9rCBpglKbBoi9kUDM3FC0qSJn/FXQFYV/vj/1wHLlHj
	 PGIg5mHhta5QRhcDIx/DAxtCqNNMsFI3q7W9rYRhx0DjxIEfPiJPctD9z4NvOyRYdnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmPYzoB2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPkbAUFK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8E9606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmPYzoB2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPkbAUFK
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3362Vl1713289
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i0uy6iB8aMn
	OGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=; b=EmPYzoB2mXKNzabBrlrSUe+mbQ7
	5tAh45FFPWc4SN+LHCFC4FOSwyzKTvXXVnoyP/+2G4KVQw3Aa45Vtl0vW66/Zj6x
	MrsCyTNq/MShU16LGKEJvpToO+68M3XH14XxV9YAV5LXhT5omd3Qn92C8Q4the1/
	RuIP1LCTUlnaC1xt2BVGhMrTRF8hWIsz7JCh7lZq8n3LDcQSEi38VG6chuIPacow
	qKrPU6m7iCbDEEUgL3e9+0xQ4TBdcITHMS+20o/qhO5Ip1z4iwSNFhKN3+A5Q3sc
	A0INepbivqX5iAH8xSJ4iIzy6knG0ef27oTamtgy/E/4QQWdFAIqcFLhtyA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx45t0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:37 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so13820811eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272656; x=1796877456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0uy6iB8aMnOGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=;
        b=kPkbAUFKGtwy7kmQDslQpUbwP4lom70wJyJJ4vAolmaDAg+UG2s3Tc/jy1plbMDtH/
         iKAhWrn3LD51RzCrQx0tNXNwfkEiicFgqouwdR6L59NNhlUAZn6iOWol3on6n/UQx+6F
         62ZcKIFf783NJ8KeP7F8LLdfKCUKTo5uJIUJF8IMkRw2//scIZVZdVeOiQZCAB4PqvBy
         JDYB//SFo8YxfrmjikyUK2S7EwXNGmgA/zYWehV6MdEMgyrX69EZkB/qeqgCXCbOqion
         TvaO7GZWtFi3kShFSpDNv1yNCbaRxOf/7HcDxaZbeJKYrrcydta0fStL9dGOW/9MtazC
         ++pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272656; x=1796877456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0uy6iB8aMnOGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=;
        b=xeF/ZMpIxMEWdYIT6t0BndydRF+qRlXWWaHTxER20mpWt0nI/S9DC6MpYTI65nYi0E
         6BYw7kfR6LCRVmkfHDNl0LFYUOlvM6osyMRa/tfUDK2TkKnjBudcWZN5FDMnlKZocTDz
         LbZ2LJrAwtkNLPV53aopWFrltXJ6qCIuRAglLSPHnd8rS1Rb/AE9SzZeIfSnoyB9L0wP
         asn+bChyxBAXFXaLyMcNpiY1EiHtrMck/0VwTYnqMNH6eYjfKu+o1eYnQaM+AtvVXugJ
         vqqFbLg2rarXM3gVB8e8c03KI3pzyVR5JU+0ARy8bd3kcUDyGi+7YfXZiefwQ9ctEPEU
         AIRA==
X-Gm-Message-State: APuU4Z9mdArnJYx4wm6/nDvcZt4fESvrJhveIxfi4Sw340gaCome2lfM
	D4n8HHZdGCwoaprSjIjxxJP9dkCa9+WzQ4SZ6yh2jn3ZHfj0Luj4J45hnRVKh0hYeluHlxnrvir
	24ZUp6TkZftZty/ImxJuI9Ax4pCLtySaG5cLJG2+NRqOCO8BMuY/GovKNpKN8qCXvaoU6Ag==
X-Gm-Gg: AZFdTZc7YDaM2fRUB0IsZXUVx0TSwDbM72KxCr9wseeA4FP5W2tvfLmfOMAlT8TFw6C
	62RIgx7umfX2Gw0iI8Kt0o75q5p1QoNCPbR9sDdUOQVQIIIV4P8XWI4DXrtSsZJxXiGXcLCJcTA
	V1KjH7CbOvcq2Ry/7ncvFJmxtjX4D5IpT0O+qKNGwXvIgWhRtWkiq9gYkNLFde2i5bIXgWDz07N
	bpvLcbqC20MwUSB2bXAbPAxLSFrd+vlC/WGmE7Eqk8M+4/L9ClcaX8VmBnWlpF5sjmGuQAjzw+Y
	414TB7FpHjvpnvaf1AEOROd245goH+Iqg69FNyj9LqokIpgdk+BIJwHlDnIDWTZDoUi62fKdHIM
	AenL4uIILP0rv5msIsusS+3H7kmx6tTYfRINR0Ztppu99UId6hHkJX0x64jloRdLURO57jaemC3
	lIgeIyJbzu2V0jVeCyOZGcfc1liJDfJR561/pLWqMsYad4yeLz7+yv5qnAKEmbFyEVoxOAmAJ/1
	//xTjM=
X-Received: by 2002:a05:7301:dd83:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-3865adbb03fmr35515516eec.7.1796272656289;
        Wed, 02 Dec 2026 20:37:36 -0800 (PST)
X-Received: by 2002:a05:7301:dd83:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-3865adbb03fmr35515496eec.7.1796272655685;
        Wed, 02 Dec 2026 20:37:35 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:35 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 10/10] wifi: ath12k: Add dp peer assoc arch ops and mac integration
Date: Thu,  3 Dec 2026 10:07:05 +0530
Message-Id: <20261203043705.2936613-11-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10f211 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=lInoTytrV53eyVBgJgMA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: K_cw80lDkvXRj79yM2iVFsdMpIFTFPbA
X-Proofpoint-ORIG-GUID: K_cw80lDkvXRj79yM2iVFsdMpIFTFPbA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX6nmepYBHZ8Nk
 GzYaeEgQtk1n0zgLb0YqndXDqJ5Z3Dao4xKBqzWYzDdxfgMX1jY0jnoZf430K+K6ykqp5V2xI/F
 6nrxWpJAnhgmj9BlTWjY60ejfy8ICxw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXxdj0/PK03/jf
 BxKnQn8HWnj9AvD9OCMe+IK7MNbx0IrAkqzpE1QYDRmZ0X3tFdTSXwIXLkoxxG3L4BY5veRlaXO
 pucZoqtUxJzM29FPCDSSuLFlGGs7RuInunxCEoIQYlxEFmZYBm5+KCz8f5T2tKqkUB9Cd7MIvj4
 KPScqD0Y6WbhrgXd2MYjxbUmnz9/xrMcXvnSCEcQxXSxGIkFtE8tKx206SI/rEZA9Wst1GB+iV2
 q8ldm2xKKNoyXaHh/ki+ulS7eYY0HqyxwlBlBxGIzRKMV2RJYUKdiQE9J327XZcK9RK+EUBHHgT
 WH8Hnmg5BBZ/lIqVCDKrEYknGICAuflWltZ40EuzJqLhACWbsPU3dVTIVRhueiRiemaT3YObsCp
 EI9TucMNJD+eo1unhJFFRek5zCJBBeNdUBnVhsh3AxORHI+BLT3n4iz8ubIgm6xibZAwhPxBDi6
 9JorllfGNZqCiulbZ4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

Wi-Fi 8 devices require host-programmed management frame queue addresses in
the WMI PEER_ASSOC command and need the datapath layer to participate in
peer association. Without this, management traffic fails to flow after
association on such devices.

Introduce four new arch ops: peer_assoc, link_peer_assoc,
get_peer_mgmt_flowq, and get_peer_holq so the architecture-specific
datapath can participate in the peer association sequence.

peer_assoc and link_peer_assoc return 0 (treated as success/no-op) when
the op is unregistered, since Wi-Fi 7 has no dp participation in peer
assoc. get_peer_mgmt_flowq and get_peer_holq return -EOPNOTSUPP when
unregistered; ath12k_peer_assoc_h_flowq() and ath12k_peer_assoc_h_holq()
treat -EOPNOTSUPP as disabled and return 0, so peer association is not
aborted, as expected for Wi-Fi 7 devices.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.h  |  57 ++++++++++
 drivers/net/wireless/ath/ath12k/mac.c | 155 ++++++++++++++++++++++++--
 2 files changed, 201 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index f439f43ed302..bac433ad0a7a 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -24,6 +24,7 @@ struct ath12k_link_vif;
 struct ath12k_ext_irq_grp;
 struct ath12k_dp_rx_tid;
 struct ath12k_dp_rx_tid_rxq;
+struct ath12k_dp_vif;
 
 struct ath12k_dp_profile_params {
 	u32 tx_comp_ring_size;
@@ -416,6 +417,16 @@ struct ath12k_dp_arch_ops {
 			   struct ath12k_dp_peer_create_params *params);
 	void (*peer_delete)(struct ath12k_hw *ah, u8 *addr,
 			    struct ieee80211_sta *sta);
+	int (*peer_assoc)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+			  struct ath12k_dp_vif *dp_vif, u8 *addr);
+	int (*link_peer_assoc)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+			       u8 *addr, u32 hw_link_id);
+	int (*get_peer_mgmt_flowq)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+				   u8 *addr,
+				   struct ath12k_wmi_peer_assoc_flowq_arg *flowq_args);
+	int (*get_peer_holq)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+			     u8 *addr,
+			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -705,6 +716,52 @@ ath12k_dp_arch_peer_delete(struct ath12k_dp *dp,
 	dp->ops->peer_delete(ah, addr, sta);
 }
 
+static inline int ath12k_dp_arch_peer_assoc(struct ath12k_dp *dp,
+					    struct ath12k_dp_hw *dp_hw,
+					    struct ath12k_dp_vif *dp_vif,
+					    u8 *addr)
+{
+	if (dp->ops && dp->ops->peer_assoc)
+		return dp->ops->peer_assoc(dp, dp_hw, dp_vif, addr);
+
+	return 0;
+}
+
+static inline int
+ath12k_dp_arch_link_peer_assoc(struct ath12k_dp *dp,
+			       struct ath12k_dp_hw *dp_hw,
+			       u8 *addr, u32 hw_link_id)
+{
+	if (dp->ops && dp->ops->link_peer_assoc)
+		return dp->ops->link_peer_assoc(dp, dp_hw, addr, hw_link_id);
+
+	return 0;
+}
+
+static inline int
+ath12k_dp_arch_get_peer_mgmt_flowq(struct ath12k_dp *dp,
+				   struct ath12k_dp_hw *dp_hw,
+				   u8 *addr,
+				   struct ath12k_wmi_peer_assoc_flowq_arg *flowq_args)
+{
+	if (dp->ops && dp->ops->get_peer_mgmt_flowq)
+		return dp->ops->get_peer_mgmt_flowq(dp, dp_hw, addr, flowq_args);
+
+	return -EOPNOTSUPP;
+}
+
+static inline int
+ath12k_dp_arch_get_peer_holq(struct ath12k_dp *dp,
+			     struct ath12k_dp_hw *dp_hw,
+			     u8 *addr,
+			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args)
+{
+	if (dp->ops && dp->ops->get_peer_holq)
+		return dp->ops->get_peer_holq(dp, dp_hw, addr, holq_args);
+
+	return -EOPNOTSUPP;
+}
+
 static inline u32
 ath12k_dp_tx_comp_ring_size(const struct ath12k_dp_profile_params *p)
 {
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index c2e6e9601092..da780895caf1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -3679,12 +3679,64 @@ static void ath12k_peer_assoc_h_mlo(struct ath12k_link_sta *arsta,
 	rcu_read_unlock();
 }
 
-static void ath12k_peer_assoc_prepare(struct ath12k *ar,
-				      struct ath12k_link_vif *arvif,
-				      struct ath12k_link_sta *arsta,
-				      struct ath12k_wmi_peer_assoc_arg *arg,
-				      bool reassoc)
+static int ath12k_peer_assoc_h_flowq(struct ath12k_link_sta *arsta,
+				     struct ath12k_link_vif *arvif,
+				     struct ath12k_wmi_peer_assoc_arg *arg)
+{
+	struct ieee80211_sta *sta = ath12k_ahsta_to_sta(arsta->ahsta);
+	struct ath12k *ar = arvif->ar;
+	int ret;
+
+	ret = ath12k_dp_arch_get_peer_mgmt_flowq(ar->ab->dp, &ar->ah->dp_hw,
+						 sta->addr,
+						 &arg->flowq_args);
+	if (ret == -EOPNOTSUPP) {
+		arg->flowq_args.enabled = false;
+		return 0;
+	}
+
+	if (ret) {
+		ath12k_warn(ar->ab, "failed to get peer mgmt flowq for %pM: %d\n",
+			    sta->addr, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int ath12k_peer_assoc_h_holq(struct ath12k_link_sta *arsta,
+				    struct ath12k_link_vif *arvif,
+				    struct ath12k_wmi_peer_assoc_arg *arg)
+{
+	struct ieee80211_sta *sta = ath12k_ahsta_to_sta(arsta->ahsta);
+	struct ath12k *ar = arvif->ar;
+	int ret;
+
+	ret = ath12k_dp_arch_get_peer_holq(ar->ab->dp, &ar->ah->dp_hw,
+					   sta->addr,
+					   &arg->holq_args);
+	if (ret == -EOPNOTSUPP) {
+		arg->holq_args.enabled = false;
+		return 0;
+	}
+
+	if (ret) {
+		ath12k_warn(ar->ab, "failed to get peer holq for %pM: %d\n",
+			    sta->addr, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int ath12k_peer_assoc_prepare(struct ath12k *ar,
+				     struct ath12k_link_vif *arvif,
+				     struct ath12k_link_sta *arsta,
+				     struct ath12k_wmi_peer_assoc_arg *arg,
+				     bool reassoc)
 {
+	int ret;
+
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	memset(arg, 0, sizeof(*arg));
@@ -3702,9 +3754,19 @@ static void ath12k_peer_assoc_prepare(struct ath12k *ar,
 	ath12k_peer_assoc_h_phymode(ar, arvif, arsta, arg);
 	ath12k_peer_assoc_h_smps(arsta, arg);
 	ath12k_peer_assoc_h_mlo(arsta, arg);
+	ret = ath12k_peer_assoc_h_flowq(arsta, arvif, arg);
+	if (ret)
+		return ret;
+
+	ret = ath12k_peer_assoc_h_holq(arsta, arvif, arg);
+	if (ret)
+		return ret;
 
 	arsta->peer_nss = arg->peer_nss;
+
 	/* TODO: amsdu_disable req? */
+
+	return 0;
 }
 
 static int ath12k_setup_peer_smps(struct ath12k *ar, struct ath12k_link_vif *arvif,
@@ -4078,7 +4140,13 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		return;
 	}
 
-	ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, false);
+	ret = ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, false);
+	if (ret) {
+		ath12k_warn(ar->ab, "failed to prepare peer assoc for %pM: %d\n",
+			    bss_conf->bssid, ret);
+		rcu_read_unlock();
+		return;
+	}
 
 	/* link_sta->he_cap must be protected by rcu_read_lock */
 	ret = ath12k_mac_vif_recalc_sta_he_txbf(ar, arvif, &link_sta->he_cap, &hemode);
@@ -4106,6 +4174,14 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 	if (ret)
 		return;
 
+	ret = ath12k_dp_arch_link_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+					     vif->cfg.ap_addr, ar->hw_link_id);
+	if (ret) {
+		ath12k_warn(ar->ab, "dp link peer assoc failed for %pM: %d\n",
+			    vif->cfg.ap_addr, ret);
+		return;
+	}
+
 	ret = ath12k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -4590,6 +4666,13 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 			 * bss info does not exist
 			 */
 			info = ath12k_mac_get_link_bss_conf(arvif);
+			if (ath12k_dp_arch_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+						      &ahvif->dp_vif,
+						      vif->cfg.ap_addr)) {
+				ath12k_warn(ar->ab, "dp peer assoc failed for %pM\n",
+					    vif->cfg.ap_addr);
+				return;
+			}
 			ath12k_bss_assoc(ar, arvif, info);
 
 			/* exclude assoc link as it is done above */
@@ -5093,10 +5176,18 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 	}
 
 	if (changed & BSS_CHANGED_ASSOC) {
-		if (vif->cfg.assoc)
+		if (vif->cfg.assoc) {
+			if (ath12k_dp_arch_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+						      &ahvif->dp_vif,
+						      vif->cfg.ap_addr)) {
+				ath12k_warn(ar->ab, "dp peer assoc failed for %pM\n",
+					    vif->cfg.ap_addr);
+				return;
+			}
 			ath12k_bss_assoc(ar, arvif, info);
-		else
+		} else {
 			ath12k_bss_disassoc(ar, arvif);
+		}
 	}
 
 	if (changed & BSS_CHANGED_TXPOWER) {
@@ -6683,7 +6774,9 @@ static int ath12k_mac_station_assoc(struct ath12k *ar,
 	if (!peer_arg)
 		return -ENOMEM;
 
-	ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, reassoc);
+	ret = ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, reassoc);
+	if (ret)
+		return ret;
 
 	if (peer_arg->peer_nss < 1) {
 		ath12k_warn(ar->ab,
@@ -6735,6 +6828,14 @@ static int ath12k_mac_station_assoc(struct ath12k *ar,
 	if (reassoc)
 		return 0;
 
+	ret = ath12k_dp_arch_link_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+					     sta->addr, ar->hw_link_id);
+	if (ret) {
+		ath12k_warn(ar->ab, "dp link peer assoc failed for %pM: %d\n",
+			    sta->addr, ret);
+		return ret;
+	}
+
 	ret = ath12k_setup_peer_smps(ar, arvif, arsta->addr,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -7040,8 +7141,14 @@ static void ath12k_sta_rc_update_wk(struct wiphy *wiphy, struct wiphy_work *wk)
 					    "failed to disable peer fixed rate for STA %pM ret %d\n",
 					    arsta->addr, err);
 
-			ath12k_peer_assoc_prepare(ar, arvif, arsta,
-						  peer_arg, true);
+			err = ath12k_peer_assoc_prepare(ar, arvif, arsta,
+							peer_arg, true);
+			if (err) {
+				ath12k_warn(ar->ab,
+					    "failed to prepare peer assoc for STA %pM: %d\n",
+					    arsta->addr, err);
+				return;
+			}
 
 			peer_arg->is_assoc = false;
 
@@ -8005,6 +8112,18 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		}
 
 		ieee80211_set_active_links(vif, selected_links);
+	} else if (old_state == IEEE80211_STA_AUTH &&
+		   new_state == IEEE80211_STA_ASSOC &&
+		   (vif->type == NL80211_IFTYPE_AP ||
+		    vif->type == NL80211_IFTYPE_MESH_POINT ||
+		    vif->type == NL80211_IFTYPE_ADHOC)) {
+		ret = ath12k_dp_arch_peer_assoc(dp, &ah->dp_hw, &ahvif->dp_vif,
+						sta->addr);
+		if (ret) {
+			ath12k_hw_warn(ah, "unable to do dp assoc for sta %pM\n",
+				       sta->addr);
+			goto exit;
+		}
 	}
 
 	/* Handle all the other state transitions in generic way */
@@ -10683,6 +10802,20 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 			goto err_dp_peer_del;
 		}
 
+		ret = ath12k_dp_arch_peer_assoc(ab->dp,
+						&ah->dp_hw,
+						&ahvif->dp_vif,
+						arvif->bssid);
+		if (ret) {
+			ath12k_hw_warn(ah, "dp peer assoc failed for %pM: %d\n",
+				       arvif->bssid, ret);
+			/*
+			 * err_peer_del unwinds ath12k_peer_create() and falls
+			 * through to err_dp_peer_del to release the dp_peer.
+			 */
+			goto err_peer_del;
+		}
+
 		ret = ath12k_mac_set_kickout(arvif);
 		if (ret) {
 			ath12k_warn(ar->ab, "failed to set vdev %i kickout parameters: %d\n",
-- 
2.34.1

