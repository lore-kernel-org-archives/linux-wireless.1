Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198356;
	b=VXKP+xbiEViewoHMGCnc0xkO1nc5/JiAyupyG8vv5K9YiWLH6LjEsHRYDeAYrLPmgI65
	 ebDdI+5xzaoocLYruhVYEyuB8syw8cw+V/wyaGSg831HvPG3KqsKmVCPc7ieQiWlNa7je
	 Ux4nWDfvW1eSYlZs1XAzZvMUy+yBHsUJMKJ+BLf7cxP1kyzXac4KDw138YI4eEndyj49j
	 vQLpd2BTiAnSLdjMWPqmqkOluhSCqbWR5CneLCj9BLi0PphYpr9FCGQRDUU+APyM3naiT
	 +RXxQeKvpSekwt0NfC6BR9vACM+ecP3s9tX4hGE7Y7xgU6eZIQDssd2aJIEk34mG13g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
	b=HAuO9CUD0f2QRx+Dr990ixjhYLTo6ox5hGqLYVoK7iQhowVOseMMunaZa/WicpkMCzjA
	 C91uIcQcbhY8KG5S5Gz3eEvALhxl9JjKq1lHGnmKeQ6QE7uTdIQB9lwsf/IwitDaMy+WA
	 qTS+GWEEF02mLr4CzsYVc/1F78tKeUR+gtylO6h/r7GkEY8hU12cihPvnMkI94qkUi0h0
	 PT7v4sFtQVUKNvFZ1YEcA3W7cfUK88zmUCLVe7iOaSIPAOnaOiux3Fan/IsGuxMhWOwVf
	 6Y6DbF6mCSoKSguLQRCEFFygCp844phpTzilUDkxKb3vepoqZt6YOkSOeeXawlsLXgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRpwVTHM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q2iud/iL";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5C8606A327
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRpwVTHM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q2iud/iL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p82H3576326
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 07:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6C0ZWxNGl+H
	Q0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=; b=CRpwVTHM5LZQl8v2uOhL37IiUNG
	jTbmLUOSfr63jagZH9u7QP2UykLYPj5PsMCEwmpvOaWfNOZpQV1SXtfmr+t9W3tl
	p2VAaCJ2DuY/goxaK13z7qcKgBMl7VjapUQrXmleTk9QeYI1wVySI5AC9p86gj8J
	NPbZgRMbs0MEgGSuKUyeLQwYNsXHG5x59PJMGETHvn1mE4infbRCSMvLCvz5Ah3+
	7hPwN6QXRvHX3LHoztIWiTZdLSl3gacGzVeD1C4rKkJid7BsjChf8OPqHyMocLEK
	2XAdsrAnue7c5iNHdRqDMnVY7s+xYNVJ3rZrtbFHYEKLWwNK/eZq4m8xy4A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2tf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 07:59:14 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso7494594a12.2
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198354; x=1796803154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
        b=Q2iud/iLX/QWEpkt4OzonNJUKEqz4Va1D8vnRNSMzWTT3e9yOK3cnVyMGhFEctljCH
         toG4jdzzvRqNLuEsaLCweC03ewW0HivAgWqkAOa8dHg3yvOnlIk1qeoADCl1wnK0MmCQ
         tKUK4Mh9SG2VzvpuIcX2mv3hvGJNEy6UWP0hcLo9udWTu9uqy2K9McxmcIioR7rLp4LW
         3OTeTD2UhpOPlUwnb+K702h7+FeN6K0kR1icxVuQ3WJaZv+tagJeI1lAYgatjwUa902e
         X50KteYa+hX6pleS8Q1TZa5ROLrm+Q0cC/vOnFGxgfVAIj2WOEt/c7sqwi8IFBIyr4/m
         5niw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198354; x=1796803154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
        b=hecI7Mi4+6oX3sm/q0GG/j555G2TO4/K8KPQo15RFgfH+m0HUatdHeZal++kPjkuZC
         JlhO/DKKPAsceM8k2ZITrZP8bTns/2aP5y+A3reS9RAYGJpZ1tb4ruHk5xUfx9GMcC9r
         wPtILYZuEw8ra7PWp6/k23EUekU5k8vyxrwfKrl2B753nug7p+D2PcOovCYeewt29VNk
         S+DGRYG8yreX2OZfXiSg8bMCJ4dsjUhyeD2ZO8DWajCLK9nlZoCeEpfzYaqN7cow9kEm
         iUDBur+8t/I8M2YpRZXyC55tN/Rju7SUnv5x511JPm/mKzNpKjT7LW4RyAc1UWV9XMVF
         FurA==
