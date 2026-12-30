Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610854;
	b=O0d8R3ozcnB6XlnDZ7RvHUxIie+aQQHw778gjrzOiIhFrZ9/k5NrsAFo6y5YZvtVQ3H/
	 J6dJwtgppvILfRvylHMYdDwBpy48Uj0VTd/sGaGHr+KK6dGUGUQgFvUixsYCMo3h7T0Ma
	 BxqcCusDB8+k0+Hq7iuFV1A7dmO4f9MNZfj50Ptfgl/4g4k3wpZ8A9Oofs/dCYLTLoPLj
	 W1ACe6zbGRnVzzB8ZLKgGR+swr6LUEv9TR2yprU8CS3oFkuk6Uj/aL0pKWJX1nQoY6eHY
	 MxWJRLgWRo7wXmCnhfoJPQ1S4ayYIfAEHWGYqtnHeTUktTIIXydS+QPPIstjyau+PlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610854;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=EdEBt/Fxrv1vYiwHEz4QH3cy6t48pmg7xGN8OEcIOJM=;
	b=1o5nkodT9qagl7EkHhc5V3Xa65WLdnw8buxg0vC++dHN4gT6JTBD43lYubB9BaAJfe7s
	 cZDvj5SmIaOgpuIkEfF8Pl6onIp7aW3HY2oQgldvcG+jMnZdu2ce1zkMyP15udUnxiepU
	 IDvKzihvkKw6N9/Ate9FMg/RdhLbMlzIkbz66c07KHCAMDHIRlRH6NUMCTgPn8YHGrC3E
	 xZj9gpuE50B1Urg5G122dCfp4OjxaLyWrmIoqsaoqAljcWLHIvq9iujhugiLGc5v02AqM
	 xkw9cipGpFehwAkNhagn2GpKO6tXsGHzLFmAtbuIo1Q+Xv27+mJ8JW61G+wUVDOOKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmdsXXxw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA0E606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 06:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmdsXXxw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84A11F000D9;
	Wed, 30 Dec 2026 06:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610854;
	bh=EdEBt/Fxrv1vYiwHEz4QH3cy6t48pmg7xGN8OEcIOJM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nmdsXXxwQRuN+2Pu/ODB29OxLrxJ9L+j9QXIHwhS85uxAczIWY8PqhIe1ep6SmnKy
	 kB9wU3ixdqiiUdad0NiMnsagO2vMi7YILkg/LrxlVaGMQhE71i5CVeyT8hYDWtTmiu
	 Y/DaHEvs4gxE8Po93483muod1JJEgEQn3P8xlsdd+wG4Ii27dx5YuEawlxgC8lI2Ll
	 l7Pbh/Oxlf6KBUSSpSTlCrUBGk+OdFRdqne6i631+pp0ypPoTpzUXr1b78uAlYLGPn
	 22p7qx77tcBrNo0vKAvzXre/5RXdJaamdurP2rN9UO+0lLwjb0B/16Pjh+uf46Ncwy
	 F8+dsmCqQbmDA==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id 201F05FBF5;
	Wed, 30 Dec 2026 14:07:31 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, Chen-Yu Tsai <wens@kernel.org>
Cc: Ankit Dange <ankitdange37@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>, 
 linux-wireless@vger.kernel.org
In-Reply-To: <20261214074916.1544409-1-wens@kernel.org>
References: <20261214074916.1544409-1-wens@kernel.org>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India
 (IN)
Message-Id: <179861085110.18832.232394260378114011.b4-ty@b4>
Date: Wed, 30 Dec 2026 14:07:31 +0800
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Mon, 14 Dec 2026 15:49:14 +0800, Chen-Yu Tsai wrote:
> TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) designate
> ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> conformance standard.
> 
> Set ETSI as the DFS region for India.
> 
> Also update the links to the reference material.
> 
> [...]

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Add ETSI as the DFS region for India (IN)
      https://git.kernel.org/wens/wireless-regdb/c/407da9f0582f

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

