Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589654;
	b=qxI845YyZ9Jdp7iagKpnWTHpwjPXUvic98hlPn8xfk/DIm6+RM5eZ3BsVklKIBXMSLba
	 wzab+mnhR6l01wEiq+gZy/qRxIYSgdzUXmRpyXPjPPgGo3yobqgOeemFpkOZ6IkWUJMx4
	 Tsn2Zt3bwCHgmqbqgoy1O8Pxh+KVqZjX7zRv2ioqtLcqKuz9PgqJmMmilBddUeWCFHyJ4
	 ry5zYTnlyO2gQCx5kFW7VymkgvNAjqiRXGpYgGWKByj55dkjyS4Nz4pEGOXq/GjT0UXHS
	 VHblw3Su3wWi+qDhok/HBzJ8fZdVAF/EcnDm41J9dmodUiLFnCQoH0dvjohbzsFajRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=;
	b=tAM2A4KVaqRn/OvMQtj2m8g0S1U9Z+FAdYMra4uMS0r/9lfUMv+o+RoaURBF3DCwhRGU
	 j4NQqYj89t4TFG2B1eYIFnDGYYq11elgnWiY+go2R82Ha6XSPtqL9HpOk2MqIeMt4YnGL
	 5Dq80BzSZ5O8lZu/uOJHa1igYMvAuDOMIjelaiO1guj5+NOHXFhMvNwXmU77CQwIBojzR
	 86nl2Tt9H9HuHe5Dvx5ERL9FlluTTUamBsJOIT72E2enuTgok3rKrK2ki31TPMsKO9Cy5
	 M9O10QLoCCFFUTXT82PnZFoezhBQ/5Qdz99cqzZe7TSXsnPbCi5w2DQ7QeeEoZ/2XTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Q/ArAY5k";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibF6zkn+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62C2606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62C2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q/ArAY5k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibF6zkn+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4qwq3006574
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:27:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=; b=Q/ArAY5kC50pVASV
	6Ebq79416FD8Xf7T5lj+/QlhvbSye4lyPbybPcOxe4VzJEvw1KoV/zZIRrB3iqn4
	vSHKpDcKs6UajwXUrmNFOftC6HorEUefXXLCeVdwvjs2ZJ/qi/a2FXR2VIUbN961
	Av0dVEHziThuTvqIuYiPJn8p+AXrQdvcc0RUY+JjCUXMPyp6/VLjtI6sdELmWtCC
	FL0jRlXjqM5KGP4g5pQkMH2BCjlFOe3O5Ml3xZ6Canat5PYauRp1GMwIPQoVGEvj
	0lhJ6p0KLauArbmloru3UxGWTvNX0LJApWpguzIYzSrnM3xNBIFh/j/Hhg1Rur0o
	c6oqUQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg2v5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 10:27:32 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so632942a91.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 02:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589652; x=1798194452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=;
        b=ibF6zkn+OKt1A03w3Rgoa/W3GWSYAs5EEEXlVaOG0b/aR8P0Gy/Qlu10SXAfdIlrmk
         5wHV9ihr8XxdwiTEBGDKxJCfZvF/tcI9GdibnCjlziZ7BWVQVfgf4W9E4z07Q4eqJ9Q0
         v3i22Kw5I8EI2z8P7KvW2rwFXEHU/6s28LMiFUcPADW+dBSBgh08Mk3siFob0epv5ISD
         0gMgsoLnmdXCRFY9kdXXh/OQysRwnugtOF3Sw2ZOa0qOmcGYxrXo3uyrpvfFqZFj+1Mp
         XpJdBU6cOtgx3sPKMbm9435W92PgjIjLvwsKGjtMK6TG1Gvc+8BjZ6O2UGlo74JpEey9
         my9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589652; x=1798194452;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=;
        b=GzZPAfScgsMtMVKGHPDplL0uBcj+ESyidNgEtD1nK15UntVa+9KTEaf2gmpaX+2u02
         4PqgXPzICggEZHw8k8Ul46YoaExNBkO/JV8KitZGdVHoF/g6fWdPpDr9iE39nYxPOsN6
         QthKPWsXbNFDVHdElyax/PVJcezgZSRBSwiX8dZaqLFYxDrz48yYNRLo1gahwrBJr87f
         SNoWtF2j8yM9K9rqUq6RPEk6bjpEHzmizRZ0O5+KOFXPUtCd5Jj7+xR8humtNjJ5UP2b
         KMOHTtnohxj9HfCNx0J8LvSgr3RQsEAd7fESdFIyRqcTCQ5pmTg0o0AVvaSV71fUojV1
         kGIw==
