Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287701;
	b=ntfjD7iz6DenFBl0/DN+6hP99huk+LbQbZhq8aUqVtvYcXgB4tIkMdvHjZleAtzOEiA7
	 urFNAykuaFSRNv7v3XEaygjZHK/tu964CUSPIpSDUxMuEEnDZrq0rOqRbvRzzqwyrSFsW
	 SCK5iwXJKw68s4oezPSVI6iuYgXIUFqmv1J8qbd2ECsLOyVtoZsVk/7RZLpXDSEDckD3n
	 1suMd5YR0DKUwZfm/8uhz34HReIPVl7G9S1PSzXzgNGDidAveUeTZRG113QtWyuByILNe
	 zQZGRVL9tEGbaOTmILoOv6MqRoigxJSudU7ocvBPnCIAwd1QoUE/Yfp+XXGEpmi/0nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287701;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
	b=vLCt0XF94cJNQE2m/aq/TcfYR5Gdk1F2jUCNwatOcmIde99CNeN1QyvXu0yuf6ZVwYH8
	 kqi9XNu+6Xe/Ope/cMy1LpYFm+gy3QSZxPah9DmfD811j9A/ZvDGG816GgtrztUyh2hSs
	 tJKJg6glJY7Bkdd07R8qbdfogRgDGkTgvdt80w2sl9NYFDRdx/6bdymRznensbmXe1gnH
	 Aocc2BE8zqO6GyvUNf0LgYII3NL+INhzcgQHjeRNVFOLYkEWrFAXT/v9pu+C+0V9SeqMY
	 23HAOdhBQXfp+GbsZhQPAUR4T3mjNcDAmd1f17QV0cL8SNfzwp4BemOKFkSUWAbKwHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WU04iSdP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DVWjffPm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8BE606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WU04iSdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DVWjffPm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK92hJ349151
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=; b=WU04iSdPGM8wQsvV
	nOjLqR3z0zkHWz+sL2ZvcQf8ZuUDR9f9ckbpt6Fpk9Ik1uXC3ipPlPmAYAqMZHUw
	W3BQArDzzz9PU0aGZjtam/qf4xj+RTTafVxrOIvz+xzNYi5kJIuiAtqLiFoFzvVz
	nzPeO6MQQFejt0QuPBYb9RApDx2cbuc1u6qyob2/3mmurODxGkJAHeKz2Ep02qsA
	DjlKBuULONIYXplVQK8MgTOWa0ywkleE4DHUIGdp30ABKweUdw9s2sMAest9SWCU
	NgVZgcKZVrFMjKIRGqLja77U5BL1V0krTin/v09JWTQsjuLQVD8RSvC9iOz2j41M
	UaIEOw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ktqj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 22:34:59 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so71732eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797287698; x=1797892498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
        b=DVWjffPm3XYOnTzNv7PpyL7AHt4QLkjp6/q0JxK76CauN4LxiclkYqYWd07re7uohA
         XpBBf36CPglpqswduHsftkEIX7lSfQtDjMvXp+8/s7AZT6pBIJGWxzvKSEkCVozvtnSb
         o8Dr/O229pIEADVHE2S47zmRurTwpDA400Vd62uRxi1vJTR2gamvBdP/x7JdQmURG78e
         vaSe5MhRTu2kSmtkvz5CWXK0qcauo26GNMSXqDEJTiHFQosstr6ISHQ9wYDJ4ckMT52t
         0wz5zK3D5ULglhG4g06WUczMoCt2+uzD2If3+hij6Ltu4p0jAad3IlZkHhsEi/dBJzPU
         otrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287698; x=1797892498;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
        b=QFI0UK+fY9UYYmb6jJ13w7BsNJaVS+zjXu5KmKdeFcLcp7u1TsHfM2P/UfybRANyvw
         xcCKXmydXpTbil+++fJFtqHdIzHzDttX4F22ItBp2VXf4iKNDuu89zsYV9R19mJ7q9jT
         1Et5KA9v4d0d2pTio9B8g9eScAvN/GnH7XoOhbOeYTXU2WjIuQ3VMcBndsL92PTsjrp/
         4mb9Nxc4vHQgmLG91+mCRTB+hBIzpxxwD0yVcVUvhebyrVN1hfND7R4/sEQuzZtlLSAG
         4FdSodtOQxO2XB7joSdPyF/GSID5tnZVNxFECVTWEDNi9YTooadohT6mibhlxA//hJ6I
         XGlg==
