Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357316;
	b=yFR5QkdQsjdw6YL/AGDG3Ua1TVZ0zLxSlUSX9HN4wgeekPlAue9g5gVTEj7onJm0GUwR
	 XMuuNVhNQCxwuIPVbTZayf4TYcX+xJI6m8getJFnLVtnwGRcLQrNIX5+qE0fNGqDRNWyO
	 36S47u9UoekxleP5s6UWAjoRwlwfvaiwlrZnZOn1m66f6KBECQoXTA0nSvutrM67JkN+2
	 dMxfUikXct7deiGKuXqaNAS9CdUYzIPwo1Iu/Fv+u+tWijXNaeoDXShm+DOzdT/Skv0/i
	 93iYP+V5ZDMJvdMIOViGZ/SKjP9pCnLHRBg0c+dAi2pPhqHGXgKZ92G9TUQ8KLgqS6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yOa5EabnTaVCaVJ1SIfGzTM/ue44I3k0fZZgVKy6lYg=;
	b=YNjwnQmB3gYxyfGs49iP7r8jBlpRdAjW4+ZiVFeAjookL8YQTy+kiUrJKmmPIVBPad52
	 KNPDtW9nSnLHiWs0FIlhyYyK6NDe2nlrxaB/npLdrw/orx6EMuJHYzs9VeXmzcFSmZhwC
	 LZxlLEQupCE/XVzPyyOec6woc1N54V7S7aKHU4hBrx6m7KVZ8qO89vWwvXRHY+H241unM
	 cbcLAunXPcIsJZBOuOKiSFUHxfyjXYh4YcsOgqPXNWZmpc0pPw26Dtrd1sPcg1tSPhFIE
	 kA0iwwi5GPBkpv8UP86MYEBmbObTo3cP1np6sPe2ZlP496jffo6Z0hSDbktiJAfstQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MUGry+Oy;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B90F606A32F
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 04:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B90F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MUGry+Oy
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so729761eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 20:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1796357314; x=1796962114; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yOa5EabnTaVCaVJ1SIfGzTM/ue44I3k0fZZgVKy6lYg=;
        b=MUGry+OyN/+hItay+b29/qT1PMJYAqeW/ynstdJ6VXH5Kl7q9wdPTG6ji100u5d9iP
         sfXMl/V0Cn0+0mVZiFhDYXT9ckXc5tW8DYZZBbbgkw/8W0ZxFe8DrylmeE0r0v6ZwCYh
         FIlY5c8vXGOA8+yd6xn4PYxseIc3pm0MhAl+k061cA/Ve9pNo30/NgnWu8EzvMM4LvGG
         jeyCAL7BCwzBiME1b8H3cWhiJYVmFTrYfgIZcUQxy7p/18bXUnQ/qbPwbG66Kc6+c3Cn
         UQsxZV0L0YAlm0zna06nSmUwG41dIU0mazBl7weZWmEc5zWzzAhxeSePT5eT3WjbvZg/
         HE6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357314; x=1796962114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOa5EabnTaVCaVJ1SIfGzTM/ue44I3k0fZZgVKy6lYg=;
        b=gdF4dnjUzP8avlw7jXNc4yKma1k1PEoRNtnPDIynf2yJClqOFdcoeoSdw6dAslaj1x
         ENPcuMu3Fkcd4d6uxMpz78q0w4llP8GoN7B5HIhBEYf6DcnYc2UoslQpRDN68iWBf/aJ
         arGZYxC6l8puB8LN/kTfjY/2iGRF714OG0nWdJUJAVqrsmyr+zzE6veLu75WGfW838aE
         OFjPd/Ty/bnLZy1Sb6hxd4ThIby3PMyQgOV85HJwAk4LSl3iiAv6vuarbUuzVzcLrPSe
         pzyYMZCkvVomAy2yeBpdw8UOtcd1+NwoAXZWjNWj9xivnvUJajYAKy5cPcnad+7BnkoT
         YaNA==
X-Forwarded-Encrypted: i=1; AL+hErGCMLQ5xIo8hW+oVdIjUdcy7jxoeUgElUeEg/97o8F5g0IIHszzgBzid/43a9dPCT3JKwnupqYOkeh65uHxnw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/DS9it3QumnEnNrCKKdzEQGH6ziTTEvMe2BQAqY3l6nltFz42p
	63AZ6FFm6l9paMkiCXOsiimIp8nKnUUmKrtKlJ3iVdwabgZIpE5TRuP9yrcXFIR1jRk=
