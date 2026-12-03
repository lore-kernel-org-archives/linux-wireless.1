Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272652;
	b=Y9EMA+RXyWzg6/OidWjvuJ33leoBawE8zRtGdVUHY13ySGevTHyOYKkhG/gh0RgamCsO
	 96A+sH0My4CfLvnguNYu+6HklayHLbU4kJe+e4WnsBbsxxUR6IhN8il7JlJ/iz1++FNvB
	 gfXGvJv4i0RyqbXpltQYCymSl+n5erS3+S242E4KySAxTSVvlabXNcZkRKM6LVLayB1SD
	 0XKxkFd3UyD6TU4le8F9P1AZ3e4D840TlCX0+z59uT/EMXEXHnv7OJStLK+cP77O3c9m+
	 aiz8+R4DU6Xo/Vm6aSBz/4KNSbXFMHvyINomKNL5ndJMoZVIIF0QxjN0elZYqMJAFxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=02OU1zG8oYMCqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=;
	b=nO7TOXlpCurKiMMyux4+uwrbibbOT6WgJO0G4fOKptyFMj+9s7RhE2GyCvv/OydqCmEc
	 O21BfaLbdAPbp0mqn6qN5/r8zeyaNiavuZTspw+19Nrkv4LBshTb3zfWq9/t6lDxnjAXy
	 lw0vCRX67HyMAqD/psbvY6lKBAT77SJh0uitQWaLIedU0XkFwX/PtbeIK3xkaq1PM2iuR
	 5tucDUq8NGhdqBSP3artakHKgZSdT7d1bRs59jix7C/294D1IkbST7Q/P1eNY4vTfzTOa
	 oewZHpBbved8sePtQY5kUfWU7jHJ1DMlpUHglpoKZQSnTsV7FbCV/D9gu330P7yywLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JqLiIRnL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KoQU9NQp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729A7606A322
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JqLiIRnL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KoQU9NQp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367D12090179
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=02OU1zG8oYM
	CqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=; b=JqLiIRnLmAdjqvYnnjKRnA/Ncdq
	IQqk0yEV/FCPmCmMXlwA6k6afvgaMrmQ3LMkw+3pYckdqGzKqz1mosOnDAE7qW0R
	V5sYv5RuY+h/ccGXhRD/Wnz2feraenglK4nvTy/g8Neo8ABMqToKdQBFhdTW3VHj
	ju6PCEHImRr8P5XGatMJxTYJM+bbX4+MYnt+y28VP7gezdZIgg48O73crDyxKPWd
	Rs2WKroHSxQ2PrGkHFWfp8jldSHZRiZOEkb7HDHIm2Hx/uH9jsFXDKOMVgyYR9d+
	G7eZqe9GIX/sA2wWtYRB34j6wZtcRgnrX30Sifivo5VrBJBfD8unf4LUdUg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a3vae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:31 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so12201905eec.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272651; x=1796877451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02OU1zG8oYMCqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=;
        b=KoQU9NQp3lp/3v4ZhLvb67p6fCObXorLhhQsebMUrUNr61/vE2Mtq8JPPsmP4O4CUn
         M/7svX5bihJh0OVUzMtAeDePN8moXlYE7O8BWqoc8SxP6eFkZ30Su85XJhnXZcSeAO0z
         g/i3kJwP2fpP5/DQsLjsMBX4FUMPEjqSUP6TarxzbWTgo7S276hGd20X2lMJc39wSG4B
         ODKkuy3jUgZpYFBs4wopotfGYOYdUK4xTu4q7/hqMc4ETLgRHMjujRkZ6sKjhhH0Qn4Y
         Z3/QWqo4qTDBzfu3f0AWlX8n9l1mfVW6h2Jv5BYNpHkYVDv4pf2I4oYWETqFGPfDVS9R
         mh7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272651; x=1796877451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=02OU1zG8oYMCqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=;
        b=PJ5Nrekiq/qyobeKU8xDrOwKyw5uHoB1+uQqGFLpB9SJ9Ba2k6jkCE+q7MX1oHdf1s
         oNwLLEyh3BmNtWTok7SCmuAOvlqAJQeSMh4+95N8Luf7/f5ZGtyo41kqKbuV0ZKrkifW
         y805n8/nFilw3Szk/Z9vNj+8agSMeX6mjOotmRnEEqNjGFSd3S2038M8mruauO9uExEA
         HlI/kq0wQFQeM911jN0a5fOS8eqiuqjJ4kwi1Qn3z74UkWwhd6XQ3jh4TM7KYYFONU3k
         uSpRdu5oeWSvc5XdHXL4HMQFFrf6DZSWB8xnqXQ+/O8KQFx8T/tJMikc2HyP2ZjBIbvY
         UMrQ==
