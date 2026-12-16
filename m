Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415960;
	b=hYrqOt6mUT5y7bM1LcY+kVjaVkLTASapk0wHeLnk6mcumZGJoZ7jXEHpemzeh3l3TNF1
	 Vgz2EX/D3hkeDOWVm8qeo0C6tocdNtYeoKgf2K24RiNdgFuwsa/pZvXNMvcMCxOtLGscX
	 Ip4kotBIIl2/bn+fUcQZFLt3fo+tny7/IYqu0vMS5IJd2nGcAdzNrE9paeTnweM8Mnwgz
	 0EEyYsaHF1TCcwpY943LajdxyrSxk0jtr51/zB0PkG9IRyUkffzTHu5khoGQhp+08NCDo
	 R4afozCYD0YLotDxtu9P5tOsQDNH9JNZXycrEp2Pi9jllZ0VB1NjM/TOumwdTx7Mv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415960;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
	b=xSZE4+PDkbDtNOKRqMEJ1oWA17y1CMD2ftd1s48wjTU0Int3o8k55df72UvkRi1nfE26
	 C3EgrbeU92UqY1gcaBgmQQXye2HRgaATjqgmC2qnQ/6IaSrmFzyl7886tpwT/mFm4Hoj6
	 tY2LClpdndLfOsq8HGblCVdtOoOK+JX4zbmKO/PL2tlFrZ6cn3lFMoON5a0bH15YgL9AI
	 K/J+dN8uAk1pxDJgAvQZo0roeMjArqTgyyao83SwbYAxwVwX5QnjWYHsAqwzraZfgUioN
	 Jy/3BW3itPubtw9vM7NuSdblerHtPjiFlW6YxyOo7xULaYEbh+LHjVBVYM0kQcM409A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=N2RbzYBr;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1565D606A326
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 10:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1565D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=N2RbzYBr
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1161445b3a.0
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:12:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415959; x=1798020759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
        b=00v4wDW+NHjsD8KErUAJRFAshi4NPdwcwTJBwoHKVNnKDuLOtS9lpI6rD0ZNg6W0BM
         FXo7cwnneF6WFtuSrjT+vRO9k3b7dxuBfiRLzsmIq8iIbxzpGhq3XfC64jm/u6IP8NQK
         FthuzloJ2kqUm6JaYaCNvfLqBhknOszm2CoYasMUAiUgcioCyrNAmFy0fA9bTJ++AUsa
         +qNtuzqJ4pvkkSj6pMpEGeUycVe7COM59HJbbQ8emYFlPa9vM9WMxWZDpVsj3VT3wMUU
         7nx4Wro8/tRLeQlejL2RHCALkxxd9BR13lr77afxm8tjLxBYgtR9DpA3BBKoXtIlI272
         yEZQ==
X-Gm-Message-State: AB4q+uHjK0PIJS1bNX25VcH15LccAoKtymtpLedUZT8slZzEaV7Tc/9K
	CeVWLz5ocqS8WTEg24zrae5Fz5xn/wzzKwbjKZyaFTYo+Pj3sn6VEeqjuCnvl8lJIsopalOpLP3
	lKw81bg1xMiPJ3EIkfNUNoWuQOl4znJFrlBHwQQVdl4yw50stKvcQg4O/cqDyKOnF4gNV2uxahL
	2nCSBTaXqq6gdkNTuXWy+3CWKpmnOsDnfeK/xd8Sf02BA1FS/vGTGTre64sqR5oDMfHQyQghE49
	gkhHjNyiLHtfzJ51ovEBjp0fA==
X-Gm-Gg: AZFdTZcyGjxAMSTdLH5K3dQDZfloz4ZtYVWpPMPK5V0J2+YsG+bZoz0GfXsX+Cok4Xr
	bR/VL611px4dUMCPb5zkwQwATnVo13B0+LJi/jCJiCzxt+3gsCTzLxJ57j8DdTHtK5oxTRToCIB
	rHXxKY/jipJshV+9DP/Zm1Qqpv6d90hm5PEzTzNe5Q5H05+BfCOE7i7COoyImp6O/wYd2wBLDYC
	v9YdrysTkgxVVRnlmPOZkAjMHVNyU+FvCKEfhqBExHreLWXPR/6WKkZtodTyLwLAkrkpiujLAdb
	M0fSBu5Su9MUcOVMPNpX/6E52gFQfSFTbLRKfnMekqGUMaEy8pR/hfXXrLbrdYqlttbIvb0U++R
	TV4yn7Sa5w+4N7fc8F7b6cak3WQAVZ+sWT+Q5xnnVpGyomjbLMGIx1yjoIunwJMjP33JIyXAY4V
	BCyDfwC1ke28uiWDXwno9SzQUDAI9xKa5R0nM22GSIbkoj3Ts=
X-Received: by 2002:a17:90a:e7c1:b0:3b9:2fe2:2bb with SMTP id 98e67ed59e1d1-3b94c9d45f6mr1373342a91.31.1797415959411;
        Wed, 16 Dec 2026 02:12:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b94aef09efsm408963a91.2.2026.12.16.02.12.38
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:12:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so2989277eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 02:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797415958; x=1798020758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
        b=N2RbzYBrp+e741PX1daG5UcBX2NGM0m4aX6TYjbWv445UrsTT8ylzJDunRmqlWbBWN
         Qbrcx7R5oe6KwWRJgTHIVvpEiY6WJkxQJSGMa7GXeh1RkyPSrw2yvpw47nhDjzzswLry
         avZsPv2ZIlJJn+ElIlLHRf2yOcqDDGwYyw6HM=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr1602062eec.10.1797415957677;
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr1602023eec.10.1797415956872;
        Wed, 16 Dec 2026 02:12:36 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10758931eec.28.2026.12.16.02.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:12:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 2/2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Wed, 16 Dec 2026 11:12:28 +0100
Message-ID: <20261216101228.1677134-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-3-kudzo51@gmail.com>
References: <20261215144412.31778-3-kudzo51@gmail.com>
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

On Tue, 15 Dec 2026 15:44:12 +0100, Kordian Chmielewski wrote:
> Do the same, and delete them in brcmf_cfg80211_stop_ap() after
> BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
> every ring of the interface.

[...]

> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
>  2 files changed, 17 insertions(+), 3 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
