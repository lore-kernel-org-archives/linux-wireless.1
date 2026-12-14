Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259766;
	b=2l3mEDjpWR5VwqQYPf7fGLs+U63Ws9Ydr9nI0fD3KH22wb+hqWtutDUXeqKkqQf7oVTE
	 +cw8r8i8eM+Tq6n//iPogPfeVEbOuCcyq/B/Fa92K2RA8AHwOF+AYVCpInw0GEhcwRKoh
	 5LO7KB9gexHwwhe3n+z5Y78QpKp+ZWoj+ThvS3gbCATAe/w5gzqbR2h2gbhfrUtIhQ0Vo
	 NxaSrkVH4k3N/byfPOV0cKPwkoauoFnTE7Nb8eIVBVnci0umHJ7vDH8P/nLg+HcNo0VKN
	 muDAISwECnqH+/xlzSXoaoC3GM2GDquSqZ0ahipRyM8KikNAuMbhguiu9tgVy/+Oe1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
	b=chkFx5sE7xQ3OCDKPAJd5BAWPhiR17F7TdRW+qWb9dmWaiKsUWJAZjZwkf3Y/IYB/8o3
	 Vg+MGkbwqjbEwpULvv6hz6levXqB9DKcacbP0r9Ufvo8LCduEVO8tWM4XCJH1x8b5Cnpk
	 7uKIEiinbNwcgYzpm4J7aFjlbWl8F0XSp45eQIJMXZN3GrxnMP2PS+dUhOaG4BGbysoMY
	 /8ncm4xYGysHy/B6p0uFR1kjgeo/4+Qb6RudW74BRrbF/62tbHOpqQ6myvs3VdGdnORhY
	 STbLJdrQfetOLjijYPf3Z1CK8zHzkL8MNo9l2z0VXg2fDFeNPH3mJaPTux75XKQJ/nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoA71lKs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EyoWeqEK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE9B606AA1A
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE9B606AA1A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoA71lKs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EyoWeqEK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDju60962910
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=; b=CoA71lKsZLb45kk7
	IYuJl+xWznraCAWfrWLLv4SiwHBJDiuQQU2GY60af3z7iUvTi+9l51y3G98HEGEI
	cN3MiS+s3x68i0M/Td2pcINFt9mkw97ZGx9zAsPoZ8AwflMsZOwMyOvqQlHciVM5
	Tu+fqe2GxFULbg8ObhrG8yivuDZQJnRlev8KaYq6sNclraMgZ7ouBpvNi7ReGHhA
	rZ/7rjvgDr4/w+sHLXTLWiyXVaU+l797vWrGE2mNXbuwBpOtTp8Ot6EMHfAiM8Fz
	kdly1DorWKb+PTWWIcSxOPD43SokOIeU4aTvL2lIIn4hMUtACyXc3MmzdsyyAXJQ
	zclsWQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjpk9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:24 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d6036854so7703636c88.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259764; x=1797864564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
        b=EyoWeqEK6qOh+/BOWJA7nicN/Pl5rwLyAjzhYAF/c01aEk0lI8et/PbSi1aNt0/ZBz
         mCCYq/NPWyrnRjpqQ16zdVEjorkORMdcg9h6KQzHwK3Fygxw0UOoJMo2K5Og3o0VJ6WH
         5115nJqERtBWvkGHSYMe5RXSuhXn3HDON/SzbY+wrUnTSTkY7eBpBdcLbiX5z4ULQi+S
         y9jkMzo/6B3PrNEFLU2TO7a3Iek4/7B/RR33X+Szj5Pr27fBSAsZk/xi6MhHoyxQpPez
         37WoeWENddfsW1EpKeJ2QJbMtRsWZyrXgxwBG+zhiBqwk5c1zVUaLtagMNnGlUCbjD5u
         p4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259764; x=1797864564;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EkBhGumrTOj/mjxPp4Xa+/NmxYPwlDYtUTSf2jxN3gA=;
        b=Rk5LD1ePUQQUDJsnds+xR+jeVGZUwrQXALS0AifdaTlM9V3YSyI85RZrNM16sygVoB
         yoYxnCOQQvtGJbYyYbUpd9bXU9zZV5S2C/FF4SomghhxVhrgzqNFKluoTb3awWSXVi16
         c8PA3I6xyzok27CNj/8CdJdwLQMQK6omA0wm0k8VQV7ABm5MEGM4BDcLz3At0B5MfLw5
         1b83ji54KiTeaWseRLt6SYhEEd1AM7p9t80OLwFCrLe7VMY+WIEx44h2ZHILQyhnZEVo
         pXdxo8f3VEStkeyT/TG9/5eQpdDkgmevQwuwodkZwTjA4RBC7V103+R/wSlz6FDG2SMP
         FITg==
