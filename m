Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612243;
	b=RwOOeqltf44nUsIdkTI4J1Rf9HKinkJiDpC5CZxOSGkmu907UfzSnaa9/tHg2H4DSI2d
	 0zsMg03qsf05Qbg59syw+4/v9fX7lIVpZY4KJqs7R8Ttnq8zxLjlH62YUg1myWgA57yO3
	 xlfHFyPcAJ0kjApKbaI3X/lT2K0x39fe1nQbZrW3K1ASF5iwh8WOjGPgHEcL7lbgDCGak
	 +7z5YSYfSmc3EHDFFBheIvtXXwebZI7FHPpPJaI242Bt6vYzUz+W9IOGMf8otGRhNf7mI
	 ETZ3w0IKx5nRK6h0kGkUQYQGmLtnU+jywQOp1V9662VmSbANVeHifofZ3WM+GrRGbTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=;
	b=klSxdibWWkNz8wgvR2SHwTJ2FgQPiIjoijEjnbHn3sC1RoLoyQ7FoKM50oL1UCcu80OX
	 5gg1n3CTrydXVeBvi/HOJ8LcORv2NiXz1ppX6BPTIyicg2ztPTOVrx4OOmjvcoE8vg0hU
	 535UKcFnihN21i7yxR5osF2KiUM7XdIJSJ+WfN75+EvVfI6w0L8MYZjX4xF2DRmkomvBR
	 eSK4A+X/ay+9Mb8A5HvVz66IWxNh7H1kTJ7KTJHd+B3H8UZI0P83CG2oJELp0SueUdyU8
	 Ajzut0t+28URbvSKo6aqNdQVRHAp7EgGhxXxWvrkuEcA/c8g2JJnSj72v+NTfBihLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=au0kudWd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bOHEh3Va;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31618606A332
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31618606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=au0kudWd;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bOHEh3Va
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtmPa1053220
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:44:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=; b=au0kudWd45CmCQOC
	2AxScSkTRR33gkjJsDmC6RM3Ee4C6qgcYS2LbOzYFA7hXYeGQqwFeIOzZXz6nG2N
	8a/h+GA5ehIEMz7pGE5L5rcc7I7xY1lWRG3b9zWP1Nkjn65ZBHztaCq5LgFNC80U
	d5yLjJ5aXK/DCr65BENKHrG3NeZz06C98RwILDTJJyWvm25DhMupqS5GIVkd0f8X
	3A/NmnUkV4+zmAoT+oQHZCL0UgRdUgTJ8TL/UELJZgGqdR7Yh+hdQmblKDUAw+Li
	JBGDrWaL+hlDsApDrYo5jXU85DRs6i25ijbenZQXonxYPSSrpvoDOVF7Q3u0sR9E
	V60p9A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpawqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 16:44:02 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1653403a12.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 08:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612242; x=1798217042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=;
        b=bOHEh3VaHMC9Y9T+aGdcHWK+Qw4KL5iOMHlbDKic4Auchch9PPmQGL6ayqr3y+6JVy
         BKeLCKTahMU81uCRrCDRH9A0x1ikLK8KanXvvPhe3Pht9Ju9Rt881R90G50ZLk3wZ4RL
         tT64fb2ePCmQmv2VJlcNTpWSYa7fK8K1j4vWNB+dYB6Cz5g6XCueRM+2HhvUmZNUZBJN
         LA7mv4Dv2jo8q81P0Z0k9IZLkXnL1U01RjnsG7XRFM09nqRsARyblRxTTO1GQfblmSgI
         r5dzizbzPBer87yqd+1QeFtqW/ZCdi1N0gicNOfHgfXGrNqxx/E7C5UB1PX9jOyH2ViK
         Dg+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612242; x=1798217042;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=;
        b=Z27+3EiDKogbR966XVbyzUKj4f8ejDRiW9r4d87Re6/KSaMWnX1AX9MUpJqKYRctNx
         T3721jEZ0dT53MteKXsDqZ9Qudi3ebTA8j1TqwdyCSG80BB4BS2ZHYf3jEax+NxAxfgU
         fW9Tkr8tbcz/vbJ3Jiez3qKgG9GTdy6Ue2gJlhBdwM/jYdRhgBFkChOMknPgyVfywvzH
         PrY3qWLJKlapiC+YPMs+Upr9W1QWoZhgd1mBQQ8/fQ03a4T56+CbQ22zYyrJStWvF3Kk
         0hgF8Yx7f8dpLDDJHqysWlyo+gAAura1Jw+RmYAx+e5iOnfO0iNz2aYwkOt6Lo9jHyFL
         c70A==
X-Gm-Message-State: AB4q+uFYybO6GLjC8KwvLk2OmNFbgJGz8no+5Ez9O/wfCxkhsAsPvukv
	EkH7qMdpJclXG2VhYwZFR5y7c7C/4X8FgbgbT+vy//QNfs5bWs+pMlAHxukbxsr/pyJyzpoUH4X
	ULuBUGXuGRp6olULxmG+S3rr7gE9h829jI9SryjfUnlfPAcyk6b79CeG3f//7qFgqfyHOlA==
