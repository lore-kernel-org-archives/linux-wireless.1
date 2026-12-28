Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798446646;
	b=pstZyX2J8syZlcOWCiS/uljvYyshe82DMRIWsYQVWiydpk9Ef6+RZIi1MFualK8WJMBy
	 lzOj/1HKwuL3Fa/IyzR5W1USFs8U1Bo38Y3uVZkEWv3soVsb15I+lFUtJlhPxz0iED7m2
	 suOlkeyV0hYzy+SBgURCSIOijecYZU147zGF0qE2ET4W0RnjrFUf/4yxbUEDHTYvx589m
	 SpeBkOaPvylHRpJEIcOIY9H8zEY0H0xA1oIS+mVIHhxfgP/ZpddBFPwpayYnC62yo3Xmu
	 xFGRiyJCVsdQbQgQ+hdHlc8QyZqwFP80SrKmziARej8xhKPQhwNPtp4A6vTGMyMoRCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
	b=x0hGsGamQ+5acBfyc1Uok48FgRh67ttkGeSo0rJk4F63fQlDoga4mN8YJkq0wVnHH7SR
	 b6+3rZ+f5t+w+Vzydkd5ePQt5GIpENmQXqMZCB4A3R8qzDbGaQX+z8io531ye3mACjck/
	 4fI7ddL6+yA7BP6PJqRygiJFW4Z74dcuWOFcS/3qn86/bzqMRve0YGCHUXzp9rGGzaAt+
	 tESYHbcHMvQqF/7Je7GAtfil3XuZfGWeN3z1uSCukVmtW/nHI9qhToCt20DtLTVYsoXOn
	 nRf4EL2mqdVHGEBcpRioEV+fork8YiQoGdWhlCjB7hunIKskyV8Hm7FzJyDpf0ROwdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt5yFbIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B88D606A685
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 08:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B88D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qt5yFbIC
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adaf3b69aso5379103eec.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 00:30:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798446645; cv=none;
        d=google.com; s=arc-20260327;
        b=o4CTcPBusuQYnrUYBWZDM9sI2cSwKYsS1ThwRPHKHGwU+zUwDGvYEk1d9CwBHGzEpp
         ve9ApNeIPdTcOJ449MKCeNhvtho1OQDDi37YfiZkVZE5OJubUo81PuBOBdydhpccEOUw
         PJ15VTjPIGpFtatlbTGPTSM3fpt68z0zKXF1v8kletcMf5TMTNZtt7GPUrav83Y6sZi+
         nQqVnOPjwyQh06CItDIuil0TWejYK7IouvkKyN10VcQrDU3PMbaOZoFVinfFcPA9GFBu
         uvX7YRZL1WQIVlzJwxUh7rA4WxFmJFbhIohslMamhjSB9lanlS21/sRDT/sVy04YQQIB
         7GbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
        fh=pX7sroWjH/0HRYiyHCnoitg1UO4kjhMFdKid+InYruc=;
        b=qEmTott62KjmMC3vhInRmX4mzR3Mr1Cx7Kl378qwkSoJfRu/6I7X8Zr9dwn0nkSXWn
         eRvEQoF84hoY3JzR36/NgEkkkcG0BVLDygIE5N3qUaoxb0+oydgKId33qvixwQnPLCYD
         +m3Ar/a48EsUxCvQqgLTTZtioCO3EF54ADjsJcwquNOyvdexhUE0v2cSVfS/VZeE18U6
         DA/tpQ8x0wFXgZlkNhNHNVelp1p5WYiu+yFRBK7edT9vJ/jNAiJjRDyfaeVuzPiLfFFZ
         du+3nhka1+SAz0KrUnkQLUmhWuPYhTf2b6+H7MKsDaT607fbbKDc7JoeXTLq6OhF9lje
         4FBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446645; x=1799051445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
        b=Qt5yFbIC8Cpidiuojni0nBcEse34zp5s9tX6kM5QxNQrVgS1HqpXHbInbGlsSZix2m
         13NuiBnyN3jW8xkfjxq//Fsaji7fHdrgyRGvcIGe/+YNiJQ+K0/R7JKqeCTw+BW03PQf
         b/gGM2Z+H0UG6KxGOl1oOeIu8dWYrhfN6xU3jtCVFhD4RpVNMX8B0dHU79/4jToqO3NF
         /xygDdxY0+W56sTFTrfa6vsVCJDE3559rLB6RPgpxsSKX0NjcKXHdRAMmDW5DCZQ303W
         CPNunzAmG9IouCb3ja4W0OU3SbnqCTAID1OajDfzUjs/AvuNyPvRypZlLFwlDcpcJ3/F
         oGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446645; x=1799051445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfMa0YD4+N+epW+swEV4oHQwz0fBzgr0b0O/TXaRXgc=;
        b=hBpY8uruyJc9PI/oElC42OsanH0a4dxXfXsOorsak4Ie2ddlPWSDUZj0A6//+0ocfs
         kfdgBeehHSelm2SFfMSeZjErQPvphWh1p9+9JW861XkJUbz+29UVhzWpgCbtRX9izW9Q
         VhIpLi8wiKn3r+fT7sT05/DYEv15ENOQJY6WLXh5ELH07Fb0N14fbtu0vMVOEwdnkSLl
         YwoCfj2PV82fq2XbH+HceJAP4RnlaLKWLZkSKLQSmp9riTKd+L6kZLife3Vbf6Pyvqie
         cQRXxIjHv+ypH66wTHx6tO6N8Sg7NyZRYxphbiZj1tSiRmtd/iDzkzatbcAGU7dRqr+B
         Vaaw==