X-Forwarded-Encrypted: i=1; AL+hErFnnXBYyLcvY1OhKoRyoZ4AhHyP7X8nSQ+iNCvMQ063yZqE5bAs/VG8N49Jypz87b6/MYVu/VKE0EzVAm4z2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8XaNSZWUTara1qNLPcRNw4+NBwCa6t2rxxbRK40SjDuCdGiqaH
	Pkft3i8JAoBMG/qKKwJMxB/3EczvMjZLUnn40kE3Cq2/wlUFySiYDir2mKOkQYuNwKSZjSle1Iy
	wuIGutia6XAmUYUSh8aWcgFTYFbIVjo3n3U8Mr/OH0yYrPWuASaYoOcglinhn+dBxr0DINg==
X-Gm-Gg: AZFdTZdEzPyncwzG3G4oorwZFL/1gEH692R1DaTPOBblILGGwzAhlH5HmpI6n71K4mu
	64bxiQb90K67ncKG0ECUDQluEM8LJvWwPJHEsXn75ErPE4qkp5EFv8u3ZlcFdbX2R9vxz/+vlKj
	9R0nJtHQVrxtWv4MXKa0zH9E7a63bPGemlP5sBKJm+pH1U2651g2xKHBJn/lN4hqzQsADI0/97A
	tYYoCssNhFZSFHcluytYBmlWo8vrzKUkIDtRBLDqN0EyJ1oicv4eofGNugpqWLak0sxNcId2oiJ
	Qg37x2l+zB9d4wzWWQuFOdlh+CIBb4og9D3Z5u6/yEXHfZ1nNqAL9Hw9Qf7dCgUi75a4CpZiovb
	OJlMhodwYMzuoqwFbr1g5ne0iIg+ju9DkZOTKZYrlAARAe+P6vK3CO2ICQgd/GpuH0cByFlwLVH
	jK7ZVPeVS1P/tWvA1NYdkPmGjTMtszFSaEG2N3Qw==
X-Received: by 2002:a05:701b:4242:10b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b62536d093mr5360337c88.38.1797259763238;
        Mon, 14 Dec 2026 06:49:23 -0800 (PST)
X-Received: by 2002:a05:701b:4242:10b0:1b5:3878:aa29 with SMTP id a92af1059eb24-1b62536d093mr5360299c88.38.1797259762376;
        Mon, 14 Dec 2026 06:49:22 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:20 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Hongcheng Zhang <hongcheng.zhang@oss.qualcomm.com>
In-Reply-To: <20261106020809.3580396-1-hongcheng.zhang@oss.qualcomm.com>
References: <20261106020809.3580396-1-hongcheng.zhang@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v1] wifi: ath11k: add usecase firmware entry
 for QCA2066 hw2.1
Message-Id: <179725975986.517218.16324759142945396652.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:19 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX7WIOftOhAKbf
 6SC8ZsqElIO/BBqNG1j5oIjCjcdOJ55OL36pZRu3hgcSm5l6UtqtHWLLzzymOADFP8vIpeHboys
 fFqtUUe/jCLzszC5c0I8ty4TBQNt0ac=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXy9Wsr02yKR54
 yO8H74lPXoAX5hBFaK0It1LZQ8pXphn9ybNi+5abd24DbE7yWlpfKGczjSAJU9yroAoFZGti0Tb
 eNQjB1P0AXdR7Jh93yMcXWt8XK4RzC8yMvMDKGTQVF7VQwlH2WpZijvbLp0zEmchSSA8JRdd1jO
 O5E7DbOBCzr0jJHL3CXX7VsMiJEgne+sPfKKnSFs77ng71sAhq2EWzyKSMhlGZMB1GCxGz7HRwi
 eGKdgOGoOmY9ftt/54OjZQZijVIlpfrSzPsRdFsF9Wgti9bbKhu9SMSQQ/+hUGdLGi50wajvG62
 kfLt6o9ZZy+3FE4uZZzcSTrIikEwPEd7T2sLhoJElxs9EdFS+nzSHsWShOnwENcuLK1a9q4AMZ6
 TekqnMAFdSSFFDzl4G2/Ag/2CEOsKVqPVMReD/dSUZ+ObQifL+EPWxIkJY/OTk7p+ZfqSDxFx6p
 bk0f3vY5/zFaybV6GvQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b2001f4 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=38uOJd1x8bnEsvVciosA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: Be8tCFS9P3zohnuPLHEbBZ2vYuSgzc1k
X-Proofpoint-GUID: Be8tCFS9P3zohnuPLHEbBZ2vYuSgzc1k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058


On Fri, 06 Nov 2026 07:38:08 +0530, Hongcheng Zhang wrote:
> The Monaco Monza platform (QCA2066 hw2.1) requires a usecase-specific
> firmware variant located under the nfa725 subdirectory.
> 
> Add a new entry for "arduino,monza" compatible string to ensure that
> the correct usecase firmware (nfa725) is selected.
> 
> Tested-on: QCA2066 hw2.1 PCI WLAN.HSP.1.1.c6-00302-QCAHSPSWPL_V1_V2_SILICONZ_LITE-1
> 
> [...]

Applied, thanks!

[1/1] wifi: ath11k: add usecase firmware entry for QCA2066 hw2.1
      commit: 1c1e3d853d313aff1326050d2939665425a046d7

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

