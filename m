Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198354;
	b=STdYwi/uBUXdBWuBT7f409KAzcfsIWN6hlCsFUZkmk3BNiwkiRK+zgOyhWKabVIcq4bR
	 poOERzcr8onjyLzQkujr+3Jy5mgUlyehNlYTi2wFpZCjZwkPuC87mQqlW8EyTZiO7opQh
	 OLk1CHTJvpYp1bL0EQ1PX6uS4M2P3p2yj9h0yvCLjjeS5GAovkc/czPtQrhM9wS5a7Mzo
	 JQMrBPwE5rW+j5mr0TWHwN7I4xk09xSOxUcef0nL7qkPagCnBpVs93HPzcEmVZDiZ2G+4
	 C0kioAsmEVjWjoyA54hQst1/PSHmX2iD1U3KAatcX2eoB53JiaFxtV0dJYXvFj0ZOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
	b=wcgM9ZWtYNvq/WjF/XIJoWRcI14yDlsqgB9xuuceS3rdsX8kJOYZhLT/qGxhUwxBD5Q5
	 QHWL3BMUJMfdzzULLjk0gFY/JtgRmUgKxjKjyvG3SWbjgDvq0MMjwe3gVLwR2nh4MaVWZ
	 UzEvrqrZjNa3temnqmFEPMs1yUlcghcNGQVtiVOzBH/4b1IPNbKjizg4//Frn7bLxGwLv
	 bcb6qR3XqMH6s2lZSmWrpME5PLsZwkNp5ILRJqEZ5C9HjEi1BMzmDIXIarhqxwE4EZJyk
	 mQqTv0t/YtGDbAmB34y6octA9aOtj8Ibm6TYlHtsM1qnYZb+vhw5nuYncCB52l6D0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2fRMLuu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8pPIOn3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5B9606A691
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5B9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2fRMLuu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8pPIOn3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGPv3829943
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 07:59:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gnS69Thds2z
	beafk7j3IXNjGjazPPBdJpuWvjeVAPgc=; b=T2fRMLuu66QcxfiA6ztgrheyS39
	k+tKI9TbAHW3IDyLJI/ce+inTxtVJOPdLzadi2UKTUVBLTlJNX4Y6Bat6PhRXX2d
	MjqjSbuFLbezOQVDXSpxKCb7RpygAEcAFkNx96aOdmsRCsqutqxKbyZ8ym26X5iP
	f70MQ1zf4H6XJE/WoRt2QIwLHrR1d6AgILdYjB8KhGhGSdWbhN32VoBmDIWl5F9w
	E4ba6eSvpuqlvtzFsKuTGI7vTjlBPDOZm3a5CJIZrZBPSadkNqC8R9ZFd2nIAuP2
	8+UAk9ilBcK8yCpw207t3hMidL5Z7CV7MHgchAeaQfNLv/gdI5V5RgpQq8g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jd9v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 07:59:12 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so7842664a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198352; x=1796803152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
        b=g8pPIOn38sEP3fhszUdBXLI33Zbi49VQMAunLGzGmn1sGWBU85zVaY8ILmWtzSXMYt
         1uSAoztAI7wriglUmEXivZMVH3FhakPYXCJutleyiioCzDfJ1R9+edr6ABhj5BUVmpkW
         zTersU0wahnOs8TcPNJnfzyrF7CpQwaZq10oFS51lItJVqQccCBfCU0YgllWT/6W+Spw
         w30iXZGEewh9JM9ytn80MLh1DGoAhuKWlRufXhh4iuQDSDFTwCpl2OL0sgYhZgm5L4ay
         ZkgySt/Vw+UtD/JMA5qnQ+bWGo3jV/Rxd3h3+TKpSv+j3cBiohpUm6Wh/5ruCpzm9F31
         hqzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198352; x=1796803152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
        b=QGx3lvoD+puTHwMgOt5GbPxWJGscV1PrpqIFZ4fbK4akquM+37Nrozl1nYrgJ3Mdz6
         22Xlwdo/+QaLxgP+5QWUQdqTNHmqOwT4uUhZUFoknGmosR5/dfi572/0mG83N4pRJqtF
         xRmJJb7Uud+uqyourahC3eON7hPPEtK5193hNxTIXXHHq+SollqpzCFie3IQ8Xs/6QXk
         0k++VnCqZCuSJWwyAjQBR9dAWIBU87qd79gwCcx4I+tE99a7/ac8YQJzh4rNnIWrtwaH
         iOuz+mzhtWfexW/VMHz3/gpsHHKUkUGs91NRZ/BnyxzBJ05NDeu3syPSrvo5ji5N80iA
         Dm2A==
