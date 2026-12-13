Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204273;
	b=ZMo0nRsptpdXoKJjdeABXLY9v1tH2heatBVuNER6ZXpj4qVESHwsx1tbgVeN8Ldu7Qlv
	 oQS+gxvboQGIslJJ0OUs4eqYoTuHwjcCWMQK73G4sFgWQdGH6bsWqXHjoLijhfYexjU8d
	 gonzAoXBsZ17mfkecwPnuEDJ0BpMrEmjFFeOPhJGYAuGYFDa9wCzJvFS6PM2nq4HFldsP
	 EwdSNeedntEqMA4hdd/ftLycc54254D4M8qUkwbAJuAxA8LSJAI6mmaMpbQB/G9rd+yh/
	 brZUtQK0+rScupO96E0XnWp8D9oj6ppoIVP5W3uxSOS2H77JI5F5/P3nrsZfwVWdUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
	b=liPVqk1F9Zm6mjqbUO9j+U5sqrzkRd7mlmi/6vpIPxGbuhcsDvN36bGUMWDmJIknRVEy
	 hhQEWZwkW3v19SaUjcMxcVb8zgcXyqhAmnsed+cOoo5KA+P6XvYXJ/iYwDC6qjebuvN8t
	 NCM/bqA7opuj/jvxyGostPd7XY4Fu6S7WwGe+b2kJID9viHOab4pcx6yex2hKTmmDKDre
	 SUP7Y4VdWQIcAK8XSZovbFkDUT2zSpTkQzv8dNtrFutDx+gwUMpQstze3nqg9QPTiy28a
	 su44uLDqmVLe/vOjbqse1LuQvthWtnDQOXsZDFPueXxUthUUcDZgP7v5sDvNo1mqqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gibCaRab;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2515606A329
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 23:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2515606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gibCaRab
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so264920a12.1
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 15:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797204267; x=1797809067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
        b=gibCaRabDnIsK7XXsmKl2UNvL/q3flqkSPn6c6w4yeH1P8dhh7rsDbBMCg01CTnK7O
         PsD8ErDpPX7jDpaafFc5PN+o484b1m71YeSn1NEy/nVRkLhEB6O3mIsSRi+Yskk56j3G
         MiFtToQDU3TqlFQCrCoHir8NosONMeksi3R09j/cIjai6dZivBkSlAScnytqbg/rgT7b
         FUUlTNSA0So8fsu5OZpAVf9zHaxtsuVbr0rcrPrqR2iO5vxO+9u6S5v4EK3S28WuCcvW
         4mU/EVVdy3fnwZv5sSUhRsmXPPIELYRruhJr30cvZ569kkxt5ww4S8kiqnv8YEQZhUH6
         kVxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204267; x=1797809067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDTIS++HscfWc6toIwXTrasaNWgLEhHDuC97e2OYWLI=;
        b=KtXTdviafZ9QIGyk8lKvuJOHC9d766MNc3X26VTZvNhOJYCoXcIUfHx5c0ls6FZHPG
         iLNKjwtLXiQr8EZgWDJcwIFqGHc3ep862I5WGyLqMsvurChTCVuAFQSPjVTgZt/h25Am
         bK0C6H6rgmua8eHAmqf+GXGnJXnBMjXJ2HmYRcSbMkEJeOrIdlpRIMTOYbWdNe668a1q
         7R0jp4VysFZ/A6m/ih0Gi0ZRC8vx0VfJr73bLAvXf0s5QX7vAc4Z6PKfoEGi35COEC+F
         H03HshdSU2ZDGnuMih0+2nKddJR5+WZI4P+Oc9F7tbab2pWJooOO+S/QpcztfJzcy0VI
         AiOg==
X-Forwarded-Encrypted: i=1; AL+hErHHYDRzvXeTVg2uXG99jAV7s6pxfh8MThRgIM1u+0MCHeUj5FY6fWx7JbJ3jL8gmdaORDBscGjCWpdqaNYafQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8nLwo0QMmqXGEtVEUtGj9MzJSRNbLQrAPQD46DzJRink8Z7E04
	cz/Uy8VKtoV+5toOv2MhKPxdMQzLrY8hFEvrpZZTqojmCym2yblA1H6QleUuWXSVWW0=
X-Gm-Gg: AZFdTZcpTys1vOG53SBhKqEtX3Oaq4SHn2LB8KunZIL5n6zVdQoWGOUKkDRgr0mdb64
	JkWpky/aJoR4sQIPnLvRS49q6v1IkIXqeXDP5C94/qFPax3StiO6XePrEZlA7Ho7sBwQvfmmh6e
	STasA0xkfAHPJvrMuaDZIiGSHL0b7/o+kckKnce5sIdX0hGUR/AXhPglStku7/qO/Lwlgft4Z57
	g7cMmhxoOBwAez30qLK5aQY/mbHdQIkU4Qi7pjHXuX9KSgUz6voh4H2AMN336beDNw99yFdkMqX
	XhFOtr2g1lEM/u9/CD4UbGlO1JFvM8iIR6QEbSUZzHeHOryprFZfPCRx61nlQx+AYHBW9v6rf+l
	qWAyrKw2WzIV7hKtG7RZ5ZxiVyQ6I0L2O8ib6NzetU+JWRMHV4q3Whe4fi8fMB1Emhl7B4moy1y
	NrW4hCobKMtEI3p6gBh1IVFM9zWGqeBDKDbBhhnsKFSAgdQYbt3lkd+h6dADnqUWn+Ac6ZCJkki
	zg7HiuayZ2EpYFiflB9gcUmFVkfI/4kzjVLDF1KDe8IL5XHfIMdbKgVhMlUAr8mzOH6QdtrUk7r
	2IoS36sKMEncV5zd3LS1PDSwRSKBCCib443YBiRovr/psr9cCJlZo/hO7NWuvmS517LWKDwY08R
	CgQpmGdrfYOucKw==
X-Received: by 2002:a05:6a21:ed0d:b0:3de:7add:653f with SMTP id adf61e73a8af0-422f4677ecfmr3299225637.44.1797204266981;
        Sun, 13 Dec 2026 15:24:26 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe37e2sm1620674a12.17.2026.12.13.15.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:24:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:24:23 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Dan Callaghan <dan.callaghan@morsemicro.com>, 
	Arien Judge <arien.judge@morsemicro.com>, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] wifi: mm81x: init rate control before
 ieee80211_register_hw()
Message-ID: <r4cr54ekpt7pgua57dtiiipk7n2tfhfea2n2c42h3hevchm4fc@wayk75z6caaw>
References: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212150544.3853904-1-yuanfuxie@stu.pku.edu.cn>

> Cc: stable@vger.kernel.org

This is not critical, please don't Cc stable.

lachlan
