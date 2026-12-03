Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272656;
	b=3ToOzXTo7ZbVz9KtsLi/3qe1jID4KYj/pmefsECxtUmux9kJeetjfpyUfC+MPBAghdNd
	 XnifdB+dAIIJ4NzfealFstF8h9djA9ecyueMS9TC9Xe6ks4A2sYNH0XOg1zvrKm9r1SrK
	 wuN4Pl5UCEq2r6X0uWD1Lnq4jRyACAPAtezvbUFwprOGOMYLuSlC7rJVbfjz7KtcKgvWx
	 2fjHpcDnpopRMsJliCnhEBVcuODFeY2GsjpCgcOCGBqYYD0tDuTjQ0LqgUZxzjitapmY+
	 tB/ckw39PhS/XA1WSUz4BAEZz13U22xzQeQ2tizB7TAQnCpAzRFs0eRuJ1LKOX2J8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T1Jx35JJsJay7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=;
	b=W1DFMqMJfgv5+xoM/z6+7oyzqxdPgNMAaZog52/90be3fR8HTpsPpAUuzrPCGgmKRxQt
	 8TZyFozyqqeThYRvjypbEUtw4A9/yBx8gGnisAX043ZLNk33zKzqF5ZoOmhDlQ4OmHrTN
	 xewaGNpc0lp+2fwEU9HNreeAfeUH7s21/H9WFoBkXEXNGObajEYhOL7ZDUFmAOTjXcAFv
	 VO7a3hmUeZ8FBDhjXie7AwOS1eMNEi1WI1bqs7qP4JeqRmZgYGuayknZGYucP7h/ipt3o
	 G+liLCTrWy59csaaM2WkT4yPIVfy7IgfN3ou7ysy/6VHll06uKnfOvpAW4rqOPw+tDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBzrtF5S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNV+7JdN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82977606A32C
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82977606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBzrtF5S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNV+7JdN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B335wnM1713164
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=T1Jx35JJsJa
	y7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=; b=LBzrtF5S+pZj5P4CJBi63B6zswE
	2ldVzJdZ/t/YEvsHpARgLzhZj5dVYgCiJwUXRRUFGJjJyNK08P21l4VGmmmhf0f9
	waXmjzpTXYjCQgIVv3XeJniDG9YgA46wZbOr5HyClLPVFK3IyFE09+73+mx0y5eF
	EVA4Xnsb2T6uPuvm+TlUvtiQtw+v7v4LRPvnof1Eb6wZfw67HXGG8kh1AJVY+S0i
	FACiLuS/2fGWQc6k9zilmbvkfVKNOlhd8R8qZ2h5nPJ7rOve9pnE74g2hcsK898T
	E7wjxMYt9eKcdVtp/pVVEN32drnBMfNgvBOqV+LEJXVV8ttoeLGlq0ZyOHA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx45sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so12201955eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272654; x=1796877454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1Jx35JJsJay7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=;
        b=QNV+7JdNYHRDLIMs3bXbywLwR+tADsW5eJpeCNFWN5GsIrBKpfZ5AGeesX8hvKXPeR
         R5t9YJ2Hq79RhWebrghKsClzsO6urCRoASAfOk3XshYUkBASYq3ibVsxGm90jwTCKF8w
         Z9tvyu27Fh3N5+GS8gHqZIp/03dvauxwy3TKfWiP6huCR6o5ic5wSGZmtiwEh3jjstgR
         r6L7A8EubVyAD/b+/3YBcRXZzE5fhzikk6wFKnBCiCBV/EYYN0FXRb+D+sSoa6b+CDV2
         uRSXciXZWgJBUzKoKLk4PFSyiJXSUQO1K27TpWhyoHUoYbbC6sfHWeW2hXHtW69+Y0s0
         yH0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272654; x=1796877454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T1Jx35JJsJay7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=;
        b=WusNilYyKOR56oiJRGlsxto/101k25QoinJN6zwRT2nz4/JzwjEpn4iaPrXBpHZo1a
         guxm8d5F8PtU8isEcpEfdEFO0MpGNdTe74vNurF96lfejWRxa/KC8nHgS16sAz7QgvxO
         cd8Af1dtk0yWPK3JG8JHvJkxBBOhy1OkhPIzb9vRpbCR3TCWlXeOr3/wf0kaOn3PInUl
         IWcRpllIfbLwReuBKAoIIKVVjpUR9tr8EeQSlqLrz+FxXupaXm/lI12Gg9mLJwLlW/L6
         rFM3kxWQ4bcG9kkPk+zoWI5OCLfA1V5nmAw9id2J6pHABhxos50CKlEJ+5dkzLqPDmL+
         MhDQ==
