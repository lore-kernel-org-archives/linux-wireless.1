Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945986;
	b=RK6YaVAXBj1yfaDei/dGcudU710Vr2kmC2+eGV25SVKN2bPjHQzxArJ/KGOjzWb/EHt9
	 yznzc5uY8buf86ZnQS6+SyZzzYiLGQftev/09z2apyRsr3bAyI6nV5Al0OO9AOHxHHe3Y
	 RpdwoQC4+CHrzplDdTTc6TxSej2fP06yNCsNNN4RrsTT4mNMBJTK9Zzr6x+GFWdXFsVyh
	 wK8LgpOh2CqDJ9YVov/pEbmAV1m+RLoFB+HqXnONxi2uq0xQJb/DQsO3WmWCn9MmTaDxl
	 z9w7pBvbj06iU3ZuDXndBoAi74CpF0BUeTI0nhUz3ilUfr9DMOi83p1c89mho/ogxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
	b=vZa565ZuD769Pq6h51R799PbpD/j95wowrPgWZThIZgRkg6IZzC4J2whW8/Y3TyiNYWL
	 wx5AL2qp13AGSJE7X/hPKUrCVEIxRyPnEXTNlfsLsw1qBlKBJVMAZzgL7l9KkTU7+l1q3
	 2u4KH5Ilf5BoLIiP6+XnP6PD0G0h/YUi37Pho7xE4gs8DECMDvvXsrjJ/XoYPEoC910d3
	 ANgZOfHLH44WQ4KTrVRcvNE3JZUqTfK2FHIgNCZj9dKBN9Nr9XoiAWz8Fs70e+sYYYkx9
	 AG7bZU+ZyzTkcXtBFpCe3HEOMZg7ENK94xjKdK2wLOlCdCPQ6KgHbQ6KJbrL46+FLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPxQ79sU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF5E606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPxQ79sU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so456193f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 05:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945985; x=1798550785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
        b=UPxQ79sUWRwCFM25S3mobz6VoEgvHzxEORSqhLgSgxy3ehcT7wkAWmOq2MSmCqstXz
         ciHWUno852uyUR6X4cVHtNjCVhWoRDd30R9hZ8P0rSTacD0a6J0Ky4RASa7ChNfOOM5i
         TOndOxP33Xwhk2xeuqDtMElpxp7wS+FPajz7shR5bEBgpHl+xv0w/LlDkHsOHky5+LYa
         Rt7jiV+8qKxsoJoBN2ZEeA9eImt23yg5IMFf9+0/Jc1anARpCfQingcLqwCOYOxE3v+Z
         If2/GsnUbaH4XL/POfPw6ZVvGb52uC7Wm5cAXxncp7xf/S/RG2S6FsQqMokE3UzGNZFu
         iEzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945985; x=1798550785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbvXMLug7uPWHLuDHo9msuelEavHDmQ/HKu8DD3/J6I=;
        b=Ben1aHScq2mmxOqFps3ZCXWvaJEVCd4EwMUVmDljNQ3XRgQNwa5i5MGD10MPQOan/x
         3LDhU4vQu3CP+Z9rwa8o9XnwLs9wup+3SUw0+y8GzdWWd5L4I4is2JBvQ9ohHCe1JTFG
         2NkGHVY3xtkd7+Ez2v6czrFIw/tq8Jfi8oukTE8r6+UTOz2dBlh5VtA7BnrmSCfu43Ul
         m++02is2tTjJLtS2j1dRoK84cbMB5X7wsfb/WyVnbPu9n582FJ/rJ5r+SkOMP6wBYZhS
         z09uBiQ8fKZ7UvnpR0SSSJI+1w6mh6A11SvgUiiEHBtYBYwW7/uWDAe2tDQMKLqVOu/S
         JgVA==
X-Gm-Message-State: AB4q+uGJnQKJ7fgi6skoV1HanQipQTCOi1RcPH9HFnm6zTa1/E4J73UI
	Gc8ZOuirBluVOkByf9kSRD2f19gy3iTDz1DuQV7iTZ1xciEy2Fz+a/yY
