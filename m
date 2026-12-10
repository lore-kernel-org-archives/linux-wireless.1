Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891871;
	b=DnazU4RuqBllLLCpeq8vxlEcUOqQIwy+/EdFPLk293IA7JoE7bkUorE3ps00ngoVu8Bp
	 Ixp4fLi7iBKSeCLJZUjWpDme39F32FOrh4CSTlT3U3e/OEnsvipDMA1GsnvIabEHZ+wtQ
	 C4OcyZ2e5b0Z5YryQ5BB2KoMqTgwQ2gRh7G/3mCSP0dCRWFuOE+hEeGEIJySWZ5AgPDVG
	 KdNYEcbRga9GZ+ZMLsq3IWkDQ38eUgzleBhPLszRnARthYyIec3yq0d/OYIc35HAvTreT
	 espqQzDPXMlY/APgg6DmMlFIWiQGBVzBzWd+wBvpPbml9gmtWKcVBf9NpuliEeRYhKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
	b=0757iv1aAg5dnylCfiAgHiU0XkFP5cdB5S3066bBjn2kIUIgZUvN9gF+V29qFUWdorTm
	 RhpVYJ+eiaJgPDLqxaJfB/sr/f0uSSPlpJfaObmsiKqxapKPHN+sgOhd/cUcJp+278qz3
	 +FnImWjdc5GxWXoKNe8UfQs6lrzb7r2otS8vRPcUI4oUpXxJWPc/vbkyp2xrjXGBJrdSe
	 BLOBn0cbTtwlJ3huIBkoci3ZpDlKnL/kBQ9JXb9/cxyZ8c/XMcflwrfAzkISP8TB5wTaL
	 aRPG4gYk3CJk1ai3hVWPy3BbeTlssBS+qa3ChqMsedifZGtZV3B92Mbkzdw+lIJeR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpGsAxnP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJQzCnxU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C69C606A334
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C69C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpGsAxnP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJQzCnxU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA691Rl4012874
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=; b=CpGsAxnPxsJ6q96R
	H2J+b+0IqwznvpsC7GfW6ZAWqq2diH8W4Jd2E2A1p/nrghxSCD3fYglhcIXJc/c9
	8ZnD7oiV6MyOz7M9skeh86QB9ngKxfAuA6M5qxouR/bQOj2GXpeUSUMO7z1mvcDl
	zYPJGmc/NeRhIsp/jk85QMLBjtn/YnuTdVb64q8c6ndReueAnPyVwDtl/KMQjoje
	QjyexRRsHUIOHBDAzQbtSuDal1y7mJALiCB+Tz5/BkqlFXh2YfIL0OYBcSC8a9ya
	minMRfvNsAjI6fDH83Klsfo9dovTc5hgpjYh7PwvKzcFdHdqYbbSZmh2pQcG2DLD
	e6dO0g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8h3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:37:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1645259a91.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 00:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891869; x=1797496669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
        b=FJQzCnxUJLvLYCHr6gReEAmW5QiGaJOVwfWPLeGE5Np6j0xDlTWHZ3ek8lIXaFIFd8
         oa1OZ4+3/RGIV2o7t/8pIME6vTcRh/MUqQFO+NuR/c9NoRb1Ng3nlH6ibQTGVGfPYOW2
         dsBi8PfXbkFmMUwknY0J5Ax1UvrmenbbfZiBkWWTrgrxsuJ1vTN72YRjOAdgMv+AnxYB
         JOZzEj4LgkhDIlNwi1je6M8qDoIv4i/uq/b7NprPuHJr4GEtz9DIZbThYYsOdkcVdBF4
         49syXa8P05AWJXE4/307Kf0QjOuZsw3VWAAS8mnEUE1a2FeGH4OjkrslMDEDeAKsmX4r
         Y1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891869; x=1797496669;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
        b=NJVBfG10teNj/xIJdW2tryUZ66mL/ht7jC4NaxFVrBHi43y7ZRNd16RXl1gWURtYQB
         1OEwey6Kt+rYdTiE7MtlhU2Ipu+GFImGXc3Yiw0nUc8ylUxKkH1AJ1nfxw4gqb6iXdff
         FqbpLXRnI7Z1ueNaHhq8BxEW9jXhgf5aHSTUC4Sn+caEznaydDvR+MgvZaq2xj0D+vSX
         RiH++4y+d87ljbkHqihzOtt0S/NgFr9KMqnArbjJGZjRJzX+R2mwDeo9kpu2nV/KetoR
         cNlRfQ5p2HrRR1u5nwBPmNd7CErsFDWzotV+lfI6FABuQGB2D0pFcYXWhxRFheONhEAs
         ZnEw==
X-Forwarded-Encrypted: i=1; AL+hErGl/No20LrCXLjiwiKM3d6jCL27japCoeLyHYHgCmVLO3dyCYh3T55XXQ32Qd6vpMer//eYBR2QMLVVKs+i0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxJm8i90BHBm3BcY8t0Dhd+BMdWn8+nY0UIY6i9Jqe9jABwoON
	vvFNV6cQZrYsrDTLzCY6eDBFxnYPWLhR4/nbGuAACO023xV7TDVQ5vK55yuaSkMsZzSrDijhd3L
	vyms+vLmeUWNifq7wHDSEFzDD8lalyhOOR3vCesmgMgF6LuEJSoAyEWqlU1MYrMs6VeOC3A==
