Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433040;
	b=fPuJ7WFyxRq7MoCFMXPH1grVw8T5zS3tmCcC7MoozG2S58WYIlazJs/1gCwIFDyILxAb
	 L+2TW29eTVyNS5/SzwxEV3IAG3q/V34bpuHL3zPnerMeSmO6sA5nyu7kJEwA/r45SG5QF
	 hTvoyY77t/sJQ1r1uW+UlUZcIVMb/LI6YkH67HOWfebi/Y1wxrNTOfCp5hxjyQPQYlqDp
	 Om9sVins0Kra+jdQIhq60Y8hFzAJPbOelyk4KeOyOQnfuwCK/1vXpZ16gOFsc0YR9+lu9
	 0KdzxjIBaqs9PegFaVcb56SXjAAink3Slkdh4bCA4YH3maO2qTAFlCfahnU6ErYPG7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=079t/sXHhwtf+Nbw8XU92KGDZU2j/PHhf27kONMG9Tg=;
	b=besttZRXHiTAHbgJF6ZxWFRv83uoZlkmnqEPh286CEgo1lG18tshOzuq+ugkv32zkLrz
	 /pQHatlVf7pZDTarc0y8RimrpwvbbmCuitcXJ2a1H/Y4B/Drvv/NYH45Bh8R+ALXzRGRt
	 ZVcHJvpNHb8uayr8buDbOEi5VYMwQoU7WQVSQ0nghnRyCCIDQpWr/fiOyJUdsX6vjKt92
	 txf48XFUqF9F0QKguULOwQ37U8Cf8+2J8701MBT1YPKRYaVV3JqaouVS5Q7zc093T5C+/
	 gqEDzVsyb9QeCe+hXpxmHJhbq5vKFowc398LoDdpxbPv36v6sZP3bkU4iidazT3eeWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kTbsOlVg;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E167606A330
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 01:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E167606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kTbsOlVg
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a070781f63so814272b3a.1
        for <linux-wireless@vger.kernel.org>; Fri, 04 Dec 2026 17:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1796433039; x=1797037839; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=079t/sXHhwtf+Nbw8XU92KGDZU2j/PHhf27kONMG9Tg=;
        b=kTbsOlVgRvYHy1WZ1EgdVxWLrV+Jwdm/Pj6qXrL2ff4kSFE5eBrez0WPf0PAHrXxvU
         ymk+QU5JbG2ufiK32HmCd4TrdQUhM3z+xFynPnSWmPaxLboobt0KXYk1dvYO+ExgKpJn
         UdZo8QAr9/jnOUI90daEMeMUs2fKjc7mAW70g/UBX5DgWqAu6o30tN8NAWOvbSaR3jVH
         /HvAUsfoUmDIUg+ZyYxPWBzCdGgwh+F9yR0JH1z1CIHNSilsr28h/DRfIIUEm5QolsNp
         pFBGCGPiBwvA/0/Fuw4fxeXTZOGBEXLnYBRuhfyp8ojuow6lMmEh5lP74vOClDjhHj4c
         fZaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433039; x=1797037839;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=079t/sXHhwtf+Nbw8XU92KGDZU2j/PHhf27kONMG9Tg=;
        b=dIoMhdbI0lLiu8AGEsndZIgbvZYOaU6a+jnC4oB75L1odqzFFSZP8umVo4mr7l0ykB
         oKncGFPkY2zq/rg0A+K+eEvzUlkXipI6GHcudJfER9j1G9DsBcRpJNYR25JsfC/W9CDF
         hjHiNSzV0Rex3uWPaZq6K1td22/tjKbC3rUzPNoIGGX76MbjSKQGdJ6J4YNqqHEJ58uF
         KwzM0G3SaldSr6/WmR1G3vew7a1pGtQ0kCa8cRdefQJ6HeE5n9obBujBtU8eNM01tLzG
         yHYrKvlGDVOaw/YLC7X1nAFX11hcCs7xyMz6a2cNVD1tN70Dx59nqX3J9+P/1M/HMjez
         KbVA==
