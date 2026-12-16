Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419825;
	b=zQEuyg5Zh/oqZWiYfH2MTAmFULjrz2BJAkQHcTSGqW5KljUXdgYZo8Gjrc0e2Z+pr8Jx
	 1+wiyThXkVtnB8+HuSq/+HJZyF65+EoGztF6zPCtT6vBWfoxiTIJ0d6zs5IlefFpSgTM4
	 XOnFhRXs4DFLwU9jObG36inUlT1862OtlEsrRwSprlfKm/DXIaFymCMH8w3vfQkLn9iJ/
	 1Qz7pVGuEJ4Xx83CoTwLYhVZV5glQobQCWa3kXijJLtRIK8l3hpKIMNFr1rt81tSNlcxo
	 Y4QwpFWeEyk7UDoq3qTDrepyhD7HQLYKv4IyJ2EpV2Kk64dAg4cPaBNTnQUXSYVXQWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419825;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=4FVEQWcShk7etW5UMFzmIlnEpmwWgGEdVLrwvq8Q0bk=;
	b=fPz7fV0lmIksPMevRNTn4R8nUebCcF+ISBqgPK0R/hjQUe5LjFRWvi3BafZJaiB3Sk0X
	 /szzU8uGIOkd5jh5vK6TRKM2sJczhKmAzG6wEG02pI6jVNz43EGvhVBKXIsp4S51VdmTF
	 vJxTmTjifUUkNQNUDbw75v+jtbQAR17ORgSD3gqsNG+TAn9T+kJDu0rJK5N/xyhxKHrfM
	 VInu+ji2MWuYUrqL2gaZeNvB3UVSBHsPjmmqMq8voP6RJQsRHH6noRVSF/gfB4LMbWHut
	 fFbrHJPXois5QUlK1IZJIVuKodoifAep8OG19k5lPhT0c059iB2jtYeVvYw5dR9li/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NwDpni8W;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C55606A31D
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 11:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NwDpni8W
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1764697d50.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:17:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419824; x=1798024624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FVEQWcShk7etW5UMFzmIlnEpmwWgGEdVLrwvq8Q0bk=;
        b=w2fhgwIOQdjvQnZC9cAfsRGbHhDzdoAK0PQnMnFJ40rEtxuj46TjhMLkVma9VppxjZ
         anRvPHS17dIohaStUa2IA2R1egjKIy3zB6AIFk8DwIVZRWy+vabWFMsj8y+7BHZZB9P7
         1H7s/iEsSUmd8nJfl8vcxo1ia+gzdbUQjOo0jMT4YiU2ezmbEIe1y50zVWCiB/y/c5+q
         BVoYwaBqfJNds43saP6dfP0RAFBCTi+LOG9w7x501UN/WoWbrJq3Y5KylyY0Fq6Y5iiO
         20xjsxAxsamZxme4wtw17FwGkv7HwhfIEL+3sLm5UcHO4wmGTtcvkL0VRn4LrOED41Gs
         bZHA==
X-Gm-Message-State: AB4q+uHOF3a6FlwIXYllz/L/9d7rQaeII66RqYcSUtnMgZw9CoHEvmRV
	iKNysRC/PkomkbKwXI9TymoeiOK/hAX/4gLIZoL0htx2z2iXQ2wG0ZiaiQwJIH3ab0prOBhMR2E
	MR7slmXW2j8OIi/z9yF0TriMtPk9KMg2hUQF2FUCAKq4rsR8b8JnWxCNVRR4EVZFO7dkIIAsn+S
	j/d2iGLsZqiPns0x1fOf24/TOZjobPAq93QTzvB9gu9XU6A9Ow4xMpk3Imq8bAhZE8j4lQXSFJP
	TU6OgjA3rpyzn1tv5j+vSjyDiro
X-Gm-Gg: AZFdTZd5ZNooyL/uqUvMWnWjRj9WjtNieso84bi3SDdtRsYcmkt6DjV7Dmc/yNPmPzv
	X0iaINno4lLHnYt+Wffad2J4KabXtmnNYiKBqw8Lfvdgn6+N4v2zxyDpK8UvsGSf+wbJbRk1Lsc
	zoj/xkFSmwjJ1YXUCDBLrjlNlsdo94Zjfv+mlLcgVUPgywF3QZwWddGpnZUg56OE0wVrXJgEoFs
	fHxeOLhNJnp1P3sMsH/oQ4m5GYnJbddyuSl0WCBEviQ9TsfQq7FlMPKIvf2AnTYdaBfPJ4Jx2RU
	PxoLuAtDn93q8hqJTIa5NrLKXsdpuB7L58AS13wPLBjVJh9YojWCcFDJ32tBZRzU2l0kibL3JFS
	BRbRGIytjQjG60XWgwX5zDdYXtALGuzDWIH53SpSCZBToPmehWDsmkCY8iSwNlurkhz6gxDB5wP
	wSLcgaVNdA9lfjiKB9F1GuJCCNp9vPyFGxhsjdjJ547YAYpa0=
X-Received: by 2002:a05:690e:47ca:10b0:67c:a46:f448 with SMTP id 956f58d0204a3-680a5a9331dmr417905d50.72.1797419823869;
        Wed, 16 Dec 2026 03:17:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680b23de467sm3219d50.32.2026.12.16.03.17.03
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:17:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1621825c88.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 03:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797419822; x=1798024622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FVEQWcShk7etW5UMFzmIlnEpmwWgGEdVLrwvq8Q0bk=;
        b=NwDpni8WU25qYcUewY55zfIW3vxwoKxBzhvGYp78WpSQnVgIx9vzT4LW7HvJHeEyti
         e3JJqLdC7rnOqC/eL1t2Lw8N4nwHLOIkHcpZgfb0Zd6AkNS4WkCX5Uwwy2HiJTIaxVlb
         j0j0MsfJbacSUHPNzEeTcR4ji3Dd/1r6cVjJ8=
X-Received: by 2002:a05:7300:f691:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38a577f772cmr2277818eec.31.1797419822473;
        Wed, 16 Dec 2026 03:17:02 -0800 (PST)
X-Received: by 2002:a05:7300:f691:b0:38a:474c:f835 with SMTP id 5a478bee46e88-38a577f772cmr2277755eec.31.1797419821621;
        Wed, 16 Dec 2026 03:17:01 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm3500569eec.21.2026.12.16.03.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:17:00 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [PATCH wireless 0/2] wifi: brcmfmac: check a glom length and a ring index from the device
Date: Wed, 16 Dec 2026 12:16:56 +0100
Message-ID: <20261216111656.1962975-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
References: <20261201091215.3661018-1-maoyixie.tju@gmail.com>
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

On Tue, 01 Dec 2026 17:12:13 +0800, Maoyi Xie wrote:
> These patches add two checks on values that the device sends. Patch 1
> rejects an SDIO glom descriptor whose lengths add up to more than
> U16_MAX. Patch 2 rejects a D2H ring write index at or above the ring
> depth on PCIe.
>
> Both bugs were found with a CodeQL-based static analysis tool that we
> are developing. Each bug was reproduced in a userspace harness under
> AddressSanitizer. Not tested on hardware. Compile-tested with W=1 on
> next-20261116.
>
> I used an LLM to help write the harnesses and these patches.

These are long-standing issues reproduced in userspace harnesses, without a
confirmed high-impact hardware or security report, so they should go through
wireless-next rather than wireless.

Before I acknowledge the patches, please identify the LLM/tool and summarize
how it was used to produce the patches, including the relevant prompt or a
prompt summary. A reply here is sufficient; there is no need to resend solely
for this disclosure.

Regards,
Arend
