Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415958;
	b=5FocQ90AHXGPq9AMiQK57u2kr0lKVekQVAYOtjnYG8x8Id+BaCOaHD3jY2FDV3VgOx3O
	 OuT1A7930rZM4uwcRNCRgM/DXCO3qFqizRstpVAzz1IotWf03nfAUJ+jvYB1eLrKyzAvW
	 eAGV9X9KXkB0YGXYsbJdnzMQK59alqaQPeuOMEHL/95XpybYK6iNgaUp0RBX6M+Iojgxu
	 H9aGka87l6EQ0fWD/z56xbotvi8Lz7oKmVYW5ELoYeKGsDMxrX7X4RG4QZ9nmz0ulwdRB
	 kcKtbyrrOM21SZMeNo3OhDXotWk+cS3qlVDsXEOj7MI49WUWbeGrr8K7MHPT0wCjyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415958;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
	b=HgQRVg71owy3rZLLwSSkQLEJojPWmvcPE7ds0fuYdIab/s4UI4sB1+iNDzwIxLy047D6
	 ML1VTNLpVAfCUbvDjaeJEcOUH5WbAmID0datFFAwJMTpF+DHo43NAGWpCA7CFXI/o2TXQ
	 si0SZMwnTiF0mq5TcsjkaqSyjlkJ/nVgsJrxPXZhrkcNbCuELpfVk8JVWTJYgmozmxx9U
	 NM7x5dkBa64UZKgwfHidNvkyWIJblGn+OtRaoMDoMrXxoR2RKG8HfhUO/j4NR0doQN5Ql
	 2aMxYqy8bH1U3nPbhO9ImZPvgieIFmsNhq9wMhlzerYdXRwxeqP11OW2+zhDK4eWxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P8+Obbzt;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC534606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC534606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P8+Obbzt
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so1005987b3a.3
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415957; x=1798020757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
        b=OZQgs5PxTR4bJoO+UbZg4gcEdjkfsZacexJH5ELq41D+1vCOYdlvlm0j5ylsVCzXgV
         AM+0fT//MuuNmqMGzSt/AR5euKJL1ERnph73507cFyt+w5Qp3/ebUoClICHlqxkNiAiH
         GRCGJzd97s8aICj4MUY9xoZBJ3XtNMyw6RvCOGfDQYEj0t7is0Dm5/2czM1lMrZ08cbS
         rDisZycPq/xJ3i8cWsrZnMqFGx+nLktjKSRzu7nVVpltZ0FfuMBvIvDtXDS9uyclC1hm
         U51yons5L5g/bgfj/o+uhaiheQtnQNP5AlfWgIBMrXFNq7sAcGjYc/BX/qbPLAqpHBTT
         rxyQ==
X-Gm-Message-State: AB4q+uGFjHyaEfLCYZZtwBgNlhGgTUf3D/TieLQFxfCXvMFmwh4mvKhh
	CRNwL/9QaT8GroFkkw7wXQ/BSu0FJh0dYtDTXk205ZIyEyqAWazHfiNWg4LhpNcs1+Bjr5iR8/S
	mdrNBp4SC4Om7d+GesK13wFF7X0tFtuX9MZIT5juZvRjo+oyojzzA6ELsKbG0od1crRfi+EYOil
	PLRW7Ocq50sMaggrwvbqUdxqFS2vBUBDKeTzoP6o06V7HCY2R9lsFjQYanYJGYZwMZnvl2IwjPL
	gnqqkQ1roph6RDdn6yRf0rGd96n
X-Gm-Gg: AZFdTZcsaBHV6M/EHKJraV9S0vI1jKyybdYk3Vyz1ZTAtayMUZ0uAM+qhsyRx6DoV8i
	qu1c8vTxfwfuXyU3+kApBJdN4meXQy4vs47A8FZCze98WglAhFOVFL0fohmWSjhucc6PH7R6m66
	+iZ3irUv1+Zy/xG6sLlHfjFdcSr9O/25posO6HZN5aBbzlpceBKWdcjPCSnxLl9sBQ5pQBMI1uM
	SFC8PeuKHfDuqu0Cgm8s88LonS69P5WxEPONNNOmOOppzxzDh3Sg9eRcaOeQwhPYN/DtF9MLT5C
	KUolsTvqnkpQTFbEjrD7bRYbP3iksrULoFsW9qXfOeW6ZeRahtBuP3y3Cr0mpSZC2z/U3wRzUgZ
	RAp9AQTEwuRi9Bdi6B0SxXwZ36yQ/hQc0jzJgsRUJuCLm9XfEvQuHT0Ee0A8zqZfcrmFfLGxisR
	Hm+Y97QGG1zATzbLNB4toX44MrSpr9cn8xckTPlUtjpoHSQ+3FvQ==
X-Received: by 2002:a17:90b:1a8c:b0:3b5:c654:bd84 with SMTP id 98e67ed59e1d1-3b94c9eae1dmr1349643a91.60.1797415957024;
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9350da9b8sm2034493a91.7.2026.12.16.02.12.36
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2172121eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797415955; x=1798020755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LosnQ7W9ty2uOWNcPfAmKIy/JIVn0zz52/Yh5OXqng=;
        b=P8+ObbztNESHoc5CcdIdQdk1kbl+L2qUVkE2W5m+jMHLgQjRxJ/zyAaTiVBApqgXUH
         NpwA5swU1lH93AyjRbjyGPFWnS2OtsTM3IrheefuC+fUv74XKGd5EpWvtweo/sAw9JeI
         +h0TgEB0PHybp/s4cVeVQU8VyUegtF9o99zTA=
X-Received: by 2002:a05:7300:7256:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a577bc782mr2191858eec.22.1797415954960;
        Wed, 16 Dec 2026 02:12:34 -0800 (PST)
X-Received: by 2002:a05:7300:7256:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a577bc782mr2191815eec.22.1797415954256;
        Wed, 16 Dec 2026 02:12:34 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10758931eec.28.2026.12.16.02.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:12:33 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 1/2] wifi: brcmfmac: let only one caller delete a flowring
Date: Wed, 16 Dec 2026 11:12:27 +0100
Message-ID: <20261216101228.1677134-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-2-kudzo51@gmail.com>
References: <20261215144412.31778-2-kudzo51@gmail.com>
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

On Tue, 15 Dec 2026 15:44:11 +0100, Kordian Chmielewski wrote:
> Add a lock for hash[] and rings[]. A ring is added and taken away under
> it, and the callers that delete rings find an open ring and claim it
> under it in one step, with a new flag.

[...]

> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/flowring.c    | 75 +++++++++++++++----
>  .../broadcom/brcm80211/brcmfmac/flowring.h    |  5 ++
>  2 files changed, 64 insertions(+), 16 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