X-Forwarded-Encrypted: i=1; AL+hErGXFtByTf6I4oSuTspF54b8nQGxkHKFTQ+uAxs2/aY791UewZvuKbggfUJY3Yt9pGoLx2sAgcCc2Db2va5AYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uETXCdqAwQfIfyo65VMixDuCs6pTynpq5+IkXEu92dBXnzCfgL6
	ipVyP1f27BWecpmhpEDKizlIHXs9yCOb4q4k4eSMYXKSnR/drF3Gju6HutQY7gjkxvWQbyDmly/
	r1xghVKkFE4xTkkOZ3Fiw+Kq6G6+G+KQ/K1M10IP/z7y8uS3ZB7JNfrY384pW/2JuwATxRg==
X-Gm-Gg: AZFdTZdQi7XLfHMGJ2Z0yddM26PRbP3FZkLcUsTSl/cN+lRoVRrlDmyW+fCOTnyfNZk
	bwHOxmLGzJuW8W8tpjAc5TWOR/50KyjhJiP6dwyGLCgrse4F/zh4EcqQGAfpLq87fR74spSSJYC
	/EI8POMQ3auBR5m2b/ruSQVG9HZJ6J+JTUK0IKvX7jWG5vlDAqq40DRPlW7DOVzsf3YCscPKbYE
	xU60P3ewmLeqRSM8XCSOpelZPfQnQPFXkFfeDjbjp6CAYc06IAS9MJWTyiIcOy2MiRg6NkFiZtO
	k0wZivLbdHsyQH2bFajLsSeaCk6iKU/yiPPnHYkOIgB2+kWpy/EZ2xpIDlwuEx7D0ho43CIrYKy
	bomYrKy/YzbMhYP615MBCxplIvKIzLoKK5LHI4WdwWqi6YWsyB02tFdsabBJjEll+J1WLymwNjX
	mX+e11m/UrJCEEkNohlkpdkdW4PQRGX+somp3aZg==
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr7772780eec.3.1797287698329;
        Mon, 14 Dec 2026 14:34:58 -0800 (PST)
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr7772736eec.3.1797287697706;
        Mon, 14 Dec 2026 14:34:57 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm23123674c88.7.2026.12.14.14.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:34:57 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Birk Skyum <birk.skyum@pm.me>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
References: <20261020213505.31624-1-birk.skyum@pm.me>
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
Message-Id: <179728769698.2353443.8354700009598576068.b4-ty@b4>
Date: Mon, 14 Dec 2026 14:34:56 -0800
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX0khDvCmI8kib
 8ZnGPImJlUXDLGAToK456+f6NiKQxZnas6R3PdxJivFxIXWJ2liQK6zxD8Wq5D5Ebdz8quYxUJ/
 RHQ0mJ6hhToyP1g54LYFs3q9rEUCMgxaZXBlM1Mvad2dskDEojEK46Pa/UEklieEtV39j9wV55s
 lHRpjJTx9I/+0weds+oecNuudKiOWI+7nizYxc1ndlvK5A9trGffPEBU26bLV2/BGhxpKTPwAB1
 X9z5h9dGvBGeUU4adgPdQq6W3R1/Vlni0UuSOfqFRQKmDATYNAJRXJxxLqy9Kp0REXsnPKV2g1W
 rnRJc030VGPM1HMhRA5Ig6kBYsDPcc92LW9RY3MUZiXKtxKDAxaf5plOyq+OZFbZY0mpDRXr34v
 USyDSVzukLLWJt+U8SMeSiH/9CMvx14VYkUBvN4P5kRuRP3KFHyeNi22pqB18JblAeHss38aVy9
 +yrQ9ZT+28sKd9eyTzQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b206f13 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=AvS-BJ-634zMWPtAJKoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 87XvYZzBymNESsYhPu4Y6i35oiy1U0oN
X-Proofpoint-ORIG-GUID: 87XvYZzBymNESsYhPu4Y6i35oiy1U0oN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX23NmGn2dAQ1I
 pm87/A03Z8wozxTimmTIIZv3ZQYsZmWMNaA8iBWwHt7QpYvoOb7VDPmF2RAzr+GQj/vIWv8Pz/n
 ByM0CVuzV/BSPpk0FcoCrv++5j6kc2A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140089


On Tue, 20 Oct 2026 21:35:09 +0000, Birk Skyum wrote:
> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
> restart as well as for a start. A restart is not paired with a stop, so
> each one leaves the count one too high until the driver is restarted.
> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
> channel context changes, for example when the AP changes the bandwidth
> of the link.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: don't count a vdev restart as a started vdev
      commit: 07bef03ac183424011014ae0186214326d68f415

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

