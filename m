Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321816;
	b=cGXprOitf/sBopWloiPIVfKn9UUpaJzK/KvMIBRX2btIlEKZTV5ZgyPPNh/6bmv94DVx
	 NWUEflUPTG+4UXzv0ZcOaZKuOjBlb9CNhRnGsz3ytSCP1CA2MwdwCgXbukcV1IpAg+OYA
	 NWYDod+oYQhbePllCDpUef+Mc149f26NXU8MnVGatV4baXU08FBbT/Ei2Sl4eteCBI0Dl
	 aNvPWxxeXe/L+3s1TYn2twg+PEkjtbSHj3YZ6MBqLfzHMcPGZ6INdsaiTm0hW9ZBLgtY7
	 4ILQ6eauNUs9Zr4FlaQI//g9ZCbEsVFFmSDI7yIQbru/BW7A1fKjJS4JJJx1eBnzH+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5fLNaZM+2VMcIC7t8Gt+GCuUqidV40shd2TFI9X0kMM=;
	b=zNbM4xOGCw4BbMnIfrhAdhHgVPrPEIQybuj3R4GFK3eHqSpvtPsJ8fF5n9/oGCrU9PqX
	 Y4dozLPmr7B7avWf9wxb1pRCtzCbwSvDwBrDY6tP5HtzdUj0B8ixeyH00bcGlItD2zEuS
	 Eo9glytI3+JODzzgQzY1Bpk/fysSzBJwdHYSMTj8RQIVnQQFQrcKDdtriObNa8E06iKAF
	 N7jiTgicLz22CQGvQ1LsLNXFTROmdBumJgnF5/eE5tYAAuyMXMN1nymBrJl5+yd1aWbh/
	 4wZw9zhGUNBkygr3ha+H1mlS4UVLE6/3FRYpTJkXBvvfamfuOc8ggFelIGJKJ90v/Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pXeEG+Ao;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C179606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 08:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C179606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pXeEG+Ao
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57ed77076aaso185920b6e.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 00:03:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797321815; cv=none;
        d=google.com; s=arc-20260327;
        b=rs4uRfhYRXi5B2+vGXz1D7mEdh/Ws5Oxft/caGlEYtlUn7pnbqpRw6c7KjstVK+rl/
         gBd5Z+kS7F02kT0uQh6ez7kSjsC3w/q64EgnCFdV22RQjlt3J0/0CDy10ghAKMEYKjxv
         BgY+p6lm/hZsNsCST8vwzHmc6nLNigiIJtCxT8K7Ce9etw+Jx9vjDBgzp7bgzK1upDPs
         LI83wgweYZFkruoRu7kXAA50SeHDtR5gRILe7qkzf5YAh4uQqhC/2CAb9xp5rMafCoJM
         QrujFdUEuvn1iO2j5+MLu6T78dS8P4MigbiRgy8nTdo3KW2cJaN1MBk4csGHhQnsT5YX
         X3UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5fLNaZM+2VMcIC7t8Gt+GCuUqidV40shd2TFI9X0kMM=;
        fh=+AWh9F3kGZVB9bEtPj1uq1TRi9YXUWmJ6T4ACEdRmpo=;
        b=We3IrXTTqUwLO2pX2xbmDtQH1J8C/OVPez8eJgKOE1xEAG/X35hgFsYzhm61AdxYnQ
         ddz1CU3eKPfSrwVY1NHG/edGoenI4HH2xPiG6ruiVrmLOG0MkxId9FFj/XJ1eCtm/ot+
         3eVS2MM5z5sKQP+TAw3FJ4nQGd+7+qNJbNu8UJyrq3dqi/JPqaFQGbsmWAAt5pI1IOa9
         GZ4hVJOOU9Bta+FOfHa67toPLt5/JTocTaaDr17T9ZZV983RvWU+7x3k91+cc7Y0bhOn
         APCKZ0tTQszQ3wZPSu39PGcImBlqhCSCUa1agZBSa9rvQe19RDE/O56zlYAipX3vMN5u
         o1yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321815; x=1797926615; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5fLNaZM+2VMcIC7t8Gt+GCuUqidV40shd2TFI9X0kMM=;
        b=pXeEG+Aot1T/4yhACk0uTW0ORCgLVrP/SC5G8+O/osl7PHF2AIxNsBM3OIGxtHKACI
         xWfn+s9xlxSDw2XKzw9W432TbyO7Ya0d7yAmCvXtsesCr+u19JpdOIQEdeA99Z3l3VoE
         y3pgDJEPH/TsXZGz49AdzXa5CZyVzFSUEprXttMMmug/zK0gtrFg0m8/wa5kc7btw8Ew
         YgFG/eeAEicM727RyCSvE8xE9QfXaLPmTQ8y5E5UQtFH3gITf62T7fX7CwckXa/RopiW
         YiLNZHQdnnmFE49rFfNHtsc3zyN/SMjnFyykDZIhQIySTLW6TSTN3yrDLXWiKkwYbLRt
         +VoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321815; x=1797926615;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5fLNaZM+2VMcIC7t8Gt+GCuUqidV40shd2TFI9X0kMM=;
        b=OjEZh6QOPeonrhOJ9Y8rO85tpnZppXPPBVKvxuOoZu/DHlG0tnljQxScSvL2TS2S/S
         JoJYM2uLkufoPdXXOLzUcXvXM+iJAkHYFfqbAgzjjpyerCwgHfGTac2j/6wvRxZqh3ub
         UdDnuVmN2mW1TdrYfymRH+hkMTTwdNay4iSMm8ZGTTQrfDeolLRxjWNGYZ4pxDJi7sYt
         ctWuJIajK92zxFUD7gzek+vpBfvVsBp3tQfLptfdNmDETV2VuZ1SbxTm46Axc1PCzwLo
         qWsHDnS3nVcbNrHgE4roasdTBZDOs1NlDKBPWyPWnIOuMWO/g57Uh8X5SbSZN//1/cSB
         QYbw==
