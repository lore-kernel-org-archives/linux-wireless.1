Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728557;
	b=x8DB2YVOoYzZ06NM9qsUkZZATfnWtmXq2aANqhQylXzftoJ1v5V74I+pjFE0z540zHHh
	 TZScG27K1MMwota+QVu24nGzNBZz5G614rQDB1/+SQNJz2aAqHPIhbPm9GupO54m8Nv35
	 4cDah+VCwJ7m5d8AvpJ6QbLqQZc8dviWzkJs/gAPpzijFbyZ+nsR8PVWMaWAPCNwYMfM5
	 DwnQuq4a19ss27ZAxvD1h+rKbYLHYqV/MututddhZavEPhXMz5kDK+tP4xmOD9Zv0dwwd
	 fD7rh4fR4q/NpDWWtlK7Qg8okvUwQ7m3azMCclWjbThV3BX5ENQhI+teGMYuMXGvaRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=;
	b=xLZaZUgLxRBq9hcbcSdM3veXLbHijlRVj+0VDSAhbxtLy6yohWMClAeRmOy9QjxE0V/M
	 Q3gyvULuq1JOUquABboskvWVVmW71DaFMDJcS6WOsJ2IFf8UhOGNBxdm17qCuhSm9HZs7
	 SZAToQ9xfFv/FjwKOXwzGBCxpATCad7zDsnZakMxOR9/P68/REjnxn1EPaJO1kkQZdyi5
	 zQcampofttiDJRTMUKkMe0PoOxGjZeyL7h85WCnNjfdta4J4sKWN55vmYijRUG/gNIW+k
	 q2NTfYnPDq/MC+b+zYAkoB94MWHuiM4Ci3wfKd5zujdP6WWAko3WXXg1n4mboLdZaoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKTxj9B4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74424606A31F
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 14:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74424606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKTxj9B4
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92661384fa1so64021666d6.0
        for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 06:49:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798728556; cv=none;
        d=google.com; s=arc-20260327;
        b=j7mslhU7DNtWz5iLNqRdg1BdOZcM94OR0EMdW4HCHiRhXXGuhAU03EFzX09GcNSd6g
         EQnPyuVTMg0MPbzB7jb7RSpZMfzCtaRBt2DsTuVe2w4AGBnQht30RkhyAqnhlUehMCOz
         biM5UXWm+CdmwGkFFC+m/174HV/G5iWq+T0S8C6JaWyYX62v0Ef1LfaGnlHzp0edqMZj
         ccr69cb/j8lHjv5CWGcSizwb0r47cw8anzdEd/9xQO+pYE8BLgJuoeV1SqdbIjPopSAH
         Ax77cPvYrnujUEvyrDV7et5gXH04g5Xh65MGun8cY+x6jjHymFDmqLi2cWRA/8agG/40
         vwbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=;
        fh=zkr8MwwPeuc8WvyrCfOdLqoE8c1MTvnQw3TKqsdjYjo=;
        b=kacydbVGgQUstDxvmd1/1ZnW9DMm0Xf2tcdYU1WBBYRImVevo3nBvT+2xMehkFNQZR
         c1uMh+Vny2sJmbyhFi72BWpYhfbzRpKAp7foGLw9/UO26/ivEY32oChp8hd8tkgTLjgK
         PaBPFBWgWBLxFTsC46sInU8u2a7XYv0a66yvFiaPprgTf9izyM2lD8SScTI0UIZ0Jei2
         FGQwBeIeyYt57m7b/RVTyWA6ZKwKY95+ZkNpHHJlkPckk7ufspI5aEs6k5JZGAXnR94s
         cVaEpPVXbLGaL/GMyplAqk/8uSfhOM7vDjimw5vQE7FB0mihXAsmm0jl7qaqIt9BT7E3
         PvYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728556; x=1799333356; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=;
        b=GKTxj9B4r5J7IKGFY8EZRNq0oXHyx5pz3J7MrIEZZFtDR1SzCyvPTEK7n8o5WdX6+E
         B02yEblxTtS/ceWBcEth6xrOoe6zP/4gYPAmzqZox3oj3udZ+KPFQEQTf8aF8nurDLIG
         ao4BdNDZMzHuCTah0henJ4CJ9MeuK9qY+XOFP83VfXy6HPxBR7MFWAEOJPfOAYbBu+bq
         Yny5BdzpL1DKg/xd1729BeDI46+wVDeY7LsVOqT973zACHFCltfjhYCX6Xj6TZ6Nnpdw
         qexJMiNdYnYP2GHpijn7CkJNN0+ZCAmOSPtRw+sW2MN/LruCARMlxITnGWZvMuV9qZTK
         Lxtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728556; x=1799333356;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=;
        b=kIoxkKCpAnfiGbmmTpncc68Ck1lSMISmVB0NM13N6l2wR4ng+9/Xsizcuqho00jxUZ
         vuCtSdcEhphFt2+8PpTVNJz/+6YJNrcTlGCwzXZT4Gdjs0bIhRniltbeWRjVpKDBh4lc
         fhT3RSUhc9B4Vg8OPmlCczN/hVPfexeIHZ9NCXq0GJzf/SUnBYkmYrceZdVbSfWJ8hfu
         167hZ8C4dJ6mIJirfHXPZJMFnUBTxXNJCpGU6OeACd/W8nLfFCEsuZ7DHLeC56h8quZs
         z4yRTgJwDHzsrjCmW9CVjcYMKkUlVriJpFppCOPnbj3VDu0Z2+8h+hoJBbmf17W4+Z3Y
         WCQQ==
