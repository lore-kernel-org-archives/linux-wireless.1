Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798393223;
	b=L1w/vIB+u03/P1VKikydjTdcxAHzwYT3jP7R8RaW4QLvFxm5HIj4DgTQp/AIP4Y4QloD
	 0ASXPwTkyK3sOS/xFUGVg1+mAsGiPzWnt6Ifks82yDCPeqYZ+xNTW4Ip6ypW1/IfTEBLD
	 GMVsPTIhB28yw9NUSmTGPP0Qo8BSCrMu+BWMuBkZnTYEioz9s5iigZmWTPwy1U+pu3Ms4
	 DDZoFEJrzfSVAkycsEGsLXXTSDeBBnTs/gelnT+/3PzMApHFrOk0Cfi1Z4NHAZjP9/orp
	 kTkzEwxy96qJ00g80f2BGWG7+DRE0PJkILR/7xFClGkxv5pdDz9NGMuGFP/DLBOnxmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=;
	b=nWcj6UqtDc1D8T+d0eSvMKTwJhLi4SL77LzP2tjohzbczJSlvexzNjoDeLocqupZl7Wm
	 BfWOE6a9NNQ7TypNKr73EEsvRq9z8hyn7lTEiPgOiybvrRgzTysJ60B+9mZoG1s4+8lXW
	 ysiNwEEsHlEDY7WVx/xvnYEIHGRMtUbSVkJldlSKE+rjb716L8TG2cKDBwQ4y7uNoUJBt
	 ziWr3/1O90RT8v+1B38plmeK9B6rdZ1HrVJb/NFHMyrd15zOnRT1p+VU6SP5CBdfsQiKp
	 cuiW1Q3cGgAW9Cdh7KkjJX76PDumf2XcG6IU3cTlOFSNy6JOo46J19yEXVFqjLOY+Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQx5MxnT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A68606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 17:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQx5MxnT
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-5876ee16bb9so2481141b6e.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 09:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798393222; cv=none;
        d=google.com; s=arc-20260327;
        b=mOVApTo/nxDtUFC7sjimDzYN5mlxHS5kWXH9HIQfQD/Y/0BRugxD2XknfPba/g5omD
         cdWVcfUkwceSm3dVrFfmagke3VxkR7Q+/6Mm99D+bakL3X+SbuK1VY9Ti5x2t401bp0U
         x/DaK33eKspaGXT4c8sMC+96xMwCmCKVvOESeeL1hSFDT4nu4s0xMCSnzkyY0z11wlVJ
         ChFOPnPINiL/j86Ua9+WVjdLKSqMgzl26MIjOBDlNdd9aB9295ezBkvvzEA+eMJzcAwn
         88bghL0H7L5gliVbxvLp+KfYzI5EOMGlIY6NT5JxsLIM2nUjKTOoNfxuPii5nD489Q+2
         fY5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=;
        fh=4p7mEyxdwHaF5SMr2Ez7jiVp9DHN60LzYqyKxiz3LN0=;
        b=hmMknb/KN9mtuHh5ByBUMuQ6sC6huDL2+Z/iBbIfnkkIdzB8Hx87FB85cKu8qU2v0Y
         Uav2O6eDcG7PDhDsRLDbH/XyYybAO8kXlMwkmCfMUuL6RV5UpMQwGBYxqUyuV8FN2Dlt
         i2UHQ0BBtK8xnLbaPGbn8YIFQ/EjJumOTbZZ2TxrQTHxsRNdL6JwgWQwQ98Rf1BPnDSH
         LRpzfdOt7ceY9w4l3be152Du4glGaKg4jNKlxtzDUQAkfHoCMB9D5rICjNXPY9SopGzh
         9h6TiO2hczDQ7Xte5s3d8f8JlJRJUTu/I53Eya4x7GcNQOvvFJuA031+vbgckqa88qgy
         aS1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798393222; x=1798998022; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=;
        b=hQx5MxnTi+UsG58IM8JdDrttuwsf5mQ/yyoE8LnAiUJGnFGrwZOQ+loTsVtuKzGPWL
         +WzuOQi14t8du4kLJiV+Leisp8sZ5KIqLnpMMa01ii4VirbZjfuLGmo2C3dhRL8xEUfh
         g2pspOIDS6WN37hpXPmo+POGthMJpFArqhqavQNjygc41yAsdR8MpfWyWdthxsQ/LqNZ
         Pa0aHgf9LaQCqA31B0SgQM8E9ZcXgmTHe5pPjFV/2IvGiSR67e0Eex5De5GsdiKFDn6i
         fi9NIY3AfOUA/be9cfXYS4i5eMjshNgkib/NoCE6pzMSldaShfdKKE7+oymEgqdD4tJc
         mJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393222; x=1798998022;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=;
        b=JuaBoJ2/ifMR1TDslupxF0YAY7DbGV6iqBZrYEciknxUHgfCgsyuIgRDaas3oKMl5G
         0c1qk77uHfImJCPIj60wsJCoqmzYcetPj6QZaKwyV35L7Mrwf0cxUytiPhZKWSDW1wbw
         ySi69JnyqARe4ZRLzX9kxxIRrbhpZ++4VhJmTOChUopzHUdfOmZhMo9wSYHMP4l6Jzy+
         Fo+WUwfePACFoXe3CS8zWxmve/jv96zfzefepyUGy/kRYPfLcjYZkiNovRCl2bXMRrxs
         Egh5VYu6Wbx/BUKNEgBjGAGy50UkX4cwHCSY+3+qlPnbaDXXiVg5FB/3l0kMyMcZadUR
         FqYg==