X-Forwarded-Encrypted: i=1; AL+hErHmDrxlqhaUlfvvnKikE2NWGqZYhDmtAS6nXy3qxpnKWXNK/q/Oa2fc1HPlM6qaCJ3NT60uuN3omWgijDZXQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dAkhA2v+xX6tT94gEFgD8gMGuQHL9kJpwoAJVAQMZwW1It6kt
	QjGEgTPMRVaLZ4bU4Pu7LNdh+dszCL4NmBlr4N0iww28YgiJ4VJeTFsy21jb8uoMM8nnC2XjcSw
	JRyFv2NdvpmGsa2+HzNY/JUrXSUAlxlvOXM0wxw==
X-Gm-Gg: AZFdTZdmJTI3f6+MStMbm2bIR7eT54/8a29C7/5vI4/QVE/3HJz7iYSk9985mX8yx2h
	hs1/qJhX+JPx+UEVqGNuRBUwb5teVfbNYXiUbmQY9QnIxFdjmziepJW9Hx9Gr5X+0Uc3tsMkIA4
	SmWt4DCorPOp7GYrhNkDO5uC/xPQu/7FPQEhvp4LbkCGFomPOJRgpC7bPCHbjMVDSdZVcq4eKYj
	VIqVIKVJZy4h3ZhLyk8rwVTe/PA4BWbGQS6NzJ1opjpOaq5bvJQZ032NG8p1jYgnLFjrYpu0BZ6
	UnikZ1hv885G1FjahiZi7DuXBXdgiXCvIl3DH3V3c/QfME79uMWYaxZEAzKtkJDQq62YXJasFH/
	K3hdLsSIrxjl8OAmsZljBR4a4kEw4hB/M6hgOYQUe1pu11wjsMhClWZNk9a0ecr/o
X-Received: by 2002:a05:6808:6416:b0:573:4ad5:7e4d with SMTP id
 5614622812f47-58040584dc0mr1078062b6e.35.1797321814971; Tue, 15 Dec 2026
 00:03:34 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215073614.2273048-1-andreapesaresi82@gmail.com>
