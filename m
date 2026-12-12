Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089762;
	b=PQbzY9JBRf76zuF+M8vfRnfT33yyq6e8uQXgMW/kS2MDLxbnKzgIu7svtv6Ocop4dRYC
	 kR6Tqc8TDGMzXjrBaTnRNlSdCZbJRL9xTs5ikJn1w1gtBH1WSIFft7IrhBXIS24kmhRaU
	 MCMw3jS6JOxtK48/KzyYJF6Bq8jHHg4Vky1qNrHdMekiXcSwBC5W1vJpskfgPlrkCK3cA
	 PzVzgp550qZ+Uv1va7G2lmZ5jdC5FSsUU35T4n16BBXuuRgwl7ddNSdCmTo6kie70/K4k
	 JgKeGwGQDx/LkdZqNikLpwE5voUeHVXh/KZAMOIwAzrrWVwD6v+rhf5/hp29KuQBl7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gBsHsZveFAaUytRVVXHpCoe5SuF8lCcczjhNbtSB0XQ=;
	b=rT8Q/8IhYCChIparnoGa/0/3//wdVCaQSbAVgo9MVSk27oIAnGt0AueWqihdfZClf2Z5
	 93H5JSvAuP5DWQDIRQIZIYfI7ReMcOvu5/+6Ulnb57MEa72WvWl7wTtSn2tPei175l8x7
	 bIGW2UR+WwfOMDLcWX0lbNU/u49xFinBFxFSAYUET90xas2U8l+e4UDlIjI4zw2JWIqpa
	 ISuYtcBgOfKA22+b7tbv7HIZjpJIFaZ94y8axHZ8wVzMEkz5dLKHdNokjG9y7H2gFliqD
	 UXi7F2yNjZRqI0z09oexoaottdXkohOKfKQsecKbC0wTbhO28wAGDPx/slTNN5ynBLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESC8nJGg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EE6606A31D
	for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 15:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESC8nJGg
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b502b9b702so19821157b3.3
        for <linux-wireless@vger.kernel.org>; Sat, 12 Dec 2026 07:36:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089761; cv=none;
        d=google.com; s=arc-20260327;
        b=UWq4x/LWKXyeluh5g3hVPtqrV7HioridmPp3gJw7J4fV7/mXc1faaAjknPd/Z2h5uM
         GmhOCERNMiDs1j4+tyUZ0ki99lAJURAX/qaA5QdfBRVZcdKU45swM7xZTwrq6KBiZUQ8
         YZSZjDHgDZzyAvvlkrtX58luFCcNg0KMBWCPbLt12QVR0UJmss4z3CWaSpBappaBi3W3
         0vQlppc9uLWfsCPFkFnrPd91xYvKucU88RJtzCWnLKAPxk9XkGHqPnLclfXtCBSeofB7
         qTycbw8NAZDM61Moai3eaJxPwAaPLIR0JIg85BwXper8gY6uzWJ+md/WZboskVetI0QT
         U52g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gBsHsZveFAaUytRVVXHpCoe5SuF8lCcczjhNbtSB0XQ=;
        fh=EkX0qXvhKbKSq2XTxXAlhynmmn/92/SaCARPRuy544Q=;
        b=Or832bDPtz0CDNqm7dpWNYq0xtyuFVPnHRGkfa67P4hnd5C25XGTGKEoft3xaaYEjX
         1AYYYL0DIVN8YH2glkf6HK0v/mYNa81d3Vq+1NUZXXrws5+IhJ+xN0zfkJ5yQuVk5GvV
         zwnVxJ2x1htOcILqa9losvUW86pKUZ9KV9jZsNOBsiRnQLYscBtNIEeI0Z7bGMpcW7jk
         kyLcgvmhoqhZrh/5lvQ+4oo/YZRlZNVHWcU7TVuuwF9X259ZnFtH6deJCUnsZWgMPM3N
         O8DvhxVNoexVOA+weGU7zHYpFuvMl1qrhClkR+JO3VPep+F6LW0C7WRz0YlvXdef8IRh
         fyOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089761; x=1797694561; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBsHsZveFAaUytRVVXHpCoe5SuF8lCcczjhNbtSB0XQ=;
        b=ESC8nJGgeFlYKJMY3VOO994xj/YbmMCFVXHzqQGEYDFsBW4f1KsIoWBitGUglpUZP9
         IixhOJ4wsyrBzVY+A98qKmjmHTzLiXtu/e+82yk+j4bS/H0dl0qUMzZHFPu65P0t14TL
         SXcur16JDU+Od5U2UJmtRP8ZcXDKmRNbZgQqosagu3V9cy4BAxwwrOnDkEnodKPUZDbR
         6F9u+N4aBLc68Mdkcvj/hQm2pfYzCbBK2cKhrMqGVeKtHCBIGfT/KvonllVZPJxA5YS6
         WPq3JWTE7PJy9LK02TjYjAFRu/Ss/CziGj52jQCVd3bKZPu9XguHK704p50NoHiEA/+y
         1zdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089761; x=1797694561;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gBsHsZveFAaUytRVVXHpCoe5SuF8lCcczjhNbtSB0XQ=;
        b=wsiMzazm5WK3/vsuttDFLVJewu9NZG+hGs5b1d5nFFZChsyEobV2fArkx7GbqmnsBc
         7Q8RU3Zxsf1YqX0TDp/rPZ+b/wH72J604c6gHXQ8Joa+G3uUs4LMB1eGyDurBTvb+mFu
         GHvQqiFVUXS1VgjdRun5WpRg2Uwq59BSDpMy80Hj6Ah2yeWMyblKz2XGLVgil4iTe/Q+
         Nj5G+3b2fmSnnak7/sUjFha85iWQh5+tJpCyQMb3xk677SVoL7L6zvrUd1adWlowbgd5
         SCNgBEwi1nAQ0AvVa5qNbcOHWTWVP3LPla2tBDIFLJEAwvA4eICWXcUd2stn2xlXxOU3
         iEbg==