X-Gm-Message-State: AB4q+uG11HMUO/HAOtKTMbtKyR7sueprNWQ4R6rM304rYtbG6gWAv+dS
	LqPfWTFOsJkU9R32PMKv1YZgj/IcLhyLFZiARZfD26HW0tiCOzEXtHLFT3VnZmjOsUaiFa2hOvh
	821TXypQNpLRa4WTYRpxP3QYP+a26WtriXZXI6PD4pqlgfN1hFUG2Y462wREiOiugUjDGdg==
X-Gm-Gg: AZFdTZcQje/dzY8tW+6IJj59Jh+GNZ1Ie0g0HaY2zqzpA60jkDK8pt5g2xSBOTNn+kI
	iwhMfap9+vk1H0f/LyhBcbKfW9qX09I2vo/h5oa8dkNuTVCDzCzwR+cg3LQioGQXUqLJhhO4OOh
	XbqWIyI918FCtegb8BO4ENdRt7cBKy6eT1s1ENKQkR/3QuMwGiVt/MwVDn2Fnk1ZuPDjKPvrtG2
	+DXYs3QMpRzpXLX4fEW0V28lNiZlCDshjEk1KX3J1si3k6sjdolgo1j8mWYrBXCShECBqGyrp4N
	qq02WjiY6SR9GlFxL0BJETw1LOr4jhcTRErfP7lO5u4GXI4FqEKxCtVo77Kp0Uqhp+kfYTQBLOL
	Exmxb25shq/iP7TLYF2hTsecXjkQbmN2ZQXVdHB5WpO0NHf19/ZGDXdQEi3/9i2xmWRausIAtM4
	0EqX8CrnT93r6WPYd2PYnlCZjHOvL/eoDcQGX6PVcohzE2
X-Received: by 2002:a17:90b:4d0b:b0:3b8:da5d:a0b7 with SMTP id 98e67ed59e1d1-3b95e58cc7bmr3867932a91.20.1797589651429;
        Fri, 18 Dec 2026 02:27:31 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3b8:da5d:a0b7 with SMTP id 98e67ed59e1d1-3b95e58cc7bmr3867913a91.20.1797589650856;
        Fri, 18 Dec 2026 02:27:30 -0800 (PST)
Received: from [10.133.33.154] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm10841035b3a.28.2026.12.18.02.27.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:27:30 -0800 (PST)
Message-ID: <76d6f8ce-520f-4ee0-a79c-f64a2149f29e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:27:27 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for
 multiple hardware generations
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _TDM2zFcigapBgM8Tph1IiVJ3osC2t4t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX/F9j5cVDvW2d
 H/vBa6woqXODAP0NxBDx7uhOaoHYY/XO3dwkYYd4dEBCTgYh4bb0/I1P3u1l4P5vC8V7KR7kBdw
 n+74ZFURO3UhU0TMNtIlDaBJsXWRnW4T1UogbTcSreBORtPwzbdVaIdTag3XaW7ASPrFFqtAJTs
 8jhFKCg2p32WUJC9FijWypt1KQFxJGfMXOaRiMrNw4abOYSfb3c+6yg8xjcv/s9TpMVQYPDqTu4
 Y+fuLB/OVpfPNSLtLE9hK4yXEjw6gEOS19dydheGloIGd+D6yArbdXgK+3Lq4wAWFa8Gku+HoUN
 EJ/qFa4+bSq2N++fOnmRussWqQl0M5/MMO8mRKBJGrE06bV6gEXfz1f+CijVohVVNs7LE/IGfSq
 SlkRG/s1IwePfKnyOgHgqd/qbwLTw4qy8g2v4JFuvbqzMCFxdZCInW2G+f1CtH5pATRolDO3Nqz
 SF+FhJhRjj5V3bGOJpA==
X-Proofpoint-ORIG-GUID: _TDM2zFcigapBgM8Tph1IiVJ3osC2t4t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX9N+gJGLFY02m
 Ls/RSA7FvDWjveTJLYwGUFVv9xOUVaKy0CqD5lDuorA6OcMSHY4KAvyYJamne30pjwF7bbuJSQJ
 q+Zm1puVK9x39x7c7AUGv2UJdUcJeaE=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b250a94 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0oyIQcGdEDZZGKGMnUYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041



