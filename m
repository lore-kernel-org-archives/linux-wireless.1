Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289314;
	b=FxhwUVxQbXmDmYUc9SMgHJNSkwxD4TeJBW9vB9dSuinNvCxFEklawlLVM8fdWLu2u+dW
	 Qqm9oocko7Zo97k85J2FswlKhSrQF/ahvbdEn/HPeBo80PgsJR8fmFNk5fVZfdqs1hlH+
	 79h698pVpXE0UXD8kkEiQD8zY2NA+N/Wdg5lj9DnZYARRQPQx3Z84qOzW9norApDsauwA
	 qMexuvL7tFu8kVktXRJrLmAXlLYg1dCiaVUcPTZ9sReM46LRdBU/riDiUNFNxcwyHtqVW
	 vh9gsZ6jLK0pPdrwgTeeEVlp1AKwKqQfA6NnyQrRdvOxm4ndAHxx+2GC9P6Kvot/WEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289314;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
	b=bM5nHx89iPKuC/G9MzUzTbyHCxkt7vZUxQAbxIaxrsduoT9NF5wH/o1CaYuzZ5Kimjdv
	 1HeL8fpbVVWrWaoZCbFEvXFqeAolKG3jZUrvGI1p+gIq2Gz18l/2izECbYN1JQMKrA3K6
	 o7cg0PMNLpk6ijTdPqET1c9GxLiR21K5msq6C2xLrOJvbGxVRSmfOHsjb3JEGrwHPB5FS
	 avwhZk6+rAEz3b64SIGzq7829cWQeAW9WpmxoeHdsEJRUOBhvjXAZitA3Li+Z8XpNmP6i
	 IOjBOXtHx3pUIpEhLT+OQvWIpfajkjC7vfvEXWNk4PK7UoRKK+G13I3wBh+sZfZ4Xlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XDOmXJB9;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BC9606B2E9
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BC9606B2E9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XDOmXJB9
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-386bd881d39so9888986eec.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289313; x=1796894113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
        b=vSPoO2+A8RojcxrkDb7IY2r2tPGuLkEvr7S3nSnQ+5k4LW47QTUzhYCkR32uPUJccb
         zAgGEPHcAMhugmtpioCBy8Skh1WLK4d56fLRCPEt7v+hWrqezT4ojybYrZ0Xde4AEqU3
         RLbrel4d0t7ofQzC5SyprGYQX40++KvCuVP/lTm2GkyKLTzvJRr3O6V5l8yu964n3xD5
         Fp7U0QcvEzItP6HzeZIiNTFZNBbp+u9j9oZDnYxqAxzHlV3vkQh+vpzniT3viVO2hERS
         ICcH/Xsf1vsk6X08mZLxUbzZIqbTzztcpKFqZ7DZDmK6Y1IZxLz1fhgV48d9r/L58NAU
         Eukg==
X-Gm-Message-State: APuU4Z+5mrUJ436JERGOVXMd3H48JBFVqkQA77IWDHY9iqocjPQG/sGT
	t0/AwjjHmyNLjIYcnqh8V0Y+SQwgzjjAeHOvdtCpeYTdaDhIKMM4Zfl0o9/BmnHu//VNBab1ZrG
	ujVBAC1v165PXG6dzGwqnWBfnDIGJjkCJqLV+qlrgwiPDJywNhBQfYGPMYxBLOSMVtmR19GV0vK
	v2AK3H63pRK4gc6LDRxah1FQLvVMfdVrXuIzaMUEeE6YlpApKh8j60rRBCekjIf73UpEtyoGHDM
	oiC57Jp0VnfG7LSxvmPQaDJyX67
