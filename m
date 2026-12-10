Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868506;
	b=aH7q3E5nKQiFopZPa8LaIfFhFDln0WsFqP4a+qOlzxAu0MCpRNVuxBpMMKAWhPStE2Fm
	 gzH9mR5NVtAl1T5TSeaGzzES7yWqhaCeiIuAS3z9YVZgMaH4OC82kbOwzrTFnpHpgVuXn
	 ILlyIX57ZODqRCqUEH7Y/CfXDoQCPNDIw0HQG4WH4Zi+fxvKU2veXwvDjpFgyGC3i4Buj
	 n1l1tfLtrOVQ4Ys+W2y1GC0dSVb7Fxwj/zSZjtsmu82/38vvACN1gwcw8ok8mJStQnhEi
	 GQa8yqocrJ/NozsKz/OytFHigSj81zBt0H57nONp8r3wSEhpXrfdiIL6IHGtOD8UntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+DVfBvPOBa2k+bI6RTV4T1uLop7tdP27b4QiVlmYbfI=;
	b=zALj2XQC4OkkcX+yM1w7hMdme5feyGtWBjAip8sVisu8rhKjTcQRWFrEEI2tjdtxIroI
	 hQnfJWoEsYEyy3pKbVYti1BfzXfiYjQYl+5EC68ojEBx0Xt3fUzmDlbq93wvcfeN5cf4B
	 nwdAemOKkWF+Qt5MMD62v25xZVLJHt2xUzSm/x3Q4TDtdaCi04TsWIo0GD+aA/a50MDiv
	 vkCe66CQ4FU/R4W3CbSPby2QqNuLd/9oUF5EUlXFt5l9yw7lOXIbyk5cOZqlEzeGbDdyc
	 VWswjEE5n0MT/QlBTCt6+txgkZv626ZSlTsuTpqai/BeugO2fa1I07jvXW3uj9/iD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okrGAyJJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L3LGf/eA";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBD6606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okrGAyJJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L3LGf/eA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LvEDD237506
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+DVfBvPOBa2k+bI6RTV4T1
	uLop7tdP27b4QiVlmYbfI=; b=okrGAyJJpAFSA8TM2hDmolF7QSXlanPSkMY8H1
	xjF1mZnwSjQq9+/fssafWWEEdnF0C/hdpERSzpCa0PJja/+XqweILafgsgdU2Dfs
	OnnzkHKED7FnEDdFsD5kSxzABfsc5s2CePwqRnxXEJoNJhq7qtqNyLY4GPJoZNTm
	K/XbrO2EKz6+MmiwoC1zexnLJtkd1SyQaGrEAlFXwpAb1oYqpxiDanBlFKIAx5tj
	tygrTdghHCK4zVsoVWGjp0zrGx22nSrh3+oxOkbEUIUieuJ7lQj92VdRItgrRtPF
	sWo7J6/u5tIG9Zm4crmcUdsa1Vt8K947bgGLWlD4VtadFc8g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqjj36-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 02:08:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1111063b3a.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 18:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868505; x=1797473305; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+DVfBvPOBa2k+bI6RTV4T1uLop7tdP27b4QiVlmYbfI=;
        b=L3LGf/eAshfEyTL3Sa7iq76hT/HB1Lbq7mM+EC+zVqC0IiiNVxMVDbHHWr1j709v8Z
         YI7FeUeBzvEo29Fhl4yaCoqELnMtC+U8mQoSJtPjZ9Mtfw/Ko+3I0ZE06fpdC0aWh1mD
         aYOincfAdvdjo/3jIpFTK1EG9zZodG8/E1Ft8wQdvUBr/y8TnURookfJ8SqOVKtp6Auj
         tD+O9xzwttSDvs32ZrhOVa4XxI8MVOWtj7qQzKnZf5H3nBBg0IgN08qVVPUqJY/hY5zh
         FNcZQIXC1WKf6W7MWIkAXvkGodhdyMubCXEhNE10munX973Df3inkaalHnbhcRkhyIPx
         hj1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868505; x=1797473305;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+DVfBvPOBa2k+bI6RTV4T1uLop7tdP27b4QiVlmYbfI=;
        b=bY3K0B3zNsk0ZIR86sifBPObwYMjkaqIE2pXf5QX606Rjq0QNhUe0FvwqTYY0YIgx+
         JXkmNZzrty3A92K1vUYWdxFZhfgwJkDniZG0GtZqc2QgymlJ/iqyukuv6zJ1/35dTC0l
         CFrRwDrNQdK9i5muew9oybkr86HtjvhYzI6HoF8cF4f4rvjs/gyN2f75vAzEZRhjoVxN
         G4PXl6DjYOgJFK8rVq4YwljLloTaxwR2L0EYccamhsJhh3Lf2BDLw6Hrf5C+1iLNJ0tt
         QSMrYeKyHuZywmFOaXiskiZWrhDufE3Ko1nt8TiNMiUwlo0TrTtwQpEonT3Lvl4PcfXZ
         WnGg==
X-Gm-Message-State: AB4q+uHZzxV9cjZzAcanu1v06j9vVdUcgd1tg9DzgTAHBiNWmrMZ3CX9
	QdDFx514mWf1gvEHyPnB6bFuvSZxdHpJSlZNMUu5PU+A/V6dDFbPULalfhInBu73eObK9lPPPba
	mm9qh/V3Jdz/tzuT8jrhu4vqAKSA5al8jP+KG8shvR9iEzwmGuzcghq+pUek1w+CFagPQa6t1/D
	n82Egn
