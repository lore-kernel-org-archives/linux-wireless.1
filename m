Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196279;
	b=aobHG6/ndUDvdU45R7jRG9NPlAx7WbO7S1RtEFwiAZdWhjBXMXGnrPxT7VCCrBgCxxDK
	 YcfVwBvS6TstMxtZ+z/5VKhlK5vkt0Ft1QUgfbRTQMSRLqMye5HBcXUm9khxrCoBkefq1
	 qOlY9fp0lhgAwTs+O5a1OovAtTEtIm+rghOL3jzQcVSRFjnEFv4oDBM6hN8P7G+e7h7f6
	 r1W/++wVgO0Mh4bc6mYUlnYuI0BL8L+4IycBirO53MZGTcLd+9eZODlbBFRMWEEpmxxDB
	 2SCNF94X5DZWQ2y+/f1Rmznmj/+W32j9lsLH9nWHSW+F7REiz5VKU0vGrXoa1TZmIhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eSVTQ4kgDwrvxSFSFTVL/Iw+GcxBFCjah0D7fdOci/Q=;
	b=k7odq7tJqY1+QbrdGVCDXVW2Fka2XJLAmJ8Imjfd3Dyiz7aBVE1QseO7M7AN9GK1ok71
	 JPDhHGYxQNRkdCTIuU9rd0BOVRdhHpFz492NvIQLIFrHfOJ+EZhho7eYaUb4UX3+d/ok8
	 beYZW2qUyadV+dla8HUndTU1HH9G8/Yq2I/GaQ8V1UImAz4/yZbw7+rZxrANyIZ++gLvt
	 jJb3cIgxkFESxrKtEtXfMyisZLEqyJ11uHMWXizqcRECCYq+kWMD2dE0hv4JkLYBN0wTA
	 0V8maOWnjMpnAkMf8kMBeOJ+vVe1nt5nzxvfg0raWDOiAWiFDEmmfZVTh3/n1DYF23A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=remarkable.no;
	spf=pass smtp.mailfrom=remarkable.no;
	dkim=pass header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=Jv3mFAbo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21DD606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 07:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=remarkable.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=remarkable.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=remarkable.no header.i=@remarkable.no header.a=rsa-sha256 header.s=google header.b=Jv3mFAbo
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c31369ae36so5387701e87.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 23:24:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796196277; cv=none;
        d=google.com; s=arc-20260327;
        b=Odf3YVJwp9Rg09WUUjBuHBgBQQe3oMuV3/5niYcoQe6/2cLFLO79rnBToEoAlPy9kT
         PfTcPfq5umMmJJYw5+GaJRulKzPJ9vKa5IREkxKmsqWqvItcLnqgxoga+AFMYjE8k3TZ
         q+3+YM2g4+tpx7/ad5ayUvsEm97CUNy/0/2c8b1R96s9xkVC64Ald72dWotHy+jstJo1
         0Mcsi2MVaROHEtP0UO8K778FT5+au6TMk7LrtC9cwpGwxwibSeqdVd3HKSncsZgZbUAa
         APlZ0lPwUGcoKAtak3lroAVt4+kd1QOczEZmqHdvsf1QgSO/LcGFla8jWY90J7W0SlUC
         03fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eSVTQ4kgDwrvxSFSFTVL/Iw+GcxBFCjah0D7fdOci/Q=;
        fh=uNC4WTLFt+Rr6RpNrOlqt2q11ZXgaK7uwZpUxoi0DoI=;
        b=b3Uy76E2grvfwWxmWFNXihRqUq2i+DYB4w7Z4ltpbOkdA7xgAfKF1nhZ6l6ACSbSkg
         qW3gt+DfxLdugKUeWaPRYWtvltSjB9r7iT6GHXuvqsLvgUxil47GVolO5PViLH98MsjK
         ucwVSHSby66G8R3sbTVTzX6rT5Kj52Xy0q8PlYN9Kud+BwtWfATaUCXse7OY+QOXUcpO
         av6mT18pLOyR5h7yV2kegZfiQOwdboNYiepNdOhBKMUkF02BMdczGcGo8OL01+Oic/Mn
         K7G+hu/gYqRVFQRfi90CAZDzAZz4IKno+VdljVrTGxT+kGCXpPJnp56yh/cctWI2Rx02
         jQuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=remarkable.no; s=google; t=1796196277; x=1796801077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eSVTQ4kgDwrvxSFSFTVL/Iw+GcxBFCjah0D7fdOci/Q=;
        b=Jv3mFAbo6tBUPR5UxNIPFe87Wm+nT3WBy/h3XvaDc0ntFPvLuazvgQt4PdeauNXAYi
         k+Xj99ihGy3ZG/2+1fOfbjqbN2DtD2ZaPvY5C1p4oikWaxM2J5LtvrLCvDr4cdXV//ul
         7Ve2oSELsFuVr6y4XrlSAeIzMyvPIgGvmi/BPlQDKQQN/a0EhJS4HnQIiz6veScHcQeS
         wZFHp/iIae1EO0ObDyCarWvZ2WnB47zH1BNkbXZfxrNtbiuMDWwpHwMaEADjuTud6cRg
         T3kHGRSA+q6R+Gb/CftojlrPObSGC8ejr2zohMj4fEhYi/RWSv09fLFM6jAFNgT9m/N7
         NmWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196277; x=1796801077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eSVTQ4kgDwrvxSFSFTVL/Iw+GcxBFCjah0D7fdOci/Q=;
        b=QQbowTMA+wlCiQGPs6iEWuMgGiQPwASMKFsuqn7ZHLPedqS/pXHzUr0OP3XhWEURvv
         1xyj3xG4pX/SNhHK+BmvhLNyjS4UPY7anoNoAnVDQxQpWw97ZorfIemXOa5yEt8CFfaM
         ZBgW0sTtPOM7fDwRnzUkJHxAqG9FbQY46ZSlBUz+XhZQMMM7pjCJhiyw9vvg5W9IiaC3
         LqBv9VsIW+iI0ySnccu7K+7SMavDSMuMXaXm1tH7qtIoeOtsA1ywSsD4oS69etzIZo0v
         lJxD3vcV0IOHu0+KqOmpZEc60U4RlRh/l/ksX49MrCPYa4dfWPs3TkJlZTeG8/1BPsCf
         NBhQ==
