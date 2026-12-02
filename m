Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249447;
	b=YpCDuSTdRV1I5Rm8dVCnheJWVFkH2dF45a0EnywY128fTVb2kaj3T3YEU9PAo7pkFG3J
	 uv+oPcFKV9TqQucySXhbf2trl/v/3JjVvoVd5CYxNNVc8gbgJIxPnwTFAsZLDIqL2RE9Z
	 eTRCDvPet3KlHamAvCsfepP7U+s97i6NyxomWxrrl5+IMD5MPJsdoMHig/NWskglaxGpz
	 IP2S0UgHhchxS2y+gdk2WnkbF0XiRWhMIAyg/+kDP3slCHjtrZ/eb7JBacb2wkESAE1W6
	 7BlQSirShGVB5+VUByHOvizGQjsm7vk0lX++bQQ04svoS6vkSHVUnnyg9wWQyALVHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=HDqg50TLy0oMxJIM94O4WjsS9zJ4pYdBMg6U/C47OSs=;
	b=zoCBMoPC2dpd6/FrvTlIYQiquFdAXUIYO+LdIrXkcPEby7S/kXrTcL8/6/qZgnJk6E/T
	 gq9tt8XDI9yCF6dMYjzNa89U9YJ5ho4kLzaWM1NP9Q8UIlRwU3cf+iyM7w21Du8juoq8y
	 qP5JwW7GjFPkTrBVu/P7JWdqb84zEON2te4IuOTYPmiC1mmYdHduBJJ3eMx2giZrwfMqU
	 alKuSSbFH+AgXgGd6NS513TjrsXGkqpyuggSi71ictozcsotLp33JRqpmK9nnl7H58uXM
	 qHtx+jm2gM2XQWCwukN9t4pDlj8cn9QeFpdM8AsBO7rQfEHymMc5Jaba6umyIN4JFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqojb1gc;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE27606A32C
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 22:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE27606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqojb1gc
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so140352255e9.3
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 14:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796249445; x=1796854245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HDqg50TLy0oMxJIM94O4WjsS9zJ4pYdBMg6U/C47OSs=;
        b=Aqojb1gch/KLftvhdaTVCtHK8chVKuZzfBI+x6vgVDZSk1aRtXP/QHWfXJkB2CUBTv
         +wLNo3zN+cjMHxFCnCvIk6MUNyJGzhAeaXg8WTsOp3Z0hgz2wBgoY7dkfX3+JQG7T9Va
         FORt6fCElFn5bXmmLL/M/Xmzo3fhGOkv2dwX/L/lv14Kfy2H7YZ7P2ON0ajSPJBwZe4o
         gR8AI1BCeQFUIz9j2//QTd3Y3+op2IA5pLujhaDUBehVRG75neJwvhFe9a64JozQaIag
         SumC/dW7quA4cFN5le6dtwzNDaGWM6lzX4htYH+4igjKYueUbjEfMUEjltPwirvxjoes
         ByCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249445; x=1796854245;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDqg50TLy0oMxJIM94O4WjsS9zJ4pYdBMg6U/C47OSs=;
        b=J4DwWjeDR85oWe2xzGiA3/lZQVRmFQDoQJwl9RvP5lMdeXoCjhTCYlIQ4M5hlpylgF
         Cu5CMNVHUEHnD2v3oPkc3vG+9/Cu2XaoMOj+qUfIms6Q1YbUYRRTJ1TCpfnDf/g+ddbH
         H7zaU+F8dyThkWGSNvaAkUuDohnick6PJ+dLV62wOj2sOrGc1aBVmvNheo6TzLsgc3dM
         2tTL7vuNgmPigkL55NMzSRx7QPQXOjpRY/5+SZB1ZaKvmEtwqCrIY2qxUKp7MDUkOpdQ
         B+q3WicqRE8BeOfEBHOKU3CM0ADjToXoD34d3H2yFsvezcp3X7snEVM+1aO1VJ9HeRTr
         P0mA==
