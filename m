Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766222;
	b=LF7h2m4YvxezqvnfcqsIUecIRP7gT2MwBvbFTPa4XodbZ/71rcRFOBnvVIF6kjPr6mrn
	 PtUO/ohZA9jrqOt4EptDs7qDZa41qh4YfHkx9yKHewsJC+1nt8U4JNlWzwOmh8oR7srkI
	 lOHWd+yYLyDd56Fe63KSO2RzdxXkgXPH8GdS6OFnIWJjIBdUglRgl9igDF5RJ8bsaprkH
	 P5oVPLl3LuElCvSZSOA383lOOKufYmIntCsqiG4fOt/nNJ7CXMvjV72jsS4OJZlhRkmCr
	 29nwByVvciN1k26/MnlBuu2XU6aIR5LAqWSLhHUfvJ+YEqZxBh4+1bJNsl/FMYCR7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=;
	b=J4Rf+lN6925fZG6VppIi+qK6fVJJ+8ehmQTkvMYuWGY002zj0nH89xOHTJkHhCykc6Uo
	 Ff2iNk9EblvYgkEGTYrZkHLZM/DiS+rRF5v/Mvvzn4ecxq3ynPSETmeaVb3qg8ozeKndm
	 rbOgiV0cp7OX8CjFR6gRkX0rML3fqU/Z53PRLO0v4kG40HLQfNDVgocHHxUw52LC+bMof
	 luXHkRzoCfXEZ9sUkgdZdeMpkJJpcP4y7jsIGOh0KEyv+8BxhaFPLfypVHpzyrb8E0Jrf
	 2xdq7LfqDT5PRHyllKGamUxfqfAvxw+OV0d+BmO9lPbj3UB/4AeHk5lomM+rl1Naccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFzwXK7t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nob0FPyb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C31606A31D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 21:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFzwXK7t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nob0FPyb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkCRl026523
	for <linux-wireless@vger.kernel.org>; Tue, 8 Dec 2026 21:43:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=; b=NFzwXK7tS1DeUd/Q
	9rq67TXIxym46m155w2auMuzgmLgA5i2wsuMfnc7Tqorv8T66gfyV8NX8E3ox2Wb
	TX3NtTBylXtfRASHLqGqjm9lNB6R0Ca4OgvDahb8gmj68gXXF35yAszBHDpFYZkj
	XVd5hPTRwH71zoq+B8OQWb8HOe3wUwVHwdXR7PtqO7EMU+bcEn8SNCqrQ6KIDVx0
	mkNBPAcwbykraW+SyHVQ48y0ad5DHsVtatJge0ErbQuxcVWq7mfv6bVty0E8TVvD
	wTWsnhOrSyZgRXN7LtiGVHtnoRvBtKNGL2mJgxXjap7dGxEj6NfBNTvdsPy1gdl7
	9Gmxkg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer8bn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 21:43:41 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so207797eec.0
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 13:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796766220; x=1797371020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=;
        b=Nob0FPybxTOcIbBx4jhUjldEkizZ9+uKfdlUX2dXF0q5L5r7JzMtONWIVqt/LojZLl
         KdVshgx1NjdLhutq59XI7cYDsv+Cfz5QYledo96hGyiv394C9GTvoRnWc+cHVv/rfxQC
         McXmL9kjz2Ah4c8scWv5RqGLeQsvABPzNJQ7FyfZhkwchZ2mJ0Kq2elKyaHX784NXmya
         vnPeHoof9vK0BHiczFblzmSIG9dFrfsDmSwp3QxOECX6mnHMu9tqNXqqGCAvoxrhL4Fw
         y+MjYPpCDXFNziidvusnyMYj0om+euEeZseq2/XBZK2xvX8YSixgZMWyrMQB3Q+rY3Ky
         8K/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766220; x=1797371020;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=;
        b=YvAJibcSASCsrXBwQM3iiEjQM1ZuLLhLNLuYR/wcQ5KlZPnLDQpuihQEBbuWSpvGlC
         96GGG8/UDaUHV1Dgn9pRdSgVDy5hJPgzGieDPThcC4cwJWp0f9VAT/8oKQRoCKJ2qkN9
         JKyF4NkpvI1R+G3LAR+8LDPbK9zKXIOOA6xjfFGL60MMXPPniH6VXiZL1GOHqZj4b0zm
         JDBH1zIfcs9d0QxF5hBUcEZyfc3iFU7Bu1lI7fnwKk9SJbaB+S8dJ4SLDT07LKvxEaOY
         GqNt5m6t+e5TM336wJRTlEHLRqwQWLUQMvREaDX4D0ce0sC56grJtusEHFYvpXEs04Mc
         YNXw==
X-Gm-Message-State: AB4q+uFLv35tUTBNJ2C6DmRDIDBoH2vcBNVP/6ufbfuETYCw+0PC2vO+
	kw4S5cZ+Qpibu4v+P/Em9GGkb6Vb47CyvhLqII3qtEHZpANcGXI+ozVwXWccjncIPu3Fz9ONeyx
	4yUQAC/GZ3pcYOdeVCutdcRqvOy/t78Si2BnFs/00zFiA/w8YkdVMgXrKHU4lrOgoQnFiLxL9J+
	Fszw==
