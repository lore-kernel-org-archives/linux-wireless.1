Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626862;
	b=VF/KEIFvL/7k/TiCNNhNY9mO5WCSw1+8dUjbq11kHV/DKMoCkUZ2pnIRLV3qL4zUbxlM
	 70iRIsjZ7jW3aafm3YAxvZyEnwtpMKQphW/HjyMCRongVG2/oAywMi5uT/LoXZ8y6gu4E
	 q8Rgr0/KqHWGAD5B/4Q45pOqDaZEJ0OsW2V9oUd0CqMJdJxZvrMNqD2+EHsfPgRglYJsn
	 EMXuFfTcvzQ7OT02j9Mr8v++WUGCp1jJChVpmiXeVva9MdVMpNBtGzoi0zTM5Tt5VxLPx
	 bbFRCqGf8RVHy4gMRu+Ynin7ft/LUcEQ7w6fBjA2TYYC4G6oCV6vNvzOVii7vunsfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626862;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=vP4LWVfDUVdHQJmHQWDPsYWChmH9cHJ1srQVoW8c23k=;
	b=QzbhQrJ1grTtB9ajdVC85LittjJB6Tn8ZtJtJYfZeIyuKViu9PeAx7pMqagJKfwHXCRy
	 qWW//z540//zJD+gXHTR7rZw/n9UnFh3y9GC7vsasfr4eOubZgt9A//N1TpUFwB27VtSI
	 shFatzFWc0JiRE9/+kihcilZ5+xCo4GijGdtTzeN0YugChZbBzg6oltC84eSprThB09Ng
	 ju82osp5qLo6yybt2UZXJM6GPbZyuNK5XrDdj7KpZw6AW8oHkr5TpKCrioLsNPerNprg4
	 a1FeT9N/jFO/GonVwckolgPmhRwmm33wBQkPSNO3e6BsR0nV/goua06FqvSdTdz1dQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="PCk/nymN";
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4FE606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4FE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PCk/nymN
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8f23caebb97so479466b3a.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:47:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626861; x=1798231661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vP4LWVfDUVdHQJmHQWDPsYWChmH9cHJ1srQVoW8c23k=;
        b=tq2z0ZuxSgOREoh6ankN1TRc+BFYLLlHQH4rcc2kKBuDVdEHZW6DTbxMkdOBjoylHV
         RGQXs63zJv8Y110emJYLdUPbRHa2PXosrWqdcWKIzBhlqFMlZWjCHV+1Sc9WKUIz0v+/
         nrVxaAHUhlo4/7Wdsux4ohMmWBwixh1CrqWz5xBN5SUoe6vEHvVsIiwu0urQnWAP5sWG
         SuYFYYaKKKCpvd41SbZQFiV/PtJlVH2vFheyzLr8pndAZcqbObTsKexEUIxt11K6YkRO
         V+Tur/sGg3NAbmrkcch2Mhixr1AN4mRGxJihLSzXzaZH4+7bjMIt1X5vp+o+8X/Mln/E
         L17g==
X-Gm-Message-State: AB4q+uHiHUN4Ug7ZpjVp7qftxxzdWjLhihVHdXaxY6yYwDJB8X+G0vyy
	2Mb0MOkOB2lY2dMfvfzrrniBk0+sJEMg9yz88hXh83tOsjcYiErMLU5CyM7EQQajLAUNV1E4EoQ
	00NCBPyeNz8ht/mk4d4KOAmGXFopTHvLq2lLaWBQIp46nESpT/eACvaL6fpu/d6EqfHDPSnOxpo
	2BYnr71MzKTNCtULCNTEtE22VqKh2imXgSuX0KQfg6xnmKIAL0AieB0DxU6jf2FQy61m2PJ9WHz
	vbInvFnPdl4wuLP1yT8nhhUQOlJ