In-Reply-To: <20261215073614.2273048-1-andreapesaresi82@gmail.com>
From: Andrea Pesaresi <andreapesaresi82@gmail.com>
Date: Tue, 15 Dec 2026 09:03:24 +0100
X-Gm-Features: Aa3M54pVXJ5w1s-X2HqL_2t9JESsPunDVChs3kwFqHhBgth396OhBXswcNWGkvw
Message-ID: <CAJnxiU9SErKRdR2o1+XmNVLcOu9qS_E7RetizdG9wG-P+kVNQA@mail.gmail.com>
Subject: Re: [PATCH rtw-next v2] wifi: rtw89: run RF calibration after a
 channel switch
To: pkshih@realtek.com
Cc: kevin_yang@realtek.com, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

v2 is now tested in station mode too, with the same change on the
out-of-tree morrownr/rtw89 driver and kernel 7.0.

RTL8852CU at 80 MHz, AP moved between channels 36 and 100 with channel
switch announcements, five switches in a row:

  uplink TCP before, on channel 36:           895-899 Mbit/s, HE-MCS 11
  after the first switch, on channel 100:     884 Mbit/s, HE-MCS 11
  after the last switch, on channel 100:      897 Mbit/s, HE-MCS 11

The station associated only once, before the first switch, and diag_rf
shows one new RF calibration entry per switch. I did not measure on
channel 36 after a switch. On rtw-next itself v2 is still build tested
only.


Il giorno mar 15 dic 2026 alle ore 08:37 Andrea Pesaresi
<andreapesaresi82@gmail.com> ha scritto:
>
> A station runs the RF calibration of its channel when it associates.
> When the AP moves the BSS with a channel switch announcement, mac80211
> reassigns the channel context of the link and rtw89 only sets the new
> channel, so the link keeps transmitting without a calibration for it.
>
> With an RTL8852CU following an AP from channel 100 to 36 and back to
> 100, both at 80 MHz, uplink TCP dropped from 734 to 105 Mbit/s and the
> AP received HE-MCS 1 instead of HE-MCS 9. It stayed so until the
> station reassociated. Running the calibration on the same association
> through the diag_rf debugfs entry brought it back to 634 Mbit/s and
> HE-MCS 9. A second client on another chipset kept its rate through the
> same channel switches.
>
> Run the RF calibration of the link once its channel context is
> reassigned, as on association.
>
> With this change the same channel switches leave uplink at 649 Mbit/s
> (638 before them) with HE-MCS 9, and the RF calibration history shows a
> new entry for channel 36 and for channel 100.
>
> Fixes: edba3f107844 ("wifi: rtw89: implement channel switch support")
> Signed-off-by: Andrea Pesaresi <andreapesaresi82@gmail.com>
> ---
>
> Notes:
>     v2:
>      - run the calibration from the caller in mac80211.c,
>        rtw89_ops_switch_vif_chanctx(), instead of
>        rtw89_chanctx_ops_reassign_vif() (Zong-Zhe)
>      - drop "chan:" from the subject accordingly
>
>     The figures above were measured with v1 in station mode, on the
>     out-of-tree morrownr/rtw89 driver and kernel 7.0. v2 makes the same call
>     at the same point, since rtw89_ops_switch_vif_chanctx() is the only
>     caller of rtw89_chanctx_ops_reassign_vif(), but v2 itself is build
>     tested only. A channel switch in AP mode goes through the same function,
>     and I did not test it.
>
>  drivers/net/wireless/realtek/rtw89/mac80211.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/wireless/realtek/rtw89/mac80211.c b/drivers/net/wireless/realtek/rtw89/mac80211.c
> index aea06272b..010d5698b 100644
> --- a/drivers/net/wireless/realtek/rtw89/mac80211.c
> +++ b/drivers/net/wireless/realtek/rtw89/mac80211.c
> @@ -1528,6 +1528,8 @@ int rtw89_ops_switch_vif_chanctx(struct ieee80211_hw *hw,
>                                                      replace);
>                 if (ret)
>                         return ret;
> +
> +               rtw89_chip_rfk_channel(rtwdev, rtwvif_link);
>         }
>
>         return 0;
> --
> 2.43.0
>


-- 
Andrea Pesaresi
