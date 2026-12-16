Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406088;
	b=ML6aD4CEGIBBIgNu4Uat7SZD4xRbPgU059eK0S0JY4FOYQHdNXcHe3SIObo/IEKzap6H
	 kg7lf7zDoWccTGvipIHwobGBpBNsTSqZnHhW/OUFUJMiIKWTu8e/tMEv+H1ACOsquvxi4
	 zgFTM8yVUrzh5j18zjfYdybeHlmEiEUlBLAnf5r8QSLUSemhd+zq/4JJWLRr3jvUN3BSX
	 71sLt8DzKjKiyc7dUbV6C3dTv8FOCo/yeokTPRjRTqzrfxzNuyvw/zUg2EVVw4Vzbx/Z9
	 0TFG6AJe7rkTG7pNq4pz6eJACUJypImu0hP8eBHjDVdQwJ5N9lo2fpEVcGfzUYnj5vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
	b=hgUmb3J1LRowjspuPx+cll9UczH/FWOWoo5o0unLaSg3EewL1pxrYavKIR7OVbiIfYqc
	 I+0i7ObGGooe+Fhfyw7HVcnCpHXkZvZBmiBtP3ryTWPgRvWSHkP1LLOlT8KFrRj8jo8z7
	 Svyy08OW2GvbBrb9QXBLUy9GMMj7GreAypa7ImPt0zcsAKmSwzdCYVxEX7CE5SIobhAav
	 hYFj/4bviptxuuSyRJdn78gQVeyVY+HT4ezLXNwzXDpZQ4Y/BNCugGhrhMKbjDxlflBLG
	 xZ/c9idvf+fHpygjD344Nqnpmp0G+A7vpQ86GqPU843KoTSZX11PNm6pPG9xvlLKgRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC2Q50i0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25900606A320
	for <linux-wireless@vger.kernel.org>; Wed, 16 Dec 2026 07:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25900606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rC2Q50i0
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48ed0b68895so1125224fac.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 23:28:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406087; cv=none;
        d=google.com; s=arc-20260327;
        b=odB07OZK2SeB8uGkZoPXgyktqFyGQnVXCFmp1XzjfrQoA5qdmGIWECQ2KAqF/8qcgv
         bguCmyUvyxPsVzac0z9JD+jHQHsxLRIwfpITiGr2PjsFgb8z2xrWDpilqR6jeRl+qGR7
         YJiZ5VyiP+VL+w/j7ijMD+YU/xwkP2OTA2MHFpVUHx+iXNOmbQxa1VoAm7rV3nlBpurG
         F796Iqhcfs2sLWwZ8a3WNZuf+pAsXX6glsQHxjSdeB9/l34IL8m9XG5An3TVWXgt2vI2
         JF/Qyxvo8IKc4nXZ1DItj2AqGFgL4fMWbWvt0CxMVEjjmCpJMfSpikNpTtE15PicvpTE
         Zxvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        fh=gJ1M7eMwItpwg/Fon371csv4kR5L7s97vKVj+YXtbWs=;
        b=L/y3aaPlMD9erHv+oXy0L9Un2Peb/RXQ3wwIVqRw6DBNuwKpwu59vUevc/ji3zgAmn
         ZKHJcsNOAqWeqzmJWTt1qPk/dEsFWMEkyHa6CNkHTBMXe2DKmrobams4LKeJmVpvuGPT
         soaCsXofAD3YIltxHPd4pgeWM3ZEC0j9S/QcN1yWSLmwcENOMejBeUfFsUZiNGZcp3n1
         7nQG0FMECLRnPQJepRED9Tji5rYV5tlH0MvIjgj7NRRdR0Y7/sqDXCMJ6dtjyuIct4V0
         n76Ro16XZ1SPg03ONkL1s5UcOVg3i2Fxybpb0aNhslmYrvU5JBhNCPmZzFowSRKMvFO6
         oSuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406087; x=1798010887; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        b=rC2Q50i0mcQzZWiJKpJNObyYdbvaIBCWQ2IcpX7rfffwOJm+vkMwoM3puQcIzyypp0
         7Oc21UyKhlmpyAWhqYCNxkO8i/vSGYwyLoGV0JcaOZDZvxDpM9DJFvlwIlRmlpaSnal7
         /c+8yG9/oGfJ7YyAcBTVO+yUZrOz4ISCdmYv7og6uhg2n0aMWoS0OM6geT0slCmAIeOP
         FHIVQnNV7L1qvjIB730DAPACM3jKqZPDptd3HrXcN4RqG9S4dqLChxKqu6638+/YhWlm
         dVCJnls5knoRCqobn0/7gsio9DNj6o0dJpGSKvQaFKqQ2GfS3NuXMGMaalbbAB6AVDOb
         2J+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406087; x=1798010887;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ulCYhVh1uyqawuPhIyT56Hnnx/cuXSoBrliXo5pDCZA=;
        b=F9mZthYwyawix1F83sobvnXz249J4cYhrhZwZJioQe/LKHwXEYgTalcXnmttCm0GtS
         cD7oJsbUTcid6US3C9HbYDQiCL98keqYgzrtmFhHgYzXoBKo1m2kRVV+GvLIKW3BoyOG
         SniJu5HSeF58YQc3s9lOwgtHm8k+c4slz7mvPgyBCsKwVA1IvlyKOZv1XI2HYw4QLWAo
         M/edI/rbfTlGXLCWjxD+EkF8CFKYo9ZhYtJDQS2Ok03edOgp1leeiRzdfKCUli/Ababn
         a8xvFLpjKfevfUnFXp2tvo6qeLOIMhnqRGGNzMsbKXIol9ZNEnzZWV6QP+27LQs2X9ON
         9KHA==