X-Forwarded-Encrypted: i=1; AL+hErEiBnHID0jKwXEkC6PgWIAou11/dTjrQY+RVZs4kvtAg9MNSGLjVc65rSkWHVJK+wcQH3NvlBj+OIkkhhDi7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9YQXFq8c16ZA1TPNvxImpKj0q1jHThBAp4vitj0UwojuOeMv
	FCKAIcBN0428tLbP4VAHKA4cVUA7CvYlZNCqQlUK3mEUGbIqzKcHapj+jeWS35SQ3vWZoHkp1jx
	GhXZXWQ8L2rpl8hY1wrt9jNYbuV0Jx/c=
X-Gm-Gg: AZFdTZcr224bMpZ3GkPraUu7wxSa6PZmj9AEvFZr4TlWiwreIL2jh7zKsy2d6Yzsf61
	Fph6BHYAJNMN6JOCea2lLXKFjPv32L2VAw6DJLM/+jcNuKS9WMo9b65c/AxMjvOVIveZhEBbwFm
	Rb7QfRjZSwaNrKvXuexfdA3d3Oj5qzUmd3ZKQ8By5rEZCBg2sIesJ3kxl6u8s4qLBUDZzJpNiHa
	a+OrO+zI7HtSs8Gewy2OSyNboWPuj1Nmfo4x/c9oQaypfbSwIBHujgIyQOLJPdNVHs85++MT41p
	YS8KC6JfROa3iAme2ZAovmhCzjSm4mLzczrlbQRdBa3HFd+88ftw3PcGe5SMRDGMxMlGgFAEZJf
	v3NYYnP1qkJGEQNfs9UiIpPmIREGjh3Y2ciPoN4a6kqcq1Sjr8OA4WJQJucg=
X-Received: by 2002:a05:6214:3d8d:b0:926:5744:e60e with SMTP id
 6a1803df08f44-9265744eefamr343961456d6.27.1798728556342; Thu, 31 Dec 2026
 06:49:16 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mohammed Ismail <m.ismael@gmail.com>
Date: Thu, 31 Dec 2026 16:48:40 +0200
X-Gm-Features: Aa3M54rIe7sdTZ-zUr7FCzms431Quu9KtGBmyUD4BZm6eUEbqgBsYTj0WMrkNNk
Message-ID: <CAKOr0YSQ4_F7GEXLB5ApHkeY8oc91zmPePR9pPrFjaUS8P=Dag@mail.gmail.com>
Subject: wireless-regdb: Update source reference URLs for Egypt (EG)
To: Seth Forshee <sforshee@kernel.org>
Cc: wireless-regdb@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I would like to request a small update to the regulatory database source
references for Egypt (EG).

The NTRA (National Telecom Regulatory Authority of Egypt) has
moved/re-published its Short Range Devices regulatory guidelines, and the
previously referenced PDF URLs are no longer the current document locations.

The updated official NTRA documents are available at:

1. https://api-site.tra.gov.eg/uploads/v1/2026/10/5-Radio-Spectrum-Guidelines-for-Short-Range-Devices_EN-1.pdf
2. https://api-site.tra.gov.eg/uploads/v1/2026/10/5-Radio-Spectrum-Guidelines-for-Short-Range-Devices_EN-2.pdf

In particular, the updated documentation includes Table 4 - Mandatory
Requirements for Wideband Data Transmission Systems, covering the following
frequency bands:

- 2400-2483.5 MHz
- 5150-5350 MHz
- 5925-6425 MHz
- 57-66 GHz

It also specifies the applicable power limits and mitigation requirements,
including LBT, DAA, DFS and TPC.

I am requesting that the source references in the Egypt (EG) entry in db.txt
be updated to point to these new official NTRA documents.

This is a documentation/reference URL update only. I am not requesting any
changes to the existing regulatory rules or technical limits.

Thank you for maintaining wireless-regdb.

Best regards,
Mohamed Ismail
