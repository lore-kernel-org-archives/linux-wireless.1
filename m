Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198345;
	b=wqQvGIcISuZUU7xeI4eoRufOrkm9b5rWE+s+Az5XizWEK+oJgMe7+kkqSG+rAbNP0807
	 jT2JH5A+OAZpvYBmznEC7CH6V1pzLdz9Bit96n7FYpK0vPiX9Emjlo/dCB7a0c5F7H5me
	 68QudqaBfcKjTHnHmQMrhh3LfP6pJ/I3dh2gAgKM1d5lLW+rp/+zlhzEOVhMq5CpMydO1
	 GSZ1/GM1kwYDwHnPI5QeDjxgTRR1M1p7vk4wZAtJFs41h1Lw82dPYQk7HbipGRcjQyTXQ
	 QkdLV6xhBgDRhQlB5mNWyp1MuOTnNQk6pxsrluoxI9vAI9KXWzPzsWC+lnX6P1muFgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ROhIVQAuyVsm7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=;
	b=IzIKljvrUjPvRLE/Ka9qga5Nt7LWoAquTlnSqdsnFTAInYb15Sn9hWDd9pBhpwdSE5DT
	 2t3FYv1fzTIhVxvL4X+TIhFbWW+tEMr3JbUgSvEp3Y9ZflRvHKAGR1vmVTPyyR3Id9PqR
	 UPZzgJ3TQoRcOxH3EwLrzBNclznJHOqYUeYqmpBdahhQS4ymBCny42TVvptRwaU35dbKg
	 /IPFjh6OgINmjvMAdNbMwkER7FcGdD5/RYOo1iiZ7fURtpm+KsOfUwb9O/ruJ5cX4dgOX
	 ye3rLK3OfU8SxmxWNdrP7nOsul/BFDTKjKyzFLrPlusZ7qUCNgUorK3tSPsNHuxdxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YB2fsZ3+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JELLG8yQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC3A606A337
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC3A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YB2fsZ3+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JELLG8yQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBoG3684826
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 07:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ROhIVQAuyVs
	m7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=; b=YB2fsZ3+CRleTSSbZ/O7mFhwx1p
	NZKCeW+hT1Xvxut4mQIBqtypnosHi8MpiVQfv9BMBgovuaYLNIGP2pLJTK7AKmO4
	pgK68f5MjMJAue28PoJ5UoWhi3khBVJVzUSp4FOChYRf4lykIsZOPDMzarkt79NZ
	+FoAXpl3Q4Ki+T9wEwr5cRxWgiG0Ed2ahV2wKBF3bXcm5wiG6SjfxxEVevPrWGvs
	QKGud+wev8JoKAvNQl10Dj9+o/T/hiLtnTR4KXa4CZJL9PalxN2Mm4PHwJrFkXmz
	wWy35cnYq6/guOwkEEMPGcNkfzvJLH38WaVUSBXp71lwg90P41KR7AfX1tw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1af5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 07:59:03 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd3b9e70f88so7938599a12.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198342; x=1796803142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROhIVQAuyVsm7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=;
        b=JELLG8yQGSvbhOW9jSJj3yqOAvH51Ocq/aNtlq3ZhgjUsck1IYla4d56PsyoEll2Ws
         trTAp2IKl5qSL1XVcoLptX3TSlMyWkm38ltD7Wdz0VWw+5iQlkeJE1/6BGXq4/ESf+10
         +e0x1aP6F0Swo/9/C1uBZEwj2IYj6iJ+Rw/pMQicBmKmVqqFyCcQ1fSJl3NtzsN1+P1h
         rN9fgan163vIWLCzW5nPBOE2yf5qg49uahaZTkGNjL/E0jpkFyVqjFOaPxU1rm5gMxdy
         8Usg6hYrHNtiVLVB5hjn0KcpNW8Q8Nm6NSRZUf/Gvft6fBrTFnqsb+JG29uI0PgscYag
         yBwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198342; x=1796803142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROhIVQAuyVsm7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=;
        b=PefvmLyi4DXZTHLqcnuT5LfV0bjIANEoNS3I9u+iWAlzyZtCS2dvoTlsmcLhTCCbB0
         aXs+tsAIweEBYORCZq8HX3XBNNmSwbDbaXZy0XASrBZ2pyBDZHCVDMEXnXwr3slK1cD8
         d+sCqGgjKo/mBRy8mX/bu1uZKkpxyFnK/ACQEfK0HFCb0VAAqhvrPVP/aYb4EAEhc59+
         UHcnEtNlzL8NsSwAXFBKlfw+s8hYW3Zb0MsWawFddryIzDTAZJa7o2F08fH8HYFsv2eZ
         +lvb+nBv47xewX+3/4Uz1CbF6cIDSZMEluos52tcu8UaoPGogcApGYcTxfissdv6HQpk
         o1FA==