X-Forwarded-Encrypted: i=1; AL+hErGtawRDh46Mx4sPJ1hDw9ILmPBhTi5slKrviiN3KORucG4J/lDPq/+HV/kTl8CbsIAk7rwUFYeUeZPKC5fQUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8gyIF5FLJ0+k2CSjIDi5G+ds+N+Fjl/E/SpufhlWWRHzurQTaS
	4CLpbIUx+LDDJMobq+bx0hi1yEYtcWRRAJo7NKaft6QfcqotmX8Ruph/jC8zf4EQqFsp0aZQ5mZ
	NtjNF74iNZH+TCm6yRcKh1zN5PfIDyLeJywKYX7axVg==
X-Gm-Gg: AZFdTZe/hhiQMBnEHUM0outRrMiLhuObHFxZsmpXrpii3gUcNuQ2cRGHOO21a/5Jj8I
	KGa4kVeqE4IwDM8Eo4zy5ISzIVgO2Q3G9Yv9EtL5ZZjBhKEbmUu81bzDimFWmZkeWgxLkhT6IuV
	FacTHZ9pfxDHHLtg3RX2I0Lo/mn7t8xQkeyNR3QzV/iZdnW5SVw7ulpe6YmQTFes53uGVcY6EZp
	FGZR9k9UcWCyRBZWbR321b6ChDqBBk7wME8kB5dwCz35ehYGfP8Koxv+s1z8X7OkPAZXfKXRImV
	kluTTkxOTw7iu3QPyt84c8QtMAtijUbGER3o2t/veU75D6Ado63RvYzzSRJwnDohOByWsk9514Z
	VhuqsQ2QjcV6GLzABvt2nwkuCJuT3qwZw4mBR
X-Received: by 2002:ac2:4f09:0:b0:5c1:57d9:270c with SMTP id
 2adb3069b0e04-5c1bc8743dcmr11330718e87.46.1796196277159; Tue, 01 Dec 2026
 23:24:37 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130084613.30895-1-viktor.korsnes@remarkable.no> <20261202015532.3588757-1-jeff.chen_1@oss.nxp.com>
In-Reply-To: <20261202015532.3588757-1-jeff.chen_1@oss.nxp.com>
From: Viktor Korsnes <viktor.korsnes@remarkable.no>
Date: Wed, 2 Dec 2026 08:24:25 +0100
X-Gm-Features: Aa3M54ogn1nPwEZEpG_g2-HsCz-ZMCVlyQ4DyVbzsC3bY6Kmb9Ky3d6wFXiDXXc
Message-ID: <CANveJi0F1+oWWknN6x7aWPcqs4EossouLZhZJ7GNm6+ybbLpKw@mail.gmail.com>
Subject: Re: [PATCH wireless-next] wifi: nxpwifi: add manufacturing mode support
To: jeff.chen_1@oss.nxp.com
Cc: Jeff Chen <jeff.chen_1@nxp.com>, Johannes Berg <johannes@sipsolutions.net>, 
	Francesco Dolcini <francesco@dolcini.it>, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:56=E2=80=AFAM <jeff.chen_1@oss.nxp.com> wrote:
> NXP's downstream driver (mxmdriver) already supports manufacturing
> mode with labtool. Why does nxpwifi also need it?

Maintaining the out-of-tree driver is a lot of effort. Also, nxpwifi
already supports NL80211_CMD_TESTMODE, which cannot be used without
skipping normal init and loading the MFG firmware.

> Also, the patch adds a new module_param, which wifibot flags as
> deprecated_api.

I implemented it similar to mwifiex and ath11k/ath12k. It's probably
possible to solve it with a reload without using a module parameter,
but using a familiar interface seems like the best solution. Let me
know if you want me to rework that part.

Thanks,
Viktor
