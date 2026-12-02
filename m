Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232989;
	b=LSxTnqitgwW7iU9i1m4cGh1vqwgi02ljRkP2b3tXj7ruxQM+BpXdjLVvH3yQjDbK13qu
	 hRrwyGhFb5MLMa1KCVe32wD2g98NFErI7lN01FdtIGsrLP4rV6B/mamh31wEy0nQoy0np
	 cmFXaKjWzBQdn5HKkZUTeQFKv2lDZYpb5G2nwg7k3dUVb3fdRrj0w1WMGOPHSKB8cnybZ
	 WKFjYIW3d6NL2xU7cLgvnWrvLLej95sZ1PGCfGoK4FMrFibJiZEFsKV6lOHtZmlw3e2Af
	 m2W9aCt545m9B4z454loe9QiWTHjmBembde5OImoHcd1reK1Qrdgps6aGbst6u8kV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232989;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=;
	b=aR9D+bJ+WBNdYhKZJ4Jvo/Z3M9wzBztNJXDQaP8MocwHJhNQWVfobloOchkDjKWPmVlc
	 eaJ6BBqkDDn7kFdflbm9MGjujyyEm9VZSlSq1IIGQrwNIMa1HsdNHqOBfNS/IzmZ5jmkF
	 t0gV2iyT+KrMAZdk1yETu8RVu92a4uy+FQEdVx01RLXPwY2Pv9fJFZvr6MNqGJrAv0FBn
	 d9wbo1ALjuJ9FopC2778HU7eAOOnVYpC8iKlD8VcwARh4WbqEEu3QMl4yju6g8zXnNjdn
	 /aW5CS3VpDz4022kTT+XobAvwgYjv1saF3tZD/Q4wQ1hXGmhfRHlDO00mUm55nPXloA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMzTo8eQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrOvI67l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA1A606A322
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 17:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMzTo8eQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrOvI67l
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2HaOYd951040
	for <linux-wireless@vger.kernel.org>; Wed, 2 Dec 2026 17:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=; b=pMzTo8eQFJJEHCFf
	qfX+zelSIm9hVJpVxaovmct8ZQvk1qe5vHlt7VuHkZeUb8TYfWT6jZdEW4yz4V4/
	caqx2Kxk9H+laEAs+Xja9yDhiaBqzlM7WreWzf9ek/twT74evmTt3IRgSODLZXW7
	eb2snDQxXEqL3G5RGJUhIA2jTPr/M3G4SzQmdBQPKQJbX5O8tNDLim/gssUChSV1
	BKFqAzLRFZVLjV4yr13OIb6CGgZLSxYLwBsN7rr/wGjXdz7xsBJO+0oRpA7Dhm2u
	vng5Ie4zV8zw9eOxQ4uD1GeYom+E1dyxS12YA9Al8ionPzDQzYHfK6/RT3alc8bt
	HUFszg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp8vrd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 17:36:27 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5b37993ecso8779776c88.0
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 09:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796232986; x=1796837786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=;
        b=ZrOvI67lK0GKOEE0UcNSz4xbmrgmjndc7wO2ypCk7LDOezy+zx7JjxyLQsONfW+Gis
         O0gdx0MvgIDEl3uzB7F/aq6uipuX1ZzrOcxB4/7onr8abk8XD7lQl1PpXi3Vlx8uHyFO
         JlFr6jDnoX/uM4s9lvHuWCX+uX4L+kUB119C6fu1/DoozdW4bPcpSdsazQ47/1OafkQG
         Gynt/j/sXFDlkED/lpqXdFq1bEgdkDvVmAOxyfeSAxUSi5a6F5ERkGIfdZp51ixq+7e/
         6C6HkKM/mwoGIyhVoeJn3vDQHHpaJh3hHeF4iAV5HRSpmJcncJjLorvNjZc1iQLnUtBf
         p7mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232986; x=1796837786;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=;
        b=sdIyAj/pdNTVCE+6XJ7QQ6ssPP1zmHaZGHrYBAZ7M0eVrJfXrxJqnjeErnNyfux2rP
         4FTcFsDvavC3qLsepwGFFqdjF2AOGKb6TA2g5DR+hVWso8qZNWRNVQYFJ661xdBcNUSO
         y3eyi5fLkeId7ynBpOsdwWzGYuRWgIEn5iVIDsy6A3B079rlDtqSs5ULY2G/YouUKtp7
         9pQ+B5oMWQdtQHO7FM1gM4QFaOVGBoEiLxKWIjUxpJZERl8n60Rfb0GOg347Hc6Lacg7
         3psYywiKD+DnHc1YEoyE1jVWMceofwAQrZEkn5Ij25NFyakOBKqLhtmz8PRyJSNVZQ8A
         D25A==
X-Gm-Message-State: APuU4Z9n2S6AxncXe1/W6L4x3m/ht7kIDzb9+eN29IuiXIsnag3NmvUa
	7jzjMPhutb8DG7C1soE1n1xCPYF59vszUEsGeYg0aM94Kx/tvG+p1BMWD+9QUsh26+oEnZxFV8x
	i7F/HlBkrA5hPHcY3Fisip0U/HVYAWVDE80ZmRGgZ1I84x/VippL8vHNXZeH4KNmvfqhrvA==
