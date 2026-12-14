Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246050;
	b=CGmZ8KKpGlgxLM5Fuq/nFwTWfQgkUBBn8WfcTsVpi7GBQAQA3dwEoLN7X9/XigsIKp2R
	 VuVDF4hwwglVbJrmmTif6TDzQeSUvTjNTzlqXvqYWo10ryNx3BNl9Tm1JjG2x3sRaWyiw
	 h3CFQYR4hvdt91Vfl6nq35qOVMrPIVFCw7GkC1CEBdDtuwtacBmWtpbYgwJve1KenVAPp
	 9JKu5VSNf+4VaHWRCs96RqEv7XIlrn2fhR5sWYxCOfJg+S6uJahHELd7XsI77eBadZb9j
	 Ywchx1oV7f++knRTADXmUqvnQGPN9ARW2wYa6lB/ERWNMf0xDi6l9So/OKdsHAQZPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=;
	b=LvTz9R0Epwri0ILNnZAN5yyF2JW9y02IjM3f2+UdD6UA0IlAO6msVkGeSQr87tje2o4q
	 gskLPnbc9zUzFCClLHOmi5Hud2PJjuOzneyl6w1mu5eGi3WYDdqRRIc8GNR5QbOtxved8
	 vOuFytKycD3k3Pyqb5CgdMwb8FJj6WFUSmU/97QEVP6/TqzI6rl/rZVaTibeuniSYoxm+
	 Lw9+vmav7HPEGALXMgPdh+DJ0OMlOahdI+h7Avzoko7nh9E1oxNlUdun6TrF/B+buQn5W
	 7cu28cr7KUt2DQllWcgIz0etYXvQQiytrHUwKMsubL1LKAuHYg//MF6IVbiJQFdvMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxV50tar;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9wCYtP0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602C0606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 602C0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxV50tar;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i9wCYtP0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh7Ar1000920
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=; b=BxV50tarG8cRyDHu
	QxzzKLcbTnnG4EKCqCwFdOn+dS0UsiVep0fXQ3LgX/D0M2x72YZIzH/KTl1/1Y8k
	pjRlLTKvl52RvRG97uzud6+k/TE5prwv3YabkusoF2J3cDoksTLiElc5eLO8Lxpl
	EY5bVCd/vf0tMloL4z5zIHzIjiWxlUKIxkpDT94M/nUUNloF1oS/1cyPSb5QzC5w
	RDfaK/Jg2OuEzIiNt620lCMsL3SlzSDO1vCm2PS2MBADdAZEQ+9Mt29OsRMLpuJR
	LlJUWYOdLSy7IyHXHaXh3oNzpnN+EHYgsYGMoMBE1W+VEwSl/7Av+SBCOOzXzaZV
	202+IQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35p6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:00:49 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138f05715so3584966a12.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 03:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246048; x=1797850848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=;
        b=i9wCYtP0rjut0ZMfNUD3tSm28ka7xkOj6hQGXC0T+/nxa0e6b7gfGDlJ1dYVCtftPe
         1+QtK2GwNzTAcmsEB8Mo1gIAY/wVn12h6gQ0m5WjX3k9bYN1wbW1RitEL8He6xAfvK/D
         UeNChGHxnv2r3y1frDVzBDmamepTiPv5BX1lFy/EsEaeYYkSDtREZvaElWLpqdAesra4
         LIjnHOCcANxk3tVqocmv3o35UPf64/HRZbLN70WZeMs/0TmxyGuyFDj6BqfyEuaXbwac
         9zS5WH2FhDjZk3e83B59mx0UVb1jr99qKvC4fVJn6Frk1KeUS9MqWYTQUiEITJ4USTel
         p8OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246048; x=1797850848;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=;
        b=Q1JxZ4D0sm5wm74hGFKcQ5XvUDOA+x8pFGTlfymwIQePI+RbgJB7cPoUVgvLbvgtNC
         07oxr+LV502+XH/StJhAro+QMIP0lYYX6FJPU1ZDazT6Ta6DngukFI+pD1/MGc8x1wAz
         /dm6v3I2xFlJ3Gp619a4DNoOmW3wRuYz1hUak+jkvePXa4knlx84ssCRt7yFxCt3FJmC
         /RVDkH6GbQY5SjDtJnH5g3sXpinBLB3eMVor+143uFxV0oTY39+XZGHWsegf+Vt818OL
         2j2LFM7avuP6ZahaQKzsQoYhfz5ug+mEqLrR2HVMyGF/uwGboI8HipnnMamEUjam0Foh
         eI6Q==
X-Gm-Message-State: APuU4Z+R0RiziIG12KLCogfLSQZ64xyxwXLKte9HR8GU7AMPRllkcmoa
	fYk4cn3I2PdidRPb/s+S7fhZsq0TptpAI/eyJ+lL8HLj/MlLby6bIGfb+skmcV9oD3MoCMBClYE
	TvV9rywlGeDEEVrARUu2hIFYn+O789/50ht3/iAm8c+1E/OcC2wpbsVrDlyZjT4uZYImmAg==