X-Gm-Message-State: APuU4Z+T1S8EUcNfVrjjDH4OKOfWeZ7qxuwMX3CW+2yDKc6qnVIociAg
	MwQFukgfkLQmUGCQKDtsWl1V5oNiC/stA2ARDGNU6Ko/FpwO684gF2XqyyUsO/H+WxRJObKQwn5
	yn2LWzFVHtO2k2y29UR/PPsAGSb8Zb+qMBH98b2Z25uvIMfuZ8l0RoQOPP+VzklFUXhFElQ==
X-Gm-Gg: AZFdTZfIonG4zhhSSqxI/auJeSSOXAkwW0iisdN5RpyNWp9RAJhGb5AVxrg2eUOGKMI
	7FOQ0wEwP9Q6TJ2zyYU0Fjz+KttPSyYmAsgE561QCaheJAHyu81BTTuT4QG5oZEMUZWAL9AQBKW
	obkRMrwMgzkeJyxTKNez9vyH7BLO/VRVjoTkFKppECVc0XVPgAxmkw2XzBNhb83aN9+wNlrvZvB
	8Ri10yWaUiuPlpjjoNe6OE7IloNTaV9Xg75h00f7aWHSLQB4lUHLAma/P5iun4srea0T7stnnWC
	H/mUJao/6BltXWjS/rZNOhrjD8iX1JRLlFKPF9LvK48FsxRoiuYrISlXCYhRiCmoDj8gBQprZz3
	tj/auG3clMrrEjklBPtMlC9746xcT7aT8fLMS2gDmEhkV/WKbJEdxCVVV8P7xxskmJitHSzC5jt
	skjzGh7MY/ZTVW+xSE6eJ9QfoWzWhcTdozYFV1AVYmSlFzoO44iRd9FMeMhrGOf1nOPrQqINx1P
	vksBKU=
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-385bc4ee6c2mr38972385eec.37.1796272651030;
        Wed, 02 Dec 2026 20:37:31 -0800 (PST)
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-385bc4ee6c2mr38972367eec.37.1796272650497;
        Wed, 02 Dec 2026 20:37:30 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:30 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 08/10] wifi: ath12k: Authorize AP self peer and use correct peer auth mode
Date: Thu,  3 Dec 2026 10:07:03 +0530
Message-Id: <20261203043705.2936613-9-sriram.ramachandran@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: bVxf3vyst68j-vLsnmMb8kkd2xxPcAHi
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b10f20b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=rfQJETCESuoOgqpPJrMA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX2i34yRExs5vM
 kCKad8VfQGvTu4SvRAQnI/00hMAii/YKd5k+PP4TQJLcSxybSo/GGUA4eVf5M+CKRW9XSKG04N3
 70zsI1Sj/MkSpBZfuYWm4FcHYMJTxpe5KlVBFPlMJwcsw4Lkpw1d7XNjof/A+IaaQGo/ag1VBnn
 2G14QpjpWZ79XgIHtEJHb+NqXvq17G/D/AV4zW06XxSU3U6iK2p9pIRK9y+c2jthmTeNOUdkKdl
 gn73nTH2fkSprpXLPvIalvJ7nA1UwfPXa5lBcIQzBbYAs/WDAXPkGAISX3BaSAUNpG0+Lc4btMq
 6KRuURinMUivxXDb24fYFVNS2Pn9W+F+UX4sOFeIpfR8n9ikafnNsNHDCuO0WIsJA3V9KrKVU5j
 +ZquMJIgb+Pmepsret/gRJsufAfjv8PZt7uV5ZxO6N9Jn6Cu2pgnUfjMmbDijcfk3sREeRMwWTi
 v6U3YcriOImTkM7PJDg==