X-Forwarded-Encrypted: i=1; AL+hErFmz3rD6U/3IJYKVXS79GRDvkAPQdxGJTEgDGS38OPrIcAsMCUKLWE27g6+LAMrUjWfiJSYIWfgCS7TpzyNQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEncz1WaX8H2icDBNRfDVJZPjC8R/zCeYX7sZ6oL0OCG7hvwWwF
	de0feHcSU63ClEZatw/xXmRBTBSXbhmhzVC5aToqIr72cbFUIjZD53GOxctbUhWkd/jHVUxAkwC
	hV9DtnN+Qh5cNN6+AU9kkg1fZycovAUE=
X-Gm-Gg: AZFdTZehIVoUmV33/vaRLzdmD6trPp6ijpHe07CbOY4f2Gco/tvnu+aFGof3xz0Maja
	E7aZPML93YO0gleI/OQ/D5PdJBspNmY4pJy5HWVp63OUSRH11Z5eXt+CGTOnjAZ22Rlfpk9E7MH
	8XSKMnav62hHsalADpo4Ljd5d5dWtEmJiJaFQO1cL73isahzjFt0O0SWZhhXtrXE0LwHE/qBEWd
	CtHm6WDZd7NgCWc+TcHOzyfZg4VHsHprMCwfZWUEVEiIdGUMznuqHlI1slrPmPv+3jhySKApx3R
	1XsjA0RICkCAn/Bfk8b1lNXFz9lswzBRhEgJZvR0DpI56gOyESzNs1k6Eu5YyrdZr7eDl7w1u2Y
	86NM5XpIlrYC7ksry/I6UEVt6VQbDZpHyLlkIFXQSfJhMKFlSvdo5iqfTD02RaOf7p5+RCYohVD
	qsdm9K/jSjb+E=
