Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272649;
	b=r773SvddbmFlPBUMtiT9s4VSGLfoANFKxZ6cucRsIqzTclUyGDb9ixfLLvacTchCO+7B
	 hrMRQVp/fajLyLqolcI9Hja535nlVtFGNO6Y1vXoDI0snaldzhQg8tuaGxtETS5LlAQJN
	 dYdU9bU4clX3f8DipD7p06IYGO0LyNXDTYCf1lMKvaVuDalL2TRj/88X7062b2r8nPmgF
	 kVmLratZc2fByKKJgb/2Z9FkRWE1cTnN4RusiOg2qkYQlhDc2cILqxWAZ9pcJ42Ykxl83
	 mnGF1qJ6rVPdhs/f/WCvWkWFIZFUJiiJbWxtVtG7lGMG5uIjw/mtIpY9V+DF2XjJAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YcZ4uve6TEvULndPZaohVRwCo1C1uxiIXtNhGA52IAw=;
	b=JHx2fyiPVUqEj/jc5/gjoWOcqYeOPV2nkPQk13SG5KwAqkNqEtzFTpetrJjP4UQ8O2yr
	 IwEjhPeRv5e7+Tt5izSRt/DKq6TpjLPS6TNSqS/BR3QMESaNxq4bQLWHY/Jnzl6BhYT1w
	 eq+B+6884usUdvLVtnQH7Nj5GgUjkee7PO/VgtuQ3aJ0On4e+esO1+MDBh5+4beu9ZQg2
	 sbyFgMrK5uFel6h9IR6ac2JLum3VpJAM83Aq0mTYYGBR5YsDFbUoTObVioY4kf2OOK0NM
	 Dec0cBzZ8+KQDfQlzTL8NPg10V8cJSh2NN0k1zn7nhihYOyg/jxnMur9dlMgyjgb+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfeKlyOf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8qQnt71;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08AC606A337
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 04:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08AC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfeKlyOf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8qQnt71
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3362Ac3563056
	for <linux-wireless@vger.kernel.org>; Thu, 3 Dec 2026 04:37:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YcZ4uve6TEv
	ULndPZaohVRwCo1C1uxiIXtNhGA52IAw=; b=WfeKlyOfmckStBUmo/tNM3bnynG
	ebsSq/LeeLgclGDg2PvIT2F39Edj+TjTcIrNQaNlLQSzdWnGpt8tTWM01UjSo3R4
	JOvTDj9uIkl2QTNF4rf3UQSkDKGwwCNhhH11tta6dm/IYpn5cD0QlnAxeC9utDCS
	u4DGkHgH7fu9W8JL5PiDheAu4CqBL9eB3JxTzElcLjd/W8chaupAYJiVu522yaYB
	0kdhR2YPlsohrqATmvUqwFZIMuV9fNTxpKTsoVGuxHgL0LPPB5XcsCBdXAr4UDMq
	L1LWla0w0d1ZZ461m3c44MAHZ/6Z62r8UInJAv3cCRA5ZbLNBajdYkk5sWg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3skx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 04:37:26 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so16470541eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 20:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272646; x=1796877446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcZ4uve6TEvULndPZaohVRwCo1C1uxiIXtNhGA52IAw=;
        b=f8qQnt713i7l5zDDPkeBHSUCIHVbPZ1t7twYN2F4W0duH/U0hvraGGqdw0HPKm+nbk
         x+YLvqAvvMS4cabKPfgx4Ynu5nECNq+RkookwINOTuw+7r9TCce+ML9MFMAizK6OLOYW
         eWFvr7zPzA/lSlDAPd+hBjlGoWSm+DgOIpZxbodJzkqanBkTWtB8PDoSExLhRl73fAT3
         jGAUgNiOrZo34pnOeGrVi31/dENUXqW1hajbpun4Y9MfpPdduV6UC9dwI25+7s2Y2Iea
         4Kux+k71GAZYTH/ihFSjMbxy71EfFqNib1rpLOeiuJkURT8qKLguL2wkmPUOfXWozaeY
         cP7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272646; x=1796877446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YcZ4uve6TEvULndPZaohVRwCo1C1uxiIXtNhGA52IAw=;
        b=FFl6x60I0rJtCBYgaXuQeGDRuZiZ0OPWX/0wUp6vbmDrE3vzbT8Dthum9taL5GdIbW
         2W2nPvcyjqHHypZ5emc6Am+OT2YvQJTNZP3XdyLcSLvNx1PS4Jy1Qda94SSlHHJm8OC9
         jnWPgzdih38CEllZQMy2uqf0TT/WKAYlN9rG9zUrexr/ns0yy9evgIfbkZ2d3ck4AUHy
         2SETEGrev3ghtJYcFWseu+/J60BydnoT3ikWBrjBe9Nr3Modzx4+61jSqJDTjgu5OwAM
         I/myj3iTFgFz0a/jU2MRK8xS+XxXUhazJO70y7FIjMnfxuBGbH/9nTnJufFtqzFQLNo3
         G6Gg==
