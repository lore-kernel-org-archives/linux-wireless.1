Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385154;
	b=CsxH8L4ehsCc5IoxZe3kYzp9qygZB2sEifcgspR/QoTBAkCQs1HmsnDc/NOkKQg7zCXH
	 FS9j3K7yT/qlWdiDQspwgli++wkGhxUovbxO4Wkoiz3mQEbAz8etUHLiTfXvykv5/1CP1
	 olXpG851kCVSPSwd6kZXoB4VLrX8Hft68/vkF/axwxRt5cP53SasUcQ5VmOIAb3aCf1P7
	 xLFaRUjCA6Uu7/nqDNS2r6eK6QsJromH0IhV/sxZqqc+pmYaFbE1eaIQ6JpCgIV3JlHF2
	 3JKccydKiyX13VMcYbjjkuw2jy+JHokaRieWQ8xxnOR771HzW0hJZPAeN3il9U/o2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XT+S9RZu3tdlrGSYCWEmwzH7qOK6+jhCR5llBoTjsTg=;
	b=4CzAB7EO/ApWsqwLwGSM12nLJ3V6HRLpKsZ5rLdMzCZnkaUGViKUL+Nd2EOdkW0f8f6f
	 7Iji37ZVxv2wUfLu8HSV/rtGoKoGVXClc5iZUWlRIdeqpgN5Fx6NnDa92rPMxYpOaOzfa
	 cK0kJBiQ7bsBg3w8uDO8yAsZbsYPc8KHn2gYfJo2zCSOBvpIhu3FIyN0oYUQDwkfRfgqN
	 4Em8VRMU+Sc+f5ecmX5tSxw9FhX5ex84vHM+v9RtD7P8OT5PpRmiL6R/aruttU6BPPRyw
	 g6tmN7M5ZAlhlWaU/VYGQOuqvJxHvL3umYjfuuZ8YQjaNNUdGo+bYnrLgPOoYsx96Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFaVcGUk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D102606A336
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 11:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D102606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFaVcGUk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so583833f8f.0
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 03:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385153; x=1796989953; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XT+S9RZu3tdlrGSYCWEmwzH7qOK6+jhCR5llBoTjsTg=;
        b=WFaVcGUkV66wfcHHaqgR38/XuWQJvodHCp1LTdw9HTr+//SM0pji125eas7eHvTJiN
         vXEQaYCB5TfFCuX+ZbebJ7xkhQCcquzw/ctKRWRh9HYzSDi7hTRqqsdoBgd0ystsaMXy
         wTCr7jtSOq7SabWx6B9B7u+TkxdLv9GcHipRny3Y1v827xuG3/pzBTi0h/JV23SDmt1T
         xubeBERiEG7sIV3afbTtkZR28uaq6W5csPdSwZqoAsNl3VpE2B8QUomKcLtJaJOZzT/T
         3+Oy/BowLE6TTorYRNNrXjrnydcks+EIxUP5E0xrjqyw5G3bUdjCNrdFXLYuck0fNPs6
         rpbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385153; x=1796989953;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XT+S9RZu3tdlrGSYCWEmwzH7qOK6+jhCR5llBoTjsTg=;
        b=kPEoTQFCNRkRg86hwJL3bN9QF8b7IV5sbPxSo8m5HgXzCYW4UNksjZG6YvV6iTRGPi
         DR+9d1cno5u+ZkKLTThMGpdMfdtMVaZN72QmUCl8cZ1rbwHNdh0BMQwyuQlLlro+ahHw
         ZvVUDzqxMgnS12/hL4gwuMuqe0vZ1AhtlBlfWivff2n24H0O5xx82S6S6ptMNn9me8q4
         bpbalwYxEEtPbBBNwemj46JaH4CRw8WagzJpgtzYSMq/2UpGscR6wGB7NegdYj0tV2A8
         qn61nA8i/lfjjjcvMA4dRJvDzOAxeu9pizT9LmJqAZT7ml+jN9jyvpzhcbHoHhoFyS4R
         4yJg==