X-Received: by 2002:a05:690c:389:b0:8b0:a37a:b1d with SMTP id
 00721157ae682-8b7726d6a2fmr5832117b3.24.1797089760865; Sat, 12 Dec 2026
 07:36:00 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHhTD-K3_DABnPULRH4dM_EvGRDdgTCpG1BHQeStkpHr3UQOFA@mail.gmail.com>
 <20261211214652.GA2058815@bhelgaas>
In-Reply-To: <20261211214652.GA2058815@bhelgaas>
From: Davide Antonica <davide.antonica@gmail.com>
Date: Sat, 12 Dec 2026 16:35:50 +0100
X-Gm-Features: Aa3M54pOsQ4Z4_b_QWiFnzLRmDV8kGgZaN9yUTmrHRwh9RX-gfVjpEvJVY0o7cY
Message-ID: <CAHhTD-K05BDxrRD6OdRY0wyXU3rgTX9-0uQbv1A4hBN0us1GPA@mail.gmail.com>
Subject: Re: Intel BE200 not enumerated behind AMD 400 series chipset when
 Extended Tags are enabled
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>, linux-wireless@vger.kernel.org, 
	Mario Limonciello <mario.limonciello@amd.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026, Bjorn Helgaas wrote:
> Extended Tag Field Enable on the Switch Ports isn't supposed to affect
> forwarding of TLPs across the bridge.  It does affect Requesters, and
> the Root Port is the only Requester in this picture, so maybe
> disabling Extended Tags there would be enough?
>
> Maybe you could try the patch below?

Thanks a lot, that works as-is.

I applied your patch to v7.2.7, with all of my local workarounds
disabled, and rebooted. The BE200 is now enumerated behind the
chipset switch, iwlwifi binds and wlan0 associates and passes traffic:

  pci 0000:00:01.1: Disabling Extended Tags to work around erratum
  pci 0000:00:01.3: Disabling Extended Tags to work around erratum
  pci 0000:00:03.1: Disabling Extended Tags to work around erratum
  pci 0000:02:00.2: enabling Extended Tags
  pci 0000:03:01.0: enabling Extended Tags
  pci 0000:05:00.0: [8086:272b] type 00 class 0x028000 PCIe Endpoint
  iwlwifi 0000:05:00.0: Detected Intel(R) Wi-Fi 7 BE200 320MHz

So Extended Tags stay enabled on the switch ports (02:00.2, 03:01.0)
and only clearing them on the Root Port is enough, as you expected.
Without the patch the device is never found on bus 05.

The other devices below the affected Root Ports keep working
(NVMe on 00:01.1, Radeon RX 9060 XT on 00:03.1, and the SATA, USB,
Ethernet and ASMedia controllers below the chipset switch on 00:01.3).
I saw no new errors in dmesg.

Tested-by: Davide Antonica

Thanks,
Davide