X-Gm-Gg: AZFdTZcMlSk+8yT6IdU68xmX3Jz9dwXqBIWz8buw7OiwKAjtYGUtTf2CzUeUZfVPI62
	GM3+jd1WpSNrEnbuvgJZ53PagQ+q+/DZpUsbiKCwdDamzJBDFykLUU/RQEbqPzJvLB8M7qK+3Hd
	3bOKqOq3uOir6jNCo03BlVWZQ38BTKFQQXnp3Yr9WqPlxE/r00qzQsafqYICSxR4WQzA0pKQ/KV
	bUpZkDi97RyaK/FWIq9Qtshsl9KZOJ+N/lDcrTFvjGSogoJhdbXBpdh2DvYGmq1PlsQeNJ2DOOf
	f7o48lTCM2zuqMVZ7CWq/jan6lG9PkP3hbXR6BVxlXevyTEO3XuarY3uarHeW4xyijXm2D3Z7Gh
	CU1GnQopUEtYYVwMP9Xs8rfoAb68hbPTkjvDrSh2lAHeav8tFvcn8oxL5GHl9UN1D7/VTu5n7xk
	5a7SvE4UhKf6uD4RvwtUQWH+Dzm8l9WZ3s7LsOVta+0A==
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id 5a478bee46e88-385702587c5mr37971290eec.14.1796289312653;
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385665f2112sm7172563eec.6.2026.12.03.01.15.12
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e2a69fd42so8790001cf.3
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289311; x=1796894111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cCjgwuwJzYoXRKl4nv6RmRbrHVCfuOUQLVmFFJKnHMs=;
        b=XDOmXJB9YihYUmOnHw+hS0K5mEITXsSKh+B6cGbgwQUPmPscFawcrAAauEbVNKQTgz
         yY5ytzdDkUb8m+mooWwnTr0a8ORiVCnvDgnZb41ymL7xSSSZR6ULLwMF71VNpbSwAzHE
         y+IhSN/3iDYKc7QsdOFUH7ELDu/Yxs+WFoCvI=
X-Received: by 2002:a05:622a:2283:b0:535:1b18:202 with SMTP id d75a77b69052e-55d769ea03cmr797076021cf.16.1796289311100;
        Thu, 03 Dec 2026 01:15:11 -0800 (PST)
X-Received: by 2002:a05:622a:2283:b0:535:1b18:202 with SMTP id d75a77b69052e-55d769ea03cmr797075371cf.16.1796289310557;
        Thu, 03 Dec 2026 01:15:10 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:09 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 09/11] wifi: brcm80211: move the rate helpers of brcmsmac to brcmutil
Date: Thu,  3 Dec 2026 10:14:44 +0100
Message-ID: <20261203091446.3360602-10-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-10-ragulbaby@gmail.com>
References: <20261127061147.506129-10-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:39 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Move rate.c to brcmutil in preparation for the new driver.
>
> PHYTYPE_IS() depends on the PHY configuration of brcmsmac, so
> brcmu_rateset_default() compares the PHY types directly, which is the
> same for the N and LCN PHYs that brcmsmac attaches. brcmu_ofdm_rates
> is only used in rate.c and becomes static.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/Makefile      |   1 -
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |   2 +-
>  .../broadcom/brcm80211/brcmsmac/main.c        |   2 +-
>  .../broadcom/brcm80211/brcmsmac/pub.h         |  25 +--
>  .../broadcom/brcm80211/brcmsmac/stf.c         |   2 +-
>  .../broadcom/brcm80211/brcmutil/Makefile      |   2 +-
>  .../brcm80211/{brcmsmac => brcmutil}/rate.c   | 142 +++++++++++-------
>  .../{brcmsmac/rate.h => include/brcmu_rate.h} |  38 +++--
>  8 files changed, 118 insertions(+), 96 deletions(-)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac => brcmutil}/rate.c (85%)
>  rename drivers/net/wireless/broadcom/brcm80211/{brcmsmac/rate.h => include/brcmu_rate.h} (89%)

Besides the move this patch converts CEIL() to DIV_ROUND_UP(), changes
several conditions, makes symbols static and adds exports. Please do the
conversions in brcmsmac before the move so the move is easier to review,
or at least list all of them in the commit message.

The shared header also retains names such as struct brcms_c_rateset,
struct brcms_mcs_info and BRCMS_* rate macros. Please complete the
brcms-to-brcmu naming conversion for the shared API.

[...]

> @@ -7,4 +7,4 @@
>  ccflags-y := -I $(src)/../include
>  
>  obj-$(CONFIG_BRCMUTIL)	+= brcmutil.o
> -brcmutil-objs	= utils.o d11.o
> +brcmutil-objs	= utils.o d11.o rate.o

brcmfmac also selects BRCMUTIL, so brcmfmac-only configurations now carry
rate.o and, after patch 10, band.o without using them. Please make these
objects conditional on a driver that needs the shared helpers.

Regards,
Arend
