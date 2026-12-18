Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624734;
	b=kkL/poY1rphACxG2mZ053sAf2wJiuN1Fo7GSmSMp1JFwDwuCppuJI7OqDBzF6y5oL+2X
	 jOB5358vfSJUM5DlY0UyqcUCpBRzStinJTJd44gCjlid9C8QD1keHoinVA45OHBRLrxBD
	 0Ncyf0tdH1eZSh24nwBxlnwCgKOyqGtZPhE5UFLlO883TXA6Tx5EkhNs0NubHDWqn0i2k
	 MMVyiquQ3J75WTQZif31VfqnD8t00WGm55uEtDcGTufREYn8lO6382EkUtzAuSgnJ67Sk
	 NbK1dkYRBjF0hXEIU4kTM9hNYgX3HO6aF+MDN2DelWaV46+YUZ3jJ5cPvlDP/n9hdYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624734;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SQ0qwBRrP4pibS3FfHLwAKLYxDrqMgBG4/T3RLRXlwY=;
	b=yibqNlk0eLjPnWDZ6+p6ibkyH4KRgOOvt5xqgNTadwJUB/x/ETE/XBHEufIi1dWFUFCr
	 gvA9n3j3eAX8X/+vvZwfsSqSXz6dFQ6m6kx3Cp7rIiEpunIA2HjidFOu1w4STGQ/hlwQL
	 MCka+K+savAm8KPxbwgSFPEw8tW4GBpHOQ1tjfjY2QolCG1nC4Hw3M6m0XL6JbhOpTQoy
	 xzKHbe2/m+ofzYssdwmFRaKY/oAx/8oCIiteS2FgSI/HBjTWcnStcrcEZFpHgpal2yYfh
	 e3CD3PZbhDKTe3ilp3cKppGX7CnURtQv0uiX7BCORGGo8UFQ2Mi4YStN8iXis5/lcJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ffYBxqaG;
	arc=none smtp.remote-ip=209.85.219.99