X-Gm-Gg: AZFdTZf99eD9xHtnSx3uxAG3GwNXeaATBuBDKenaSo7Fd4TqlImGav5DsU3WuQj4Q1X
	JVZWaDam6VXex+xs5xFPjcYJYIHbd9nOcar/eUCpA16xyJ1ClfmKkbskUmR2EYxv3F/FnhkblFq
	w3vQdQYnO3J+bk+/vvKiPw7O++g/E0LjEnr92OsFDbSipIU6Za5FcHEHEaaXJ+XpCd6Ib40tH4w
	E90fKB1oCxyUGQilm6p7WAeI1/fhZSDgdKnGDJ6Ij1aeD6GRnj/4k1gOMZyuUiQbbKgn731hVbX
	yD/KbYIbQRWMlrVd7sjuSBh3BIxPn0LqL0NFZbKzxW4Esl/8+G1WUjvPEch6acYHzpWkE1ewC0E
	pI1IhC5DlInEK1mXbRMcC7v0hEORHhNguz2zzaPbTEWd0Jjy+DpWXI8ZI1c8x303TM6e1r1+NJc
	x9d5sKO5ckcLf8TcVver24j6wtijdh
X-Received: by 2002:a05:701a:844d:10b0:1b5:888a:a1ab with SMTP id a92af1059eb24-1b5888aa35bmr26658974c88.15.1796232986301;
        Wed, 02 Dec 2026 09:36:26 -0800 (PST)
X-Received: by 2002:a05:701a:844d:10b0:1b5:888a:a1ab with SMTP id a92af1059eb24-1b5888aa35bmr26658944c88.15.1796232985652;
        Wed, 02 Dec 2026 09:36:25 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm94714471c88.8.2026.12.02.09.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:36:25 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Orel Fichman <orelmz@gmail.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        "Claude Opus 5.5" <noreply@anthropic.com>
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down
 on disassoc
Message-Id: <179623298491.1950269.3945819933686078961.b4-ty@b4>
Date: Wed, 02 Dec 2026 09:36:24 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfXw7wJPuC+CeoA
 c3mNhSeLdwxT7hz3EknuK5p9dA7L1R8d2Czw22+OeQGthtwNA4WLtPfIc9QxqTMHHJjKWuR0UXR
 dghAOqy9NNHLc1oTXOyB0Y+4qIsfHjw=
X-Proofpoint-GUID: tX9Pnmnba0xloa0-6sElz_P6KsTn2zwm
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b10571b cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=3F7I4GfNYABlCc5iZtsA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: tX9Pnmnba0xloa0-6sElz_P6KsTn2zwm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX10F2GkzmNc+l
 tPSJ1HQojKdFPVarC5Fe1KWvSbClBhnLd5V2oMbbSo8GHdF1gIud2NYkwpnK1woAYVZT5iRFZqO
 NhI0tuMhtXgtAlXqy0T+G4CVS8zY2/eJkrfE/8aZiNsB5v/r/+iXtZop6UnUTpfjt9Ejp7Nv/g7
 zc4mXaPdHDbRDJ/XlJ38jy0CNUntYxiWXZqLWSVj9IA7JjKoOPbMC/mHo0igyAZD8tE2nTRVXS0
 SAAWxlVcolTFLaj+sVrS2gLqyihnVGkgm+iZI9PFedIENFxZvA9HvxkaZGm6HI7t96+JwipjJTk
 Ptq/BWZJiR3aiUrS20IF6j4rGEhdB8PDQuGQJ1JFvU7SGO4a7ezB8nuNUf5BpIh/JOBtR6a5DNC
 SAxtaoUwr/pcoD7HK4pulsTkpivMyPZ0ZK2GPxJC5e2gKRrx0+x3JKvJ3fuYYMvu0jFLEAdR+zE
 r+U6m8yXDe2Gl/JXbZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020070


On Sat, 28 Nov 2026 22:30:35 +0200, Orel Fichman wrote:
> On WCN3990 with firmware WLAN.HL.1.0.1 (SDM630, Nokia 6.1), every
> disconnect crashes the WLAN firmware, which takes the modem down with
> it:
> 
>   qcom-q6v5-mss 4080000.remoteproc: fatal error received: err_qdi.c:459:EX:wlan_process:1:WLAN RT:3082:PC=b00c9af4
> 
> ath10k_bss_disassoc() resets the TXBF vdev param after
> ath10k_wmi_vdev_down(), and this firmware does not cope with TXBF being
> changed on a vdev that is down. Reset it first and only then bring the
> vdev down. A failed reset no longer skips the rest of the teardown.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath10k: reset TXBF before taking the vdev down on disassoc
      commit: 0517d60096eef290c65fa60a71bbdabd0fdc4e1c

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

