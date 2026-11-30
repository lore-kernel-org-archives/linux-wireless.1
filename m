Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012961;
	b=BNvN9GPN3wRp+qQF+GAMqKYEtupTmeOyfnem32Pvd6vYfIRlfvnN8KKJCewZka9d5tmz
	 2d0ZxD5p02AWfy/rq/g3d573kcTRbNOD5hlTJiGdoshZzMz2va4EpM8NlUQZnC3sj6ctz
	 /xDvEWqwFN9OcyDL7KBlKoB7Nb4hz9JMbYpGGTHIQq5+mM507D6dktr+W4WxIXgJ2UimT
	 v+FaNvMizscnAlnpqoWPdiYW5f4AtnwfZKSPnecvoO/IdDrVE/hTF8cXDr28OmJ204iqX
	 DFKcWjvggK0X2S2svDL0bvNJlTMScDxHyHwk0aTCdk0KLVXhCv5ibJ4Y6s1tGbVC3fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wOBMcNeKBdCNFTMbmKS4DKkjP3zDg2ui2KOKdm21cfE=;
	b=3MDNRMwGPkyjsTwqew4ONHTB8VtO97GbG42dyiWITBwtCaAi+5VKtKzF3pUrfQjRlMfm
	 o6jFB8c/4rSa7fzZu+qbtipERDoexx1EAgM1TkuwtV3lDrbeMxUbZR4Bm9zj8vwN0dA4I
	 OngA4xkMgKZqFQ472pagsW5FX6QTSY6eNZOf547DbaxAsbdWAFAptLBP6VrXPhM5AY4Us
	 oaoqPYMOejYRrGwhDEkQMrf3ULnStfB0FagxTgZFaLt5tyqh5iRYl4BlBMk7M8sr7qN34
	 E+6LcB16rJGToUINaDY/u8Yv1jb4usGd7ClsK4LTn72NM6Dlyj2WfWA7NMUbEYSiuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9Y3+z0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2347F606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 04:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2347F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9Y3+z0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c71feeeaso6912494eec.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 20:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1796012960; x=1796617760; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wOBMcNeKBdCNFTMbmKS4DKkjP3zDg2ui2KOKdm21cfE=;
        b=Ok9Y3+z0U6E3RHnZuwW8Q2CyJgAPOQvS53lgSygfPaJd4RamMVX6giRxNctpTirv4O
         TRxiPaLSKsYIQee0MFJTSLlgeKwo+5BSWU/KCLucbt+Kyjl+PwO3/qHYSLJECqtRTWnJ
         yPC+Wc9cGe7oNGhTAJ9JkL/o03pHqb9WFcX2p9D+OdookBGGVDlbJfedhUMJLMEg3DsF
         LreJJloDd073WlxbeXVATaaKz/9bzDS48u2V9fAoJ3aMqd2fGBpUEolDkCqV3ExFrM2+
         SBq+pO9EYH6c9ymWxBWknE4WJpUtG5zgvlYQcRO1vfEwJivhdX9mhY5H/kuKu3MMrbQk
         cRWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012960; x=1796617760;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wOBMcNeKBdCNFTMbmKS4DKkjP3zDg2ui2KOKdm21cfE=;
        b=Q3XR6vjhEmwicPw8PGkDxte8Ba05lvBX79NEs6UYnsNYWi71uAiV0f7JTSYz2bon8r
         0uk62A1USnzOEU3Hlvl5AlMA78A+gO+Edb9hjZK6zme9rJqjBDIdZInW44x4f5lV+FbX
         NhYG73ahQWYGUCRenX9Td0vkOfugFF0xBBkJnysldNRdW2OmXjcuG7HmqThSuDBNAZdJ
         8npAPOV+vJCOkIEK0H2wfqI8aSGapFTd0CAk9UbrEGooKVW4RVv22qQp9l+e6LGhuu7Y
         T6Eq1bqUC89gYAVzfVhwl6UkI1286Glug1BGXz1MRyXYEEWulEMUOoA8dd4d6pXTXgEx
         mOaQ==
X-Forwarded-Encrypted: i=1; AL+hErHtNDXpJxX0v69+U4cyBf1I9a/5kctHqxo8GjWGGpOWa+K/OJT7zBLLpm6ItV50hFJ7IlkF5IU/M0cRTLHKcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9HLT4WHB1HkeyAYxSj0OaReXgVyTIPnuNWEUFb4ZIwLfJ663RP
	WyiJuoEByOz7ka8DgFyJFfw97o/xISpgj22+6AnPoBsoFEaOf1Gk+3HTm2LdawSpcS0=