X-Forwarded-Encrypted: i=1; AL+hErHeDzTReGHmLJaY3xWAJbSCvhnYaRjSzy0AHRYGPyVg3e0Ufj3lQw/sh5Z+miV8FjSF54b1uaChxEFhaZu7yQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8vQ9F2/N/jsvx6OC1HYB7zyt6gwEQSEslWZKoEEzsgTUK2cWt4
	TATd7hqvsj17VVpeGmCiRJgeWJ8ISZ2pZc/ph0NOGDPPPtwQsydndCaFYGmYSxvSewt6s5UqvhL
	GIoUMCS6vgUpeBlom2BwT8rkm8GlTQSSn5j540oIXcKbm78XDojmwcehTsFX2OlGraRthZA==
X-Gm-Gg: AZFdTZdahez4VCejx+4A+xEHVLzfMfXEAVb2zXIJYIpdmd0MlqL0nL7b4Z5z7rlt5mi
	bDF7eiy02WhGisFOCTS1xjHFc4BPuWDG6WAbL52/qb9DTX/rSTJisjseuj4kpJupB8N/uGnFWhr
	GBBGDK4BTEuUxrMiu/7nSuF/Ux6DZxnb7N7FzGYL6PMDyBRh2e/fBESFMQ6kyoLy0T4eKnbdK+U
	JqvS9vEuoZedgW0r/6FmJpfJD/yJxbNgbmhJ9r9P5EBKroiCyyq4lDsaAh2TE60tDV4E4yY10MW
	klFFFhiW8OsGdKaW0kwhmMUMU290Xdk+reESAYcAMDjTujwxwchmQDyJAnY+5ofcwGy4Un9ZFeR
	cf+L0DqhIRwUMW/4mbDUJl6QJXNVjIg9psHdGCwJMgMtvUMr1hgiLkHU6o1w3lzqUmGFVNvY/pa
	T2NPiA7AhKE3k/nxPY+q7MV/LFGM9xmrQ=
X-Received: by 2002:a17:90b:4d86:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b41c93b0dfmr42770296a91.41.1796198354167;
        Tue, 01 Dec 2026 23:59:14 -0800 (PST)
X-Received: by 2002:a17:90b:4d86:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b41c93b0dfmr42770290a91.41.1796198353683;
        Tue, 01 Dec 2026 23:59:13 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:13 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 6/7] wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
Date: Wed,  2 Dec 2026 15:58:53 +0800
Message-Id: <20261202075854.709417-7-miaoqing.pan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fcfd2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=LZTIgfvDWzmdvsE2OGQA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: vqeMrasSfh6HRQa4_BJkLL1SJP5Dx8ez
X-Proofpoint-ORIG-GUID: vqeMrasSfh6HRQa4_BJkLL1SJP5Dx8ez
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXzN+tWHY51e67
 PrCe8xWE0NQX5Q64L3d59EMiMQqXfkk44HtROzxkcxLjaJ3n9xgxJ0W1sjzZOlv98baZPNjwUUe
 MVqY9grpdHE2bBUXB9/RPNwTHbzr8DU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXzlYvduvblvUJ
 E8iy3FzNGnaJ9QwX7BAyHo1IrySna5OB3k4gG9U7gVw+KUPTZPRgCJumKOKJ09ce3Gvcw2gEDmq
 2cB6a8pI8qmrQvK73dESOsGdhZqfdbzWDhqsyidUxTeTJxm0X3ql2gKrszoZtLMj+0En4He6TmB
 m4qdNW5p4dSmM+gqAQVK2uN6oMvaPhSeyauhzQrtGIIniNqO00BaSEdoXBSQ15pDRCfamDjvmT1
 CMWFsnwRzXXYq4/V9WjMNYpX4nHu0vy3v0rLKYN5boUOWLypiq7YSWRO131Cu4izWfT5tsWHijS
 jduVQJTw29UklBOweCl9h7a3m1vP8BzGFaayRhnvVeqJVRA8txruJbwWgYDc1+brBXrNROMA9ON
 b+7HeSbjrjP78M9Nb1gTxq85YDPg55LXEYSz1CocofKkMLRCib3TfSEbCTE/HCIbMXLeH5Kkrn6
 oJVpJkbamXT2fxP3WqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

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
index e3189aa96c95..33495564cd4e 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7623,7 +7623,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
 		entry_offset = vdev_id % 32;
-		if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+		if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 			ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 				    entry_idx, num_mlo_vdev, vdev_id);
 			return -EINVAL;
@@ -7643,7 +7643,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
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