X-Forwarded-Encrypted: i=1; AL+hErGNtyY/c5AIvqqicLqHR/XU/Zyn9hwIXy06+81Kvd4SYmmEbOVvjXO6Df7rNseemu/TUXbm0KPyWaAAwVwc5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UWzGkKZGR7z1AEfRBN0d5+6QHm0/CRpVApa14U8OLIBaILur4
	NUtuer08LKbA9fgSztMAH92TArvUKSOmuvs4HYlK2nHkmXQibv8h94p7fKChNkA2Xr0=
X-Gm-Gg: AZFdTZfFEdhJn873EyQdC8Olpi+9L6kyB7nzT3nkgiG9ZW4nncuobe3nmHcrvlCJBFe
	hcEIkOR+7iVIJyVVwoeaikFNn3vJF+H1UD0A8ZrjYvXbPweJOtbOBUnJi2OFOB5q+wX5MCioCiH
	16LfGo5MmT7BS52d0m+Zquun1F3Vm7hF3QyBwDPkjZEEXgKR/5dLslbf8ccICX5/NMBBLYw3HIJ
	YroIX5aIR+I9p2ugP0xmmed+MF4t10YAoqzHQpcKCA1wsiVPudDrKqrAMTuT5BYHSNXy5OTRKs4
	ufAgqaxYX9wD4QYtFiG/+lJhVJKb17q2tZwMfYxDunS2rEbgqDd22fFNCLtVZAzuazXgVCfL6tZ
	3CdHMCVfasyOCrcL84kYvXEAFTZSudgxOmX8YTDqPBnRRuOBP64GKSP+W2uH+kB36tzSFXzukvm
	4M+tXq6eQBVwQ5IV1/791m52uznf46uulUNkAjqEE1+Vpv3fo6IDn/Bs5BfTsEYLw2+LZkT14st
	ijVblbkYMYv4E5N3WqtCGXqUu/iHS92G1fuE1ojZe6elXZvoaJ9K7CGsWFqHbOEOmBOcu/ijkOe
	I5n+QJgD663FBJaPHQ99FiFRDnI0xis=
X-Received: by 2002:a5d:5d07:0:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4d1e8611e0emr3657558f8f.14.1796385152807;
        Fri, 04 Dec 2026 03:52:32 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm5017737f8f.24.2026.12.04.03.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:52:32 -0800 (PST)
Date: Fri, 4 Dec 2026 13:57:38 +0200
From: Catalin Iacob <iacobcatalin@gmail.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <axKoZWGo4WU7Nfw2@toolbx>
Mail-Followup-To: Lachlan Hodges <lachlan.hodges@morsemicro.com>, 
	Ping-Ke Shih <pkshih@realtek.com>, "Berg, Benjamin" <benjamin.berg@intel.com>, 
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
 <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>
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
Content-Disposition: inline
In-Reply-To: <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>

On Fri, Dec 04, 2026 at 03:08:31PM +1100, Lachlan Hodges wrote:
> FWIW if you are going to make this change, please use the KHz helpers
> to ensure freq_offset is accounted for (ieee80211_channel_to_khz
> and ieee80211_rx_status_to_khz) such as in [1] (that patch is only
> in -next so it will probably conflict)
> 
> lachlan
> 
> [1] https://lore.kernel.org/linux-wireless/20261028044118.1422069-2-lachlan.hodges@morsemicro.com/

I see thanks. I have a new version locally incorporating those helpers,
just tested it and it still works. I'm not posting it yet to not spam
with patches while there's an ongoing discussion of whether to change
the driver or relax the check.

A question Lachlan: your patch in wireless-next does not change
ieee80211_link_from_freq() which still has:
if (freq == conf->def.chan->center_freq)
without the helpers. Is that intentional or an oversight?
