Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249426;
	b=ULuYLeqIpnbNXUbaLgcTSd8HUBFCrOpifiUuResy4M06JTvUKY9T+LSk4Cz/0eu/nFbX
	 FqexgmrcEHFmPdn49+jlTdCSuyvI3UBf14X/opxYVJTOA1CT5kOxhby9FJcibKgCoYosZ
	 l3pZ57eE1F86/clY1Yc50H+2va9Bv+hrSxlELuMTl5a7rdvVvdmP4N/gVXzzURDoooNWL
	 AnkJ0tCziWBQD/mhZUFYGOYyIg44v6K1hZ1kKwzO8MmlwpWc/sEL3zgcg0xw3EzK6yta4
	 noQEsIGIxLfA0m3Nv7pS9QqpsilPGjdx+i7riq9917V+BgE+1SlKgRDEe4/Tc7Y9uDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=atZNqcIxcJKajNcgz12OqrjEtZZycNTqQZyDJcUcliE=;
	b=GlVBMUFUn12DLjDu51Wy+rq0af7VpmMNafgG/Klxx1MalbaZ1OUAA7KDoolEi+TxIjT/
	 EHvxR8pS+wkj3q0R4XzumK5cs0GpXB7AzaoxvrVi2WjHwS3SjzQMWkfUTroUdfOq3FJkW
	 6/dvzyDRut0j2ksrNC/8C4jz9xw2mDle9IyLjScWuQZHvE40TWivRPoB00LNmnRuM0OYG
	 KCfJQ8/UUH3rrQd0zaGzQ82+UOBB7GHVTfR/E+AWOBgOp6rw3QBZBfC9ew7oJL+slXUIq
	 7q0Erd35z7CyUMP+YQS8GmOz/p4TPobIzv03riSmttNkBc7/tOnWZc74gryTCidrV8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0begO3l1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A382606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0begO3l1
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-716d052dc23so1365887eaf.1
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 03:57:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797249425; cv=none;
        d=google.com; s=arc-20260327;
        b=JGZvT+WKdzcbBx3gVxMo0Ov7tzZAmxXGQlPdj9opp4mSMVDA2/AZA5o7slXiCzpBr9
         A0KoRTJH0SHnhBThFY2KVPwmPr/dPBjoQPAePaiori56fPfVtQa4IXtLc9arIVU0gKfr
         /Lq/UNqPBJjqw63MGZ1GHrQDVkzgSHILabBAtVJEaLNuzBb/9CjmS2bid8idQ/nclHbZ
         /yIQxfoXjSBlmsgnLyY56miNz5mD7qUXJ/Q2D6KWVxAKjVWli4TCBLwg1xkn9YxdRWBa
         FMtHtWCGKzGDZ6pX5q6dsNuXiXOjouc7nxgqXrg0KDqF0PCpjbuFELIG/oUtPK+hk1Qk
         7hcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=atZNqcIxcJKajNcgz12OqrjEtZZycNTqQZyDJcUcliE=;
        fh=j1+/CVleSPsz0XeYbCcjjuRllRVlZChGk0exq3f0knw=;
        b=WRtgtVy3UvIrco/IEBmSj4qIKLbAdC8YSH98d+c+YqBSNOWmMnRv7DF8DFS6dBUn6+
         zSSuPKG8PnlX+TblyhRukV3oFICBmY0Pyc6Aglom/G3QCgxa/zw4wu4CJA30VFNrAzlz
         PVswDZIbNf0lzVyDul0NODNXKU1bVs5rakCP3AXXllDxV4lU9Js4k7+wtr6cPfHftMvD
         9QRXm5X0FUXmAip1K4J09qYuuBiqBzFFSQkqPtoAjLO+vj6lIcnBQbej8X73+21XBYwU
         7lJ2tCpdaz5tT3X6y4R9oDzutJxEyEBcxu/qGn98AhEJmhGsk6noJfQIi5jpv/xIKmhe
         QquQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797249425; x=1797854225; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atZNqcIxcJKajNcgz12OqrjEtZZycNTqQZyDJcUcliE=;
        b=0begO3l1kOUXylVTuK92z2JMs6PEpTxZBn6OhaOKcNXxifyEmREdsO+/mETuIUqn8R
         xj2uKsbK8XkwBaOrbVEdV6RZ4PPRzHdhoCIlng749vaLAMoaYvy9Axh/BJQ7TD+UBp3u
         j3KKo+XBxYhrZxQXM1LzZ3YlRFJ+juPV6oniscEaFw6UNafv7ICWSq7PiLaJIX0c6KQQ
         V/MhwjC2n1v7bh0MjNA+717ZsUWOtljz3AfaqoWLHgPnTttXOUpKgzxT6EpLYtGAjeae
         LEDvDGqWFHcIBKsTmc7fGsYywNZTM6Rri1wb+gdRlwOXt45Qv9/kyEOMUpSbqvCOxXot
         R2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249425; x=1797854225;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=atZNqcIxcJKajNcgz12OqrjEtZZycNTqQZyDJcUcliE=;
        b=gTtTbQgdX2btz/wJOBntqJus2EiRqq3m3429r56I1s3X8ekKMPRXw2LszAUWGeCZtY
         MPYGR2O3u+12vbJCF/aik+gxQM+bR3vw1lWIFjC/AAdJgXQbNY40X5clnMlpWu7YHw31
         Q7ah22WXi1rRbdD5Vp+vf52X5gXTsJQkS7E6wg8vAuzgc+Pr4Z2zbxFhF4DxnwGem5I6
         OD6lzXW8YMFvvlwqVtq3dYeECtPGATwLcnuc5Wtd3oc+Q6VXTIDxchkLPOb98JjKKJRk
         rJRj853I01kIYJ7kjf9x4zR8dqvxsx+/oZAI1uoQx0tvKFC1jr4Htv3A7dPpTtMUiZKJ
         pKdw==
