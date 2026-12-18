Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609556;
	b=1MZ7iEI5Mo5oT2SsdP1iBAX57SUA9F7P7PzkZVnUEXrRsKPJHD+Bvt8op3lcjllAqhYc
	 Tewe5wja4iQvWkuYEkvYQ5Uhj6OT9mCs72mbPWfjH6oISaHneRUj3XWCWFlzGYq40BXCI
	 1N6OqVcJf3SAGuDQisXV/Le77fd1SsfozBU79qf8SFcZFwrS9ShL+RqTRDWUaKDo4G2Qt
	 efaof4/YsuKuDWTdq38vfZOW6DxaXfwvW229Et+PBz02g8tmZwajPFDshoWBzaERMIRYa
	 pEjDQo8ddvDRrAOHH6reMtF7Q4+oToFJgHgr0N+yb/aA+F8RQ3TXGxBu/0D++iqPk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=;
	b=LQ7rgIWo3ZZeFRSXQJe7fgr1ksC6lRl75y7DqsLJ073IcxEDX3RUQIgjvVZ0CyVGtH8j
	 FNqV6ASYKFPZm46q8gkdqwE9YcDqG8BoxQC2NA4fxudweW4ymOBdXp1fwhACVdhH5jLlc
	 UnWoOzvmmHSC2Pj789VSatuma4xwvzupVXrvMP8XFl4wjEuGNUOQWZbIvRAFUZfLa11et
	 1pInxpnyp4tLqsaeJ0cPMqgklPtPWR8gS8YDb1F0J17MF3H/mJVPm4wsvLFPCybPX+bxm
	 v/DvbFNW09wPDmISO8I44GVThse+vZ4gFwPWdU68Zs92CQEOcxqJcJvmbTBg+YL3wZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KEyuGCNt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4JzpXPW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B360606A68B
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 15:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B360606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KEyuGCNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4JzpXPW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtuXm755492
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 15:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=; b=KEyuGCNtvSv4zj6V
	hpRDDsGdyy8uR3SqyWO9AMMBU/QnE/2Y0476cxe/xnCpFswQBYAfD+YQFBCdKJ8j
	mAIgTRkTKdPBN5HO9vRoYoqMVSDMuYTn9TQADkE4/1+4MQ/iXwDxtnCczVMQMp1w
	dFmy6TJx528LEue6sNY2xJsVfksNB9zX18ZISByrhZeVZdHzF1of1rGf/ld7gW6+
	DSKNG3+NICZo95AubVmZibPF7B90C8iMpbl+sdnqU5FWHtivUC4cmX7GPPstbr4T
	yK7oDCe7OOGrCUBzXOmS2OKx0BooDSvHDkMu6AmRPsBaHClaDmD7p1qakLJtc9tq
	xveB9A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0qp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 15:59:15 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso2748841eec.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 07:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609555; x=1798214355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=;
        b=S4JzpXPWwhGZ+CVT8SjEt7bX2LyaCo4b3pq7434HIvY3M4vkBjCRi21VHTPTrJR6ni
         vkJWF5ZED3G6U8qfBTaYnuBlK5E4OELrSkJDMy1U2jLxR6KWHL7cjhSpQwRC9xgWEZ4g
         26d84pdfLlp4B3iZuBI9ENOvOpX/K2MPc6jWZdqaXPcd0Y2I3SzV33Sz1YHmP7IRmewj
         vqtxq0Ovs//pIxv1Pz71wkqj22d/BJDkXExH4eru2ef7HAHYdtsm27vooiCYNBVnM8ld
         44T3Ad4VukcNquyR2rJDkdGf/UVyaSSyw3Z9VLBmDNblXOReYM+bL/dMPpJIQst/jDl5
         A0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609555; x=1798214355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=;
        b=DZriHEBtZ72dKnEg1Md9VRD+H5C8NuRa9enQs6Jo5VZ9SEUTVjCrwSVfkex5BNfeLR
         WXevG5yKmTq53s9PEnNuG92GQ8nvSjwtK5v/akxg1gqjMtwudLGxJt888N5TnRWGLxOc
         Isdl/iL3TiaaBGiiyFr/m27EnxEZG2RotXnztZb//8cYrWaxk+Asa+AvAra6BcXMeWZc
         AywnMD5d5Ra2ON0TqM6Xw51eSb5iuk0tMH+jKoFusPf8J0C4yh1U9ScHQ+IhqB/ymaLE
         hzThBOZ/UEzlWJnr2V4LnUzod73d5jAiYQR3Orr65zj7HgVsL/ylaE+SN5DGn3eUnBUC
         uiog==
X-Gm-Message-State: AB4q+uHc35GeMeAaqVkZolQX/02sq6DsuFxvbaO8g2OiixSZHX4z1Bja
	AWZ0mGGWy0aKWASmU6HqWIiDH/D88Sf7/waqemxBVw7VU7BiZc2NXRNksjI567KlQTHH+BpaA6E
	B9Kq03EWR6zh5y/kRRy00fitiv/i1P5H7wqHalnV80eawR0Ofy/loRMfjKwIu4FbVwfkR1Q==
