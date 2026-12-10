Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919953;
	b=sThePcQTIiYKMmvCcw3tpmVYM+hZTNYc7rILQWhpFDY8Tz+5K5Rrf3yaBtMEKqqzH9rd
	 lUG+5KfmMYoklys8X44qHaOEpDMF0SyTM9Xetjqd1A0afrRUN5kH7nDlpdbSoutNHVvDI
	 Td9xPa+vooMF01kU6L16lp19CgyA2A82iq0Fg7aD07z2Cbyh9c+wMSiQvbXNQfEusNPUL
	 g/wVHNdua3aA9H+iw7P83eVnbGoHlpkPJOe9hFE63dk88Zrv3fq5aD10+r1F0bC4XyO3y
	 0qYLscJ9pOPUrW77fbvsp98Bh+Ulmzl7LmJrCQ8PkNT4WwXsfIcQa+ReuLbti8HAT+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=obPzQHFy1L8FsQf/s4mfKfSc0xAnZegrYgrLUCJvQFc=;
	b=UQRXIwOOoxp7g34PjyFcKHO1URhttGfhDK+SX7q9PN3U7WefLpmKjIii4hZKNpjCf2Dt
	 T0MirR+Eh8wl0HLvC5lxgFsC71rDfdsTamRNbRwACrPI3YqYRELC58f/rT6gd8yRFEqks
	 pM0aJ3l7LrcHeuTOJEwPwxU18Rx1AuM9B+wdaw5lw5xo5nXa2wNhgRLYnCvgUtXMR9mPJ
	 Uo2oSCi45YwTI0sp/3NwyGfEw35oGz7eFNYlIq4ZL1oIchfJDp/iH/iutNw1Z7FO4Mzy4
	 4ucXYUhEAaXy6RdaElr7GY2WKZSO8CI5ZAPnB8aIP+GAhq61Fu7uAJV6yPdT+Rohuhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVdBwjAj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15CA606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVdBwjAj
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1357902f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:25:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919951; cv=none;
        d=google.com; s=arc-20260327;
        b=NPp/Ixhr3e2hDkybPAL6IpiXhZuG3xzEixN5hEOjkdxjse+um0F/6aR5dmwMgvi7PS
         sGlIvFm/btAR1aP15LTeKfJn9Vky3mFeb0AI6bvfrjHthKjoZdmnUCNbW9wAl800IiKI
         qll3kopYxdU3I90t3gLQsB+IsSaTNGvqyL2t++CHMIX5fhCYJEOadMqCQD7CAyXsVAR9
         XTDQz7s3M3bREdxBAsg2jEg/sBDwdYw4aTaOg9t+QDI14ZMTR2p3pLZ/bQA8LBk9eysb
         7B1q0T/xt7vrOYI6y16EUjkNu03yvQRU0Vb82Hh7de2VJrc28b0uenPQ25UZhTdEpj5O
         CWgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=obPzQHFy1L8FsQf/s4mfKfSc0xAnZegrYgrLUCJvQFc=;
        fh=cdGRSMRNsyiUm2r3gicWaJSkuOB0/1DXKw25sQ1dt2Q=;
        b=SlY/5eET4LC3sD2doCM1wZEUxydNhs3SN5Y/ys9UqAjCCuUOg68f08vOdBSSPIDyKR
         O9Et3HRsxbIED5sOn651RxtLBROtvZ6Dsx8qrBlnP8DXD6XnvhXS1rpAAOg01GEbn99e
         o2Jxj4KqeWyHYTIrmwDx732uatQyojJCVOvVS9TTBqTsJCYJkS7UdCxzK2Z/YOPoPEzt
         VqqO8EVS4dSRakYWlNHhd5vA84KiTZ6sHupme5pHBZ0bEAv3IYIHSys95fUIqygNWuDr
         Yc1S0JGrmNT8k2g2MY5NrYhMkhXmMLpCVXaJCEObFmrePoA+56lnjo4ndgMbzXFtJkXq
         bZfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919951; x=1797524751; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=obPzQHFy1L8FsQf/s4mfKfSc0xAnZegrYgrLUCJvQFc=;
        b=mVdBwjAjiv4dDomC7ew3ogRdQ7/zorSIPo3mbEOz7U3kytC3NwfP1n7/NOFwM8vnsu
         FfV9rT1PcsvSAAl5OA4XQZrxyYMSvR+eA/e3Jrhq7aGZgBM/9rX5mcvlYJme8PIHDdpg
         H11fddVqTPOX+YUJcYm6Y4tSi5E8DxdqRKHAaSOougpZBu/YNzFmwTjt5NngrzACoVg0
         WQMVHWVJqOwyUOk9LquEWBrmIkeBj9a3m8g2v4QO6s5P5UJejKCyHao7YuZg8RdZ30/V
         PWgR8x9MuSdZBDBnjYSUJj1fj3Q2XBcO1su0U1GKoUQwvmJaofeOWKtYnKNFw9jVzECH
         KtzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919951; x=1797524751;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=obPzQHFy1L8FsQf/s4mfKfSc0xAnZegrYgrLUCJvQFc=;
        b=aZOA2Cqym55Y0CZxuFYg7Z/crgL9tdl5weaizKXEoWrsFnukfLUmus9QgFcwYV5Bna
         i2KNZE7lL8JAhctG/y+JhXsBPJFXFB1RLDd6oFV9ami9glOabHuh7ib4riQHj35AEjsL
         ZVeL5R6FugbWtfpoZHexjr6ii8JUMkACULgVzSM7N/iPERvZlhr0NdR/L1v1uOeFGpqb
         yRIZ99i9j5z2r6B087jF7xXn9oX+SPdL51+dGmSbe2k0+IRrKkgHx6Xh3DkkBT7MhkLW
         4HEfG/VRLuWf5TR85rKr8fZyqd0RxrfaK6qOBN7trInk7IC9vQD7jWlsuwKOvo5dKY0P
         fdFg==