X-Gm-Message-State: APuU4Z+f1c6j6M31fLqUogAeivLKyoKPjRfO9IVtNw2jriQLrZxzb/Or
	QR/nUa/ydsGTXAjEkAhlY9p4NKksX9qzDDH/mEYyxIGgia8Y0iqIOppwn0XUD7jX7PKmz27Pups
	cIYXrBwK/57/Nd69OETm8ERT/hxkjgZxt9Q+CZkJ4p/gUa+yAdTl2M1m2R8L0MiO/XA4Eq3T+qe
	PTWw==
X-Gm-Gg: AZFdTZegwpIBfA0KxH4o6OLCpCdbI5J39J1U5Zh9Xacp3KW7pRhH1mc1SPUx/YeIygi
	1vJ2Yfa+02qtnmQREG/o3wEbhuJnpAddgh50jJ5j6BKmZMcNWaJ/rpIaTk+l9CiPlkdBOjLixY8
	sV9L5Erhunt8GTEYWR2hkKAcQDMpi5Ewjgy/hnsHCeBQgKhGw+CVP0W6mZf7KxH6/IvA1p76+67
	QFucIWWnqOWCq3efLhi9WyT4SoU5FI65ye6YmyJ4GgxVaffny6ZbQ/RuEW1kFvqMDM9wlruIhGt
	knxXYgWdK/T/dPMOXcbIFgfR57ENhrxBl+7fhoUERhTFMh2d/l/IWVSepv81zBULeo7Gk0wpKH5
	7ZQNC8VWAIH8NVt79YPsvExDHM+TFmCuvxC2aYmoKZ3gbx5x0RmHPC42uyfRxbqJDeSgzsEHMKP
	zrJYomGSPVrkIJdzP6bji+BoRtww5uMWL6/OsZlgMjwkQbAonZOgiG4Wox1icbj0kvWIKUcRkTx
	1AE2vk=
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr32857112eec.18.1796272646036;
        Wed, 02 Dec 2026 20:37:26 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr32857088eec.18.1796272645267;
        Wed, 02 Dec 2026 20:37:25 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:24 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 06/10] wifi: ath12k: Add CUMAC device configuration command support
Date: Thu,  3 Dec 2026 10:07:01 +0530
Message-Id: <20261203043705.2936613-7-sriram.ramachandran@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10f206 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=pYe198yvBL4qqNn9LMEA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX2v7V04oI633o
 7vP3MOSBc8QxAAUPs+U4O+HweryO+I7Br6Ix6Jtz/rQQxTPdM+bz89KnVNTyuZBzhgZ1SX4N7ny
 T3KODC/JUeUW48xH3ROBVWMz+u4yzTo=
