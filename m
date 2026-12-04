Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390631;
	b=C1bSl6kLzEV/yU1gLpexdkGJhhotBmgYWuOdFColAUruEK2B+f3l+jmZk+nxvaPvSqv+
	 pGj9Wh72qub8ZdnwNVrkN5USZ6G4NophBclTD5xURap7sRI+ZiJm+B7jo3UCo0LqIHZf7
	 QG/S7rkg3VIecLQigQFjcW6JzxSrwPepGQI1ipRCmPCj3Q8ZdwFQNoihPfmLc9C0w+N/v
	 jF+eEaCxSBGuzvTDlwtgKfpudEW3GeQwHvMtv9AogT35auT0HZW9zQPq/JRL037a3gBo5
	 dA1Oerg+zHkNXc+vYQicgKjg8rknCkjMfdyUJm/eydUU7RrYnLEaXqISNIIVvMg4AAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390631;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=L2DDdw/dsyndyB+S0jKMnRk9HB0IUq8cGKSmg3WJ9rE=;
	b=Aem9GvCEi/OCuAOeZpj8Qnvtok51w8Xds8BAa9wfxxap8FISwb1N7vGtfjobtmAtxKYH
	 WrjZuRQSqxCfKBvogxtNdFhZ5pSP0/yOzOc365Q7mbqvidZthoiTFCELgUYHI1VhB92ZB
	 Ebyh57obYpOiCYN+Y5xE6ORw67c/sK/zUZa70+QzrvGTfFD76Ftmry36AB9vkDeCVP8+e
	 0vPZ7JIzf6LT1PJwPfxk/NLhlEZIvf8b8CFeiN/Ok486qjHujex0OLra15XcDyTLmycjK
	 KN6jGfF5aFwWuqgv18TBo+JuXbC0AhkaJAjA+qmXnuNkaApAvleOTpef1WgYyyCM8ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MptSNkc5;
	arc=none smtp.remote-ip=91.218.175.61
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9996C606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 13:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9996C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MptSNkc5
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L2DDdw/dsyndyB+S0jKMnRk9HB0IUq8cGKSmg3WJ9rE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796390628; v=1; x=1796995428;
 b=MptSNkc5pkG0YEyByi4B2ZfQtIAtb867tuBgdwOPZ0aUd/aYry1SjTElTaOON7/lQMAn5rAU
 F3ZulGDV+o/54YE0LAg1/6Jz3HA3JHLRrMdas+yaAQI5BQyjjRI1qatgorIiYgnQ3nKH6sor7Sd
 mp1cI4yQrsnPevyKhrVo9hPM=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id afa487b42c59b9bd;
	Fri, 04 Dec 2026 13:23:48 +0000
X-Mizu-Trace-ID: afa487b42c59b9bd
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 13:23:18 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <ee8f7e8668ebba29d5ba6d7800da44648e58b796@linux.dev>
TLS-Required: No
Subject: Re: [PATCH] wifi: rtw88: Free the H2C skb if PCI TX fails
To: "Wanhui Fu" <fuwh1120@163.com>, pkshih@realtek.com, yhchuang@realtek.com,
 sgruszka@redhat.com, kvalo@kernel.org, briannorris@chromium.org
Cc: linux-wireless@vger.kernel.org, "Wanhui Fu" <fuwh1120@163.com>
In-Reply-To: <20261204094437.1656649-1-fuwh1120@163.com>
References: <20261204094437.1656649-1-fuwh1120@163.com>

Hi Wanhui,

patches for rtw next should use [PATCH rtw-next] instead of plain [PATCH]=
.

December 4, 2026 at 10:44 AM, "Wanhui Fu" <fuwh1120@163.com> wrote:
>=20
>=20rtw_tx_write_data_h2c_get() allocates an skb before calling
> rtw_pci_tx_write_data(). If the ring is full or the mapping
> fails, rtw_pci_tx_write_data() returns without queuing the
> skb, causing a memory leak.
>=20
>=20Free the skb if rtw_pci_tx_write_data() fails.
>=20
>=20Found it by self-developed static analysis tool and compile-
> test passed.
>=20
>=20Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")

This should cc stable in my opinion.

> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---

Either way it looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
