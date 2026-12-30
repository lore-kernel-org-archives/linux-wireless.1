Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626534;
	b=C8KymqeqGgDc3QJfxafO/stKVgqVe3pA18wxsfsx2ep8UF+RuADv9yjE+QokTBuObU/0
	 XoYciDQwpq1extK2gRstIt8TlAX8Pkp8wQrtq1nvoRLD/RzcsSJZ6wvpUfsPMQlLS7nPA
	 p4FYIgVX3M9JmV0JYtp9VjFsfAVE7pJAKm4ht9twBM4HR1C2P0yyJHvgH/glzZcWyiabM
	 gySrsaigbzywlfZNjfRkQVaHzxwqLo05qrKPXNrFk3YUbuLi0CWARZEdSjWXGVvI9rBZU
	 qpnRZQPrNBzxNENXNxnTULDwy4MPbAqjrVT0vUFd7TilkgNxG4gR3P1Z1monVXJt5pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626534;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0ydKSXUHr96ucqBqrEc5yq1IDqY4+nGnK+HkK/Y8CbU=;
	b=Fk8qJLfUheA57nGHerPxfNCKQ8w0GSPOgYz7rB0+tteRdtefE5UdXyUJDTUT79SkUOpJ
	 8nSVvMps7hkUgjDnp7AGEjBntJCkx6rB0GtoJ4i/uMNAGK6mSO6/sapWN5GxAHD7c3xpP
	 0Q4vtbRfYKOozPeus+ecV2JceKyN1KdM+NpcJHbQta1Gnr66MSez7xL3iKmScjD1L/6+M
	 9k3GTkJTWEcVY/61wCZnzWJ0R4kCSInkaVbbUgaDmJV35pFNQcAaO7EDBOIRt92waLAUk
	 BhzXiwTlbCVx+XuMg6Z9TZxF46EssRiOwnUzn8M6Z2I/salYlOx35SGvvM0vBi7nj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CUpXHw2j;
	arc=none smtp.remote-ip=95.215.58.201
Received: from out-201.mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E73606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CUpXHw2j
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m4/kDHeKS0CcWYvJrPAbhOQlkoqKof3U1BjNopYefS4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798626531; v=1; x=1799231331;
 b=CUpXHw2jCNnfWQTTD+cKRxcouBpDyiFJmPam4AZ4UYaKNhmXJGSIbRv2YYN7PPBFQUgO5EP4
 URlVlEWE19vnQoysys51QIPQulNJZD8KSmFk7giNXDXWFm/REbKKA/bBe3mw9ztX6JV2iaOWhZd
 ecjU4dNfA6drxqkki3Vc9afg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b33a25eb94311730;
	Wed, 30 Dec 2026 10:28:51 +0000
X-Mizu-Trace-ID: b33a25eb94311730
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:28:46 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org,
 Abdelmalek AMIR HASSEN <abdelmalek.amirhassen@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: abdelmalek.amirhassen@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_88?=
 =?US-ASCII?Q?22ce=3A_disable_PCIe_completion_timeout?=
In-Reply-To: <20261229143606.30022-1-abdelmalek.amirhassen@gmail.com>
References: <20261229143606.30022-1-abdelmalek.amirhassen@gmail.com>
Message-ID: <B1681D09-C553-4E77-B410-0E7C29DACBE0@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Abdelmalek,

Thanks for tracking this down. A couple of comments below.

On December 29, 2026 3:36:06 PM GMT+01:00, Abdelmalek AMIR HASSEN
<abdelmalek.amirhassen@gmail.com> wrote:

> On a Lenovo V15 G4 IRU (Intel i5-13420H) the RX DMA engine of RTL8822CE
> gets stuck within seconds once the platform enters its deepest idle
> state.

Which PCI ID does your Lenovo have? Both 0xc822 and 0xc82f use
rtw8822c_hw_spec, so with this change we try to disable the timeout
for both regardless of the host. Do we know if this affects RTL8822CE
in general or only certain platforms?

[ ... ]

Also shorten the commit message. There is no need for it to be this long.

> +     /* Disable 8821ce/8822ce completion timeout by default */
> +     if (chip->id == RTW_CHIP_TYPE_8821C ||
> +         chip->id == RTW_CHIP_TYPE_8822C) {

One small nit. Since the condition already lists both chips, maybe use
the comment to explain what goes wrong instead, e.g.

        /* Avoid RX stalls seen with PCIe completion timeouts. */

Best regards,
Luka Gejak
