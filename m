Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259755;
	b=4D+LCq7s2RkixVnf3YQdurSBBR8SvSbMGCDxHbb23iURyo4J8At/SjLzTE9IJacuT39V
	 +Mj+QFA+G3N27JR82brSrd2JclbhUvb2v58OS43CfCUdw+sSyWxda90SToHnGa/QS3sZr
	 Ew1L/KnJzXU2db5quj5s3j3XwN3A76iquP+hHMGxjt6ESH+7AQxR+SkrqD5JXKFVX630V
	 EDIScRPOhyFkUfllYeRks6Mrq5pcE4rPBGtaHGxLcgWu7xH0wffR12LbxjC0koHqMUv+Q
	 /2/yGOvlcYuWqgsMTI8crI9oh9mNPOhALeCXrJy2V9YwYJ5eSkcho7XiJAGbyucgv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=;
	b=t1F4216xJEoUFggAYLeLUfrzuM+oNZOWJsn+jxrkBn0Rd+hoZkDLESGohbZdfvphwFuK
	 nK7+bQLvw6jwzi0qzjS7XclOh5hEDUoicPw8504SdS94sd4i+EKxUJJcR8pusS5wWJh/h
	 q4EVYJSPkLqTwoJjyWWsmdALEFyS3FCBSmY569zOC2HOHk93eZRdypl94T+65wiubzC94
	 J8QfR8aiJeOWWsHatLC1rNoVJ8NNxyRt5z0Gle+ykiawcnjdO0SebX4gPaccBVPpNkZue
	 Die4DjdLJ/V3lNZl9TzrbI44NCq6m2Rt4IJoNZ2yhXFIiFP6FSVhNTyGNx4tod1riww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SVSSMYgd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tel2KHum;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE47D606A32F
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE47D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SVSSMYgd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tel2KHum
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk7813637729
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=; b=SVSSMYgdy4oVLuWC
	OA6q7zkAY7CAwIjmRwShtPuailk+AlmvtWO+xpUCmiZ9EWM4YIvw0IpGV0myBZjs
	z1B1Un8pxCsvwckqHLFPxxU5MuUTa5w0L+Xxwpx/0zIyykY5grHcGI0JWx6jcPwh
	JRdieEoD61f/ZpQLwxFN/a1mz4Z8ygbZjes26sLpu7jygP4P+GjwtW9rfi4xouUV
	LSB3ZunupFS9kTsUObXPvw0hm8cbL6IVTQdFWFNq0R1CkB8Af35cnO0xf5TD7XyJ
	b7vGh7tZhg0CaJBdecoztcoapOoRX894Ejrtr52neZblnNWsRwACj2dGD24rPxDJ
	6CHgAw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd999bb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 14:49:14 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so6575862eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 06:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259753; x=1797864553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=;
        b=Tel2KHumpcBCnsatGFy1bvF/Tw8QGD7OOjc05cYfwUhdL4kbjf+fMz8kYG1Trwf/n8
         hBpvBcYr4yVat/nSB1eNLg8O2O2vabUl4ewCO8mVlZBEVTVWb61ktOYiu3/c39lH0pt/
         1DDlybSC38wzPJ+DAAJF4y5ZksFGiLPYG9wT9CYzP1SQvlQTuf/cVxsvN6WRVOs4rlbP
         D7BkKgFhUg9aXkL/o1Emf99vGc2nx+NjuZLItc2wCkk3ixCI5iQHSMOgfESjQBdAyuYi
         +DrWEehOgGx53JLIxcvBC3iZ36jKoy44UopIK2SCGJh+BdUhyweKdF7fSf6jbpDuzYwe
         4VnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259753; x=1797864553;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9OFxdIwS3bKNTQY4gaKM3bbW99sIRDXYh4lfXT9PAE=;
        b=WfWEuazqrU6f8sAipUk5SEUcEK1vE8vxVJQWC7U5M7gm1CLyVpqdp6J22F5BsFlJOL
         r1OduKfW+YEeCRObt2Rn4vLAc4sMZP2EChF3AaCyXIJz7tDbHoCN+vZFjqfIhLbtXEjX
         5sxGsTGUP20gnaXcw/rDUtbYuoQHJOUinwOzOSO/1GUZLPcafzwTMwn16j6OP/KG8gV+
         5QACjmrGDm2vOM4wfDeyy6rkDlK9Exdp3taAWY4Gb4H8aCtesYCOvgWbh7I6pj5fDQJn
         p7urPKwxdPtK1hVUlZ7wUE1Ne+vmR+0D23SrLLYC5I9NJ1kh+og6rWCrbqcr0Y++6FGM
         iLoQ==
