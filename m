Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218707;
	b=lYLMu8u85WLpWtKc2HRU9TobV/RtO3+8fSINE6FJSrkL4Epcqv8s+LNghOvF6JHCoshk
	 NgXrBxtNwvttmVPaedgnjujmii+V4gkyA4/5jRAKm/ITzGZYhLxKioeRjiUGiROwrGdUt
	 vPy1YTQcEAviLy430wLuVZqJ6WFsKA6aOUX5iDvGAR9YYBon+los2KeVhcaxVH+GZg5Tu
	 94eRuqL9O8U4j5zDlyjwS9EPDt6qK1J8QFbNdRNv/mExyav8dsM+w9G4cya6DVZ/LMtuB
	 PsyPl9PA0TNPqdCm80QzVlD5VE1qjE429n34bGyvGpvqe3pb/aLAZY9C/ttlaX/KQGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
	b=OWhuA8z87RP9M48CE+Pj7B3Fejs7IjPQqODPFnvlmiu/5BG5T1dfu8/96YQKXyTLpatB
	 4qCD82AvPctQyk2ClTK3UOJRw0z5OkUq+YLxM7wiGC8Sui1LSu3pGoUdAajqRVtl8TznA
	 du/BdcSDsvadApOLgt/P8YxA+GJz8/5UDcekRp7g4VA1F0kUAilz++dQT5Xi2aZLIP5FQ
	 gtwpPnE2tHDt4hfG8Kx8tQaQQ9l3u5x4dFEdZpaZqwuxvZ7b1j7vOBl9oS1dQG5VH1He4
	 lceEJXRXgnNRQne3/sDicW8PzGN4Nhk6w36PlF/5u0o7JX7nJlPmja+CvsWcEw4Z4lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtDUceBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997D6606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 14 Dec 2026 03:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997D6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtDUceBd
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso866692fac.2
        for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 19:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218705; cv=none;
        d=google.com; s=arc-20260327;
        b=Q2syUNh6dcMbNqwAfoB9RHTmxwqF6mtO4D7YhDMSdsUIojr9ejalYI2vxbdPnljqpx
         w5f4AnxClqFeoQHJX3UohahSFH2bZNQRa2rMR5xYcSaoM1F7bcu8JdqB0nGpTdjruGtp
         s4lwbVeHFpq8PH32oV4AKLtwAqQz5vwtFqCqocNIpMHm0C7Xoau4IxhWhysny8OXfiYf
         2NgRBV7apShrTFuwzhWur0Q1VQABFdoRGzm8aygyRoL6DYbq1njqsJvx+OkwqpHXanGC
         moOgJtM8Pu7RnjizSa2lm2z/Z1+/72aRRdxF7dAqHR3ZroGjR0ofnbeEP/RiOXsk+1d5
         lwYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        fh=REv2cJL5DYi3JhXnxTmaR+zsiw6siP8AY5STPy6klsE=;
        b=ftaQ1/5zh/4rtUkUkCTvLUWqPgTBJds27RYBYMn+NTQHufj5lRkm4m+SVFpl/sVgEN
         zjqJ31udqTLliXJKZt9HJFKZ+uoyo0uzKZsSleoHf/GNibBAT9bpUNmCJvht6fCfSYSO
         8JsqjmRKnQHSstSNV6SeRStt2qClO3ZEOvvaMJj1hGNTnn4TLVK1NWQOdVgPQ9tcmc4U
         wGOGz4UgKpUtMsF0APfI/TqCueb0ghCWU+ELbbnTWHx6AeqMnZTGjBZw8eQ4K4N1FzN4
         Wk6ApwkOdE8L9EeR3S3r6Q9/oafRBjZmq2cjQ9Ku321QfiXPN4Km9BV+Prr8ddFvAPIe
         H9WA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218705; x=1797823505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        b=YtDUceBdXpBvyeVxbJvpUZ/2ceRfcrtmaaOKZmxZv6cD75ksOW6VhDdG476kPkozJq
         RlZ4crjLTMzjDKtJFasC4m3MLDpfVql/+VUdO7lDhh0d73/clUs9se8OufDLNkWME051
         QI5J6fSGEHYfyKzwnRA39PnbgTJIAb/SqQLjFEZBJTwCcXzI/q/LrVEchHlkzWC0EFNW
         IyDhZ1NHn9SdfJhtJs6kflJ6j9OQmhyEKoNerR1scRPuSKFlmW8K7VshNQWbBd4NrkFO
         c5JUa1nSDe+mdufIjqCTw+elFRqSCUXBqxja7aotpvkb+rK0eQRZATuX6oxZ1KjII/3Z
         lmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218705; x=1797823505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        b=Vx+R5NkDsgTpXAXxtLnUoRAQWl7Luu1z7E11QOaOZa0+vQ180MGTc+1dqRD284Y9Pe
         RH3q1Rl+XLwCz5moP+br8PcoSg3CfqutSC04A8+9Ru+qt4R9MWbzYy5d5B1iTUSXVTRd
         nY67989NodUWyBhevyYTmw/sRbc1BxjLsYViWMpc6n1B9d10q7eXxam5PkEOANhslCck
         CguqUuGjWUbPLqMHLSLR3l4xp2zmW2AeDE+BbMjRzCzLgnr7c3QvMH+DRvMiJ+v8cfGR
         2GEGebycXPo+gfqtV7vKosXnNMle8tjyM6mJ7yVt3dnbtomFcSIRvo0MLHTlw4KPnAud
         XiOg==
