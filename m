Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727000;
	b=fDKL09W4jSvSBO4r96i8io6Z8Zpckf1FAyXYSujv+5HTlx+fqw/eLr6AcQCqyxlbFEIr
	 3t2qUQM7TBjryTRZ1u2i6ENIsjsWLCbKzmh3IPl8DC2Y2y3w+rbbGo2PfLVo7axOin3LH
	 WpzQktUW+H9N1pra19oPw7vl1v/EXUAd35qfeVdNqBvxQfJd33SUdXi/Vt4EvbUm3JWtI
	 Vh3vXPirBv8csgR1DDyPu7ZPhO0vO+zAJzUhr2oWQ6wnZQa/qKkmmYfhQ4XZkGYldCIn7
	 uqCw9kLkULRWxTP8uASC2DXBwT62t7Eb8tp84ivY6wVOP/U4mJd0tyKUYnHfyQIKZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727000;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WBwplz2wBkqRHjZ6fgXA0ZZQ1c196sDmGdctU4H0gI8=;
	b=31HN9lYar+4vGuOI4mzdnkscpx3DvZhpar2C2wWeU7JgO13RipzRlDR3XRAepD71Y/+C
	 CC+KnXT5m6VKG31RLYYw4O7KiW3YvhNVY0x76K5gqLo+K0IYT4uQvTZHJXYmSrWJPgedZ
	 qYJ0aCb/ivsdc5JMp/yiEXE/hZwO7g3IJ/QL90WewVxC3eBxcrZQ7i62EvaC8lgQcll7W
	 RueynVPZwuSrvwRUuvT3Nbxg5+BoFWT3Odga7YDgcE5hz3vv75matlDVpo6myuhQBeiPr
	 /KKZ6k9X/qK5FyhfQ4bzA5GNqXiSHkEvz6+pfa5pHlXRX8PXMz0BQAqjbaYX8RA7ntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n9ZUBAv6;
	arc=none smtp.remote-ip=95.215.58.195
Received: from out-195.mta1.migadu.com (out-195.mta1.migadu.com [95.215.58.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463AE606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 14:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n9ZUBAv6
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f/EPEqsiafVq8332v1FHdXutNgsdp9TOl1zOA9a82lg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798726997; v=1; x=1799331797;
 b=n9ZUBAv6nGWH/+yyNj4j22cK1A/ny+3vNFlbH4PQu7ywL4BZd85OvY+R+7bDz/Nwn0icEvS+
 GwH6sE2UhRI1/HAMlR7lcpgmY6ESjaV4dm7pvJyQ7QjoeZ9JC1zqpJTll7uOwTF/J8e25qHxp4c
 AkIsFyhFyf4KTdG1LV7C7pxw=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce87dec978231b1f;
	Thu, 31 Dec 2026 14:23:17 +0000
X-Mizu-Trace-ID: ce87dec978231b1f
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH rtw-next v3 2/2] wifi: rtw88: keep the TIM download clear of the TBTT
Date: Thu, 31 Dec 2026 15:23:08 +0100
Message-ID: <20261231142308.94115-2-luka.gejak@linux.dev>
In-Reply-To: <20261230144342.3746453-3-mehmet.fide@gmail.com>
References: <20261230144342.3746453-1-mehmet.fide@gmail.com> <20261230144342.3746453-3-mehmet.fide@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Mehmet,

Thanks for picking this up. One comment below.

On December 30, 2026 3:43:41 PM GMT+01:00, Mehmet Fide
<mehmet.fide@gmail.com> wrote:

[ ... ]

> +	interval = rtw_read16(rtwdev, REG_MBSSID_BCN_SPACE);
> +	interval = ieee80211_tu_to_usec(interval);
> +	hold = interval ? rtw_fw_bcn_dl_hold(rtwdev, interval) : 0;

On USB, reading REG_MBSSID_BCN_SPACE takes a control transfer. If we
put the TIM download off, we read the interval again on every retry.

Since we already have the interval in rtw_ops_bss_info_changed() when
we write REG_MBSSID_BCN_SPACE, could we save it there and use it here
and in rtw_core_set_tbtt_hold()? As far as I can see, both readers and
the write are under rtwdev->mutex.

Best regards,
Luka Gejak