X-Gm-Gg: AZFdTZcKpw5cWtT/tTMksXtuBqOA36iPwp0nixRbUyo/Be5m1APlXqZno/ZjGr/FhmW
	VyzGIKDQAWLpavZDTdPp3HLIi9T09ZJk9o75CGa8TqZyUg81NW68K2S08R6e947h8EEcfBdyegO
	fyhzxFzzmtd2suW/qPVaoQKCAzqR12XbHIvsugxPh5lU6PvnSkXxjQNP7QKOAkwFUV0fkFkt6Ls
	UeLCkxh9nNoU2K7lW5/aF8DSu2rMPHljFsgGKZZ/JI8F8UZAPvs8diEViZUmAz8qcoUqtVNevVB
	Qw/XrND8OCBPyEdqlrLCkmZ4K0hJ9gIXXDdj0++nGOlS9mT/X63ZeW/He7SM5DrweMWQ0vwEe1i
	aijWwIOtZcCnT2FfWU4klsk6oWk1Z5XC2+7LguajWhJWtc9V9shILksYKHgWrJm6T4KlKZTD7kO
	Uuo7JwtnnEeBbMAMlYwpH84p702N3XbkYMGau3VD34x6i7i14=
X-Received: by 2002:a17:90b:17ca:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b97029e940mr5358078a91.51.1797626861076;
        Fri, 18 Dec 2026 12:47:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6a1ebf6sm351744a91.3.2026.12.18.12.47.40
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:47:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-560597c981eso17355511cf.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626860; x=1798231660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vP4LWVfDUVdHQJmHQWDPsYWChmH9cHJ1srQVoW8c23k=;
        b=PCk/nymNL/vmelKvU7nFQxQZcvQFJhlVGyTZIGJRjsN4BrSnimlqimuFDT2Vnw2x0d
         qnPgLx7bwtp+Ej5qfZtFvhJproNAJdJUbyHh22LBdvnzcsIgPCFvPvm3bmMtdPZWW+eb
         49jVrwhQGwqTG5oJFasGZCu3+Ge295hQhLYwM=
X-Received: by 2002:a05:622a:ea0d:10b0:55d:13c7:c232 with SMTP id d75a77b69052e-56050af011bmr87428141cf.51.1797626859708;
        Fri, 18 Dec 2026 12:47:39 -0800 (PST)
X-Received: by 2002:a05:622a:ea0d:10b0:55d:13c7:c232 with SMTP id d75a77b69052e-56050af011bmr87427811cf.51.1797626859087;
        Fri, 18 Dec 2026 12:47:39 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8060sm78603681cf.3.2026.12.18.12.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:47:38 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Serhii Danyliuk <daniluk.devel@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH] wifi: brcmfmac: use country revision 1 for UA on BCM43602
Date: Fri, 18 Dec 2026 21:47:35 +0100
Message-ID: <20261218204735.2747480-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CADGqs8FbNM73Q8uMxLuWU_kfi6g17ahaOhkXoEkR8kKvrixnuA@mail.gmail.com>
References: <CADGqs8FbNM73Q8uMxLuWU_kfi6g17ahaOhkXoEkR8kKvrixnuA@mail.gmail.com>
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

On Thu, 10 Dec 2026 16:50:53 +0200, Serhii Danyliuk wrote:
> When the platform supplies no country mapping, request UA/1 on this
> chip.

The posted diff has been line-wrapped, including its `diff --git` header and
function context, so it cannot be applied. Please consider using git
send-email for future submissions to make life easier for you ;-)

Country revisions are normally selected for a specific board based on the
radio front-end used by that board. The fact that UA/1 appears to work on the
tested Apple subsystem does not establish that its transmit-power limits are
correct, even for that subsystem, and certainly not for every BCM43602 board.

Before proposing this as a formal patch rather than an RFC, please establish
the correct board-specific revision from authoritative radio-front-end/regulatory
data and verify that the resulting output power remains within the applicable
limits. I cannot acknowledge a chip-wide mapping based only on successful
pings.

Regards,
Arend