X-Gm-Message-State: AB4q+uFzy99jKctf9uHK5LLODiKdL8zqwGKl8KCc6UnA3CDBATgMsyVF
	I8rdi2r1AAMj+hLPSUoK2E0GUow3ZWg1/MoLg7YtBwjXYKeDz6XhT3Rnl/v4UGJhJ0RTatdTSY4
	yyjVLd5ib44hwVRJe0sNgk0wl1RAI51g=
X-Gm-Gg: AZFdTZfPMD0j5vL9J5poWpwWRm848iJzVVtuH77Gk0hhMXaZf3PM3LTvXjNQ1TJ8yzz
	T/TQPsK8X4EqkXuZ8FhvMJVSjVwxG0kATi8S1R4JHgFT/lW110zMtXXEoezp7kN69krfYg/kNAt
	cWACbUCDcmPZe3T7pTvwqo6M3n7SXGy3YXJ53l4dkcNqmMtWW8TH9Qnnwt6/aAly023KXDV6ys4
	iKNfLhmbQFpGfs9mBPec+sorNGTuOlWEQ9CFfaSD5VbjzUXZY2xnmjDEy4zEP5VY692unkkeAE1
	qwUw566NZ8WoKpgTNk8kmXmAdLiRBrw0DXfzXvUxXwLWRDwb0gkkVIgQsyLMfQGe1Igyn0LC0Ct
	vJvbNOyX9bI5d8BKiybSmB/poO3n5llV08YpMBsM=
X-Received: by 2002:adf:e408:0:b0:4ab:7c3:105 with SMTP id ffacd0b85a97d-4e045d612a3mr8884039f8f.22.1796919950962;
 Thu, 10 Dec 2026 08:25:50 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125083742.1355074-1-maoyixie.tju@gmail.com>
In-Reply-To: <20261125083742.1355074-1-maoyixie.tju@gmail.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Fri, 11 Dec 2026 00:25:38 +0800
X-Gm-Features: Aa3M54rYKkAfeNJeI5vOTKPoYvyGJ9tcCBK94-TuQAANknqjNmTDMFVBtVPEiWw
Message-ID: <CAHPEe=E2yQzy9mEpyhRcb-vdrag7j_W9_2u8pP2hfyXN=dLkLA@mail.gmail.com>
Subject: Re: [PATCH iwlwifi-next 0/4] wifi: iwlwifi: validate more indices
 from the firmware
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org, emmanuel.grumbach@intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Miri,

Patches 04, 05 and 15 of your series of 2026-12-08 [1] check the same
TID, BAID and TX queue values as this series. Patch 15 does it in mvm
and not in iwl_pcie_reclaim(). As far as I can see that covers the
cases I had, so these four patches can be dropped.

Did this series help with those three patches?

Thanks,
Maoyi

[1]
https://lore.kernel.org/linux-wireless/20261208074852.2769512-1-miriam.rachel.korenblit@intel.com/
