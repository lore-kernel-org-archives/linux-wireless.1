Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545925;
	b=sTSW7pKtWQnjdVHndQ4iVCeGiCsDPTzbI6UA3XiWKvh2yt8yHjg+tf8HJH0jRt0GuSVe
	 UIHFlKHP7T+Sd5bJSg3UbzPgS41ZKuc8CXjqaSFrKCr3qjuO8exGHuMq9MWZqSOrN5YcL
	 Q0refC3mIGUPD5uUzLo5/LG1EAcAo04DIF6L9mkVPVx3za62SUMrHCIsITDq6kedZ530h
	 ZVw5ZWrPslBduavT4o71abIUgNEZc+eRDGuf5YNZcRj/t2JLg/ZlPttZ5D+4AI7Gk8P71
	 geI34pfJbmTSH0V1O48m2n+QqaybdV+ksPsIdzsGdJN3a4N9ZftRefQ46fGkKcDE9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=skNUS6K9wsWirGG1oSb5swo7O3ifkyXZjSIq/nOFAOA=;
	b=yGrDezUflMzBc5SGRMsSaAQZHpQOhSfQ5WSzvUd7jEeRE73OT0rkBPCXcFf5q6sexrRG
	 V9LQ5AgXfffUuAZJw4z5lhHUq8CZcfrf4kL330KU3blgN+V7jV/PdXnJGFDdk9bEvxxJe
	 hPRe3FMWaFMN0ydhKTAf0c3yaFbSBO7cmh2DRpBNmi8izoOzhh0bnaLgH/Cp71mGHn6ik
	 4HL4kQ+ICyUTY4B5iWRtvXZrj/W45+IPT6av2uXwGiXbtEXcTrK9DDqnVEOFOJJyMoMhG
	 gQQL4yZZcnDn09U6LgkIyuFuxGad6sQhOyD3N+sXOs80zOX9uRbo1QlWahTDzN5YFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5byZMGJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXp+bO9Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FFE606A329
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FFE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5byZMGJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXp+bO9Y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHLown0524851
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:18:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=skNUS6K9wsWirGG1oSb5swo7
	O3ifkyXZjSIq/nOFAOA=; b=S5byZMGJzmjjLUOF0hJTKa26F3SQyNoU433aM+AW
	LlXjXhWCf60OMB+o1iyEkAbhkB9R6PT92DznoFXLb4ECcH3mPMHkHguDhRvGLEOX
	WHiSrft9N1NC3PqKmrpwBj17IyccElinj7kUZqfDpruhp8gaJvkofrPO4C/zoRtW
	RC7vVfBoLb/1eXazV2/9wIWtX16m5cu8L/pjL9mTfCAOX2fWMx8B864Ebdw/lw+H
	5zY4CfbjN8XPiCkNhNTjS38wJQsnJnRkgdyPzzHetOUVwd+CfuLqNzUBSIJL5MAz
	wdn6GH6wr5t1AvdyMz/fHeOfza03xy0x+lKzLdn8CDWNoQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ykq2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 22:18:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95041ca2e02so29784285a.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 14:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797545923; x=1798150723; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skNUS6K9wsWirGG1oSb5swo7O3ifkyXZjSIq/nOFAOA=;
        b=bXp+bO9YXTPjBBfydmIPu/MeA1vTt52Svjx13m5LtXr/utBCgbztplRlHKoi8D54Zx
         1sJbdmrkOnvGJgsoCwO+apGz74No7Z9QfB1MMNwrGEsaZND2aa/Zi1TQdRzyTjXJt+vL
         05uIQ34/YCnpUvTs54Vc0nekkGICbDV1zMwJiPSCGetkrBejREQmwUfvh2JM75p8lbah
         eqN3Uzz/TV8CypXB9jTRoiZb+dGGfLmyTj1zt5jdhLwJUPkOghPS205/6aVCM2ESoetk
         PHxibiEmQf4K5YxHbqQ4SDADq/+Vg0bVBZZ6RgwLymQrtKV2dXEi0sNYVzbcG2n2syDW
         +CTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545923; x=1798150723;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skNUS6K9wsWirGG1oSb5swo7O3ifkyXZjSIq/nOFAOA=;
        b=D9MQo/4+s1wydNXGHLv9n464D2Y25elgeAQy78gryasunnLQpcgc/XMnrzoJXe1N+9
         V6LbJhABpJYahc1cPsDVEFHII55j4NbjHc54JxUb/GE4E4HDmhQhruB8wOX3h8d/vuNn
         /h4bKt3nhUHkSRXRv+6TwPDCGfSVOAL/uUmh3L/3son7Ra2rrdTwtoyaZDkVh41q6SwX
         J0regHs4REk7kAVluMOaIRiDUdVoYwwebG5Qk2lBG4PqWLMBYv4LWBPu1e6dWDTbQ+Cx
         r7g9E65Ozy3AdUGt/iCKk0D7yxE1/MLtIspCHGHvdjsyGjW+W7ZZCkAwEibloADNwLIt
         R1bA==
