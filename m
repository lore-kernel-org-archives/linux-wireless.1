Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405986;
	b=rtu5BtI+NwtfwMIkNG7IfwPyAK6b3HsfAg7pO1q2p3Oe4kBpEC7DBhn47jBTjfjX6IJg
	 W55c5mTnc5vf56S24ujslS3rjkZmgYLYHyoEhl+zJg3sCsRZdkY/LwImku5ftF003sdcc
	 +67MCjnkTX4L9/Js8bLKRh5fc/Om218LlSNn0jByilXa1vZxqzFZL0NFJpLeNJHQ4WGrA
	 XZxQXoMXckapFV5wSkcbpc1iRqz4UJ7A6V0pdI3E8akAPlTWyCqPChJ0nhGoZcXfUUj0x
	 9q/B9Y+VOr1eOPBuy7qckqs6JxTbc8DoFAr/+qKEB5wmv+SvLp2i6ymGwu24HtHEe4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
	b=2ka8M4voJR7CvAKaMlkTM2tSDkFxf55vg1+EFTFgeVOHHrWMShDajenAJNtwmd6AN/vG
	 /WmY66RbypyjVtrC+mkHg2/qAXV6V43hkgdFzkfMIbmYwHaPGTWm92tNJOzcsvjXGb00d
	 RjKo1aXU3DaFIEckhCP3BhwARXSlLIsaj4lmzQBQymWSEDqFd32VcodGovGMfvbmd9l0x
	 ziCAiM+/BU0XiJ9sXSDuksWp99FIxm5SSRXNjgkVJybpWh60cTJ6zTES3ZDw97R+SYYsh
	 DxhgNKYTz1BChXmmF6sgDfZGJK2Ik/I9fTX5gV7wQCu3dlyYOWdJPIudYjDf5zHU2Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F63606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 07:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8479f46ecd8so717679a34.0
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 23:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405985; cv=none;
        d=google.com; s=arc-20260327;
        b=nrr8KNt0Tt+QN/xUE+8GVL6kf34oxSPs7TAUonzcBxte3gSOl5zoLGSWuYcW8fiHVd
         9cm5J5VbOoS1tfbA1F0hsRyRBoQIlHiytR82vKvSj2xwF3ujgVR5MhHb2N6yrTjrIbH9
         gtmlcUEVw/ZFKatPiDyVPOE1ukRaPqUX7uyxj7zsG2TograkDQijfQ25cDhY92zzCEiw
         gcJNlpxQ16CiFz4O6oJmLX5wI7CKisjtdc0ANV16Dd+aHnXji5ziRpuz0d+GQmf2VJaX
         Hdd0TllgzxFFQBtPTHIVmEeP5N0Yyz8b04m6lH1gqF4p+Y+FzBPqy7CkbZjsTmAYyYZr
         K9Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        fh=Zgxzye/KRHf/OtUFce8HBLOz85yCRHYv+w6JpJlR7c4=;
        b=OVRL39tX2LtgioAEcQdzRKjPl5Y+01q9QSvXE/E0w5CtbbpvxMbXmBX1WEj8r3dUdz
         +Vqf9Wn6dKXOqzdfVoR6YfxRIEE/aSk8/UUksDxFiIBTKL8kh1twKjmdkaqTGsLjXcZz
         M03SH87JiCkPPsS9qd5GbQY/rSFIUvTPF8M09f0hndPE+LCBbeVEn1aLagMfbJXN34QU
         aUEN6B+eT2IdB1PpS+jva/IEZ5xGtY9agvlG+m9vv/bq8EU9t1oPqRtQPFzOc8XoTDG9
         z5JsBC65cAscoOL1KQxKa6GS6YywMrjM0d12CkJHrMGxFYcqkbLQDQ+uekVNbmVoF2r0
         U2oA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405985; x=1798010785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=JLHWOFn6JpT6TuUZAFyXR5l8po76O0/n91eDddWFs32gsWPQEnrbUrJer+dFW2upgw
         dCIAGdgR+ikKHPpRAS9f3DslpfxY3WEWP1ZG5s9f4lWhZHq5ShFw0GHBJ7ko2OqNvc4Z
         ctvnaHJjxBERQ5p7zotVg+7PtcZn8VN6TVrUY8cM/q3Wpy8ljM3T9kLRm5Wp6KoZDRaw
         I/P+CCRD4xjm1h+unbEwkrJf2cdOZtdAF+xIxhlsVuRpo/ePJf6ADjMv4+4wutZ4HBym
         SQLHxZ/gH7AbtBWxHi0e+j5aXDxIp4zalU5rBiNNzuKO/X+QefL/EZRXpCNqX9l/9yqG
         xP7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405985; x=1798010785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=OFF1JHGR73d3XmP6f57kHrBvLlvMshWHNXwsemysQ6XdZRp3IJUhXN+UcSCNDC450N
         tl6izE2lLRboguxLxQ9Sv9FWU8IJFCNYSf0Xl89x9Dy+l1q7UEypwkT3aCPhJyr5jmXQ
         1415YUDjBKhNWSWxVA617rfMi1rt9COzJ2AZ3uhy0/FkzsF3A2w17cqe4N0EOiaY/4An
         PgaDdr3bcgN89JyKaFr3FfNXNQNJQ1PfTJZ0HCKBw1A25QClB+mAN+ZLjghI0rnox95u
         2UQK9Bw8CBY0VzQl+vTOSlEgaSVsUdf8xkMyAz1hPt44U1g86raym1R/ryCKq52LwFg2
         6yIA==
