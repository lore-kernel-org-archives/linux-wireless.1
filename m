Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947647;
	b=CdDtMxazc0207DF3fTByUez5tIAyEtcVB4wFFYaJRVA2os2VSnXiPqG1BuYjPn4ol3hs
	 9WBI3txCHYosVjuGQ6Ao72pVettlL2YNWa2wdhz2E+84ba34gs4wDXZaj+d4enb3VUNqO
	 +fHRUSmf9KXOwcU8RnODjGox6y7WBmVxznS5pY2orhlJM9etBLXKC//EA/zKQsZ0447A9
	 RHLrFM/1ouU2p8F4Ny81NASQ30rO8YS2a87nyugl3avdk+f7Wrs05TTnu/N2S1+QTtHlZ
	 ul6azUi6ps0QB9Vrc8dIQzEASmpWJSXjgeniM1Sd41qQjLIGr2Jasz6GIRGl448bNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=;
	b=M/4BetfKN3k/OQqMqfjOD8dOnru3endC3mBBC5GoVt0t331+pzm/iN8xLzjGqjmDbNPx
	 r5cir0W/M733bFso04QxdwtEbDvOgANtKmhlgtG4AMtwO4D8EXSbJxE9ZzxtMMlYNpeIM
	 WgL7oIzL5K7MebZzCryuhiPRLNv570y7j2J4mBXgg56HFVi64i6Y/6rBehnzTu8hrH8gH
	 r99ipnkxEpP8NvxfEU4pvTwv0M6wgYijZeoiPHiihYNQr/GtXNxceUIysVp7Jv+6OjRxM
	 RtXu12bZzbAtrIZV27qlXp8+WU46mRal2Hl6oQPAdP9tTNfx4eKHpVcRrKQnrETgrnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hbEVUJQl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b0tQZLFh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F01606A31A
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 00:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hbEVUJQl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b0tQZLFh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtHIH1529059
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 00:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=; b=hbEVUJQlUPwX7RwI
	GB5fZX8R8YhQw1+4QsPoIMEGSOCXHk8OC1Ho0ceCpvVsHZ+v0DxR5tvrUpRCdTN8
	E5YqZ4MGChDNqR5ZoXQonapzWGA4HQ23f2w66q/bB2QAXF5LmkACD7FNiZeZswB4
	gMQp/rpa99/H5PtqFhbsMVqPRrGjavwhvurFgD2QBjf9nacGzJUeqEHup0CuYJOK
	EUXRCuViYtECn5Rp6SR+gjFfzhrPV+fGkDhIdTvt1ZbKMA/WTJ9nFephdVNTx1/J
	X0RA3fKAxnqx8iNbs+d9fNI3WmChH+JOCFshx0+TMsX4DQ3VbtjtbmuT2qyQ8wnc
	3cY+Cg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htgjb5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Fri, 11 Dec 2026 00:07:25 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso2817905ad.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947645; x=1797552445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=;
        b=b0tQZLFh+ko74efl0wRP1nnwqq1hVxBydGLyIS8L2CwjPmMWSX9mFjAo8k0SUR9W1w
         BtPTrAidVVtkaSsbfcedA30SYBVsd3p2D/zfXhFY4W6Uy8qgR0mj/jXcFALmyPK6t/m3
         ClQbvBnTUxY00GfFgY+Pq+4U3CkwUXdetfLSLqF4g6wNTp8Ka6X0ml1BnFhjDs3umCrw
         NOfeZ4Y1Oo2pL559LGKM3hPUbDy9xX9zsEA/ebw+oSXp6LMci8MuolROz7vVBxOaVNSb
         Q/fwBY7wvHjEt7qN/O+qymvstw/qvKaIpVCGamYyQkHYAKqNPFjGcJ8idssMLaDB/3l9
         gESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947645; x=1797552445;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=;
        b=f2ol2g0iHY0d9KA49YIaLtC3R8lvLFr52wOXE5+Ja1y3FZ2RHqrobGnnki5dSfbvFR
         oC7HBs+34KqWur/0slED2PY5VXlmF8JaN+UvLT7a4OWjuD3xN8S8JZ6fmibrRs4+jsvD
         5UB+z2cxQWfOQ9axFbS6xTyU/LYZBN3boFRp4XCFmIjA5DfwOaQCqcN6K2Nv5zoGQwyV
         8iH2ygWhnT3T8oXnxtQYXABTATBxeJJvBXZDcimSoOnN6kYa+5N53oQ02jddvTwpkGWP
         FJqNlkCKjV/KJKnayrTfqhekjM7JiZbBq06GhFRwXOiCdjX2oRL2x465EmpbyFM/AvP1
         /p2A==
