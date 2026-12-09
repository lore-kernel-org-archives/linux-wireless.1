Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781485;
	b=bdkR3wHknd55/N+AMNJfwvLOS9RHT6gv87exDj4XWtRBLF79ieOEYvP8BXLm231gtXG8
	 8/L+rlE9GIAPOdIC8sOL+O3GQaAyF3ckVk9PdZChPpRsDbkVDkoVBPuKZQMp7NOiNWxB+
	 /whRhpGOEVPtY1F3WT5vBECC3xuXsLIn8QE9ePE9w5lZsk4SiDcEDOJKbiZTltlVzguma
	 gjPbtawxrX5K40+UH8Z7tWIaxoHFIiXCuHj99ttzpAzzKm1pX+AVDp2k0ZDpALpoMqynl
	 NwMb3BSimgVOl1QCIZ448uXEj3/GuaVKazemzDAuLwocw8M0MXmHUKVo8tIxUe/K84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dYGNBh1kaQhbs0j6JUBYBOu7Qym009yPhiNNEKeu4O0=;
	b=af0TxUrr4vjxwr33s9TiihyWstvk4TghUGDSafjEVv9/QyksMXKsa9u9VRxhDdWmdL3S
	 TJFpVRtdqAPOiT85Jl9J7lCtSDYP4l6wOuYdlrUk07dyfQByrYcY2gKsM648Yw0nHiFgr
	 S7e1M9JjcP5Ny72wZTTiyEHkuv7Q5d3Ef6G6i4uVQqwO+E02AsuQN4BGW1nv/NiLo4Du+
	 Wx4a+43hj4PDo4P4/XZJv7kaXPLmYpDs108cd5HqaDEhh4Vu9rI0NQorHOTmyghwlHqa6
	 liGUoIuKTkkNhIkp1I5/JIlcKq9kVdwPJcCktAO1Zk+8MggceGqXDQOEW+EKgO9FT6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AW195ESP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H+vMycTA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD784606A32F
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 01:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD784606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AW195ESP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H+vMycTA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KjwC13868109
	for <linux-wireless@vger.kernel.org>; Wed, 9 Dec 2026 01:58:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dYGNBh1kaQhbs0j6JUBYBO
	u7Qym009yPhiNNEKeu4O0=; b=AW195ESP7wnfVWUUUDQLIv9aKcRZakBJlMV+0s
	APGQ/pm6f+jG9NgHqVd075s9OYcEr3+RSkJ94bu7Eb3hg/81FJ7JuEKsomszzZZp
	aoEmJNr6D4ikYCdnVJ4ZsvFJRqUk9ALBi53DmGUSppm8OLFMzfBJSH3o5ITb8Jnf
	CL9ca9K7sS3Pvtb4zMsELEseBbsSLxxaSM6ngu5Z7GmcT4MEHLv0JCk/A0mHzx+z
	r0f64I5ldOXrOq4ZLm8ITYkZCFCIjS+xV7rP9JtcaoAZEv1nvJi13+eRd0G650Pg
	Ii62KcYfTPw6L6TRUdv11NX1WBHd/iVzaL4gelEPwhvjT3CQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh19ca1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 01:58:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso5931875ad.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 17:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781482; x=1797386282; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dYGNBh1kaQhbs0j6JUBYBOu7Qym009yPhiNNEKeu4O0=;
        b=H+vMycTALaeN1ntbcuHwTOreHgdjTDB1b76RNwtfTBAQpwg8jKNJEnQ6njQpr5iBLp
         01wVC1ROTKzdT74HcY3FZMhaJqxcm57yLFLoVmDEnzMec8ChrJvOdIDGa0LGBHtbwW4d
         GQq5Cph6g/RcWN0CF+8Vog+xeT1VD4dfFlqyl06pXag6fXF4G7I9g0kDMR/XS3vludoP
         zBzyNB1d1DhYj/UmGQpfc9W15rFtAWYrYrXie7d2dae/YkAWNDPZGXObbEoFQRuGudNh
         P/xFFdu/J0J1wTl+xeP13gFWp3YeinOuqbmA5BWdeAOPR6s76zTNaWZ9d9nIflu0uOUm
         rSLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781482; x=1797386282;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dYGNBh1kaQhbs0j6JUBYBOu7Qym009yPhiNNEKeu4O0=;
        b=qPwe4ocNSHnGVEwkBvOAvQk7m9rx8BShhdcRoprJztCBciEud8WsP/NhqoeBO/efFX
         Kxwbm08FWEHr/Wf/8YQF7PAZU9AtnqQ+7eae9YCDkfHFHkcxKco4y1PBLzLH97CUppaV
         2OK3q4n2PvXSel8rKnnVYLcxECokMmhzup/gk+TmMldZxq9w9Qald8/+nGhV+4ZAH/E2
         Ld1K5l6AW+FIDgQRt75NkLXOXR4i5nNlhuVfpxcHwDn3+OeKwZWwxuXessQ1jkEPyz/g
         u/ctPwKqXxJialXS64VKz0cE2HlJoy1axV1iPetS4LGCO7on8JafnRYuKuJlwOpbQG1v
         Am3g==
