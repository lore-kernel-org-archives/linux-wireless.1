Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624742;
	b=ypqgYc+yoAQa8ueLIh87b8E+79GaRK9j09ZB5Oqp87bZ49pVB9D2aXHPFm+HKuwfrDFT
	 YulWxErAxi64Xn9kTOIoB9it3ZIoIET9gwCTurn1WUR8Qm8Eg3JTISpGu3w91NNyjr1JE
	 n4LpI9BChmmPopOVYATv90XnBp4RHyKGDaRrDiml95dDKoAzOXeILUDTpch+SER8CZYFB
	 fIiikhLxh9h7C+PthAcNaJ3cMge0BMv6AgVdaFc6imfv9/BznF973ZC8REtip8ijNxj7H
	 zu5shvaE2S3lQAxDH15TwuqXfY/WCIqJsuc5j2Zv0d9zg6snUfoIxdNzwzGNQhGn+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624742;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=WyxXxxVdTNfpQuXP2aDCVmWnmd9k4rkRZ7s4PGAoKJs=;
	b=AKbNoV7cIYIIrtEZufyQBfpyXWT1khXLtnrc6K8KbzeazH2JNULFDhMwcXKG+L7HZrTf
	 7/P+cZKXKWwTSaIi+XxKcE1zuy41yY4jBMIK1oqs3cR4ClYo7Y+NRKDjN3gJkFKWQAhG6
	 lrKOBhzWttQWV9jWcTggsj64u/cQYN29GoX7sClHqOAG4NZwQt0NKdbPKOXsEM129nmXV
	 SxWGxS7x+l4uImYxHKaDgCHDsfeweY4Np/ci5Lk0l+K9RcNn3D3TCxSZ0KXv2o+mJ/WG7
	 C7n8ZeWU+K4GxGtY6pbVSjmYquTG2X2UZgKdCX91nyEo0tK0hsQj3BA8OIeiVHO9BQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dUtgdZS8;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9F3606A331
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9F3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dUtgdZS8
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8f22973cad1so692345b3a.2
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624741; x=1798229541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WyxXxxVdTNfpQuXP2aDCVmWnmd9k4rkRZ7s4PGAoKJs=;
        b=LG4XbxSGldjAHHTEQaC9b6j/i0Finy0bElL8mhz0wISWQ5GGIvJNFu+Dx3QgU/lj3S
         U951Wtv64chSFM480M2XQDVTM5drxSf4mnOuj/ZHdiHj4dm3wCuiTWPxDGdt6sGhGyoT
         0nOJ0dAYuomq/lPQmY707do3YsgsZIeis+HGp75PiXlGwzdsnqpqhWR4m+ZenoWY/yga
         dX5Kx2ham2M4TzhScVH13uWGiVB/53SXaW7d4HsXeUHFtYPMdKVwaFwQY6ooE0aFQnyH
         nruPMGw0qV95kKyFVHdMf0hViHiv0zJN/IYAoz3Ksp9Qn0jEIJIZMM8Ae+jmY20u7oIq
         2bLQ==
X-Gm-Message-State: AB4q+uEHQvHIWS8gQtNW0SY/CtqDqSZunLALtyfl8UBuajx2Bk9+8yUM
	AwhPnh6NIDmtQe+PTf5nP6ePJKEiygnZPAu3J4lYard3TOmwKTRIu5+XjCXznjS8lII6klyi8tH
	4ajCY8E+TTDpXU8N8y9tHIxN+IXlMwUohmj69zMj2PkA5aWyFvsbyj4KiNdeE17wdRWZ5Yk2oYJ
	OTGs4ZsdHIqjx9iJe2ovfz+ynlSN3bIbfKwu85jmUQ68z+fL8Mv73vH4uK96Si/hFLPoi25F/vQ
	5P3++Jg5fhj3gVRj+qc8TwPDg==
X-Gm-Gg: AZFdTZeLgOJ812wPNTz9zj4T8Q7Vx1zTVoEWh9/P/sIPpb9ilTmRkQh0Ioy5XCH4YOD
	EOr2N3gmp1SJTbC8CFTqSs5YWZQK7IbV45plIlVxluVxZzfS4H0IBRTLKIgID0ALkiZafSP0kT5
	DoChaQBP3psY+5fDx1WsMVZd18q9p+2xZz5CSCs+pUCbdroL5tfrjrrBH94CiMn+C/Y5pRPVmRc
	ixvFGjTorBvtgTE+XEcwzlb66M/2h1SeABiBhUAZc0lw4QktLKr+XovnJ6MpOVMiHo0WZ5wg4EW
	GsCT4CfBWdikpnSukyC9Ig3+r/vAy5xGxidPq5Mm63B448Np5jNJmIbAunitImY5zvb5qf6h8jP
	kPVq7CTnYud5nNghP/jvRNfWi5dXxp9wwbc9m8Wnb+8neEuebXbxeN65ihwyl9uFiY2/uBOTLgq
	XqVevQb9Ybgd3kI6NceIEJR38JN6TuRwuZTsyNpG0bc8PJKZV05Q==
X-Received: by 2002:a17:90b:3c87:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b96ffd73ebmr5357303a91.46.1797624740856;
        Fri, 18 Dec 2026 12:12:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6b2f89bsm304256a91.7.2026.12.18.12.12.20
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94d50bd21f9so514076385a.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624739; x=1798229539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyxXxxVdTNfpQuXP2aDCVmWnmd9k4rkRZ7s4PGAoKJs=;
        b=dUtgdZS8Ezf4h65TZ8A6XNquZxsB/7Uh/RMM1szPqQ9wfqSgzxFZ+7bSLe1ua6v229
         2tCGxF3Ch4RJc6Lp5K5KwmByRLzw5An4JyZgjjEuMy2Ou1IBS3LVrSX21Ub3T2u3zcFe
         wHIStZPJRBlMk0Q9TE6oXBUbDYAJomxlvxkJI=
X-Received: by 2002:a05:620a:a813:b0:94c:901c:85cc with SMTP id af79cd13be357-94f11c0e439mr975659785a.30.1797624739488;
        Fri, 18 Dec 2026 12:12:19 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94c:901c:85cc with SMTP id af79cd13be357-94f11c0e439mr975655385a.30.1797624738969;
        Fri, 18 Dec 2026 12:12:18 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8c53asm735119885a.32.2026.12.18.12.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:18 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless 1/2] wifi: brcmfmac: sdio: reject glom chains longer than U16_MAX
Date: Fri, 18 Dec 2026 21:12:16 +0100
Message-ID: <20261218201216.2236228-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201091215.3661018-2-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-2-maoyixie.tju@gmail.com>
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

On Tue, 01 Dec 2026 17:12:14 +0800, Maoyi Xie wrote:
> 16-bit length. Sum the descriptor lengths in a uint and reject a longer
> chain.
>
> Fixes: a413e39a3857 ("brcmfmac: fix brcmf_sdcard_recv_chain() for host without sg support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