X-Forwarded-Encrypted: i=1; AL+hErEvV/tHAu3UM40KxFkdWr0OnHBL/hBU7PE6SMk/dOGC1r5mMygjx8HOyjKFjHTWUU4IuIB5MYDlsLWcqI9G+Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+nsPxMnqQnIlaCEGOmx9CIAgyIE0bLzyKbo1K2jpCDRF4gOJ/b
	1o4WZLZAXNDLchFgWp68ukhATWgHWl6uEAlnHkHQFSd1jODTYVXP0WAc9pOIt72s+hrtiOIB74G
	FHaAATTrWfvqirdnP2Wc7Eju5n3or59qneHuyXEMIr452ERcbbk1LdN9uCpN7jgeKT0yTkQ==
X-Gm-Gg: AZFdTZehsqxcjdYVqaaszXBmnDY9k5TMBzN6KWWVJDZC3gG3FhP09qY/JJR9OMARTMw
	kYJ8Bq81DOBDkQRUhc81sqsE6vWylHmReYIkGKJB5kQ3t7Y1F0kPAc0HYRx72RpJlaFS9IBmgje
	mptIkmWDzlVON/LY12zb2Zd0CavrPEkF2Dd/UajUmaoc/w8TxPxIvLWcVTvQfLYo2YIEp3UtD32
	PBtSEzWfqR4Nfl8LW9vp3B+pLOLGvNs9PO3d3wte7+toNUnARnL5Q9MxFbw9aJTNinICHLIzjDz
	jvpwrEgIQurDn1q8C0vidxglSR878eI8NGAacpINQbIG46oqAL1mRAPpgqsj3VEj3BlqbFfJi6b
	MJkTAeYeTkQrFWp6TYxvk6L4uCfNxXkrR+ipjlBMJHNWZOH14zoUSsX+FbfnK/8bDdAv19W+s/n
	hKjLwE2cPoLpf/7SHCQGVcQCX1Bg1+eUc=
X-Received: by 2002:a05:6a20:7350:b0:3e1:282b:b69 with SMTP id adf61e73a8af0-4014d25bf36mr50023189637.28.1796198342472;
        Tue, 01 Dec 2026 23:59:02 -0800 (PST)
X-Received: by 2002:a05:6a20:7350:b0:3e1:282b:b69 with SMTP id adf61e73a8af0-4014d25bf36mr50023158637.28.1796198342002;
        Tue, 01 Dec 2026 23:59:02 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:01 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 1/7] wifi: ath12k: add WMI response handling for MLO link set active command
Date: Wed,  2 Dec 2026 15:58:48 +0800
Message-Id: <20261202075854.709417-2-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-GUID: xLuOLlGcbeM_Y4-TPhX79NdSUhBZH81q
X-Proofpoint-ORIG-GUID: xLuOLlGcbeM_Y4-TPhX79NdSUhBZH81q
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fcfc7 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=se8-P38KO_-aJsBOcBAA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX4Ar1W558XsPD
 4H6Kwhuh+KpBj0ExILOMrKXUf0vZz70v8UnF3kRV2hnFSbEkbFD6VfEgXdNTCGye7TxiH/1zxFG
 RgYQib2qDkKMHwADbdNHflHkkeV95yqXnSSygY3uiM7R0pqD3ZlPIFW6lRLLSfNrVTeMMrF+mu4
 7YqlqvSmxG9R88c5R2ZgpEii3iGePxiBvXpQ17n6L8ADQ81isJ8C51oBURuAgiUorSXH4/V4jEO
 FUa+8kK244l8sRH6MYNz2RZObKOXqsMxgTa2jHRivQU2MmDTzIHKdfZQGPihWyrCQPh2meBDsyU
 7EUdftbrqb0XgSsxLwWm2LSqSRh5eNVwSYvmsl0vg0UwtqN3KDLVUAkUqcv0XpYy42oqbtfvl6J
 oM6OtCWa0WH4yzy7oOrIPK3CrreuFkqCJtWnO3SMqmYdHsEfWEY4V2CXIdmQ5S1b0sFKpw9qMka
 Y7RmmE7BoQI5+qGkuxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX7h1Jamb20Pee
 upPajIo0ZJ30a8btAw9lzaLBcy6Q5DCBAQQCG8Y0xidKBbJGQRBTU1tfhw6JYXW0F3xri+qLAiD
 I6OKwLToOwj8MknYztHHYHeco/a49Yo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

