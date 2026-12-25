Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173447;
	b=BmHJ05Gj951zmHeyN4GqZKrPrEzQQWN9n/EvppHL86BFFJ2pie54qmy0BsXtbImXlZXv
	 QOYLdGzxtcrIjtKfeZLgx/kw1zXhr3djbd5Pqx7djimQzsF837y7oU+Q/v1qFvtfTLSqg
	 h6Ru6OzQyz+MjD22BQI0pfKfPTg23YKbuOG81Gohca+RVz0bUvLOr3/YseCPv75tTZvyb
	 OHQkvUNK1SkdQMrenBRyWGF5E3xqugA8vMv5wNYI71DJB2VyZq2Ip7XhPwn1uOPOIpn0F
	 j60H3enreaESYXFcdUqyp+swzyxZH9XX6ryj9VRNzOz6JmuZ6SKZDZ6mQbnBNE2YtJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
	b=fHswdZe9uoXa+T1ve13/RVu85BrpabtHSVV/I4rzhsc51LzyISZKJZI9ByKl5jJFqehJ
	 6KEV7k2M5T2zlEo9L11c02vauRfN0RlP45AumU0U6IPN4d4jhZcj5nqFIsz45AXrdy8zQ
	 SGMJ1O1M8Gb45cjwSx/z4Ft5/F/HVkVLkp+2VrXAm5egzOUbrvGDHWhR7/EH74nLJ6Esj
	 HJR6FxvaKGgoCfFrX+qNHiBywy37yssbO4CfWNiKNppH+qtH718V3qLY75qEF3MFtHqE1
	 kE7pAcK4PdvjyPH1hmyO+mdzn8ebqIsfEGx9g8LWV3XuqUPPiCjN5Kpi1txvkofFSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YRr8+5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HACsHV2l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4AC606A6AA
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4AC606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YRr8+5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HACsHV2l
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP419kP3654524
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KSqmOBN+XEr
	uwGgQbW1EsfWv8G0achKPSIT96blXrjA=; b=R2YRr8+5kae8rkJH+ZlQc/7a5uJ
	kJWqun0wbbP3iukVDWkKJphVwlb53jh3LaCfFROnpDDQwu+bPk0HN/qyEbv3fRUQ
	DYbKeKqOorLHKbgXKBEto1jwfgkZu2tbMffzQsxNvlCVLfqgx0EYwN6IhfSywaGX
	3DE+u/LPu3e9+DsijPhKuGI935vELyvVvcfVl4UZ8XrzgH4D6FZw2mrdbu6+7EiC
	yXYmt6XEolKvzqrYVsAmKA1tG3xOTUW0Oh7u5XTaX8v6Dzg/KZTbU63GAVbG/ZR9
	O2aJk+txBR6rNF8RFf9bFcxc/fuA0ethP+Mdjz20r+JBmjGcsv0J3W/cEtA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b96gj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 04:37:25 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so2152283a12.3
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 20:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173445; x=1798778245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
        b=HACsHV2lLnbsbxqpAnlPlCfo7CgoDG02ADa194ytgX8oyz/tb/l9X8jPNVV2Ct0Ht1
         YjPfHBdIppmaldIR/O3Pa5TlxPoxFot1s2SWctoOZKjuuxklu92xB8rRXx81ZgBIkW1Z
         f190/vc5yi9623r28+HzfLDDg9raGBLZt/6sQ0pMKZmkLHLIRnVVqe1HotItxqixI870
         QmcD8QMAYzPcVhDPS1udDYYd1gOe5I5jAfOgQa8/aiqi2K9UMnGJ3Is6LTATh7UeBerJ
         fWRCLXa9YcqZRGOFs4P7vYrvwb+pD12oHy4WM4nwAuwmjg80YmR2BZTcrUZi37Wx1uId
         Ancg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173445; x=1798778245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
        b=BRtzpy2FUqlwWy4KNvAKMXnhPj/1UkAvE6xqSrvF/wikCzo/67ug4qVta4PFVxfJgl
         P1HIBN5Qof4s4hLltVj2kSmTV6EyA9DYXc1GtISbFTsa6DzoKj6QOFwCG/QgZ4UZnUXv
         8bY3b51LdSUGLNSwdVPE7gOjMFikV18iRICajtO9cvIswRQh3ATHqYk8CUCS0BRlJRcX
         4lhiLNcAx+Yca4Ob00NUhex5tz9om/tRxBEF5FVciLw0sA52NJmdZxpCic+WY+n8bTBB
         kHB97O/AMwljob3bfw5bUEKzdArD8czX31AKg0Z/J9XHUjd3yMbFrIVn+CLMobK9iEFJ
         /xIA==
X-Forwarded-Encrypted: i=1; AL+hErGIaHpq7OisYbXPzVBOx2Gq40GU02siMnLNo709zP4Si78WBl35C/LROl4+o/O/ZgfOsk+dJJJr1yK7D8wcTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEnqdyiD/47XOI5U4AkS9xaTSNQOuozENtnKisD+8xT2wTk9QJ
	CzTKRfog+er3vvUMWObOZ9ptO69Jl7xTTVEhR8hmq0aS+6/t42PG1gK8e0iVFZOJwsCrU/042k/
	Al5HV0hPtrGacOZxP/JQqhMXV1OZPUQUHOdaG4Ax7YG7C74ZvityFktcUxZOaeqs7jZMO7g==
