Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798616645;
	b=i3MdKSGeo4OjsS38VAVDeb7iJItLo95FUvN2PV6DIOs7NWD+iK6EiLmhMjGUZeavv4a/
	 FmrT5p3WltKetqrZ1uy6Kw7IDu67oxe9/q1NAn1X574BtzLEuxIZjOgJUQpeMkSgSaEDp
	 AUCjHSfqI5MRj8q3mjx6OO5bJwRe4d8S43wI6nsFjzKcI62NQRRBg/7L9jGmKu6HcdJB2
	 qIsJvrrNg0lmCbMrWhXYSgOLC+WxZApUMfsEnCDrmTktkCpTR59gDa9CF3HvBjxfHBOYl
	 6RzU4zDxe+RY+Tk92Ifq5rNJnunwo/Akn9JJrqdJ/FHDNAFTAZ9UqoWXMq7J/h8gg6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=;
	b=N2c2ZSCnOYmyKP90HCwdBFbTLLxiNclTf2jNvu4HzVJK9qn+oySeau4Jd7xtLyH1oZ+Q
	 zgPYsbSKOqEkS+aNf0fcI6lc0Lty9TcdQ0iTsjzOZ2jCYn0rv4YDTzD8Udpth8UOc9RQ3
	 62E6uqhAitF8HfUrJWSg0Phm++SVJvxkZMIfteZwlWOvzTnDnTgl5l/XAYi29q+DlUHZ6
	 /pKZrkeIMbfIXe21u3dMs1OMuCNpB0hRdDYgE0ttiENKEXwucVpf9jGivDsuUEemGpzDb
	 YZkkHpFIowqBq4pRIcc2YGOUS/TzQcpzr2X7Xs+JBKdqph7H3oWYiksmdYGobAhPVVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWj3cSTE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5466606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 07:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5466606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWj3cSTE
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525b413cceso1134150066b.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 23:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798616643; cv=none;
        d=google.com; s=arc-20260327;
        b=kJbQhq4tgLlYqa57P3/MIURQ+HCrztYc3H6dwGFP/06iIMRCtly5STr1t1iivhZXa/
         I1Jjagawb/Fq/nW6jJQVRt05w2AXXIbrwU6kwbHzbKDpUa1PwoBG0MUQR6Qxsu8bPfc1
         V9z87ZSlh25U8f0h/xGInUHaZ0mPzoXXD2RVhgHsHvN2hDJT6ZwX1WEah8MTiRvjB31L
         rZCBAe3lUGYwhXUQz4VnQ3JY6SZtkm9TyVlDvH5L4F56dPVn6QqCRrAQRetkZLq3HZou
         kBBj9A/CcvSa8KHJoEVC4Mp6O0Lkyp+jXzafJrbuxkiRN9gnDKFnT0gPeXU89zgbBmjg
         ogpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=;
        fh=YiTTuZDAg/GNwUQ9P5bId+YdC6zWZPD0KNtLqZfAg7w=;
        b=XtncPnQU+cQoiUXnJwxuWZaPQzcW/X5zsmferMVf6Hcq1IVD7fY9ahcKRy5dT5GA5A
         c6E9jbB/XIT7ibQjKSr3CBKUMX3IqH0MTqMxS8iLx5vE8i/Y+6t6TMwQ8G3zKAADJamN
         aTZ+4gfFxL7H4Z+Ix+KnpmpsWEhFi0Xchq6IPzSuUBtXMR/eV2Y5gxVcDbLhC8VeWkyM
         bivG9bG20UZXWxXV7lPXwNtgB0aL9Tr7pc/hqrIzXCdk2J7MdErM1spziXvhRxSJfxgH
         Jobz1l2NGQQHXOFyYJN+c6EtKyD5cLD7mLzLh+1Po8/RMFyjP2nePGQS94I7ceXhffoe
         Mjog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798616643; x=1799221443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=;
        b=PWj3cSTEciUvBR0raP6MPUvTlvZ4xrnpbHwQOxWj1syPaznXEQaKYcten/z+wBIQSd
         9w/8BxpillfCLoFi2gp8TeIAmAo1KaNO4AK4Qi1GBk5y/6gd8RY44qV41esOmNO3zidb
         B51KQXdPCOVNL5fMu3CVUS3SIU84NaWVxjOsH7ZW2ZdHovqmSpFfjDvGCVRcP6z5fr58
         ikLv0mO971/Xxyx+hxGf+pi2MNDYscKmw6Ni90bkvRkW3M8UGmK0Qtn12FH56fAGPpqT
         uF6c0r7FDV//fHi1+APyLWLSOTyqJ7xh3qx+Luok7S7DqL6cQyVt8JEWptBjjsWVlRiY
         KFaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798616643; x=1799221443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=;
        b=mInpU/bnQ2hlPnU9LNVkXQgD0jdtapznVxlp8GwoEvj5rh0kn8/ET/xssqp0gpRl+h
         aKx4dw35SfIBxQ2FR/UR60CpEAsEALTDZI7s9l3uWI6OyKDXv+Xm/Q97GIhEZxzmhLfp
         Y+R2/Q4jwmEBeqEXWSwLGyodu+kS+44hti/LO5ZFP3gOqZQSxuNcdcNdyGimmTp5pH5d
         NAishHRuEMTV6X47KLYrUHZlgxrSx/YiCSTnvR3rEWulhSWRAGBSE7rz2dM/ZrwjpV/I
         p+VGvv1iiGIGwWkuTCQM/H6YFF4K88eYpzst3BjUnO08fLTYEWF1NDLQFSGWbKOBjbSR
         Kwpw==
