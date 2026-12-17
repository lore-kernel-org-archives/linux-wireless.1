Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508552;
	b=TFa63N0w84hZ8ZSSR64qVTMSvbEP++nUDWBFYjKVK0wzmDK6a91qpGGzL7g5Z1olLYzY
	 uKfDXqvAiO0ICFXf1o08TeFxBhyxDpnBqprPpB+e1FB7cqvKiRUv/J+iPjqQtk+2qqPIY
	 hUU8QGgTEO5qB+D36MrdEqQA6KBFiGIdEtB2uMBV3tdrSmhkh0TvydsEhH3yXlZJ+U+7t
	 6FUaJ9jLE/uV3koL0bY4p+czQC96JrfJs8bRLyF+BHFAK4imb3H+VwhuCWcHG1Jz+hdB+
	 Warc62YiCkfszU87KS0QgAsLyOHAzMoUQWxI1oMV5qWedD6OxelR81mofZqPsEIrFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=;
	b=XJtoGGm/Keub1DORulNDobw6OFoKwZShCZK75tX/pokyenm/CHWINYOVhwAi+LBOD+5L
	 cy9BMFUo1RMGu/xPIgTr0jW0IjiO3UbQ+etn/TWdm8JcORz7nySDc0fB7zS9Nb09q6Y+z
	 5LB1+XEBVV+JOu300FCQ+OmgVhzGW5VZSuNDIH31IJQbsa3Pv83xt/vbs6FAks4FtLtZz
	 Rkp1EQs2/0HUh5P8lf7Ayv7JuGONrz06xIs5FO3l4ajtQjNOFxJJBk0MWRty64Okv/lBu
	 t96WYFouaz3EPCMvamTe7QLWvtvqJ3PAIVOm3YhHaqCZxZ9i3LKz0S5yazMgGHKGU6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mx6PrKN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EDpH81jX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E9C606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 11:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mx6PrKN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EDpH81jX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqfZ1938077
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 11:55:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=; b=mx6PrKN0PZ/3meTl
	ZcoI/VtHZ1mPZjpQI+XAePzrQEk6B+oq54pCnvScGIcxaJ0TrFa3Sl3+GdNqcjQg
	R2hvT48l2PRimIJ2MqD3rIMmT3Nm219lRulG7aznk4pWktAaT7gwTK/0AsbHe6mV
	8XBkAV1rhQj5qgDUD4X42wbyYSb88YxHZgTKzdlNPWoy3nPfMvxhKlElHTy68o5I
	U860OG2773aCLMpymWRbADA4NPVLYcHdaGexOO/dsEpv0oOsnP58GaAxWHBdSwoP
	dYx7LNUVhCVz17vJQk0kJTqiXeVV9JNJDlxTGBfpgB43zD0pkTrf+Qt9F2NhQVTt
	FAVi9w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsexh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 11:55:50 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f5574bcc63so3530655ad.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 03:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508549; x=1798113349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=;
        b=EDpH81jX+8sLfxl8XL34WPYPVC+9bsYm5+ya0BPIz9IcDB9yAVwlamQFq/x7WcqqdQ
         DePvG+qiLPzkE1x96GlzyPqwlht+LqUP48go6gR9pzg6fU7OJmJJZton+owsKLJxZtNA
         EgF7YEC2WPVzMblo5pleAXc+jA/76n4yvZ4oFS96WA0hTzQF6rZU2T2o9N8ldyTpQqye
         me05cJyRhZkAmX2IQCIKA3G0WjrWHa3cHcRHIQWG8O7rMC8xyM7jBep4qwokXaeoFS5L
         C8oqi9z1os7rfPaPFWpFe0iZoDQY+OtJlPoOYdmWZBH8qRskg0uqIykmGBn4TzW5MySL
         BRbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508549; x=1798113349;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pYrCSJfAkU+4TfxGiO19yR8GX42KZPZkBepV8zYU3nM=;
        b=XtpLYVMu9sJYK5AjdC5XYO6EFhfrlFTo7CZN4EvkVR8Cb3xeoc8uNsXjComQXaEvgx
         UEK/azY6aj/Zs/Y80SNkNhfPUD0t/2BcDwzjFvyo6LIe1b6Mgz1SXLwelMWC+IgMzjSN
         IaDzzOMT6ftkp/azHCjLvoBTBruGyKceDNEJvgJPki5p8xlKPdNpkt15eDgj3G7GeQ37
         MjV/LXJZrLlFPyIxVRUFl9fLk0ivnEy67niH7VGNPHYFyUktexqiLpKduUhw8z86QwXO
         RirPhYE/6zdv8o0vUqq3eP6jUd0qWT9RN9ZIPsZJE/7A44xkWH1/Irg7oRp017QIWx5S
         ia0A==