X-Gm-Message-State: APuU4Z98VoS9zsEP+KmnG50HJ8ql85UJMsfPa8JTk0g8UHHx9a9Evmen
	AHjSEgeEdq1bPsilFv8ZfanA7xn2fGncM9VYoJb/TC/lApllqJ8AWEVwwQNkHkMVJ+2277MCbK6
	730MKdYokINqDvQCFVGYfmOTcCSrn0REJ1JkL/m+uSXJ7QPBlCwCiISH9F7OhK6d/VLESuA==
X-Gm-Gg: AZFdTZesN6zx/3lXTDAG1u5iZg6lLy9hpMeAJHiUAa8qzqWL6gZp2oQXMIEbZHehbm7
	7p8A8TJTZeTSNm2Jtv9R86rVjvemWPcsiS4vP4nbaJHqloWk79yw4lDLdPvCnM23LBSErAvjk1g
	TWyE8JFOW9uBWSPe2iZNQonbjIlK+b9NPT0WUTWyAgTCui09UPo4s22eMV81GwLl08gXvLYKO4A
	Ou7nDn416lkR3DvAE2XJ8P/sKM9O49cQuiaI/pEYyS8iZFj19WrwIFdhMYy7TqiealgMsrwsvGN
	sc7N9OV2XsAul12B3hvSi9hPxhNZd/gQVyWOnSSPn036AVPexLe4ZFCPUOG+6s9pVE2iY0kO2+F
	tvV+gDZhJ6Rp9KnipSoSfJiGpIIB/Nj/ThGVA1uKLnIsZrZnJf+RrembCzW4kKHO1t5YI+X49qU
	XccV9Jy3ht+mBsofifAsx9AqYz+BQrmzYYa2GEqxPlJZIMV0Og2Y+O8n8P3aCL6S0FHnS1n7BnY
	nBDkJE=
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7518711eec.32.1796272653817;
        Wed, 02 Dec 2026 20:37:33 -0800 (PST)
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7518688eec.32.1796272653076;
        Wed, 02 Dec 2026 20:37:33 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:32 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 09/10] wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
Date: Thu,  3 Dec 2026 10:07:04 +0530
Message-Id: <20261203043705.2936613-10-sriram.ramachandran@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10f20e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=sEqp7CLeXi014N-kRNgA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: l3abG1GO2dJCgF9UhMqMYfhA-NVU34qN
X-Proofpoint-ORIG-GUID: l3abG1GO2dJCgF9UhMqMYfhA-NVU34qN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX/U4B24eli9uB
 idEwAsV1BkO3r/ElkgndN8gmQN8ro6XCFoQk8I62X76MIKw4d46g9wydySHJXphnS6q8LaiKtFU
 rfjAM8Na6Sz2+mb/TawjttygW8hK/bs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX5+3fEBZS6fMW
 c57hlp/WQtzKkZo3w5l7K18VQ+dM54EZEgHu/c6VtL1LNk2fYjdgKW5pcz/nRVSd86kSGyo9iqf
 deIfbpsLMkpFA/T7EqOoe/cmH+XPXueOB387sZ9tiRuJXcrwUoranZivsA8UUst4py8pqYVS2aF
 2fQDU0hId070CEMkWWRuTrLyKkYwrKz2uO8AHfkX+k0H3kaKMPJm2NxugNsPN4LlyeYz3mDyi2F
 XT/9F4vdyl1f/YhnxpgiKXpFQS05niPz9HhEOS8ytxtJ4MsoiBSJo3Bw2LfZCYSGEDaPKmg7M60
 /QrKg5Kh7qFqLQfBmaLOxuw3CMpoPlRUFpwXbVBK57YoI1Rdog9RLcoKcd4lwkDzkzAwNQ6sgF9
 94gEjfojo/aSIFw+VgivFH6curlPEsTo6MuORjBvbCwT/YOAUBSBrw+bXqzTQWKq8n86pztw5Df
 D/daQizPN+harUAXxLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

