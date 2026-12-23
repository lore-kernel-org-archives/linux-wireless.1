Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009260;
	b=KmIFEMM290HhouRP38XNIfgdQcezkPrND29nmgv5CTwIFao2pvRUbkg+grG1JzrGSDah
	 STmYFdHiqb17/WT9pl5tEvK1GHuneeqHHESkVMJ5+9xsHc3WPJTbinZ7XSzQwUIKkw+a4
	 JeE7dc5c2lfrpbWFHZma8yzwfG5Q2AFV2kUu+qQ2rsfGuH9VgTSzYPuflNTEkJlXYRZdb
	 9LyV8sfU/82Zd9cWwIYzoSuA/i92jyrYeIUEVDxH0m8oYz9bRB+mMQvWYLnKlSNBuE3ET
	 IEoHYI5wp2+aGCVbbn2rL9vPLu9fNwFOLq4Ipon2iV/MUfKhVCeUMRPpM5qSHZ7YO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
	b=hTcN5Ieml3nW1AqqpN9w/TqSB4gWiSvhRVSw08S0vL4Z0nMUGb2mHiXvdxce1bgTE4A0
	 z0/xiE4ZW9XKfXspbDCRZ4webiyiRauh7T4m4cuUUInhylHk6Tu/XoiG8CX8BRMviA+Cx
	 DZ2igewnkGsu//amj+FXO6jlB0yojgPl1P5VHKErrrg9G2f/FZDrs4JeHrxpIK2lK/6Ux
	 1KVChoa7j78memTrmwV2YkDB7S5VWkHfKbAaS8RxJpD+gQ5EUNT5pGKqIM2NnepHEZevx
	 r9TtU9mZsvoWPKUbJraq4Y4Z87TXxV/kQZ425h5E0YwN7RJimxu8ltC7W+vvYt4kHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlG0d3ar;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJljOyXK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E594606A689
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E594606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlG0d3ar;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJljOyXK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41PJG1646412
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:00:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=; b=Il
	G0d3ar3rWllOaLHBsD53VLCjLOUwLY1LhS0leKHACkC+fpBBgxMBKh1wc/AjNkrK
	x/Hy/zvopvIaPo1gQOOMlomOYpiyrKX723MSwysUxne1fhOFJadRFnaoaD2/p54H
	R5fzFs/hRR9e/qB7FZb7Getg9pkfg+VWI4vitTIuojK7Yq4a5Isy0INaJ9c7OSEJ
	PHwZ3qnKxGIjIeHW2qojZOf2tNn28dPiECT45UE94WDZqA027SKprkP5UYvcc9t0
	ei5e5wEPzw0br/60Z9mgM61x9/LGZ0b9clQpch492meWK431xKwnr3x8zQLPjt7R
	C/huCKfbLm85j4lEoawg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww408n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:00:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso2193272a91.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009256; x=1798614056; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
        b=TJljOyXKIMUPvnKWh+1PNY1MCXGbX8gUGmGV32Ubpvc/iAcLC/KL/K9lpb+WiI4SAI
         0yCfrhYJYzOr4Km/KjHP+tezX/LvNAHFt7UCcnNl+B1NQxr9IgVix3pHKcjkT+OIm/3h
         fFsz04b29EIX+H1bmDL3XBEH5SocrcESE5i6UBnwEohpFpta/no0A9I1KbHFykoN0qJs
         P+Remu2fcag6Q0hKfCEHogQT4ZHknnW4hVFOZ+3nKUeCWPgUAKX4Gc5/2H9YVJSRrXiT
         mxB9ps4ymKMHJGs2SCaq+z5tAhzvIHWIyJTsxCpiwWqwqMu+BZUTGHD4CYoeAregicts
         +NUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009256; x=1798614056;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
        b=XPZcajwXFFr616rGPcmsW3D+rBh2rQ+ozibSmmiA4AHE3J9lxYs2s9scnHJV0qYz//
         IAo9zfKnHW5BXHCiuFgRPrwjEXImz2CRh/XuokYPkH6LNy8rhKMZOH6BKJv37nlOqHcU
         T+XMMjHxGCQ9CxdE1NF+J6urEEmTvXfUwnNsjKDKntbJydRFAdhsnDNuZUpH74wkxZ3O
         ju82dW3emX5O8E3eqAVZ3uaTlQhyYEZDtB3XF5psdvqTcbc9Pr1bR73Omq8GAZPnIxDs
         VzBfzsNxUJObQbStXLgs8zPpYDmefaVl8taaeCIbbpRqh0N1zYhvUhOlO1CjH70YEEWQ
         a/Lw==
X-Forwarded-Encrypted: i=1; AL+hErFfm1TlNaCBUrjBXjNTXt4OxczxvY5lMOeR28tN6CGm6M/1GEQdm6SZT7ARA19xvMdlAkTnqx3PwwNWobn1ZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIS2CNszilRgmsfyV/tFCOnF1TQSRew+X3u8K72MXCe+X0UgDo
	eR7PP/gvtMVRusLNHp5bMdhpynrbG/q5fEeXh2k20GSvjbjhT/w9ndJGwRgZRJsFVp0OaqB54G3
	3QNgkrmhDT1wpDcLbzUtMjVan0BEWBbv1vmq9BsPoUg1x7bcFehumOpzxeDJ3KDq8wR9QmQ==
