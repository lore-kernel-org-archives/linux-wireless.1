Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796201698;
	b=sCrrVEywUKp4sMKAraWYKzu8HOIRZXhj+4XcUWAxBBETzf6w70MuTeLODRe/JuXNcX9n
	 eedmuz/VizyCaNAsYeKLazjAsXRESN5rM1B/4g8feTkiaSZ/TljB7nuaGWl/Vbr43hyvf
	 2OazN+QY0u8GBm4ZZC4IaytG6CLGATVxKwEo3izxGg702R4bB+OUYLURufL/YcntSYivo
	 X56RD4gSkjTdGQL3KzVhDHNrgwR55Mpys329KZFhOn2hVurfLBZ+a+6sg769LWMTeDbew
	 cZd2tdZSOOH+AHCQKEixyo1VwzKpojsrTckd8vtF6vo+0SJ3BAEB9zb1vn+go4Jf5Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vUYunt28U7XFItUSbbZyHSSAeYHFlim0+FkgRiO/sjk=;
	b=ZuCjUKQsFeHSUjQL2Gu9awp3V1Y0JM6OAF9e/5bjZUYzZwtGBKgPM/xI7TcmFHsd26YR
	 7g4IXlsaTteh6Tm3V+s5ilPeOSplsxpKBdaU9LPkmQllkX3e+qMDoOSZf/wliIgwaLAwk
	 jaAYfBSuNOA5X63OdJw/l2qBw6NyZ8GixCD6/LQH3zoUCp2hCn6X6i5Ua+aal2u1I5C/Z
	 h/qtQeuAS6TQKC0BVp6GekQ22Zw1xq0hOlEt27rVNLKtHPgAXii4gbocixfjZH6vvvb5t
	 9e4zF6lxCMNQ3C5d8mD9NGH6PZBhyvdBzJs4j8wQdJrRp0ZGt9ecfUjqFX/f8bMxuPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zeV5CPx/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9E4606A68E
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9E4606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeV5CPx/
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f20c3aaa5so1043983885a.2
        for <linux-wireless@vger.kernel.org>; Wed, 02 Dec 2026 00:54:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796201694; cv=none;
        d=google.com; s=arc-20260327;
        b=HtSWW2aQItkN2D0Qn9JJKQQ131zZbi6QPJJtJrt2PA5TQLRouvmoej/WC+hpzZDYIL
         OyJFhqvJWmnKUXHx+iWdA0z73s3hbDtEC5NRMsCV+otLXBSkn34ACKlhNI4oaQ9cw3TF
         Ua4s8OdtOAvis4qXhR+mUQxK1RhAQYfCGq89e2548tKqKn5qO1ku4mugGZ2JaX5vvCqd
         XhpXHj9mVWOWXQvDOjOGIPy0G+lO4Db1HPQkSi//tThAOSqf7Z/XIEtw1toNEFFM0d44
         ClmzDXcK9ddOPZNLciak9+qbs82wAbNVlQJ6slQPesqWtnzeZT+3vtB+KxF3BcpQ5KYZ
         Dd+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vUYunt28U7XFItUSbbZyHSSAeYHFlim0+FkgRiO/sjk=;
        fh=k8pvKIbZ89IXuM7P6GeRsduI4HZGZGEHtKf/ht3uaLs=;
        b=mHDJUxG/Ms6ugBtTGQ5DYWPZ6RIGxAAnKVrakkE3JA+4XcbZdmVRRfMj4LuJv2EL9C
         thzbLyEWE6Jpy/etIDV8GnNtuVmAA+obDnEps3raCHzl+CEBccicGMAMYaTFpHo1Z87j
         JDLw6OETWTSXuYMGx8zvJ3PBTELqDhD7/ca6YJMLHrtn3rdSTKtbHQh7fr1323tdK4Yl
         0nASaLdHwjKQSouLRARP7ZOpv9D2UiBMenDrzZqGdPfcy4MHBMkNrr4GXTIPJcv8GWe2
         6sDhd0sSnjwJgT8j+3MNt/uDDKBjGdrGkJgeQykUQxXWk1FVur/4VPO57mkmZzMQZv6L
         /bhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796201694; x=1796806494; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUYunt28U7XFItUSbbZyHSSAeYHFlim0+FkgRiO/sjk=;
        b=zeV5CPx/9pp0XnlJM8I5aLZYglqZyGFSVwlzhWSk+A+OrcgHKhLwOTh7MWdQ4HP2eS
         tbsDRiUS2Nxz6LWfWOT5GSyzykjlQijHkOPoU+s88dUTZjGSV82K5CA8SlyfYGzKfiHa
         yGQAs1bPjHImHb929i++Kg8AFvk/543hU3qwQ0CDFln1ibu+lNWfktSa3OzScpqncp8R
         4l7JWGD2P1/g3NPQwECDnSFgwHTUADe5UMXa+cTQnhfrNRLtg8xJfBseO25r1/HIsfhk
         ECgCPy9ohrviM6PIpczmO8PVZJ3PzIrrrJL5nKfoJtZc+25yS5XV9fKk9jCS5u+hjNm9
         Zs6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201694; x=1796806494;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vUYunt28U7XFItUSbbZyHSSAeYHFlim0+FkgRiO/sjk=;
        b=c9SPWLlTj5q5zSBbH/uD7XYw1ydqeZZz+5K+Btz5bTusZ9N6J4KXx6mG/U6QmjcGtM
         SqkssfHqgTOD3UXRELXe/HFooquKameb5QaUx3Z0b2eEqHZEqP6avh1TzlKYEqk9ogrT
         dQHwed7A2V5URqFugObzZVxYaxIa7yBtk5HGPAOQnKWWOQwrdX0KqTNtE8KOci1avF6Y
         YRS5P67dwG77nnsi72Nmzp8vOYxWRBbPzzfARTlt23AbQImJQ3nXtuKYnyW4QucmhqN/
         9YCP4Dlp6SR2DKCtv54lQEZC2tgkbL9Yifgzo6O4MuzhXsYrdIDNzFbgQeu7tylrj+v3
         Ughg==
