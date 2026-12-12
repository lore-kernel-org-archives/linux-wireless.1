Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086376;
	b=wU2l8R+XKrb5Bh8QWNXAEjBB5VBr0D2DbazyXbTLGtpOCEBMNqQmYD87f1wPQ/lBLl9F
	 79rkDnPyEza+RrWd+tiRGTUpaOsX+Ra/GwfVwOILmigcWCeBG89Z8ABpMzz+LqdYKg8F7
	 C5JWpIXAQd1yU8nJTKFZSrG7j4TIuBqEYXTA4Y0B1+fOe9QOg/1h3UMbpsVCWFr11MvQK
	 dDxBTl+g+eDeVBuETD6Wzmm5ex7O1otF121n94730zjNsw+/sy0kbVhk0G2hwivJikhTY
	 iXxJgwqQcww9QG6TOnI3Yv+/Rne6mXLpvJA8LAzmCX5Zt8cnUsaeYM/gcoxeWfQTwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UNxDTis/3Jg6AiOAZBOBSVLU1DbCAfHd0T6g1IszS2Y=;
	b=jCxOEgd9kc7kkE/9l+Yl2jdP9jXz3Qs6tAkA2eQzhSPccKE2Hi9cPSov4c0dooBp2L6O
	 4SlWm05h+noKc6dJLwpdOqfiKCO3IByAS7NLf4Hx5sZ2Uk1WaWSGZIjKFpzALkD28JHZK
	 Tj3fqXSKtR4CzkqdJm/mR5xWh4OnarVNLkQClyg0JcblxrvJ67kcmTER0+8kuM4Nwh3eg
	 jTZsp6npuLbnjnHz1xh4sv5x+09/SeQq8R57MUJ0Y+p7F0C9qmCQxt9CBGn7Y5b//PNP3
	 FVay5EWsb9bjSymwct3FXhpZEB12o/8UevmMgSGqYrfNeoI3xQ9K7Y2Ni1IuuDNoKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjXwoXbU;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21A9606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 14:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjXwoXbU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso1961605eec.0
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 06:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086375; x=1797691175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNxDTis/3Jg6AiOAZBOBSVLU1DbCAfHd0T6g1IszS2Y=;
        b=FjXwoXbUvV+1sNCKcl9s4XNwe7YvxzPEAS0jgcirEMSEzT5T5nPgdGrDz6E6kfvM8O
         aHxwsFKeqLiUnMEk2KBtCJ7PNFq29x7pKpySsGAZOTcb0vb/2/AyMBXHFM9YJ00JaFj3
         p1Te34tKp0SeO3PwCXe3XKZeirDV9UUFrBTHx3yskhNzW1cAjFMNabvaEz9/sJhSulCQ
         m8JIIUs1aBX00cEb9R+GY8nUek9mSt7Erwiqiw+nTcHmWEoarP3qV0LIkcaNaftz5OAJ
         JwTaCZoc5p9pWYhUQPiLylMS8BF7q0y8qoz0ajOsnZgEUkK+ZUZVl6lys43UdJOqmQjA
         SH8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086375; x=1797691175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNxDTis/3Jg6AiOAZBOBSVLU1DbCAfHd0T6g1IszS2Y=;
        b=0Ms1llzzhPM9P7eeZv3PVO/rcG5BbkIIWvQT5My1FjmR/QihYxlM8edcf8aUxKe1NW
         v+tGe8KMFeYIVIqbccn33AqMxYSzQmWIZcDZPT6PCbJLB3AvLniLTikdPNWd4KTsbtY/
         5DsEuccBMZHL8nRYopeh/mCrUguLzOw6iLOYdcKsgqmArCJ575k0S1r5aBGNKQEBuWTl
         /RxDdrJA6FWbFTHRwLHeZv8j472S1me9By1M02mSeCT2S+xRUZGnCJX/9lAE91Z1ywbp
         L2DT1jOkHLOIXcuLejmZAWWIJXrYsoB0pxX+YYjTJKCv7KrwfYPwJ3BFe/KrlGGns6CF
         Mibg==
X-Gm-Message-State: AB4q+uFyDAGTSvynUnYfOWvMk6ZvyFoHNDAClDb6K7ovLJU/CQuu4lHn
	J51tNelxwbYc4vmc/cgiICztbM6093hBIb/o591IJk8ltKZdz7FFDK19
X-Gm-Gg: AZFdTZcuo1DarTirwXuSyTWLmphSQoyxCjAFRExR1OTa9SVLzlXUlHlUdo3/2yJxiL5
	XQMG6bZ9oU5RtpCd+7XFiPr+cqh2kv7lPAkp6dJnpSA/cazJB4nunpB4eDrUIL0Zxj7RCnGxl3/
	h03FvYS57E+3fQf2zz8bsio9ZwS+RlrWMBSEhIJIOqGJa8zQ+7Ct7PS8TSimer+34l0plbO2BIy
	8q7/pdX+aEhn82Pv+NBRoaIJ65FVWuIeGfkbxH93cdcRwHHezGEn+j5euITC91rWQq0UJqe/f17
	ZD/2pWnUbK40graIluYPQwAEBGFbfdWOr1SvCriQvVnpxBDq3U/JcrbWbqMvOpgLNl2/dNgs4cB
	scHEg2+GtBEEO/o+A2MjwcYgnpaVQSv3GsLZlBQ9rhQ3bI0hsxAEsR/f2rn2kesSror4l8+hyff
	R9RcFUSMmeG9Fp8ewwqDKw2HBUu4DqD3fNOuNhVGA7ZEBIOfmorx6j4lED+VkpTNQH4K7zZgzf8
	goW6OHKl7G8XMgF9P8qDVUdx8gxHe+O5tOBBJkhTi/QcmNMWWgi4ciLB1zNF7wqqVXGtJa2yeje
	OJyfoSFziuWHphlIp0k9cjhZXgsL1mT99/KLamsM0LrkWHZQEXYY7oz6KJuQZmGYq8qj/Sw5Vhv
	+QVXREKrOah29iS2ovTY0lkhJ
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr1283418eec.10.1797086374696;
        Sat, 12 Dec 2026 06:39:34 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:8c19:41af:a7dc:2265])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm7718257eec.9.2026.12.12.06.39.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 06:39:34 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: Christian Lamparter <chunkeey@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: p54: bound Longbow calibration copies in p54_scan()
Date: Sat, 12 Dec 2026 11:39:30 -0300
Message-Id: <20261212143930.59775-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <5d9ec49c-ed82-4119-9e5f-501662db7b1a@gmail.com>
References: <20261211125213.14026-1-joasantonio108@gmail.com> <5d9ec49c-ed82-4119-9e5f-501662db7b1a@gmail.com>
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

Hi Christian,

On 12/11/26 7:36 PM, Christian Lamparter wrote:
> How did you get 226? Is this based on p54_scan_body_longbow's
> struct p54_pa_curve_data_sample_longbow curve_data[8]? with the __le16 added
> fro the frequency?

Yes, 2 + 8 * 28. That was my mistake: I took the size from the struct
and missed that the shipped Longbow EEPROM uses 238 byte entries that
also fill unkn[6]. v1 would have refused that EEPROM, so thanks for
catching it.

> so rather than erroring out in p54_scan... Maybe change the eeprom parser to "say no"
> when a bad eeprom tries to sneak in different entry_sizes or payload_length, offset values
> for the longbow curve_data and power_limits than what is shipped inside the p54spi_eeprom.h
> and let the spill happen as before? This will cause less breakage.

Agreed, I'll send a v2 that does that: on Longbow, p54_parse_eeprom()
only accepts 26 byte power limit entries and 238 byte curve entries
with no offset, and p54_scan() stays as it is. The payload length is
already tied to entries * entry_size + offset by p54_convert_db().

One thing I noticed while looking at it again: the copies start after
the __le16 frequency but still use the full entry_size, so with the
shipped layout they write 24 + 2 and 236 + 2 bytes. The 2 extra bytes
are the frequency of the next entry (or 2 bytes past the table for
the last channel) and get overwritten by the RSSI data right after
the body. With entry_size - sizeof(__le16) both copies would fit
exactly. I left that alone in v2 to keep the behaviour unchanged, but
I can send it as a separate patch if you think it is worth it.

Thanks,
Joas