X-Gm-Message-State: AB4q+uEgppTWmBMDD3UKXELkNO32kyvef0DMn+XZymSEEkhxtDW3ucbu
	zxhRKEx5xhQ58Z4i18QzuE2jUib8pKPbpbYZf5bCc61rc3If0fGhikAQ5Kybih7Nq77V6wvZqDA
	xgj7Gi9vzZiyuiVy6tgUotmucTs/TtV9Dk3JPy+8oQ03EbbYKi7fZkTgigWKP+GayV0j9nA==
X-Gm-Gg: AZFdTZeNsQA3x8wlcFC3kRMXsubh3N49K3zZhuPMRC2e8zv+9wW2HcwNck0wuS3/fWb
	s2ncVc8DwhABg2E5Ek4QMVNSqWPww464qLTxs/CPDihJDSwE9/BMNyPDp4T62tBB1gfmBDJlDvr
	FCG9jY43FeEVfUtaDSN4H0eWKup7KdKvxRC0eoqnZJl2FRCiUrJl9WvDziL082SuKK+fB8boZNC
	WU1aTm3xvc2R20/KJ7Z/uPwV6affUA9O1rtSZphRVBmKG2HsPkwkoutM7tb5AwTEdWSYk/5faHU
	fjiOpqy7WOoi5LPBTSayhw4SOdr4WVj3ikB8G0vJueXvSVc+6GBu5Lz1q53yA4Bunes2aJacBCR
	P/9sh3NVLuuLpkIg1xw7BRyLAwQPcBbBowFLn02FTEgWpxOB6C/6e0MiSiQ7uy8+u4s95BmdIAL
	HkEecDufQGGayeDVke+u+QCYqvkV2z/Q==
X-Received: by 2002:a17:903:3d07:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f548880405mr16650775ad.2.1797508548921;
        Thu, 17 Dec 2026 03:55:48 -0800 (PST)
X-Received: by 2002:a17:903:3d07:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f548880405mr16650565ad.2.1797508548397;
        Thu, 17 Dec 2026 03:55:48 -0800 (PST)
