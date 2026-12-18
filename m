Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601864;
	b=HvGWe5tDUP96XMkvmgyWSb+XP81lw3pgKfsMdEU/8SZk6Rre7um7VZa8JxtPNTwWaumk
	 3ksByqxw+VFVkea0jEVjbxgFxbx5DTEMyz/mXpr2kFNQ37i2We4LY2kKDJ4Rc8CgktIH4
	 JlJ3bAnY2sEXVnEI6X6rcDtvLJXa402RkL+9MrPjDweNlcdCLkgiMZsZ9n0/tqTog2Eg9
	 CoNwMFSc7sUQRjsW9Lv7kx2Rfj8GRoUqc+Tqj2nQfuwIg+XHOyn52JcGdEOqlTzKsz7qJ
	 +Pz6Pj6Ya2MqKFLywiIRZ3E0J/8OHkBlMJKYBA0W+tyk0ewYvNX2nxFJ7P5j07zgHkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601864;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=58xUTOFaLto+i7Tp5rxhKATtPQvYnTysZxwt8Sqg7d4=;
	b=aN5O+Vf22Z35BwTE5hbojPhI9oeR2OdKvYeHoBmwcsnicNDE7JpR7GsqNs7kLTutSIqL
	 1NR4jB9qyVrUk3x5iU/vYpPshKVf/DmWwEaJo/pRHoiS1GBfLtsk0T3U8TvMoCTJIYdQ9
	 z7HbexN+WOWG2mXVurgR3zpYIMVrSYZiSlpJ/tTIawNZwP1Yy1QDy7CMrf4rNtQ2yrhXk
	 FQkFMPmbGs14orkpzt8Lxf7QXjYKpclJ/z+rO2baMNlgZxeaQl/BbtTvNOz15tVIxQkit
	 X+Mn8WYfxIgFq3ofB6gXeIjAoEKJsbYWczhmtHe27Gxu5CJ85nQ5xjyYXO+d/ddmliw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAccPAWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204F4606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 13:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAccPAWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B29181F000DB;
	Fri, 18 Dec 2026 13:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601863;
	bh=58xUTOFaLto+i7Tp5rxhKATtPQvYnTysZxwt8Sqg7d4=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=TAccPAWU/QCSY267kjJmo6OvbxVie2keyzwIcw6tOH86j4AkZnUINLHle6p3xd9rS
	 BQn4cK2vJHfoI7t6JTMSBmOEC41l6H74rz4q0KnTmnX2cD9YFOUYbPqtYjQuOcDNFQ
	 gsGCtGX8x6mJuitn6fp/xgbUFrCdxNq/gYKcJHspP+pXG4dGf2liEADfNxFo31nf/h
	 R10s4jP9Kkvw5OULj1kuCq4nrcesWh6m0oBKO1/p1Vy4DZ3bblDEWFzliQpQdwA0XD
	 kZT6ZAIOf9vqGqRIFsuagYbxnc09yPXLCAHc9ob9MNPsKIXLP/aEgZZyROwQPHVsz1
	 JBttPMWjpk6QQ==
Message-ID: <aff5225c-1a77-42d1-8278-2524053ba98d@kernel.org>
Date: Fri, 18 Dec 2026 15:50:44 +0200
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] wifi: ath11k/ath12k: Fix MHI leak on power up
 failure
From: Vladimir Zapolskiy <vz@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Kalle Valo <kvalo@kernel.org>, Carl Huang <quic_cjhuang@quicinc.com>,
 Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
 Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
 ath12k@lists.infradead.org
References: <20261031224009.2323055-1-vz@kernel.org>
In-Reply-To: <20261031224009.2323055-1-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/1/26 00:40, Vladimir Zapolskiy wrote:
> If MHI power up fails, for instance due to a missing firmware file, the
> MHI device context and the RDDM image table allocated by
> mhi_prepare_for_power_up() are leaked on probe error path in both ath11k
> and ath12k drivers.
> 
> The fixes keep MHI prepared on the power up error path, so a firmware
> crash dump collection in the reset work can still read the RDDM image,
> and release it on driver unregistration or before MHI is prepared again.
> 
> Changes from v1 to v2:
> * fixed double unprepare by introducing new "MHI prepared" flag (Baochen),
> * added a similar ath12 memory leak fix.
> 
> Link to v1:
> * https://lore.kernel.org/linux-wireless/20261028104336.1686334-1-vz@kernel.org/
> 
> Vladimir Zapolskiy (2):
>    wifi: ath11k: Unprepare MHI on power up failure
>    wifi: ath12k: Unprepare MHI on power up failure
> 
>   drivers/net/wireless/ath/ath11k/mhi.c |  9 ++++++++-
>   drivers/net/wireless/ath/ath11k/pci.h |  1 +
>   drivers/net/wireless/ath/ath12k/mhi.c | 14 ++++++++++++++
>   3 files changed, 23 insertions(+), 1 deletion(-)
> 

Gentle ping, it'd be nice to get patch review of these two memory leaks.

-- 
Best wishes,
Vladimir