X-Forwarded-Encrypted: i=1; AL+hErHzeXpMkE7jVeTyolmnwx6uA9dOpohqvX6fj0jw2sfyGZqKWM8Q9Ac9UjafVwEUrBrtXI7DXuu9fSrAM1X24A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CzwcTYmiiTbcIWYl3jw1cFtrXJzLQ3EV3CETHVzxwFIeRlW0c
	VzEpwC0ypUV6hnCr1lR1uU8W8JACNvojJZpGcNizAezzr4zrb4HO3mW2PtkTHDs1oYNx8BCR4Cp
	wngafqwoOkOmCoO11Cvo3+6pigiTei8tAAfAdEOTQNALbMsTE4eCMo/E+IAMlTa1JnFHEyA==
X-Gm-Gg: AZFdTZcD0HY6qGeES0A9iPp6xnWnO+NSNvln+avdeTd3IGJXKQRreRBFhPKxzA4Po/u
	ZGu+4zNV3HulETeQE85zpm64rPQZaY05V4ffXKjsIqs2drd9fs4eD7CTiJZtFr/fWJcv3xx/WWK
	2JoPuRi9MN9fkuWhhPdzWiIeAs/W6B1/uHR4/o0fji9UY/uABldZCBK1voLYEemOOb+3bdQEsQ3
	QoPELlQJkn79u9pGrJKtug37C9YpBCuai1UtZe52tbhZkpFLQ4R03NE8V5IBuwJx9LrviHFMLU+
	9YVrZ5G+cWXSdJI3PKoj/zsOzt/XhkM8YB24IwJFKH2uOuJRBMKS1ts3q64kyPMxHEhiofqZKh4
	JB/DKifQmlAXg1DwpDZ1xpOlgh7EKKLQjwhx5kmhDseAsmGhkNdPV0hl5QP0duCwKMdTrIdQYd1
	SGCpSAZBsTIIaMCZC+9Ixm08eDr2tO5Uk=
X-Received: by 2002:a05:6a20:b828:b0:410:cd70:188d with SMTP id adf61e73a8af0-410cd7019b5mr5272816637.40.1796198351714;
        Tue, 01 Dec 2026 23:59:11 -0800 (PST)
X-Received: by 2002:a05:6a20:b828:b0:410:cd70:188d with SMTP id adf61e73a8af0-410cd7019b5mr5272800637.40.1796198351198;
        Tue, 01 Dec 2026 23:59:11 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:10 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 5/7] wifi: ath12k: restart STA link vdev on chanctx assign if channel changed
Date: Wed,  2 Dec 2026 15:58:52 +0800
Message-Id: <20261202075854.709417-6-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-GUID: c5KJX_svIdneSQu5Jjb9m4zCNJkt5xj8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX6o3SrdIZhLZU
 /cBhkEZdDsNBKybCVAruvhfZNhXc6B7pgduTrsGf6u7q5s2+pfIhuzS8sHqfP1o3DEhiFBhFIx0
 U4t2pNVIovejqm4LZ+T5gMzL9AV2ido=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fcfd0 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=XL2xf8-uihB83E6xwaYA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: c5KJX_svIdneSQu5Jjb9m4zCNJkt5xj8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX3so3OSO/ds2J
 4LK/+SVGyOlBi3qIdmrbeIcV4XXeLu/8Z+Xr7OkfmGU+trA4uQnu+7XG4us8wOlCD/V+3nsAlEW
 sq8FYUUlOBVOxVL2Kmirk7qXK9IEfneuET7TQRBNTeOdB/lh4dGDT+7J6y4ArahqLhLOblgR4mx
 lv0yOriKg+3kI/Kr+YYmX3kjbyluUIGvvrfOpva4pAYoW1kjKSRcNsiyTvxOVXfryXpEfLcYwKP
 qFIJ+L/+i76sZ3xo6OuOTFkLRcEBLKPGHjl1Omm79QttFkcXIOzTVE38On5L9FG2I66J//K+YcI
 Toba5zU0CLG/pE9iEHWstcWMLIEB2gYPl7Och8NySPISnQWV71+A1fx9k9OzteAKrlmVzNCmhYw
 3XZGMQC2kgChvpErEEy7XF/xeH9vk2WJ3+ty7ETRWUxrLs5Q71gLmfq4dgZfxSAy3WHy/4pPFpQ
 nOYXNSkJ188jCF6BAlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

When mac80211 changes the active links on an MLO STA interface it calls
assign_vif_chanctx() and unassign_vif_chanctx() on the affected links.
A deactivated link has its channel context released, and a link that is
activated again gets one assigned.

Currently unassign_vif_chanctx() does not stop the vdev of a STA link,
but it still clears is_started. The vdev and the BSS peer therefore stay
in firmware while the driver believes the vdev is not started. When the
link gets a chanctx again, assign_vif_chanctx() starts a vdev that is
already running in firmware and counts it twice in num_started_vdevs.