Received: from mail-qv1-f99.google.com (mail-qv1-f99.google.com [209.85.219.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C9B606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C9B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ffYBxqaG
Received: by mail-qv1-f99.google.com with SMTP id 6a1803df08f44-9243e459b1aso13696236d6.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624733; x=1798229533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ0qwBRrP4pibS3FfHLwAKLYxDrqMgBG4/T3RLRXlwY=;
        b=b5T4iJDkUTFaGP/0PsX9txHQXH+SDFK/lS+FOKDKgEilfVucPndWygPz+TPljeU0rU
         qym9VwFxTTYfGqWZJ99hulzRysVoSGKjfjaa9yuqYhdIlIZnorrRZFKthuyDo78R5zjr
         y/mQwDLwAZ3Thxiw2rrynXfbe++4JwCJmnwDnCLWpBOixS0sAsnKQnlGUAPhQ1fIx1Fj
         RsUrI7uT4JSzvT+BvT5pdmiMXadk8MrImTFLjerndX8mH14WIGR4uavYJe1QocbxJ5pG
         Z2QOeOrb9PhMvQTCi2marZdczVWtwbIbSimJO2E9JOv6ufPW4v3+Gy3H5sHaOBiluWI2
         EZAQ==
X-Forwarded-Encrypted: i=1; AL+hErFhaqp0Dz56hmpIZXyRGiq107ZQnxJU4y2Q8qoXWJ64XVEx2VQiM8NpNELHM+t1jZ+WmkOj8th8hSyE62nqGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdx0CT9UKZkSLJz8Mlx4ls742HpdMKw4lTQqqKnidyIxWDuEXM
	tEkEpxrXpDcCi0G3/PoS8ehO9XfV/LEX+yCfQhjt1zWuE3qvayhwlDXpxnMYxM+paT0ooLEo4nf
	pDwTR8rukm/8SDPdH75HRUire1zBYTZ0Y+bPXf0sgUg1YsEzMhXfesBan7kFsRXFhZdKRSYi9HD
	85asRWvYcbFpFg8q6B71iXYaAZFkDDv+MC14zKzOK9OfdK/LF2+po3GhmhMf/0t0/mFe3GkA/Xe
	FMddDB/7DM9omiKHMWcdNgkE1rM
X-Gm-Gg: AZFdTZc0J+eelnEQPgd3gy+Eqae7qhZAtcDaggSPpZO+xW5HTD1e6F0Md3RrALV0CU3
	0K3mZuXS5k+somMRv0K6E/QTAw98hFrO8GV0wJmmMxkuFGBbh4Erm3NWuNjfzEwrQBiTRvbqOFx
	miAvbmX2h5+3xvEf2p3KpH9P7DNxSVnoO0REfY1Itjbh8V4kBtj+LcGLjNz3EBy9dBoXkPGrGH5
	8PSRKAo0m5msqEXtWd4dxp8//eyMA3CE3X+oY8qDOa7zaNRVWrydu8o1yKprBnP7mvY7Z3zTlpp
	3YdZP64uyvraPoL2eXp+/qZhMmU/yO0WQUYedYZYXWXd5UtCnhbvjYOcJLzOD9kHYWntFOzCq1x
	sSOmNxD45G5oPyj4KG1LLb0rm3eLPE0pqa473JsL1/WxDR0+rxJ+RJr83oaN2vD++GqfHWUWxY8
	tHQ2kDCVdWFfGHBKPxJNio91N1aa1Avhb+t4Ppl1gJU4Wzl1Yd3oSq
X-Received: by 2002:a05:6214:5191:b0:921:37ed:5c6 with SMTP id 6a1803df08f44-9246997d1d8mr21103456d6.22.1797624733053;
        Fri, 18 Dec 2026 12:12:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-924355ce612sm1307356d6.7.2026.12.18.12.12.12
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243262d34fso20427436d6.0
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624732; x=1798229532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQ0qwBRrP4pibS3FfHLwAKLYxDrqMgBG4/T3RLRXlwY=;
        b=ffYBxqaG6w3KSW4WvtSySyNTqRkQwFwQ+/sk2sbkrktEhsbsSNp9H8dMCm1FrKix/s
         r8Rarc4eGx5oOGeyJVBIz8175ndlVhULaZ9cRBHefN8AJ9cbiahzQ47atbBwrN81uduQ
         LGM4z734iUhu7jAsWk8vYNqqMQGcRbIRT5qZs=
X-Forwarded-Encrypted: i=1; AL+hErFbDlBAh3kkh0kUANF0ax/GkbEaVkKI9vemyuy/jDkUSBiW54O6/3MTAoR8l8Np/HGaRps89itefv9OeefVag==@vger.kernel.org
X-Received: by 2002:a05:622a:551:b0:55f:6bad:5982 with SMTP id d75a77b69052e-56066934259mr20704311cf.25.1797624732079;
        Fri, 18 Dec 2026 12:12:12 -0800 (PST)
X-Received: by 2002:a05:622a:551:b0:55f:6bad:5982 with SMTP id d75a77b69052e-56066934259mr20703881cf.25.1797624731669;
        Fri, 18 Dec 2026 12:12:11 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm78077701cf.13.2026.12.18.12.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:10 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ruidong Han <rdhan@smu.edu.sg>
Cc: stable@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	SHA-cyfmac-dev-list@infineon.com,
	aspriel@gmail.com,
	franky.lin@broadcom.com,
	hante.meuleman@broadcom.com,
	duoming@zju.edu.cn,
	rob_garcia@163.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH 6.1.y] wifi: brcmfmac: shut down the coexistence timer on detach
Date: Fri, 18 Dec 2026 21:12:05 +0100
Message-ID: <20261218201205.2231986-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
References: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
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

On Sun, 06 Dec 2026 23:18:13 +0800, Ruidong Han wrote:
> Use timer_shutdown_sync() before cancel_work_sync(), matching the
> upstream teardown. The timer shutdown API has been available in 6.1.y
> since commit 59b82a2e0c168 ("timers: Provide timer_shutdown[_sync]()").

The code change is correct for 6.1.y. As Sasha noted, please drop the
`[ Upstream commit ... ]` marker when resending this as a stable-only fix.
You may carry my acknowledgement into that resend.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