X-Gm-Gg: AZFdTZcX18QVBjUfka7MWHJXyK5xRjVnkszfa56s/cbZo1G6Fl7mi5Sm0QletA9nM4M
	YZWSYe55QePfdRymsFDkz/g3TmdTPq1kfsb2o0k/VksJijhy/KiySSiuz4ajIuQhrxekHSoz/zy
	wAH6APqfqvQU+ExMhtchLt1uNTqWCVDr4PezIFkKuARgI7bswaqZbJl6GTgJXaFoLwtqGf3uA6I
	S8L7nUJpfiW/puy6jpqDSvUa2y6DsOjVjPL+5MxFxLtIJRpDEDHbf/JnHWv+gti1NF/XoPS8IKn
	DpfupjRS9XapUlK277y2mOoT60Wrrlq00Nt/NJxfZd7HSgReRcwsDAauQ4GAkdfnHMK1l60mFKa
	M0vBCuwJ3t3eOIDeUp/+P8cXYFvXsU2IgtKjTafAzCFTwWNkAKkiEhEdVAecoGQtkizbIuBjUHG
	BjLNQ=
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b86f310e2emr4836239a91.27.1796891869101;
        Thu, 10 Dec 2026 00:37:49 -0800 (PST)
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b86f310e2emr4836221a91.27.1796891868611;
        Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Received: from [10.204.100.22] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fc1fasm33896555ad.68.2026.12.10.00.37.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Message-ID: <f61397d4-f932-47cd-829f-bf773c2396b2@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:07:38 +0530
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
Subject: Re: [PATCH v4 4/9] media: iris: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a64dd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IPW1HvjAi2Ybnx4YxLQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 4PaZrsqK_UzLzIu7ezLbKRa1s1iVMuO3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX7mFB/Y8vD7UO
 QNZHAsbZ52TFCbCsLTNw942n9junuJSmdn3Jlo9esn6N2hdc3RSccZUY51xEJb68N1QGuamH32V
 XBelu81hO0dcTKQU9wgy1/gGZSmoaeJnwF3v267BXu5XJgqItvBmK2MFA89A3PRLB5FIZqeR5RN
 vZFceYs2r7V+Eb0XqB3B6R4jFcBzjwUfNlP/pgJPOksRLuW4AJkTRAi8jVvvlvzr2M/Vrfb/bFx
 DKHb0Vcn3vbvpAwKOsDtn+viMgm7aU4F88tcD3RTx876zpfVvsnjFaf5nguNIhKaLRKGpS5JhKT
 j+jOFtZbG2Qj+mxmiRtEah4Xc9aMd7B4m9i7qGrj2uIJ6IqRjX2US3UTHXENgRpxje7VOVq4XXZ
 3GtiwvdF7AMaTlJfT8v+TVliR6nFGcKOeoG62NMeSQt28zsSRbeS1DMYaXnE3xlSoZTFZTiGnYh
 6ZG3zlk9ex2qlp+HTBg==
X-Proofpoint-GUID: 4PaZrsqK_UzLzIu7ezLbKRa1s1iVMuO3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX8A/nOPGUoc8w
 78gQsPUBuli9BCoB1yuRBvX787nGRN4kd+8xEGKDowtyGXyeDCp6f4JDl3VakD1u/DX68nyT+yq
 YPVkv2JlD4JAjCOzztSWDQgL0KwdqE4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034

On 12/10/2026 12:54 AM, Mukesh Ojha wrote:
> iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
> metadata initialization, memory setup, and segment loading into a
> single API that does not expose a PAS context.  iris_fw_load()
> calls qcom_pas_auth_and_reset() for TrustZone authentication,
> which is the intended behaviour. However, a new
> qcom_mdt_pas_load() has recently been introduced that works with
> a PAS context and can handle everything qcom_mdt_load() provides,
> along with additional functionality such as shmbridge creation
> and retrieving memory from the shmbridge buffer when the same
> remote processor needs to run while Linux runs at EL2.
> 
> Embed a struct qcom_pas_context directly in struct iris_core and
> initialize it with qcom_pas_context_init() inside
> iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
> with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
> with qcom_pas_prepare_and_auth_reset().  The
> iris_detect_firmware() scan retains a separate memremap window
> after qcom_mdt_pas_load() completes, since it needs to read back
> the loaded image data.
> 
> Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
>  drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
>  2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
> index 3e4cf652bf39..01d1e4377812 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.h
> +++ b/drivers/media/platform/qcom/iris/iris_core.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/pm_domain.h>
> +#include <linux/firmware/qcom/qcom_pas.h>
>  #include <media/v4l2-device.h>
>  
>  #include "iris_hfi_common.h"
> @@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
>   * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
>   * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
>   * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
> + * @pas_ctx: PAS context for firmware authentication
>   */
>  
>  struct iris_core {
> @@ -129,6 +131,7 @@ struct iris_core {
>  	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
>  	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
>  	struct dma_iova_state			*iova_state;
> +	struct qcom_pas_context			pas_ctx;
>  };
>  
>  int iris_core_init(struct iris_core *core);
> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
> index 16e19c65c7ba..b0f07a9e5a05 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  		goto err_release_fw;
>  	}
>  
> +	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
> +			      res_size);
> +
>  	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
>  	if (!mem_virt) {
>  		ret = -ENOMEM;
> @@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  
>  	memset(mem_virt, 0, res_size);
>  
> -	ret = qcom_mdt_load(dev, firmware, fw_name,
> -			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
> -
> +	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
>  	if (!ret)
>  		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
>  
> @@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
>  		return ret;
>  	}
>  
> -	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
> +	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
>  	if (ret)  {
>  		dev_err(core->dev, "auth and reset failed: %d\n", ret);
>  		return ret;

Comments addressed.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