X-Gm-Message-State: AB4q+uEIsV3xMRwG7VMC+/ALHG7S+9mXQAacKq8VF+ycdyhKAIHzcHZT
	PiDq/jhp1rX/GhXhE0p/HjkhjPtJ0oWPIKw4ZT+qgdOhNMwuSom/AhhxvKQX4ixupQidzbU1xxT
	gCA9o/6pRqL0e+jcCGHiuTw+eV+ve7aM1lbNTpfF5CYDjMXkh+JFVw/PHr0cAHMfVXAr1aw==
X-Gm-Gg: AZFdTZcAM72hB8L+52toQH+Mr4miloM4kNchrRunZWOxgK0eXZfkfUXjlxr6IKj6LqS
	DTVwvcIxmMrkThee7M1P6CYgABDrxlFLqrjvz1bkdfJxI8EmG7TAd0ZxjARxEhRYqACzfItS7d/
	9iVYhCmF2mF6hQQW+YVFwh3dWgwd9HUC6PavspdoH9113LnQBM3iHuiiJxHLRf9Qz+9VNOL+Vd3
	l7cOLn7P2W0bfeSWUdiq3jaf5nLU5qscibZMkqNMW5V8RCm8+IZsa48cRe6KTZ2agE8ahgJz3Hv
	yIzDCs6egCq/SADVTDV3ckE/0iMj39LPyq4ZrC4Cve9IMh3qx6XU324OWmIEZ265RX0y6bwh6NU
	jl5HTnFvH64zP2KLqDzun/vCu9EQgTkqbPNP9A9fcG3dal+2ynBsLhsFyce5A9lB5EC1fgwWI1q
	Ti779QvlU4/DRbLDJza3Mf2ATC199L
X-Received: by 2002:a17:902:f543:b0:2f0:313b:3fa0 with SMTP id d9443c01a7336-2f42c56e6e4mr13791095ad.45.1796781482406;
        Tue, 08 Dec 2026 17:58:02 -0800 (PST)
X-Received: by 2002:a17:902:f543:b0:2f0:313b:3fa0 with SMTP id d9443c01a7336-2f42c56e6e4mr13790825ad.45.1796781481798;
        Tue, 08 Dec 2026 17:58:01 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm5044035ad.30.2026.12.08.17.58.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:58:01 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Subject: [PATCH ath-next 0/3] wifi: ath11k: simplify regdomain handling
Date: Wed, 09 Dec 2026 09:57:03 +0800
Message-Id: <20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHC1GGsC/3XNwQ6CMAwG4FchOzvSdsLQk+9hPEy2waKAbkggh
 Hd34cQBLk3+/O3XmQXjnQnsmszMm8EF17Ux4ClhZa3aynCnY2YElCNCzlVfI754mNqSe1NpDlb
 nNssUoZAsnn28sW5cyTuL27w1Y88esald6Ds/rb8GXPtjdkAOHPD8tPoCJVm4dSGk3596l13Tp
 HGs5kAbB/ccio4uVEGZNpJyfeCIjUNixxHRIYRCSpIEwu44y7L8ATeREKBRAQAA