X-Gm-Gg: AZFdTZdDO3cPtWD4LAvZ3oQXKeVVkbw8xq+6D6kebBenEKNKNIMjLOaUEas1KVVLAC3
	oY8Ar3Ge5UBBeW3NOxpEOANcXckhm8siW4e5xkS17tpRbRsEO3yXnqqU4MmmOO9Nm3REzdcShSy
	yn0RqzJAyiduARc6f0tv3LFCrVXFaiak2Q8mIcy3wsQoHoEJSWZAZ7jl+NnU4bQ3si/f1IEoNH9
	hQjgl+N4keo2+lDHZpzVgGFSR7tKkgnhD4RcQs1Xig/IFmVK4oOl2537gR9KvCyW1DP7DpalgmI
	6/O/8VoWiLskpTORV2bPnyf+ABavvt47sRTMhD3JofnlcypySlIdO2qIlLhT6bl2KzZD5zGYxxo
	ouoMkjcsrgr7a8udI3C4iGPblO4e7YqZS78BhkTo13GCiygtYQ2NuLP44L8v1DgKa8glCg3uS3q
	c4bAnhTTHSwKWCV3P4QpLrh3ZGNskJ
X-Received: by 2002:a05:6a00:1397:b0:8b6:12fd:7286 with SMTP id d2e1a72fcca58-8e5004a08f0mr4928965b3a.58.1796868504537;
        Wed, 09 Dec 2026 18:08:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1397:b0:8b6:12fd:7286 with SMTP id d2e1a72fcca58-8e5004a08f0mr4928942b3a.58.1796868504044;
        Wed, 09 Dec 2026 18:08:24 -0800 (PST)
Received: from [127.0.1.1] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf10sm2752901b3a.4.2026.12.09.18.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:08:23 -0800 (PST)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Subject: [PATCH ath-next v2 0/3] wifi: ath11k: simplify regdomain handling
Date: Thu, 10 Dec 2026 10:08:15 +0800
Message-Id: <20261210-ath11k-sync-regd-v2-0-6b9a4f6cabeb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAI8JGmsC/3WOwW6DMBBEfyXyuUa7a8Akp/5H1INjr4PVBlKbI
 KKIf6/DCalwWWk0O2/mJRLHwEmcDi8ReQwp9F0W9HEQtjXdlWVwWQsCqhGhlmZoEb9lenZWRr4
 6Cd7VvqoModIix+6RfZgW5Fnkb9nxNIiv7LQhDX18Ll0jLv4+dkQJErC8eHcESx4++5SK34f5s
 f3tVuTzLlvyBMedvC0rxZr1xZnyf/69aaTVDtzaQZnjGtNQ5VhT7XY4asUhtcFRmUMIjdakCZT
 f4Mzz/Ae7AfeukQEAAA==
X-Change-ID: 20261106-ath11k-sync-regd-0fd6f55a2137
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a0999 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Ej40-m-7ightmxzfwnUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: G-81PY6UYYpUYQXOybprgWkTmYT-W1AD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfXzvEpsH15Gss+
 S21Nv0wGU/ItJ5F29HGOojF8FIboFeKwvgYjY6nrJ4RdndJidwaEn7EtRCFFxuAlC+rove+ZZab
 4G9zNo+WCiv9WhQUMeK5F8VITGavdgc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX2P5ZF2lZHtPC
 f83pF3rq7EsrGVtq0v6UMkzqb9zbsBQ8mzPkciGz2fI0z9UhopoSX8F4cyxzHR7RiFMeVGPWr2L
 +tSlZQaaN18D1nb/q0LlgjdYyDn3mxQUNqkN2p5gFoAG9KrLA0SrCAuOS4q6H0wo91ibz6B32xv
 Ospdc1ylFWpiWGy+1u/tsL9m42KgXFrr9Bd+IoRJ/TPpV65hsHe24tglq9eCzGROqdJVHg4iOz7
 WMih8HJBD6K7+9rMtnLDcBhDkJataTZZK+YLe5aSp7lcoVI+x0XKHKblnXi6kMUPDm7Gm/tOznE
 Ng0G6oKv/a5Cw2ZntPCbHadI5aSTF0xZZvxE/9r4VBiAQEwVinDkBRHgp2C7VYOXveqpYIn60G/
 ldONY562CO2MH7Dnb6UKM63dCl07/3PGJbeOpaOiMqP4YUVxD7/hmIrPdsxP2nlbaEhGOps2VTO
 nkAad3xUM1+UaLGgjGA==
X-Proofpoint-ORIG-GUID: G-81PY6UYYpUYQXOybprgWkTmYT-W1AD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100008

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
Changes in v2:
- remove the rtnetlink.h inclusion from ath11k/reg.c instead of ath12k/reg.c
- Link to v1: https://lore.kernel.org/r/20261209-ath11k-sync-regd-v1-0-c453e7e7bda4@oss.qualcomm.com

---
Baochen Qiang (3):
      wifi: ath11k: factor out choosing and copying the regd to apply
      wifi: ath11k: factor out filling one channel of the scan channel list
      wifi: ath11k: apply regd synchronously and send channel list directly

 drivers/net/wireless/ath/ath11k/core.c |   2 -
 drivers/net/wireless/ath/ath11k/core.h |   5 +-
 drivers/net/wireless/ath/ath11k/mac.c  |  19 +--
 drivers/net/wireless/ath/ath11k/reg.c  | 272 ++++++++++++++-------------------
 drivers/net/wireless/ath/ath11k/reg.h  |   5 +-
 drivers/net/wireless/ath/ath11k/wmi.h  |   1 -
 6 files changed, 120 insertions(+), 184 deletions(-)
---
base-commit: d469021d192736fa1898371a10a24897e30ba361
change-id: 20261106-ath11k-sync-regd-0fd6f55a2137

Best regards,
-- 
Baochen Qiang <baochen.qiang@oss.qualcomm.com>

