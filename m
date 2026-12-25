Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173438;
	b=ky2t/uhvZYPyH6YwkZCxVdfTY67/8L3XEYfnizTIqIumKs20oricpeqw3562qvjl9Qop
	 z6G7NmR3E0xJcD1ee6hgW5jjoFv3JTZ1Z0ulfv2xZFBSsnhnrbCPAwNW0AhXEnIPVQI/7
	 gdLxww0jrNqD4Ah/OkTOHurcBNchv1ZI3cadFpCzgqaD0mq7roz9H/etLe4iIz8+uZ6ma
	 1vNb9B7tjOLPL+2OvznatKf8eee0AGXH5aMJcfmr1zElbau7GrzsTKTRwdXGRiDC/Ja+w
	 mz19U29L681nRnkqp8ham45YTfQEEfwyJekhqxW7VbaQTeiy2ahDKJRPSZxJ0qC2w8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1UIaEyoWfnZv8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=;
	b=C9y0C1bfVmSpUbj9coyZLhfY7mO1s5RN3CwYJhMH7wrAyDTkDJLsMebxgsR8iYBm00eJ
	 AvoeQ36iXfXndhuhRiv84Dd0pzH69yl0XLNThL4vx/szKqJ76ZkCc9IoX3PAYVVdD50eV
	 s0xMltw091qWxFTonlIsj+GUGYhzLsOJet9/oG4fNEQYbBCi1jbbnSOMjXKMrFFHLxVkk
	 XXwafzG9WWa58nWLwyKAj/4p0vmZrsuhu5Y0rWkI0taF39Wdsp//R1FRB4mz6dwOWq6/D
	 8Px8ktInt8tTt7zGXIHydMG081q3qSpoLOuYXqKXzhCQBa6lGFEUh6HgLxce9vvTpHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nmo9nFvj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="T/CnuiXT";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBBF606A339
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBBF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nmo9nFvj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T/CnuiXT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP4129v995506
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1UIaEyoWfnZ
	v8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=; b=Nmo9nFvjaJUDVOspS8VgEl13t4s
	sQe4G6J9aN96BOdXHq6NExyMf/RfdIuoUvSLbho6TLYH+EaUpaB1+/x9gUFTR8ux
	hcIy2DHcXEuc5CvKw371SoAEHCGhA31S+I4XEf9x7HQfWr0saGEjTeTAiP6DzaTI
	qZyCC8QRZ580MG8aTsbCJfTc2cEPsoeuJw13gjNWgbI7t8lmioU1v8o1BT9upBD6
	4MmxYNLOtjPY8Rc9tIfUHrwmNGZR9VxYggfGmwSK+Qzj/OFy1xTu+3/Kn0xaSPd5
	l00nZjKa7HclDy7dtkQzfc/IFu/7RMgaApXAwHpgX8Sjevkx0A5Q32tLosw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw74fju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:16 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce457ef96a1so1760565a12.0
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 20:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173435; x=1798778235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UIaEyoWfnZv8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=;
        b=T/CnuiXTLGFd/pccBWY/b3p0phRkZuTAflHwF2k/d3gm0WNxACEqkFEnDf1TcIBRFj
         giwczNb/32BOptnEvFKckIQfr2MEYasG1XTB3T4rFjbaSx5c1y8vZtfdfmuTOa0PxvGv
         PYCEMqozdOpFbCHj49o+bHRfebFJMxK0LhEX41jyKVOJC90jmTgYi/xblHYo4SzqXkDx
         MXwssFzCCWDw/7lplNn6sKkNkB80r4XSy2rsoP9Az4V4hzmgpih5iSiH9jHvZMkl7jQl
         3r7i8PCN2hJahHYc4e9WqwwdVaWuyksWzQ7S0lqhnse2690PiMDnTTj1i9obcYN+/uY8
         BWVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173435; x=1798778235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1UIaEyoWfnZv8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=;
        b=FxcUVzyt9B7f7iwEjfsrNz7MnYQ8VwkvrLfRd2t0FBK4z8gpSEekdguqpN/vKHECeq
         D1iPZkxpWtrVg2qxH0JSqoC0/kBiJruudKABHHb7zF5Ng5uQPgaxXSPbJ2FrMxa52e5q
         LgpNgkPAGmqMc5xMzmyxPV/CG2oErXS0mC8JWflihIKGmlGmvhhfpXUkkSnqVCITpLHb
         9nwT7cwT6Z6h8x95PtklbIpY0Dq824hGQjIdxCz5JPqPed00bZUbO6F6XpSGn/VrlLe6
         7gvU2JTMkkcPt1H5vSm0/4cYkpXycyQYat+DQWwRkefRL/dvTfgcls/bpPTDgC7D2c9p
         jddA==