Fix this by not clearing is_started for a STA vdev in
unassign_vif_chanctx(), so the driver state matches the firmware state
and the vdev and the BSS peer stay in firmware across an active links
change. Only non-STA vdevs, which are stopped there, clear is_started.
A STA vdev may already have been stopped, with is_started cleared, by
station removal, so the is_started check at entry is limited to non-STA
vdev types.

As a result, assign_vif_chanctx() can see a STA vdev that is still
started. Compare the new channel with the one the vdev was started on,
recorded in started_chandef:

 - Same channel: nothing to do, the vdev is already running on it.
 - Channel changed: restart the vdev on the new chanctx (vdev restart if
   it is up, otherwise stop and start), the same way
   switch_vif_chanctx() does.

A started vdev of any other type still hits WARN_ON() and returns
-EBUSY as before.

Since unassign_vif_chanctx() no longer clears is_started for a STA vdev,
clear it in ath12k_mac_station_remove(), where the STA vdev is actually
stopped, but only if the stop succeeded. Otherwise is_started stays set
after a disconnect although the vdev is stopped in firmware, and on
targets using vdev_start_delay (WCN7850, QCC2072)
ath12k_mac_station_add() skips ath12k_start_vdev_delay() on reconnect,
so the vdev is never started.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h |  5 +++
 drivers/net/wireless/ath/ath12k/mac.c  | 47 +++++++++++++++++++++++---
 2 files changed, 47 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 3a92a4b03359..7c7057468916 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -331,6 +331,11 @@ struct ath12k_link_vif {
 	bool is_created;
 	bool is_started;
 	bool is_up;
+	/*
+	 * Channel the vdev was last started on. Used to tell whether a
+	 * still started vdev needs a restart when it gets a chanctx again.
+	 */
+	struct cfg80211_chan_def started_chandef;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
 	struct delayed_work connection_loss_work;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 4478a7ac5253..e3189aa96c95 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7185,6 +7185,13 @@ static int ath12k_mac_station_remove(struct ath12k *ar,
 		if (ret)
 			ath12k_warn(ar->ab, "failed to stop vdev %i: %d\n",
 				    arvif->vdev_id, ret);
+		else
+			/*
+			 * vdev is stopped in firmware now; clear the flag so
+			 * ath12k_mac_station_add() starts it again on reconnect
+			 * (vdev_start_delay targets).
+			 */
+			arvif->is_started = false;
 	}
 
 	if (sta->mlo)
@@ -11556,6 +11563,7 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
 	}
 
 	ar->num_started_vdevs++;
+	arvif->started_chandef = *chandef;
 	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   ahvif->vif->addr, arvif->vdev_id);
 
@@ -12462,9 +12470,32 @@ ath12k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 		goto out;
 	}
 
-	if (WARN_ON(arvif->is_started)) {
-		ret = -EBUSY;
-		goto out;
+	if (arvif->is_started) {
+		if (WARN_ON(ahvif->vdev_type != WMI_VDEV_TYPE_STA)) {
+			ret = -EBUSY;
+			goto out;
+		}
+
+		if (cfg80211_chandef_identical(&arvif->started_chandef, &ctx->def)) {
+			ath12k_dbg(ab, ATH12K_DBG_MAC,
+				   "vdev %d still started on same channel, skip restart\n",
+				   arvif->vdev_id);
+			return 0;
+		}
+
+		if (arvif->is_up) {
+			ret = ath12k_mac_vdev_restart(arvif, ctx);
+		} else {
+			ret = ath12k_mac_vdev_stop(arvif);
+			if (!ret)
+				ret = ath12k_mac_vdev_start(arvif, ctx);
+		}
+
+		if (ret)
+			ath12k_warn(ab, "failed to restart vdev %i addr %pM on freq %d: %d\n",
+				    arvif->vdev_id, vif->addr,
+				    ctx->def.chan->center_freq, ret);
+		return ret;
 	}
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
@@ -12529,7 +12560,7 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		   "mac chanctx unassign ptr %p vdev_id %i\n",
 		   ctx, arvif->vdev_id);
 
-	WARN_ON(!arvif->is_started);
+	WARN_ON(ahvif->vdev_type != WMI_VDEV_TYPE_STA && !arvif->is_started);
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
 		ret = ath12k_mac_monitor_stop(ar);
@@ -12546,8 +12577,14 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		if (ret)
 			ath12k_warn(ab, "failed to stop vdev %i: %d\n",
 				    arvif->vdev_id, ret);
+		arvif->is_started = false;
 	}
-	arvif->is_started = false;
+
+	/*
+	 * is_started is intentionally not cleared for a STA vdev: it is not
+	 * stopped here, so the flag has to keep matching the firmware state.
+	 * assign_vif_chanctx() restarts it if the channel changed.
+	 */
 
 	if (test_bit(WMI_TLV_SERVICE_11D_OFFLOAD, ab->wmi_ab.svc_map) &&
 	    ahvif->vdev_type == WMI_VDEV_TYPE_STA &&
-- 
2.34.1

