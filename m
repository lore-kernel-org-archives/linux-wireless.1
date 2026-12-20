Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775752;
	b=DZgyfabzRfzO/Hg2QaNhbFRMirbg4xHx0XWpfw8CT4bCF9lQN7IeyhNmCEYYzg3u3E2e
	 6O6lohxguvpeR723sOu2gsivqfA0UIVVk45otfdt/oMRTxHU2wI3nD+2dgiG+9IclN/ei
	 Z73gszpbJ0rxBk4s7giZGWEP3wK+8fLfqnB9M9dJTtJF+ExRfMCmElDJmG83c0q0DqI9P
	 jmo5MJaAld04ICZszA7AC+NtHNaDPeg1xfshs0lB9Rgkrp1NdiKjnqQwwFJO/nMorrCXA
	 kvs/j37ox6kQBRSEP5dFNuQaI1AmNyZ8gqM+QmsMy7KH/EygTkZ4pJfZ5HsUMXbgE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6frXANNi2UnHKCEK/seBPt/VhZve8XlVsbFE/xJ6zsE=;
	b=CEGiHpwVuHwIg1LfAjNlI0hYcI+iSZXSbMZUMmH2w40g6JV2V/58vQFjcUFSLExWJIpt
	 KwsMFk6U6I4oq7xQOlNy+f9BLkdxHASrLAoXFmD9DhSLesA0ZkR/eG0Rou0fqDaRMvYeF
	 +8XT5XS2BvXIlMjFYKseJq5i2DtmFLgdFKYXXNhLT79EvOYVP6bNr8nb1A6AXScxLcDQE
	 2NhyAmZBKtJ+k5/YEg9HalUgdWcQweQ3LSWIF4ZmrXfIUGCyAXlc6NF6WO1y3GjPNuF78
	 SVy0N5PHe3jrKQfGzzJPDXB/8I5sGiBE837xV+Zj1VSFcjx8Vb6q2E4t+yFi6ipdIbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZvUl/xSj";
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36CE606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 14:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvUl/xSj
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbaf2d4996so12482625e9.1
        for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 06:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775750; x=1798380550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6frXANNi2UnHKCEK/seBPt/VhZve8XlVsbFE/xJ6zsE=;
        b=ZvUl/xSjgKrY044Xabvqw+kXA0/vigUIOxQxf/CMG9CbWr/FW1Q322KDwNOlmhmTkV
         gaa6rrsVYCRMFaUgWw7JBmmA5nIY0sZPYoltLq44naxmIphTJKyz3kX9S2r6CwtfKj9D
         1SKk+dCO8Mp2ji1elID2VhH63y6hmlT1hpRKqWK3PnDfnOdv6YrLrEzdGF4rH/zwwpMr
         xxOlxxSUyfeRQDJ9mr0yEPuOqOUNNdVthn+Wd0pI4+A5k5eN8KQjEGrkfST/iYuwLfKG
         LGQ24Mc7VqYKYeyWLVEyr6ZQ9LqHudj/uojuJvWwvpNkHAZyfFuZ2JkREz+BnPRO0arZ
         J++Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775750; x=1798380550;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6frXANNi2UnHKCEK/seBPt/VhZve8XlVsbFE/xJ6zsE=;
        b=uUTgIuQkhMpWVtj7pAU6E52TJGmGOLcpEZQD5bCQdh6e+I5LvM7iY1+Ia3XLnjaG8J
         vV7+8VyM+yfFz/B5zT3JjpNl+mmjtq2yuL9w/WUn3V4uktIs9HI1zw4j/tKJq2OHh97L
         jJmttTsuMNqbsC+tJmK38eQ98D0tD0DwPXTbA/1vvT7DEWVj0ijz92APA/5TSqeuJUud
         WNvY+pEsh+3dDVA2RmsvHn+F79Sid77zWQsXqW9khPolZ1tohVHkKsizpwvlaH/3jicr
         KrC9AKaGtmDIhdXzLdw/9qGh79LM4+BWTGbR1tGJgWDmmRTS01DjchcB1Y4bnSM1qMah
         ZgiA==
X-Gm-Message-State: AB4q+uE2Jk5WiUf/oBhlYukWOU17KrReup1hKWwfgm3Ipl76XIoAolZE
	FJFkOXHjSXuLuAJgw5/g0JydLVYYym2mf/Zieun0SWmYijxUgmpNIq4/
