Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640837;
	b=f9xK+aYsiu/tNsrGKQrWdrNhTFULuBXJ5pL8lH0eOt2sUsweyCvuWI7JNeuXDGAeFeYL
	 tbiphsP9pklCHW8iS0dV+AozqhbR7rPUKvnGkBvWT2ju0iCxcOI+Xr3KG+ZcK2Ot3fv5a
	 ST/pbgZY7xm1LCxZ4LmLoJjYDCGEysPbX+2ucACefh1WvJ3RvfdT+D/G/B7aJ8684MCKa
	 uE83ALvCtP7tFQyukF5iFfjI8OZeQUH9fhlGI5lpoB2LCcqTQ/OQQebR0J1G89/VIIx90
	 4hdfNX39g3dQ07s/uXBC5duGo0mwNXfL3zaoRPyBb78OHeIJxamtVOo+mihN2KJVFQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Content-Type:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
	b=3dG7ilb60zE8mZUoyQotnqpaAMkNqWknMuwPYw0ZqqhNLYA9Uz8JRgDHNUscdM38F7PV
	 j+ux/e8/U+iyE383D8IlFoMR7/kdSHHM576btZsiE/lprfGLzAPMHqGc0NOoBDGri6Avg
	 AyscBHsJA14o5662VG1lHqDu+saIBEBl4+33rhRydrrpNDRF2z9kVbNJ+JSeK/778HE7h
	 JPlV5epuuioJLTPQexdYV6QAkQ/bxhLt1hxx6TbY/KM8SoDgjHFB+YlMe8oUMmE/6oB4b
	 qOHkLF8hELol50r3EBOSvIfmw1BtbmEjldPp8EuW0GlJxsrds2q1bO4/cH1ZTKiD5oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bELLs2yr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6mUV5bk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4904B606A31F
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 10:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4904B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bELLs2yr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6mUV5bk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APrUq1527419
	for <linux-wireless@vger.kernel.org>; Mon, 7 Dec 2026 10:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=; b=bE
	LLs2yrUrPq99kEGvNDDBrud16/229udjghOzs9D9kUxnFnQciFg6XagAmcUutmLo
	tSJGrdLpl6/5XRK1V9FZhWpo/kggIttxwem3UnUGtb07UImYicDmrYQfix2DScom
	N+Xy12x5jLiiZitu9Ft/VqfPyLyVLRPb19MJBu8EKDqLLhYmyJyTs0xPjzMgqjIV
	Fi70fYVdWDb/EvW+XJ4k1jdKXRZOMApB4VgGNXUJYFY0fPFmFqBfEux+nXurvwup
	hdrQQEa24HYX+bnlY0ZhwFwe43IaA0BIG5RpzfmpNnIS3ala0WBkagCyxD17Vjie
	fZkL47kGjjsC+9cyhUWA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg5pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 10:53:56 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67be24704b9so4978474d50.1
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 02:53:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796640836; cv=none;
        d=google.com; s=arc-20260327;
        b=ebqPskSWvYsXg2YB4mdZ87OB8OEEkjKvF1SuYBFlKazmt9MxFIIP/a9AKojm6UBRuU
         mPpNLYF5qUhF+KMuGnA9DJqQrg+nW7LaaonZ0JSWMe0M3Vy3UcwBWvJckoYkAtT0ZiEi
         AdfDkqbLSJvAYk6LkramkJcZshCkrix6oR+FIAY4hvXU824Ii3I4lx2m9bKgGzDGTX28
         q18PH1t4scZhhDrkxObkD8tRVB1cLKeKrBxJnJih95bVfs+7atD8mmxUW6yGR9haS/DP
         TfFKKKvrSRtD4O1E/7LUQQvpl1OUKcAvLCKuQQwsrSdV2PgAMV8E5HC0YInBoAmZkhNI
         rUAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        fh=qW0phhq3fb3oiohK/Mu9j1KY1zyRNiiioKFc5anvatM=;
        b=ZvACAhSLh3d9M2CQLOC7vPH0CGCf0EiNC8Ftzt3ZnbAsQiM1N34AO41Uh8fQCrAsDv
         Tw7hArfTCNk+SGTopt+djdyZ+8xPZBoalQHdvJ4XiWDdaefne9lGn95Az4Npnt3belb1
         dHyhnOtfc1emFhGTCV+JlkOw/kXkN/WuD68RhwxaUyXiGYE/OvOAfPLZQr3bXBAJZKl1
         zMdizT8fgS2gTAeyGvC4HsOtz1lI/IKaJZf1cSXYHNUS2dhCxEA4QNFP5/hEw0wX7d+5
         HWM2ZdZ0bhtGOJsgPuDh19D0p4blBZCRxL104gJ/yVm+65FoV1axsC2AtQYP7lqExBSX
         SGvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640835; x=1797245635; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        b=X6mUV5bkUjG5+oBC3oH4TqG49RtU+z2ToedWmRh1zmRwzo5kL1Lv9dtGqhP4abzMoB
         cad0JJPM5qK0LbDwHDFbPlRfXdMQnIL3IIBn2Xp7lo9YW+o45PPdKKpZq3PO+FY3Sj3k
         7mXZFw7EvqhGV/MA9EZxph9nlnEfozF7GRPpprqWHD0jaaDjG2L8sz2irhhgMO0AVloA
         MsIuO3DK0PUlnU+ozssrrLSUfsPvCt+A1K8QV7XYxhN+F1bowRpRJHjuGJbYUMlUsBd9
         L1zQmBq48n2Y3E9iscjP0mi+nGxAJ7d5HjaPCRIsuKe6YiBLcLDrtpGJjYR7lbe7pUM9
         77lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640835; x=1797245635;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjunn4+x2QEs4HRrQcozT7INn2DM0lGSHIZkmkDz3T0=;
        b=mPYYc8X6L15+pGsAmYGq7h8v9xax3kR6O54VrUehlnTXYQgqsTQP4V4jYtPQWeA1Q5
         Q9dbdHcEJxPRp2huw8jnaqCa0yoqL5QziJGaofDv8eaIROSuaDJTAMeTQaqHdkcAEnMy
         E1XwwCxkhR53kjItMpVilbrWpeYe42lJmnTD9EAo869tOpJCO/vfn49wgEyx+BP0L9tY
         N0LBRC10xR9W4jjEIhutDzG/Jrd+qk6BN0poOARW4OSetS2s0/U5vchdFbH53Xm3YQtL
         323LPID4r9a2xQSFlGVRe6OW71nprxFmb1dW8ZrKpMrpTBqMYZjtc7Ch/+JrGrFjq0qW
         zibw==
