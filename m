Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472111;
	b=ZHssbgAylw/hGphmz59jD/0Y9DRMWhzClGWfFNk7fWd3JgilZL0BGkX7L4lYGPEFTFXN
	 rTWO22AlFkdSPY8B12i2Kc5ZIZ+BO8psCSsMmCJgKsmcn8oVXLssslo8xlXY364h8Pr4o
	 CSwzpTVyYiiVKajQwfQUzhipxpVAyaMWXNW7KSMOFrlD2k68LeOT/XD2md3YQcGYyYpl9
	 uchD52vbsWkAN6t57ucYR7OqroLPUSZRGW9dE1KRASKTpII4qtw7TvF4IlJT5zxyOwlTD
	 WXSiP1xhpj/VPjxKAIslouTHMchbYGDNncb6Cd+O+XSXpf45LY3risU+4tg6ovi9BzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
	b=R01B6G2wVE19ADnvd69qo2AnBaEwkDkFHKBiVwUZYdTcAYxcBcyXqAmfpHBt13WXAoGL
	 MjeZJAAeSEnBgDDmJfSgUecsVMHFn1OUmrU3LVt4oSf+1GFZpC2aP+BAH08khZy99sQXC
	 QeHRWCNsARTEbUvKj9FWzAl5Am8o1onbst/E4hUA1jtZOhbCTfd7Wc73MWBtoQvEDKtHf
	 a1hKU4nfyuZ6WzWamMMStZdTYrRABsZ/K+2a99q1Iy/z2ErRMp0ic3zGl+3VsWTiAOmGN
	 1DUcll1sMZXhIMebpUloH+H9yD1BD/6WiVX/EOjICvPnuGObXMa7mudQ2ikgMKn1XKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URemRla9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0UZNgZ3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3C6606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 01:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URemRla9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0UZNgZ3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuDZb1917150
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 01:48:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=; b=UR
	emRla9gf94JWayUnegebjdtAHFpwS8N900iw91fCfQC09vqfvJJdeYTfTbH9MMur
	C0UlFRcvGf5HuaRnsyNNAsNhoB2qPkUEvoCu09qtX3k1QtvOIgmu2femytvV203c
	b/Au7DxyodTHu7Eo92Ip8ywux+ssQbUCUM2pgrmwsPWv7i2WmJtsOcl3kvSGnJFJ
	8O4sLmXRNhx24y9XpIKMgBupQTfeh/O0hIBba2K97TCaVIZ1h0MLwhXKTL2yxhnx
	OXgUfm+v9wrYQD+KjbbilBm4EFMejeddZMP49cq/1wHBAgIHIFHUz70nmneTgfJB
	mIHVDtSlFTBG5F9oJnJg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0krp6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 01:48:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so2143865ad.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797472108; x=1798076908; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
        b=Y0UZNgZ3FAlmQhRq9sl0AhkXxaIVqZPaCqPC3q7bIJyugRUsAvo0AQ+RgkNLtnh8oE
         DeniGYqgsrfWDM7jKpKYPNAZR3JSXZeGoZ2F/VJm79q1s9/aULJ8oq9Eksu+gdeZHh04
         StrftJf8u16FvmUDQnm8VCOgoqeiMCPSodtfD1gR2EHROMsqm9NVy70jEC65ULfWYY0C
         B/jjYU02RT7XA6rSetyU9WR0VTPKgNA0xlaPcLvxS7SEqhs5+7jlzfF3ZhcWJLA/gcWt
         uwhZt7P6tdk+h6TiSeRiBYNF+6MfkW55eeNlGGj4Aoex4MbEtq59wGL8f1S+pjnHKWJ0
         mWAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472108; x=1798076908;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
        b=xP0rPUlTgHWriJtpxkMZpE2Ih5eiBpo/gjpbC2YRh9Cm3UCSkYSh2NflFBD/NOT7tH
         bpFsWGxKH2xaVl3vrNqNv4jutZqd2wwpHMgJONknhAoLfrxT0erKEKFK5RB2ozQFdicJ
         H2VBKtKuEX/8yMQp+CwBNhlD8nlWUg3u9eH/Ml0YcxmGUkXb1IVY3TEw/A/KFnrtyjSH
         Odhg6hgr35RyAW2r9d7OOJNTc3JxpKBgLNFm2w69Dd7sQ/3bEwVpdIcr6mj8nTFqOLjD
         /sZZV0jOVOHErp5+VfQxUOVAVjV0hLAC8OJTlzgIxCYrcK+fP13kByJV91FfDcCaAycW
         7iSg==
X-Forwarded-Encrypted: i=1; AL+hErGQKhSNG7EVeLhiET66z6ZWp7dPpWYN7QFWimw+bZdwxCYx0+QZvNcOvc62OJRjcyOAPEkPY7HcOn3Wr9zIiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJbzQ/fcS6cPFRvpVjcVvMtFTKkRh4+mZMwI9X1oEz0pJKyEJ2
	H+qKCw2i3Z6nWoCt+Jtdh7i5zj6YglOmNEWkZTTczf5TH4n5Vn1A4Z5bRzGEXHN6N3aiWReSPIq
	k4phl523OoDel60l4PV6n5+PXRnDiWFMRecaQnx368RVXZjnxD7tHar4dMO/kS/4aHvqSow==
