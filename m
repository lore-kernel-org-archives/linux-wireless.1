Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289294;
	b=19ePqQoJEK19oL/cC3h0rXdbYlpAQb5N1iJ0FO66usdC+6j29357yO61sSmVEOBz4wEN
	 7QcZy3gDPSqHE0qarepqGp7QxQKeHcYNQym/qQEpv0DT5SlWkKnkLC7va+I2EmcjjEUYQ
	 VH/oAguiQRHoSTo2rxTVacTrELIQdviBlyvYWIcVS6hKI6G+92dv/s+FbbXglg6778Xgb
	 WshiA0XoS8w8NV0tgF2fHEV8fOI3OYqsAWrJUrxHxIg3F60lWz4d9NFmWQBKFavqsLmF2
	 EPYrQFVDSuGjJzPPd/jg0PFbDzcJTwmghH6yR7U/nxVs7HAWIltSlScJG1nJ4O0FZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289294;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=roxI/6Kd/AkZ5tflp8VSQmtk7w3BN1WBl21JBldIZPU=;
	b=dOc1co9Fg3+C3bCdFredd1vJf6lepZKL8g4au8EqludMj7PIPAZryssHa9LikTnpWpnD
	 p2yMZdu6cV8GGrci6WPsWk6hPphvR5pMatr5SQ+B+6HAoNXAumIKne/l/yvD4nNVZorXn
	 n+ZMSJTWEDnhXX9WW9DXwvc2dZmMFlMa4XPmp9wGrsueAwe4WieVlDpPdRR8UKLuI9v14
	 pQOhwivAooT+pL4hmySYPC2tfbFBMGGlB4epw+IzcOaj84oCz0FG/Xt9ZR6Gu6FjcezVH
	 /n1QRHf8TlRieNvIqBnFVSqXr6saSNmGZNyqcZ9/HRU2sH8OOA/3rdSJSSXFo+3g6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NkfqCkHp;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6989F606A334
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6989F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NkfqCkHp
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b439e37813so7742812a91.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:14:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289293; x=1796894093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=roxI/6Kd/AkZ5tflp8VSQmtk7w3BN1WBl21JBldIZPU=;
        b=btMCYMESSiJ8clQxwMLgcF5VeQfhVKV8txudTroh60/jIcHb7PbOhYRTZJ1fjyFCpd
         XejI6FtFEZTFfT99rV9f33dmOouUjRAVstGSGrcjTJT8Uj3mpLc9e//y6bwSN0OrDX3a
         iTBhydCmC+k7kIT+18NKgQbdXGBQRLU3WjrNWslo9Rx8fh+Y3/ouf1ULF3bxuU5FbXu5
         8fwde6SBdfz/vdiN819tcsOeyo/RGeaD5zqiGbWu/tCQxhYfuMrPdR9SnnjUF87yfQBg
         C/zmmnMkJj51SKYhRBxU2vc2amEPrUPtpPpUytkexDFaz79fxiElIbVjV2AHdHYQpjU4
         2+Yw==
X-Gm-Message-State: APuU4Z+WK8uJBYcFzcjAbV4pc87e7qOeJ1B2+DIohazN6KcLd27+/RGf
	qEtMPFal7OD9eoqkzkEceXggTfPKQRn5EgRTP4E36vmdBAvkT73QVE/c1YsIFVn0n9z7Z0oiLOJ
	CD2DmUyL2387kDR6sZy4rYBn8OS1ISNr+RXU6ixQ0PplA3HPUfea51fIe6ZRBWjqyfLSGfyIxyI
	8U5oi4rDzdcDbDtTNKzevPrhih31jLa0Yx6gc/m1xmrPV1ceAsysjjzmss4h/ro1fCHjvHduR6e
	sQY06emv1VssBY4NmqLOUrWUBFh
X-Gm-Gg: AZFdTZcigHb/8UUAPr0YZY5J4G8O443zbYK39Az9RBHtLrKXxZ4ohz1JLFDw+zOek/q
	4pRjPV2Nv2OSGMSk3c+BVGUYqEXJDHqxSjRr6vCRhRc7KYG6i9uKJ9n/MbMrJoLzw8R2S4RCxDr
	rJgGGIhHexv4EF8fc7KHalSktmSKgetnX2poPj063UjqJMyPvnmrV/jHhRu1USH6XZVqVLCFGRS
	aNOUT7FDLVYG9NM6qk9wTDiYikLkTejORTQJZHnaFWgYiFFfwTU65INixWudtBazBbWsAcJK4LX
	iCOs3KhXl2XLD51JT1QlgronPPfJEIptmt602M31/YULTXMkzjtsSo+mmoQqMSn2wwjlcNj+Zo3
	D8h5yXKWZt5k5wGHMqZxBnlz00Ssepfh3VmUqp8SPnz2gZpF66/5iOwzXZUnIjF60OH3jbpkL8K
	qErVrNR1fAvMrNrjk9RmbZZJzWho36mE3d7nwzGmE=
X-Received: by 2002:a17:90b:57c4:b0:3b0:9cc6:62ba with SMTP id 98e67ed59e1d1-3b41caead33mr44331893a91.38.1796289293383;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c783dee9sm1456079a91.6.2026.12.03.01.14.51
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso196463491cf.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289291; x=1796894091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roxI/6Kd/AkZ5tflp8VSQmtk7w3BN1WBl21JBldIZPU=;
        b=NkfqCkHpNzL0grvQc6OFcPphEW/b+tS5AeALwyvENHhHkN78LdAg89YgwOrimDrGYO
         1faW+yuLY6aCr39ao+i+c4TWplvvASkpJmPXFO3Y+LjFSBi20Oy1rHqP9ACqW18LzhUF
         dpdpHQeGmmQlQe++DBgRoEn7QS3/VP9ogbg5Y=
X-Received: by 2002:a05:622b:1c7:10b0:55d:80af:ecbc with SMTP id d75a77b69052e-55d80aff067mr593444931cf.49.1796289290987;
        Thu, 03 Dec 2026 01:14:50 -0800 (PST)
X-Received: by 2002:a05:622b:1c7:10b0:55d:80af:ecbc with SMTP id d75a77b69052e-55d80aff067mr593444701cf.49.1796289290532;
        Thu, 03 Dec 2026 01:14:50 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: Re: [PATCH wireless-next v2 00/11] wifi: prepare shared code for brcmbmac
Date: Thu,  3 Dec 2026 10:14:35 +0100
Message-ID: <20261203091446.3360602-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-1-ragulbaby@gmail.com>
References: <20261127061147.506129-1-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:30 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> These patches move brcmsmac's d11 core definitions, its rate, PLCP,
> frame timing and RTS rate helpers, and its channel and rate tables to
> the shared brcm80211 directories, so that the brcmbmac driver for the
> BCM4323x USB adapters, sent separately, can share them instead of
> copying them:
>
> The last patch moves brcmfmac's USB bootloader definitions to a shared
> header.
>
> Apart from patch 5, these patches change no behaviour.
> Compile-tested only for brcmsmac and brcmfmac.

Thanks for combining the brcmsmac and brcmfmac preparation into one
series. That addresses my request on the original USB header patch.

There are still two functional changes in the series (as stated above
this involved patch 5, but also patch 10) that should be addressed.
Probably better to submit them separately as these are not related to
the other refactoring patches.

In the earlier discussion you and Ho Jie Feng confirmed that this work
was co-developed. As you submitted this series your SoB should be last
showing the chronological order, ie:

Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

should be:

Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>

Regards,
Arend