X-Gm-Gg: AZFdTZerGcLN4C6RIelWnyNUqZGLZM+rRxFIHHIMj3yzkBMEllx6cHqDcJsN2iQHsfN
	I5tj+FozociniOLcJ5vlLPVgc9LKJfP9rpapxPXyKfj+bUGbymfg48TKssoC5nhgDsMrnS7552F
	vDPOv5cFQozN0TUHXhGJm50aKjxdRYriEwBpxGW4lRf8DgKrW7CvN7TLSlthUGgTVCEO2khm62n
	GQejN7RRt5o1NnUDRiEaqL8+kdmX+aZEBj0wqH13N0lguzRMRUm0d58f5kNTeQ+jg3vhUqfglDe
	ajaN+GVQxdzxLeJG34AZzy8KCB/PbclTIb4og4VdI0PJTVpjhrOlQTGJfGUqlEVgd2CI0LK1PyI
	dO5yYR/tFekjQDAp+c8ICxjL+ThUlIXBiEJUrFstHZwE2cUiY120Q5Kz7hNIYLTpK/pGHwx58Ss
	UUCHhwZw8pFc0PDYEloY9nFTuRbcz2Aim9iKGEmxpcf0AN6ZSGst8oLCHOnx+A6POgh4v5Fua0L
	C38oivxPEuL3eOG+WlV1ayyKRuhC9lbuWscUyOJXIPbK4xFRiDOKNW6XHzh8BNZx2jdliT5/JHh
	g/Lgk8Xnr5Jsc3HkkUXKQ3/6ahcDJlfroEiQQWUeIDz33j8RXgGfc7bXLfAg3zvc5xdU
X-Received: by 2002:a05:693c:8211:b0:36f:202c:48 with SMTP id 5a478bee46e88-3857045092emr33681849eec.14.1796012959991;
        Sun, 29 Nov 2026 20:29:19 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm115911933eec.10.2026.11.29.20.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:29:19 -0800 (PST)
Date: Mon, 30 Nov 2026 15:29:16 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH wireless-next] wifi: mac80211: follow the BSS color
 of the AP's beacons
Message-ID: <ffff7oxefoepjpuje6d4x2m2tdnqy5qsfs3zof3dzbstfsmzrg@2fsfvtursp57>
References: <20261129125021.2677784-1-hjf3108@gmail.com>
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
In-Reply-To: <20261129125021.2677784-1-hjf3108@gmail.com>

On Sun, Nov 29, 2026 at 08:50:21PM +0800, Ho Jie Feng wrote:
> A station sets bss_conf->he_bss_color only from the HE Operation element
> of the (Re)Association Response. When the AP changes its BSS color,
> the update is not processed in the mac80211 stack, and the driver
> is never notified. Most drivers upstream handle this in their firmware,
> but drivers such as rtw89 do not, and so the connection will drop
> until it reassociates.
> 
> Parse the BSS color change in ieee80211_rx_mgmt_beacon(), and notify
> the driver of it. The parsing has to happen even when the CRC is
> the same since the CRC does not cover the element for color change.
> Therefore, elements in the profile can also change without changing
> the CRC.
> 
> The CRC same path now calls ieee80211_link_info_change_notify()
> unconditionally, but it returns immediately if changed is 0, and the
> only other flag set before the CRC check is BSS_CHANGED_P2P_PS, where
> setting it also clears beacon_crc_valid, where the CRC check fails.
> 
> Known caveats:
> 
> The station switches on the first usable beacon with the new color.
> Switching on the BSS Color Change Announcement countdown would need a
> timer like the one used for channel switches.
> 
> Same CRC beacon can also change WMM and MU EDCA parameters.
> This requires some interaction with S1G checks, so due to the
> complexity of the change, this is left out
> 
> Testing:
> 
> rtw89 with RTL8852CE. Previously, on a color change, it drops the
> connection and requires a reassociation. With this patch and a
> separate patch to rtw89 to put the new color into the device,
> it stays connected.

You are missing a SoB [1] even though it's an RFC you should still
include it.

[1] https://www.kernel.org/doc/html/v4.19/process/submitting-patches.html#sign-your-work-the-developer-s-certificate-of-origin

lachlan