X-Forwarded-Encrypted: i=1; AL+hErFEtyCV+j8QUy6h8U1t2xiav80sJLb9EjN5qMbBZpOzKHJtaspAP9o3mr9MaETEV8ggSqTncQt5KjeI9zuG5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRdQVymF4dp4CEt3YcGclOvDqN9YA7OHBvnWM+/bAwxZhQgnW/
	0TyTi2XijX5yHttwcOE6XSxSx/mjkHAcr80Iu/FN+BGcZW0fkjgJvYH2iHtxSPMvC9w=
X-Gm-Gg: AZFdTZcnMjPDXjPaWTdV1xff/eFUaEeHzNvplNzAlNRXG1A6k3sSyFPt0NaGxSyPy+x
	KfC+/eJ5bEo+GNte9GQXFWwD/Vd0FStOw5EJ/L0XTxoifFGMvRfv5K6IRJUzSlkLD+tXqrjLPAp
	wfECLJ7MIiV8WqKw5PhZICFWUGoKEQkwSlssTAvZ2jgKwhRlucoh8tsxr5HGv2v9/GSUXoAvwkV
	MafSnouoGAdUDMWjVGmwqihSU/W/NQ7mRSljrJ8hYG1vIi6HrpUBX16MsWVbHWPgX2TW91pmhc0
	QLgSlbiuRFtfZfsdg+wey7C3aS8rOa8bkMt0akAqloLPPx3AOji4TQr3sCx2BqLfixqpVf+EVDx
	q/6m/4AA9LtD/mesH7Ab/iFuXGWmCL2voIwhwDhzKksASehuq/BAOwzmRZ+zYOTkPqMPgNjhnAi
	V+xJTFQYdOn6TH0tKrBthc9fr69d9grK6NzMsZ5uazbqaEhzczyh4ynyv+OFBBRiNhNIwQNsYUk
	yVusVcdoxWO+mNTbaSCJkftPlNAyztNvKmDN5a5LsQkl6nRvkcXb2mawkyce5wkSLWFW5ylZiOP
	VYFcfu1ecXYg80w/ZNk1hxhSauyEiiAsl2iwG4zwlKrXPzjrR26dpM2tMXa6bB7pHFc=
X-Received: by 2002:a17:90b:514d:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b5e0653933mr3214193a91.48.1796433039524;
        Fri, 04 Dec 2026 17:10:39 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f109dbdsm2580086b3a.8.2026.12.04.17.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:10:39 -0800 (PST)
Date: Sat, 5 Dec 2026 12:10:35 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ping-Ke Shih <pkshih@realtek.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <zsq2bsm3eh6smxuamusv6mpzairu4yyi6asmd6pa7sgc5i6mva@yeyzsziyivlq>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
 <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>
 <axKoZWGo4WU7Nfw2@toolbx>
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
In-Reply-To: <axKoZWGo4WU7Nfw2@toolbx>

On Fri, Dec 04, 2026 at 01:57:38PM +0200, Catalin Iacob wrote:
> On Fri, Dec 04, 2026 at 03:08:31PM +1100, Lachlan Hodges wrote:
> > FWIW if you are going to make this change, please use the KHz helpers
> > to ensure freq_offset is accounted for (ieee80211_channel_to_khz
> > and ieee80211_rx_status_to_khz) such as in [1] (that patch is only
> > in -next so it will probably conflict)
> > 
> > lachlan
> > 
> > [1] https://lore.kernel.org/linux-wireless/20261028044118.1422069-2-lachlan.hodges@morsemicro.com/
> 
> I see thanks. I have a new version locally incorporating those helpers,
> just tested it and it still works. I'm not posting it yet to not spam
> with patches while there's an ongoing discussion of whether to change
> the driver or relax the check.
> 
> A question Lachlan: your patch in wireless-next does not change
> ieee80211_link_from_freq() which still has:
> if (freq == conf->def.chan->center_freq)
> without the helpers. Is that intentional or an oversight?

That is intentional since fundamentally it doesnt make a difference
so it could just go via -next. Obviously for correctness sake
we still wanna use the helpers, especially in the future when we add
support for other regulatory domains, but for now it is not too
important.

lachlan