X-Gm-Message-State: AB4q+uGL2r9u4oQR58yvVdLUzIjIkiNyzYb9k+qPVHy03QnmqGoIyDjj
	aeIQJKewl8Db1fJNyAxZciimSY1M3h9soBbBXIZeJgMz5U1jhb45VjtWUGCtyuouJlAuXB/P7Bk
	a/frX++R6L0fY3JyVZdqLlTAmoCVGk/s=
X-Gm-Gg: AZFdTZf+sFSDDm+nE/jnSYlwXngKMN6vUH1WACrfMn16IJld98FTo8F6KqcOdeW9j9h
	YeUk3xnNsi9dfZb4Yf3P3KN119C3ZAf8futUYNFilC8+w+cFLAv5IwDkTk1z8CgTEd4N5CPSXYU
	KcrMfipdmpNzVyEv0az3JPzx6ySkK7gsqbQKtp0hXyvUaQedya7e0L2LoQjHN/oYDV5AuBWjqwB
	ia9tNrd4Y8Lcv1ZnrrMOeSKWEAu2qYftJ/f+N0xeHUtbMp5orURDt9hnD06Ebrt44DckUDv2dlm
	rg+I0E334hKVDCxKM9bPzJe9E9FkETZt9mIx56DXyRbtUpTkKughRt0y0lZfe3idn5UTd+4Vtru
	4xUoqkZRql2k8cOPZFCdxgDP9jgtyg+6Ic9y+TQc3tMhFZI3JXdWVd235PegG1U0cECjk7HlMKC
	ytAGjFOjVRNW0p1vlBGre74stLqQebAqn2GgtNZsVgjqfU/8g=
X-Received: by 2002:a05:6820:624:b0:716:d887:17c6 with SMTP id
 006d021491bc7-71fe49e348emr1237722eaf.10.1797405985413; Tue, 15 Dec 2026
 23:26:25 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
 <20261214072718.2754386-1-wafgo01@gmail.com>
In-Reply-To: <20261214072718.2754386-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:25:49 -0800
X-Gm-Features: Aa3M54pc4W8EoWKY5mDSy1pKeTuoE12sH01r_B4LXwVFs6D4fPM5_3fp5nBHMJI
Message-ID: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 23:27, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Jie,
>
> On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> > I have something similar, but completely clean room, not sure if
> > disassembly is going to be a problem.
>
> It is not a two-team clean room. I read the disassembly of wl.ko and
> compared with register dumps of the running vendor driver. I did not
> use vendor source code. If this is a problem for upstream, I want to
> know it early, so maintainers please say so.
>
> > Very big patch, recommend splitting it into:
> >
> > 1. pmb support
> > 2. bcma support
> > 3. small wifi driver.
>
> Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
> binding), and the driver as RFC with the DT nodes.
>
> > - I have set of patches in
> > https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
>
> I looked at them. We fix the same three things (revision >= 128, slave
> port at 0, window translation), only the code is different. Mine also
> resets the second master wrapper and pulses FGC for d11 rev 128-132,
> the 802.11 core needs both here. Two bcma series for the same fix make
> no sense. Do you plan to send yours to wireless-next soon? Then I can
> rebase on yours and send only the wrapper and FGC parts on top.
> Otherwise I send mine and Cc you. Which way do you prefer?
Doesn't make sense to have two people send it. You can add my
signed-off-by for the patches I put on openwrt.

> For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
> two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
> so I keep the mainline one unless the pmdomain people want something
> else.
>
> > Naming wise, it doesn't use brcmutil and the structure looks very
> > b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> > change the name to b67 like b43?
>
> Fine with me, I have no strong opinion. I keep brcmax for v2 and
> rename/move it when Arend or Johannes say where it should go.
>
> Thanks,
> Wadim