X-Gm-Message-State: AB4q+uFJiCVST5qkOL/ocs0KdwhuHQvWHR/+eYFyVCdgk5avMMw94G9U
	EF2voTw7BGrbFddsxykSr17kdAiHafedFWJjjzqvIj10w8eonLqCYjOb90TbPdquiRL19L1nXcV
	EffRhFOorrCjsAzMSvZHmkCps7BsVOvjBr8DSu8Vhz/l/5pU+BpnFPZs+h55YPHAEUDkhO9aJbH
	31xkV/MBrn5t8i4n9e1s6LlCHxANOgwhI9heTKlndiZK5W7TWrXwJO
X-Gm-Gg: AZFdTZeUF+KkSs8njDV6g5LxlgOJGz686nK3IX9TVTk5zq/UhwNW6dl0GSAVYD5lL0J
	UQ0DtC3CLuMdXGdd0UFLSNCDU3GJO1t2l7rvmSVC+RItCqdTqq9T0QQFgJm4BxBE6AGuBtxf+wa
	WXqljZqiUGNCVsFGYC6yBTari26z74r9FTE7CAELMs30zG/iXCMJhQMsBSzg==
X-Received: by 2002:a05:690e:1246:b0:67d:c058:802e with SMTP id 956f58d0204a3-67f6ec643ccmr3729090d50.36.1796640835436;
        Mon, 07 Dec 2026 02:53:55 -0800 (PST)
X-Received: by 2002:a05:690e:1246:b0:67d:c058:802e with SMTP id
 956f58d0204a3-67f6ec643ccmr3729028d50.36.1796640827219; Mon, 07 Dec 2026
 02:53:47 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Administrator <ivan.boskovic@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:53:35 +0000
X-Gm-Features: Aa3M54r6xqLHBdQ6r7bQrANOdEEcdjCE_nR8DVvs74Tt2D-iOssAZ99G1vpp1q4
Message-ID: <CAEmqyvLu7oZf9yAgukZymJQ0xTSpRBEd0=Whmoe75G150NRLQA@mail.gmail.com>
Subject: 
To: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX4js7kSJlwEiS
 tqIgUlUXeH6EUobilZVY6p2iOOvzhdqlfkfIlBM0mJQnR/irYdfv1cXEt5uaybwBd7iW7kxqzgE
 4B8/QJ0cCSl6uln/m6Wh/bm3hPhJCSk=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b169044 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=b8-Vl266e-1dYu4KQsIA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22 a=xo5jKAKm-U-Zyk2_beg_:22
X-Proofpoint-ORIG-GUID: BxF2xpcddzP0Dxq0_XwLYKRd4fHhKz4g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX/w42kSEJ/Dwf
 j4rZKMBNrvEkz6+4VAunrpbqYxNs96Nr0VPWvZeaMNRN4X2NCgloT0c2TpBUNB4oAbN7rB+gg4P
 MAV05TepoCkwunHKrgTvfUyuHh0Qx7Pd87cqtbcZzmsmfbF5j3mJpR6KabA+vT+0F45EWXbgw+E
 CZWVsRF1l4JIcouz3iVSrkQ49YWFfYeSS+kOb6BXkJa0Y3UFO1gkSSS6HHOCrHs2bhnu9gSEAFS
 mC91zGH52IA+k5FehtCV6i3J56+PpaV1/5Y7MwqGZGWk66YZiFQHFLyoi7XoEytA9HIHE8WsATZ
 i5WGD/+eSQsf0hAeWW0v2JzFWYrq0B3fWWAjhfWVdr9ZzWD/o11n0H/X+eIfG5aoh/sI53TLPAr
 mkOmKksjf5lzJZWHFlmejh8jB9Y0XJFRgcX6UT6UmKyVUlw/QyPnZQmFSQegTiUaK8qb0H0PSpT
 L1KbCFQFYPbKSekoPcw==
X-Proofpoint-GUID: BxF2xpcddzP0Dxq0_XwLYKRd4fHhKz4g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070033

unsubscribe