X-Forwarded-Encrypted: i=1; AL+hErFYnpU0nrY/ho2uDlYBnOtegF4AlaAlckQ18Njtn99OUnv/cmSATkLxlha5jKfNIpTKHWEdF95lbc3u8hZPAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+gEy7+JKCVB/CDTxIT7zQ1IWHXLA3m5CAziAx6N3mAvuFp8/g+
	1B8OFQ1IpOzyluftlxF/8mRVmJ3GpbWcT66W+XzdlK1Cgb7YWSfZDnoa26FZnhadA3Zb9KWZJF3
	+faFnqNExeABQE2P3lALGWQmdKHUpFYo=
X-Gm-Gg: AZFdTZdBhTYQWNkn+GJhNoab20UszfKOhJ9Zp/YpwHJKPqfbZ3UYWzyezGOdzxldhx6
	wnzcb6XPJRP0KeZJo9I/iNwrQPH2NP/OfXMmrPkpVxnRk/cz4JurDJodjBhCOo9Bi8My+766kbF
	YUf48lvWOKRwlQ7yeINpfzrih9CM9qog+/I+rJN64rjtJXhP6NH8Lwjj1A8HqL/tWuvDC1xnk/D
	1jWkEcok2NdP5z6+21jjr6IpWNndX554C2NIyg/1AjSjCFCLmA3MZ7xuXRgfpNtWMd0nuoeTK+t
	unLUDgTA2s2bXboiKQ27PRww1dgVjjx05wXhRKbo4VRpYijtCHMN0iq0AoWjwX0y/ZeJbbQW6IF
	C5r+ieCD9hylrPvKg+oIhFPXwJWKrdOzlxbsAXP3nykQQt2gDQmSm4Cmg2Fikw6Sn1diCFY2HRc
	HQloMWBmbmsOzN8PgUDPBrk6WIaiku4wUIbrMa26clImhkdGkBaQ==
X-Received: by 2002:a05:6820:80a:b0:71c:20f4:8a31 with SMTP id
 006d021491bc7-71c5fc526b7mr5433829eaf.71.1797218705479; Sun, 13 Dec 2026
 19:25:05 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it> <20261109-bcma-ac-rev1-v4-7-de1262c18b54@mythread.it>