X-Gm-Gg: AZFdTZcajiy8Dd8RdkWocJ/uAGr3b4RIjGsqT1gv9lAZpNz5Q/9bJag7WYfnuJBOJUq
	R6tyjXATjunMan4H9HU9XK5BelI5vMIslfdyVQdK9/Jhw1OTf3j6dK5NZqo76sLKpw+Yp0SHHrG
	MLEaY1ERP7235LakGXIzhiPAdxKHIQNs6gUZy4IIA5RPa8xvr+oQn897YI1YdQ/1cjyshtlOuZY
	YyTYSQ844cKV4NLGz9Ruy+gW40kpJOEj2ic+jSHdW+i5hCsV1EcMQ49TjizF9vpz6nuaE2u8uE8
	5LUUTp15dWx6t/8jGrftJMffiGhgI+1mRwbmpP7zlA8Nckm43NzaJ7NkIDCPbBsUDu37xlT+gXA
	Lrwfl//0IvHrS23rd7VdJEXCDpUvrKQz4rkRScxVrXdpbt0UYjailm4Mfl1WjwZXMXfmqf2SbET
	mjgmbjUxCSiI3sVTGkXZBh3upgkLOjSUyb1KUNSf+LziAu6A==
X-Received: by 2002:a05:6a20:10d5:b0:426:5005:f8ca with SMTP id adf61e73a8af0-42650063b14mr217321637.0.1797246048418;
        Mon, 14 Dec 2026 03:00:48 -0800 (PST)
X-Received: by 2002:a05:6a20:10d5:b0:426:5005:f8ca with SMTP id adf61e73a8af0-42650063b14mr217259637.0.1797246047724;
        Mon, 14 Dec 2026 03:00:47 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcdaa6sm3301992a12.8.2026.12.14.03.00.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:00:47 -0800 (PST)
Message-ID: <a06a355b-4a41-4672-8c9c-c31363bcf3ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 19:00:44 +0800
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
Subject: Re: [PATCH ath-next v4] wifi: ath12k: protect DP peer key cache with
 RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zPx_Vpm-SWxR5jvAjG4rttSEDscZh2yx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX1KYQL90EfC6R
 8OGhkIYPtTceQeGDeTwNc+ZWgUIpLqGOzdh0BTKxpUg7QTsF3ci6MhorRSLRiIyUFEbusNXk00Y
 xjsxFq/gjcKEssW7U6lzpdB63PApZhuXq8el13FXQCRPQwyjFckuOkkGg7Q5yFpmnFEdXBfhCDu
 Wq1O282UnCppy6KUzSrI1wsDYHs2fmjtj1FH175jcnlO2lQ1pnd6a3kEog//3UQ5jQaBDaiOEPI
 93aB6fowfx9uFVHVvnAWBFty8oiGggvVtrxuZJbiDyl1hNqC7aIt5mL0eXGDO8Q+6nnwaPvGfbG
 iCD96bM+1c3SE5RoVbNefusX3pDt9xidcTeULpnyuefmxCl/VOCBccEnMiqfYNkk53pnChKcjgE
 HbYvmC5UhgPWWhcc9YWwCBoHEsjqf7F3rk7QbytaWQdAuVrre3otXey2VX7fzbcFzvFI2BVpOSf
 dyoQyiqMftUgfCshCvw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fcc61 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=epOt-NzuNbHtBGs6fMEA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXzLk+HDnN3sFf
 8WFI7MMJr+TYKeNLubtoyfPKM72n11Qerk70BpB+fBGLM5hVJYOeaMn1FBB6z64wECqjLQI//9C
 Y6Vo0OLWFTGE2hkRfTtOfymlttThcFg=
X-Proofpoint-ORIG-GUID: zPx_Vpm-SWxR5jvAjG4rttSEDscZh2yx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043



On 12/14/2026 6:50 PM, Aishwarya R wrote:
> dp_peer->keys[] caches ieee80211_key_conf pointers for use in the
> data path. These pointers are updated by ath12k_mac_set_key() and
> ath12k_mac_clear_peer_keys(), while RX and TX processing access them
> concurrently.
> 
> RX processing dereferences cached keys during TKIP MIC verification,
> and TX processing uses the cached multicast key to determine the cipher
> type for transmitted frames. The existing peer lookup locking only
> protects retrieval of dp_peer and provides no synchronization for
> subsequent accesses to dp_peer->keys[].
> 
> This creates a potential use-after-free window. During key replacement
> or removal, RX or TX processing may continue using a cached
> ieee80211_key_conf pointer concurrently with the cache update,
> resulting in the dereference of a stale pointer.
> 
> Protect dp_peer->keys[] with RCU. Use rcu_assign_pointer() when
> publishing or removing cached key entries and use rcu_dereference()
> when accessing them from RX and TX paths. This provides proper
> synchronization between readers and updaters of the cached key
> references.
> 
> Also remove the cached sec_type and sec_type_grp fields from dp_peer.
> These fields duplicate information already available through the cached
> key configuration and may become inconsistent with dp_peer->keys[].
> Derive the encryption type directly from the key configuration so that
> the cached key entry remains the single source of truth.
> 
> Move cache invalidation to sta_pre_rcu_remove(), which fires before the
> RCU grace period in station teardown, ensuring no stale pointer remains
> visible to the data path when mac80211 frees the keys in
> __sta_info_destroy_part2().
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Aishwarya R <aishwarya.r@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
