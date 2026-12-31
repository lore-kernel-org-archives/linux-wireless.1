Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730135;
	b=kRyaraO0hAVRY2NPZocjfu2qcxlHpyU5nhh2sUguCGv9j2rp/v5bbhLbD5CXRA/H5k4s
	 ltcgBCFTn+FaRQDA+3+u1bq7UOpB7MeFmVTzl7N3cwlAgIzy2q3jYEwHnZD6HaYiLqRav
	 LtkSYdLWzusXTMNRmQKQpWmRoyWHsSFNbYXDZFgXOk421DIYftKXEpoia8XRTEboC2ghC
	 RmDamiYxKff3kGYtH3I4TLyDqnXxhyPi9p42/99gECHobQir8gucs1WuXH+6Yhewu3SyK
	 fWdYxxEPJ2FYXBBwEIOU2cxfZNh6SAUDWeAiP+BzzHxALfk2qJLSWsXvWmUwr6a+2XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730135;
	h=Received:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=ubpOT8gRZQeTS4JAJsB+rKIctj5R82qfb0NEdDW4ThE=;
	b=m5gifAfpj8mKrxX87zD2uz/+KxeOjdxVg4Mg3QEQHVIntjmmMZkpXAXx8DMogjyjetLb
	 uf35oXxIe1k91FwQPjLbUd4uR0fnh9iUKVaGPw3Hbe0BqPBcHmwOhwFDmLQNDiBYl0o3Y
	 pm9EBipzlFDvOrgHgtg8Ye1v+oiyqgBxIF6a37JMTWLIwH7HCMv93UDWOIEnod6u6h2wz
	 pnAHVsa9zBbKd79K48+S7QztpZDW4YuRu0j5VtwFyNZe876in9ciCxjwaPVPX3NvBA26C
	 +2m1NH/w8fSa37nzEQKx6C3fgIS65NeGYfWuF8vrIVRkAgTnq9CWMys2U6KwGyuHW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhBnF8y1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356C4606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 15:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhBnF8y1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E221F000C4;
	Thu, 31 Dec 2026 15:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730134;
	bh=ubpOT8gRZQeTS4JAJsB+rKIctj5R82qfb0NEdDW4ThE=;
	h=Date:From:To:Subject;
	b=AhBnF8y1dbu4WqeSHP7jhIbQmU60RLaEz9DwQ62rtzIP8Zzx7CcsK4G+i63CVljg6
	 Bqsp4K4FiqbgKDrBUsHQkSpaSfRxR0kJYAQv9qTgie8hD5f1boJ0ucUQSsaSV7nvkA
	 SMYBHaExrzWGft/oFSDFsaiUqB+0yaf10R3Eo/8oRyZaISgGLRnsoxbnHIYh4CeQVF
	 BK/nH4rZ0Kai9x9nvumUg3WVa1H0AWRk0sxqKTRu2uPXAefCYOe7f29teZbh3c1Bi8
	 eFbBOGgUs76Or8KM+/+o1ZtzskQ+pRE2kwWBALv2AgBWuBG/Qk3WWZgG3cKWxqD+I1
	 s9qUMH+PzJ/GA==
Received: by wens.tw (Postfix, from userid 1000)
	id 9CD1E5FF99; Thu, 31 Dec 2026 23:15:32 +0800 (CST)
Date: Thu, 31 Dec 2026 23:15:32 +0800
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, linux-wireless@vger.kernel.org
Subject: [ANN] wireless-regdb: master-2026-12-31
Message-ID: <azZxlAODSQKDaVKI@wens.tw>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

A new release of wireless-regdb (master-2026-12-31) is available at:

https://www.kernel.org/pub/software/network/wireless-regdb/wireless-regdb-2026.12.31.tar.xz

The short log of changes since the master-2026-09-03 release is below.

--

Ahmet Duran (1):
      wireless-regdb: Update regulatory reference link for Türkiye (TR)

Chen-Yu Tsai (4):
      wireless-regdb: Add ETSI as the DFS region for India (IN)
      wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
      wireless-regdb: Update regulatory info for Saudi Arabia (SA)
      wireless-regdb: update regulatory database based on preceding changes

Mohammed Abdullah Ali Al-Obaidi (1):
      wireless-regdb: add regulatory rules for Iraq (IQ)

Valeriy Kosikhin (1):
      wireless-regdb: Update sources for Russia (RU)

Valery Belousov (7):
      wireless-regdb: Update regulatory info for Belarus (BY)
      wireless-regdb: Update regulatory info for Kazakhstan (KZ)
      wireless-regdb: Allow channel 144 for Kazakhstan (KZ)
      wireless-regdb: Update 60 GHz rule for Ukraine (UA)
      wireless-regdb: Update regulatory info for Georgia (GE)
      wireless-regdb: Allow outdoor use of 2.4 GHz for Ukraine (UA)
      wireless-regdb: Allow 5725-5875 MHz short range devices for Georgia (GE)

Vitalii Zagorovskii (1):
      wireless-regdb: Apply the FR rules to French Polynesia (PF) and Wallis and Futuna (WF)