X-Gm-Gg: AZFdTZc0gBrKg4lgmVfUlxqKuzUHSY1qAkrjTzae+NSIsUeNPub3llDPbWMl9mwwIUp
	SM5ifNudSx15a+FEZBIvo6hDcfd90Pf3ZwTaWKvk+S6VAnwc1Xr1vuxFNzc5FezsGlyIsBGVYcy
	2pwSlu7AnQ7T87fx/W3GcTdcZg3ctYW5oNAxk+SCfRrIqy8PLP0sJxQF22KKiTlK93vkbeoYWiQ
	xR86GlAzcvR8p4iVy52O1ceWp6Ee9nGY1QG8h7xngW31FnXMFxlqSBw98F20TdmTjxYNcasgk6Q
	MiJq261nLqe1wYxqeL5Kylp8H+piuFwkZGjkG5yn53gyechGCEZve70HG+08TQxq05KhZOtIo62
	hIFystn/yq1eZX2e4ZLHhLtADhrfW7NVspQZFaGsmUS0asNEy/UIvuUVnXj47wqJ8poKhhNc7Vz
	+enYiSSP+POTe/XOvn7zkZAw==
X-Received: by 2002:a17:90b:39a5:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b98f6ad5d7mr2244892a91.37.1797612241724;
        Fri, 18 Dec 2026 08:44:01 -0800 (PST)
X-Received: by 2002:a17:90b:39a5:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b98f6ad5d7mr2244871a91.37.1797612241172;
        Fri, 18 Dec 2026 08:44:01 -0800 (PST)
Received: from [192.168.1.5] ([122.167.99.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a91253sm291875a91.10.2026.12.18.08.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:44:00 -0800 (PST)
Message-ID: <0c6da4c4-3957-4feb-8dce-ed2de3b571f9@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:13:53 +0530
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
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
 <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
 <a1537b4f-3a53-488c-aab9-79aa73dda595@oss.qualcomm.com>
Content-Language: en-US
From: Sriram Ramachandran <sriram.ramachandran@oss.qualcomm.com>
In-Reply-To: <a1537b4f-3a53-488c-aab9-79aa73dda595@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfXzi39R7iVqd0o
 zx70KL/eYp4fbzdNw6fP0PlEulMRQvZqxYMEw8qYI329zmi/wMfLZkL23/cYQRW+si+LBvN/67Y
 RvLg8t7J+CTJPwyCX862eA6ypMM1xQs=
X-Proofpoint-GUID: OA4alKHONkgu-Uio5fGjeqzT-CRaNE1x
X-Proofpoint-ORIG-GUID: OA4alKHONkgu-Uio5fGjeqzT-CRaNE1x
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2562d2 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=k2VTT+iQtd27DVfHp8YgzQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=G_ssCJIlbm_1mMCFyXgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfX2f8SrGxRqj6M
 k2CL3OLeIY3/pEZ8KsFMWY2lv6KfD01Ywfbg1smywoo8nwYMX2sd/K0EmhfEkXyI3O2LSYMf4cW
 g7tRfV+Hbqoh3ZxNfEilN0xcHkwH6l1101nwG6FQp5i7GmDPyiek471GUAfpyY+gv1RsXsq9w8f
 NinLjtvZVRrRivrxpRiq9I7znxdf9d7CvhQuKMiRjNB8tBrxf/B1/FvbV+ByGUyIG0N8P68CrdE
 dcAcf+O7jREiergvHtYDj57JiH0HTcVn70T8MId83kfH8xwKggcqY2IMVZJy/btBBpgvLLjo7pU
 Achsf7bqcoxCvIyy19L78J/a7Y37pBo/g7lRMnaRzYslYy8GHAz0S5B6LgNg36Ap35bVvORyzXS
 TGGHgbYVo4MstdqPK+mvERyqkKwn16f3kAhK1mIDTooz7beVTYUgU7O4f0yNHjilVt1L8HX12R2
 Jvj9abCCLpN6FDTZ51Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180066


On 18-12-2026 21:29, Jeff Johnson wrote:
> On 12/18/2026 3:38 AM, P Praneesh wrote:
>> +static void ath12k_core_dp_mlo_deinit(struct ath12k_hw_group *ag)
>> +{
>> +	struct ath12k_base *ab;
>> +	int i;
>> +
>> +	lockdep_assert_held(&ag->mutex);
>> +
>> +	for (i = ag->num_devices - 1; i >= 0; i--) {
>> +		ab = ag->ab[i];
> My review agent has a concern:
> core.c ath12k_core_dp_mlo_deinit() dereferences ag->ab[i] with no NULL guard
>
> ath12k_ab_to_dp() is literally return ab->dp; (core.h:1494) — a NULL ab is an
> immediate deref. That ag->ab[i] can be NULL is proven by the siblings in the
> same hw_group_start() call path: ath12k_core_send_cumac_config() guards if
> (!cab) continue; and ath12k_core_hw_group_stop() / the device-setup loop both
> guard if (!ab) continue;.
>
> If valid, my agent believes:
> ath12k_core_dp_mlo_init() (core.c:1156) has the identical unguarded
> ath12k_ab_to_dp(ag->ab[i]) deref. The fix should add if (!ab) continue; to
> both functions.

   Hi Jeff,

  My understanding is that all functions called in 
ath12k_core_hw_group_start() (including ath12k_core_send_cumac_config(), 
ath12k_core_dp_mlo_init(), and
  ath12k_core_dp_mlo_deinit())  do not require a NULL check for ag->ab[].

ath12k_core_hw_group_start() is only reached after 
ath12k_core_hw_group_start_ready() returns true, which checks 
ag->num_started == ag->num_devices.

Since a device can only be started after it has been assigned to the 
group (setting ag->ab[device_id]), this condition guarantees that all 
ag->ab[] slots are populated at that point.

The if (!cab) check as you have pointed as above in the second loop of 
ath12k_core_send_cumac_config() seems to be added as a defensive guard 
while coding,

but is not strictly required i believe.

Please let us know on your thoughts.
Thanks,
Sriram.R

