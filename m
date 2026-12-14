Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259763;
	b=QtuQpLfMcIqhLphgBjl31rR4CQME1WM8AZcYX6hA/6q4vI+rYx0GMB7zAnsjMmIYRFtT
	 dOWR7kNK3gJ4Vc7yJAuxx8n5V8C1s/n9IBHkQRdv9yoTHg/MYotWYydI/A7xd+XycNIK0
	 YqcjRohrHfrWRB/MjSgYX3pa2dY9Du6DXgr0vfiZmIasAgxxicUhrdTKuf11W8bDNxMQE
	 TOLsw2Nm0r1ybLsHVdmbOuis3VyqURot4DLPtEkIK/0GmMfE9X/0SoJECYONZjDgDTxGz
	 tvhTDNsmpQVHv1JsQwpL+rOSV1GqJjs1geMsKb3N3p1hFBidx8fMlvsr2/Ppd6Y8BKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=;
	b=mU92GjnedbXNazPNiUXtbfS39jynGMVVaZHHyewVfndgy6XzSJNitHm7idVtfqalIR7u
	 gCxtgM8jWUjBiznDIoYT35d7OR+EumAeoRJscm0EUKKioeEBXh5jwjwk9bgRBt8alcL9z
	 hePUjs26G56iYnwg9MLJFZwPvdWIDiztg3dv7m01W3sp1XJeZkZZpw8U21eyxPS+RPWs3
	 Z7B1vefsxBI4HASJZ8Bvm48eGLc2TZo+443mynjyyBdu4aU1/YBwZjZmocREbMLjWXhUk
	 Kgsx+8uePmJ0wt5NleYO3PFdzeVk3sCFO6J2YnKYvG0UXioUjEv8JHMYrfA62CxBbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jUozTZB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OINVB29a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4292606AA1A
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4292606AA1A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jUozTZB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OINVB29a
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjv3F2297348
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=; b=jUozTZB4g2+bypIf
	COLp5WGOzTKNxqu9UOigmaZMmzbk6HaaMU8e3M7CSN4RAS33kNXub4TV2mawDVA+
	5dlI1qfT22+EpjQ6uqYUzFeHV4vAKhQ81R1INlxPnjAKMdP+JJ3q6mVrvxL5zcfF
	ElLPy3EPdY1ToN7m2OGeGkfmq7bgqLocqQkZDG+iSWou+9R0w7NDBNFLPYcAYD4u
	3wuQ5JplXt1Wt4bC/3Qtq0TCPHuY3j+1GDeK75qwDiY4xrEQ/JYokz74sMsXvHhO
	5fCuJ5oZAm3Lers+FqjZYPsmTYpqvrT2OWjfLYTTAeGb6WXcNHpW5wEoC+CsXJVc
	jXKGYw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu96rw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:21 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so753573c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259761; x=1797864561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=;
        b=OINVB29aSoAilnA9FfaqQs/a2eyKbGEzym5G98Gx0zJpMnj09yvbHp1dRxpwkwxKvp
         3/D151LyYTFKq6cAjce/KnP4Zjiotx8tiRAixoeFReXlSUWuT+x8h213CnwwY/ymDhVf
         b8M6cIExgNAMpvQfh841dNKj0PEv84VRwCtr3x5RvX4cDhGevBHROTapVSo7hRGyfn8R
         kTsXAWnt7y1k8aHbxjfRpz/N5St6sJ2ENAwNvo0WEl5BWAvSWW76u0K9wPx0zuMiga21
         4eREWDRh19ldkTBIdPnyKjLDU8ic9UWGIaO7PRYsDLg9q5WlbF3VCdERnIcrA/tipQad
         5WxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259761; x=1797864561;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgH4zRAKAdVFvORV7nBeDROY7a48u9ZdI4UNeX//qrg=;
        b=yW23aDMouqMKHQPNzKMuisjEzMWV0/Y1Mn6PBQQMTMDYlYaZ5frRMSskkb/7SmQxpb
         MuN7kf8HFglaiQpuidlVuQefLL+oIgtTKOrjObBzlLCei0l7QIpb+frAd83KQESUi5DB
         VtuLk497AiypgqomrP4fdT43hZtdzmqUfhXuUf7rAV7CPLysN5icXH9iq9r1oPcIx3H3
         QUJriMw3me7/5gdX79zDjMiSXL9yyUtIB8m9WXYgWxAQ2IBO0dk+Wixb4Ya4CuA+U/JT
         LO9vVQsEMrGOdLpY+rCBt8gOjLUn91CnA3jmkQaItlwr/zf3Or9mFhHzAgBM11rE7GcK
         Ujag==
X-Forwarded-Encrypted: i=1; AL+hErGfv9WjG3C5Z/vJy9gxujWFfSxsf9YQYJyVRrVY87bc4wNobgaYytb2iCFpnvaKKImhphraFust3k11KuHHSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JlxYbcTTP04Hiqi/DPSfNzFRJnA+P3LI4lxaMoSO+yxW5FrQ5
	UUZtzvU3L+JjUR9unk4zk+2HFmwD8cEGOUys629ccujw2TaCKQc4WAdHY8qFqJlfmiJ04CQ7zEz
	9GXpBIN1zaMvvSoxVuqGJaGI623FYgLwurpqzNh7o8AbXGd4bI9LF4rkChPktGTNgw0v2BA==