Il giorno ven 11 dic 2026 alle ore 22:46 Bjorn Helgaas
<helgaas@kernel.org> ha scritto:
>
> [+cc Mario, AMD Root Port/Intel BE200 issue]
>
> On Fri, Dec 11, 2026 at 10:56:37AM +0100, Davide Antonica wrote:
> > Hi,
> >
> > On an ASUS PRIME B450-PLUS, Linux never enumerates the Intel BE200 Wi-Fi
> > function [8086:272b]. Its USB Bluetooth function works, and Wi-Fi works
> > under Windows on the same machine.
> >
> > Keeping Extended Tags disabled on the chipset path fixes it.
> >
> > Hardware:
> >   ASUS PRIME B450-PLUS, BIOS 4645 (01/05/2026), Ryzen 7 5700X3D
> >
> > Topology:
> >   00:01.3 [1022:1483] Root Port
> >    02:00.2 [1022:43c6] 400 Series switch upstream port
> >     03:01.0 [1022:43c7] switch downstream port, link up at 5GT/s x1
> >      05:00.0 BE200 [8086:272b], missing
> >
> > Firmware leaves Extended Tags disabled on these three bridges. Linux logs
> > "enabling Extended Tags" for each of them before scanning bus 05. The
> > config read of 05:00.0 then returns 0xffffffff, although 03:01.0 reports
> > DLActive+.
> >
> > I tested 7.2.7 plus a local header fixup on 1022:43c6/43c7. It clears the
> > selected DevCtl bits on the switch ports and their Root Port before the
> > child buses are scanned. Same kernel binary, one boot per setting, powered
> > off in between:
> >
> >   cleared bits                 DevCtl            05:00.0
> >   none                         0x2910            not found (0xffffffff)
> >   Relaxed Ordering, No Snoop   0x2910 -> 0x2100  not found (0xffffffff)
> >   Extended Tags                0x2910 -> 0x2810  found, Wi-Fi works
> >   all three                    0x2910 -> 0x2000  found, Wi-Fi works
>
> Thank you very much for the problem report and the debugging!
>
> > So this looks different from the NoSnoop/Relaxed Ordering issue addressed
> > in "PCI: Disable NoSnoop and Relaxed ordering for Intel wireless BE200":
> > https://lore.kernel.org/all/20260621065451.21650-1-emmanuel.grumbach@intel.com
> >
> > A quirk keyed on 8086:272b cannot help here, because the device ID is never
> > read. quirk_no_ext_tags() on the chipset switch (1022:43c6) might be an
> > option, but it would disable Extended Tags for the whole host bridge,
> > including the GPU, and I have not tested it. I also don't know whether the
> > switch or the BE200 is at fault, or whether clearing the bit on the Root
> > Port alone would be enough.
>
> Extended Tag Field Enable on the Switch Ports isn't supposed to affect
> forwarding of TLPs across the bridge.  It does affect Requesters, and
> the Root Port is the only Requester in this picture, so maybe
> disabling Extended Tags there would be enough?
>
> Maybe you could try the patch below?  If it doesn't work as-is, you
> could try adding the switch port IDs.
>
> > What would be the preferred way to handle this? I can test patches and
> > provide full dmesg and lspci -vv output.
> >
> > Disclosure: this was done with the help of Claude (Anthropic's AI assistant).
> > It did the log analysis and wrote the local test fixup and this report. I ran
> > the test boots on my own machine.
> >
> > Thanks,
> > Davide Antonica
>
> diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
> index 795d81c7a4de..a3d5b7d36df4 100644
> --- a/arch/x86/pci/fixup.c
> +++ b/arch/x86/pci/fixup.c
> @@ -334,6 +334,13 @@ DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x0db7, pci_xeon_x2_bifurc_quirk);
>  DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x0db8, pci_xeon_x2_bifurc_quirk);
>  DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x0db9, pci_xeon_x2_bifurc_quirk);
>
> +static void pci_amd_tag_quirk(struct pci_dev *pdev)
> +{
> +       pdev->devcap &= ~PCI_EXP_DEVCAP_EXT_TAG;
> +       pci_info(pdev, "Disabling Extended Tags to work around erratum\n");
> +}
> +DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_AMD, 0x1483, pci_amd_tag_quirk);
> +
>  /*
>   * Fixup to mark boot BIOS video selected by BIOS before it changes
>   *
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 9a178e0e5f7f..4d619ff55539 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2280,7 +2280,6 @@ static void pci_configure_mps(struct pci_dev *dev)
>  int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
>  {
>         struct pci_host_bridge *host;
> -       u32 cap;
>         u16 ctl;
>         int ret;
>
> @@ -2288,11 +2287,7 @@ int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
>         if (!pci_is_pcie(dev) || dev->is_virtfn)
>                 return 0;
>
> -       ret = pcie_capability_read_dword(dev, PCI_EXP_DEVCAP, &cap);
> -       if (ret)
> -               return 0;
> -
> -       if (!(cap & PCI_EXP_DEVCAP_EXT_TAG))
> +       if (!(dev->devcap & PCI_EXP_DEVCAP_EXT_TAG))
>                 return 0;
>
>         ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &ctl);