X-Proofpoint-ORIG-GUID: TKLpp1x1SJZMWKhWwCxlJ721x6hCIouK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX5v9PtNVXDtu8
 T7DnNOLE9YIjgdJibIXbdUzJNckg10d4o49UoGOdvnAaLVw8uFbWHoh8i/5N+lILGqlD1jb4amd
 rLkYkWAWqt/c8lbRs6ygg53HcjKlE7CrJBNYC4CGFz6x90YwTB/NM1QbhsOCatEka43pf2g5/vK
 Hj5LGrZ8nmMCD+35lhc00c9VtLj8MlyDHaSzIzxWgL/TRZQ/NMd/Q1yefPWGZGhvyyvQJheE910
 rj5MiF18dwLmj1mWLQYMoVcPvgKlcm5y6HCghmlmUdJnWTB0WF+dU+I7josZHtTJIviW//K2ZYS
 jsedhWm5i0A2SCQ/0cE3BjGKLO44WKNG/RWJB4VaM1x9M5rOtQql4KF0WExtYtwYDxyBR3BWnG5
 HCYGbmuc08hc6vfrVUgwVzDKf3lOz1yuF0BpUwd3MANz8+eWsaGV0oOL5ZjZXShnS0wc/48KxOR
 sKctrDHP9TiXOa2aHsg==
X-Proofpoint-GUID: TKLpp1x1SJZMWKhWwCxlJ721x6hCIouK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018

Central UMAC (CUMAC) designates one device in a multi-device group as the
master MAC for coordinating shared resources. Add WMI command support
to configure which device ID acts as CUMAC during hardware group
initialisation. All devices in the group that support the command receive
WMI_PDEV_SET_CUMAC_DEVICE_CMDID carrying the CUMAC device ID, so each
device learns which one acts as the central coordinator.

The driver checks WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT in the
service bitmap to determine whether to send the configuration. When
supported, WMI_RSRC_CFG_HOST_SVC_FLAG_CUMAC_CMD_SUPPORT_BIT is also
set in the host service flags during resource config.

The first device is selected as CUMAC by default; selection logic will be
extended later to pick the optimal device. Failure to configure CUMAC
on any device aborts the hardware group start.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 71 ++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/core.h |  2 +
 drivers/net/wireless/ath/ath12k/mac.c  |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c  | 90 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h  | 23 +++++++
 5 files changed, 187 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 677eb6335008..1c2b7e4ee411 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1192,6 +1192,67 @@ static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
 	return ret;
 }
 
