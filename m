Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992535;
	b=vPK2AEvW71snqGpeVpvvqVvEx47s2mZkbZ3HibTdxNrCDbT/RXqQYJ4+8Hc6UB96CT9q
	 HQhN06OOkHlKZOf0z+QaWr1etqvAiFv2owBgJMJsL863pk0M7dtVtDbqJ5MN0t7G/zBLb
	 /7EwypVWdcsheLSJSCc1W0K6pTEt5XoorYefDxbmeUtn7nMOocucA1misDrgHTr5LsUDD
	 vVXSi7ngvGXdTafcaCFcf/wAc/LWumf0+tHcGqmKGj3/U48+CGRPkf8S6WQmVoE9anhL4
	 WfZwG7SUlrbqY16UyUOyv/5aySM6qZgEwq03b1tv0isy63ZYHs4tSgtuleqqgOv1peQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=5H7/Fvjl+tfuHjPjglqWwE/CIL8OBvG7qlxA8tf9Xic=;
	b=IGX9fokf9iN5ShbFVa9YM+ly0b4r9i73RbF6kjSfGjCxpUc+y+kPSvaUt+/4/k7tdr79
	 agVGILAUVcnurczuRivulYdLZqHAzq3nGILm5G0vrky9f48v1DIIh4j3/YFQaQmwxAkPU
	 5LYSdWr7Dhvzht5Y2T3IdY6K4fwYz5t6EoD/+b2HEeQph17m//XnOxjAf2/q8HDQSNTV/
	 QXbZWyEpmz+/6vGCvq9xLHsH8WO80aiLU12UVYJPCCC6OU591opQzeqSPEUTxSXjlwK0r
	 0QlFw1rzLAsTgHCIQmhFORmhrkwBYvAswgJMHEk1W5Jsf3Zwj/WUyLSl53OUaTQ2N9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHk0z7Ku;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28E7606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 02:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHk0z7Ku
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so791513e0c.2
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:22:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797992533; cv=none;
        d=google.com; s=arc-20260327;
        b=Ko8f/acmgryf6OzWSmHzfv9ccCigDe+0LTuST+blU2z0KfInK74RGKNEteuYUGDQTX
         e6WFUhy6RnMHpgrP/DM7sEBbmwLTVOp1QUwe7oyBZCfof+nqvvVwQfQBTsw5amIqUPmz
         ubx+A9LtyP1Ro3WQDxXtYFS7AhpcviWzpv8pCxsLLWNzCzkBkhez+usMwvDSEIJTDPt+
         3HsPLPVd9KfW+DVFaLmvs2JxZEWVyzLmY3uy+HvIDeQCzF7+TOzPKNOTOZZ2sS5ujbMJ
         +XRuCjRe3dLNZacsyaro4Gb/IMyD6lfvaRn3aPuO8VbdyeLyDGzjvXbMINpLfJ3DlmZ8
         07qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5H7/Fvjl+tfuHjPjglqWwE/CIL8OBvG7qlxA8tf9Xic=;
        fh=Xzs17svg9aC0nQbEkyJJzK3sKNYam3v1vNLaxC9Ztg4=;
        b=P2U0fGzURGjEENdE4tShwh8dJBt0aJB9k5LfMwJf16TUBsxuxkK1334NRAsLMgiPtj
         8KhudwkGxvzrM6m3LH6nl3rUZ6nqqwA7skJokgTbaEEpD5iIDuqPxRgc5uq2c2aLKSx/
         59xyVWRHEzL56ss9wVCVkOI7DAirRDFaOE1MS9qu0G45OjFj5Ub89okn4wRUUruKiRH1
         jP3l8Hf753cZFQJC29BHgREAM5xlGPUdg1jsWXyl91KGxQkQxwR44qmBnMh202KXXF6v
         FVkFYNR8rwwKwQlcyDBeBAZICeSSwJh9gD4rPrQexF8TdRrKErb7VPl2OWckTYOkFo2P
         /j5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992533; x=1798597333; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5H7/Fvjl+tfuHjPjglqWwE/CIL8OBvG7qlxA8tf9Xic=;
        b=XHk0z7KuvncprQMwg3WohO+lrnYclB5X9Ae5bSWXghZoATHjaPdDEt/lArFRJIUjRJ
         pSFclFLMV7wuLeiz3gT76LVBA1tGzuKVsuG77K3RhAg9LlMM/xTg/9BX15P2ih9UVcls
         SBSxQAeIMBJJNt4C3riGz8DLwOUE07J+mBG4ct8DVe5HZMS8DAG6AQtWu/4gKF7P8F6f
         yrE3iZ1AJ1Q7fww/1CFvlcD1KOuNrEb/F/F2l0PEb95xN1+d/6956bETD+MaKeK8sW7I
         Wr11dQsvKHeCqngTaJrdAQ1UEdGGlcbv7l+xEMSgFOV1vTeH3mhj2WMOloJraOd/l6+5
         jeig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992533; x=1798597333;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5H7/Fvjl+tfuHjPjglqWwE/CIL8OBvG7qlxA8tf9Xic=;
        b=GsloTAYaMlXiVhD+YlLL7JXEVHaIqtOH/unUSLe7vvUCwmtWxXhTJjmeXLtpr0Tf+O
         oj9pxAN9Gk1k+kDzS465RYAxsfabKpVyZAFCHi8LZrgBQqmEuz0JXxdu8zcKel1XhD9B
         GaQgAL5imEbQ1xciG9OGEvTrJIF6qPDigFDxqWweQ1ioeLcORr5ycxGFc8Mf/z6zVfaA
         v7R30XKifxAFMUeHZ01Ay41qYqEwU5VOvrYwT/aNpX76dlUz2u7Ptf20AgX2LA1YKXW0
         8SBd1BtUNR5+LUHUKevggvr1W3eP18UdVBrexkrs16Vr8NmTmHP0SaWo/i8UE0Yy7Dy0
         5CUQ==