X-Gm-Gg: AZFdTZcaX3CTJinF/VLRz0aAcQ8I+wcW2h/zhhR+mgBdYVQTjomhb8JgUeuvV8kPG98
	0iZavdmRqui1r8azr6J9BrgGU5T1i9y6Y90m90QF9pcaWRvxnF9i0/hy/+qcmivKeFrBPhobQ7t
	kHylG9VdlR1pFmgvN6fGJrX8XVDwYZvpii7jeAIgggz2z7R+E0hs2CWatuUB9mQULJq6eU8vWEF
	9jYrT12yK2TZu35+hKRKy81tO4tlP3+R45lCoxN2/YwVPUpyqQKjEmEqeYfUy4i/iOfgVr/bl0x
	fWUYM04//tKDR6mgwJtSfFqSb54cKsePZRjTfUp6LylHgB8TJS91wVMdqCVKsgUO2XYZi4oS82+
	vPX9Httkj/ZW4oYsNtQkz++mYlaLqez80gcxc78ju2RjOirA8a7TRHfTxG4LqZYiejQ74QEc5x5
	3p2lF0c2Qvpuy/MQK39iqD49H68vuDiQ0HPzsXIdZPGA==
X-Received: by 2002:a05:6a21:ed01:b0:42d:2212:c965 with SMTP id adf61e73a8af0-430de6f49e3mr10906383637.62.1798173445273;
        Thu, 24 Dec 2026 20:37:25 -0800 (PST)
X-Received: by 2002:a05:6a21:ed01:b0:42d:2212:c965 with SMTP id adf61e73a8af0-430de6f49e3mr10906362637.62.1798173444792;
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 6/7] wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
Date: Fri, 25 Dec 2026 12:37:03 +0800
Message-Id: <20261225043704.3915154-7-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX9lImS2w/ScAn
 MvhhA8BzY/cifHqon8qtbNNkEF6NL5drNhMJNKGdAeJAF2K2oD5GXlD9aYd2wiwnv3xqKz0jjxe
 R9DlfHdZuezKzcxT3qAKFPdWDxPlsuM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX7KvWtpFkX5yv
 D39VnRk5GifMcsURVQPpO5BHpicNmxsOqk+21jNgS58RvZBNtlhX0rMBhFIZxLlmrMTEARHU2ai
 fpKD5Rv2bmKE2pwVRow1JqeVS9iv8/+lRh0FzH4N2H843m1GJbfb8PUu2uatS17dpGHKopzR1kC
 jvIN93unLyOTOEP66rlR4LgvY4j1SSllTzX+VD0Eij0nSAlyNyxMSHVjIS+1WWg3Ars5iIy6nGV
 yOY0KNZu58he+CRtCbVZRi3F8tumbZlhXe+Ls3Zrbv2N0tDRwyNYi5zwT7AmkOnkQHFCoIS8wMF
 upIoXKArknIK1hCAhtUx/Z6g/DTq28lMj/kvk5peAmWTiVBsSGYRlLgOveM7hT7OYBKdPp4ijYG
 9ieUfIrVhp+yJ05WzO1cV0+HFH5VI0IejCNOlfztBkZRhwk/2CNKBzcxDWiJJSQ4dBrl8+5nb2A
 yi59lOsOH+h36iN7k3w==
X-Proofpoint-ORIG-GUID: 9FA6SxxJoIKOYN70rYVwFvi7cUy3R7-J
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2df305 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=LZTIgfvDWzmdvsE2OGQA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: 9FA6SxxJoIKOYN70rYVwFvi7cUy3R7-J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

ath12k_mac_mlo_sta_set_link_active() fills the vdev_bitmap and
inactive_vdev_bitmap arrays of struct wmi_mlo_link_set_active_arg, and
both arrays are sized by WMI_MLO_VDEV_BITMAP_SZ. The bounds checks on
entry_idx, however, compared against WMI_MLO_LINK_NUM_SZ, which is the
size of link_num[].

Both constants are 2 today, so nothing changes at runtime. The check
still has to match the array it guards: if the constants ever diverge,
the wrong bound either rejects valid vdev IDs or allows writes past the
end of the bitmap arrays.

Use WMI_MLO_VDEV_BITMAP_SZ in both the active and the inactive vdev
checks.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index dd95007bbbd1..9dc80e824f9f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7751,7 +7751,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
 		entry_offset = vdev_id % 32;
-		if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+		if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 			ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 				    entry_idx, num_mlo_vdev, vdev_id);
 			return -EINVAL;
@@ -7771,7 +7771,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 			vdev_id = mlo_inactive_vdev_lst[vdev_idx];
 			entry_idx = vdev_id / 32;
 			entry_offset = vdev_id % 32;
-			if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+			if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 				ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 					    entry_idx, num_mlo_inactive_vdev, vdev_id);
 				return -EINVAL;
-- 
2.34.1

