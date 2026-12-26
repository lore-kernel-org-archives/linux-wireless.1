Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316595;
	b=lyMvmqvVsWoEEFae04xGzg7D2D+0DYWZjnlroPHetmfrZPmciS0KDuU/094utZsmcMLv
	 uGUgXerrH9hNLG/7AeLsRq5IQRX/xRxGu71QZG0wvS5MCJRYhF7fakMWUS7Cun5+mNT6u
	 ZCRY0+pQTTmeXRu12KoMtOAiMmgrYb9PFwnvKxy3SpR45HOghCooHf5OM0aIPK03i4x+d
	 OrqlP1bm2Yw1LiQqENZFDs9t1WcRlBTUnurdSMH+5m4aoztEIV6Kl4MeQhPVzRTWeGtv6
	 zASCz84IcPev0jc6lDmAUKIbtKcdUckB4Wref0m7yun2cgY+EY7zUQXuGNdB9ca2m0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
	b=nEXloHwnEGTyUNIeGT7hc+C7RTYAUCGSBcoQouwdVrQtX21uLLeTHLUABweCMHnMJUST
	 Gplo30cKEcJQkRrzSTe9o4BJYPKCpOWr4QDTN+ZFiPLr5TQVPQN7Bro3OmwTiB2KNsRYU
	 0a5AvdSRzoS0Ty69GMBaKl9A39vKXpddJilVXMVORywmgZhkKc9XpulANOHj/Qv6T9LNM
	 uRxSqnZlw7KQpjF6iQkqpPS69XBHPhtGU6cmZFkclX6Ob7xBLNzZ1ehnXsBfwWoYBnxYh
	 Al0M3nOonQAO2q3Ci5HwqPN1fkfOgepFnNzmGj1BSA6QJiSayypbHUiaw6WfU9uwesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HFpNutd5;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D66E606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D66E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HFpNutd5
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so614281966b.3
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316593; x=1798921393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=HFpNutd5K04crMJsjxTrB9grE0fKBxfuxQwT/AAEOhntxSCPUqxBdxpOuwV1bhUAoZ
         gG28zo6t5wt8pxYppszWTyBmezvPa8Nx++MeTEPzXBduf668flqIBXkoiAeTCgOWkDY8
         vPLh6rBn7rG905VFzTZVjoSEXziZwdsClGG7/BIg/1TIAj0gpi0kFG4B5QrYh5HwEOx0
         pi6mzyEb3HCKogznFQpdp2MFvfCAlDbDh3K9zXJuYFmKckwn62vJ13CFICwvrvAWwk19
         IsOJDmb1JiWjvWJGVyn8adyQxD2uZosf8jnbqlegZ6eN1H1xLUtDrJziNEAlD/lnVgE3
         HFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316593; x=1798921393;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=uQzNSUEewCk2Nk6OOW0eblfRLq7c9OmMw4fQOCHo0c19j7gbbrFY3XnmEZAryXJOVa
         fDvnTMn8CYWSHS+vH6N6UNNDAFqQMqIF1gyrxKAP2YfrwtUOWUAqj/P/Y/AUuPlr+g8k
         pqCG/qQLz+PgNq9oLq1XW9TSp5oytWdBLB3mkt+dcvAzW9ujZr5BunK14+rvG5yXMDRV
         eQGpasPTPN1ITuaXRSa9qe8YVNItQ0XeN89nb6n//ZmlsZjhwwz+nKVuREJAhlR5n5hE
         50MF2Z5La+4RFltmv8ONyBBKJGs+hmb5ZJM6dX2ZFHzmDQ0GAH0DJ+pZK3EBVGH22phb
         cJUQ==
X-Gm-Message-State: AB4q+uF/9nSz6nbvnxN5imosFBQe2M4f9eUvZdcUlOr8/lQqxrmP4OZX
	2K69KRATfoXbNwGVcm403mOhLt8xtQMIqgklwKBw+MTnywfh7RaPFJXJ7+DWpbGZJA==
X-Gm-Gg: AZFdTZfOT92AVUb+zNmDBZOaB5obEPsJp5XVIL1bCkdkdq68uF6jP2ZDrs3vA45hsuf
	9+0FuBfGwOYXWZZLG9iNVTVBJDzfodtHtUP6K7E2Lijd8xN+4jDgO0QHMKYndHJWIGJLy5vWl4o
	83y3gN3LmmdQhj+/eo2cZj0i9MdoTVsXd595X8JQo0LBfWsM1uC4YMFtavTkzs0po/RogkVLBKD
	BUF2uwlMWFU5ljFDSlyYiyFPCKWs9R+/UYCSesXXl2+0A8ZTiZlvDHe50BAeh+HYIWssr4JB6Km
	kNUM7i0TEFg0G3qWG+VBBKxWjvlDA9vNRa1QHdEzQXVJBbYCoewnilr4/CUeZIbpF3BWFpPlM4c
	9CrXOsQzRvnLO1YayaPKKRU8aQqaqngEv5wjbF080GHs6yCxvbONSEQ/YVnF6AyCf2ClEag2i3u
	1+bgaoDyQHz/+Oq9vSonQS99uYiGeo3z9Emz9oJubRR3qxvWokTCGOsspK5SUaLzGm6Y02mUm+f
	SFRK6ZiShqZq++im+owA9BEekaUQM+sANx8kc+3r70AOuPPBwi1jtVhiBDpGE9yYa5xQ2E17ba6
	XAJZ246jifBDK8nDtZ5YuBwTPSsPuwQL4Zi7vxPLSUGxU/ySQ4p4LDiwKcQxKeG1WvUk0Tz6CIt
	b/Bc+CHkCMfrmXeyw6Vv8drxS0TevlxiUmP4GBGcTPgLrA3meKX0Mrnh85PsDuUjB1VHAJQtZCk
	hVeEf0gi8Xn5dzihMlcYutKy3fw4RXy16K7InMNMGqRPbOm91ea4EZL1id8egezjR8RDV8RLzyw
	0lig36LriA0rPFvEMKHN4vAPFj02RJoZKbeR6iRnttCIcZIs5kJDHb6iR/ZjG57/i0eS/xBG3pO
	f6uEXhF378dUnYgsleVWxFW9dRP5wwb5v7sWw5PME7O4YI8oNOLu/EpYbseRM1ci+jnHSZjak6U
	=
X-Received: by 2002:a17:907:c21:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c59ea804db0mr929427266b.8.1798316593059;
        Sat, 26 Dec 2026 12:23:13 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm642302566b.7.2026.12.26.12.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:23:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:23:12 +0100
Message-ID: <20261224-03-1252276-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 13:21:32 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k announce some capabilities wrong: the number of streams [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius
