Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957001;
	b=4XU3jncV+3RJOUkUz0HkmO3ZtIS/mGI+lmrUfQ+rn7lcg/5Jp8iKK4q1eSFTSgPqog2x
	 z1kFYnWYtxwEAiU+EtvJqw1KsfBr+oCTcrPlX2QJTCkqrqtvzx9a1EQzYZaORy8AfYSR9
	 t0u+k6TzkGqVQMuN+gum0cviZXixiSFoDMr9tEJSFzadyuK/+9Is4UGTPQViXDs+Ml1ni
	 ucH44ib4BctkXIeUoa9ihvPDXFxC8z8vkMgvrISa3ZtzUG2OOV9gF68S3pcL93NYGEzo6
	 pgJ7A3mSaMxDQ1C9JnOWZNZrATmxEcUAHRRQj9ZT4iAtXYQ6MNFpdlF5iSgRlUcPceg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=;
	b=F292I0aJxCXEUmMQQR/kiDhOpbRxD0vU3ZvhS/wZx6gZmy8mtxmWBDxBQnuDv5+P7xvR
	 XSTTi8/vS535BCxoy3SSMqGU77yuqAgyqVUxM3eu4KerbAsgvxeFcNKfqzO8mIpOvAvH8
	 xDJktrtB0HHzJYTYDp/KmWM1exlYPS4MMh/Xs12TIv0jaXN4/KVSs48MUEn1cwB7aR0eK
	 LQgEJC4BxbR5VCcRlsoSvJu3vWUFvQCnZrXPGuDwWGEUU7YwqcgS3/DBzPi2vLepflTm2
	 l7C//lAnBq42IPhY2CjBeyDqebgB9M3TPnyaw2R2/y0J+Zr29SzFxxGPqpM5kRzlUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Llr/YWb9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="J/1/AmyO";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2742A606A31D
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 02:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2742A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Llr/YWb9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J/1/AmyO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BALsJL92667640
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 02:43:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=; b=Llr/YWb9PpLMUxLT
	gW5BW1RoeVyI7iMhAi8POCu5R0AdORTg4jsh6NWqRMw8ZPlf5aW3LxlrOhn5382A
	IREwl13WAkO0QkrK5vx0smLq8DwF/083/8QFmpIGNKk/SEe/VuC0XOP7nO4nsplR
	h61F3+We65ojX+kzQ2vSSG3e1GggsdkZ3V7kWFjkomfRqbAb39Era/ZQ7qqqLnWL
	o4r9jFbsIYB5AkyWo1kNouWbRMf8F0Iwj641kkh4lRt467kdH3coNUys1whA4qgP
	0hIciUXanIscZGFWBYKD69wRyB36wWnCsisd1LTUGvElIvhq0qQQJuBjZeOf68kv
	G3uwqw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s40x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 02:43:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso487115eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 18:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796957000; x=1797561800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=;
        b=J/1/AmyO3s0m3Hy970IOj81abgqffH7dOoXWWYGo+hLj6qR/NFL3WjUr01xkxHoqaK
         ZyKb/cXLlsIRA6dR2dEVuHE4d1lBsyAnG2An8522Q+iqdDJjrfGnqziRawNeiTaZ6q7c
         f4BQ0KI6pQicoDU3fc0+9XHwdUNIKXjdhj53fL+/XrGbeEHiWB+cwuL5ro5dETpjrwzi
         TSQGezWaaoU+xe2u8o27U3yqDdsBzvGlC24gMACdwb/51jDi3UOb3h/lUKrxoseZVhWF
         E26ZVfB+5+tqn2asQhia3LMQp5sQ7In4GEJst4bqOVwTPpON56uu15qCP+1BwPX4/akD
         BztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957000; x=1797561800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=;
        b=FcJgaSpRaCo1TQki9su9Gh3E8UU0SZPfi4iC+umTLzkzhnoAA0s0yIYa6xKnHChTL3
         W60Ts500m3cQd5O98NzAC2s7FpqFJFcHTz2OWVc+ibVvNwoIwsEb+/JA8DTPdffbWZjK
         3mj3AR4ivgzEgfv9d94luU50d92pKeVpvIVEUbaG7Qqr/rxVH6niJIKKzlv5Ygmd+Ml0
         A3B390DmB+S9akGj4uNZ0pGs046zKlKwGvOQPOiYWEzFD9xk6RKGvgWgJRJ2avZJOahg
         9SOHaAgXVOxmpuVpMcR587PFFqkZ+b1k2YsEjvt+6/U9xFih1O5rZPx9jar7F4tcUnU8
         dStQ==
X-Forwarded-Encrypted: i=1; AL+hErG9+ZQ+eW78GURiuUCYZYHmTkD3zRAizpk4ZjNWyN7pg0BrsBc+qQWDodrw2fOrJA9mbadikq84KWcbEnzPnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPHSX/85TU36ILg/M6A+tZDEAOLMp7ybmFeEYCxWpSBx65VWnq
	7SaaGAuvbiWE1xKS9B45AXcRd6bF8rPV2GlnG+ZkFHxAjh1CD9sd7FOScZzZNcGF7kWRayBeNEd
	nBRGssa3017QgAf5RcH2vQYKFKSuwv/6OSNmgIBuPt7VI+o+LkmGPLZoROKW7WD9iCofdrQ==