X-Gm-Gg: AZFdTZfmHhEv/S/eBEOFzakM1j4ZKnBHkC7WJAph5q9kUJGqgbIDnV09kO5Nj6DlICG
	T5iGH6AWoZ6qOMuNUl0rTSsu9wNQjqeQOrq4cAokrFbsIO/EljMePrG2eKz32B0w4a+pHYOQvsS
	QjADfpjXlfb9eOE/tVHpD12WDDP8fzk0Ipuf7GPkXnI5Fd/dprQx1JF/q31AleRHuvfA+1Q0Hai
	BrbnSJfq+QTOU1RgzNhGqHiRGYCWNM5YPphD+HTrK6ge+wadJ+n6GXp8SB5zgffKPsmsM75S3u8
	0pTUGiygq4OqRY8qYOlgg1cG1ELW52sjHNasY2p10GnI0ixYocLauxGfZC+xwBDMQ8vh5HYWHI+
	xSWdpAGH+pR48Nx2Z2kTHXyWa9D4BreXVLXrj74kFGNPDpf7j+65xuNtggLaRA8QNuZQLerbKlb
	kSA4soodN8vViC0H3bJlX+hh7xvSI=
X-Received: by 2002:a05:7300:7f26:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389bc32a39fmr639463eec.11.1796766220353;
        Tue, 08 Dec 2026 13:43:40 -0800 (PST)
X-Received: by 2002:a05:7300:7f26:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389bc32a39fmr639444eec.11.1796766219613;
        Tue, 08 Dec 2026 13:43:39 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm621688eec.19.2026.12.08.13.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:43:39 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Subject: Re: [PATCH ath-next 00/10] wifi: ath12k: Prepare ath12k driver for
 Wi-Fi 8 Control path Changes
Message-Id: <179676621881.749989.6780852072470587948.b4-ty@b4>
Date: Tue, 08 Dec 2026 13:43:38 -0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OSBTYWx0ZWRfXwfyrR8P/nUhP
 fqAfMfoR0Wpe/JPYnmTRtEed17RJG2MjaDioEUYcGauS0A6E9Hzgmkzmb9qykPeey5PGsPdVJKm
 zMRNX+Kbrqt1awhcVw9IxFPy6X6wOEfxjzhBEhtdKQe7gYdQJpJ5b2Nz+MAV0T9jmjSVt76corr
 mWAIvnKYLLKbxgNNGEhOEIbFMPMzZWYDT0aIWbMZrhke731PzeIQuk3eA7uIuw4kmkV51u3dl5j
 qTLjNzT28y45It/4tEB6yeRjXA3C/Ye12GZqGrirWkkkkI1dFaNWcec8hMXwf+qTZB98x5hZSkD
 vwXvgk8VfjgpEhm9gbH2PmLPKm7ZSRfpm66UE7yL/nznEjEpQiu4pW809qPOwu0xFpWTwXzhXBb
 qNy07ge/YK/ygdFwEqjZsvxj+0cFZcjrbrGr9byBLlMfESxvfAmn1fZIqJ/6quG0ZlqrrTak6nw
 htoOC3dIwJRTgLJuExg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OSBTYWx0ZWRfXyl4RJHazD/xS
 UUV8GFiRvSyscvzlzmQK0WZ2N+vlD8+Ih0aFYgEnR647DP+TlS+uZZHYbWA9zDd2oaSubc2LBHr
 t00HNeva1jkG0KrNGQJ8eFD/rSgwbTU=
X-Proofpoint-ORIG-GUID: 1TvKDT_lom0JLC07jc6tQJ6DCXeRgMNR
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b187a0d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=8ALOglzgGjfX4VkgXEUA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 1TvKDT_lom0JLC07jc6tQJ6DCXeRgMNR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080079


On Thu, 03 Dec 2026 10:06:55 +0530, Sriram R wrote:
> This series introduces the Wi-Fi 8 (QCN9575) control path peer management
> and association support in the ath12k driver. Wi-Fi 8 firmware introduces
> several architectural changes compared to Wi-Fi 7 that require corresponding
> driver updates:
> 
>  - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
>    its own peer create/delete path while Wi-Fi 7 continues to use the
>    existing common path. Peer operations are routed through arch callbacks
>    so each generation can provide its own implementation without modifying
>    the shared path.
> 
> [...]

Applied, thanks!

[01/10] wifi: ath12k: Refactor peer handling for Wi-Fi 8
        commit: 851367049c8999d427b9a3e19c15d462470e90ff
[02/10] wifi: ath12k: update peer index translation and ML peer ID allocation
        commit: 08ac8cc31e81a619baf2af0865022c01ad69362f
[03/10] wifi: ath12k: Add peer create confirmation event support
        commit: a3d8387ee3d8121ad36151812876f269b6e1000a
[04/10] wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
        commit: 8b80ebff7c1f93e4347f2c2990c429f7193ba563
[05/10] wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
        commit: da4c38079b9ab0456d8e4d8aff9f56d045324829
[06/10] wifi: ath12k: Add CUMAC device configuration command support
        commit: d38f1af852dc3a6d1be18e94c81b0b6ba5d1c57d
[07/10] wifi: ath12k: Refactor NSS handling to support firmware-advertised capabilities
        commit: e6bed4f7c5062d722a61e444ce213fbccf1534c1
[08/10] wifi: ath12k: Authorize AP self peer and use correct peer auth mode
        commit: 8f27da143f120b11e193e9a1cb26651f33d15ea1
[09/10] wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
        commit: 40a7ff2846a8b0fd835f98537428633503bc9358
[10/10] wifi: ath12k: Add dp peer assoc arch ops and mac integration
        commit: 3a63af4482e09a10b0084e6b0d974f3767247e61

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

