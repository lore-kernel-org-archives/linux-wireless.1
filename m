Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=gHRXwj3qc0fGtoXE94UrdB2A9ZVqQwoRuKHkrx5CuVyn9XJylTW4r8scYpkawsOPPdh7
	 Ol43GlHqHLCrgcCNDJIv1yTxhTOr9Su7bmEg39NRuMepe/EgLlhfdR+qJWY5wyHTlaZUu
	 5bYSGNyYborAyWs131bOdDXNsj2EVxH+UTw1hTDyA4CYEsDvu/0Nun+VrpstvX87/DWeN
	 covilUdGkzA4oEuRij15IZJRCd0NWgkCwfudmybuECEz+xTITIbmx5f+PlQxOLuKvnXOz
	 yswtkn3RnQ3wP8eJ6QmLkNxCFRSI7NuWv141F8K9H9EMIguuuokDlqoq+oW/IbwS8xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=U2SoS3QTjRQbu/38fXAAseY+aMrqpwSG1w4iT8aahn7PTUSIGktey3Z0QWtAp5FeO9zT
	 BN4STBsS6Eszze2xJuV0iiHRpkZZoyLIj+C1xebT6j0XpZYYCcngi61FePjfbYkquS9ez
	 xKlA8Z36O1YgVDiBFSs6+HPb+eI3kWaJ4Ra4TfT96FKQdcaqxpTpWDC8VZ1ZG2pxQj2zS
	 5QdUIGxGXB39h+5S4BmtywmfsGuYNuKSy/T9+2o5/hpH0QmyhTjCS10vQWBoKvp9698mk
	 VIDNqEMNdS+nsdm2yzE3NeHbVkUscPWIQFzsfFvEi4tXiqcZS76gTubtiBbgGVTqZzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84986606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84986606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso312136f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=qEAdWAMClQs2Kh37rKurp+lFEqWedRoj2+iJ7qFDUbWoxEIy34mZGA+zBkOnn9aosQ
         UnvLdGvtHSPmTVFZBg/7/YLRRWj8KFmIyz3fxrMK9WYFCUTpSL+YL6/cTAcFWSZ3whip
         ltSoxxC/tZG2UxlZ4x0iv4dranQ40jAKxJVDqpSuwXUgAEMq7QvEiG44rkbR1E2sxQP7
         mpxrD7uWeQKyYEn4gGqn97mCWlgFIZXcXuCQl9A3QkptVTUJRUr1ImHiIBzYnvGX5gdv
         wxFk7Aadqk2BENeequuMpqtNbrRAHgxA4RTaGRuDN4W6NHyj5FfI/Kd3PUXR0uKDzXKn
         vcYg==
X-Forwarded-Encrypted: i=1; AL+hErEFnFOkE7AoM9Ejzy2GlP2k6y3C0+XtD5Tw4bSEfO0GhdWxSOep9klPZbyoy9R2SuFbD6fmma2sRuphA3rSXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEOqMSDIoAXag32ljwhmACuskEwQdJDnI+DKCHCe3pGGze5/Smx
	FypKz4K9oRxhcam56TPsvcawG3iFtSwrfem78kxhPegKJXlKm6XMOqQl
X-Gm-Gg: AZFdTZfm5EGOLJubvyVLvPvSnxt7OLFoG3QZDHRS/MhIEjmfrm3/B2uYSRYc/oL2hyC
	bn4zT4puqK34b72jHEw9citDHriooinjTIbd/FT3w7zfMmA7ZBamfDE6Rb2IbsGQ6IdaR4n3kAy
	+CTfkgW0nGiPWiTN/qLVLdMIrRfOmzl56d7IV7k/RoPIj/jAqQFNiqjLBtL02lr5FDLdscrp43L
	88UUqG2LhpiArZAk8rv9DRwAXTY1SoTtyffRC3jam/q54kn2TesI9fbQtS9rSGGXr0KAFtJVBir
	tlOpj3KIj5PLuVWAr9F/TcVqAfA76TvqfikPbx9Sa6OPdnuoJOdV4o4clo4MRDt7G6nmkVCqzl6
	RrKwO5V9GDtYPFMeJsIqsHSxfqv+4VkY9PW3afT6HwvSUrd7bH4QDFIlW4k6cjk7LjgSbsjITAE
	xrmacXQqwImpCYAKtX+QKxYIPoJJNkv9NU+R2RAfHoAPkjFIb3ZVFmlSS8guAHkJ7fG7IEyk2tt
	kb1ezp3hRlI8J36wogfKR9Pez0k+/peMzYrOxATZzl2mCXCHRcEx2f3AP6VPrauDzstnqTUOkS/
	vKzdvrRMoU1dkK9NGkqzzc2bil9pZHXoWE2bMXjuV7b3vRo68LTeXkePVZHLzrMdPQGn9bodPK6
	lN4/pa/eni67/Ey5PyKCFRNF0yJlgaDZDADpVOcvPWNrh1jiWqyRycZfmNhbcgD/zx74kPaV+Eu
	FW8hOZdB7vbCsWCg==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