In-Reply-To: <20261109-bcma-ac-rev1-v4-7-de1262c18b54@mythread.it>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 19:24:29 -0800
X-Gm-Features: Aa3M54oJAEFo3mrbBNKMqy8a32POzdqD7wQKEsaNEcAmqhdiWBoW3IYL5PVH9u4
Message-ID: <CABOQOSX88gp=TLkoUGe_+mXzdQXNw4ZM1fMZckETpM-kN7UYPw@mail.gmail.com>
Subject: Re: [PATCH wireless-next v4 07/10] firmware: bcm47xx_sprom: read
 ledbh4..ledbh15 from NVRAM
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Michael Buesch <m@bues.ch>, vit9696 <vit9696@protonmail.com>, ville+git@takio.fi, egc112@msn.com, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mips@vger.kernel.org, b43-dev@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 16:09, Alessio Ferri <alessio.ferri@mythread.it> wrote:
>
> Add gpio_ext[] for the LED behaviours of GPIO 4-15 and fill it from
> NVRAM ledbh4..ledbh15.
>
> bcm47xx_fill_sprom() is reached only through the SPROM fallback, so the
> NVRAM of a bcma device with a SPROM of its own is never read. Add
> bcm47xx_sprom_fill_bcma_nvram(), which bcma calls after extracting the
> SPROM, to read the variables the SPROM has no word for on top of it.
> The bcma prefix lookup moves into a helper shared by both paths.
This patch causes bcma and bcm47xx_sprom to be quite tightly coupled.
Would be better if this feature still works when bcma=m. This mainly
matters on ARM SoCs.
I'll let the maintainers decide if this is okay or not.