X-Gm-Gg: AZFdTZd3GVSLkzmX483S8BAOWusAJ1z/txO+Ab/Rl7LlwZ7CnTOXu1tE+YGkLCJHPvG
	6jcE5uUGkmZW8X87wCv7PJvKLLuyDmksoJnf9iDOjXZ4dmwelo1rEaO6/rmssTdf9wR7CkLQ9Gr
	Xsk2Lp/8k7JWQEUB9x8OYX3zh+5E8vMupeW+ejug5R9wX3Wsp79g24sEaUAhU2INuQpCHVBud7v
	ykLsv21YrcoxKPilTDpkcPh/sIdf6cFx2ouOqlncw7NgUQmwC1ibRxr0fKLdhOlmSyYtR6VIluo
	kRZaZ4o5FjBg5Zu2wK6br8E0AMljVbyS1TnFyRPmmkXtFKiFfVKzrVYpGjx+UBts1Alsrcwr1KF
	0t6smRJ4y5/+NIU7+fb0wj1z3c4h5RVUzYfyzpcESUERn+F4em3ZX8mxQ5dSfLHALyRUjKFAH25
	kh9RaHThm5e2pukqiQze6JgCgM3Hpxma0dtcjdBXckdY9s9P2BBM5SL+CWK3NfOrS+flZjNhhsI
	CBdT+UFtph7AjiKcDyHV9wWqgw0uxjtzXIjsIbpctjMxjj8bIUThSCEq9rYL1gnz2uHr97EiZS9
	ouPTg/96w3jw/NbOXoWdUiv1YhSMVmmo4VdUZHa5vWNVomfSFrlSJgrETB+X18X+
X-Received: by 2002:a05:6000:2c05:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4effe7bd083mr3964082f8f.38.1797945984704;
        Tue, 22 Dec 2026 05:26:24 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm24700081f8f.20.2026.12.22.05.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:26:24 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: arend.vanspriel@broadcom.com,
	dev@deq.rocks
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	k@chaosmail.tech,
	sven@kernel.org,
	j@jannau.net,
	aditya.garg@linux.dev,
	me@dawidwrobel.com
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Date: Tue, 22 Dec 2026 14:25:56 +0100
Message-ID: <20261222132556.118349-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
References: <20261208122902.176043-1-dev@deq.rocks> <20261221171725.165203-1-igallaecus@gmail.com> <4198bc42-4729-45fc-800d-646132caffb6@broadcom.com>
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

On 22/12/2026 10:35, Arend van Spriel wrote:
> Any iovar sent to the dongle which returns an error will show -52 error
> message. If you built with CONFIG_BRCMDBG you can set debug module
> parameter to 0x1000. It will show the BCME error value received from the
> dongle. That may give a clue what is going on. If retrying works it
> likely is some busy indication.

Hi Arend, hi Andre,

Thanks, that shows it. It is not a busy indication, it is BCME_NOTFOUND:

  brcmf_fil_iovar_data_set ifidx=2, name=awdl_opmode, len=28
  brcmf_fil_cmd_data Firmware error: BCME_NOTFOUND (-30)
  brcmf_awdl_set: AWDL awdl_opmode failed: -52

I think the driver is missing a step. As far as I can tell, awdl_opmode
looks up the peer to synchronize to in a table in the firmware. macOS
adds the peer there with awdl_advertisers before awdl_opmode, and v4
does not send that iovar. Without it a peer only gets into the table
if the firmware adds it from a received frame, and for one device here
it never does.

I added awdl_advertisers to the driver and proposed the five devices in
range in turn, first without it and then with it:

- Without it, that one device was rejected every time, more than 100
  times over three runs.
- With it, all 116 attempts were accepted, for all five devices.

With t2-drop using it normally, 95 of 95 awdl_opmode calls were accepted.
With plain v4, 139 of 198 were rejected in a run earlier today.

There is a second point: macOS passes awdl_opmode the peer it takes the
time from, and only awdl_election_tree gets the master. They are not
always the same, some devices here followed the master through another
peer.

With these changes the transfer also seemed much faster, but that is only
my impression, I have not measured it properly.

AirDrop still needs more testing with this: one photo arrived, but an
earlier attempt in the same run was cut off while the master was
changing, and I don't know why yet.

I made quick changes to the driver and to t2-drop with the help of AI.
They are only a rough proof of concept, not something to merge, but I
can send them if you want.

Regards,
Ignacio