X-Gm-Gg: AZFdTZe8ZclavjI5PGsLX0eYIgbHUEZRDWhiwv2ZEtjVI4IXa5DdRyIFGUr5eQKLAU/
	0Fd8U4iqDy0Qgm/TXNPWV5P55DY6TUlqGINCx9V9UBM8g6DcIOgeS8jsPff/x9y+cze0zvOFsnr
	7rvaaWzXHSqQbKhvlalYMqPo78rbULrAsOT9V6n6JAExcTjJk9I7QrB8EJaPbMpki9+m00uYPJG
	ZRQfUJkgeG+6as7jTMl6Gq7c3sxRLMaBdaMgxb9Smf4/BoW/CDYXAI3uNy1XRRIlK1mlTlZPdAS
	Z4zAkgxJM1EJB09e2lOEvPKzG1TZ/uU464DegK5hXinseGIti9ImbIInfRYh4vvdx+Pajofa3M3
	+XkFf/Wqzl2kf5ql9hBacWKByQsJHWSbEXPhl02DSLVKZa7Ilqu/r0cBo3KIig55SFmqF1KX91j
	xQk2ZqMUKTp6m1Bz5RhMxU0pk0H8auERxI0W0v58g=
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr7034379eec.25.1797609554429;
        Fri, 18 Dec 2026 07:59:14 -0800 (PST)
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr7034341eec.25.1797609553769;
        Fri, 18 Dec 2026 07:59:13 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm29546029eec.5.2026.12.18.07.59.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:59:13 -0800 (PST)
Message-ID: <a1537b4f-3a53-488c-aab9-79aa73dda595@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 07:59:12 -0800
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
Subject: Re: [PATCH ath-next 01/15] wifi: ath12k: pair DP MLO initialization
 with teardown
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
 <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b255853 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=MxQ3LWT2z68HZqQHMGkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: DTzzJc6n23nOq7YHz-4zEedw5L5xva25
X-Proofpoint-ORIG-GUID: DTzzJc6n23nOq7YHz-4zEedw5L5xva25
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX4bWnniu8PQUR
 Wf1SDtCTo95ygVToOqlvlRagXe18l49h/6U5hvzrIGkuPrIV2rG1Qkc4Yjpsl+s70T3ECPMisQq
 8gYM2fXVtEIEo87Q12uELy5iOFHdLMptrf/GY0V3hG/3rDw8RjzQ2sXahggF0Fx+9nukjdd2iWb
 qv7pbEB9X4AtwL39b9jTmTpOYIc8dczoYpZu1Eh8NXpSMCCGV9xA4cIbe5KZjUtph/a2Mr5RCqR
 3oD3Z1GvFA4gn4HGz/lUfH1q0GN/u+QnPX1T92JdNEYbokZqJWQ6in8IXOV0XgUlUFy6FN5EPL2
 zF/9uE6l5u0pzKNBKzBB02WaSAsGyM+z2q0N8cnUXNT8CBOtZ9Yu9wzUe7/yv8CUAQYWXpr5vJ0
 jbsdaqLjMCOZiSqTv5ctAsI8vljbsxZsKWvy2goQS4UlbE2mpNn2xp6k/I8GGDNTcC0QQ+f6VzG
 38ws40Hcvn758EO3tJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfXwvxwtfedkNxt
 c5ns+daw06Z8X9Tv7xH3wgfWF6kGKJ29I3bdQVW9ItnfIObcUKZ3JxMCzVzDFzWc+EF27oS4xum
 oSOxBxAh3Z4Cnb+JLg7DjrSQNOh7iL0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063

On 12/18/2026 3:38 AM, P Praneesh wrote:
> +static void ath12k_core_dp_mlo_deinit(struct ath12k_hw_group *ag)
> +{
> +	struct ath12k_base *ab;
> +	int i;
> +
> +	lockdep_assert_held(&ag->mutex);
> +
> +	for (i = ag->num_devices - 1; i >= 0; i--) {
> +		ab = ag->ab[i];

My review agent has a concern:
core.c ath12k_core_dp_mlo_deinit() dereferences ag->ab[i] with no NULL guard

ath12k_ab_to_dp() is literally return ab->dp; (core.h:1494) — a NULL ab is an
immediate deref. That ag->ab[i] can be NULL is proven by the siblings in the
same hw_group_start() call path: ath12k_core_send_cumac_config() guards if
(!cab) continue; and ath12k_core_hw_group_stop() / the device-setup loop both
guard if (!ab) continue;.

If valid, my agent believes:
ath12k_core_dp_mlo_init() (core.c:1156) has the identical unguarded
ath12k_ab_to_dp(ag->ab[i]) deref. The fix should add if (!ab) continue; to
both functions.

> +
> +		ath12k_dp_arch_mlo_deinit(ath12k_ab_to_dp(ab));
> +	}
> +}
> +
