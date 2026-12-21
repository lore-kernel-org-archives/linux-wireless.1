Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849939;
	b=1dfYctESc8P+QUB+FOC5dgCftx9V+uyMh27B1HPqS+LjgKNoRFXQfXrOU17JNtDRgTWF
	 kugSnfw891WWbymxNJR3vozoFo8PTmpyzl2Z3ExYPyXuhpc2czeh+B6YdYovOPAH8lmJ1
	 b0OHXNYjcBl3Mtb/kCNdFJCcu6uX8WOMjgCy37JTItuf/ncBgo7Pona6mTY35JJCJjOvJ
	 74DLCVK1BhfifRpT4kF+PqpW8LOUIyCfPVuKeH7D8GqoxmM/PeqQKtY95nDOHmoDNfS7s
	 wmeCQdgSUI2k7rWu71s39lepRBu4Ph43VsdrUlv0bRYMq3SDwetvfE7pvmKzym7YbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849939;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jM6A1YXnm1gi6mLbSDbc0Vxgqq7wfUwjqes0FvWcH6U=;
	b=3sAKit/DEYmBLJONX+xW542Py7HP1ea3s2JIyuuT8fM1guy7UKOfM2sepd0f2YmNlwA1
	 o6y/nBEt+mV/ZKsDyJIvbJ52HtpcnC/thq2Os8dm1gyFxtjijD9BzpHzMbu2Nunkfgdvm
	 Clo2s+ophJh7iAvieN1jhbkmZOH4cZgvPS5lLve/pQclF5snP2SCJXxluGoJVShYk9/9g
	 2YCCdIIduoLq/unJ7cE2ILnx8hr27UvV4Vhl+wyU2BsHhE5tasAtPfCqtnCBIFVtH8nVm
	 9NkLViw6bMKOTm0q+IMUtn48i4x15ZjYg+NUAhbFL1u9PCi64LDblMjVjQ19kFCm5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ANRq6238;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDE8606A338
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 10:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDE8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ANRq6238
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1893693a91.2
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 02:45:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849938; x=1798454738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jM6A1YXnm1gi6mLbSDbc0Vxgqq7wfUwjqes0FvWcH6U=;
        b=BmL+NGbeUyxjrXt0kCdV1y0rOekp64pgeYvb4ibJsdtDokDfxOTgTXd3aHDpsiYgq5
         BaZVAkqWFnXRNpiydzTMVCKQK4iRZIeuyLUcmFHuSvlBUHfuRoyqXzk72TFy6k0DZ9In
         AinODXSbco6jjHhd/yMfQjkpUKtu22CRF/jiIloaEFGi6j8doWeRFC6qjfY51h/7yhF7
         6rIjcAno8PFqtY+RVSG7dmqZy6mWUnjQgDT7CEO0r4aydf1mgUW1d4Rrq6DfOyqHQhsq
         Nf/0LT8/iaNh1Bomrgrz3K0i0piKCeeBKaZYEvC8yPaY1XALtEbRZvnhua6O53+JoH9D
         5cbQ==
X-Gm-Message-State: AB4q+uFVoMi9fP/ZHMjsd7rZksftOGz2ZM0QphU6S/DJO4+FFVUgYOPX
	0nRY5c3g70uWpW68M3TnBU99XNZqHwiThwORJW4HsR/Hvk6ckXNnexua073gH4wAkbe3hJKqfX9
	iorvmsOlJGC9l25WPodrL/oijsiTEl6Y6JtXe5EibC1bwoX8gO+4ZbYmk8PxLTHfDv/M6A6B0Wi
	IdKnVsQ8mGVyRa62sVn0WuwRC70pPjBIA/O9OYKOzT1+k7cU99y2P3TW/MZfwIuM0DCLEiqmcM0
	qEypncxNvUDx4sSZfbAU6OabA==
X-Gm-Gg: AZFdTZc4IO6G7xDy8BGMogpTlC8lpg3d/T3fboaQUYdcXfKP5aqwHQU34LNmrhVKYqe
	BEOGkeMKs9tPtnI+Nlz8I61cWRmHmRxb6g0mokLQE80mwWd/mrC6RjvePLYobxQeiADwzp6Vclh
	hsnuAcLbAFSOFE/ru7gLUpySkrdGLCCDs0yzFqM0+VMzUhzFlJBrD1ITE3n3NWkk/BaIEtm62Rp
	Uc2UFwJ6y2kGJvQ/nVX1NUjQvD3LplYtmT8cDCYTdeDNtnvOC6/HObprfC9wL/jURNx5SMRI4FE
	GJmCNkeULmUYvl62jL0QP7OMCR1573DXlwcJb09jXVIVJbyBjmbm1XZCWJp0zmEIdSGmjCNuU4v
	BbLIWNM+pcCFdJ8V74O9Vg9zCn5w2Vh5spgJXb7+++iQrgzrcgMqFH5fn3Kzx2KYFec39RkYihx
	EsLbdVgyZJ2lUlpC6u4xfr22GD/v9oJizQCv3fc4EspzyWGA9eFQ==
X-Received: by 2002:a17:90b:2684:b0:3b9:2b58:e5d7 with SMTP id 98e67ed59e1d1-3b9b6964dfbmr4806936a91.47.1797849938482;
        Mon, 21 Dec 2026 02:45:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6b2f89bsm5285063a91.7.2026.12.21.02.45.38
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:45:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso428324885a.3
        for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 02:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797849937; x=1798454737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jM6A1YXnm1gi6mLbSDbc0Vxgqq7wfUwjqes0FvWcH6U=;
        b=ANRq6238opKb3Oaqe4eOsWiQgbNmolu3MqbIcVkbYHvwU8erabojpX0k1S+ZqQ6/y8
         /wXonwnAlSzCbc0IUer6+sYLUOReEGxGBKAKXgaooUBAsSyLxX3By+DOt8P+MQM9N5QU
         q9S2ceBd81vhQsZ2aQfyKsEMSQwTdGSNZ6a7k=
X-Received: by 2002:a05:620a:7008:b0:953:e4a9:e36e with SMTP id af79cd13be357-953e4a9f5b1mr553270785a.21.1797849937395;
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
X-Received: by 2002:a05:620a:7008:b0:953:e4a9:e36e with SMTP id af79cd13be357-953e4a9f5b1mr553268285a.21.1797849937038;
        Mon, 21 Dec 2026 02:45:37 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdaesm521643285a.1.2026.12.21.02.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:45:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Sergey Armodin <dolph-in@yandex.ru>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	Angel Lindo <angellindo@gmail.com>
Subject: Re: [PATCH wireless-next 2/2] wifi: brcmfmac: pcie: take the device down for hibernation
Date: Mon, 21 Dec 2026 11:45:31 +0100
Message-ID: <20261221104531.1282034-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203163046.107857-3-dolph-in@yandex.ru>
References: <20261203163046.107857-3-dolph-in@yandex.ru>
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

On Thu, 03 Dec 2026 23:30:46 +0700, Sergey Armodin wrote:
> Do the same in the driver. On freeze, take the device down as
> brcmf_pcie_remove() does for an unbind, and probe it again once the
> hibernation has finished or failed: on PM_POST_HIBERNATION, or on

The new .freeze callback removes and later reprobes every brcmfmac PCIe
device, including chips and platforms which preserve firmware across
hibernation. The evidence and runtime testing cover one BCM43602 Mac. Please
restrict this behavior to affected hardware, or provide justification and
testing showing that this remove/reprobe behavior is safe and necessary for
the full supported PCIe family.

Regards,
Arend