X-Gm-Gg: AZFdTZc7bDYTZm6r4jrQuejUpV3eFDcugswkjlHlVk9c/fbxSkmurDvF+zvuI3N+Hr+
	SfZqAPqfUjVSB4kyWpbl6yGuN7E7HZybc4pK9ywLJKVeKMt4dapvC+R11knnXFYY2gb16ITw3P8
	cXpxmZPfMv9/fSlw4rFgodg+5e6JpOscC/GP1//hgc3dmQW5qj5rj9NlO3H6WzSEuiWFaV+UOsb
	4vQNPRgD34+m+LwcMooRDlN46tE/FWW6HXKr+LvQXz6I7HfDzjqeXGnMN4y2j4UqcgkqxuMkOKJ
	QvSZGtuY0si8awArKVw9OJ9Kve6+s3NFBqi8k83cSNPrRBqM1kgcdaSe7cBMTNEQeW4oFpdzXGS
	tzAbiUHiE9uOxp2bt36esEkS+wR0yAiEXqYZt8zX3/yiJgQ==
X-Received: by 2002:a17:902:cf42:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f548b6bf78mr3290655ad.14.1797472108244;
        Wed, 16 Dec 2026 17:48:28 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f548b6bf78mr3290375ad.14.1797472107642;
        Wed, 16 Dec 2026 17:48:27 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm30856645ad.40.2026.12.16.17.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:48:27 -0800 (PST)
Message-ID: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
Date: Wed, 16 Dec 2026 17:48:27 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
In-Reply-To: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
References: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
X-Proofpoint-ORIG-GUID: q-MJ8HxnHR2h3N9Ubns_GQZF5h6dUemk
X-Proofpoint-GUID: q-MJ8HxnHR2h3N9Ubns_GQZF5h6dUemk
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b233f6d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=stkexhm8AAAA:8
 a=-qxZyfxt1s8mqnJsOpQA:9 a=1OuFwYUASf3TG4hYMiVC:22 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfX+d0jSaBd7vFK
 QsFJeYoeIfzbrJkM3JgieKfYEOXHKuplnR7SvjKLvG40sbNW+qthX8pBWcBS2aWvsXD9sLagwTu
 MSJeCB04KWZSdyatwl9W3BonfWtpD1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfX+0HKFhL1uLJH
 d5TnvNnuA/JVcROSDa86qcDjDLfMu82qeWS2mue6M6jd9JXAtMXOPYb9WEJmF2dD8HF2wI7bzE7
 8ZMzllhnEpzHD0b32WnMXWQAbi4zjC4UhTVZHTprGfwIygliMiHn3itkQGTtpZ5v+znRlNY11Eb
 QanXbdfTiOAk4Y2jw+ysDX7IRx5uctGvpi41UjrtkrMxvYWYBflVkH0B+6EpIu2v4O0S4VnlHE/
 MBG8S6Q0/V5xlz6fO3ib77JSmd72QKuViomQBuSXi/sFVqCmqZ3tFzuZoi5EoFI4M+ZBlyFFs23
 neSXNA0OzY9qTAPy9o/gb22ym/RJfg+pHMfdLi9yW8qaMpcFbJCLPJseJ5tu2zyCvGTHQKdgveY
 mSG5f/KIZEOFVHVlIGiblVUna5qGxVXJQkSLp2u56l1D+hSYpfTlnTjgPfwS2Z9Uv2wjBs8UnTT
 mZqqd+IbaEt1q0OF4Gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170006
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list


On 2026-12-16T10:43:09+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > that advertise radar_detect_widths with num_different_channels > 1,
> > even when a driver intentionally supports multi-channel operation
> > involving DFS (for example, DFS + non-DFS AP). This blocks
> > registration of such valid combinations.
> > 
>
> You make that sound like it should be obviously ("valid combinations")
> but I don't think it is.
>
> Cf ETSI EN 301 893 V2.2.1:
>
> 4.2.6.2.4 In-service monitoring
> 4.2.6.2.4.1 Definition
> In-service monitoring is the process by which an RLAN device monitors
> each operating channel for the presence of
> radar signals.
> 4.2.6.2.4.2 Limits
> In-service monitoring shall be used to monitor each operating channel.
> In-service monitoring shall start immediately after the RLAN device has
> started transmissions on a channel.
> During in-service monitoring, the RLAN device shall be capable of
> detecting any of the radar test signals that fall
> within the ranges given by table D.4 with a level above the radar
> detection threshold defined in table D.2.
> The RLAN device shall conform to the minimum detection probability
> associated with a given radar test signal as
> defined in table D.5.
>
> johannes
Thanks, "valid combinations" was too strong, and I will revise that wording.

The intended configuration has one channel requiring DFS and another
non-DFS channel; this is not intended to relax radar-detection requirements.
Clause 5.4.8.2.1.5(b) allows simultaneous transmissions on other operating
channels during the in-service monitoring test, but the applicable
radar-detection requirements still need to be met.

We will share radar-detection performance test results for this concurrent
configuration to address your concern.

