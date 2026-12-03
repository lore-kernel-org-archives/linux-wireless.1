Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289317;
	b=ZrIT1nABztMX+sRrhQqzGlzcfZGh5D/yy5K7FUI+kO8mVNfScNwx53QT/nEXJkd6dZ7f
	 lJkTHeVV0OGnktftFnYKUK7yBjb2IbzNXClZsIUXHyZ//Q+u4wcymSJMYB7jl4Op/TYlr
	 rehfThczcYBVxK9Ops6rqtjUonbJvCj4LBuUhxJXdRsZUEA1xhV40qm2L0mAAGdWFh6Y5
	 0p/a2LEfJuXobxuomzLAcT0gUXHZ6m8lrVviiGmoNp1ICmPIsD9vn2B3UPKQgFV/Xoiuo
	 kMmHXVzoEbXLjS2QBIT4pUYggXLth0UpDG/rwh5tYrpyfSYjF0dEn02JUh7+Y6+xJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289317;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
	b=FtNWHaXsDEwUc2YsBH/sP9cLMSJ/s4thQ2Dn5vINIOxuQWCNspvhC9Lu6yFY5O2F30ei
	 wJS19wAEBwPDYGaTt/jLuL3ZjHY2JSB8XQqExxAsb0J1IbL9x411GiDxD87xSXhp7SKpO
	 gSUX3NgsbSoWT4EVYVtvkj9Do3h81IHlK+gDOWYTfZ6+cRK3jmX8d3rMBKdjbwnRvxZph
	 FU+57GVas4DtvA9/6vhrcwHZxiCRKCNxBO9Nv72t8gBvfaFIkcL38UehxR2MP50zRTSr4
	 ZXaevvfcl3jYcsALs/Nm/8BXZxW7KKRI1BusHopOmlNhUziV5230VnGe/xmw5HavbiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GGGE8gr8;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3509B60A6F44
	for <linux-wireless@vger.kernel.org>; Thu,  3 Dec 2026 09:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3509B60A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GGGE8gr8
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so5182396a91.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289316; x=1796894116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
        b=CrTmfk+GWfgLBPFQWLW8sVNEiJfbO7sy2JlZSgjqudvz1JIaQcawPo307igFZQT+CK
         dSRINUl4ZZi5PP3yVHSePeCstF2gKQT8MO9aACK7fSp77xMpicZ5HL9Q8ZXFCvyQUjbb
         PxVR5erd5RKkM5qQuUyQjOK8pYeEfy5bfdq9KG3XY438Srcm10G0aXvW58HrP8gYUW8W
         UsmonDksWKNpQcDtjE4E3mOABlSgUWMw8FsE+VUtQxChTKar1B34/Rj0d47o+kylGeMh
         xWTEKww6K/Es/qt4kt5j3oGXS8y+4yWa4S1sVxoSyAvi7IV9YpUjIPVpr4FlCNQjzQda
         DFMg==
X-Gm-Message-State: APuU4Z9v4HsN2QclITGsDYaGPGd17ajnYZVHmtAavL4ds9rHI9PTJj/H
	PCkbmfRu61Zwe3FZzKSsGElCvohaKUjPgOBMl4m6SZuDCbucoqDBZ4R9QNV1p0dTcC9xRBi4OFT
	YzeB+6sHrCCxyxutiy6KeIfpzbH3DcaSAGIBzlj2t70I96YtSvD+DFG8fcAZeh7p1TNRJmBr0Q9
	+pEpLepwiozMuawcaGJjI+DlbAo9+u3D2uOlYsUNNLxsZItLXVm6HN5poZDdfXxB9K+vXap2Pjv
	w+boklHMYa2cGix0f1kE5Xvn2zq
X-Gm-Gg: AZFdTZe1TRBX1e/cIxrCpDi9zAuT8I1HWLVqRD7nwu6mu2GuaWMo5tseSvNziNfpyWJ
	61tYtgiKF9WQsZI8mY1W1rxx+yGw9FSYV1dbPteqSWllynsldJYMBlI0EDstc/P9R1rT8bxYBs2
	BxIwFC2/NoFimoeWo94NrAfkNmguLwIrSNkS1B+TbQE0/gfvs+VgUrfLyrRbvNbOqrs19I/8TXG
	RgPuSSJc8LfQVbHmH+GBwWSOVg9MALBJc9NlYDEun50XCr39ymhTuXgxSViyIPO4LuauPhjvHZ4
	MCrszlX/MjMg79eW/5uUpEjcCX0K6XaKM6pYzaDy1KxFEyl6rSxpwZ5J7sshwjjXPeXyg0IzhwP
	vbMvIJH/uxIgwn5qUZPDCQ5bcusI+4sUKnjT95UjySWYMAJ9PCYS2TvJWl/NUqFeKdw0njaDp+x
	Fpltpi2RNMAi8l0iY7WrPpgK8UI0h5106x+i6CSGc=
X-Received: by 2002:a17:90b:4ec4:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b41c900858mr40007771a91.15.1796289316408;
        Thu, 03 Dec 2026 01:15:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c76397f7sm1417843a91.3.2026.12.03.01.15.15
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d7544d113so282921511cf.1
        for <linux-wireless@vger.kernel.org>; Thu, 03 Dec 2026 01:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289315; x=1796894115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
        b=GGGE8gr8cTfs0sqcX3Q69XebadYzxWwwogfOXcRz6MghBDZgizXkIsw4Gygjsu0Jsh
         CHOfTvBLtlDl23fFTgtxkV9b/5+YeaGWc2H2nBCW4K6VIKsFx+oue2whYnclFXXAnCN8
         s59Y56hJRVnkuYjF785WAr3UcM1e6k2z7+0jo=
X-Received: by 2002:a05:622a:e3c5:20b0:55d:81ee:539 with SMTP id d75a77b69052e-55d81ee0731mr605640771cf.10.1796289314807;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
X-Received: by 2002:a05:622a:e3c5:20b0:55d:81ee:539 with SMTP id d75a77b69052e-55d81ee0731mr605640521cf.10.1796289314418;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:13 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 11/11] wifi: brcm80211: move the USB bootloader definitions to a shared header
Date: Thu,  3 Dec 2026 10:14:46 +0100
Message-ID: <20261203091446.3360602-12-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-12-ragulbaby@gmail.com>
References: <20261127061147.506129-12-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:41 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The Broadcom USB bootloader downloads firmware the same way for other
> USB chips than the FullMAC ones of brcmfmac.  Move its commands, states,
> firmware header and response layouts from brcmfmac's usb.c to a header
> in the shared include directory, so that other drivers can use them.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/usb.c         | 68 +---------------
>  .../broadcom/brcm80211/include/brcm_usb_rdl.h | 78 +++++++++++++++++++
>  2 files changed, 79 insertions(+), 67 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/include/brcm_usb_rdl.h

Thanks for combining this with the other shared-code preparation.

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
