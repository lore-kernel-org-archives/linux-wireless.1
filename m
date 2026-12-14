Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276585;
	b=BjfpmyuLxbBZRycSZB74chyXMe49pkp37H92+5f3NQPaIe3REnv1gAFNO4Ah03Ht91v6
	 RBC27SS/koyEaYg0XOScTmaK6IDcqbLFtGqrn5gHQQo0LvRCCQ55EPTt6jOImsJwr9zoZ
	 sRGG3otWnNvJ26tUZfOJ/UB6PVYdiEmQ6VldfFvquzly1os6WNeQvB0AVNnmHSKF9YaLh
	 A+IJtCYoMLTluEdBpt1NwLVnpix4dtgqT/0bK9XqibjSckZrACG0W+4mQHv4urAK7/GuT
	 L8CIEKRiIZtW/5rYnFP6AoS8Zgw78IIoBFQAYbdmI1qiODbK3rfdHrIqMTYx1jWNIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
	b=E6csrnCwlPU34JvEzWh9RyusOqlxtPKeTr39S+hHjgBXpFEx69z58JEeR5DA8QnQYgQd
	 WlIUcQPoWAdBdmaIEOFmCc2l/Lzjx3Mm+CZ8s8C0RjYtfu+5Mq07hNxJhIjwP9WkyLJfX
	 g/lMeFjfthU02lgw5qhUSj8WVyfyCm8QobRS/tb4KYoClRscbUVVInV9neXAZnr4YDInK
	 lqHybnfEsOtuM++Lra/41Duy5LdkyVBXpYcEQ6ZR6UsEty8thXo2zFfZHitRGshToq+vB
	 XffFmvAniN/tO5I11eLH5jru1T+k5YJ7AEB3j/iJZz3swY6VzISNakOjiTUSISzz0eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C35D606A31D
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 19:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C35D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso938064a12.0
        for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 11:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276583; x=1797881383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=FCheyKSAiI1CtJ2kc2QQ9k6jlSJmKll33S21jvS9+LCtZlKvybnlt9tyXUVgSFdyrn
         IujYAffbX+Mj2l3KW2li2ZiVSjnZlLIxDUibT1XCHkeApl4ljFXwO+PsjeEHhJzWy7sq
         uc/c0bqS2zIEfgrfXQXhkPpzkYTrg40581C1ZyqgmLIxD9c70/CR7wXpXHTg/Uefh4Dp
         BXtfNAkup/sUyCC6GA4VncSQ4Eu1EzbbytpCfjbw57y77JnDmWxrCQb6bwQ+3fDBdYbi
         nXSYQ7fSU/4bFrNFgm5P2J/25/y/lCjTFHT7yJlNwk+xI0CwI3mARUJxTs2/718MK5LT
         mVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276583; x=1797881383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=ur3MyPbXee+pndb63Nlfws4PSAz0UfDi7Swr/UQFgadP2t1tPKq5qC0EWsF0ujVxWB
         hdEu9RZ+/iebi27/Wrn2GE46mmk94X2HO8dm43YN+GyptPKWWJdeN/4zIBIWqlsxJ8Cn
         k5tWKOE03TcE7NY9H/RC1DHi7eScrrFhm5y2opWTsTIrozp+kVVwbtcp9xtkl7mAgMzD
         RCE4QZv0Qx9SorsmDxPwi0NK73G1H3LLbuSw+pu8T/aHIB0pemXww+nVUbDSMuHGTZkC
         UN//3SXEQ69zx1ItSMcZPlEfA+o/lPSNsJnm6HIDpLAofr3p8DP+0RaMYoZtKjtP+znM
         UC2Q==
X-Gm-Message-State: AB4q+uEZtPrgH5ee0GuqRLk8kz95mfSlFj2bhYSPC1GTpQzmYg4sGqYe
	D+Gufz6Ry/tZCJhqVYhRhxLS2g9iR9YG/YkXq96rdFvosjHy0btfWwY1
X-Gm-Gg: AZFdTZcDCUCXTh8bdJRwrmAw/LWZHef/tEWwFxOXR/KSAxX7QuWRcPbb8Vk8Nma3TwE
	nr+3XRBDRmhzhvCsZqUFBtbOoTQaPOZ+Av+jtW4XNF7Y7VZi65Vxl/jp21thexzvtQNsVG830rH
	6OzgClzQNxk/NAxUOU2A/m9tBls/4Fo/tk/A3ZyXTwjm+0gM+ulN5WM6NtehdjadQlPsYYhAjXO
	A/une0qLbi/QrzCoChinp2vSPDf3xDwwkg3E4z6RvVcj7pE8YKsEtzjRHnu8CszFc8wDE3VJUlQ
	24JOAQ6vwh3B6jt3PvBzVtk5xEaGPh2iLLBVr0TadqMUcAzUyT0ZPy35qG+K8VpzgD1isf9I5yr
	zDN9jDLYCO0ivUyNqx7CldkXE9ghIKnrEtXON8JcH1GEbtCwcnSIC23krBc5hA5K7bskx/qqKMF
	oxDmiaMF41QJscvaakGr09sSUUU183pnycNWnv15pqCML4QdKXVHFAZGXS+tsw6W9dFPl5MpYeC
	XG9J/i1lU1L8qPnq3uMme9jkrBFYoHJd8Fb/IeX70yoYkoHLPCLvasoCSpRV43krxqMGUwDgRmM
	6HJIHZ/wWXVsBdIo84OnnDWRi10=
X-Received: by 2002:aa7:cf88:0:b0:6bd:2fdd:4d32 with SMTP id 4fb4d7f45d1cf-6c7c5afdbe9mr37530a12.1.1797276583383;
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2399264a12.5.2026.12.14.11.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Grigory Morozov <negrusti@gmail.com>,
	Jie Feng <hjf3108@gmail.com>,
	Alessio Ferri <alessio.ferri@mythread.it>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 20:29:35 +0100
Message-ID: <20261214192936.3524787-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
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

Hi Florian,

On Mon, 14 Dec 2026 10:23:16 -0800, Florian Fainelli wrote:
> Whether we go with brcmax or another driver is beyond the scope at this
> point, let's focus on getting the bcma patches, pmdomain, dt-bindings,
> DTS patches into their respective trees. Meanwhile let's continue on the
> side with whether a new Wi-Fi driver is required/desired.

Ok, makes sense. Jie asked for the same split. I will send them as
separate series:

- pmdomain: bcm-pmb WLAN domains (3 patches, on pmdomain/next)
- bcma: embedded WLAN bus and d11 rev 130, together with the
  brcm,bus-axi schema (on wireless-next)
- DTS: WLAN nodes, after the BCM47622 / RT-AX56U board series is in

The cover letters will point to this RFC as the user, so it is clear
what the bus support is for.

Thanks,
Wadim