X-Forwarded-Encrypted: i=1; AL+hErGcOxUpfcKG2o7lRJ0/3vHU14nOcbVH3+tl+LNMViZ20uTFgzewjDHqFZWydCsppNSbngbA4EFIzEPYzaPwcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4sf4rfe7EBqTS5cWyv+xjDY6DtEwuni0XqL3H//ky4/resiOh
	MSoJCeHLrBUtvCaoE95ACPTgYP+lQ5A7XkYB3Cw4IVDKQmxFvyx5j7HTAu0FXQ==
X-Gm-Gg: AZFdTZfwDdLGtkfgLSJDIajngmb1jPDqCpswQcTwXibs4Eo2JykXUQJhR+/9i35gk8K
	iS0peSA13VXJGS8N6qbxJNyebj7qUo6o5nRUpPXSUAZSwDxxYj1TLk2bro/yDcNEqXPYi3Tp1er
	JgDKOIT3vOP6YhInf9WnEC6kpDMjCr41UimsAaRNmehPjka4Hqng0sQ3xysxRDD8j7OPZpBiltX
	11yqpU3EqA4jViheZSK+1pbbURDvLj8ii3htfVspCILmWm9O9pZZtUt4JJBeoQ29OLlCrgJwHF5
	MNAP5e54jKla6I4NfBltEkURh3jQSmHa5lAE4hMYJ8DcvixJ48I7E/xK2M7L/xmLIQ8XHV9l6fE
	XwInqSiEK0ulPsVuZrteM+NJd2d08qwTV6C5ACd+bOvM6MUWvaW4hrK1XzEN0yT9AEfYq1t0eSH
	X29XIC/mpUJq6NCmELf5copBf/oaPVxX9Npe23n2CyFpXZpUGhhUY1yfa1Zjyw3UaRjz4ruDUaB
	voOiz36SeihDuCQCyW9gn2vOFf6zKnqQ33RCMiEYzjTJHLVwBdo3NzE2Sk34RCFjMGXBa0OO4hw
	0T/2j6b2vj+gUll7ELfS65yhHsZxO+fIeLZbFnorKrJIm3CXq86+QKp2/FR6lr5BuGKyMgimm8e
	sWerNbm410PuJugoGlWb4VtcbOEsqDOoNzzXNWoHGLFEyy7Yyqpjoe0+P4xZ1VXDKLszRFvq7RZ
	mnA76YUnQqtog06+oOi6jJU/derKoi5lH0vxduDigG38HvwI6CF+hmPw==
X-Received: by 2002:a05:600c:c09b:b0:4bb:665f:7e52 with SMTP id 5b1f17b1804b1-4bb8880995dmr626426935e9.10.1796249445385;
        Wed, 02 Dec 2026 14:10:45 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-44ee-992b-710c-ec8e.ipv6.o2.cz. [2a00:1028:8388:a84e:44ee:992b:710c:ec8e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm20139785e9.9.2026.12.02.14.10.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 14:10:43 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Zong-Zhe Yang <kevin_yang@realtek.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next 2/2] wifi: rtw89: allow AP mode on 6 GHz
Date: Wed,  2 Dec 2026 23:10:41 +0100
Message-ID: <20261202221041.40494-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ff6c7422b44d4b2eaab4b558c00d5b61@realtek.com>
References: <20261129120744.88178-1-pepe.schlehofer@gmail.com> <20261129120744.88178-3-pepe.schlehofer@gmail.com> <ff6c7422b44d4b2eaab4b558c00d5b61@realtek.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Zong-Zhe,

> Could you reuse reg_6ghz_power for AP mode ?

Yes, v2 drops ap_reg_power.

> Given that our p2p has no he cap, would this case really happen ?

Yes. Without the check, wpa_supplicant starts a P2P group on 6 GHz
(p2p_group_add freq=5975 he allow_6ghz) and the GO beacons. A phone
that joins it gets no HE, the GO sends to it at 54 Mbit/s. With the
check START_AP fails with -EOPNOTSUPP, as before this patch. I would
keep it, but I can drop it if you prefer.

> For AP mode, get power_type from rtw89_ap_6ghz_power_type() here.
> And deal with another sub-function in rtw89_reg_6ghz_recalc() for AP mode.
> Then, replace rtw89_ap_6ghz_power_update with rtw89_reg_6ghz_recalc().

OK, v2 does that. I will send it once the P2P check is settled.

Josef