X-Proofpoint-GUID: bVxf3vyst68j-vLsnmMb8kkd2xxPcAHi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX0aVv0yHRI69w
 HCrazqGtuHdbtwzJ1rU3obgd1S1JL6l0227TriHDrOdd/Vp1NKvWyeNIKho0DoZQE6ZUMuKKUJp
 J57XMpVMWj/m/aGAWrynJU2zBfDiIeg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

AP vdevs rely on a self peer entry in firmware, but that peer is
not explicitly authorized. Wi-Fi 8 firmware requires the host to
explicitly authorize the self peer before traffic can flow.

Authorize self peer based on the AP mode during vdev bringup sequence
and abort vdev-up on authorization failure rather than continuing with
an unauthorized self peer. This is a no-op in Wi-Fi 7 firmware when
sent to the self peer.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  | 33 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h  |  5 ++++
 3 files changed, 39 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 04faee8ac057..1945eb1415fb 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -339,6 +339,7 @@ struct ath12k_link_vif {
 	int txpower;
 	bool rsnie_present;
 	bool wpaie_present;
+	bool self_peer_authorized;
 	u8 vdev_stats_id;
 	u32 punct_bitmap;
 	u8 link_id;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e9d337b54316..c2e6e9601092 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1897,6 +1897,32 @@ static int ath12k_mac_setup_bcn_tmpl(struct ath12k_link_vif *arvif)
 	return ret;
 }
 
+static int ath12k_mac_authorize_self_peer(struct ath12k_link_vif *arvif)
+{
+	struct ath12k *ar = arvif->ar;
+	enum wmi_peer_authorize_mode mode;
+	int ret;
+
+	if (arvif->self_peer_authorized)
+		return 0;
+
+	if (arvif->rsnie_present || arvif->wpaie_present)
+		mode = WMI_PEER_AUTHORIZE_MODE_SECURED;
+	else
+		mode = WMI_PEER_AUTHORIZE_MODE_OPEN;
+
+	ret = ath12k_wmi_set_peer_param(ar, arvif->bssid, arvif->vdev_id,
+					WMI_PEER_AUTHORIZE, mode);
+	if (ret) {
+		ath12k_warn(ar->ab, "unable to authorize self peer %pM vdev %d: %d\n",
+			    arvif->bssid, arvif->vdev_id, ret);
+		return ret;
+	}
+
+	arvif->self_peer_authorized = true;
+	return 0;
+}
+
 static void ath12k_control_beaconing(struct ath12k_link_vif *arvif,
 				     struct ieee80211_bss_conf *info)
 {
@@ -1914,6 +1940,7 @@ static void ath12k_control_beaconing(struct ath12k_link_vif *arvif,
 				    arvif->vdev_id, ret);
 
 		arvif->is_up = false;
+		arvif->self_peer_authorized = false;
 		return;
 	}
 
@@ -1929,6 +1956,12 @@ static void ath12k_control_beaconing(struct ath12k_link_vif *arvif,
 
 	ether_addr_copy(arvif->bssid, info->addr);
 
+	if (ahvif->vdev_type == WMI_VDEV_TYPE_AP) {
+		ret = ath12k_mac_authorize_self_peer(arvif);
+		if (ret)
+			return;
+	}
+
 	params.vdev_id = arvif->vdev_id;
 	params.aid = ahvif->aid;
 	params.bssid = arvif->bssid;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 5fad7749cd5f..e8c9717ecfbb 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2335,6 +2335,11 @@ enum wmi_peer_param {
 	WMI_PEER_CHWIDTH_PUNCTURE_20MHZ_BITMAP = 39,
 };
 
+enum wmi_peer_authorize_mode {
+	WMI_PEER_AUTHORIZE_MODE_SECURED = 1,
+	WMI_PEER_AUTHORIZE_MODE_OPEN = 2,
+};
+
 #define WMI_PEER_PUNCTURE_BITMAP		GENMASK(23, 8)
 
 enum wmi_slot_time {
-- 
2.34.1