X-Gm-Message-State: AB4q+uG0fCh0f0xgPEQBEaoXLIf5m+PiuoCAog+mk4XgZgHNy0g/xUmF
	zYkH2Ac2EN5E0wmEVdOnx0X3OI2kA5cLE1j6LcjzOCwp2PXcr2+WaaLXex7DmOFcThiK89jgnce
	sLniBu7jjuA0R+EFefHFBQstdIAgV+tfNd8r+O05hEk8qzl62VML8aOYqRSTDeOZKHDeYd0M2uO
	CCoQ==
X-Gm-Gg: AZFdTZfulHLrYHBj4+3d/CrCwETfttEc6i5R5zqmw8UhzTvJOTZL0opjBOjNJRHhCFs
	wFfidJ1+6XML1K0U39VYr5d2xDdahm5OPH3kvnE7ajFKMhSppimRWYDo4s/2XyAGqaGGx3giB4P
	iU3FSXqW+QjRlWVSEXjyzcgRSpAse6Vle1U9IkuoWdPbT3vzJoYwonf0yMK6v5GtKOII1Pdibtn
	n956/meUIjndzRflN1lLrSK9FyimpczJdWXeSvELqdIiLJ3nXVaK+x5mIwiXGEH2I65/BwS2kQ+
	kQNhloTQ7IiCDZpKt0pTzBUYN4LT/Xgc+MRAiyR1JZHDLRWGF7ogTse/QTfkQBFTsRPbr5yS1yh
	G51iD4hYB7mXxM7/Ftk1G6rCFUBRDd0qkWUDp1q91TRxw3f+ryMJhcQ6rRPGvUMh6o36OYZxsas
	9yTFxRvU5HsSV/nyMvUiW053/5Vts=
X-Received: by 2002:a17:902:d4cc:b0:2f0:25ea:8fb9 with SMTP id d9443c01a7336-2f47bc383ebmr9378035ad.13.1796947644761;
        Thu, 10 Dec 2026 16:07:24 -0800 (PST)
X-Received: by 2002:a17:902:d4cc:b0:2f0:25ea:8fb9 with SMTP id d9443c01a7336-2f47bc383ebmr9377715ad.13.1796947644254;
        Thu, 10 Dec 2026 16:07:24 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm3103805ad.40.2026.12.10.16.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:07:23 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Chaitanya Tata <chaitanya.mgit@gmail.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        Linus Torvalds <torvalds@linux-foundation.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Felix Fietkau <nbd@nbd.name>
In-Reply-To: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
References: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every
 firmware restart
Message-Id: <179694764310.3313214.9753713785620209992.b4-ty@b4>
Date: Thu, 10 Dec 2026 16:07:23 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX8iTejnnxbziB
 kSkfDkufLi+yPHCmQTE5EenLQQyrU95qklCNY8EzgHHIO7WuG0qg/YD2BaaT90DvwH03Hb2cpJZ
 hByIiigKjkyBLixDvUdzcGwyEFWOGjrNVfSD38BS1N6SrTv6Q2gnWJFdAwcBJ7XutDD1keVvGY6
 YATnsgmIL2Mx3j6b9WT6o14QUlhDP3vsLkZNShC00EG8JhiHF5QmzYojaWuA/+8LpuR5iXb0ul7
 KXaqOblIFIgymaQJ0KywN0vJMnj1gxQFTBmWSWs8o6oNrNgIU+q9bxCBQ/ncNLRe3hqloK/lPyc
 gdWVSvnCC0GfkOt6//yaFEnZC9joSNwqNKk0Cg3NjKzO/jf5k1R3KKmTdaZ18uyA3QB+5cRgilt
 JcwIjHP0UbkeO6sVDUxXfcuAln8ukYz6zp2xxTqYP/h6sAifXfNEKEIXgWq1g9WfhBQWR2pcLsb
 Qk11qSXNOJCQy4bXEyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX+aGxLD8exGJr
 WCseHn54Su6eywK3GtIN72HKqnHD234QGbN77FncBSNl33IY51wfa51oLitkGQ6JELvYSH/NozO
 1pjwIzgj+nWSy2+sW0MtAJQAOpdM35M=
X-Proofpoint-ORIG-GUID: cTnPJLOc5HNFbeU4FXCUuOaO-U2loG8T
X-Proofpoint-GUID: cTnPJLOc5HNFbeU4FXCUuOaO-U2loG8T
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b3ebd cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=IFBnJWODe1capqwpOEIA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On Tue, 08 Dec 2026 23:47:17 +0530, Chaitanya Tata wrote:
> The firmware assigns the 802.11 sequence numbers of the data frames a
> station sends and, outside raw mode, their CCMP/GCMP packet numbers.
> Both start over when the firmware restarts, but the AP still has the
> old values. Its block-ack reorder window drops the frames as out of
> date and its replay check drops them as replays, so the station looks
> connected while no data gets through until it reconnects or the
> pairwise key is rekeyed.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath10k: disconnect stations on every firmware restart
      commit: eff7ba2cb5fbeb88de54159dadcebd686a956b80

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