X-Forwarded-Encrypted: i=1; AL+hErGU5amQu1UbQBkPSMxqptpo6B7letRTCgWCREUs1Pqj+7TYil7ceKTrdh5/IHdbKfdd1/HMJq8zVI3o5IN+2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKvpzhbyiQe0kVVGaaedNmmWAPo/B/B7D1JoY6yxm8SOokiJB5
	UpOFwtohJarXFeCkIjpda3CAvkH64SRRE3+KcEz9T1JtgHNFffZaWiZUzlqN8wx13H8Zf/mtbyB
	tdZjBnDkafDbeGDqbO5V3pUOFjeYdrzQD1Bx/xA+hsqrhfvafsmAS3it6yKuJjRgah9bDZcp6fj
	7jeg==
X-Gm-Gg: AZFdTZfQfufVQhFjpayegOlCxp+m7o3ek0uHtImjwJBuYUvtTOHFVXMvj3/x5/ba8Fm
	4zX7tilzq6OQh2YzyLdj0odDOj8YCDD45wSdMEAKn0LQSfCOQ0dWkC2uN/hXOVsF07he2oh4KUJ
	7lH+wphFOfUoXOCa5PZCUwQSCsVHpQsEKJo50ACuDrRkxY20DgMPKn1KtCHD5t45h05AQZRfIrr
	lztf3yb7U9ds9bFZPVs9jl6h4QXIK7lvYuGNF5gskrj7cj5EgvIls2GIeQfMTzhDJVthFSQDsbs
	ObpUlQM3CFc5sWlAFjVjrKw+ctafMIaSrl7dUSEZx30ssWGHGiwAPdFu9tQtyJobFEDOA5Tbgvr
	UUKiU2pwUKAbRbKkl1JdqGtkEn33J1NX2SNdPNGx2VpkCaIOPrXAbh1qxtsN+mKQPO1fGactKI9
	5JpJEjLzZCzS/ZEm1Uod9/visgByn0WEtbEtX47Q01Iw==
X-Received: by 2002:a05:6a20:c793:b0:42f:4ac6:9980 with SMTP id adf61e73a8af0-4306cb72ee5mr8404187637.38.1798173435350;
        Thu, 24 Dec 2026 20:37:15 -0800 (PST)
X-Received: by 2002:a05:6a20:c793:b0:42f:4ac6:9980 with SMTP id adf61e73a8af0-4306cb72ee5mr8404173637.38.1798173434831;
        Thu, 24 Dec 2026 20:37:14 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:14 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 2/7] wifi: ath12k: send overwrite flags and AP MLD addr in MLO link set active
Date: Fri, 25 Dec 2026 12:36:59 +0800
Message-Id: <20261225043704.3915154-3-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-GUID: zcn6suUQYJOGP61rGWJuIdRiZihGKSuL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX2gJK3kAaDJQZ
 nY/oqY69jQkHnFGP5CZ0sRqw/VKV+tIejH5tz9qA7A4bRXyJClf+sNblG2CIG4OVrloLs8h7b+k
 Vez1/T9XCQmGoG/4IWKEjpmKP+rdO1rgdozOJH6Ph63EPozRasOkT15MDod/hXg9Iz59peOgMMn
 1wuh4oyaP5hEy8b+AvlKVMCiuIGfthfyiBwpwKdlk0usQyi1EQEogpSI78xsszULZZMM29oLLNm
 e4sVUcBXucsQjaWwBpDxIVyyqodlbSkdTCn/lEyRD2FBxd1JX3SGUaxnV6sVynURI/tzXAatXxX
 1H0clz0Be/Q5m27SZJHuux84JQohHPjHLI6dgy6yBp6rd/HI6e9qqToxsYCw0pI4j7Z0n6B60or
 C7xIwNMUWVkpCe27zo6wU4qpKMLLzqWXuV+Z/Ur5DjHvwKGL4o+bwsS3YiN517Hl6Y66JAJ73dz
 OX5yOFB5uVU0Mj9zunQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX7pqTp2r9v0+Q
 jDlS6hdaBRA6wAMhIuiPE30nDbkFXIS4hMZkt/rddsE823UrtlUBoacPfTkafGjYfrFvLCunkp7
 xJ+sxxQOIXJx3r8yf14tC4qocSrqAvc=
X-Proofpoint-ORIG-GUID: zcn6suUQYJOGP61rGWJuIdRiZihGKSuL
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2df2fc cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=2wyP5r7tFOAPNzKROpoA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

When CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP or
CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP is set in ctrl_flags, firmware
replaces the existing force link bitmaps rather than OR-ing the new bitmap
into the accumulated force state. Without these flags, successive commands
accumulate: forcing link A active and then forcing link B active would
leave both links forced simultaneously, making it impossible to clear a
previously forced link. With the overwrite flags, each command atomically
replaces the force bitmap, giving the driver precise control over which
links are active.

