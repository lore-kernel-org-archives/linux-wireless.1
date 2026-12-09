Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804158;
	b=X8rptGoRhQyrS3UEi1l8Xfgsx91iQAnKYSipnND0Y17OcFPucIHpi1frhQGY3KU9c+WD
	 6iOit5Tdnv1oLYt9uUVpY5swGBBI0e+aURMXJ8H3zylb35WmKYzb1aGFNETdIYYJxgF8T
	 pjaPXCBO/aY2QPbm8T05rdWIOnI/vPj1mjBgYCKoIPPuMAgrWAHiOLONwVkgs7LimCtVP
	 akizfzSrzz1eqVBHcficu6Q4S8LO5iYcJvh2MgLi6UYLtg0V3mt78nE9v4VAluNPd7C9t
	 ZyupWS+B7DFS+mFsmhuqLWxU9FC8tj4SzUBo8nHBc37073433290TjeaUMRak+hWCfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pdX9sgQBYmRlxMjQ2LaJT8vW9DUS/clMK2fAsRue328=;
	b=ipWeD8afix9qFNNGxZ0Df4Sq1bdL/1nKJO0JZJQJxnYz3rQ9QLdmtlvqgF4HVFc7AvRD
	 6MIZuMkJcElE2LbFbWUD6KA9xEY/P2d7xxnaB+dvYpR7s6W7vBY/OoXb4BkBYOQl9f2yV
	 zBiRz2yogeYvX8qd1jHHF66UXxVuCRYlXVrajzrBwEm7oACzVg/MLGwKqai3wG4jmwzUg
	 tzL4THWV/GXc/GahmudeJsE89hyj5lYZ2u7CxAvuiNa15qsv3Vd+rd0H57l0dzl2Z7hMi
	 QazBPBxP81KF7CmdJVZ2LQl219pS3vALC1jjYwYTFK5xr+B3BA2KCBPLBapHbPW9H1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5aXRqYS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE38606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 08:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5aXRqYS
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e156fe905so1015917241.1
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 00:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804157; cv=none;
        d=google.com; s=arc-20260327;
        b=ZavCrBkF5yrky/9+y7oHB9rhWQKLHNXWHCVqrEO2u3hlceim8enrCUBtfa1L+q/0ru
         bcMollCejyFEIP5lq16D6jb7I9zYbHL5ywrP3yaVMFwHYhnYn/2+qHJe4jF0VVz5nC8x
         u3rQFCp2EVAFbYnm7u7+zrkOZjzRMo09HpZAtAKZK9H+bJkbsrG8qg824Iki5SL7X3Yh
         a0XQ+42IU/cuvGAG/NzG6grMedalHn6KTJvAydlZLOwoDFnxVL7VYxULTzglf5PiuKOT
         wEEi/cHIY/xIdt74Oyxxl2dvTasxxQhFjiFXBtvlz+BP6mfYTcFJVnsNrHmIPa5oNFTB
         tSvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pdX9sgQBYmRlxMjQ2LaJT8vW9DUS/clMK2fAsRue328=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=OgcN2C9AY961eiUGJbRtunXyjyobHaqoXCFUDuxeLztKZveBqcB8u7wxC+LCgJCPOo
         H0i1L0W93f5/PGS08T4C2GzmNTON6yRwgmW27BBPt055flkZMS34qWtGH8wjU/VXffMH
         kbR98magjUpqBnlsZJaXThsLf5IztVZBm2WTkDBJzb6Dz/CPSijM9PD4JHnBceLCVjYL
         bIFqwXcEjg7YoSPFrQTquyetZeDh0YzKdnZXngoR1/nxZ8lwFjuHMFmmNDl6fMlxgtTW
         p4vo4HbezqBUoIVJ/TY9zagCoNwnAMJ+tr26j+2YH5w/Hl5JcmO0Rtzj6uJuyFVovZn+
         B7Qw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804157; x=1797408957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pdX9sgQBYmRlxMjQ2LaJT8vW9DUS/clMK2fAsRue328=;
        b=J5aXRqYSRU6/8hEmLOeDKRmrs9rPFYmLfTkmDI6zmZgWfJhKyzqf0PMuy1dgNxxESL
         6L/ZUCkQJMYs2hcQ2elRs4veeMFZq918Glo7UaP9YDqNjp1n0m2HLBiTal+CpngijL4l
         1CUHxXK5mflMgaaI6XbbeRhges9oHwG8PRXDNXExzO10ffJT0YXPAZtx/QpdC96L/IRB
         DAM5FrarTMK0+gL2x7F6pqWFZkndFd9iDJ0Tk7wRFNtH3KQXVqkSEUagS3fdchf5wRP+
         EAmFUO8Y0sfQdi3OFZ40sIgO/rQBzqj8wdqdW7dCGjSvuFAyPnDv44f2UrFGwUzLcCsd
         kbFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804157; x=1797408957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdX9sgQBYmRlxMjQ2LaJT8vW9DUS/clMK2fAsRue328=;
        b=ayjt56XzhdYz/eCQuAxR8awVIe6nTDZYh3bAcdVmCDK/hLloZP+C/rm+u6pYK3bWn5
         iriX2XhERRAOaNPidPwoxxXQ0aStA7cXccNHpXeEttoOsgzGly9amKJxgqcH1EzOZuSf
         JOi87kRfb0zqCm/GJiC3aq1goqUcwLJhAAaCOL1sS4ke95te373QRr6mOrXatjMT0U1o
         Md6M9R/bUE4eof8hWvLvfIuQQuyRimjK58QPHmOCFTvmkPaMd6NhO7NvUeJrvyPsT5MQ
         /3k4X7exRI10D7+E5EXpzVkyBhfCkeKgmI8rj0o/Z1RHWmXzP5uypCJHZAm8647cK8Jc
         67kw==