X-Gm-Message-State: APuU4Z+/xsUOcAxDGX+qf06v+9DyHi7A314GpHoEolmzMPgrCrr36388
	22MoYJMLUosXaR2YkxgvqDMiMiZwSMsbY5kPwKxHtVO41xfwg4ipn/4u2CycPIqx6oAvFQEA0Qs
	zMnyYW3fE/h8mODV+f9nPDDRw4ZcRixqrmXOgblTM+LNR3pA3e87d381vqdHU5ygDkthR+A==
X-Gm-Gg: AZFdTZd4j+pk/AsR2o8ieQASaQW2Az45BymDl6og6qP0UzKLFYhbfEErxW+idj5gQWm
	dB8fXb9C5Ztfdz1eJKLkN1mziTSwvA1S4NqBAGVZYyLfzkdnXap9walnfAbxNznxNHK/2vunJy0
	PSH97hWn19WPfdDqk7VEZBNdzYSW6yehaBgrOfV4t0AWx/WWKgcmHcu6wPG7uu0ovTE7UtQxd5I
	ed1EggKPAZgehdpfiTLDncbZQAG2yRJ0tilliEbENREo+BE6D/RCh9X3esj5v4OReXH7+5ktfyh
	H7XSITCCbMtjF46UaGuOCpDzbxSwQVAgh22bE94EiAkXBznXWqimnWGzeiwQeV//dZlp4if269E
	QLB5F9cAmIA2i8eu3All9NlC5zGQSGc5gS1dLC5GKnJUwWSNZdZI1LhZFo/c0ASLtRHeocWBqub
	c+EYUuzRE7yCyd1OKtQwiCGXb29uTmJ04PjU+aQQ==
X-Received: by 2002:a05:7022:b18d:20b0:1b7:7637:2543 with SMTP id a92af1059eb24-1b7763727f9mr1581267c88.4.1797259753276;
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
X-Received: by 2002:a05:7022:b18d:20b0:1b7:7637:2543 with SMTP id a92af1059eb24-1b7763727f9mr1581249c88.4.1797259752547;
        Mon, 14 Dec 2026 06:49:12 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:12 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
In-Reply-To: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
References: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: remove gfp parameter from
 internal dbring APIs
Message-Id: <179725975179.517218.7422741486270491596.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:11 -0800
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
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b2001ea cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=i4HL1V2uP5Hfm6ze8OYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: Mv3QYMqhRbC0RchUSSdgG_HiBOEaiof7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX2MkKD6bNTUJG
 AAxzGID7oIPooyklLkywGbE4a2755EwCylgMg6pE8A0h8KGQ0g6fqsMUaYvZh1uE23AOqgV1GcE
 wuIzs0LpTux7dx2q8eMeZh5Gn3gLvChIZT+3QjZoaT3PkZ5XB/tvprfO+22wPLJGvUNkU4Vg++m
 focubDnDlTSGGKuOrrFM2D7oEIqs+Ag/XHgfo8YvOsTHm+N30UEQYhWQ5fits9c6u2m6nQBMmsk
 FCbIk+gWVjfNb94W5xdNWedHTAIvge8g8YGJoyInSjcjGTqkPV8JgAT2VizOCGaYmaHUcnVJH44
 Hli5+E5gC5xPKLEJxU3b/8pM4uwIDaXVMIEGuBnX5FVF7JsBsCo8pTteIrOehGDJ0eQv8vPx0CY
 NRBNkUVtvMMI1N/QTfqOWEtYSqnuykwR5RZr912CGS6uy4KQT7kvD6YV4sD1ntGmtLhHZO3zOcP
 Jxe9lLEA5FvZ4TAO3pA==
X-Proofpoint-ORIG-GUID: Mv3QYMqhRbC0RchUSSdgG_HiBOEaiof7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX26KRh9QRuCFS
 UhDcuUTk8F6hSIyn8sfnox4uvn/ixFgInJ2iZvY2yRKH2gLS/rEKEcUoPxGzHyL34O6mMYhUBrD
 JaI/0Vn+HCg4wVyIjqF/wmbIFq1AIkM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058


On Thu, 10 Dec 2026 11:58:56 -0800, Jeff Johnson wrote:
> ath12k_dbring_fill_bufs() allocates buffers with kzalloc() in a loop
> while holding srng->lock, and the ath12k_dbring_bufs_replenish() it
> calls allocates an IDR entry with idr_alloc() (and asserts srng->lock is
> held via lockdep_assert_held()). Both allocations take their gfp mask
> from the caller, and ath12k_dbring_buf_setup() passes GFP_KERNEL. A
> sleeping allocation while holding a spinlock can sleep and deadlock.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: remove gfp parameter from internal dbring APIs
      commit: f48b2752d0ae136c2df327a95289e083b61c0401

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>

