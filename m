Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010328;
	b=X0MIiyimxtgbzbVSsBZfUs+IhUMs4BPUQAIR7keQJZeuLXHx7HfKQ4veT5JhNLTObgzm
	 SFkvMy1b+Pp+Q7N8AlHjxlOaU+AmDg7er/681VxAqL3ewiMAeau1AP6DNyWuPQ8NigG/a
	 GD+49B0RRASzEdg6wbmF05AiTHY485rKq9E9eiT40VfdhzjmzZMXF0syyYgvAQ/Nd0qTl
	 yE3IDNet9A1nkkJnNDPn78NEkhwHOVPHI0TF4l8VNXE/2ot3R01c93REn256Z9Iaredka
	 EcvEEw3um6xwmOkq/BoL+qBnZqQX4LzhzMcaRWTUXdO3TazJaMfhcFjHRTd2F6XnTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=od6cX8AN3vglaxd8kupKzdTFbrs2Ltcszg8mJHSqnvg=;
	b=ykwPVpl6GdEV/WpuSLIdYQDotDkOVOJ2cLQ9WelyeHEo+m5rF3PDn4JK/7QRXplsM2Dw
	 h2Iepw69/tUR6lrdlw3gW1fCIwm49ZifxPOxuAUC2By/56Kfo/NuoBFKS9jfhBRbaWM/u
	 oMGcIsUlfr9pwl0JSQ7O/pK4O8RJUrkN2XUQN+qTwiYluWq64Kkp6hImqTtiUkYapbN5y
	 T0lmkgxfRFEgF2P9fsJfGqiEJvJmt4TmGVV/2bH2GQlItwbbmuY6J3xZqqd1BpKY13ekH
	 Xe3MTMrowDfOrdjsvX7r7G/TbqrNBnQ5XC1chXsFyI0LE39vuQb6BOZFRHyrGjtSy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yG71/vBr";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662CE606A31A
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 07:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yG71/vBr
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f5a104417eso12015615ad.0
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 23:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010328; x=1798615128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=od6cX8AN3vglaxd8kupKzdTFbrs2Ltcszg8mJHSqnvg=;
        b=yG71/vBrOy5KLqWmS1dX7x/4UpGs88pb2xrzphhDagjQKb9x+w1kBMmv7OMGPGWU7X
         YLA8tYO6UJuqu+8N11XVS79XjD8LOstIK0tPAy059cY7rJRRkL3h2Dz2DJahCFkjpaop
         +gT6vmeDakhWaoIDsG2Ub5BZT5n1qlxMcAPDsoe9uRWv8y+JuXa30nbYMa6NlS7KfMAY
         JAXdzXAqePK0iraeXl7dNJrByLH9g9jJ7Gz7YPJ7KxNBgANU8UeGyUaLwnvcvE94G3eW
         VbK0o4KW6FK1hfZje+Xh4VE2P8Ti3mPh2x3/qHc/39dVL9tYfytroOFvyBuXbWrCG5qJ
         5kNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010328; x=1798615128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=od6cX8AN3vglaxd8kupKzdTFbrs2Ltcszg8mJHSqnvg=;
        b=KgiVznf92Pl+aSpsrf9rWcjtVeHzcBKWn2vIXbM01b06sysyFhOHC+VUQpFN/24Vaj
         8cfRMdaeeGNueHFxJR7hzu7R9jTISkebUBcS4EoijlUbtn6zec5L1V1S8WHpflQpFiV+
         tJDdF3DGhxi2uWOfpoRf+m4ijvEbXKyI2CxtGsKXbUnjTPtSw2B2ggG5C+jTljDQPayi
         gwdVr1gW0h2kTEQOUprnjKOJtzY2KRod/FX3xt369VaKATKQGITD2pHMw8fZtzyyQAG6
         BtbXwvBHfdjbR8bPEY+Czts2Cv0G4cHGsou8Jps0knX3OTXfiLRZi3yYwImbKPK626UL
         xEUw==