+static int ath12k_core_send_cumac_config(struct ath12k_hw_group *ag)
+{
+	/* Select device 0 as CUMAC; selection logic to be extended later */
+	u8 cumac_device_id = 0;
+	int i;
+
+	if (ath12k_ftm_mode)
+		return 0;
+
+	for (i = 0; i < ag->num_devices; i++) {
+		struct ath12k_base *cab = ag->ab[i];
+		int j, ret;
+
+		if (!cab)
+			continue;
+
+		if (!test_bit(WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT,
+			      cab->wmi_ab.svc_map))
+			continue;
+
+		ath12k_dbg(cab, ATH12K_DBG_BOOT,
+			   "cumac: selected device_id=%u as cumac\n",
+			   cumac_device_id);
+
+		for (j = 0; j < cab->num_radios; j++) {
+			struct ath12k *car = cab->pdevs[j].ar;
+
+			if (!car)
+				continue;
+
+			reinit_completion(&car->cumac_setup_done);
+			ret = ath12k_wmi_send_cumac_config(car, cumac_device_id);
+			if (ret) {
+				ath12k_warn(cab, "cumac: failed to send config pdev_id=%u: %d\n",
+					    car->pdev->pdev_id, ret);
+				return ret;
+			}
+
+			if (!wait_for_completion_timeout(&car->cumac_setup_done,
+							 ATH12K_CUMAC_SETUP_TIMEOUT_HZ)) {
+				ath12k_warn(cab, "cumac: timeout pdev_id=%u\n",
+					    car->pdev->pdev_id);
+				return -ETIMEDOUT;
+			}
+
+			ath12k_dbg(cab, ATH12K_DBG_BOOT,
+				   "cumac: config sent successfully pdev_id=%u\n",
+				   car->pdev->pdev_id);
+
+			/*
+			 * CUMAC config is a per-device setting. One WMI command
+			 * per device is sufficient. So break after sending
+			 * to the first active radio on the device.
+			 */
+			break;
+		}
+	}
+
+	return 0;
+}
+
 static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 {
 	struct ath12k_base *ab;
@@ -1200,6 +1261,12 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	lockdep_assert_held(&ag->mutex);
 
 	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
+		ret = ath12k_core_send_cumac_config(ag);
+		if (WARN_ON(ret)) {
+			ath12k_mac_unregister(ag);
+			goto err_mac_destroy;
+		}
+
 		ret = ath12k_core_mlo_setup(ag);
 		if (WARN_ON(ret)) {
 			ath12k_mac_unregister(ag);
@@ -1212,6 +1279,10 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	if (WARN_ON(ret))
 		return ret;
 
+	ret = ath12k_core_send_cumac_config(ag);
+	if (WARN_ON(ret))
+		goto err_mac_destroy;
+
 	ret = ath12k_core_mlo_setup(ag);
 	if (WARN_ON(ret))
 		goto err_mac_destroy;
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 796d78f84bb6..359fda7e9eab 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -57,6 +57,7 @@
 
 #define ATH12K_INVALID_HW_MAC_ID	0xFF
 #define ATH12K_CONNECTION_LOSS_HZ	(3 * HZ)
+#define ATH12K_CUMAC_SETUP_TIMEOUT_HZ	(3 * HZ)
 
 #define ATH12K_MON_TIMER_INTERVAL  10
 #define ATH12K_RESET_TIMEOUT_HZ			(20 * HZ)
@@ -774,6 +775,7 @@ struct ath12k {
 	struct completion fw_stats_done;
 
 	struct completion mlo_setup_done;
+	struct completion cumac_setup_done;
 	u32 mlo_setup_status;
 	u8 ftm_msgref;
 	struct ath12k_fw_stats fw_stats;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index a2cdcfd485e9..d97cb9877ecb 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -15309,6 +15309,7 @@ static void ath12k_mac_setup(struct ath12k *ar)
 	init_completion(&ar->scan.completed);
 	init_completion(&ar->scan.on_channel);
 	init_completion(&ar->mlo_setup_done);
+	init_completion(&ar->cumac_setup_done);
 	init_completion(&ar->completed_11d_scan);
 	init_completion(&ar->regd_update_completed);
 	init_completion(&ar->thermal.wmi_sync);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index b51137193e1d..0bf199bc5b05 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -157,6 +157,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_peer_delete_resp_event) },
 	[WMI_TAG_PEER_CREATE_RESP_EVENT] = {
 		.min_len = sizeof(struct ath12k_wmi_peer_create_conf_event) },
+	[WMI_TAG_PDEV_SET_CUMAC_COMPLETE] = {
+		.min_len = sizeof(struct wmi_mlo_send_cumac_complete_event) },
 	[WMI_TAG_OFFLOAD_BCN_TX_STATUS_EVENT] = {
 		.min_len = sizeof(struct wmi_bcn_tx_status_event) },
 	[WMI_TAG_VDEV_STOPPED_EVENT] = {
@@ -4274,6 +4276,12 @@ ath12k_wmi_copy_resource_config(struct ath12k_base *ab,
 	if (ab->hw_params->reoq_lut_support)
 		wmi_cfg->host_service_flags |=
 			cpu_to_le32(1 << WMI_RSRC_CFG_HOST_SVC_FLAG_REO_QREF_SUPPORT_BIT);
+	if (test_bit(WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT,
+		     ab->wmi_ab.svc_map) && !ath12k_ftm_mode) {
+		wmi_cfg->host_service_flags |=
+			cpu_to_le32(1 <<
+				    WMI_RSRC_CFG_HOST_SVC_FLAG_CUMAC_CMD_SUPPORT_BIT);
+	}
 	wmi_cfg->ema_max_vap_cnt = cpu_to_le32(tg_cfg->ema_max_vap_cnt);
 	wmi_cfg->ema_max_profile_period = cpu_to_le32(tg_cfg->ema_max_profile_period);
 	wmi_cfg->flags2 |= cpu_to_le32(WMI_RSRC_CFG_FLAGS2_CALC_NEXT_DTIM_COUNT_SET |
@@ -10459,6 +10467,57 @@ ath12k_wmi_rssi_dbm_conversion_params_info_event(struct ath12k_base *ab,
 	rcu_read_unlock();
 }
 
+static void ath12k_wmi_cumac_device_id_confirmation_event(struct ath12k_base *ab,
+							  struct sk_buff *skb)
+{
+	const struct wmi_mlo_send_cumac_complete_event *ev;
+	struct ath12k *ar = NULL;
+	struct ath12k_pdev *pdev;
+	u32 pdev_id, status;
+	const void **tb;
+	int i;
+
+	tb = ath12k_wmi_tlv_parse(ab, skb);
+	if (IS_ERR(tb)) {
+		ath12k_warn(ab, "failed to parse cumac complete event: %ld\n",
+			    PTR_ERR(tb));
+		return;
+	}
+
+	ev = tb[WMI_TAG_PDEV_SET_CUMAC_COMPLETE];
+	if (!ev) {
+		ath12k_warn(ab, "failed to fetch cumac complete event\n");
+		return;
+	}
+
+	pdev_id = le32_to_cpu(ev->pdev_id);
+	status = le32_to_cpu(ev->status);
+
+	for (i = 0; i < ab->num_radios; i++) {
+		pdev = &ab->pdevs[i];
+		if (pdev && pdev->pdev_id == pdev_id) {
+			ar = pdev->ar;
+			break;
+		}
+	}
+
+	if (!ar) {
+		ath12k_warn(ab, "invalid pdev id in cumac completion: %d\n",
+			    pdev_id);
+		return;
+	}
+
+	if (status == WMI_PDEV_SET_CUMAC_DEVICE_ID_SUCCESS) {
+		ath12k_dbg(ab, ATH12K_DBG_WMI,
+			   "cumac device id confirmation success pdev %d\n",
+			   pdev_id);
+		complete(&ar->cumac_setup_done);
+	} else {
+		ath12k_err(ab, "cumac device id confirmation failure pdev %d status %d\n",
+			   pdev_id, status);
+	}
+}
+
 static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 {
 	struct wmi_cmd_hdr *cmd_hdr;
@@ -10599,6 +10658,9 @@ static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 	case WMI_PDEV_RSSI_DBM_CONVERSION_PARAMS_INFO_EVENTID:
 		ath12k_wmi_rssi_dbm_conversion_params_info_event(ab, skb);
 		break;
+	case WMI_PDEV_SET_CUMAC_DEVICE_ID_CONFIRMATION_EVENTID:
+		ath12k_wmi_cumac_device_id_confirmation_event(ab, skb);
+		break;
 	case WMI_OBSS_COLOR_COLLISION_DETECTION_EVENTID:
 		ath12k_wmi_obss_color_collision_event(ab, skb);
 		break;
@@ -11996,6 +12058,34 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 	return ret;
 }
 
+int ath12k_wmi_send_cumac_config(struct ath12k *ar, u32 cumac_device_id)
+{
+	struct ath12k_wmi_pdev *wmi = ar->wmi;
+	struct ath12k_base *ab = wmi->wmi_ab->ab;
+	struct wmi_send_cumac_cmd *cmd;
+	struct sk_buff *skb;
+	int ret;
+
+	skb = ath12k_wmi_alloc_skb(wmi->wmi_ab, sizeof(*cmd));
+	if (!skb)
+		return -ENOMEM;
+
+	cmd = (struct wmi_send_cumac_cmd *)skb->data;
+	cmd->tlv_header = ath12k_wmi_tlv_cmd_hdr(WMI_TAG_PDEV_SET_CUMAC_DEVICE,
+						 sizeof(*cmd));
+	cmd->pdev_id = cpu_to_le32(ar->pdev->pdev_id);
+	cmd->cumac_device_id = cpu_to_le32(cumac_device_id);
+
+	ret = ath12k_wmi_cmd_send(wmi, skb, WMI_PDEV_SET_CUMAC_DEVICE_CMDID);
+	if (ret) {
+		ath12k_warn(ab,
+			    "failed to send WMI_PDEV_SET_CUMAC_DEVICE_CMDID: %d\n",
+			    ret);
+		dev_kfree_skb(skb);
+	}
+	return ret;
+}
+
 int ath12k_wmi_alloc(void)
 {
 	guard(mutex)(&ath12k_wmi_mutex);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 513974b3b4eb..dd14bda5d191 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -384,6 +384,7 @@ enum wmi_tlv_cmd_id {
 	WMI_PDEV_SET_BIOS_SAR_TABLE_CMDID = 0x4044,
 	WMI_PDEV_SET_BIOS_GEO_TABLE_CMDID = 0x4045,
 	WMI_PDEV_SET_BIOS_INTERFACE_CMDID = 0x404A,
+	WMI_PDEV_SET_CUMAC_DEVICE_CMDID = 0x405D,
 	WMI_VDEV_CREATE_CMDID = WMI_TLV_CMD(WMI_GRP_VDEV),
 	WMI_VDEV_DELETE_CMDID,
 	WMI_VDEV_START_REQUEST_CMDID,
@@ -760,6 +761,7 @@ enum wmi_tlv_event_id {
 					WMI_SERVICE_READY_EXT2_EVENTID + 4,
 	WMI_PDEV_RSSI_DBM_CONVERSION_PARAMS_INFO_EVENTID =
 				WMI_PDEV_GET_HALPHY_CAL_STATUS_EVENTID + 5,
+	WMI_PDEV_SET_CUMAC_DEVICE_ID_CONFIRMATION_EVENTID = 0x4038,
 	WMI_VDEV_START_RESP_EVENTID = WMI_TLV_CMD(WMI_GRP_VDEV),
 	WMI_VDEV_STOPPED_EVENTID,
 	WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID,
@@ -2040,6 +2042,8 @@ enum wmi_tlv_tag {
 	WMI_TAG_RSSI_DBM_CONVERSION_TEMP_OFFSET_INFO,
 	WMI_TAG_HALPHY_CTRL_PATH_CMD_FIXED_PARAM = 0x442,
 	WMI_TAG_HALPHY_CTRL_PATH_EVENT_FIXED_PARAM,
+	WMI_TAG_PDEV_SET_CUMAC_DEVICE = 0x57A,
+	WMI_TAG_PDEV_SET_CUMAC_COMPLETE = 0x57B,
 	WMI_TAG_MAX
 };
 
@@ -2289,6 +2293,8 @@ enum wmi_tlv_service {
 	WMI_TLV_SERVICE_THERM_THROT_5_LEVELS = 429,
 	WMI_TLV_SERVICE_ETH_OFFLOAD = 461,
 
+	WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT = 520,
+
 	WMI_MAX_EXT2_SERVICE,
 };
 
@@ -2578,6 +2584,7 @@ struct wmi_init_cmd {
 
 #define WMI_RSRC_CFG_HOST_SVC_FLAG_REG_CC_EXT_SUPPORT_BIT 4
 #define WMI_RSRC_CFG_HOST_SVC_FLAG_REO_QREF_SUPPORT_BIT   12
+#define WMI_RSRC_CFG_HOST_SVC_FLAG_CUMAC_CMD_SUPPORT_BIT  27
 #define WMI_RSRC_CFG_FLAGS2_RX_PEER_METADATA_VERSION		GENMASK(5, 4)
 #define WMI_RSRC_CFG_FLAG1_BSS_CHANNEL_INFO_64	BIT(5)
 #define WMI_RSRC_CFG_FLAGS2_CALC_NEXT_DTIM_COUNT_SET      BIT(9)
@@ -6793,6 +6800,22 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 					    struct wmi_mlo_link_set_active_arg *param);
 int ath12k_wmi_simulate_incumbent_signal_interference(struct ath12k *ar,
 						      u32 chan_bw_interference_bitmap);
+struct wmi_send_cumac_cmd {
+	__le32 tlv_header;
+	__le32 pdev_id;
+	__le32 cumac_device_id;
+} __packed;
+
+enum wmi_cumac_device_id_status {
+	WMI_PDEV_SET_CUMAC_DEVICE_ID_SUCCESS = 0,
+};
+
+struct wmi_mlo_send_cumac_complete_event {
+	__le32 pdev_id;
+	__le32 status;
+} __packed;
+
+int ath12k_wmi_send_cumac_config(struct ath12k *ar, u32 cumac_device_id);
 int ath12k_wmi_alloc(void);
 void ath12k_wmi_free(void);
 
-- 
2.34.1