WMI_MLO_LINK_SET_ACTIVE_CMDID allows the driver to tell firmware which
MLO links should be active or inactive. Add parsing and logging of the
corresponding firmware response event. Delivery of the response to the
sender is added in a subsequent patch.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 36 +++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h |  6 +++++
 2 files changed, 42 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index f41138a7c68e..dde7721182af 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -209,6 +209,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_obss_color_collision_event) },
 	[WMI_TAG_PDEV_CSA_SWITCH_COUNT_STATUS_EVENT] = {
 		.min_len = sizeof(struct ath12k_wmi_pdev_csa_event) },
+	[WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT] = {
+		.min_len = sizeof(struct wmi_mlo_link_set_active_resp_event) },
 };
 
 __le32 ath12k_wmi_tlv_hdr(u32 cmd, u32 len)
@@ -9710,6 +9712,37 @@ static void ath12k_wmi_gtk_offload_status_event(struct ath12k_base *ab,
 	rcu_read_unlock();
 }
 
+static void ath12k_wmi_event_mlo_link_set_active(struct ath12k_base *ab,
+						 struct sk_buff *skb)
+{
+	const struct wmi_mlo_link_set_active_resp_event *ev;
+	u32 status, use_ieee;
+	const void **tb;
+	int ret;
+
+	tb = ath12k_wmi_tlv_parse(ab, skb);
+	if (IS_ERR(tb)) {
+		ret = PTR_ERR(tb);
+		ath12k_warn(ab, "failed to parse mlo link set active resp: %d\n", ret);
+		return;
+	}
+
+	ev = tb[WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT];
+	if (!ev) {
+		ath12k_warn(ab, "mlo link set active resp event tag not found\n");
+		return;
+	}
+
+	status = le32_to_cpu(ev->status);
+	use_ieee = le32_to_cpu(ev->use_ieee_link_id_bitmap);
+
+	ath12k_dbg(ab, ATH12K_DBG_WMI,
+		   "mlo link set active resp status %u use_ieee 0x%x\n",
+		   status, use_ieee);
+
+	/* Response delivery to waiters will be wired up in a subsequent patch */
+}
+
 static void ath12k_wmi_event_mlo_setup_complete(struct ath12k_base *ab,
 						struct sk_buff *skb)
 {
@@ -10504,6 +10537,9 @@ static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 	case WMI_GTK_OFFLOAD_STATUS_EVENTID:
 		ath12k_wmi_gtk_offload_status_event(ab, skb);
 		break;
+	case WMI_MLO_LINK_SET_ACTIVE_RESP_EVENTID:
+		ath12k_wmi_event_mlo_link_set_active(ab, skb);
+		break;
 	case WMI_MLO_SETUP_COMPLETE_EVENTID:
 		ath12k_wmi_event_mlo_setup_complete(ab, skb);
 		break;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 843f1d11f9c8..68dd13cafe51 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2016,6 +2016,7 @@ enum wmi_tlv_tag {
 	WMI_TAG_VDEV_SET_TPC_POWER_CMD = 0x3B5,
 	WMI_TAG_VDEV_CH_POWER_INFO,
 	WMI_TAG_MLO_LINK_SET_ACTIVE_CMD = 0x3BE,
+	WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT,
 	WMI_TAG_EHT_RATE_SET = 0x3C4,
 	WMI_TAG_DCS_INCUMBENT_SIGNAL_INTERFERENCE_TYPE = 0x3C5,
 	WMI_TAG_MLO_TX_SEND_PARAMS,
@@ -6496,6 +6497,11 @@ struct wmi_mlo_link_set_active_arg {
 	struct wmi_ml_disallow_mode_bmap_arg disallow_bmap[WMI_ML_MAX_DISALLOW_BMAP_COMB];
 };
 
+struct wmi_mlo_link_set_active_resp_event {
+	__le32 status;
+	__le32 use_ieee_link_id_bitmap;
+} __packed;
+
 #define ATH12K_MAX_20MHZ_SEGMENTS	16
 #define ATH12K_MAX_NUM_ANTENNA		8
 #define ATH12K_MAX_NUM_NF_HW_DBM	32
-- 
2.34.1