X-Change-ID: 20261106-ath11k-sync-regd-0fd6f55a2137
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: U8gpQ-vwrZeJert8WzIKK_WSfOhouO2W
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18b5ab cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Ej40-m-7ightmxzfwnUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXwQl5ATqTuPvU
 KTV8Yo0mFn20og8jvuCu81dI0k69cT83XNw8d0TFAYo1waeZMkRXhLkb4HHqWf1rs9RR8q9zUvz
 vlb4E77mBzo15QzemnJFwCVEqkCoSsRAikSVe47mr+ldyUJQTn5Qt6MPV6wRH+H1+AqcFjHwDSW
 7KPgn/0MLoSki1aha2Q7uEKepfWCz5moO694PzS9c0LE4CjMMN8cSDj19gF1zkWzo1zh+q9yGYG
 N8mfyWjsF6Ltfc3MswP8Cz/22XZJotYXfoZKMfvWavQXYzInR5L8FdftQIdlOOpQSzvHi9uMPJT
 rgR/7+Fl8mI2PkBnRZyahpscJxBLqBRSJa9WkfMCOOlkXZQkZUlFYUdka5iXIqT6RvW9shg5l1Z
 yHW539q/2tSl/L1cv1hPlVCDr/dm3/QJ325+Sr3LxAd81Ciub6zFLDc1ZUlJr2Q5VzemTp8v2UP
 1qQIdZfhNWpv9lJhlig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX6kJZp79SZyGZ
 /ITUtQr0t1b8yJN3G802Dr460zf5USsEWjqOtSP+GbmSIVr60cwJ61zJ4C7S+mj5zpZSdo+C5lZ
 AOuOrxDRGT7Lj1XGZZ0onK42efFZV9E=
X-Proofpoint-GUID: U8gpQ-vwrZeJert8WzIKK_WSfOhouO2W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006

When firmware reports new regulatory rules, ath11k hands the regd to
cfg80211 asynchronously, and then needs a reg notifier callback and a
dedicated worker before the matching channel list reaches firmware. This
was needed because regulatory_set_wiphy_regd_sync() used to require
RTNL. Since commit 8ccf97e5f67b ("wifi: cfg80211: regulatory: stop using
RTNL") it only needs the wiphy lock, so ath11k can do the whole update
synchronously.

Patches 1 and 2 are preparation with no functional change: they move
parts of ath11k_regd_update() and ath11k_reg_update_chan_list() into
helpers, and rename ath11k_regd_update() to ath11k_reg_set_regd().

Patch 3 applies the regd with regulatory_set_wiphy_regd_sync() and sends
the channel list from ath11k_reg_set_regd() under the wiphy lock. This
removes ath11k::channel_update_work, the NL80211_REGDOM_SET_BY_DRIVER
branch of ath11k_reg_notifier() and WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER.

---
Baochen Qiang (3):
      wifi: ath11k: factor out choosing and copying the regd to apply
      wifi: ath11k: factor out filling one channel of the scan channel list
      wifi: ath11k: apply regd synchronously and send channel list directly

 drivers/net/wireless/ath/ath11k/core.c |   2 -
 drivers/net/wireless/ath/ath11k/core.h |   5 +-
 drivers/net/wireless/ath/ath11k/mac.c  |  19 +--
 drivers/net/wireless/ath/ath11k/reg.c  | 270 ++++++++++++++-------------------
 drivers/net/wireless/ath/ath11k/reg.h  |   5 +-
 drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
 drivers/net/wireless/ath/ath12k/reg.c  |   1 -
 7 files changed, 120 insertions(+), 183 deletions(-)
---
base-commit: d469021d192736fa1898371a10a24897e30ba361
change-id: 20261106-ath11k-sync-regd-0fd6f55a2137

Best regards,
-- 
Baochen Qiang <baochen.qiang@oss.qualcomm.com>