X-Gm-Message-State: AB4q+uEvIWRU748eTCZyFzngXsOyPiQG4dfoQLHq4Ol6tFJCBjQnnTnD
	nDXSiTwapo8+a0W1ZsGdfu7XYq7oA0UCY/Pq/Yc8FB0+u4+/yErf+PeD4uHn6gWYLG49n6J36pe
	h5q8hcjJbTLDaKS0vCUHeJFTt9adBx9QOlLYfwZ+5mA==
X-Gm-Gg: AZFdTZc01VONPjxnpzNfWryYqEftcVxTV5/pGU8G1P213a/xPo3GpwHFKcULwuc4MCG
	ml/ZHGJHE0ChCYl3+mXOlSQQRvjCVnCcf7iscEGqk75epr17I6QxRQH2fNunQhsEdCvWmlyqpNq
	wowbzKu+1uZ/1v/S7kNobubE/GXIj4OZWiHfv5SSGhhuRaziZ/itxI89tnpGDKv9Zaq0qLerta4
	a9VSLuyYsVfxTBi9/ij6TZ4LrRUjkZwrUdJt973p3ypoy9MQcw+261KFF75Gy/HOKNkDSFVKiRV
	3LjAt4mgq3MwaSS3xWb9eMngrgiJoj2YkE7cN/XOyDspp8sr+kBPSQukovhOVsB27ZY+0AuIkmu
	PgZR2u7Qo9b7Z+RPwv85IhK9UiC3eWvAVnXr3ZfXuJuBUBTcq8HskFqGJMcbxlU/JbqCSUDiVQL
	bZYSq88uljBu95IUn3/uuLZ0eZWbD9T5mlUiT/sqHDHy4P4yM=
X-Received: by 2002:a05:6871:c687:b0:494:8220:8349 with SMTP id
 586e51a60fabf-508c2e34f70mr1828494fac.26.1797406087122; Tue, 15 Dec 2026
 23:28:07 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223908.177979-1-wafgo01@gmail.com> <20261215223908.177979-10-wafgo01@gmail.com>
In-Reply-To: <20261215223908.177979-10-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:27:31 -0800
X-Gm-Features: Aa3M54ph5htoXj2tlTURhaXhrG1HB8UAk6I60-rvoC5nmU_eqQVRZuJcLP0YBQU
Message-ID: <CABOQOSXgp1RWbsW+JUeAUB6p1Wvk5mDf4iLoH132TRFjcYxyMQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset
 on d11 rev 128 to 132
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Arend van Spriel <arend.vanspriel@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 14:39, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> The vendor ai_core_reset() calls _ai_core_reset() for both master
> wrappers. For d11 cores rev 128 to 132 it clears force gated clock
> right after setting it, and pulses it again after the reset is
> released. Do the same on both wrappers.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  drivers/bcma/core.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
>
> diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
> index a38a9fde140b..cf544525a1bf 100644
> --- a/drivers/bcma/core.c
> +++ b/drivers/bcma/core.c
> @@ -88,19 +88,41 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
>  }
>  EXPORT_SYMBOL_GPL(bcma_core_disable);
>
> +/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
> +static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
> +{
> +       return core->id.id == BCMA_CORE_80211 &&
> +              core->id.rev >= 128 && core->id.rev <= 132;
> +}
> +
>  static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
>                                   u32 flags)
>  {
> +       bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
> +
>         bcma_core_disable_wrap(core, second, flags);
>
>         bcma_wrap_write32(core, second, BCMA_IOCTL,
>                           BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
>         bcma_wrap_read32(core, second, BCMA_IOCTL);
> +       if (fgc_pulse) {
> +               udelay(1);
Existing code uses udelay, but I think usleep is better to avoid busy waiting.
> +               bcma_wrap_write32(core, second, BCMA_IOCTL,
> +                                 BCMA_IOCTL_CLK | flags);
> +               bcma_wrap_read32(core, second, BCMA_IOCTL);
> +       }
>
>         bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
>         bcma_wrap_read32(core, second, BCMA_RESET_CTL);
>         udelay(1);
>
> +       if (fgc_pulse) {
> +               bcma_wrap_write32(core, second, BCMA_IOCTL,
> +                                 BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
> +               bcma_wrap_read32(core, second, BCMA_IOCTL);
> +               udelay(1);
> +       }
> +
>         bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
>         bcma_wrap_read32(core, second, BCMA_IOCTL);
>         udelay(1);
> --
> 2.56.1
>