X-Forwarded-Encrypted: i=1; AL+hErGIYy6xQo1hdeQH29K4ZFy1Hs0Ni9yZ/HapXsW9cG0afSsZFN8dLrsqdfaDPPTOfemo0eEm3UUDFIWJsnOYug==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVjVkx20z++xWWMm6Xq62pA/z8njsc3y8+4iAfgdQGN4BLbUs8
	4gsfveiQumpULdrM/4OiL245/oRzl56cDkyZog3A2/5e86br7oJn9Lsz3XDEggndomW2hWCsriF
	JdeOpIViHqqwVr601Il8YpPoakuVRx3PB1IRy13I=
X-Gm-Gg: AZFdTZc/R6IBj7tzj5yNJcWsZmlB1+xID2p2OoF3N5YlN6/EmbG8iNrbVjkmFzCNzWB
	aVQhpcjIwx+dVrIfLPQ7mJ9zy9L84KqO2F9ghn0AwlLz7kIGAlY3yOEKrStWofSvUSxOEWvPqY+
	Kj9UOc7FBoJCK2Y29sVnKNcJTl3DBK/DqL+iyQqCV3KdEiB9lHen5jCQKAtN4lmwToUqHgYYOeQ
	jwjJKJmPaPliE2su7n3YqBzELSwfRsZGzZl+qek6VXtMhckdhuJFE9BD9pAce+9j7uw8ypHZitO
	dTETdZA5Mlfg5bSdOG5FRzj6jENN5DKTMyWEnN9T5mTeq4USxhqSpnoLfA0Jn2iM5QXRHN78Kuk
	saCE3uoiIUfw77KSCvAJLvgbi+NXQIrkucCwv4rNtk5x7Wg16s9OirMPqgzfuxHVrM7/IaXPthy
	ceJMKU+W2LAcYo8pP6BfysDoDY4Ga+R+l/Hg8u6OxRmYSdB/LqJBoOT0zpsaXRejlbJ3cqOrQ5p
	AiUpJH8XYEC9w5ZonPZg+BVEy6W5pPyPhcqqg==
X-Received: by 2002:a17:906:99c4:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c59ea7be981mr1426523066b.9.1798616643084; Tue, 29 Dec 2026
 23:44:03 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214074916.1544409-1-wens@kernel.org> <179861085110.18832.232394260378114011.b4-ty@b4>
In-Reply-To: <179861085110.18832.232394260378114011.b4-ty@b4>
From: Ankit Dange <ankitdange37@gmail.com>
Date: Wed, 30 Dec 2026 13:13:26 +0530
X-Gm-Features: Aa3M54rKQLhb3AxwZq-SmtdPfLsVv6isEbhi08azU0mSvHdTx51R563o86vmcN4
Message-ID: <CAJ+EMqqMG0EqOTHdEpGih42igTakSXmE5P4jys7117c639mHxg@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: Chen-Yu Tsai <wens@kernel.org>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen-Yu,

Thanks for applying the change to master!

I have now integrated the updated regulatory database into our OpenWrt
build and tested it on our MediaTek MT7621 + MT7915E platform.

The validation was successful:

- Confirmed that `iw reg get` reports `country IN: DFS-ETSI`.
- Verified that the MT7915 driver receives the ETSI DFS region.
- Successfully completed DFS CAC on channel 52 (80 MHz).
- Triggered a simulated radar event using the MT76 debugfs
`radar_trigger` interface.
- Confirmed that hostapd reported `DFS-RADAR-DETECTED` and evacuated
the affected channel.
- Verified that all four 20 MHz subchannels (52, 56, 60 and 64)
transitioned to the `unavailable` state during the Non-Occupancy
Period.

This confirms that the regulatory mapping and the DFS event-handling
workflow are working as expected in our test setup.

Thanks again for your time and for helping get this change upstream.

Best regards,
Ankit

On Wed, Dec 30, 2026 at 11:37=E2=80=AFAM Chen-Yu Tsai <wens@kernel.org> wro=
te:
>
> On Mon, 14 Dec 2026 15:49:14 +0800, Chen-Yu Tsai wrote:
> > TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) desi=
gnate
> > ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> > conformance standard.
> >
> > Set ETSI as the DFS region for India.
> >
> > Also update the links to the reference material.
> >
> > [...]
>
> Applied to master in wens/wireless-regdb.git, thanks!
>
> [1/1] wireless-regdb: Add ETSI as the DFS region for India (IN)
>       https://git.kernel.org/wens/wireless-regdb/c/407da9f0582f
>
> Best regards,
> --
> Chen-Yu Tsai <wens@kernel.org>
>