Encode the two overwrite flags in WMI_MLO_LINK_SET_ACTIVE_CMDID, and copy
the AP MLD MAC address from the argument into the command. Also fix the
CRTL_F_DYNC_FORCE_LINK_NUM typo.

ath12k_mac_mlo_sta_set_link_active() takes the AP MLD address and sets
both overwrite flags when the mode is FORCE_ACTIVE_INACTIVE. The existing
caller passes NULL and uses INACTIVE_LINK_NUM, so its behavior does not
change.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 10 ++++++++++
 drivers/net/wireless/ath/ath12k/wmi.c | 11 +++++++++--
 drivers/net/wireless/ath/ath12k/wmi.h |  4 +++-
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d..3facff2b88c8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7703,6 +7703,7 @@ static bool ath12k_mac_freqs_on_same_mac(struct ath12k_base *ab,
 static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 					      enum wmi_mlo_link_force_reason reason,
 					      enum wmi_mlo_link_force_mode mode,
+					      const u8 *ap_mld_addr,
 					      u8 *mlo_vdev_id_lst,
 					      u8 num_mlo_vdev,
 					      u8 *mlo_inactive_vdev_lst,
@@ -7715,6 +7716,14 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 	param.reason = reason;
 	param.force_mode = mode;
 
+	if (ap_mld_addr)
+		ether_addr_copy(param.force_cmd.ap_mld_mac_addr, ap_mld_addr);
+
+	if (mode == WMI_MLO_LINK_FORCE_MODE_ACTIVE_INACTIVE) {
+		param.ctrl_flags.overwrite_force_active_bitmap = true;
+		param.ctrl_flags.overwrite_force_inactive_bitmap = true;
+	}
+
 	for (vdev_idx = 0; vdev_idx < num_mlo_vdev; vdev_idx++) {
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
@@ -7813,6 +7822,7 @@ static int ath12k_mac_mlo_sta_update_link_active(struct ath12k_base *ab,
 		mode = WMI_MLO_LINK_FORCE_MODE_INACTIVE_LINK_NUM;
 		reason = WMI_MLO_LINK_FORCE_REASON_NEW_CONNECT;
 		return ath12k_mac_mlo_sta_set_link_active(ab, reason, mode,
+							  NULL,
 							  mlo_vdev_id_lst, num_mlo_vdev,
 							  NULL, 0);
 	}
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 655102c78450..79b58a4fa0b9 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -12232,6 +12232,7 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 						 sizeof(*cmd));
 	cmd->force_mode = cpu_to_le32(arg->force_mode);
 	cmd->reason = cpu_to_le32(arg->reason);
+	ether_addr_copy(cmd->ap_mld_mac_addr.addr, arg->force_cmd.ap_mld_mac_addr);
 	ath12k_dbg(ab, ATH12K_DBG_WMI,
 		   "mode %d reason %d num_link_num_param %d num_vdev_bitmap %d inactive %d num_disallow_mode_comb %d",
 		   arg->force_mode, arg->reason, num_link_num_param,
@@ -12244,10 +12245,16 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 					 sizeof(*link_num_param) * num_link_num_param);
 	buf_ptr += TLV_HDR_SIZE;
 
+	cmd->ctrl_flags =
+		le32_encode_bits(arg->ctrl_flags.overwrite_force_active_bitmap ? 1 : 0,
+				 CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP) |
+		le32_encode_bits(arg->ctrl_flags.overwrite_force_inactive_bitmap ? 1 : 0,
+				 CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP);
+
 	if (num_link_num_param) {
-		cmd->ctrl_flags =
+		cmd->ctrl_flags |=
 			le32_encode_bits(arg->ctrl_flags.dync_force_link_num ? 1 : 0,
-					 CRTL_F_DYNC_FORCE_LINK_NUM);
+					 CTRL_F_DYNC_FORCE_LINK_NUM);
 
 		link_num_param = buf_ptr;
 		for (i = 0; i < num_link_num_param; i++) {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index a1dd8b2f023b..d431d595da8b 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -6499,7 +6499,9 @@ struct wmi_vdev_set_tpc_power_cmd {
 	 */
 } __packed;
 
-#define CRTL_F_DYNC_FORCE_LINK_NUM GENMASK(3, 2)
+#define CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP   BIT(0)
+#define CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP BIT(1)
+#define CTRL_F_DYNC_FORCE_LINK_NUM             GENMASK(3, 2)
 
 struct wmi_mlo_link_set_active_cmd {
 	__le32 tlv_header;
-- 
2.34.1