X-Gm-Message-State: APuU4Z+my+v5mEXy2dl/mdTigwb472TUk6lyqQbpf4gaC8FeMgG707kx
	hezM0VI2KFxU/oll9niMqRvIV3fH86Hk5FDaesLz5QyHCwam44PHkAoLwGfSgdcjtRzTtNzJEv5
	kzTi3LDPvs2WjYXCIbD1o0mUif660BC8YTQwSLc8=
X-Gm-Gg: AZFdTZcPYEr1/6prJkBLnesFNalDQ6ti0mhB7O4QtuQKxY/0UBmwiO9K7G1oiAmdCNa
	+UZNqduVFyvBCWMZUIMMdQd35QY3QrT0DNDFZVVeoqocN3JfhxPj5D6O3ejLyKNSKKzkCCRxCdB
	nljQiT799fZSip9RB4ti0ujlmZTwug9svyfnzgwS3pMIHqG+7xw546uQRIrEDKi3QCxMvCm2h/L
	gDthUkBRcrnc3Gn+Z3JkKQR4xMDtcK5Z1CVxSnsQFpRJCkqPH/6aYYGwxx34YLl2F+sxBN4hjmP
	LFmEije9pUMon8Pv5lA7Efneo06xMILHSKbeKl9jXJDkH0RaEM73YQqT2PTmHxZOJHtjPcAz5As
	nReEnQzgM0AvFkk1WuIL26HqFSiCfEV7HnoNssAB5IZaelKW7o9XKaKY0ySDUFGpjzgnZskAWiu
	IH2sbEA7IB3TTTSeWR/Jk2Dr4ygpcuiAv8t2Xl1qNcN4wYrJD0qwvThcrIHZkPOFFxcRgIrtYud
	Q==
X-Received: by 2002:a05:620a:4495:b0:949:57b4:387a with SMTP id
 af79cd13be357-949ba9ffd2cmr6980683985a.36.1796201694302; Wed, 02 Dec 2026
 00:54:54 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130080808.17741-1-pkshih@realtek.com> <CAJC97KENZ0EgT5j2Rj-6VMRzF6gu8qqm-r2YOS=CmTw5Qg6v3w@mail.gmail.com>
In-Reply-To: <CAJC97KENZ0EgT5j2Rj-6VMRzF6gu8qqm-r2YOS=CmTw5Qg6v3w@mail.gmail.com>
From: Lucca Moura <luccazoppi@gmail.com>
Date: Wed, 2 Dec 2026 09:54:18 +0100
X-Gm-Features: Aa3M54rYphrfwrACTRWbU2Rgmh5KlluFJ6dopl0NbM9c-B6MZG2yeSmqIr5UL_8
Message-ID: <CAJC97KHp+yXgK9of+PMPsXBRPDnFdWQK-NNmifNJKEoZLRumCQ@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtw89: leave PS mode before switching chanctx
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, kevin_yang@realtek.com
Content-Type: text/plain; charset="UTF-8"

Tested-by: Lucca Moura <luccazoppi@gmail.com>

Ran it for 1.5 days on RTL8852BE-VT (fw 0.29.122.3, Linux 7.3.6):
6 suspend/resume cycles, 6 APs on 2.4 and 5 GHz, including DFS
channel 52. No regressions.

One ECSA occurred on channel 52 ("cannot understand ECSA IE operating
class, 3"), with no "rf busy swsi" lines. The AP then disconnected the
station, and it reconnected in 7 s. The original hang was rare, so I
cannot fully confirm the fix.

Lucca
