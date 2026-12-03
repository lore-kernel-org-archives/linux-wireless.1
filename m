Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289296;
	b=h6j1fYVef+8kND0NCEXzzsFDBxX46eb6A9zJ8+9uACwjWvfguuw510Jo3n3eiNej9zvV
	 BXgvNRQuY2IfNOn22UOrdR5SI61ZE1ZNofAnPxy4WMhR4FaxHFQydraEgr7km0FnWVEXi
	 +Q0EgezILpY0gM1GRZcTsEEPUA40D4TdLlARs0EpRH3zQQ1cywxuZG4FeSK7haUNBqFbu
	 kdQc26iVtubw1aUkTKO/kj1BANXbA8az4vQ794v3blfjSJNivSsoqrrgAjFEluCsSD9Mt
	 AznpEbaWJsfv2V9bKlKnWm8hYQayGmjk/mUc/AmsHOKBVS18YaiBlYufPiDSVRcOT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289296;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
	b=NFo1RDMnh1FeIWDTUEDuXnoL2D4tdxiOge254HjTcCdlKnQ7IgASR/VMppwHFcTPHyWb
	 9PEv6rAfFX5YtxaAD+KYW1kbkonWwxHuErRWRFA3TT3FGcG5y1Sn4LpYRC72D6R4rJWbC
	 DYWRrpJM4nPpK67dMnFL6gdRSCms3FZTfGK+nnYvEh2KjaIB+Nxc2/WF0so4w23mvtRnE
	 M+91PSTk3JicJaXOK60/b6FcJ8zoeVIPD0SCdQPtBZreUNdYsXu2lOdbpm3BfngMyC27R
	 1yJDkAFccvmJP37CnL2x5OgrU+6rykU2qlIk5A7CYbIbQ9i1YXt+LMlaFq3XvB/EjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Ee/P+83u";
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2BF606A339
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2BF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ee/P+83u
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso7171475a12.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:14:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289295; x=1796894095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
        b=PXag049zdSnELZUA1kZNuB1NEyQ4DpyAckvknMwNFwG3H92EfhmIUgbdMWjWIzuZ82
         UBOkYfG8TY6gVrD58NGS1ycsd++MzlOHMd9ZKZ2KDnuw7NPKGQgrmw2KEVCd8v+nuroy
         mDboM9sYmFB9a/phzFA5Uzu5TOn2wlBXmKIW8my7hqcslbgIe9RGso/rAXu/WxYxfV1b
         inCQg4YyJ4sNbFWxhqMj2o0Y4aUQWcEAj+Rzk2mWbfJbkrJBqdGhGpzBn112K+FizQ0i
         2XKafM8KTym9EIvAu+FVE8HLjF4hgBK4difOE/OuBqUbOHhyl8dTqPSwH3Sr9BXQYGE6
         IMIA==
X-Gm-Message-State: APuU4Z8orF0EGY7BQyAyuo2m0zP0UCfk7UYRwV3WLy+wyfW3jNddbuoZ
	deX83gQ+dy7EBWG/+9UpdMthd+QXoeAcDG9kA7HkSXdb/4g4ICvdxmh9Gr0W/b7JmnGSM3Lgtzr
	CLttVicGL75wsEJPxoaLqpgh6S1vozTb9fhek8fcH1H9zwrNKqpoPvNYVs3+fsEx09IzlCWy4FC
	k5dYIZP1SzDj+cQFPSrmT3W2xwh5sk2C/TVfSbYJVEuz1pK95g/OZoA6UvzaBQ5j/rKbUNQYwID
	t35INknDTbr/cQqPZ6aSXaa1Nlx
X-Gm-Gg: AZFdTZcPmNMb4o7JEhrm4i1Aqj6AYMRA8hUqKGpFJ9IDj+yhjWKwIg6dOYEl8rOwCjZ
	y1hV3NboRTXWfwjBYbg/biH/Umap/BHUWooRk9p/8m6tfB5mLNsaosyGEe/UvPT1Rx0pLInSqy5
	RBRyRoYHzeeRUY0O3WkNoNQve/jOYnR2qTenSoo3GPgrDZ+o1YXkcLt2ER5UDN2KMuaeEElsokT
	lEazTSJaB1MOnhqXaj1yQoHzSKLlp0Icq+GbzQVzQuG++bH+bsMEzfg0APuX3DeWfE9rZGXlciS
	Nd4ruI0uZvo3zVofGP9FWXeye/u1ctYa4hq04IVKLqUe+gJi0ArRJTx9IeO4wGLjBfK+cYocN9l
	gHw8m04OJsw3WX6Aw8rHrgjHPUtHvjB9zqDvjhEkryJ5fyzqljPeRHq07J3U6+Whe3EqU+t2y4U
	ZBalTwNsGcDVv6BUKXI88WAau2mIu3LnVl+bOGHZU=
X-Received: by 2002:a17:90b:3f0f:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b41c9080e7mr52351528a91.29.1796289294698;
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm1448735a91.7.2026.12.03.01.14.54
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d846fd50aso198866221cf.0
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289293; x=1796894093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
        b=Ee/P+83uizjhUzM2DwhQZQMVD0K3iBQH1GcJWOsoe+3aeu1P2Tc0BSygW0g3fktqyf
         cmOJbaK/+/b3wOpe/70HIXGIm9I5n0M4WLPDxnM5sHxLauHbjfBGO8eimbWOl2RQkW/g
         fHRyiX/WioR7lcjUUc5OTfqlN0ZTPgItvHs7Q=
X-Received: by 2002:a05:622a:549:b0:533:983b:e53f with SMTP id d75a77b69052e-55d76a5e027mr861701251cf.59.1796289293654;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
X-Received: by 2002:a05:622a:549:b0:533:983b:e53f with SMTP id d75a77b69052e-55d76a5e027mr861701071cf.59.1796289293241;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:51 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 01/11] wifi: brcmsmac: make d11.h self-contained
Date: Thu,  3 Dec 2026 10:14:36 +0100
Message-ID: <20261203091446.3360602-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-2-ragulbaby@gmail.com>
References: <20261127061147.506129-2-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:31 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> d11.h includes pub.h and dma.h, but it needs only the two DMA register
> layouts from dma.h for struct d11regs and nothing from pub.h. Move
> struct dma32diag and struct dma64regs into d11.h next to the register
> map that embeds them, and drop both includes.
>
> The TXFID_* masks describe the TxFrameID field of struct d11txh.
> Define them in d11.h next to the header that carries the field,
> so that it can be shared with other code.
>
> pub.h and d11.h both define the PHY types of the PhyVersion register,
> with the same values. Add the ones that only pub.h has, PHY_TYPE_A,
> PHY_TYPE_G, PHY_TYPE_LP and PHY_TYPE_HT, to d11.h, and drop the list
> in pub.h.
>
> This prepares d11.h for use outside brcmsmac. No functional change.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |  1 +
>  .../broadcom/brcm80211/brcmsmac/d11.h         | 43 ++++++++++++++++++-
>  .../broadcom/brcm80211/brcmsmac/dma.h         | 27 ------------
>  .../broadcom/brcm80211/brcmsmac/main.h        | 11 +----
>  .../broadcom/brcm80211/brcmsmac/phy/phy_hal.h |  1 +
>  .../broadcom/brcm80211/brcmsmac/pub.h         | 10 -----
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  1 +
>  7 files changed, 45 insertions(+), 49 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