X-Gm-Gg: AZFdTZcQPngguOebuaFXiDiqIKsn3ylnq7Bw/DNY0z4ZcGe5ZQmeVkGRh+yVzrGJuYr
	WyP2Ym7aTTKQqWKH/e+F8cUTmkYQpwNw/z9mbd5gHKBRrJsvbnCiIwg6hqO50LoHsOZbQdgJRoA
	dzEfX6u3kxbyTRSAVBGkL6veWnjWKeUtkms6rckfDRLCx0+vQF9HRBPLgeqoGhLrVQrgwHz3HhB
	zrvrD0DiwOs4aJ1j4dG96t7YfuGEP3nmcHJw1Y8Z8rpuEx5B1wpTAdczv8ciA4O3U8yI3A2TfmJ
	cPBVVCVtCe90B44m28iXXs5SVJkGemTEBV1dqRNM4WVQ9TbXobc0viJBKU9DSluKdqOvwwlAjNu
	+aHzPyW470Ua3POe3vOT8y3c4lrdudkmm7EQ6XfNxlQTbhg==
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr3668034a91.44.1798009255389;
        Tue, 22 Dec 2026 23:00:55 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr3667987a91.44.1798009254659;
        Tue, 22 Dec 2026 23:00:54 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm4091304a91.11.2026.12.22.23.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:00:53 -0800 (PST)
Message-ID: <6b2b71a5.5afebdd5.260d3b.8136@mx.google.com>
Date: Tue, 22 Dec 2026 23:00:53 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
In-Reply-To: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
References: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b71a8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=stkexhm8AAAA:8 a=9ixwO7orowKNaoYbMdkA:9 a=iS9zxrgQBfv6-_F4QbHw:22
 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-GUID: mEJvce-udI7-ls2Qe5Ilc-fFRC1u5RNj
X-Proofpoint-ORIG-GUID: mEJvce-udI7-ls2Qe5Ilc-fFRC1u5RNj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXyMZQy5n+EQ6f
 B+8vHNvlQtEXaTpt49rs8h4qoVcY8eSe8B/mN7FKGxLeP7O1IpmBmbDLbfkqR/T3zr/LSfiSplg
 B+VyyLNgdm8VrJM8et3WWFwiRq20VVM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX4cFSCklVh2G3
 Q/Th24sS13PgRXkDMwB/optr8czq3A+GwT+lqHNXopOCCRO2WCv7vGYDZ9l53JN3bW5opXY1+g0
 hO0FIJjeIuQV8hKrS4g4Up7KFBehSvlU7CHQyNTDYOgUAl+ELoZbw/iMCgdDUZ9BycUKtzrVkcK
 DnGnIBIXxpE/m3RVZ6u90pMrIoDkwwdA+kHRa9RtUSOjPKGapjbs8QQZkP4m8anIOrw+Uq+fYm/
 tf1LQkFfWtCdVZbmEHW0u2ULWJgMou0eOfGZcH83f66fnY2VXtq+G9K+16q9NyAV3aQdmuAD0EM
 a9Q7Lxq9YNOYBRrl67+kRiUiipL+80gYF5oQN+9IHPSUIX0ukgoteObQt3ir5TLp5D8afICy1RM
 msFGka4V84dWnP2PqhfPLgm5YRbbj4m4WQaa2QvZJhCoShxg2UHrFD6J3q5063usH5MH3nDhuX6
 tkl1NMVcqd8wCEXKYNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list


On 2026-12-17T01:48:27+00:00, Hangtian Zhu <hangtian.zhu@oss.qualcomm.com> wrote:
> On 2026-12-16T10:43:09+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> > On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> > > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > > that advertise radar_detect_widths with num_different_channels > 1,
> > > even when a driver intentionally supports multi-channel operation
> > > involving DFS (for example, DFS + non-DFS AP). This blocks
> > > registration of such valid combinations.
> > > 
> >
> > You make that sound like it should be obviously ("valid combinations")
> > but I don't think it is.
> >
> > Cf ETSI EN 301 893 V2.2.1:
> >
> > 4.2.6.2.4 In-service monitoring
> > 4.2.6.2.4.1 Definition
> > In-service monitoring is the process by which an RLAN device monitors
> > each operating channel for the presence of
> > radar signals.
> > 4.2.6.2.4.2 Limits
> > In-service monitoring shall be used to monitor each operating channel.
> > In-service monitoring shall start immediately after the RLAN device has
> > started transmissions on a channel.
> > During in-service monitoring, the RLAN device shall be capable of
> > detecting any of the radar test signals that fall
> > within the ranges given by table D.4 with a level above the radar
> > detection threshold defined in table D.2.
> > The RLAN device shall conform to the minimum detection probability
> > associated with a given radar test signal as
> > defined in table D.5.
> >
> > johannes
> Thanks, "valid combinations" was too strong, and I will revise that wording.
>
> The intended configuration has one channel requiring DFS and another
> non-DFS channel; this is not intended to relax radar-detection requirements.
> Clause 5.4.8.2.1.5(b) allows simultaneous transmissions on other operating
> channels during the in-service monitoring test, but the applicable
> radar-detection requirements still need to be met.
>
> We will share radar-detection performance test results for this concurrent
> configuration to address your concern.
Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
Setup: DFS AP on channel 100 (20 MHz) with UDP downlink targeting ~30%
channel loading; non-DFS AP on channel 1 with continuous STA-to-AP ping.

Radar: ETSI EN 301 893 V2.1.1 Reference (1 us pulses, 700 pulses/s, 18
pulses per burst). Generator output: -15 dBm; estimated DUT input: -62 dBm.

Result: 20/20 radar detections. Channel 1 ping continued in every trial.