>
> Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
> ---
>  drivers/bcma/sprom.c                      |  3 ++
>  drivers/firmware/broadcom/bcm47xx_sprom.c | 86 +++++++++++++++++++++++--------
>  include/linux/bcm47xx_sprom.h             | 15 ++++++
>  include/linux/ssb/ssb.h                   |  1 +
>  4 files changed, 83 insertions(+), 22 deletions(-)
>
> diff --git a/drivers/bcma/sprom.c b/drivers/bcma/sprom.c
> index 339111519..0d562d5d4 100644
> --- a/drivers/bcma/sprom.c
> +++ b/drivers/bcma/sprom.c
> @@ -11,6 +11,7 @@
>
>  #include <linux/bcma/bcma.h>
>  #include <linux/bcma/bcma_regs.h>
> +#include <linux/bcm47xx_sprom.h>
>  #include <linux/pci.h>
>  #include <linux/io.h>
>  #include <linux/dma-mapping.h>
> @@ -847,6 +848,8 @@ int bcma_sprom_get(struct bcma_bus *bus)
>                 else
>                         bcma_sprom_extract_r8(bus, sprom);
>                 kfree(sprom);
> +               /* Most hosts have no NVRAM: ignore the result. */
> +               bcm47xx_sprom_fill_bcma_nvram(bus, &bus->sprom);
>         }
>
>         return err;
> diff --git a/drivers/firmware/broadcom/bcm47xx_sprom.c b/drivers/firmware/broadcom/bcm47xx_sprom.c
> index 956ce2099..e2c4e3307 100644
> --- a/drivers/firmware/broadcom/bcm47xx_sprom.c
> +++ b/drivers/firmware/broadcom/bcm47xx_sprom.c
> @@ -29,6 +29,7 @@
>  #include <linux/bcm47xx_nvram.h>
>  #include <linux/bcm47xx_sprom.h>
>  #include <linux/bcma/bcma.h>
> +#include <linux/err.h>
>  #include <linux/etherdevice.h>
>  #include <linux/hex.h>
>  #include <linux/if_ether.h>
> @@ -204,6 +205,20 @@ static void nvram_read_alpha2(const char *prefix, const char *name,
>         memcpy(val, buf, 2);
>  }
>
> +/* Variables read from NVRAM whether or not the SPROM itself comes from it. */
> +static void bcm47xx_sprom_fill_nvram_only(struct ssb_sprom *sprom,
> +                                         const char *prefix, bool fallback)
> +{
> +       char name[sizeof("ledbh15")];
> +       int i;
> +
> +       for (i = 0; i < ARRAY_SIZE(sprom->gpio_ext); i++) {
> +               snprintf(name, sizeof(name), "ledbh%d", i + 4);
> +               nvram_read_u8(prefix, NULL, name, &sprom->gpio_ext[i], 0xff,
> +                             fallback);
> +       }
> +}
> +
>  /* This is one-function-only macro, it uses local "sprom" variable! */
>  #define ENTRY(_revmask, _type, _prefix, _name, _val, _allset, _fallback) \
>         if (_revmask & BIT(sprom->revision)) \
> @@ -241,6 +256,8 @@ static void bcm47xx_sprom_fill_auto(struct ssb_sprom *sprom,
>         ENTRY(0xfffffffe, u8, pre, "ledbh1", gpio1, 0xff, fb);
>         ENTRY(0xfffffffe, u8, pre, "ledbh2", gpio2, 0xff, fb);
>         ENTRY(0xfffffffe, u8, pre, "ledbh3", gpio3, 0xff, fb);
> +       if (sprom->revision)
> +               bcm47xx_sprom_fill_nvram_only(sprom, pre, fb);
>
>         ENTRY(0x0000070e, u16, pre, "pa0b0", pa0b0, 0, fb);
>         ENTRY(0x0000070e, u16, pre, "pa0b1", pa0b1, 0, fb);
> @@ -811,45 +828,70 @@ static void bcm47xx_sprom_apply_prefix_alias(char *prefix, size_t prefix_size)
>         }
>  }
>
> -static int bcm47xx_get_sprom_bcma(struct bcma_bus *bus, struct ssb_sprom *out)
> +/*
> + * The NVRAM prefix of a bcma bus's variables: pci/<bus>/<slot>/ or its
> + * devpathN alias for a PCI device, sb/<core>/ for the SoC's own core.
> + * Returns the prefix, NULL for a SoC bus without an 802.11 core, or an
> + * error pointer for a host type NVRAM knows nothing about. *fallback is
> + * set when the caller may fall back to unprefixed variables.
> + */
> +static char *bcm47xx_sprom_bcma_prefix(struct bcma_bus *bus, char *buf,
> +                                      size_t size, bool *fallback)
>  {
> -       struct bcma_boardinfo *binfo = &bus->boardinfo;
>         struct bcma_device *core;
> -       char buf[10];
> -       char *prefix;
> -       bool fallback = false;
>
> +       *fallback = false;
>         switch (bus->hosttype) {
>         case BCMA_HOSTTYPE_PCI:
> -               memset(out, 0, sizeof(struct ssb_sprom));
>                 /* On BCM47XX all PCI buses share the same domain */
>                 if (IS_ENABLED(CONFIG_BCM47XX))
> -                       snprintf(buf, sizeof(buf), "pci/%u/%u/",
> +                       snprintf(buf, size, "pci/%u/%u/",
>                                  bus->host_pci->bus->number + 1,
>                                  PCI_SLOT(bus->host_pci->devfn));
>                 else
> -                       snprintf(buf, sizeof(buf), "pci/%u/%u/",
> +                       snprintf(buf, size, "pci/%u/%u/",
>                                  pci_domain_nr(bus->host_pci->bus) + 1,
>                                  bus->host_pci->bus->number);
> -               bcm47xx_sprom_apply_prefix_alias(buf, sizeof(buf));
> -               prefix = buf;
> -               break;
> +               bcm47xx_sprom_apply_prefix_alias(buf, size);
> +               return buf;
>         case BCMA_HOSTTYPE_SOC:
> -               memset(out, 0, sizeof(struct ssb_sprom));
>                 core = bcma_find_core(bus, BCMA_CORE_80211);
> -               if (core) {
> -                       snprintf(buf, sizeof(buf), "sb/%u/",
> -                                core->core_index);
> -                       prefix = buf;
> -                       fallback = true;
> -               } else {
> -                       prefix = NULL;
> -               }
> -               break;
> +               if (!core)
> +                       return NULL;
> +               snprintf(buf, size, "sb/%u/", core->core_index);
> +               *fallback = true;
> +               return buf;
>         default:
> +               return ERR_PTR(-EINVAL);
> +       }
> +}
> +
> +int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus, struct ssb_sprom *out)
> +{
> +       char buf[10];
> +       char *prefix;
> +       bool fallback;
> +
> +       prefix = bcm47xx_sprom_bcma_prefix(bus, buf, sizeof(buf), &fallback);
> +       if (IS_ERR(prefix))
> +               return PTR_ERR(prefix);
> +       bcm47xx_sprom_fill_nvram_only(out, prefix, fallback);
> +       return 0;
> +}
> +
> +static int bcm47xx_get_sprom_bcma(struct bcma_bus *bus, struct ssb_sprom *out)
> +{
> +       struct bcma_boardinfo *binfo = &bus->boardinfo;
> +       char buf[10];
> +       char *prefix;
> +       bool fallback;
> +
> +       prefix = bcm47xx_sprom_bcma_prefix(bus, buf, sizeof(buf), &fallback);
> +       if (IS_ERR(prefix)) {
>                 pr_warn("Unable to fill SPROM for given bustype.\n");
> -               return -EINVAL;
> +               return PTR_ERR(prefix);
>         }
> +       memset(out, 0, sizeof(struct ssb_sprom));
>
>         nvram_read_u16(prefix, NULL, "boardvendor", &binfo->vendor, 0, true);
>         if (!binfo->vendor)
> diff --git a/include/linux/bcm47xx_sprom.h b/include/linux/bcm47xx_sprom.h
> index 40a7da3ef..47e9922ec 100644
> --- a/include/linux/bcm47xx_sprom.h
> +++ b/include/linux/bcm47xx_sprom.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  #include <linux/vmalloc.h>
>
> +struct bcma_bus;
>  struct ssb_sprom;
>
>  #ifdef CONFIG_BCM47XX_SPROM
> @@ -28,4 +29,18 @@ static inline int bcm47xx_sprom_register_fallbacks(void)
>  };
>  #endif
>
> +/*
> + * Fill the NVRAM-only variables of a bcma bus whose SPROM was read from the
> + * device. Like the SPROM fallback, only with bcma built in.
> + */
> +#if defined(CONFIG_BCM47XX_SPROM) && IS_BUILTIN(CONFIG_BCMA)
> +int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus, struct ssb_sprom *out);
> +#else
> +static inline int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus,
> +                                               struct ssb_sprom *out)
> +{
> +       return -EOPNOTSUPP;
> +}
> +#endif
> +
>  #endif /* __BCM47XX_SPROM_H */
> diff --git a/include/linux/ssb/ssb.h b/include/linux/ssb/ssb.h
> index a89bdbf56..91de70aa3 100644
> --- a/include/linux/ssb/ssb.h
> +++ b/include/linux/ssb/ssb.h
> @@ -76,6 +76,7 @@ struct ssb_sprom {
>         u8 gpio1;               /* GPIO pin 1 */
>         u8 gpio2;               /* GPIO pin 2 */
>         u8 gpio3;               /* GPIO pin 3 */
> +       u8 gpio_ext[12];        /* GPIO pins 4-15, NVRAM ledbh4-15 only */
>         u8 maxpwr_bg;           /* 2.4GHz Amplifier Max Power (in dBm Q5.2) */
>         u8 maxpwr_al;           /* 5.2GHz Amplifier Max Power (in dBm Q5.2) */
>         u8 maxpwr_a;            /* 5.3GHz Amplifier Max Power (in dBm Q5.2) */
>
> --
> 2.34.1
>
>