X-Gm-Message-State: AB4q+uFOc0thyixxwVChqeZhWsKtMPDVHTyWRPw9eExRrT/JfAsXgldw
	v15wtaihbhMUufElU04WYq87+/Eaj3u+pu+L+a5jS07pzBcfOopn+A7fM+NTOVKcooCPQygrj4+
	nzloaMEx3XJvMbM6irT+6BRR5ikoReIM=
X-Gm-Gg: AZFdTZeU+8VcIKndMs6ixWOJHYm2AGVBA0e+w5pU+ZymG6vTgH/PwkvGBCym3IaXfIa
	XDlfXsJKjYEfrFfVDEP4IX3iSJk9AzBTvKNNUC24W0zh0jsSJiPM7vi7OQdq2V3uhxfoyC7ZV38
	G041R0lrfN8UvNyv8taljZBu+dxlypcITxnCpzsad1EnSJKyseE5gC79LUQQo4CTa4H77o/rUuy
	m4AxxzA/11skXT3LcpfP6xfzK0XmOHq4HKj6bvBy8FTCk2dLba+QUyTahHYcF05ThAZ23SAG2gf
	okRRBbczrBSvDSEhQDR/ZnKfuF8n+lm6PUqWtgYYdHLYR/dz2m56uxHn3sNiv+uXH2pKDtvBoVb
	l76mFl/cPFRmoJ21nq+gwIMNGWN9m4/fb38k4+wo=
X-Received: by 2002:a05:6102:4192:b0:7db:110f:d257 with SMTP id
 ada2fe7eead31-7db31787cc6mr3039627137.12.1796804157236; Wed, 09 Dec 2026
 00:15:57 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <39c1a0099bad4bdf8c63e7d19b54edc4@realtek.com> <20261209075828.204629-1-a2321117678@gmail.com>
 <59ca6ecbb3274653ae2441bbe6a772b8@realtek.com>
In-Reply-To: <59ca6ecbb3274653ae2441bbe6a772b8@realtek.com>
From: =?UTF-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
Date: Wed, 9 Dec 2026 16:15:44 +0800
X-Gm-Features: Aa3M54qjKRb_8ahGMAd114lGeX_QdUr6-2_2Gbz0l7Qg2qmTOHJT0n5GohNyXM8
Message-ID: <CAD2ExEj_-8epN2QgfJSNb1ihqwiF57DnTOZs-VKYkVBcYwi-4g@mail.gmail.com>
Subject: Re: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thank you for your guidance and patience.

I would like to clarify that the analysis and experimental code were
prepared with substantial AI assistance. I am an affected user with
limited kernel development experience, and I am not confident that I can
independently review and explain all aspects of the change well enough
to submit it as a formal patch.

I therefore do not plan to proceed with a formal submission myself.
If the experimental change and test results are useful, please feel
free to use or adapt them for a fix.

My original goal was to report the issue and help get it fixed so that
I would no longer need to maintain a local driver patch.

Thank you again for your help.

Best regards,
Benhua

Ping-Ke Shih <pkshih@realtek.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=889=E6=97=
=A5=E5=91=A8=E4=B8=89 16:02=E5=86=99=E9=81=93=EF=BC=9A
>
>
> =E4=BD=95=E6=9C=AC=E5=8D=8E <a2321117678@gmail.com> wrote:
> > Hi Ping-Ke,
> >
> > Thank you. I rebased the complete experimental diff onto rtw-next at
> > d366bccd01cd ("wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx").
>
> Please generate and send out formal patch. If you do thing correctly,
> your patch will present in patchwork [1].
>
> [1] https://patchwork.kernel.org/project/linux-wireless/list/
>
> Ping-Ke
>
