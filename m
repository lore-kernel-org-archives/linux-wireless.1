Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852833;
	b=ccGvTDf5d3HDojxiljPns7lHK4/cBp4XR8hpUhwzwLqCY/4wjbBNfn6WnN70zW/ypg5p
	 0gWGWWU3lubHpZIWf8lYoxW/C3V8iGxTn/lT5Tdafo6R09CR4ZUA5ZSapLRCgWPlpFIJS
	 Fq1R+yhYr75QKRKI1DY5OUd4EQo2K9Ns4Uedx/I8ObpZkfrOhQ+ifsNzFme8DbZzvK8Gm
	 UAgPsMlJxNmL0IN3GX+TMm5xXYwfoq19jgKV6zlHKujhe7PSXpjFu+dWYp2W4599jLhIt
	 dI7wumMKwesKcQSE9LJzqcvv0QSgtPZL0aYrhfrjc77OcCobRobE0eF5Sz1umIH4R+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852833;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
	b=D52KjaDBd2zq+qVQcSHLzDpBd43+VrLdMAEfg8+koyKT6sjNhujvPIYNSKR0uWwfmHLS
	 cu5cQ0xhn56Lqfi5gJBOnhkqt5E4vxagmYtTtgCKqEd0DR2r6QHEWFaZ3dIaEAzq2JVSW
	 zivESR2ajMTSiOtXb4iMaSA/f5YVe3BSSt31CPbAVx8oFIhbK3OuoiXF7DjZSH1FYJihk
	 AUmXDDvYEMhRGQKj0mSIZHATstMA2X7ixUgvx8nbPQN6XzCorNb2ySzgK+iCbf5Mqhw+Z
	 rshbq0h9omr5GcOFFBNfCfi9goX/fQnhxO8dIy11N4Y/ho8Fo/3Y0FuBhmjdn8e985A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P2dADfON;
	arc=none smtp.remote-ip=209.85.221.227
Received: from mail-vk1-f227.google.com (mail-vk1-f227.google.com [209.85.221.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D755B606A332
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D755B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P2dADfON
Received: by mail-vk1-f227.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so1135221e0c.1
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:33:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852832; x=1798457632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=RdoZvh2aZnNAtUpGXAlA+GXTJcLSDRT79TYROJcc98/4fSN/1FwC2yz8IHaeMcwv96
         cL8Zg1eTrmZwncuh0yvRp7pHsR5lCA7mvJKRwK/P0tF9YlFiXSBgULtssLs00soV0XLz
         AlcxTO/LGK8h9eb1G9L/V6fEWYb0NckQ/JS6DbEnspLVoybm5ArH23zifLYXBWL7FbW8
         dHe7vjMy13DbfpJw2LfGG+5fS83cX+8TLD9eVpr3mG8hytcysDWUP6hpNHgKoz7xLW53
         DHvcCrwKtfamoeJFs/rTmuDKwn14TlpAN1JHk2/35EetZfZHW51+ik2mBK5cT5ZiCm17
         BoDg==
X-Gm-Message-State: AB4q+uGGWoUp3vQ7aUrWJfzFThH5bmj/r2b7af7vcvsxt6M0r6qp0gkg
	0bNkfBp7398MVM0ZJrg9kllaK7sHRxTiLscFPUweBUPqMzZ7mrtowT6aXZfNcd+2L8N4+20S/xX
	WZu+qxzkEJgQgjGVzPQx3DtXlctQNRO/wDxA0upG+SJv8VoYU94tBszTWP108JR6T2kkHsN8EIN
	Km2KwWnZSyC51VyjKiKxVXdUscNdPzGxVagXTWYpmrUyIbu+1F8VpKaFuEmvOqZlKFgnDDlDGs4
	9IRDF6bX5q2l0RC380BzQQXqvZQ
X-Gm-Gg: AZFdTZeLziRnf85PdUJaBLN/FtSq+kGb0KQaQ/bgINJDCezAR33WXyZoLLIbvdNLrVp
	Phruo3oQhsKB5h8/kKIRWNz1yLQ7Zme8LYNfJoMbdENrwU0cNI6z9hAMI2Wo13sIz8jZrQjrG7P
	vTlEv6svRtetlh28LzufNDPXvH7akzVYyaX/ZQIIgbcm63X+CqRznVXvFcjhNIAeU1n01kZvZVU
	wYmlBdX3ShXTUUcavJovxHLKIOdwTZibu6j+MSz8F9+0uYPOeEw2wu8Qpo9en3LnghPaBpO8ry8
	hVPmgUXLmlO/25c36oWJOruG27FiuYjJU/Y955TK6AbwWZ4O3RZch5PL9MW1G1F2kOUSBdGDO1W
	9Mns9MSmXC0Fbiuzi4yQHvK/HVdtRxIBoGvB/rOClpTvhj/vZBrojSkobM2xB8VSORoj09MkSHW
	xodliesRRSNKdzuFNQYVB0uv5530A3sdDlSTB6mqtia7HVlC+38fnl
X-Received: by 2002:a05:6122:2088:b0:5f1:d7c9:e92 with SMTP id 71dfb90a1353d-5f1d89670c1mr1752523e0c.13.1797852831578;
        Mon, 21 Dec 2026 03:33:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a359240c96sm341436241.3.2026.12.21.03.33.51
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9523d235933so188449785a.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 03:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852831; x=1798457631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=P2dADfON9m4Rd1r3EcJfWJmusJ0o/j1vDb5k8YdOwUPHj4frnQiVN0ra/mxqPK0+Ou
         i+6ZxAMxprH2nXOD7tKP7Hu5CM+/M1Gn4+r+WGhYYXv3t2twCl2E8ugET2FHoUrgsJmh
         WEShi+b9TeNfOscY1Sk0BEiv29SaDiiJAKFYI=
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273114085a.30.1797852830942;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273109585a.30.1797852830358;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 12:33:42 +0100
Message-ID: <20261221113346.3527575-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-3-dev@deq.rocks>
References: <20261127173549.29335-3-dev@deq.rocks>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 18:35:46 +0100, Andre Eikmeyer wrote:
> With host ready in the host capabilities, the BCM4364 firmware halts
> on this doorbell.

Thanks for the follow-up noting that this also halted BCM4355 firmware. Please
send the corrected v4 logic restricting the special case to BCM4377 as you
described.

Regards,
Arend