X-Gm-Gg: AZFdTZdKg4ACvg2PX99gm+PUtiy9hJ/8ldlZqwFg+BkM335rfIufj8Jm69woZ4ovXlg
	G4VvsBsYbSgNLmtLk3GKEVgMljyIj5RlfhiGvUo+nthMf//uReaFG9BJ89H+HLK1pT6zA/id0Qp
	2uwIWcO803WPYqoa3I2YdmKHXNIw3rB8ubL8RTxSVin6RoVw+soNigZ9x701qdxOoUW6F0tT7N+
	j84zgqy8A+ib6c13v7xnYAnuFmFhkur4Fz0Bt30Z24n4NtPBLXkZBxnZYXhw1QIJUKXt4/Y6j30
	YHbSfG26+WJmf3KhVeE7wMsKqngrehnQ2SuaNij9s295Uj1NVpzo1ko6phBa6GA81YlSOGoPLI5
	zfcIugnVxOpcySE3UiEmUoZPRPz43SOo/CzUI3Y2wuVbmeoToUWCCqPSSyz5DfZXCNz56CgJ1bm
	hc90JdO4IbYUvaS05PGUEL/DCewVDXZFxpasECzF1y8s4NAL8NF0z3jcpRWKjv1BF6ZUAvW2xRf
	PEENg+VMMWN/uI/RplV4xEpGzbPfNgycGZP+BvctC2XWFQdYL1ebsYcwC9LGEbecU+m+pk8zfly
	YALOehfzENrRKtphlyy3yRIsVbJbjnMe19KYdpDynLxkix2cG/u1PExMVfvXYMC3aCWYnIs0omd
	7Feti7VzCtgGRIYljI6xWwNXU
X-Received: by 2002:a05:7300:e122:b0:387:45c1:ddf5 with SMTP id 5a478bee46e88-387520b0f23mr878637eec.10.1796357314387;
        Thu, 03 Dec 2026 20:08:34 -0800 (PST)
Received: from localhost (60-242-93-14.static.tpgi.com.au. [60.242.93.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm2935679eec.4.2026.12.03.20.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:08:34 -0800 (PST)
Date: Fri, 4 Dec 2026 15:08:31 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Catalin Iacob <iacobcatalin@gmail.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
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
In-Reply-To: <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>

On Fri, Dec 04, 2026 at 02:49:21AM +0000, Ping-Ke Shih wrote:
> Catalin Iacob <iacobcatalin@gmail.com> wrote:
> > On Thu, Dec 03, 2026 at 05:04:58PM +0000, Berg, Benjamin wrote:
> > > So, the field is documented as
> > >
> > >  * @freq: frequency the radio was tuned to when receiving this frame, in MHz
> > >  *    This field must be set for management frames, but isn't strictly needed
> > >  *    for data (other) frames - for those it only affects radiotap reporting.
> > >
> > > and I always thought that this was supposed to be the control frequency
> > > rather than the channel center frequency.
> > >
> > > Would it be possible to change the reporting on the driver side to so
> > > that everyone agrees on the same definition?
> > 
> > I looked through the rtw code, it doesn't seem trivial to me because
> > part of it comes from hardware, e.g. phy_ppdu->chan_index in
> > rtw8922a_fill_freq_with_ppdu and similar code for other Realtek models
> > and I don't know how "normalized" what the hardware reports is. I expect
> > Ping-Ke Shih will answer around feasibility of doing this for Realtek.
> 
> Unfortunately the hardware report is controlled by firmware. I'd ask
> firmware to change from center channel to primary channel. However,
> it takes some time to develop and deliver to users. Can we apply
> this patch in advance?

FWIW if you are going to make this change, please use the KHz helpers
to ensure freq_offset is accounted for (ieee80211_channel_to_khz
and ieee80211_rx_status_to_khz) such as in [1] (that patch is only
in -next so it will probably conflict)

lachlan

[1] https://lore.kernel.org/linux-wireless/20261028044118.1422069-2-lachlan.hodges@morsemicro.com/
