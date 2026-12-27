Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798362720;
	b=JED2UUMarCytCpB8OB45jgEiZbtCE07El/Bnh29XeaZo2wNS7AkNHs7jjp4A3rOD4nUc
	 9BWdWUtO5ocuPbyd7wwV+WvH1opicQLomJyemkLoU8kf+CItdtS82i9joJcCIpeF8Nuc7
	 AmxS7sB82zZUb2YjLHKfAWG4cx81SBOy8pVesO/MqVyVD8Ehc20Lb12n6Iyte1NmZ6EXg
	 g0FItfp7MRy+E9XL/ol/CrxCH2ePQXWZnAEZnps2uOjKTTpGiMfw9FedFxiBihETgSki5
	 OJ6TR3/68ytLXec9XUwZUMKHucjp7JDAuMxQGx8PCsIrumCGz02RUXq098G4WZNbwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GL7tSysNozQ5WVUJGhuvNBc3XCCezCZI5XbDlc7D2gI=;
	b=y9CWSVUqL2IcdGt9ftsYikD9eM3IZBH1PxKPbBlG9Q0vqemgRuNhCEN6J2LjYtEcYZSi
	 giQuuVmTpuZJ+tXljrGGq1mvSGyQwwn267liY8sjEzzNIFU8TgoydwX+Tizt09WvKuE8p
	 nrLazlDnTIbX1ZgUjBrEHOp3dgOkTHpYKeusILjff8FfK+hxJzoHi5Ty1NWIxHtMFL2i9
	 W2lls6OqHhMorOt5c4cUuLXPnZa/KMfDVFN55Qa+B6XwP46k7FVCe6x9QB2W/yU32gN0R
	 WH0oBOhQW1mJo9jtgoW5qYRCcYyEt0U4KLtuxvdB0sJgMKOVq5xa/qTMTEJnwck3kdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faVH5xKI;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FC4606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 09:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faVH5xKI
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2420593f8f.3
        for <linux-wireless@vger.kernel.org>; Sun, 27 Dec 2026 01:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798362718; x=1798967518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GL7tSysNozQ5WVUJGhuvNBc3XCCezCZI5XbDlc7D2gI=;
        b=faVH5xKInRMmcLo4cj5YC6i9zLH4EwIkwZt8q/pxX6Cpn5MxiGoXHTy+/4Vo5w3I5n
         EV83tfK66zBtOHG/bWRxAxywaCS53iURbmKAt+pVzV+BQ+rZ1ePMNIm00NXmYcSbwkSe
         WYKa0HkvDq8AsmCtrr6Chu7avkXvWnyLvYOHW7OHi1D4SK8PWtK1x/sts66CLYZ7gWoD
         XUN90CGCcADSAFxh1oyWF8CTYxr0k6R+MpJloURohxDg4IE3kVkSFnYOGgk27RNovWYr
         OBB8/S/xbXL/OnepG5uF8SbSwe7JivBvG3W45Dj8ZTtc3UHGETUCmLQqOOeD2vuQq8G2
         Ikaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798362718; x=1798967518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GL7tSysNozQ5WVUJGhuvNBc3XCCezCZI5XbDlc7D2gI=;
        b=ndtJBSQwRYciwha56sdlaVRQq35FHwBE2LPeACf0BPhbd1qoXUALxa4BJyzcmeZoOe
         QUuLud5xpYktTlh5vzFtMf0Hn3xq3NEMUzAKEnWTNNNZxiBVcGxNxoum/JhFJstBnP8T
         lAF5hvwJnNC89OkFqMpYGn3lG4g6XVyngQGZ7sEDhzQ4nJuzK6zQDKTsMSwfPF/qVykk
         /5i1k9dWNhYYC85jUVHfSM/jcp+EYBJurc46zVDlhvUHQBvetbyNUni3u2yruGs6fv6t
         T6jhMWoIUvfC0j8e4wzGGNMf/oDe097kO/bzjT1Lq/ElfMl7Qx+PAwnDX+nb3PVKD1dt
         pf+w==
