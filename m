Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985608;
	b=3rZn4kM1IBfoNgufpiAxLaL/gef/bnhXq44RTwJ8fdku7CY21wtoE0kyO1IIy9Z6whJ7
	 PfgdZrbsmT+ecclX3KmQ6RjVGNkWctHzY+x6LOyualWe2mHr5nIv2eD9EszlQuT2J1GNg
	 BaOKg5BlM3vy9MuMchIYn4rdWgDqwt/Edp2cIHQYtQ30bDsw0fWToxiSiS/vpDHV5Gbu7
	 pjWfxkhiQyQD2EbYWEUMIkMd2kxr3TVGzc1x/CRhouCGH1l6IBUbGrHyZZkc32aKQJMPa
	 NqK3ogVZ6QLNLbFahmmkRwQHqtrk/jC3+rKc1Nmct+pEOf1ELjJqzrTmG9uvL+9P6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985608;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
	b=LSYn7+DB2OgyA8wNp3h6xMr2y0jCnT00GWkevzaVPAdF5mS34qr3MfADUOuy5yI0JHLD
	 yTC7w/TlSVvETJcIk9//8O1WJs5MjiQ+3ounwzsNC9mgJ4zj/wloHINCE93xZHH11rAb0
	 SkQblmUpIxJnDxvlTSu8s88W/ZQC7XN11oObJp46t5WZKH6eXAheV+yCrVh4oTC5yz0cx
	 Cv855iXWtpshJhQqaPJoYeXTU0ZvEz3r7324ZlRdYXWao/9GJUos7XBzD+phGvYSOg/tX
	 jg93OKor/h4qXxx0awOcu5G/Tp2nHyRiYi4UiZKyLGHccpQL4hNLyQ8kWDxxW0/astg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Da8jekKX;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58981606A325
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 20:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58981606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Da8jekKX
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso5966296a91.2
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:53:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985608; x=1796590408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
        b=MbaL1r0FPSuf7PmbVgGA6aj8s8HZLMauFpT+W3d0c5nxf2rL/KY6WvQBUkazGkcyuj
         dejl53YMto71Kj6hI62hwRFOo38+L0hXX54fDzkGeFKn1UZfxZtrqYR62UtMoDf1LcA4
         QxH8EutbIlPg1wS8KA4nZ4uApcQV3agPbKt6pbYeWGzoArybUJzEXCUgL9I5N3Zw+atQ
         F+Nfc1HEsmRuBGEanuzC8OAWZ57g2MRMpeeOrUhSV7xJFuwncKHjtTXFt8/NtBlucOj1
         YwrGcDDScmZs+TrJBcPLvEEAr+M1qX7KEDlZdWB5tX5tb1f3bZd421754/d0489ohNwc
         wDPQ==
X-Forwarded-Encrypted: i=1; AL+hErHZatqiHaPPtg2agY2i+PTbp9+IDTLQwgIi31PKO61Kj30hYq03f/m6Pg1oot5tBjyGW9pPzyJZ0hn6UIx9gQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/mJGEHQS+4aO56le+GbUN6IBlsUDzktE7/Hrb5vvQCPUXO7iaV
	Zp5jnjkesRlNESoFhqNcDyLIp7XmqQVYmEMMfnZMamdoYXYsvoCcRBHsm9GgywjVaWiPDOddSe3
	NlnQcz81ilWcBtK10Azc4P/CbQN4xrIydZ1d6SNMvcurd9ffA8zFenoCh87uwL3+sD8n0SOPj3u
	SeoZtb3ZeIc2ZLB0GhMZ0DSoUq8Q4D3vnmyJ8YV2w8eXyRKrwvyP7feIOxSCI4YelrhrgIdb4Z0
	hC9JcnbqERptWvEM8LsUM77FnmB
X-Gm-Gg: AZFdTZdnCVKyYZuFySZiMSXSFlWQmMa4w//cO0XXoPVMtSnKn2hNRPLjhFy+bZGgmoY
	3dbSMNkVteiZJpOhvd7HJIhKQpCsApLMfZeFvQjlmXdsEqrNJqBShO2BNUAnGUG1t6IjNOo67SE
	fviocXjbMtbPUPsbf4wGH/ViqMNb0oNWohcrYlxZy+CW8klXEP1H9v4q7aO8x3qbqlErkjdY9lT
	QvmzmPLLXxGQ91aF6/wcIj+m//rNSqeO9go4vIz2BrPchrlZ6vrkvQfb7pwUSB0aEEWREwNun3B
	TkNiM63k+BF/dN25pCJftQcVZqtk0JSKN7TKgNR03CjVMMKnMByZpJAvQvOZgqY8v7+j+PZR6Vg
	ci+JgWtGMgJrvtCZ8vdZH505pMdHS/w6oVbzy/4Hv4Cc/lEyFv3D9Edyi1FfcdAH1fD6SEx9ftu
	MBbNqrRZC6LnvJP6x9rQt4WP/vFGFI0mwb/tMAP4o=
