Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=OBUY8fWHql4UOJ0t4oKEM8LL01pIVRM39rNhLXULPUEAeiV/rqz9NDJ1aHTefr+J9hEu
	 x+YISvKE9CMbDvrLHAO720hi1hLIHlsdZpHlhKsH+HMkFfVfGJd0LcYYeT5YaOFfR3eYz
	 eXFOCo6vNhAZmKxGMQy72Hai5TbAS0dh7DMzzJf9Ak0sU/n8v6PM5S1r94dD4hkgj2qrm
	 HIBTjodzYk9ZQn9mAd53kPzG6lijPnCeTfhAH5uo3ucYnVx/iamp3PwETqfcWDs2OYRlq
	 YqzBH3AubxoxyRr1N/RBvH4SPCvmCYTt9f3NiWmUtoZ81tD4Ep14JyccQwZV2GjQ3jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
	b=SKz7TknlnjzvP7RNLNSvrWQv/sQ7uVX91bsQno9sbN6dWMuf9TNCw2Etm2QHwXiYYsMx
	 S4Iyl7yOhasBWOHb1BVhF7asEHLdaYS30GBvbuMxwktCl956ohzx01NxknY/hbRaUPc4N
	 QBTWi5UPF0+YGZ3lScUNDFFY5AIBj8IJae8LMx9foQwaVhvNOezEge2WMyxf5E7sKBfrT
	 hwsKKsU44JDoUxyo8/6ZhN2ZGmkv2AwCqNGY9Ui6LVXAkzEw/mLGfJ3+5OWMxmSe6EkCv
	 9L0zYcdjysrMqYv/L6MYvKBr7sWOPKcwOwWPQ989tvvYY/qdcLmioT77rKgj7o2TcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428D4606A330
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 08:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428D4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10144247f8f.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 00:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114380; x=1796719180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=RlBb8RW0TKa2XRP2fMTfHeuAlWEkhhU4ZA7G/k+/2BITXzPuivE2/6NQFuSSIFM05A
         mIUuZi4Q8c8llCF+XM5e4s0XaX4dUDl/VmnW9LDlMQdiZZjlUZb9GgfTL8Hqv+ER2zwo
         SYu+eY4omcNVlCEGjtQHW+Y2JdDuORKFDWhB0BfawgQCmxTB8Ra53s4/VqHzoeV2fIyv
         Bl+JqbqoQAE7jbj/tQUbeOmOjccXFO5LSEC2fPqq2m6zvnKEV8Ipv2OSlpzD9AW6jxXk
         UGdBDirV20cX3Yf9LMfDYRZZU6pgHiyvV7Ga25KDs1tjSmKonnEkJ8K6Z3eP6g2BBYgD
         sh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114380; x=1796719180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=Od2ALCdogozZfEy4TqUQ5Xp+nfPlXXZKC9S5rUIqaNmnTGWUz2VAijKGO9Sr7ivXOC
         XepEKNwNlRD1hFXJrGAJgeac1sPGwlko40pIe1HkNMi78O6LZ0Ls5zCJeTN4T+yvIB6O
         GrBHIXBj+Xse7QBVi99S86jWv1omk4PuC4+AVMO+GUB3d/I5hPcEo05aTP6Mw3d0EpCo
         kB2r3bPjhmCYJuJjta/t/snirCHrilZxBIvwpR5hgPUokV7zW/K6zih9PAqz5My0tWfm
         CJ8O6xWVcggHiFR2ABD2bLkpBB75zd2AiRLyjnFQt8CCiLBYnXU4OQNW5tpQbAXzZSaO
         474A==
X-Gm-Message-State: APuU4Z9Y4Ed7iB7l9a+xbQVM36/RzWV89CYj/pNaINvQE+SefUhBN+Nk
	WQq7bM/8tmEga6/pf+mox58ConCDYQIMmm7aiVJ9DMad/7fQDRG3bqmZ/njgAtTBFaY=
X-Gm-Gg: AZFdTZc90tCZRZI0gOIuOk2Ak3igOlrxKRfJ3r7OoFAcAFvjLUKsl91xcFpbfpy2BIy
	mb0pDpafJDT+hNgwiheOGnhlbKMnpLegAxIEeCFjLhdGuOi6QQqE91RC9Fh/JrKOFgsmpnrBxK3
	3OJLE+EolHWRKQmS8X+WZI9icQFg8tFhHb4rVQcjSHySFkR3Z4W8tm5EiaTvdN2n7DMyrSbNRWn
	lErL+bXvRJhMnRD+1Oa5ZaHUkXTW/r6QXFz9YXPlbFSDX0WbtD/T4aijLFKd2GVyBLNo185cL4A
	hzOItchYOPeEdl2pAzKiim14+XfCRNdaVmhrrYXNuQR3T8jLAtV5DmeDhXSjOicVgEjy/z6cYV7
	WPiS+m82h0JMERbkWJ6qi/X8/RS2VKrkLZCiAB3o9BIbHkTIQCiyvilzTtLYhgurt33Ar2zwdjl
	LOCJCYUn9MBmza2fmfPvCVEDk6MgVZ9lRqHdA+sO9CW+ruP9I3caIPPNrlXZ7q9YYAa9IAIG0NZ
	g2rA2ZfXVCDfTuLxb5WMZ/DgxoctejLYJbeP65kMVbRJefixrB2YI7BPpi3glnGTmzFyoidg8fR
	zO+Wb7Ng4XmV0oIQvp/GpqaJZ7KxkRtGyfLijyqtJesBIRBqJsXYYP9B0RN+P5TmSXxkJQ/l8rY
	7fSaa1CUtbPMA+ApLq4uxl6zOHQJzP+ezUXEXSpqngSpl4+M9wlfNgZRET5t/Z2ygR4/CyYkP7U
	dh6CYjF0PJpKmrHF9gElrCm3PtVrPuyaPYrWb4Y+I6g3wU1QqiaG08225ToEum8vbfCw==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr57240015f8f.38.1796114379553;
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm70181883f8f.2.2026.12.01.00.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 09/10] wifi: cw1200: add XR819 SDIO support
Date: Tue, 01 Dec 2026 09:39:05 +0100
Message-ID: <20261201083905.2-reply-ulf@aheymans.xyz>
In-Reply-To: <CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-10-arthur@aheymans.xyz>
	<CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 04:50:25PM +0100, Ulf Hansson wrote:
> Please fix the global_plat_data first, in a separate patch preceding
> $subject patch.
> [...]
> > -       sdio_enable_func(func);
> > +       status = sdio_enable_func(func);
>
> This deserves a separate patch preceding $subject patch.
> [...]
> Other than the minor things above this looks good to me!

Hi Ulf,

Thanks for the review! I've split both the per-device platform data copy
and the sdio_enable_func() / IRQ subscription error handling into
separate preceding patches for v2.

Best regards,
Arthur
