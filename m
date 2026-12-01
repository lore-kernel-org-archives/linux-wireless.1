Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088353;
	b=DyF2zEDREvvlasod2srwlYlJvdkx7eBoGkmq7My6SVoZrDb9c33cOTml6gfgij2ZxiKY
	 HnujA5rJr7m99Ojgr6hDfABj+J+Fv58TDYkluTWVD2FT1O73413BVOex/Oz40bL/v2cAN
	 D4tDTOZ1RkdXN0rSNAXzLixiT0KliNBnJ9tfLBjWt9+BTaYF3n4OErF04CgNu91JwEHZB
	 gZOLtadMaPZV7KcYH398/4L3UDoZ3ucHLO/kv2QUm0onYvnfgq2qjq/HGu6NwGqFF29KE
	 a/jm8RPP4FLAEwygwIhpFbrT0SdrSzFZ9K0zGgLNAe6AT0XkVeoOsN3ZzaSRaqrezaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=;
	b=ZuYHlQM+f66p4+AUlUetPoCSlFvOYBlYFND6+5QF5eQSfs8xlYJtZLfgvfFtz4pZsSVB
	 Ct6VEpugfg0sfdtfAhPg6L51LVSYyX6qOlpK9k7GqMuhdle6a/eygD6/ZnyooGIPXnFVO
	 BLwe4L8ZiRls9o+/QVH8J0S5jJ2iRGrMUzFCDl3VsuLTnw5sPQjOlPFy2i8h+BlsPf8ux
	 ODQWfaqRQxLMj9LBOhqsgawWR+huZedG4lcmoXWt1khWeTr9JUG4oqVOwO6aRNiTtu11D
	 wLCaMHgT/z0MVyFAMaHqresAgJKJQ5In0rjE4A1xYjTQn6/k3pXbV53vegYBtEE5H/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W67OVVfT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD8MU9Yo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B1606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 01:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W67OVVfT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD8MU9Yo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wn7p3847360
	for <linux-wireless@vger.kernel.org>; Tue, 1 Dec 2026 01:25:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=; b=W67OVVfTjHS1C5rh
	K9Eq2LB1X+HR6RiFW6PK/7HELOI4A4EBk1NBMHKJXgtfbI3DxfJVZCdfbMOGaqY4
	lHsh+y/RA7N2QCF0jBAgCqE+2tOnSxPuze/emy2az6kahckz1b7wplQYif7uUPJS
	qCgel+96kpmcrdN1rzTSl0iE2jS3OF8XfyVY6vlJuP0ZdLIVVktSlaSnUw5bY3GS
	ArC/xiUX1Yi2XXCioB+9vnARRaT4327z9W9qw7Cz570PVNfIpNdZi5WSzb9kJtIh
	uglpVNH2dxAJ5BZvKAuubnEYxlPZe87zz/3kv40pAfBTMztTv8eMTz27pFS3mR5p
	WyB8Sg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793kdy0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:25:51 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so14341580eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 17:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796088351; x=1796693151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=;
        b=aD8MU9YoeBGY7M+nivfOX4R03pNM3+hNKAzDQWJGppEa9dTNIaPEoks99X0hGkRY+F
         IB1rQ81wvvbp8HkewHoCZ9/pI1l4JmXSe2Pg68ysArwCj810eHUR8dW25B5JGhc6e9p7
         /wqzUOt3BSuoJPN/5Fhwt929MYGU+RO7mGjLkTcM5l4/bOJHZ9bToWbdqXLAc0TN5ll5
         hlBDvKAg2maZOSaWvXsOi0JGo8KVdrkRfwT0mdNe7Dmx+kvGf1Wr9xxiewLVub543X37
         tVcGiQBse/9bknenGrgeCBgK0TRNuhqig+pbOwfzOH9gQkIzwgNuPmUBtLX+L2z5Sn+y
         gu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088351; x=1796693151;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+9cLhj1tGTkT1mTGR1c1PmUNFllaGRqbGRgsMWygPQ=;
        b=q4oHL37CU3W7RVUaSiIS5PpZxPHnEe0jFJN/r3ZfCuULtC1Sr5QD5f/aayGd6wsz+3
         M7fvi0uIOHP9Pqy3xQydnBdmrp71oZaWAoQv6B/vGdt4OX3OQEFhfKFpIkQLfbnaJyt5
         sCcK7AtD0i5g0Ic3kwz2IUblinjYbt9bkJ4OawwEMeJF5jR+N02FMH3/gUmEOQHSNFHw
         FVPtl66P7/pmusnh3+mCR3066IXFPWJ/7G/XdlwGBADh0MLnCcJ57hpqfidtoc/Oe6sH
         xalDCai7/5CJNShC8NYb8BPfy3sSuujKQSgY51a2RjxACLJgiCeY9ThCrQhI93GQq1cw
         uxMg==