X-Gm-Message-State: AB4q+uE0zv3mZARXnZ+Q4uVdb8C8M5WUdHvyQHVnlMbbe9c2Yt0l91Ww
	yJ0P81tKnkB94w1Az4WgYdepHZqX68ALcVw78MzSJFAwdXi2yCgdV+MAhbl0/op/omO29cpGyBs
	jlzy+rRuXtY9VCucZKj395pvbAkRozes=
X-Gm-Gg: AZFdTZcmRySnZPZgeDP0oNpP3yfOpmRrJDQspY6ha9U4iPW7WqkXDNm7svQCMbYKaMz
	rgAEgpkgrTtdjOlTru0fNwpiRutrwH0uNjBtp0SnxxzvX30hSrNzLExFMHu+jPF1FOUGH3EWhb7
	xRRkpabEGkUP1Z2EGRTxqIVw7wd73ONZbwgrpIgINi+Rxt7A5tsQ5t6a+vnobA3Z31F63SXXKxJ
	pqWu1xTcgq5LAWBKJ9wAkG/sOOQfsqFRMcxow1CzaK1VZMjShUeaJ21R0sL6HZrg0DsY8D2/Tvl
	9zaRL4Zi7jM7j1hkb0jYuXLeSNg+BJYKa+OQ7BFNwJGHtehIs9Ot9QkY5wpSCse2M92C4UG6GK3
	tLsAmpUgpq+nf1EXyYL23NmAUqulv8Ld9i66fAatkV1HfReN6O7qZQ02r76rkuKzo8Llokh9vnB
	rPqwb9oQNuhiFTDcTYLQTvBmZeNODcJA3qfziE7KYjSStQGaphSa8MUVVikK+7
X-Received: by 2002:a05:6122:6602:b0:5f0:31ba:8f39 with SMTP id
 71dfb90a1353d-5f1f4bc0fb3mr1645767e0c.17.1797992533482; Tue, 22 Dec 2026
 18:22:13 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Tue, 22 Dec 2026 20:22:02 -0600
X-Gm-Features: Aa3M54rotSgK2XYi5rqdHb6_8Kek2PAHd3FqUy1Z0MiPS3MgEozTmBhc4bG5kZ4
Message-ID: <CAKobHXBh_V7AbbFSdTs5NvEepYZzr9M9ZfF8pekiAb=icotH=Q@mail.gmail.com>
Subject: ath11k/ath12k: which of my pending patches to look at first
To: Jeff Johnson <jjohnson@kernel.org>, Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jeff, Baochen, Rameshkumar,