X-Forwarded-Encrypted: i=1; AL+hErHIiK2wa0aYK0QOw9WHUw8fhFlmn4UIZSjq8dWdIBHc92k4+IfvCkBaJOwkICdPCFhdNNafgKzdh52gd8F4+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxs+fqZ7Bs88C8uNYnR1Pnuy7kbYYKm5SBrsTOZSsdC07K+i4y
	46Ozb1SvpbBabAdVk07uenx3ryEBsupU5DLn449DTK5P9Ao+8yMQKDo=
X-Gm-Gg: AZFdTZcNQuIdyMhN3wVr3VeuPDGV1LC+8zDLNX03w3XswurVyBAXxsY6+N8yvCHh2x7
	9mvwJiZURBCtOWNce5dYYM2bOgHv2WrDGe37uGSY9rdP7QxJZ+LPx8tRKxjkMqlgWVELBnjg6Ix
	Q48qs31qkLUQUHbVJWyNlgtrkev3XMRjuoWJgVPBgzDPHzPK12cR9vrUOiPe4SriakPStLqBpnv
	6baeocsXWlMNxvXrzukAtBWK6juY1TmLVTXn38sT4Pc/76UDHa9FVRqJuSCzgu/0LqbLfxRN2U4
	HpEW35rbfBlY9n9aXzUuTrDQ/fyJBi6FQxBhAfYZ/8erZ84TV6KUFNCsIIxako/cjLudnp8WUGN
	i/hqlQ32a/oC1M7VsHTNVqTmaHkgjw6FUG7NiaIVd+BRhxcFnqc2uYMTgWcqM8lYHIAqJ11kMAo
	4CvbBXhZkHkP74uXMB09lCcQtGo0dymK6yJxGw5Jc4koQu68q4IJrlBQCpE8e8v2pOMpop+b0qU
	jhclGbTDmpvYkWmJEpsQ1zgoUG3qipLUtD87BsPyd9Z0TEb7xgcfLB7Yml58zS9tLEbWpSHjDoB
	nBjNIuMpvc93kaCIwQ6KiFdNmh6qGdiAD0v5ImUcV0vdOPji0MFEpUz2jjbquxasLgVthNQxWbG
	a7j8ZE7R4adzktVjLA40VxwUrq32+4zO74ijAlY+B3iQRHy+0onYVmL+qew1Tv6GtI6muSNJaQw
	5wJIIH/JczI5J+ObuTajqOUOBfLv0vdw==
X-Received: by 2002:a05:6000:2885:b0:4f1:5673:9c17 with SMTP id ffacd0b85a97d-4f156739e6dmr11353237f8f.19.1798362717880;
        Sun, 27 Dec 2026 01:11:57 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:7b2d:9712:18f2:9e9a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm50380706f8f.12.2026.12.27.01.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:11:57 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Gwanyoung An <agy0304@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH rtw-next] wifi: rtw88: usb: fix VO/VI TX failures on RTL8822BU in USB 3 mode
Date: Sun, 27 Dec 2026 10:11:15 +0100
Message-ID: <20261227091124.423887-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222213345.49155-1-agy0304@gmail.com>
References: <20261222213345.49155-1-agy0304@gmail.com>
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

I can reproduce this with a Cudy WU1300S (0bda:b812, firmware 30.20.0)
in USB 3 mode, and the patch fixes it.

Tested with rtw-next f5a117028015 built for kernel 7.4.0. 7.4 has no
ieee80211_iter_keys_atomic(), so I used ieee80211_iter_keys_rcu().

AP mode, channel 36, 80 MHz, 2 minutes of TCP TX to one station, 275 to
300 Mbit/s in the first minute, 5 EF pings per second. 0xfe5b was set
to 0 before each run:

                                  without           with
  run                             1        4        2       3
  failed VO/VI transfers          593      589      0       0
  failed transfers on endpoint 5  3        0        0       0
  lost EF pings, first minute     284/284  280/283  13/292  18/294

Pings after the first minute are not counted. The adapter gets hot by
then and TX stalls for seconds, with and without the patch.

The patch also fixes failed transfers on endpoint 5 (management frames
and H2C). Without it I got 25 of them in 20 minutes of bidirectional
traffic, and with the stock driver the AP then stopped working until I
replugged the adapter. With the patch I got none in 127 minutes of TX,
RX and bidirectional traffic (88 minutes in AP mode, 39 in station
mode).

Tested-by: Daniel Betz <dnlbtz@gmail.com> # RTL8822BU, 0bda:b812
