Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624745;
	b=3AD+NrCcYUNe7J41fc2sgw11+ZsvLX0pHBZZwyQoGgQtYjsNS9bAn53hOANiw8nzehqZ
	 akMtj3kOO3qBTOlfZNCYGlYm6MgYAaCB28Bm7ETfLXK+8Cq+1deJlZHFZBX/NmFoxjJQY
	 L4jXEQxzdGQEo6ZpPGWt7DKsnXIhKDgFAcMMymk/RXJBfj6vmZ0ybA3uSGdgkwv7BdHwG
	 LKXcY/kSuxtrlrdkdCo2kADIgbF3A3pwUm+SRltdmVTFPGapsnlSV0LZS1ozY7rgNuTiF
	 SGI0VhdMJD9Q8CI1KxyMZWs+jAuyjQzGqVllN6Ei1fnttjKwcI5oSUwcedWb/GYuM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624745;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ICmaJFdLp3l9jZgWf+pXY8oyU5q0XcXmXnhdOfL3r3U=;
	b=2oEAEiOMMvPSPI1+toyXC0Isd+uj5jopxf+hZTKIoupOYYftrAGfwbkFgv9aZ+u0n7uX
	 GHQ7LbjfPRbZ3I9z0GE8H/QS229I+rqnB3j+spcTdPAXJmjWagU/GMPSSzb2Wc4yudxu5
	 G3VSG9saDXuDpQqZ1cMoMgeQ2TKV1LPH4Q4HOj8sr/3APnhWCwv192WqoV5KZQK9h1jvz
	 IHGzypwqX+ZQSpsWn8Yk+s+XAyavdITw1WHhVA5MeyrXWu6kC7qVYuxFK2nJannvIYBtj
	 UYX6PFxgZ5E1N0wzh3fv9pfy5nzMk9r3g0aUrkSenieVaFvha0etahNJd8sHX6bKioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Qzul5rMs;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11CC606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Qzul5rMs
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so426716b3a.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624744; x=1798229544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICmaJFdLp3l9jZgWf+pXY8oyU5q0XcXmXnhdOfL3r3U=;
        b=tN7VC08877UunxPmy4/8LmBpr2lSX5Gq+JwVSmTTYgLfh5vxNPsvPCPAhb736QoSw7
         l/Ao4ixTDqxlBvTpHFalEZ9ZUdlCCjyoPRrnxWaQmdCrXVeEtwfxLQFqE13SZeST/qRA
         Z0OM/Et5diIH1+GOG/efwjuSQ6kwF76MmD59YIzMVEmYeriXWDvLo9wiVsIepzENgkFg
         wmKX5tMs5St+Xt6xJGAzbT1EX/1HtDVgQAmvnQxS2hFr9t4F7M/AlAT1m/Xx769ejrd2
         z5bEYaPUCXQjtyUJpv3iQsVTrvXDGw0ScjV94G+E/dI5M+ZFwtil8W9A0C0eaqRAmzg9
         HNBw==
X-Gm-Message-State: AB4q+uEvC7QS4Ha6quP2KlAoPS+dZuuXnZpgCioDpwPrmglSyq6Zlxl1
	L/BGlG+JuBzS+UzZ+c+ubyrKZaeMwUCLX++jFl3yvIsGZj8RBkHvrmYCo3/EnBqLXpkD01nX4RA
	iS38KWWTW1PlRBmHbBC9+9uCQ9qjJ4Al5D07bHlSZx2iFkQu6NDULhq5zJn3h9jW4t8hmifZJe7
	djE6/WnQ1c3EkzyROTYdI2Bm9Zva2m1bDn6ditfhd0yNUDKGz6xG8He7rS8VXwwlkLqkrhFym89
	HD83yRDFLzz1mKxnU0Ez0vbu/Oc
X-Gm-Gg: AZFdTZe5PH+OtqDUm9uWWqRz4pQRZURKlSHiVne44+fAGEm8uFWSXBvzbdC/fpT5U8A
	376CGEHmfWqoEHeyzKi3KjREmOyvSa8U4TZmJ1VYWv3ZtgqP6em5Xxg9RmZDhA+w9Jr8f+s9Fa6
	/cPleOIa39m6Fwh0X7H0rmpUYsYNDJLlsNUXZYIfTckC8eK3hrSx+ZzvuxJTrr4qXVNx0M47mBY
	bd3NXMS54rloSxNQUuvEM4bI0ubey27nuIOyLifjrdPyrQ/xBnvU31HOTBJia3s7Ju/T5JivNcK
	WpAQOl/w+t2TeymwHfkEwgGUEMXOtYRMer88UQXRucDe1uKEROjx+k44/xMWUDNXxsMFeEXtjAf
	U9ls2ITrUfI0BOrSDLl06z1CW0pK+lnOaoh7Tl0g6dH1cbCOCpfii541ZT+w1rLuv0z9rPfKyFg
	sbK6qxZOn5PGReKgZ4ww2UtRDlGi6KT2QPy2lkxmE/3B4MGXmfCaqa
X-Received: by 2002:a17:90b:2ec4:b0:3b9:7fac:f578 with SMTP id 98e67ed59e1d1-3b98f46e1d2mr2562124a91.0.1797624744122;
        Fri, 18 Dec 2026 12:12:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98db4af06sm676740a91.3.2026.12.18.12.12.23
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac9b7e31so36856821cf.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624743; x=1798229543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICmaJFdLp3l9jZgWf+pXY8oyU5q0XcXmXnhdOfL3r3U=;
        b=Qzul5rMs159G/fes9NLduW+Ka0/ql14H60mRtIqu5mSgZSK+RP13CHw5L6H9/pbcOO
         /3gAVFQzlugCa0R/yOPxjx1BjSu1rHwVqjZc8n/oF8srDlROcebhnhG5D+IGgtb/LryQ
         j9A5g/gQG87jj45zJFIfcg2aeSxUrrLOBf8ZE=
X-Received: by 2002:ac8:5d16:0:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5605d0646femr61216681cf.77.1797624742894;
        Fri, 18 Dec 2026 12:12:22 -0800 (PST)
X-Received: by 2002:ac8:5d16:0:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-5605d0646femr61216191cf.77.1797624742384;
        Fri, 18 Dec 2026 12:12:22 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm78082721cf.8.2026.12.18.12.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:21 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless 2/2] wifi: brcmfmac: msgbuf: reject an out-of-range D2H ring write index
Date: Fri, 18 Dec 2026 21:12:19 +0100
Message-ID: <20261218201219.2236728-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201091215.3661018-3-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-3-maoyixie.tju@gmail.com>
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

On Tue, 01 Dec 2026 17:12:15 +0800, Maoyi Xie wrote:
> Reject an index at or above the depth and report no new items.
>
> Fixes: 9a1bb60250d2 ("brcmfmac: Adding msgbuf protocol.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmfmac/commonring.c | 8 ++++++++
>  1 file changed, 8 insertions(+)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