On 12/18/2026 2:58 PM, P Praneesh wrote:
> The common ath12k DP and HAL paths encode Wi-Fi 7 assumptions about
> RBM selection, descriptor geometry, REO routing and resource setup.
> Prepare these paths for QCN9575 (Wi-Fi 8) through chipset HAL parameters
> and architecture operations.
> 
> Make SRNG setup unwind its own DMA allocation on error. Existing callers
> already release the allocation through cleanup or device teardown; this
> establishes the failure contract used by the refactor.
> 
> Move RBM selection and REO hash-map computation into the Wi-Fi 7 HAL,
> make descriptor geometry configurable, and use completion-ring names
> for the TCL mapping.
> 
> Correct DSCP-to-TID table programming limits from 32 to 48 for QCN9274,
> 24 for IPQ5332 and 8 for WCN7850. These are functional corrections
> alongside the DP and HAL preparation.
> 
> Move Wi-Fi 7 device resources behind separate init and deinit operations.
> Keep peer tracking, REO command lists and pdev allocation in common code,
> and give Wi-Fi 7 ownership of its rings, tables and TX status buffers.
> Run architecture teardown before common cleanup. Route RX HTT setup
> and DP MLO initialization through architecture operations. Keep the
> partner RX cookie-conversion loop in the Wi-Fi 7 MLO operation and share
> the lower-level CMEM programming helper with common device initialization.
> 
> Run DP MLO initialization after MAC MLO setup and MLO-ready, and before
> mac80211 registration. Firmware does not require partner RX
> cookie-conversion mappings before MLO-ready.
> Preserve initialization during recovery to restore partner mappings.
> Keep the existing startup-failure cleanup: the caller stops the entire
> group and device teardown releases earlier successful initialization.
> Clarify this ownership in the error-path comment. Explicit DP MLO lifecycle
> restructuring is deferred to a separate patch following reviewer feedback.
> 
> Allocate and free DP hardware-group storage in common code. An optional
> architecture callback supplies the private storage size, defaulting to
> zero when absent. Use the cached group pointer in Wi-Fi 7 RX paths.
> Defer private group storage definitions to the Wi-Fi 8 implementation.
> 
> Depends-on: https://lore.kernel.org/linux-wireless/20261218061733.2138292-1-praneesh.p@oss.qualcomm.com/
> 
> This series is rebased on the master pending branch.
> 
> P Praneesh (9):
>   wifi: ath12k: free SRNG allocation on setup failure
>   wifi: ath12k: move RBM computation into the hardware layer
>   wifi: ath12k: make link descriptor geometry configurable per chipset
>   wifi: ath12k: move REO hash routing configuration to arch-specific
>     code
>   wifi: ath12k: rename TCL to completion ring mapping
>   wifi: ath12k: move DP device setup and teardown to arch ops
>   wifi: ath12k: abstract pdev lifecycle behind arch ops
>   wifi: ath12k: align DP MLO initialization with hardware group startup
>   wifi: ath12k: allocate DP hardware-group storage in common code
> 
>  drivers/net/wireless/ath/ath12k/ahb.c         |   2 +-
>  drivers/net/wireless/ath/ath12k/core.c        | 100 +++--
>  drivers/net/wireless/ath/ath12k/core.h        |   5 +-
>  drivers/net/wireless/ath/ath12k/dbring.c      |   2 +-
>  drivers/net/wireless/ath/ath12k/dp.c          | 351 ++++++------------
>  drivers/net/wireless/ath/ath12k/dp.h          |  37 +-
>  drivers/net/wireless/ath/ath12k/dp_htt.c      |   1 +
>  drivers/net/wireless/ath/ath12k/dp_mon.c      |   4 +-
>  drivers/net/wireless/ath/ath12k/dp_rx.c       | 156 ++------
>  drivers/net/wireless/ath/ath12k/dp_rx.h       |   8 +-
>  drivers/net/wireless/ath/ath12k/hal.c         |  28 +-
>  drivers/net/wireless/ath/ath12k/hal.h         |  83 ++---
>  drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 311 +++++++++++++++-
>  .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  12 +-
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  85 ++++-
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |   1 +
>  drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |   2 +-
>  drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  29 +-
>  drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  14 +-
>  .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |   1 -
>  .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  25 +-
>  .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   |  23 +-
>  .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  22 +-
>  .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  36 +-
>  .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  17 +-
>  .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   |  21 +-
>  26 files changed, 824 insertions(+), 552 deletions(-)
> 
> 
> base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
> prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

