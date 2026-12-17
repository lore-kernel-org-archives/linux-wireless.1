Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502096;
	b=nJRe/xRY75gYICcxtSZD8AJuobYP3WV79lTENdQxrFq8Dj+PQjAafTRz2x/LWxJI/lK0
	 AnnuL0RV13HA/x3a3vbBRTKnqypn3lFYZEBq9rLEY0od1cCHTUYVtqsXW1KjL2yxeKY90
	 zcsjrwT5EXnddfHuhs8SHGzhhzeX3Pv8M80eqkIMQBIel4PLLK1UnmMpIBC1SXcrOoOxv
	 fFsIK313uQPurZY5JqR+Nx8m//3V5jMXpwMFaLPp6jIP+D2NgSwSTRN6dLv6Ynl8e+ypo
	 hNoLH+JMRdNbRXXcMo84dnn0/XCvo026MwTaGqTfKg4kWdzfMdrmWd/0I59EQGAGBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=oeIU6vbVCq4uyAECv85RqXN6L7TVGvNvK/3N1ckqEII+Kd1yNVAxkFRciXim4hEaShRM
	 yZ/0nM8jpk+0erzuSLe0vPev0fiBrRNxfywKaJHc/mpFaBxzqJDRdLvIwz8TOez2/lJEE
	 x3HO2LVSWO7Y3bnus69KFnVxqgG0SbtHi3vvWjI389SMmUk4YopSiU/cftKRZh9wdnF4b
	 O6TGb7fvQShu4kIas98Mq+6j8V5g9XX2URj0zQWmamzwiDLsTsygmlcGqi6aaSO0rJHtz
	 qP8vbREFtvxN5X5Ai91O1t4XFI1jY/X3Y0bBhgcjJXmuWJ6qrZPZpqBDTWjr8rnZSww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B76606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so337754f8f.2
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=wjPRvw27Vk2Z5gMylYVt3YcHtvJbW0dAZbn3qudZK36et37RTIOjCnOPgoKnzWHgqW
         /bXLbFNRnIB6DgJVXlkYhG8zVXC09pDVmbN2rZ+n8Lj2mZZ8ObEVVev3Vwld0gkAFMmR
         xoNGIhcsBdgmqDvkL7+0LxnjWHMW6wpVT7C067LrFqrWlgMIX1uNl8BxkjZBLmOFeTGN
         YREBT0X44tnLu2qifOGQaWaBWLf7oMiueDOq1w0SKeJx94gj0z2IJQ5evqjpHiwtjKhK
         1w9Fuxo5bwQ01/WhWYZl74P5VZF+yJrpXAIkzVZ33TQZWB0sQZOJU94JCJ/JPYHzTInk
         vmfQ==
X-Forwarded-Encrypted: i=1; AL+hErFiABrZYVQvKeaEBE/7RwfyTRYJ5S1I5B8Al5iZfBaW4IUxhgtQ4dNDnZS6RrwDWq4sEbk4SE6LBv3cAEXNtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKrdOcuhqmV/E6eHtJNYZihuwkvuxXRqnKw6sQEfUuTJr5Mc6V
	kAnYr75u6HxF34+y0LCj/bmV2e8/hmWf/uvWqARdhOPQSPhr1TN2J3LD
X-Gm-Gg: AZFdTZcaIFbojflrQux5WkjNe7TSaQXPQZ+A5MuL/W36oUKDIxM4LCrPtgDNYw5NzVh
	Zghb2kI+C0vLB2kiw8+fWwH6EPCyu9cy3uwli1++/1BeSPRl/yWAK/ykwFbsoJ4iI0EfY7gxHOh
	AJhQYI24xuCEUir3IAkZ9NnSmeK/Vbb5ovIqLLRdAlhAyTfQIvtz07NAsYOk7GJu0s0YNo87nK+
	4HdsTJ7j8rb/yp+tnD/x/2MuNW3WlFcwpVWSO6V1i5gtl3h//iDapw9qzOu0d0DyN7WuPyHREql
	yJlQ/Rwo2CyLTwJR6kOzs5y/k06cxjiWERnSOIkPXPuu/7HWga0NXowdVn8O3pwDDx2xQgWjLiy
	lbzslEM9/4zw9xeQ2NBmJjG9Kfn25nco69IaEbrn/z+soAU/BRklkArMnJHgoE81kNHfJQxdIx6
	sVQlwTK3Csgu/RoVLzF7IksuOr073oiLB4Nf4zLK4+SqxxMO9eiX/QQYihTZM1A9rC5MD/ZD/Ul
	HipgnUwkIRmuPo82Bjps6KVMEH1T/ijM7e5YFXAS9F3bG8NJZ4lYtVXtUrDnE+Iepi7YFg6zpIP
	uKxJeVVoJSGz3NCXWp8jBNpOSHPL5Tb3CUfW0bBjeElzIr0rLh7uz5H6UuDzXHER1riN0ZhjiIE
	U2qDzZhxPkCojq2gIQ9sOnrj4nCsgsqY8bPpLzcq3HAB6zVjWiRbg/uZHQxQ2tiUHfgN+GPEAL9
	7b0wYXz+/3ZW6LfQ==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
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
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

