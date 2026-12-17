Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496160;
	b=dAU0eVv0U4Aym2y2G4bwAd/lXz23dMmrYqThJrFf81Pm8tLCNZsTDRrJ/6KggTlv8v4a
	 FqHtBfXaetvwnDwKerShDwWXNqu5bhUj+FuktDOW1IgtuXLfcGgrS9ZU+zRsnJgOfP8P8
	 vzHqOwvDAHQw7Bi+UjNGYMx1W8jc0JoxIzw/aT814ccODZI3bs1RtBXbl3xb001YqkLq8
	 BW3HdG11JQoxDnaXSs3VPUeAJfZGaYBRWpNzu8yXSR1AHwt+P2I4zkf9vmDJ1Tc+mz8GL
	 0TvFzubFmXJto4d5HUEgcmi9MNCYJHGtRIL9+VOfbmaI+UqfRJbv9bnpDWOuEfB9dAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5azB6yogHg/Jl9UPExtj/9yQaHBJxVUV6vA8hv8EXk=;
	b=GwCYa/S0FB6ezBKHuz8Zp3ltshBBvLsWTh5CCn8yXMX53/95OdyrYinnsFGbu0AQhPX5
	 mrhAptfYD9kMEtVN4Nj7AM+L/6gVEXdkhXuno4PPS7IfnpDyA71Oa/OOEwbQziVZICb+s
	 7TpzWipIlV4HSvWrqakLKnJOaK3isRbX2PptwHZWi8Et9JQAfipC4w1TU2xd6Lr7KgXNO
	 98hVFCXNJuwI/8ynGqORXxwVOXYdW6fhux02uifHVvZla5WgAufVWsXYsY4jVYzB8lbAz
	 oXOMviEP+FwF8ivFb2oim6mhOXkk3JxJF7FGsdBVWiWUYEm3UNViNgB6m7f5ly/IWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNqFv3fs;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEC8606A329
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 08:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEC8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNqFv3fs
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so760287eec.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 00:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496159; x=1798100959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5azB6yogHg/Jl9UPExtj/9yQaHBJxVUV6vA8hv8EXk=;
        b=FNqFv3fsLXnaRNZCaeXy/cP3gv5c2JFSm2O3AyYlrkT9k1rYPysDSiD48eIEyzxews
         /jSUwmflQtk4PFw2o/wm6Af4CM+hoRXqrJW2y261Xg0EvXbhPW/RWc/63Rl1f+lTySVa
         1oY77/5VOkbXW7dZ9maCykZOdNKWPHGib+LfoaqCR+fxuQwtnELHtFWBY40860YcZQPd
         XxgkNtmgFZFtnXhCPQPtfqi7iTogtJhmihlVQR2yiuiqDm3VVaaHLd3tty9iXDIwkWkJ
         vysFa6IZU2gaGW1RLZPEcuCDTCIqvdnpRgQqXpYqJGRdcKAwfv+ATOotRjmjwdEysE6d
         gKfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496159; x=1798100959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5azB6yogHg/Jl9UPExtj/9yQaHBJxVUV6vA8hv8EXk=;
        b=23qfxtYSKsIWLi6f+BQjPoZkSoUU4cufoHxmXrPC3Dz4bQM5/Q3rSm2sFya3UKQjkE
         fzirKTwLYMnVOej16b5/LptmCGz8G7GE/7oiCPvF0TSL/IkUuVnXMeijDU326PNtrOJQ
         ILo/KzD55rjqx3izd66Ju8hoFN/a0UdmXKzQR4rkrWlA+R8nSrcSyqmuAbVzSAhMgKUg
         Ty51lMlvOkAJ9RfJPJu6hxod9vlp3AqSdRDeoCuxNYBV9KVg+aXdeHjsfEIdLvcca/yK
         gxWGfUf0VKp/4vHHB8qpAUMZLfkLBn8C/URFHoQxb+LSHRPzBgJKiDh94aTuXF/eCDZu
         modg==
X-Forwarded-Encrypted: i=1; AL+hErHvMmW6YfPW65oQEYjFHOca+PhQ9jREauQMJmyP+Glef6B6+aRGDEMQ2cCwfTu4QHq5b3Zkbq/ArvxQwJTYoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ZzWpbB8uvK9ghleRqD/5APXHWkHhmL4n2I2Azpnn94c8wxzK
	i71N7u7L6L8CdRXPjEILYDjM/xIG7bFdGZj++DXPDdwIp370WRDlqDM5
X-Gm-Gg: AZFdTZe6m+ZZRd1ISlS3Hl0OJ4nSiDmEZBFZ7uLevdbMqPIhu5Wi54OuCBFgg+dgs9e
	c9tm6jiLazVBD8jY5iP/Ze/zkV9UfDteDnDQiVZOwOL2Oay4O1ecPpGyd1GTbN2b0fuhQwsMeJj
	p363n+Y1q4EOxgZA4Pb89kskJ2bBMlbgWrzdTPU4+c1QEbRDpz15CzMU810ypkdIQ1U0/in/Id8
	ZeuQETgIAC0rDKg+ZeW61kUUVDNQvr8DYBUEjtasPC4u7xa5DJ3zkJDFa4UhZs/438W1CyGfBA+
	81gntWpTp6xRMZMerJP8WSwWZNrtoFQo5Sk8gp4KTO7uoVb0vbnTwTID5jHA2Sx4tS/2PXUwl+X
	bg4M+kEI4/CdPJ2GOhRi90GkT0VTYqDqQRN66qUva2mAVC1/bJH3Qbf9uWWxD8qX6GBOHK3GSy7
	mAgj5ZE520TqVtyHUd3O8VWMWoBylUliFn5PB0Qyt8vdlkSffm55WyPf8HfPH2u6jy3INGGm8Kf
	sv0IDA7CzGCZkV+2QKXQel2Ppa2JZUCYMqgJrnYf1n5mjRujXOOUndhe9MU7pzVUh4mAiR/1xiO
	rGqvJ5JEXi2I4pvxkw2mheMHOHQ+VtMNaYYM+hV0iHgeUGvl/Senwb4S
X-Received: by 2002:a05:7300:2146:b0:386:c5b8:960b with SMTP id 5a478bee46e88-38a72651002mr1404312eec.17.1797496158536;
        Thu, 17 Dec 2026 00:29:18 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm20715632eec.8.2026.12.17.00.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:29:17 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH wireless-next] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 17 Dec 2026 00:29:11 -0800
Message-ID: <20261217082911.738777-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179725118007.1868.2352158413102084736.b4-review@b4>
References: <179725118007.1868.2352158413102084736.b4-review@b4>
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

On Mon, Dec 14, 2026 at 12:26:20PM +0000, Zhi-Jun You wrote:
> Can you put this inside mt76_npu_check_ppe?
> Both wed_check_ppe have the rx queue check inside the function.

Sure, I'll pass the RX queue to mt76_npu_check_ppe() and move the
check inside the function in v2 to match the WED helpers.