X-Gm-Message-State: AB4q+uEX4o3RtWvynvxXS5//eYaRQkKdTcZK0LwjpFsgDvXhKE/Q9qs/
	O99JVEV4qdS1sQ1vwgRO8W8zws3JWV/LSsUasUsNZsh5OaV2JZqEAYKq3AzUWE0B/WgP4MPtT06
	vlh/B35rwIY2l9bjLm5f7D47to7srTAo=
X-Gm-Gg: AZFdTZdLy+iSo6EkIav/7L/Esy9sRmJE6gwwe5MFi37kNLfDFdaEc14I1GqQo5qKJl0
	t2nGb5ZMYFk1/bB6pEockV/larKajGy/CnYORLVnGALVd7fvyQqFc1XUEQfDgI+ekgmsy2s0Gw5
	5BcqCZgrCKTeJ9TvBfaYXUrjYtrw5+acZ4kyFZYmqV135JcnjfpZvPO6dnjemeH6lF3Bm9HkFA3
	vp6rxQ6qXNzvy/lk9pNlERDTICmB3eC8Nd3WkA1++voJ7iJYz3NHstegAmJPfaw7PD1uFKS9uMG
	76hZXE5p9qkjT8RqoHmllQLOW3mPt+/G4TysVXu0kVYLFInFTq3JKnQj9wKBYJYzM/efOX8CisB
	lMk9acalKWIU1JjCOxHbtkURDf4d/BLnjakEs0JcqyZ1GO0bHpwRzOg37yIyM8G+LC55cY+EFEK
	57xsGI2RK1uMIKIS3u
X-Received: by 2002:a05:6808:1388:b0:586:9fd8:da63 with SMTP id
 5614622812f47-589a4e832eamr13959435b6e.50.1798393221847; Sun, 27 Dec 2026
 09:40:21 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mohammad Alhomoud <moalhomo@gmail.com>
Date: Sun, 27 Dec 2026 20:40:10 +0300
X-Gm-Features: Aa3M54qQ9a0H3JD4-Q22YXPV13rPsP7kC_D_nmroxidmKqX2BcnWbmgWXKE7Cy4
Message-ID: <CAEAEWWvOXxk=Bu0=F233pDiOQh-Yg7upu4d8NrcfyY2DWPKf=g@mail.gmail.com>
Subject: wireless-regdb: SA is missing 5725-5875 MHz
To: wireless-regdb@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

The country SA entry in wireless-regdb has no rule for
5725-5875 MHz, so channel 149 (5745 MHz) is disabled on my
system. My router's 5 GHz network uses this channel, so I
cannot connect to it from Linux.

Adapter: Realtek RTL8852CE (10ec:c852), driver rtw89_8852ce
System:  CachyOS, kernel 7.4.0-6-cachyos

Output of: iw phy | grep -E "MHz \[149\]"
  * 5745.0 MHz [149] (disabled)

The CST WLAN Regulations (decision 474/1443), Table 1, allow
5725-5875 MHz, indoor and outdoor, at up to 25 mW EIRP:
https://qanoniah.com/en/File/jw5DbJMQVKLza8bovdkYq14Wy-WLAN+regulations+

(This is a copy on a Saudi legal database, not CST's own site.)

Suggested addition to country SA:
  (5725 - 5875 @ 80), (25 mW)

Could you please update the entry?

Sincerely,
Luchnik