X-Gm-Message-State: APuU4Z+PnulVv2SGGFHO7hXenjdUX82JRr/1FIfXo5Y5ASQ7CEEWMXRc
	bWgl2FmWkFtrI/7XmfJtOAfXkyNurpLW0icmpSDsWmROFCaIFa/yRaDJoIZoUWT867iU+JZoWKC
	PmlHYDlCdefQFPewbMw9cjaV3HUMPh1QIUPZ546K5JHc4V9BxyNKJ9dVx0iWzWqcUZe5OkPzLRY
	1m2A==
X-Gm-Gg: AZFdTZfgHvEvZiebasQPaSm74gUkLJaNl09uL1wWQ3Tm2ss5Iw0f0eWhBdyYV1KoHSi
	M2sU1F+P0pv3Trk6bRyBgr8TebbvVtwPll9PO2GFftEYfJcvjb7Im3MVzdIWp+c0ye+ilfPIueM
	VrxCe1mLyZD4Y2QaWrwtaJwpukBQqqlVj7Rt4qoq/P/sbpv2DCalbFs8XvHB6Vqns5mdlaYcpAF
	lI6bGiVeGuhT/BRYf+mJN9gtlvDSAalpWsesRCKLioccWrHueE/c6CZJh+TXetR4dYF3hwHKngV
	O9hhOmMGBpjvzb/Q41mWU7QOGmzOeiw1/6yiPw++8MZhTvhvOpm4j3prBrVN+GhBf0W2Ap6E12C
	/2CmTZ6lmqwRe5zJ9IrnReco2hDjimlOVOMi5vc8Vs39gVQaNHiGgmUQ+jnIdUCUDoYPb38d/JV
	O8N/1vZdse5uT1bRtmAPSlJ6tKUK8=
X-Received: by 2002:a05:7301:714:b0:36a:7b3c:4e0a with SMTP id 5a478bee46e88-3856fd5e4a4mr34969509eec.24.1796088350731;
        Mon, 30 Nov 2026 17:25:50 -0800 (PST)
X-Received: by 2002:a05:7301:714:b0:36a:7b3c:4e0a with SMTP id 5a478bee46e88-3856fd5e4a4mr34969485eec.24.1796088350052;
        Mon, 30 Nov 2026 17:25:50 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm103307465eec.23.2026.11.30.17.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:25:49 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
In-Reply-To: <20261124-ath12k-wmi_init_param-v1-1-56f9142cc262@oss.qualcomm.com>
References: <20261124-ath12k-wmi_init_param-v1-1-56f9142cc262@oss.qualcomm.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: Use bare functions for
 ath12k_hw_params::wmi_init
Message-Id: <179608834938.2492916.12329400542688211660.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:25:49 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX5Jh1kzlNo5Tf
 cgeYRLmgheyaoSV3PnDdlNMPw9GraEW7JupubalWBFzlYGSVAYbXwYDc9kv6ewGZiN39r9i91UT
 Jr8f4QqxR7+GG1H2pT+N6maGpeeB3uA=
X-Proofpoint-ORIG-GUID: jPbP6LGRWeQeri9d3IX6aKE6IwsLF_W3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX4s3jp3S2GKzw
 Mrk45Y6rlamzb3YR1Z2OHLAe7jfRhUPFLzsCD06nkZTmLfuD0zF+c6zZn51G8neXfNOb+TI17/c
 KLInjtIYr6yAeEzA4j/6Q94mXkhMms14aZBfU4pi0qoIzvikOBjyoHmZ3AhK01C6dngqqAWFuFG
 YllkLhGCffeaK0yZdUgbdIKs3jbNdbWEaxyzyRVfAmZOl3+pySeI+9lFL1LCNdedsfn5TwwshHn
 QuyeNy6HSoN5g4HEguGP1M+swi1fvh3hqX3U/HqyTjhfcSmcajesM58WCgOuez3Itc5WujUh8C7
 Xr0bcmPhR2ueX6RLnAlkczppSLWZUWyzn30M+JlAwEC/antPLhntflMbqZZtrHYD06/2Yu4ST60
 4EvpARtUyRmlIYiYoyW1dWfFhUWJPqmitp6RKrUpJ0f91E5/LhH3ak7a0CWosH/1J645Gqhb7rJ
 06y8z/g96o5O7pHjggA==
X-Proofpoint-GUID: jPbP6LGRWeQeri9d3IX6aKE6IwsLF_W3
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e221f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=oR1YXI8naJ8vHDkusSAA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010005


On Tue, 24 Nov 2026 17:44:26 -0800, Jeff Johnson wrote:
> Currently there is an inconsistency among ath12k_hw_params::wmi_init
> initializers, with some using bare function pointers and some using the &
> operator. Normalize them to use bare function pointer syntax without the &
> operator, consistent with other function pointer assignments in the array.
> 
> Compile tested only.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: Use bare functions for ath12k_hw_params::wmi_init
      commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