Thanks for taking "wifi: ath11k: read a station's TX rate and
durations under base_lock", and to both of you for reviewing it.

I have sent a lot of patches since October, and about fifty of them
are still open in patchwork without a review. They come from bugs on
Arista access points that I run OpenWrt on (IPQ8074 with QCN9074,
IPQ6018, IPQ9574 with QCN9224). I know that is a pile, so in case it
helps, these are the ones that matter most, in the order I would look
at them. Baochen, Rameshkumar: a review of these, when you have time,
would help more than anything else.

1. wifi: ath12k: hold a freed REO queue buffer for a few seconds
   The hardware still writes a REO queue descriptor into the buffer up
   to 1.4 s after ath12k freed it, when a client leaves and joins
   again under load.
   https://lore.kernel.org/all/20261207-b235-reoq-v1-1-464bd0e2ff6a@gmail.com/

2. wifi: ath11k: don't enable uplink OFDMA or MU-MIMO on IPQ6018 APs
   With the linux-firmware build, an IPQ6018 AP stops transmitting,
   beacons included, for 0.6 to 0.9 s after a trigger frame that the
   station does not answer.
   https://lore.kernel.org/all/20261203-ath11k-ipq6018-ap-ul-mu-v1-1-5099c997afd5@gmail.com/

3. Channel switches, three patches:
   wifi: ath12k: stop every AP vdev before a channel switch starts them
   (no beacons after a switch with several AP vdevs on one QCN9274)
   https://lore.kernel.org/all/20261214-b4-ath12k-csa-stop-ap-vdevs-v1-1-d33eeffc1eba@gmail.com/
   wifi: ath11k: stop every vdev before starting them on a new channel
   (TX rates collapse after a switch on IPQ8074 until a radio restart)
   https://lore.kernel.org/all/20261029-ath11k-csa-stop-vdevs-v1-1-4f7c94422a66@gmail.com/
   wifi: ath11k: set the group keys again after a channel switch
   (group frames stay under the old key index, so a station that joins
   after the next group key rotation cannot read them)
   https://lore.kernel.org/all/20261129-b4-ath11k-csa-group-keys-v1-1-63fbdb792656@gmail.com/

4. Firmware recovery on ath12k, two series. They keep ath12k from
   using freed ring memory and NULL bank profiles while a recovery runs
   or after it fails.
   "wifi: ath12k: send no WMI command before the firmware is ready" and
   the three patches after it:
   https://lore.kernel.org/all/20261210-b4-ath12k-recovery-ce-rings-v1-1-013c29fd2719@gmail.com/
   "wifi: ath12k: do not put a bank profile after a failed recovery"
   and the patch after it:
   https://lore.kernel.org/all/20261210-b4-ath12k-failed-recovery-v1-1-397dbb30dd20@gmail.com/

5. The country after a firmware recovery, ath11k and ath12k. The access
   point chips come back in the firmware's default country.
   https://lore.kernel.org/all/20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com/
   https://lore.kernel.org/all/20261210-b4-ath12k-recovery-country-v1-1-ffca166da234@gmail.com/

Jeff, five more patches already have a Reviewed-by from Rameshkumar or
Loic, in case you would like to start with those:

   wifi: ath11k/ath12k: don't bit-reverse the firmware's PPE thresholds
   (two patches, Rameshkumar; they still carry the Assisted-by trailer
   he said is not needed, and I can resend them without it)
   https://lore.kernel.org/all/20261104-ath-ppe-thresholds-bit-order-v1-1-0f569106cbc4@gmail.com/
   wifi: ath11k/ath12k: simplify copying a peer's PPE thresholds, v2
   (two patches, Rameshkumar)
   https://lore.kernel.org/all/20261110-ath-peer-ppe-thres-loop-v2-1-fced87507920@gmail.com/
   wifi: ath10k: don't arm the scan timeout for a scan that did not
   start, v2 (Loic; resent on its own, so that it no longer waits for
   the two ath11k patches of my 5 November series)
   https://lore.kernel.org/all/20261222-b4-ath10k-scan-timeout-v2-1-fd2b443d0d0a@gmail.com/

The rest (monitor mode, noise floor, stats, warnings) can wait, and
please drop any of them you don't want. If it is easier, I can resend
any of them rebased on current ath-next, or split into smaller series.

Thanks,
Christopher