X-Gm-Message-State: AB4q+uE2Q8vmDOuQFwLqy/y7rhw0xxR0tnljr3Ec9abpNTlb41ksR3Wr
	2kZ6knkxZvwVCATLqIJtyvCPd7JQTuwOk4ng+BK19AkYLC7LShmPPeDC
X-Gm-Gg: AZFdTZcfis47gO+jaxUmDd1RKOplEcRqnam6XTrpXqfDW2rDde7jnS4289SN2pid/G2
	irKFf043qSWts8eTc3iU8p84uKRcQl+Vqgy3I+sw+AiRu5nE1LkpooYQzcZaI12s5FdKOuwYNQD
	M8X21yNutmfu/sVdd+ZsTevKchH4m2+buXzRHsLvHlc6jbmwt3R/HLj2uAORZhzJ6fkRlwPhxWT
	xdsDRd+7WwvKuYQe3Bmgcp52gYMFi9Ftbh2pC5JrFNwmpfgr0pFoAzWY2ilvQgXjYQK8NCSVjaE
	d8tinMCiUIgwNoVF6uxzHufvYWPHwmIdTMVxhJpwbnGfGTykO+XO6S0nI60PUR3kaipIkrNwglX
	DrQ+a8D5RH0+EV7CWRitnQAFRHK1HvDgEsHznYXib5vcFwgA94lZAeUjgyV4JNEn0e3JMopkKOz
	EU8dMtbpHfhoD4uHBKrxN7gZtORrZk+IbP6UU1ga+uL5C+VUJHaXyrA+yKaHi8RFEsRfgDrZqAW
	SWl7t2+UT4U9A7wxZMMlamwhBY3Z9ZhMmCC1+njGDqKJeFhPBmsQkVAavbwtVWjqUb+tQjSpjPr
	QnG5gRAMTrY/ougE683WnK2ZujgdIJo60NwZ4vyMRGk26ZSHxZvx9b3/bmdPDsb+YOE=
X-Received: by 2002:a17:902:dac1:b0:2f7:23b6:8569 with SMTP id d9443c01a7336-2f7659c4dabmr41467105ad.22.1798010327632;
        Tue, 22 Dec 2026 23:18:47 -0800 (PST)
Received: from Something-Special ([2001:4490:4931:dfba:8e57:b783:feeb:784])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm56403495ad.74.2026.12.22.23.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:18:47 -0800 (PST)
From: Hardik Chadha <naveenhardik12@gmail.com>
To: 914fabian2023914@gmail.com
Cc: linux-wireless@vger.kernel.org,
	lorenzo@kernel.org,
	nbd@nbd.name,
	ryder.lee@mediatek.com,
	sean.wang@mediatek.com,
	shayne.chen@mediatek.com
Subject: Re: [PATCH] wifi: mt76: mt7921: disable TX A-MPDU on 2.4 GHz for MT7902
Date: Wed, 23 Dec 2026 12:48:09 +0530
Message-ID: <20261223071809.3032305-1-naveenhardik12@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212174154.16163-1-914fabian2023914@gmail.com>
References: <20261212174154.16163-1-914fabian2023914@gmail.com>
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

On Sat, 12 Dec 2026 17:41:54 +0000, Fabian Alessandro Amesty Tiniacos wrote:
> On MediaTek MT7902 (14c3:7902, firmware build 20251212032046a), TX Block
> Ack on the 2.4 GHz band suffers from severe BA misses

I ran into the same problem independently on an ASUS Vivobook X1605VA
(MT7902 14c3:7902, same firmware build 20251212032046a), kernel 7.4,
against a 2.4 GHz HT40 AP:

  without the patch:  firmware "BA miss count" 6026 of 17196 A-MPDUs,
                      449 tx packets / 1121 retries / 47 failed,
                      14-24% loss on small pings to the AP
  with this patch:    0 A-MPDUs sent, 0 BA misses,
                      930 tx packets / 192 retries / 0 failed,
                      0 of 300 pings lost to the AP (56 and 1400 bytes)

I tested it applied on top of the v7.4 mt76 driver.

Tested-by: Hardik Chadha <naveenhardik12@gmail.com>
