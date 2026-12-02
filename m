Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198345;
	b=DA2lJ9d+hsqbA3tCCY9suC6mwD7aSkI48EGRCdxYoH8reMfUs4lTZku+yVR0hye95yIJ
	 cuy385dBjAoWr9JYWLb45aKpUJcfi99j2kAoyD87gAeniuQYGs2fb/Av9Eq7gEQf7pshc
	 W/W+B5Fn0lBuFHj1SlaOnNIPOoX7+xxf5YhgaqX0s3Dru3qDBaBS4Lg63rGQRkjKD5Hvs
	 GfSe+5JlLFS6B4M/SN0MFONDMJVtSGkmvIf4BUte2nR/kSY8mgBJnVLcKqS91Mc6RcHIX
	 1jErl9sfUbTUkcZhkFOvkzDat40BjfQe0eSXwzE60SFguHa938M0vYvTBavX3GYp+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Message-ID:Date:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C9Wxrp4HCFTK6Yvw843J9gWxTMDhoN8/VfHSd0FKLa4=;
	b=ixcXTSE8PA5t6IR8S+nR1BHPLj09D2BpKAlkCEEtM8iRj03I6g3x7gEXdckaMWN6TBJW
	 SfEoxCUgl3mgJZHYlpy+Wb8ofVRCKuJQC8PC4JrxQIL978Av4t1Y+YOoPPEbcW6MgfYJo
	 ePBqFbl6z4XG8LI5OFjgamla4FoEz8E/Hv7OSb3aVfQGxj9lMt6RsX7IDHmTlJIR09g0g
	 m5gb9i+/9PSaj/s4MiahTLLSUFoLj2l0K97atbp6kefv1i1HT5F0CbEkJAscCePMxILBl
	 ruEY/8u1o62Za8MtRCTNyV/E7Ybs1LKnZE9iIfMFsDgvsnG2Ftb0GXwvqnPslBh5i0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akUYMuSs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EDC606A330
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EDC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akUYMuSs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so23744578eec.1
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796198344; x=1796803144; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9Wxrp4HCFTK6Yvw843J9gWxTMDhoN8/VfHSd0FKLa4=;
        b=akUYMuSsBxF2EGZNfP7JjxjrBZ1U8HhUbYMbLreacUTggn1/qfYU4dBnIIQJUXOEy+
         JuxQTmftjqnAbStnQcDzKpbY40Vxpe8EimpF6X1Vu8zxYl1njaPVih5PnGdo0GcIMMl/
         Jxs0DM+XHQkvvREWb81w5aHA8EDobRAKaAwyJFnGXqxFQsWVaodaZfMgGJ3jShAYb8FP
         Hd+7rarlPfOM0hKG1a24Fz4nNV2c/PmTT7AdIJNTFRntZQmhf8SixG3HqrdyVa6ABuWy
         POPjafIQsMD9g/eFKBY7t8f8XwZqppV32gkDTZnt4dIMHS+RewygfjelUKFzsadcgqb8
         vYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198344; x=1796803144;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9Wxrp4HCFTK6Yvw843J9gWxTMDhoN8/VfHSd0FKLa4=;
        b=1FcvRJtMBND1uWc3CWsmjWe2IixtxcJBjJt8Ond68jznLOBva/S9CPQACrO0f7JT8E
         zMuNiJzigEwX8EtHUKVaqH4uMGVxjNxyo9BkEuMyuGDArdbURt6mNHDJZELypa+iS5j6
         kzKRFIAQC2trWWoyDukVPh6lhnHaFb/2lVqUnTEseiwULcAKC2cxYzXHmmjN4sb17T4d
         vORfonWnG0MfwTsJ8AATGXKVUST806PuJwEV3XYMFWKYQ2nvP1t2+t3syCEgAtKi1tbQ
         1ougZRKqQiEH0RQEYYdE6jUvBl/pYTX8Zz/hJTYXV+0LkfzWMPbYdoX6s3LhBdx3KuCl
         OLbA==
X-Gm-Message-State: APuU4Z+CHlx3T8cKiPwPvNrxXtpKrq3HotK0AlEKpsYo+c46N1W+/PeA
	dgCBZ72m2GcHSNAp2N3CdTRmKsx9ugXje8n9y/omrAp05J/BF5Jt/YHwuGMibxgtsn2QcAVv
X-Gm-Gg: AZFdTZdMijSzWYEEFRAWZrUMABUXOf8DK34OTT06nPKfT5kblOv0juvzi3vbfPPa83F
	QDOykaGOB/llSetBW0et38xAtxuQ9svTcN+dRO1DMFeBjmcxgwxik5hajE7bE8LH+Jil26cYyLT
	fiBocDpT4rFl0SiKcKvLsf9YU67B2jOTA6UZdPd6d8VDZ7npwA98x7WwpUGxLUvnFi5GYrZHHae
	F5gg3PIYFTlvT2ukvWm8gFXLOD9121b8XMEGP8/OA+QpgJh88g6+shZAEFEscR2G8h3H4fexWs7
	C5Obcgb1ag/TYdr/qxypcnWEFvHc+CFwKOSNZlnZkEOyRvrjx2taC1R58xoDBiGi2RvKYXh4C69
	nmGGPp0mE1URG/cd6BPnTRjOrZfcXWfiB+/fAThYPMSA68i9O7EPN/TlTW4ppQ7Lg6lDuvvo5Oq
	o/si5+cmX2uRorydlKQLhHRXopfhWubgdfyouYqGQ78iOxv5Ed18sxehAzmn/hkzEoUcOoWk8L8
	df6Rgh9euyPlVQw5CzJKXnf+/rAQ90F7XesEWt1eQGImYOXvoo4hKtYLe0SlrL5/qXv/kyO3r9w
	r3JKGH+OcJKBp5PrWck2UAZWY4KkO9CbWJjEkjEI0t9g4IQZNbo3/x7iHU0dXvstNDjdFM/M2/u
	GlGRGDKSl/uTRSzJWzUKY++sAa32qzHSYnRS0oA==
X-Received: by 2002:a05:693c:42da:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38695e790e1mr34164202eec.28.1796198344344;
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([78.111.104.140])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm128356184eec.26.2026.12.01.23.59.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:03 -0800 (PST)
From: Zichao-xu <xvzichao2333@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org, StanleyYP Wang <StanleyYP.Wang@mediatek.com>, Peter Chiu <chui-hao.chiu@mediatek.com>
Subject: Re: [PATCH RFC 0/3] wifi: mt76: mt7996: fix TX stalls of MLO clients that switch links
In-Reply-To: <20261202-rfc-v1-0-eff86f0bf9e6@gmail.com>
References: <20261202-rfc-v1-0-eff86f0bf9e6@gmail.com>
Message-ID: <179619833772.4253.1471550490166603279@gmail.com>
Date: Wed, 02 Dec 2026 16:58:57 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026, Zichao-xu wrote:
> On a Banana Pi BPI-R4 with the tri-band MT7996 NIC, running a single AP MLD
> (2.4 + 5 + 6 GHz links), MLO clients regularly stop receiving anything while
> they keep sending: [...]

Adding Stanley and Peter, who have been working on MLO and PS handling
in mt7996.

Peter, patch 3 reuses mt7996_mcu_ps_leave() from your 4-address fix
("wifi: mt76: mt7996: leave PS when a 4-address connection is
established"). I would appreciate your view on whether STA_REC_PS_LEAVE
is the right way to release frames that the firmware holds on a link an
MLO peer has left, or whether the firmware offers a better mechanism.