Received: from [192.168.254.30] ([152.57.89.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm80960375ad.31.2026.12.17.03.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:55:48 -0800 (PST)
Message-ID: <742eb66f-4b65-43db-874b-e91b267652c2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:25:42 +0530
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
Subject: Re: [PATCH] wifi: ath11k: fix status_code debug print
To: Andrea Cervesato <andrea.cervesato@linux.dev>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261217-ath11k_debug_status_code-v1-1-1e89b5bf7eef@linux.dev>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261217-ath11k_debug_status_code-v1-1-1e89b5bf7eef@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23cdc6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=dW81g/TqM68XKTsFK8gIPQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=CGWUTLl9Aby5GjUpTA0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 9MoPSS9Cbo6cLvNCgXIOGLX1N2E8voCS
X-Proofpoint-GUID: 9MoPSS9Cbo6cLvNCgXIOGLX1N2E8voCS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfXyTVD1GoTWKl0
 wcIuQsEBe1xRbmPqEuOq7TFRC8XarFPCgECxS7jPXOdCwCvvcjSLyrJZYvOmt4z72o6jZItRYPY
 VSDVmWxdRPcJ2AqfIOT2cneEaaKYPknBnLU4tkUGY2qa7LCbpqZ6UIjH6YpLkzsTxc7o+5vg930
 bYZyTxNdlRkuX555ffv0ziS95lVFLNDbn5sUhexQ4WYt2c9kiDthYeVdtUt7DKrlma339m3nbc1
 XTcEQ7Bxj25LbcNQK2q0xOM1qdd4EX7Lgcr7zv9vK6Panr56vNt368Pz1f3VLX1hMwr0TzjuzhP
 +f6saf0rAcG228mVwcNvsyfj/zlLpG6Kh+TTrmLUjd+cV0VdGH5XciDRWGB4Kgj+3ZfGMIzzyUA
 EN1Xv2FKSwhrChmqB+fjMwBdlHqBqSgNa3/w2HmgSLhLQuqu2+yHK8I9AjmEk6SzB1alB2c/IG+
 k3LlrSSMkbSXnQDtACA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfXwsVoaioDWmDY
 NsJNSKH+QeB/VRfnigoTUk13m2a+W83tP8eqPxwSywoKGER80R09eEC66C3bAMiMBsWag2fFb1t
 /gOs9EY+ok4BiPif5RAjxB06npn4BkI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170047

On 12/17/2026 4:11 PM, Andrea Cervesato wrote:
> The WMI debug print status code is emitted before reg_info->status_code
> is assigned from the event.  Since reg_info is zero allocated, this always
> logs "status_code REG_SET_CC_STATUS_PASS", hiding the actual reason when
> firmware rejects the country setting.
> 
> Move the debug print status code after the assignment.
> 
> Signed-off-by: Andrea Cervesato <andrea.cervesato@linux.dev>
> ---
> This bug has been found during a debugging session on the following failure:
> 
> 	ath11k_pci 0000:02:00.0: wmi status_code REG_SET_CC_STATUS_PASS
> 	ath11k_pci 0000:02:00.0: Failed to set the requested Country regulatory setting
> 	ath11k_pci 0000:02:00.0: failed to process regulatory info -22
> 
> Since status_code is always zero, REG_SET_CC_STATUS_PASS is shown by
> default all the times.
> ---
>   drivers/net/wireless/ath/ath11k/wmi.c | 14 ++++++--------
>   1 file changed, 6 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
> index 08fd6795ed9e..f4e0531422b9 100644
> --- a/drivers/net/wireless/ath/ath11k/wmi.c
> +++ b/drivers/net/wireless/ath/ath11k/wmi.c
> @@ -5337,13 +5337,12 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
>   	reg_info->ctry_code = chan_list_event_hdr->country_id;
>   	reg_info->reg_dmn_pair = chan_list_event_hdr->domain_code;
>   
> -	ath11k_dbg(ab, ATH11K_DBG_WMI,
> -		   "status_code %s",
> -		   ath11k_cc_status_to_str(reg_info->status_code));
> -
>   	reg_info->status_code =
>   		ath11k_wmi_cc_setting_code_to_reg(chan_list_event_hdr->status_code);
>   
> +	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
> +		   ath11k_cc_status_to_str(reg_info->status_code));
> +
>   	reg_info->is_ext_reg_event = false;
>   
>   	reg_info->min_bw_2ghz = chan_list_event_hdr->min_bw_2ghz;
> @@ -5581,13 +5580,12 @@ static int ath11k_pull_reg_chan_list_ext_update_ev(struct ath11k_base *ab,
>   	reg_info->ctry_code = ev->country_id;
>   	reg_info->reg_dmn_pair = ev->domain_code;
>   
> -	ath11k_dbg(ab, ATH11K_DBG_WMI,
> -		   "status_code %s",
> -		   ath11k_cc_status_to_str(reg_info->status_code));
> -
>   	reg_info->status_code =
>   		ath11k_wmi_cc_setting_code_to_reg(ev->status_code);
>   
> +	ath11k_dbg(ab, ATH11K_DBG_WMI, "status_code %s",
> +		   ath11k_cc_status_to_str(reg_info->status_code));
> +
>   	reg_info->is_ext_reg_event = true;
>   
>   	reg_info->min_bw_2ghz = ev->min_bw_2ghz;
> 
> ---
> base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
> change-id: 20261217-ath11k_debug_status_code-5760d547b11c
> 
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