X-Forwarded-Encrypted: i=1; AL+hErGpxUw5d5wN5Hd9eh3Fb+thHr8hHbwZj0tS7blxzUmZWuE3aXEeY7G/4nroN3royGDs84EYOP1SRgw3bgZbFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ1UOq7Ne3Bpi/ixYJ1FCK3VLBxnAdL0MseZO2urChv0FuZjij
	NIw651uVFfVKL2sAtQRgKMdpKPfBclaPzdcfzMRj0+KixRD3NQW0DCEwWxqSL6gf+jl19dEnQjg
	/CYR/Ktsky5wr+GDZ8zE440xJzSKg1/Da46Zqihe8FcG1eBvzchGS4Ta5D75xiQ8lHeZSyw==
X-Gm-Gg: AZFdTZftONJRW6JCn0PQ0twlcWePBWCuWeE4yJvtGCMmzJSvb396wrXo+TsQznd5nJG
	WXGUDznRXsMmo5lM2UUjyklljkDrAlRjDQ/96emLR6V41OxLY97HOuwPH39UoxgSH/nDSA1bv1G
	tb3z5eiG//F48FobX+jXyN2J4UPl8IWhXAjYtRYNoluc7sYSsexku0qIE5HgFE9mrYVRjl38jXV
	+NMMsTCfXLq400gcGN86+pj+E3ErJLNXVKlzReqZBl2uETBhJFs+487ii813ip7mq9kNeDuLEFm
	DnuSly3X8Itv4aDnNq5ZswkO2hZkHG9B1Z2hWIYzXCXkcFJxSDQMq+hSTe/tthxUYGqV5md5VX4
	SnXSlWxO20RtQGnPH/ZGBEvqm8ASyIKRbimdpN93BkLisUgQGZq5DJ4BxqLcZ6hlAwXj5C10CYy
	yGXD1mhcxkWFqAXkYVgL97194tMW5nhFAfVvml9x+hmTXwURQYtZkxRZjlZJEDCPJhCzNnkdnU
X-Received: by 2002:a05:620a:44d1:b0:949:5872:be1b with SMTP id af79cd13be357-94f126ca7a7mr588956085a.39.1797545923229;
        Thu, 17 Dec 2026 14:18:43 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:949:5872:be1b with SMTP id af79cd13be357-94f126ca7a7mr588950385a.39.1797545922700;
        Thu, 17 Dec 2026 14:18:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ba249cbad8sm14868431fa.3.2026.12.17.14.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:18:40 -0800 (PST)
Date: Fri, 18 Dec 2026 00:18:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
Cc: Josh Boyer <jwboyer@kernel.org>,
        "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
        "Grumbach, Emmanuel" <emmanuel.grumbach@intel.com>,
        "Dreyfuss, Haim" <haim.dreyfuss@intel.com>,
        "Damary, Guy" <guy.damary@intel.com>,
        "kyle@infradead.org" <kyle@infradead.org>,
        "Hutchings, Ben" <ben@decadent.org.uk>,
        Linux Wireless <linux-wireless@vger.kernel.org>