X-Gm-Gg: AZFdTZdP/falQXPKCeDmuJOU8MCY0SBs+EFr6tKMnu5Js6nPE87E7b6rPxBQ5l8oiez
	CIeWgXvvmb+Xwa2RcYBXFdDvErqmg+OmvsdnfKOCTnFfvUl89cKX8ItiCu6V0BviKJqnrEuJbGd
	26U+X3PiZwmv0D6EcfRLj0n29bjFb0wgUebFWjkfZXE6N/Qm/FQQeTGlYuapThVsIRwHHm/g6mt
	+UMEEkTRCAUOSboH3EbtzflHoDo4394ONgVUTLQs4cvvNIsQOPCwEAseYePJiRdKhcy9gLWyruh
	bp+qpdaLs4XmJGo9L8P/lYk9FqkUCaOSipbNJ9ECJfjRwuTMSloUogP2FrWURFAaGVzEUWvgi0r
	zv+FP7YX5JrYZCPO2xKpHUQdfAMGZpj7wt9HTdvNA4+OFD8Sbj/y4NthMg2omcmqXsCqQcNgETz
	FkOeAUdAyMJh8FdY5CrTCS/65+740m981Eqd06yGk=
X-Received: by 2002:a05:7300:6d05:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389e36df016mr1040740eec.39.1796956999500;
        Thu, 10 Dec 2026 18:43:19 -0800 (PST)
X-Received: by 2002:a05:7300:6d05:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389e36df016mr1040720eec.39.1796956998873;
        Thu, 10 Dec 2026 18:43:18 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm744305c88.5.2026.12.10.18.43.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:43:18 -0800 (PST)
Message-ID: <48e4ca65-0338-470f-bab5-aaf38d8c2313@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:43:17 -0800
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
Subject: Re: [PATCH] wifi: ath11k: read a station's TX rate under base_lock
To: Christopher Griffin <christophergriffin05@gmail.com>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
References: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
 <a346e622-8fe9-4912-9ded-b531b1bdc82e@oss.qualcomm.com>
 <f7ecb009-4c95-4ef2-b569-3b2069298c41@oss.qualcomm.com>
 <243aa8d2-ca32-4827-8675-70be02b653d9@oss.qualcomm.com>
 <CAKobHXA957LGe7d7+NdXrXWNYrF-7rs7WUx_YVS4Ft4q4kq9rg@mail.gmail.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <CAKobHXA957LGe7d7+NdXrXWNYrF-7rs7WUx_YVS4Ft4q4kq9rg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX8I9ipyS088Ii
 HinD35FHJmxOA9lKOphNsXqb0vtYZPBmy/WMfyDE+an6UhsO3vI5iYC9MsoUCaPde5GuUWk2gYZ
 7RCQMYK0nQLAgVzbDdSijefxITwWqqxRUN2rHVnQyIFJMqoWj/dYim7i3YK8t6oyw3s3dqNu2bf
 gG5lkIeiRrU4IH+3s6L80RsE1uHkE0uzkSV6//5kM0vMC8BeVhXBmZmSEDbfJboG8HYNFXjmMms
 qoSXP2nek3TheQwwJQEBvGLxrMxhU7mXTIkMf4xwci4cYdNMZgtW6YOwOPlY/NfevMmhF6ieDB0
 fkBzJQnys8VYcNWNWunnt0rtsAK/1Ru22ifH5yeNMbs3H4mvh2x0WX9OQGRFeXi0/yjXmZ8QhJR
 UOZAWJp2f6JXBASgWfBHWD4ZKabgOAIQdoJG7qZzEwMJzwKPcfIifreSk7O/r5kI/GHcnKHh3vQ
 6Iz1z/UDxN+OZWlDd9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX9oq28PbxbVY7
 YD318mCP+LRxFN+moRh/6EjofU0Ux8B82qF7E49l2rCWiojsBgSDWoEd8UYpRh2tneJL2Avs7va
 rT40TVsd47z5IEQxVwL6xKe2fOd5vYQ=
X-Proofpoint-ORIG-GUID: i5ZtAUQ8fW0V1FQ9hFkMWVrO1YAUDAgq
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b6348 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=JGspk-YLWA_CqQjU9p0A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: i5ZtAUQ8fW0V1FQ9hFkMWVrO1YAUDAgq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110010

On 11/16/2026 10:57 PM, Christopher Griffin wrote:
> On 11/16/2026 7:51 AM, Jeff Johnson wrote:
>> Please check:
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=9d8c2294a34e5ec38b674a8a1a5223522cfe3842
> 
> Looks good to me, thanks. Reading rx_duration and tx_duration in the
> same critical section as the txrate copy is right, and the filled bits
> set after the unlock are fine.
> 
> Two notes on the commit as it stands:
> 
> - The Tested-on tags are from v1. The two added reads are reviewed
>   only, not run on the boards. I can run the pending version on the
>   IPQ8074, QCN9074 and IPQ6018 units if you want that before it goes
>   to ath-next.

not needed. you tested your patch, and the update should not change the result.

> 
> - The sentence saying the change and the message were written with an
>   AI coding assistant is no longer in the changelog. I'm fine either
>   way, I only mention it in case that was not intended.

It was intended. Current consensus appears to be that discussion of coding
agents belongs in the cover letter or "below the cut", not in the git history.

> 
> Thanks to Baochen and Rameshkumar for the reviews.
> 
> Christopher