X-Forwarded-Encrypted: i=1; AL+hErEJVPHlzhQiYNXVqKbapnbhF0ZygsHBlfswJYAp3MiQawQlTDazNcpZ6e2QMmsUljcYMJf0Lf41Rb6B8XVFrw==@vger.kernel.org
X-Gm-Message-State: APuU4Z92eZVCRi/CQBaToIkUPg/YQ7lvfOaD60coAKQlkpj/4gGtL0sR
	ZDnIpUUncCe0kdH25AM3LBGNOvD7Z5iLoO2raAYTFNJRMGQ3AL/zEkmVN23ZGvTQHTsfxbcB6a7
	mSLIPTOZHjD4KxiF7eO0Wa/i1wwj+jso=
X-Gm-Gg: AZFdTZdPNbMgIQ7CShOpHkxsYDUw9nes7Q3Cf7VLkXENkB9ayGHQxN+qmO6lQfTqWck
	dtbcg72MOCxRWa0dLtl6SLLNDMiqzwb/9J11PaF0Mxkja3Y8UgLjF8jjV88DJqsnynkxGcmeRsX
	RBwwHnpAlCXQfC5qV7XtRkqpvW5tF5aWBJklZWjxqYzlbbYmpyOzeFz1oHInUtLuU8MhgVDdlke
	r5I9HfsCUQseIB9Y1j9+74+zCbze/uVUavorJ4/Y/u7lA5nowjFhZNZfAD2qlRqWinYhr5bK84f
	29tpujMWj8v66wwxNJehZ8pP+FuUloLs0W/rpnJE0AZjYVf8+zTB8Io1TnO77CqSKYs/XlTVDCU
	8E+88is1VE8wIrIpf/9PT4oWPq3qqzkulnxF/O69I59DbkTv1j+dqaAO08eGdoLZSTrQEtJNyId
	k2sWIojl7ELMgGUwS3wj5r06U+q/paIsGVYTeAzV3ch6caWnrYh+PRjAeOpnv4Cqnw3bGrFJjhp
	Rmu7g==
X-Received: by 2002:a05:6820:f48:b0:71b:cfa4:c1c4 with SMTP id
 006d021491bc7-71c5fc01d79mr6111572eaf.48.1797249424933; Mon, 14 Dec 2026
 03:57:04 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALe-fqjXwDwDmP4aq2WU3wktyOup4bCrj=hiZqDnV9OdmWnddQ@mail.gmail.com>
 <221b48cb-813b-4deb-8f37-e4d59f31ac25@leemhuis.info>
In-Reply-To: <221b48cb-813b-4deb-8f37-e4d59f31ac25@leemhuis.info>
From: Filips R <frfilips@gmail.com>
Date: Mon, 14 Dec 2026 13:56:53 +0200
X-Gm-Features: Aa3M54oML1WH0uAg8pV3aolGG2b8HqD3YxVP3t5zkWAu2W270nqhqi_jZkiM8MM
Message-ID: <CALe-fqgdTKMNdfuxFHj5bNXkorHAMEmWf7W6GFBvEB3cJF-+PQ@mail.gmail.com>
Subject: Re: [BUG] wifi: mac80211: monitor only receives on stale station channel
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"

Thanks, I missed the unmerged "clear the chanreq when the interface
type changes".
https://lore.kernel.org/all/20261208185646.3674775-1-josh@joshschmelzle.com/

I can confirm it fixes my issue.
The other fixes don't affect this case

Best regards,
Filips