X-Gm-Gg: AZFdTZeeMNAKZ2NvImaKqMbfz+hJOQwJQTG+esyFoyBHwxeVs/lp0hEPRBbj5oUFahs
	rrQc6114qc/6pLXZExK5vACpASp4LBgLCuT7v3HyjsQnhk23IktXBB28Nnsd4vA9i+ZpdmtfXoT
	Ignj5Ut+kpzk3lHzfucRMMMaJENZatx18Xfs8MXPv1S54fBrZw77TDd5xlOiTDb9AQ3rpvluYSJ
	qMuIKwD86mCF+RL9HmercQXUdoFQBYqs21AVRl+GOku/Bilsua3pznD6z4UJfx59hdHA/sksCDV
	dkS8MzXzPh/9WPhZ43dgQrtrv5WVEBs64mTVmg1Yg4Px3jv/6r+GxOpBYkFVJraC5DFjwpHjpIz
	z866aEwdOusFi2y87EbaFzmYRs8R20JUsXZPqP1UHfGtqUSOcymGxHswjzCgEXfOswZH/3phJt5
	0xnbh93f47cMpF1NxJbfMLY/vSn623UIP2C9UXIw==
X-Received: by 2002:a05:701b:465f:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b621bace37mr5764804c88.14.1797259760340;
        Mon, 14 Dec 2026 06:49:20 -0800 (PST)
X-Received: by 2002:a05:701b:465f:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b621bace37mr5764770c88.14.1797259759672;
        Mon, 14 Dec 2026 06:49:19 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:18 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: loic.poulain@oss.qualcomm.com,
        Shitalkumar Gandhi <shital.gandhi45@gmail.com>
Cc: jjohnson@kernel.org, k.eugene.e@gmail.com, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shitalkumar Gandhi <shitalkumar.gandhi@cambiumnetworks.com>
In-Reply-To: <20260726074202.103956-1-shital.gandhi45@gmail.com>
References: <20260726074202.103956-1-shital.gandhi45@gmail.com>
Subject: Re: [PATCH ath-next v2] wifi: wcn36xx: validate HAL message length
 in rx callback
Message-Id: <179725975851.517218.7828259394563083162.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:18 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4serhd6tLZpK
 IKPdOwGkf+6oMPtzvmKBDhkXsq3mbcYBk6l3nt02R98p6Q4Qp2eU3/NWxqn2pCTPF/Js8RTWVl4
 fiopCjX4XhqDOgXhA5WadTawFMtrUSpVaD5GSB3RN9qTgl+a1AIYgip2U/rxaQPFtVU2EB69mYh
 WrqDDLgGbxlNYDWZ6IFnccjXLEPdEqM72Lf4ZsRiem+kCMuASOQaXRaa0FcNCk9IGp9riLkGzVa
 nx3Q05eAzPqcdHXEwd6eG7axliejb0YIgbFSBQ7IvdNH8zfqG5llyOGyHqt0De4OHr9ojYKYA/6
 Vx+FpK+yVs9ykKrWT5TEBFWnrHW1qejde8T6+P2p/+ua0uWLcAX7SrYNOoodwzkwkmDDZ0uJj5V
 HejppporSdT0qcMv0o/gi+nPoEZfPa5ULrPpwKmU5dhRtxI5/S6fSj5wGYHGZWCgNZW2GiOxJan
 lSVMIH86rdPDHVk3JCg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2001f1 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=dryRcZXI0NogX0Pob64A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=ZXulRonScM0A:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: UlVdJsos_-gfC7x5pdfWe4Ugt1ZbIrJO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX+DN6ZhP4L3/B
 hPntnNSwTa+koNoa/Qjs1heasGfJK1Bd3Xp++T6KycrRrn63qOKcqj1WhkRKm4Kp5Klq8d+OTLG
 kP+SxRnNW9T+1CXut5JzcLTm5MP57hI=
X-Proofpoint-GUID: UlVdJsos_-gfC7x5pdfWe4Ugt1ZbIrJO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Sun, 26 Jul 2026 13:12:02 +0530, Shitalkumar Gandhi wrote:
> wcn36xx_smd_rsp_process() dereferences msg_header->msg_type to dispatch
> an incoming message before checking that the buffer is large enough to
> hold a struct wcn36xx_hal_msg_header. The length is controlled by the
> remote firmware and can be shorter than the header, causing an
> out-of-bounds read.
> 
> Reject messages shorter than the header. Return 0 rather than an error
> so the SMD transport still consumes the malformed packet, matching the
> oversized-message handling later in the same function.
> 
> [...]

Applied, thanks!

[1/1] wifi: wcn36xx: validate HAL message length in rx callback
      commit: 00ab391b57a32b13649118a78fa6699b37971b83

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

