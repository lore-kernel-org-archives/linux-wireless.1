Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624713;
	b=jqWoemsKl3LPLruRFnEwbLsVot8Br8RltJPzupw4iEuuzj18okYQ6aD/ERR3NwLkEYVI
	 gZYXJEimSNthxpM7TRSYsrXiGHhZbdpIFder4SDISrTAiR8Y85n7ohyO3MfVcPRFlAiUu
	 e1SPTK1Q6The/u18EB/ZuuwyYGMdPD8One864AOfyBKkRaeci9iMa+a45qvvC4qP+jz0d
	 075llu12YmqWTedjHYpEbEVlOLWZssxBFk6UTZJTYvkEKvpBdHMfD2+Vods/0GQkUCiuT
	 dqKz7PBPJ3xFMf2FO5TFGFEl7/4loteDnyKy+5x6rS8pKbg6Kfuid1eB+4VayE8VU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624713;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Ue8wAQvg4VZgPF3KY22LdaZ+6rL8bXldRDok946ID0M=;
	b=sgnsZmvZ5zxkJ+F+PHf+rpXQ1LW+V436lyvjufZzhpqzFse46yNs5g8KtoTEy8tM2Nu/
	 VpXiicGD1inDwbqrhEtGp3mORycC/5LaSf0jRmpKpJD13Q0N4zhIyaFK1v+0bFq3nInkS
	 476ZvyzkxwCsnpBYuLfsu3hNEV2nF+iG2/wAz9KrMbN05zudsVewLZ1SevwmYkMx0fY6x
	 IlwF/uXFCv8gTLgjRh/BhfbSJsR8dkPOSCGSKhkjYdU4j527VclcMRZcKQURUp9IIWbJJ
	 0SUROxUhV0HVRt2I4synKjMEw+uQPFbOAxfOXHQ0z6yTTQ2CKN/2wLlsyFcrTIpMAIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S8P03ynV;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CADE606A32E
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 20:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CADE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S8P03ynV
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1123661a91.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:11:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624712; x=1798229512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ue8wAQvg4VZgPF3KY22LdaZ+6rL8bXldRDok946ID0M=;
        b=B1+0dQKpH6zGXW6VVo7UiouYwHQomqsXklt4g7NJQvroU9PQGkYxvOybNq9iBbl6gH
         RZeX9Be3xQ+6gk82OL+gMVdcPawDq5rBHTsbzsB3PvNsgx/V+8IRkl8RLVDA0PvyFmqv
         CtWgrP8DhQbYGpCdWc441KjM+7UPU0HNeVxzBmSdA9rck6SkNkwl38/l10fJUJB2xVZl
         392gjhrM+L3nlyL6OJjJGyha6jyAOBtdgs+fpVyiZMOB4OIG0l27uTULvT8rm3sRjIkO
         4fvJjiY1fBD0Y8EhGrULuLCGihvzoW/sgdZIQNsJJTtPfL3VkNIOxO6JYHbO60yXbWbq
         Sxhg==
X-Gm-Message-State: AB4q+uFU+aO7BYhXtNAdtc4b64gwXl4Kx/GG+nMyRmr0rDXXU9OA1RRg
	IbyCQ9cWF4sX7TIhwKNDAOb30/qr0uRCe/kgUaczu0lG9CkyRY68sWpuRUpfhKlSXFalcQezwiZ
	8ROYu+lfPsmWpeejuwOkZqByj/8NkVSTRVxqZ+F0Yck7TnYxIc974pbEfvPazCLt5btciqqEPPI
	mq2anc7iwMBi5ctXh8kQ+C6BNFxh3hjzYjqxMabPY8vmJviXNEADr7RMgrG7eAyllfM+x6Tiqcr
	oi0LIeY5ole7XHnBjiZg/c3B9MA
X-Gm-Gg: AZFdTZe/jm0CNWyUoc8X4AGrj0z1wP3IbrzypHJzVboQixcS6t1JilB5fP9NAk7/hqf
	INX3uElcWxGnUaIZG+hahSYRt+iqwSQgBzr2fj8zwL8JFxpDt4aXhhHPFCAdqx+aExiFf/abk6p
	Mm8Laj/8VfxCuqhOGErIa3xVUnnWtCs99PiUtu+qusi7e2ofTFSY5z8dsARAuQowSLr2w7r9sgG
	q/wr/U0wJFDzrDUhOAZNejxp17tLbTfj8JiIgU+bbQgAj+BUTK7TFvTWSnCTg+ZI+sDeSPdSjGT
	miPtVPIW6AtjxIiGqULWMWCw78gBohSRIz+glF5hBVoZuAKzKFrh7lAu8GOLW7MM0a9MEtgougA
	QrMiLT8ePszLqAuywG+4URN4P72AYPxZXg9PD8AI4NNiUVQu8l5ZZvaXjKYGW25exT09FFJIju0
	fZzL64YYboOqpM/6YnEqMZcMZgjjmDDBViBFY9f8vVYyUm0yjRu28E
X-Received: by 2002:a17:90b:2e4f:b0:3b9:90e1:f4e9 with SMTP id 98e67ed59e1d1-3b990e2094cmr2828294a91.27.1797624712421;
        Fri, 18 Dec 2026 12:11:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c53f49dsm728482a91.3.2026.12.18.12.11.50
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:11:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212d968d19so42673436d6.3
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 12:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624710; x=1798229510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ue8wAQvg4VZgPF3KY22LdaZ+6rL8bXldRDok946ID0M=;
        b=S8P03ynVMy4X3O3Wz7LHkCNzPgSngC+nzcXSE/DGVnTXMMNFYrJTn9D2muMAJ3yLzi
         wxfhilueicC1O1U3+TDuVDrDD9fJ5TO4fVPfCxMmd7c40yrTttvSCnJVxFch+LbBidPy
         JZXwY9PXDhTKtZm3uS9g9EyUQ74IDS7XHBj5Q=
X-Received: by 2002:a05:6214:5296:b0:921:7f60:d54f with SMTP id 6a1803df08f44-924533670a0mr115707356d6.25.1797624709681;
        Fri, 18 Dec 2026 12:11:49 -0800 (PST)
X-Received: by 2002:a05:6214:5296:b0:921:7f60:d54f with SMTP id 6a1803df08f44-924533670a0mr115706776d6.25.1797624709125;
        Fri, 18 Dec 2026 12:11:49 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm76259146d6.3.2026.12.18.12.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:11:48 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: fix allmulti fallback when mcast_list is rejected
Date: Fri, 18 Dec 2026 21:11:45 +0100
Message-ID: <20261218201145.2228615-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127150422.64483-1-tkdkei@outlook.jp>
References: <20261127150422.64483-1-tkdkei@outlook.jp>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 27 Nov 2026 15:04:26 +0000, Keisuke Tsukuda wrote:
> Keep the original count for the fallback decision. A rejected empty
> list still leaves allmulti unchanged.

[...]

> Fixes: cf2b448852ab ("staging: brcm80211: add fullmac driver")
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/core.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

This is a long-standing issue rather than a current-cycle regression, so it
should go through wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
