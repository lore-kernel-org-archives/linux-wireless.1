Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=gfZqNU5JYIXJWbXno3jVs6Aw/HKHtOqzoH7/SwSUE1Mg7eokYewwGjng10gRSlnyZKRR
	 e/kj6wD9Mb0Y/7Qz1cglnnw7wZU3WFg2OJXeFsmQfB5ATXzYx0gZP9gPJckVec9oqW8rT
	 LWCxsch4Iv+0ovMj4X3QqgxGO6rpTAw3EvY+FGvnEuJZUZlCllGHzwN4Nv5VzN2xYUBHY
	 ALteBvHAkk7SgMN/wz1P9qPauvUmHetezEEHsAZzVPHb+EfAuVhJaEMxEmNmlH8cai0lf
	 dyXNM0skeCw3c1gacbFpNUnssWTQZhq16nMMhVtOkXm48YqB0fdwMyREjWTSlsjo+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=Pc26cNhlPA0ZpPA6Ev8AhTlnfL4GGII7SFHtEuI8v+thiGSWpXRhG7XNnZuQDNwLTWOi
	 PSkzTqop8DlzRAlHdIpCsNuiWKChEtt7N8LU0W4GmMN5ANPfHKUmyDj1S6vEmxATypd5A
	 AY/xykyOAss8gyiAMtaENNBY+3+9DdqoTGmCdNjVv6Pe8ez0gOfc46nBuZppvnNOKcPsa
	 G9WvsKXozQJtjz6VBDEy57hLfkE4IJ/cPdzM3BQzXNPoUfTkO/tuefr87WrbQh30F2ytP
	 l8ZYGPuXdydZEz6pmUN6Q44peJt1k7N/hpanRYV/u8Uw74ZEjIG1bvGh61DCWGFHvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23276606A338
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23276606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso318153f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=Gnx2toQslPwBVFCUyBvIDLE+KESmxS4/5/GGyDAXfAv2WhTijldN0SWDxbVCXcGge9
         JueSwsq6HHpwu9uTp6IhomdfLLv9HlsqoIx4X1EV404IKd6b49eYzx/Lri0D2f2KVK63
         rLZminBIxpLqJVfmChigw+HUczycvqR6x7v+0jIiw5016Xbm7mzI5Z1oKna92syulgzp
         ZAZbpd8hqTt4zm986dVsjcRUVuBX43r9z19d9en1U4gR/ZrD5/H4IrqJatpqS0IY0rTc
         07Z3B7qY03nhN/ywoIsmOzjVJBYL/iRJJD+0QgpBPf5IsGpGtaV/AllMixKHYVdJyXuM
         GAhw==
X-Forwarded-Encrypted: i=1; AL+hErHBmcs1JxXKgqjY+P4X7TioO2uZ2N5s7YC5dUIqUdsjffWuqXgiS+57z/cb62C736JHSk6knJWAi/hWb7W3gQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcD+9K2IaQuIAapRtuMl8/TWCQGJPXS9cgiBg1Ma2zcIfL3+4P
	fmB4SfjNBzXFmZtV38VU6dEw4WdzTg/Vz1hvS2cHELOIuRw+9bkyFmgA
X-Gm-Gg: AZFdTZdguzid/Jqr56MmJ974sBN8Pf6f1Ft0PcEHEdSLpojxLhLUyVJIxI6cpaG0FAD
	PhpajwIl67ljcRFmaILgxmh7Y8NebnpudrtV/v78+h+6jcXUZsIG0k7j31UfJqq382nUdsRcfOA
	by4PG5Rnlp+2QU7AGI21JTnd7838/vBGvXOu/jkOvn/F/qHydVF4ZLePx1qhpq+blhIS1SmFb4J
	WVB/gYOOqJjWjsT3fC32oaEier5+WAFKb4wbSOOn91o7Hp75m9hIuwjoDpLfm3t2GPTXMdsLwkT
	oDnxC3LaPtnCoqXTGZ8ZvnJQyUFmINiYaTnaXyKJChEGq9I6S9ZuRW/2pR9ALD2c+cSKQGqYt76
	ghkdmsAYsSh1Ka71KchnNjuM/zhIvSYIYxXwPm9x7vqpyXKoE0wps/Fns364R5wDRCo8NO9GsHP
	zu1KDYbRrnCzKPs+4r4F9yzVggz+nuEeLp7IDHl0H4wtBTN0qN4pwXpnwX6RfGOAefwB1B0lSl3
	ezmCc+y7nLylhttW/Zm177x9BiYAkZ3aX34sMxAnSzxZy5g0pgMIbDdtzk0swOu8Qcln50yYXyk
	EBa2fKERUWBu0o1meeFGxbbYO8/TMoWnmFO0EZI/lDP539gdo2/i+b/E94Fd+H7mtffjEYKScry
	ulc8yRPU4ngungl6M1UdHmMqQkiVKgMjBIvy+0u3Ju7VBO9YLGoddaKMBMzQ+/EN5wj54pDsLxz
	fnZe0DvQEnzrOmKw==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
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
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