X-Forwarded-Encrypted: i=1; AL+hErEXfiZbXSffsGakUXsowbwR79omkEgRuhy3NeUMjkob9HjCq/yaF7uuz4/MbdmKUI+5nFnhKt6L+IN/ISCGYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJn/46RKny2ala9AihO3+/oBPw2wRPbc39pNogNIZ+RSrTpmni
	czHhE0jUdymN/D7PU7+4ulNFbjQmhyYzxUR43qmCVbNesBzcn8tCVQxunuc1FoYFdY39MU89Dy+
	IciJZwRQkY+MIsbQQCPYqhv7KkYS3jfo=
X-Gm-Gg: AZFdTZeMLJBdJomqnOp1eeouWCjfmqrYG2DcdUmAuUAmW0cOk3RUXKzMrbHvP9ElFya
	zTQyKY4ybfWPbJlJhzzoBlfmYspc8LxbOQjP3jN6j70SAOZ+WWXzQ/Hv5q+hbf/tjufLChkD9yS
	ZkcxM5bgFz6vGPvmZBYlnl2cFpobfWlL1guQ48QtWHx5LrMplg62d7HJNmP2g64oQD8lNKSFNVG
	BK/ZnmJnSbx6izZjURL+AOPD136y1bJxuACt7O2ywxp4KRHmDHtCkuZI+S7lmIu/vR0VzyX2wtd
	6u252sAoSbbbcmpwOOlifoRVq/bqX1WpkywIsnD2i71gQoACpHTRV1cPA0vgascI2pSYcpZP2ZN
	EGKj2KknQyxghRmtx1Uvo24/nKMpKD/aF8kxGc2G0StMEH4FSxWW7Sza6V0JrPuwnDCxXHJ5Ozd
	HnsiyikR8rnDLw9Arcya6dyUE4BZIui+CUZRsHYzYBFBLHYsnbtNfh0EwgYVjp487cYbNROEEdv
	zhhlxR1EIaw5FUxJDgnZgw=
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id
 5a478bee46e88-38b148103e0mr32094148eec.4.1798446645064; Mon, 28 Dec 2026
 00:30:45 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227204019.830523-1-alan241093@gmail.com> <1d88a02a00a64f9aa3204a92aaa0612b@realtek.com>
In-Reply-To: <1d88a02a00a64f9aa3204a92aaa0612b@realtek.com>
From: Alan Almeida <alan241093@gmail.com>
Date: Mon, 28 Dec 2026 14:00:34 +0530
X-Gm-Features: Aa3M54qzewudjYZ_YYPwDDsFREgeqyxomO3QrzGtGhqwCszCYSLm6fNIiAnM4EQ
Message-ID: <CACfKefBM_x95t+ghn7kJyseMvNvqaEL-Oyt9P3KpC3ELjrLZiA@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtl8xxxu: keep the group key slot when
 another key is removed
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Martin Kaistra <martin.kaistra@linutronix.de>, 
	=?UTF-8?Q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>, 
	Mehmet Fide <mehmet.fide@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ping-Ke Shih <pkshih@realtek.com> wrote:
> The [2] doesn't present. What is wrong?
> Also, prefer lore.kernel.org links.

The link was wrong: I used the patchwork ID, but the URL needs the
message ID. This is the patch:
https://lore.kernel.org/linux-wireless/20261220-rtw-next-v2-1-cd1e04506a1b@=
gmail.com/

I sent a v2 with the notes, lore links and LLM disclosure changed as you as=
ked.

On Mon, Dec 28, 2026 at 1:01=E2=80=AFPM Ping-Ke Shih <pkshih@realtek.com> w=
rote:
>
> Alan Almeida <alan241093@gmail.com> wrote:
> > In AP mode, broadcast and multicast frames are sent with the security C=
AM
> > entry in rtlvif->hw_key_idx, which is set when mac80211 installs the
> > group key. DISABLE_KEY resets it for every key, so removing the pairwis=
e
> > key of a station that leaves also drops the group key entry. From then =
on
> > group addressed frames are sent without a valid entry, and the remainin=
g
> > stations receive none of them until a new group key is installed.
> >
> > Only reset hw_key_idx when the key being removed is the one it refers t=
o.
> >
> > Tested on RTL8188EUS (TL-WN722N v2/v3) with the pending AP mode series
> > [1] and group key fix [2] applied. A station joins, leaves and joins
> > again, then the AP sends 40 broadcast frames: 0 of 40 are received befo=
re
> > this change, 40 of 40 after it.
> >
> > [1] https://patchwork.kernel.org/project/linux-wireless/list/?series=3D=
1244196
> > [2] https://patchwork.kernel.org/project/linux-wireless/patch/15113361/
>
> Put these as notes after your s-o-b with --- delimiter.
>
> The [2] doesn't present. What is wrong?
> Also, prefer lore.kernel.org links.
>
> >
> > Fixes: b837f78fbffa ("wifi: rtl8xxxu: add hw crypto support for AP mode=
")
> > Assisted-by: Claude:claude-opus-5-6
>
> No need this tag.
>
> To disclose LLM, add to commit message, or just add them to notes (I pref=
er this).
>
> > Signed-off-by: Alan Almeida <alan241093@gmail.com>
>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>
>
> pw-bot: cr
>