In the Wi-Fi 8 architecture, firmware no longer self-allocates
management frame flow queues. The host driver is responsible
for allocating these queues and providing their details
to firmware through new TLVs appended to WMI_PEER_ASSOC_CMDID.

Add support for passing the following queue parameters during peer
association:

  - management MPDUQ parameters containing the queue address and PN
    counter address
  - management MSDUQ parameters containing the queue address, link ID
    and management flow type (one per MLO link)
  - HOL (Head-of-Line) queue parameters containing the dedicated HOL
    TID, peer ID, MSDU and MPDU queue types, corresponding queue
    addresses and PN counter address

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 151 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath12k/wmi.h |  66 +++++++++++
 2 files changed, 190 insertions(+), 27 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index c07fa37d1c0c..3c160e41c110 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -2319,6 +2319,9 @@ int ath12k_wmi_send_peer_assoc_cmd(struct ath12k *ar,
 	struct ath12k_wmi_eht_rate_set_params *eht_mcs;
 	struct wmi_peer_assoc_mlo_params *ml_params;
 	struct wmi_peer_assoc_mlo_partner_info_params *partner_info;
+	struct wmi_peer_assoc_msduq_params *msduq_params;
+	struct wmi_peer_assoc_mpduq_params *mpduq_params;
+	struct wmi_peer_assoc_holq_params *holq_params;
 	struct sk_buff *skb;
 	struct wmi_tlv *tlv;
 	void *ptr;
@@ -2346,6 +2349,23 @@ int ath12k_wmi_send_peer_assoc_cmd(struct ath12k *ar,
 	else
 		len += (2 * TLV_HDR_SIZE);
 
+	/* TTLM placeholder TLV (zero-length; non-MLO has no TTLM entries) */
+	len += TLV_HDR_SIZE;
+
+	/* Operating mode dummy TLV */
+	len += TLV_HDR_SIZE;
+
+	if (arg->flowq_args.enabled)
+		len += TLV_HDR_SIZE + sizeof(*mpduq_params) + TLV_HDR_SIZE +
+		       (arg->flowq_args.num_links * sizeof(*msduq_params));
+	else
+		len += (2 * TLV_HDR_SIZE);
+
+	if (arg->holq_args.enabled)
+		len += TLV_HDR_SIZE + sizeof(*holq_params);
+	else
+		len += TLV_HDR_SIZE;
+
 	skb = ath12k_wmi_alloc_skb(wmi->wmi_ab, len);
 	if (!skb)
 		return -ENOMEM;
@@ -2548,39 +2568,116 @@ int ath12k_wmi_send_peer_assoc_cmd(struct ath12k *ar,
 	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
 	ptr += TLV_HDR_SIZE;
 
-	if (len == 0)
-		goto send;
+	if (len) {
+		for (i = 0; i < arg->ml.num_partner_links; i++) {
+			u32 cmd = WMI_TAG_MLO_PARTNER_LINK_PARAMS_PEER_ASSOC;
 
-	for (i = 0; i < arg->ml.num_partner_links; i++) {
-		u32 cmd = WMI_TAG_MLO_PARTNER_LINK_PARAMS_PEER_ASSOC;
+			partner_info = ptr;
+			partner_info->tlv_header =
+				ath12k_wmi_tlv_cmd_hdr(cmd, sizeof(*partner_info));
+			partner_info->vdev_id =
+				cpu_to_le32(arg->ml.partner_info[i].vdev_id);
+			partner_info->hw_link_id =
+				cpu_to_le32(arg->ml.partner_info[i].hw_link_id);
+			partner_info->flags = cpu_to_le32(ATH12K_WMI_FLAG_MLO_ENABLED);
+
+			if (arg->ml.partner_info[i].assoc_link)
+				partner_info->flags |=
+					cpu_to_le32(ATH12K_WMI_FLAG_MLO_ASSOC_LINK);
+
+			if (arg->ml.partner_info[i].primary_umac)
+				partner_info->flags |=
+					cpu_to_le32(ATH12K_WMI_FLAG_MLO_PRIMARY_UMAC);
+
+			if (arg->ml.partner_info[i].logical_link_idx_valid) {
+				v = cpu_to_le32(ATH12K_WMI_FLAG_MLO_LINK_ID_VALID);
+				partner_info->flags |= v;
+			}
 
-		partner_info = ptr;
-		partner_info->tlv_header = ath12k_wmi_tlv_cmd_hdr(cmd,
-								  sizeof(*partner_info));
-		partner_info->vdev_id = cpu_to_le32(arg->ml.partner_info[i].vdev_id);
-		partner_info->hw_link_id =
-			cpu_to_le32(arg->ml.partner_info[i].hw_link_id);
-		partner_info->flags = cpu_to_le32(ATH12K_WMI_FLAG_MLO_ENABLED);
-
-		if (arg->ml.partner_info[i].assoc_link)
-			partner_info->flags |=
-				cpu_to_le32(ATH12K_WMI_FLAG_MLO_ASSOC_LINK);
-
-		if (arg->ml.partner_info[i].primary_umac)
-			partner_info->flags |=
-				cpu_to_le32(ATH12K_WMI_FLAG_MLO_PRIMARY_UMAC);
-
-		if (arg->ml.partner_info[i].logical_link_idx_valid) {
-			v = cpu_to_le32(ATH12K_WMI_FLAG_MLO_LINK_ID_VALID);
-			partner_info->flags |= v;
+			partner_info->logical_link_idx =
+				cpu_to_le32(arg->ml.partner_info[i].logical_link_idx);
+			ptr += sizeof(*partner_info);
+		}
+	}
+
+	/* TTLM placeholder (zero-length ARRAY_STRUCT; non-MLO has no TTLM entries) */
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, 0);
+	ptr += TLV_HDR_SIZE;
+
+	/* Operating mode dummy TLV */
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, 0);
+	ptr += TLV_HDR_SIZE;
+
+	len = arg->flowq_args.enabled ? sizeof(*mpduq_params) : 0;
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
+	ptr += TLV_HDR_SIZE;
+	if (arg->flowq_args.enabled) {
+		mpduq_params = ptr;
+		mpduq_params->tlv_header =
+			ath12k_wmi_tlv_cmd_hdr(WMI_TAG_MGMT_MPDU_FLOWQ_PARAMS, len);
+		mpduq_params->mgmt_mpduq_address =
+			cpu_to_le32(arg->flowq_args.mpduq_args.mgmt_mpduq_address);
+		mpduq_params->pn_addr_39_32 =
+			cpu_to_le32(arg->flowq_args.mpduq_args.pn_addr_39_32);
+		mpduq_params->pn_addr_31_0 =
+			cpu_to_le32(arg->flowq_args.mpduq_args.pn_addr_31_0);
+		ptr += sizeof(*mpduq_params);
+	}
+
+	len = arg->flowq_args.enabled ?
+				(arg->flowq_args.num_links * sizeof(*msduq_params)) : 0;
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
+	ptr += TLV_HDR_SIZE;
+	if (arg->flowq_args.enabled) {
+		for (i = 0; i < arg->flowq_args.num_links; i++) {
+			struct ath12k_wmi_peer_assoc_msduq_arg *msduq;
+			u32 cmd_tag = WMI_TAG_MGMT_MSDU_FLOWQ_PARAMS;
+
+			msduq = &arg->flowq_args.msduq_args[i];
+			msduq_params = ptr;
+			msduq_params->tlv_header =
+				ath12k_wmi_tlv_cmd_hdr(cmd_tag, sizeof(*msduq_params));
+			msduq_params->mgmt_msduq_address =
+				cpu_to_le32(msduq->mgmt_msduq_address);
+			msduq_params->msdu_type =
+				le32_encode_bits(msduq->link_id, WMI_MGMTQ_LINK_ID);
+			msduq_params->msdu_type |=
+				le32_encode_bits(msduq->flow_type, WMI_MGMTQ_MSDU_TYPE);
+			ptr += sizeof(*msduq_params);
 		}
+	}
 
-		partner_info->logical_link_idx =
-			cpu_to_le32(arg->ml.partner_info[i].logical_link_idx);
-		ptr += sizeof(*partner_info);
+	len = arg->holq_args.enabled ? sizeof(*holq_params) : 0;
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
+	ptr += TLV_HDR_SIZE;
+	if (arg->holq_args.enabled) {
+		holq_params = ptr;
+		holq_params->tlv_header =
+			ath12k_wmi_tlv_cmd_hdr(WMI_TAG_HOL_MSDU_FLOWQ_PARAMS, len);
+		holq_params->mpduq_msduq_number =
+			le32_encode_bits(arg->holq_args.peer_id, WMI_HOLQ_PEER_ID);
+		holq_params->mpduq_msduq_number |=
+			le32_encode_bits(arg->holq_args.tid, WMI_HOLQ_TID);
+		holq_params->mpduq_msduq_number |=
+			le32_encode_bits(arg->holq_args.mpdu_type, WMI_HOLQ_MPDU_TYPE);
+		holq_params->mpduq_msduq_number |=
+			le32_encode_bits(arg->holq_args.msdu_type, WMI_HOLQ_MSDU_TYPE);
+		holq_params->mpduq_address =
+			cpu_to_le32(arg->holq_args.mpduq_address);
+		holq_params->msduq_address =
+			cpu_to_le32(arg->holq_args.msduq_address);
+		holq_params->pn_addr_39_32 =
+			cpu_to_le32(arg->holq_args.pn_addr_39_32);
+		holq_params->pn_addr_31_0 =
+			cpu_to_le32(arg->holq_args.pn_addr_31_0);
+		ptr += sizeof(*holq_params);
 	}
 
-send:
 	ath12k_dbg(ar->ab, ATH12K_DBG_WMI,
 		   "wmi peer assoc vdev id %d assoc id %d peer mac %pM peer_flags %x rate_caps %x peer_caps %x listen_intval %d ht_caps %x max_mpdu %d nss %d phymode %d peer_mpdu_density %d vht_caps %x he cap_info %x he ops %x he cap_info_ext %x he phy %x %x %x peer_bw_rxnss_override %x peer_flags_ext %x eht mac_cap %x %x eht phy_cap %x %x %x peer_eht_ops %x\n",
 		   cmd->vdev_id, cmd->peer_associd, arg->peer_mac,
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index e8c9717ecfbb..d629db97baf2 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2042,6 +2042,9 @@ enum wmi_tlv_tag {
 	WMI_TAG_RSSI_DBM_CONVERSION_TEMP_OFFSET_INFO,
 	WMI_TAG_HALPHY_CTRL_PATH_CMD_FIXED_PARAM = 0x442,
 	WMI_TAG_HALPHY_CTRL_PATH_EVENT_FIXED_PARAM,
+	WMI_TAG_MGMT_MPDU_FLOWQ_PARAMS = 0x514,
+	WMI_TAG_MGMT_MSDU_FLOWQ_PARAMS,
+	WMI_TAG_HOL_MSDU_FLOWQ_PARAMS,
 	WMI_TAG_MAC_PHY_CAPABILITIES_EXT2 = 0x526,
 	WMI_TAG_PDEV_SET_CUMAC_DEVICE = 0x57A,
 	WMI_TAG_PDEV_SET_CUMAC_COMPLETE = 0x57B,
@@ -2996,6 +2999,36 @@ struct wmi_vdev_create_mlo_params {
 	struct ath12k_wmi_mac_addr_params mld_macaddr;
 } __packed;
 
+#define WMI_MGMTQ_LINK_ID	GENMASK(2, 0)
+#define WMI_MGMTQ_MSDU_TYPE	GENMASK(7, 3)
+
+struct wmi_peer_assoc_msduq_params {
+	__le32 tlv_header;
+	__le32 msdu_type;
+	__le32 mgmt_msduq_address;
+} __packed;
+
+struct wmi_peer_assoc_mpduq_params {
+	__le32 tlv_header;
+	__le32 mgmt_mpduq_address;
+	__le32 pn_addr_31_0;
+	__le32 pn_addr_39_32;
+} __packed;
+
+#define WMI_HOLQ_PEER_ID	GENMASK(11, 0)
+#define WMI_HOLQ_TID		GENMASK(16, 12)
+#define WMI_HOLQ_MPDU_TYPE	GENMASK(21, 17)
+#define WMI_HOLQ_MSDU_TYPE	GENMASK(26, 22)
+
+struct wmi_peer_assoc_holq_params {
+	__le32 tlv_header;
+	__le32 mpduq_msduq_number;
+	__le32 mpduq_address;
+	__le32 msduq_address;
+	__le32 pn_addr_31_0;
+	__le32 pn_addr_39_32;
+} __packed;
+
 #define ATH12K_WMI_FLAG_MLO_ENABLED			BIT(0)
 #define ATH12K_WMI_FLAG_MLO_ASSOC_LINK			BIT(1)
 #define ATH12K_WMI_FLAG_MLO_PRIMARY_UMAC		BIT(2)
@@ -3981,6 +4014,37 @@ struct wmi_rate_set_arg {
 	u8 rates[WMI_MAX_SUPPORTED_RATES];
 };
 
+struct ath12k_wmi_peer_assoc_msduq_arg {
+	u32 link_id;
+	u32 flow_type;
+	u32 mgmt_msduq_address;
+};
+
+struct ath12k_wmi_peer_assoc_mpduq_arg {
+	u32 mgmt_mpduq_address;
+	u32 pn_addr_31_0;
+	u32 pn_addr_39_32;
+};
+
+struct ath12k_wmi_peer_assoc_flowq_arg {
+	bool enabled;
+	u8 num_links;
+	struct ath12k_wmi_peer_assoc_msduq_arg msduq_args[ATH12K_WMI_MLO_MAX_LINKS + 1];
+	struct ath12k_wmi_peer_assoc_mpduq_arg mpduq_args;
+};
+
+struct ath12k_wmi_peer_assoc_holq_arg {
+	bool enabled;
+	u32 peer_id;
+	u32 tid;
+	u32 mpdu_type;
+	u32 msdu_type;
+	u32 mpduq_address;
+	u32 msduq_address;
+	u32 pn_addr_31_0;
+	u32 pn_addr_39_32;
+};
+
 struct ath12k_wmi_peer_assoc_arg {
 	u32 vdev_id;
 	u32 peer_new_assoc;
@@ -4053,6 +4117,8 @@ struct ath12k_wmi_peer_assoc_arg {
 	bool is_assoc;
 	struct peer_assoc_mlo_params ml;
 	bool eht_disable_mcs15;
+	struct ath12k_wmi_peer_assoc_flowq_arg flowq_args;
+	struct ath12k_wmi_peer_assoc_holq_arg holq_args;
 };
 
 #define ATH12K_WMI_FLAG_MLO_ENABLED			BIT(0)
-- 
2.34.1