Subject: Re: iwlwifi firmware update 2026-12-17
Message-ID: <qqq2xwr225d2bclitkcgoch7qfei37dhr5uairw4qtehncf5s7@l4o674aiahdl>
References: <DS4PR11MB675443590D4CC845A7A04C3851A35D2@DS4PR11MB675443.namprd11.prod.outlook.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DS4PR11MB675443590D4CC845A7A04C3851A35D2@DS4PR11MB675443.namprd11.prod.outlook.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b245fc4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=p0WdMEafAAAA:8 a=BgUj3acxQKnyfEhIQmMA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX4vOUfSGSTWUA
 ktBBkRZnA8iaLME7i8cGEjhdX25AaGN39uwpzSOuRgo+sJZTm2M5vOLXI2CHLuKhS1qmJ8RTvXy
 r360G9sAB+pMEZfGtFdGmq4/LGJWGtg=
X-Proofpoint-ORIG-GUID: 16lumgLlzXtFVDwPxYAev5R5BsRTtuAb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4OCBTYWx0ZWRfX/5NU9QQAEscd
 OoADQROx8sGvQR0MCnbXitzAjTkZcFfcyPe0YCpPr2idExAf9UkoSsFnvmrlXP7qhcNMV4VZjkV
 gM/J/vmfcg/OZqAwn1f7pdgSZkSdS5hCiVukhOHGFsRGt3tJo8hBg1PQUG+hRWOX9Dj14WoZUSN
 J9uCZ8DYvt9aX1YP6Y0++W0pMq6mZefCM2GsXZxdNe2mjkU7/kQehf4gLB0JUZDl5tMCzrqA7Ry
 zwqM3M7ajp64kc1UlNuCC5WV4/8Z24TSPMT01VSaGCbvi09RhAtMVCE4lMJJq+95JCoSe+MIprN
 YiCNAVJ3QhrKZQbbGBEPwBr/ed9jwVn0qI8q1jvQiUKP0twSNt2kzzIKpeZ75bojDP9BSWE88b/
 x70ZxyJhTAT1CDt0KFDg5HR8RFVGqnM4QfuI+GGELJM8dKDKo4etIxHiz6jC9QrxSF1Bw85VCqi
 FO00AOHaNZEddbR16QQ==
X-Proofpoint-GUID: 16lumgLlzXtFVDwPxYAev5R5BsRTtuAb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170088

On Thu, Dec 17, 2026 at 04:34:14PM +0000, Korenblit, Miriam Rachel wrote:
> The following changes since commit 1dbd188c9fe73f17fb5666b0bcdfddd41379686d:
> 
>   Merge branch 'amlogic-s4-vdec' into 'main' (2026-12-17 02:32:17 +0000)
> 
> are available in the Git repository at:
> 
>   http://git.kernel.org/pub/scm/linux/kernel/git/iwlwifi/linux-firmware.git tags/iwlwifi-fw-2026-12-17
> 
> for you to fetch changes up to 5f8f071911125b5c99d2d55bafbaa5e35a46b754:
> 
>   iwlwifi: add Bz/Sc FW for core24.100-32 release (2026-12-17 18:28:09 +0200)
> 
> ----------------------------------------------------------------
> iwlwifi-firmware: Release core 24.100
> 
> Relase core24.100 and update some of the 24.90 images
> 
> ----------------------------------------------------------------
> Miri Korenblit (4):
>       iwlwifi: add Bz/Sc FW for core24.90-45713 release
>       iwlwifi: update ty/So/Ma firmwares for core24.100-32 release
>       iwlwifi: Add Hr/Gf firmware for core24.100-32 release
>       iwlwifi: add Bz/Sc FW for core24.100-32 release

Thanks, merged and pushed out:

https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1471

-- 
With best wishes
Dmitry