X-Gm-Gg: AZFdTZfx1jf+070HI/B4AZX4ggmRghym3Ko7hneTNTnJproTEV/IyhMsS0eMnovbCSK
	2xO+JlF+FiVTKG9qJaQgMse8eMUandF/iE8MKEOV10AmTvCKEAT1TPVG/XEZ/bAEOyZi9mrnDcU
	vDWlSoc22FpAFT8jKAnliThiqZytDgH25A7IDq79w67+ZcSkrsaBioTm65PKxKafdk1fHglt3o6
	8OzvqG8RF1xgPfy/22iI6k6NLA48PhhcJLoLurzRgLiO/Xi+P2N6foWgqhUChkEePGNFSGjiuDb
	SxYjNoglkogItd7S7b3TkHHVuYKCVOUvdKvbCBAf6hHwC2mWHOMEna3wwghMVSWehP1xRzsm5g8
	fzvVjwXqdlDYWTHWGQtL4sSLITvREi2/MiuFDejdyWg/Rf2V4+INVy6yoO7OP3nyXrArtvKNPdS
	5MwGDJ67rrShqK9lgtakBzozYFqhLnjhmTKEkR83b3SFdM0k0FoA5I1Uq33GJMuUlj45Bu8UwDd
	UgQBj3pldvvc/6wkCY8ocNndbsupRSXGvHyLYb0JcE87Mpzi+hZ+Olw+bpeWFo8LHGfBtMpWU8W
	kpPgLQJuRQGvhzDqds2MiP4iYxWPokLMDn9aWqI2kl2RVRrpjt80Zj0Lag==
X-Received: by 2002:a05:600c:8b32:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdb28e2648mr67166765e9.33.1797775750027;
        Sun, 20 Dec 2026 06:09:10 -0800 (PST)
Received: from [192.168.1.11] ([31.94.22.200])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm103334725e9.3.2026.12.20.06.09.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 06:09:09 -0800 (PST)
Message-ID: <e303b3b7-8f2a-4059-9ca4-e7e3095ed241@gmail.com>
Date: Sun, 20 Dec 2026 14:09:07 +0000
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
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: probe VHT80-capable regrev
 on, BCM43602 ISO3166 fallback
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, Hamid Zamani <hzamani.cs91@gmail.com>,
 Kalle Valo <kvalo@kernel.org>, Hector Martin <marcan@marcan.st>,
 Michael Reeves <michael.reeves077@gmail.com>,
 Jason Huang <jason.huang2@infineon.com>,
 Carella Chen <carella.chen@infineon.com>,
 Darren Li <hsin-hung.li@cypress.com>,
 Girish Rudrappa <girishbukkasagara.rudrappa@infineon.com>,
 Daniel Berlin <dberlin@dberlin.org>,
 Johannes Berg <johannes@sipsolutions.net>
References: <5bbfff95-a4c8-4fe6-a56f-01ac8bf4a473@gmail.com>
 <20261218210005.2931143-1-arend.vanspriel@broadcom.com>
Content-Language: en-US
From: Richard Lane <richardlanedev@gmail.com>
In-Reply-To: <20261218210005.2931143-1-arend.vanspriel@broadcom.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Arend,

I will drop the runtime probing approach.

On x86 Apple iMac17,1 (PCI 14e4:43ba, subsys 106b:014a) running the
brcmfmac43602-pcie.bin firmware from linux-firmware (7.35.177.61, r598657):

- There is no Device Tree, and brcmfmac/dmi.c does not currently populate
  settings->country_codes.
- With the fallback rev=0, ETSI country codes (GB/0, DE/0, etc.) only
  expose 20/40 MHz channels in iw, whereas rev=2 exposes 80 MHz channels
  (ch 36–140 with DFS) and works with the board's NVRAM calibration.
- The 7.35.177.61 firmware also appears to lack clmload support for an
  external .clm_blob.

Before preparing anything else:

1. Could Broadcom confirm which built-in country revision(s) in 7.35.177.61
   are valid for iMac17,1 (106b:014a), and would a DMI-scoped country_codes
   mapping in brcmfmac be acceptable upstream, or would that require formal
   RF output-power validation / newer firmware with clmload?
2. If upstream isn't feasible without that validation, is keeping a
   board-specific BRCMFMAC_PDATA_NAME platform-data module out of tree the
   expected approach for this 2015 firmware?

Thanks,
Richard

On 18/12/2026 21:00, Arend van Spriel wrote:
> On Thu, 26 Nov 2026 01:10:48 +0000, Richard Lane wrote:
>> with no 80 MHz channels, probe ascending revisions (1..15) for the same
>> alpha2 and compare per-band channel bitmasks via brcmf_chan_mask() to
>> select the first revision that:
> 
> Country revisions are normally selected for a specific board based on the
> radio front-end used by that board. The proposed runtime heuristic instead
> probes opaque revisions 1..15 and chooses the first one that exposes VHT80
> while preserving coarse channel masks.
> 
> Channel availability does not establish that the selected revision has the
> correct transmit-power limits, DFS/radar behavior, bandwidth restrictions, or
> other regulatory parameters for the board. The cfg80211 regulatory layer does
> not provide the missing validation of the firmware data and radio front-end.
> 
> I cannot acknowledge runtime probing for a more capable country revision.
> Please use an authoritative board-specific mapping backed by the necessary
> radio-front-end/regulatory data and output-power validation.
> 
> Regards,
> Arend

