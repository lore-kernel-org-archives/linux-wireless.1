Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374386;
	b=hk88z6wgTOAPN/ZFjl0qkLaqARtKVG5ZYGxpMG6MEI4L7xYDuR76+SXRl+SAyap3tMJl
	 NzZrUqbWxq09Y20jg3rBGjwv4gAsGHxDHnWb5+F5TBa8muw5lEx+GqFpeKRRwocyqz1Di
	 1D+czCLllGHOBK/3p4qXTPMmZHErLbD3T25qvJuzUceyNiti7rXlLuLyAN+yESQ1tCzso
	 U7i5T54EjbG1P7JmQLuyfAiTbH/W4gNBFDUDRtb1fGQxH+0bOXaWCkEO17GLG2ii8u0qi
	 3h3oU8bASDL9uzxXApW+IvgMUC5JA2ttI8EnDkACiKcBbxEyVoQkqpDjpihKyFJXjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
	b=na+86iZJZgzhEkQUrOxLHl+HMcKD356QmH6W6Rl7c9SzlbkIfK4NkBjcby6HYNnmAVHX
	 KUUVrA0oyTsbbBbusetsP3svmBBBor9ypajZm/OqOcd0oBpfgZq2bJGnr734JbL5oB1DV
	 oYXrtj0cuEFG24kTK3+VbxLYqNRYjaoC6Y+8jfJ88XF+8PFz70Z1/xjzQwcaK0ud4x3Rs
	 7i9/ScHqZdQlAx4WMY37fUtIrvODjWSXWuhcssm5kptWhr//xh5w4u05F9Y/Kar4HZFqd
	 wLMLQ9Jz+CjB4u8DhDtBjwdRfiQ8nbZPA1FzObcD0r3wWyhFKmTaTJrE7SSZn/45otw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gtd+XS+m;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E51606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gtd+XS+m
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1084546f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374384; x=1797979184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
        b=Gtd+XS+mDBYIVxVjwf+DsbfMj+2pamcqanU+NvJ921G0pVfLZ8SW1QTLRjriRZlkXw
         k7eNbV/c9LDmemLACWpDgKmVTPaAJfHDUchskG4BlFBDjDEFifLJNe/OIpl7c7EXo3jg
         /yyBmcneLS8PxfGOxpzYEAeMnTQ8rhSTMMAjpoYDe1oxAjXFXRsAffFQvXOe9/FoJ7xS
         suFwZYkehGzmJQ1mldVfaycTnxI3DTWlCWEZ7TfO7sHl1KQuboeB8nQ2NWxZqaXLwa3E
         BoCojJQTZkN/SAX7JtnlAPJd6Dpo1ZjqZZ5md8nQ+wOyZrSuWIWTYJ/dnhihFefZ2yx5
         x5Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374384; x=1797979184;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CFRObnDVg4dtwUXkpct067P8ZujjvmbPPcH4lJ5vWM=;
        b=xomjGdmqtz6/Tfh1Qzr1JPWJfc9pPhy7f+UOZ1ucuv1in6R3aDuIKA1y/riXgktQIy
         fP/F+v54NQQkYOtIF0CF9I2rfd4iPYbc/J12y2QXES0U8LdPOQowmACs11lS93WzcJbD
         RFPNSQ93jn+f4ptmoxq66uHotJuLD0lV3cVX7FiiBFCBA93W/6YgHOXtefnkG85ptg/T
         fQcfdmkbMRB/xChVycaIYBmo3jWCxd/5RrQ/J/gH5HNMZ91MbNh6R+Sd90cx5mJSK1kP
         yYCgEP0zOFzCF4fU14CM1R6rU7k/4C/AowML7hgiB8f59X+aMWiKa46nQCWD13uXGanU
         qAKA==
X-Forwarded-Encrypted: i=1; AL+hErFZ1AlrtzyJjVp3d6O2EvyKNgEU/03aZBeIW5olGwhl5TPT938sJQmNQWRNrxQsB95rdB6BdX5sV5lC5LaTaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtw1BBIBtHyjlxa3v/07BHUdbMSCQVgp2/T7uYrqQ+hv3Gki3T
	FVeSX8fYrCkL+N4pX6A5L/jx0BonhQVRFMqyxD7SXK97LjQ+Pc3c8ww3
X-Gm-Gg: AZFdTZeEgiTLfKdGb87ZocRwt2rJYioU8I7QDqx9BX15xdGLC/spd2oawjWkknTBaVN
	bheXuThLbXgOe55sNlyrSImbW436imS0rqvvuVxXaAxXMWzbSOGj3iA1HP8tDPopOmLBGm8mniE
	JlqJ+ovzH0U9/MeUauBwIfJyBJ6iY/e50hdQiTACg3PCHjIGnaojPRuRnM1k0kPAIh6Wp9e2C8z
	sgMp1XwwK37Z/GkyqFhzlxaOIVvgr89gXbyGzxxFVbjowOoGYCSIZ8g3Bq0RxG+hbUzXejKuCkM
	gA4EgQZg9SdosWpKwTan1KjkMiCyGypkbK1R73Tg7GCplhd5y0BeVQFDKGbO1YV6aedpqty0coM
	BFXNYgmCvvX6wYjuoNaBIXSRhqwPpGU/IOEMR7rU09hA4xkJ4W284+OYGxORgGPg6R7UuOyhChT
	y+zmNqhihgswBWWloFckAf9ursHHue/qy0Zu1qTntXBl3qaZfiG/DlKG6WqXCYY4Uv6VDV/OtYF
	7hd1N66HWwbtosGxUoz6JdJa4ro+JX5U+6tIAqqVGGA1W+S6zODqai2MvXkWgUVnDGefdCoPrMb
	tBPyDHJyxnY6qxJ3Dm3q5DM7/K0cpifkGAFiqAoJH0iTlA4=
X-Received: by 2002:a05:6000:2311:b0:4e9:23ed:940a with SMTP id ffacd0b85a97d-4ea7ad5e1damr598052f8f.7.1797374383993;
        Tue, 15 Dec 2026 14:39:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm1273755f8f.32.2026.12.15.14.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Tue, 15 Dec 2026 23:39:43 +0100
Message-ID: <20261215223943.180580-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266733@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-6-wafgo01@gmail.com> <sashiko-outbox-266733@kernel.org>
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

Thanks, all three fixed in v2:

- power-domains is now the last entry in the required list.
- The gic1 stub has no compatible any more (no reg, no a9).
- The pmb node is dropped from the example.

Wadim
