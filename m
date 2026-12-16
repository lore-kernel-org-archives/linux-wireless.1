Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420391;
	b=sxHSl4D0kkwNqDIiQ9DfVIqCaSH7nBRoLVVlYytoWy101zhou73IEQRhAPhkM69a24mm
	 ucRUNEux/uDFnV3j1xp6ZqhND8BhoYGT/g8AX2ClN4ox5jRLFwHpoPg+oyrL6HjqXGKu2
	 lz1j1ErocwafveLhszL8NzXCWxvYBrqAo+nIh5TOjGE4m+8YDN1yZkYpPcWHsBxOCsZNS
	 /qKzLIZSIw4XVOeGxFWOJnThtzHsS8RGbrAAksjpv/okXgWI1QVVBOlQtKTUi/T3SetW8
	 j6DYegl0UXfaeWtDJQAbLPDohTWo7HXwNDh9IB3B2L7VyqbP33tB8C5R7cu1epsP9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420391;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
	b=m39rLjSh7slWvuIFOMpRvn5A4dVSi0N2rQQxSvxFi1umlNiTMED1l9ZjnHneubh6T+n2
	 Dc+Ekf62KP5ImhgRZEKzvMukwhlxUZLPXPJyeOPFbt0Zcng5j28wt4V42jmEkDOlAzN2/
	 uA8ZCMQ5sutGWEncN0FmlmwU6BGsSYfsLpbYSZoRCcgLmxO92z9nILYCu7Jax6wJWxX/5
	 hiWgpYepwQzA2m2y4UNoh/oSs+vffSAsPLDspQQ8o9IsE9DgKrZJjxtGaWqVlwGicATuK
	 KSKwiHSa6fvUdU3HPZa2mfGb1PZ0m56Bm3OOpSwwfDizulq/SLCeVOQIts3qcAReQFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gjmuoAs+;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95A4606A326
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 11:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95A4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gjmuoAs+
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b413997581so1058171a91.2
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:26:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420390; x=1798025190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
        b=i6DIFTLYbkKwrahvw/QJwTxz8XpYAfiNipaMgRBItM3sM/CtlvkfjIPzeYt2zGtEcT
         KqTMrRZq0hoDYsUGzOXYVXIwgJATA5XlPYxLRWPnCpDq7cK2mZpYQUiDvsfL+i7gYCpk
         f/7YOAvhBt1wxGGwCeltC2XsOlqQpqTnYtKwtT7g+5KZO3cXkqpN/hUrBKG8bAzZO1ku
         I8I2AvnImZoIEkPdkmq7j/4qV67zz0JoYmqg1GwR8NX20vEh8vL5gNbCymqaypPAED2z
         dKvi1mYEaRdVg6Jw32kqxCPa5WkAUsc0N9QwwSVdUzmV/Ga4ENXFeq9Mcrw1+bs05zHH
         QttQ==
X-Forwarded-Encrypted: i=1; AL+hErGxsooQgsTUw6zoMsw/gi2ToP8JLfqmYyuSAyZ2Y+4ljA5ycvh58exQVP+nq3XM03bW/QgiTHHTbwAXf101bA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9C4H0Gzm/PggrPiAJTu7IA+AYdJ2u9EocTBgnT8FjZ+u3Oga5
	q/14B+G5Dy6GX+TTl57RIa7XzIamknT+lu4kg3KNzY3LzsQXjg0bUVzOh7U137q6vKlTzf2GPlw
	PeDM6aiC9FpjALwQ7zcPTx2wXqoYWEm5tIw4ufBkLBxzMgAvJovisMQufadVOwSAFlgO2SSUye2
	POOAkNjWQZyblMcrGc6Tqw9PVlGvcSs8xu+qGf1aszwIbyr6vkSnc6xePUdYFXsEw1cZK3G8gqE
	cEQoQO30SRQPbiHLEt4EqB7kQ==
X-Gm-Gg: AZFdTZeGJ8kQ3a1aH8VLAZpHAGXWam5b5JjmAR4lMhu1G/GjbNv6rHWGfK/3eL0ovwc
	K58mZQdhtKCP4nXy/Is01+AhErI9ENjzYuoK7kHjXKQc9KHXZM+zAP82RRKUKMZgmLD+WdLC571
	awDNCICxGKAt7uB8niFvjH/Jv6UB8VU0tUDZ0niMRzjQY7wglstb0MphLdOQY72MGgU/l8SHPsu
	Mhc+XqkNJcB8ZR3QCxRtHDG2jrALHY0GiXB1nVJ/EOQvf8FZpZ6INJy8g4kF6tZcnFhcdHjHZtg
	c62qwuv2Z64/TZQpdFD9dekWE1I/ok3PJQLH4QL3h/BCl+fMjU3AFvtbAC34a3xOFhkyZ+CvhCs
	IKfJ9WdMtbspSp3qsYiZrLhbdLf07gYbmp3XdjquMAQprH7VabVoSCFhyLWCzjwd6dI6lnls08W
	Z+8ooFz2Hlia2c1zrL2hn5Fi6OHkLQ45rt/nUsFdfP7UKrrvLagQ==
X-Received: by 2002:a17:90b:34c5:b0:3b8:a6a8:e89a with SMTP id 98e67ed59e1d1-3b9461888d2mr1561151a91.36.1797420389861;
        Wed, 16 Dec 2026 03:26:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b955c29709sm342559a91.4.2026.12.16.03.26.29
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso4710879eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420388; x=1798025188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
        b=gjmuoAs+OAgfh7J40h9ezvbuPUB08hI3JDjrz67hsrDjfKgt9yUxi136BFRjGb8sJe
         f36KvhXiqb11dR9OFWwBYVoaN9m3V4H3XQYYthnPYh6OVWQ8JX/JRTTOZCN7EzKtLFP3
         O++sI+YlYJOF/0EafK5ye//MTCbsRPZPDC/vs=
X-Forwarded-Encrypted: i=1; AL+hErFPSCwqLK2+K7/Rse2okUf31zM9uJMdv/sc4uljkGUkeTV3mxCXaC0BiYIe3z5UGkZ8q8hl2vE0BVDyzhG+fA==@vger.kernel.org
X-Received: by 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr3389854eec.6.1797420387923;
        Wed, 16 Dec 2026 03:26:27 -0800 (PST)
X-Received: by 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr3389561eec.6.1797420383276;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm12435628eec.27.2026.12.16.03.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Hector Martin <marcan@marcan.st>,
	Alvin Sipraga <alvin.sipraga@analog.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Kalle Valo <kvalo@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: pcie: Do not leak Apple board type strings
Date: Wed, 16 Dec 2026 12:26:17 +0100
Message-ID: <20261216112618.2011275-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
References: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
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

On Tue, 01 Dec 2026 02:56:23 +0400, Arina Kharlamova wrote:
> The strings only depend on the board settings, which come from DT,
> ACPI or DMI, and on the OTP data, so build them once with kasprintf(),
> keep them in brcmf_pciedev_info, and free them together with it.
>
> Fixes: 6bad3eeab6d3 ("wifi: brcmfmac: pcie: Perform firmware selection for Apple platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/pcie.c    | 92 ++++++++++++++--------
>  1 file changed, 60 insertions(+), 32 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