X-Received: by 2002:a17:90b:5109:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b41c95ce8amr32189851a91.57.1795985607420;
        Sun, 29 Nov 2026 12:53:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4ddf8baaesm11111607a91.4.2026.11.29.12.53.26
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:53:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso9774924eec.0
        for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 12:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795985605; x=1796590405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kuA9wt/N9ITd+Ga3XuqIm/kGUzQmamJe3xjl9hwpnqo=;
        b=Da8jekKXA8VWhuK4lxz/5xGeIt0zTzJYEmeVWpQ7j9QTAf+Yjacz4wck4h6/a9DNpC
         qip7/noxlH6/Hf5T7NIigSMcpwoW3nCn1V+HLB1fb0hcKSbD7m+jsrckx1RGgVA9yUkc
         Q/on3Sy9KrzURDGguMrIsc1ZyU7yXtcI2PIG0=
X-Forwarded-Encrypted: i=1; AL+hErG03LZPWVR8gRkJfCm1FTvuhqbxoQ9uHNPanKRnGsc7oVQXWQZhhNSRlnNRZclfCGmbTqacjb8ISipo/jtcTg==@vger.kernel.org
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr30372346eec.9.1795985605319;
        Sun, 29 Nov 2026 12:53:25 -0800 (PST)
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr30372321eec.9.1795985604636;
        Sun, 29 Nov 2026 12:53:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm104191786eec.21.2026.11.29.12.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:53:24 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Franky Lin <frankyl@broadcom.com>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH wireless v3] wifi: brcmfmac: zero-pad SDIO write buffer to 4-byte boundary
Date: Sun, 29 Nov 2026 21:53:18 +0100
Message-ID: <20261129205318.811743-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126212416.1397643-1-tristmd@gmail.com>
References: <20261126212416.1397643-1-tristmd@gmail.com>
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

On Thu, 26 Nov 2026 21:24:16 +0000, Tristan Madani <tristmd@gmail.com> wrote:
> brcmf_sdiod_skbuff_write() rounds skb->len up to the next 4-byte
> boundary and passes the larger size to sdio_memcpy_toio().  The 1-3
> padding bytes beyond skb->data + skb->len are sent to the wireless
> device uninitialized.

[...]

> Fixes: 78b3f1c5be8f ("brcmfmac: replace brcmf_sdioh_request_buffer with brcmf_sdio_buffrw")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---

[...]

>  .../net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)

The original patch was already applied to wireless/main as
f935e48bd9a6 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary").
That actually was my mistake. I acked it, but left it in my todo list.
So I had a second look at it. As a consequence this patch no longer
applies. Please send a new incremental fix on top of current wireless/main
and use f935e48bd9a6 in the Fixes tag.

The version history is also off: the original unversioned posting was v1
and I could not find a v2. Since this is now a fix for f935e48bd9a6,
I suggest sending it as a new unversioned patch with a subject such as
"wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes".

[...]

> @@ -317,12 +317,23 @@ static int brcmf_sdiod_skbuff_write(struct brcmf_sdio_dev *sdiodev,
>  				    struct sk_buff *skb)
>  {
>  	unsigned int req_sz;
> +	unsigned int pad;
>  	int err;
>  
>  	/* Single skb use the standard mmc interface */
>  	req_sz = skb->len + 3;
>  	req_sz &= (uint)~3;
>  
> +	pad = req_sz - skb->len;
> +	if (pad > 0) {
> +		if (skb_tailroom(skb) < pad) {
> +			err = pskb_expand_head(skb, 0, pad, GFP_ATOMIC);
> +			if (err)
> +				return err;
> +		}
> +		memset(skb->data + skb->len, 0, pad);
> +	}
> +
>  	err = sdio_memcpy_toio(func, addr, ((u8 *)(skb->data)), req_sz);

The tailroom handling itself looks correct, but GFP_ATOMIC is not needed
here. This function is always called in thread context, so please use
GFP_KERNEL.

Has this patch with pskb_expand_head() in place been tested or do you not
have a device for testing with this driver.

Regards,
Arend
