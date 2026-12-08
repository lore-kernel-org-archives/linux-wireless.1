Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727320;
	b=OHGj+SotsQlPK8VKKvcn+zGQGdRT79zyi4FX9L84snSUdlaW+0RhOkDLDBQykXR7FBbu
	 0siOpFhAzg4kS2asdfo8BdVwzN/+1HMhwYUBlS73janbLcEcjLfkxN1Dl3IyU8UNEmteq
	 d8+4lJUOuasYiifKRVYH/UoC/NLBNMoT6LrVwqPIJ0lUzroKqRp4YyHvnP+RgXJJrsZuT
	 JrbnrZ+HFplH3ui7iu0c4e9wbiJa9LrYJh+Vtdg2dOgiyrqihx++TEq8E+x7VryMbGVW1
	 ZjYGFOvDL5uV/mYfy+wN9Uq7HMeNGKDhGb5vv0hZxY5AdP0CcWKfmehmCpAFT7Dgnlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Fg64TPOcILmQTNzbWEHe/rjTo0VK8Lq5qRw+GfnzKr8=;
	b=nZ+XnmUZN/q2SACZOpEKyDygBFbapmHLNsPBTYTxtqPwfkNweIM66bMvFFcyED0sxDQ+
	 NJ8yVxoejYXGWwpI47RqdNFvJDp7Zz8nOgXcm2CP9y4ibmgNJO3eO4257eQcugKyvhd1y
	 CLlFBqbV4d7Ig9ZzbV4fYP4Vp7GzAi47kxxFUYDCuTvF4tQlAZBLhQqDZ8qr+A/3vwVJH
	 5+jXeOE+R5bnEGKmi6x29GcEAXOOdRiwQ6rH2g4YqfVhkJPDdnKFPoVEqqBQJWC8sdgiq
	 M9FC2dgTC/12kaMOiR417UOyCwwKUofoMoBK+jLuWD8AZKlu2qyztF8CYlNrBp4vxWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TM4l/k6A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BE5606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 10:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34BE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM4l/k6A
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f026820b37so1015288e0c.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 02:55:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727319; cv=none;
        d=google.com; s=arc-20260327;
        b=Q15c5T6A7kat4kkxR74Npnd++P/s7wkoioJgDtqrakpBcRQZFYBwUz0AI9GWNhwjAf
         UD4unH3Fei+EMh3+BIF5IQPoTNwSiErw/OIbl8bdqQxVaEXr8VcUninID2GvBjCs84zP
         LzngJjIKmqlWRH51Sc8FSFvA+yJxgcJo/UIHUEPbHGoagLCGyeyd+zXWdlSWBJPZTm+Q
         H2LEhqnpIbI9ygJhMAVvQozdOivjIIp2rddSuDReRmQJmYCAidIvgbOE2LaOzkRpUmmx
         wTjYiZGrvHFX5vT7N02p13YdRg7BhCU1v3hVlSH5ecsGRF+yECHYMZ7+ykq/lov8GsCh
         v7JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Fg64TPOcILmQTNzbWEHe/rjTo0VK8Lq5qRw+GfnzKr8=;
        fh=zFCB9yj6tbPtiNOgT9n/qK9LnQKfgtX1AWhCxXtoerY=;
        b=JI7bCY3dyNvrbMlBjv4xMG8IoQivGcWU7aRAAvQrtisNhOhvCRggZpsprBC3F7hiL4
         rwHAfrZIyJz+OJlR8Ono0xD085w/xg0nAlg1NYNXTH4WgnPPi+1TAYTeJLO2LXxcQrrC
         hJIYh5ZTfuOvjIKnAefuM8AfFk0sieDpACCCbmY9Q0xBaVh+KB3xl7erZQNcB9lD8Kvj
         ZXGxDYe32MILq1QIBP/wcIHwrBmovjhUP+hPrSaEguzTJuwnUk54huhcVbfWBW323PC0
         Wg1uSrswwoqY23isqDJH+szUOd/9vETKDMTharUdOHPGuMpxxKZqI+7yd7nx1O3rlTZJ
         gQhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727319; x=1797332119; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fg64TPOcILmQTNzbWEHe/rjTo0VK8Lq5qRw+GfnzKr8=;
        b=TM4l/k6A/Vu18GNSsGeVTYRcKf4ROStQEeOVycPsRuPHP4tkq185vIzc8VyAdhOz8R
         hwi2PV7bG5CxKWSJ6PfLLwxq0FlHq5CiDCc5lfgjU0AJYKyGQR3xbJB7F4XuWIch4gki
         n4QJDg17pLiR1nAwNORw9Fh0T12r5+wBBHY+gzhuitkDCe+uJhrGLVr1vjivFulzX/Ct
         vJ29Lp7KqMPBLifnausxNitA4UasQTkLMV85nvFxjVVITK73uQxy4Tj+E3fK835k9FCl
         PV94AUjh3Efr6bv6kdSZi44w+GDudC1CViFDdoafoXG857Thnxnes/mCwjkFMBYYMUtF
         C+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727319; x=1797332119;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fg64TPOcILmQTNzbWEHe/rjTo0VK8Lq5qRw+GfnzKr8=;
        b=cVLVXXfr/xq2Wpl/JpR8glpPCScBAMfprAGnFw+UxmA5wCfrcadHyPBYau0HL8qtov
         xoOjnmjEELq7I5P68M6UGs5XDuPafFucj710r4MZHml/XcdvPzIlS5pOycZdrSGyV2BT
         InrRNd9JUHmAjqruE6ZxqW/suiKEvI9GEMXWNd0gRdm3UIpRZLmUBkz8vekVsYhlJ5j7
         1iBMdw3AbWcCDG+T065QNI3fwdVNPrlFcUP1pBaeMd6OoHo5hYc9xuB7WaxFvrCpUKHY
         ezc3bZQ7FhkT1fX5kg5n8X+Xp8WPrzlWRV+9CG9MO0U62ad6FuRLSaOZwQV7Uzti/n/C
         5g4A==
X-Gm-Message-State: AB4q+uGArZmDn4spIwmwRVMyrHqLQiIpWCX5nsdRKIq7NZoe8J0Zmy5U
	+u3fS9umDznltDoQeLF5wajpLElWYU3CtJ7GvvxzJrDp4qULGszEe4hb9aD1gqCkPWfpdFb6T1r
	7erdC1qVKizWoKgdQ8sgpf4tkcHe+e82zZMjspoI=
X-Gm-Gg: AZFdTZdGYLocqI18YVFPh5sgO9hf/roip0zPCFB5vrKL0bWFZDGd+sRa7vTEP4gJls/
	dPyLVaJYSCFhhbB15ZQnN3Ue15l4dDWD7v1wSskhahYZ866ZiqLS289QffKXIx9bk3tFdgF2Ovb
	m9Ip03CigPgmGRGec0yxpILxv/UvYRh6bv6OTm/vJIEx+3mZswfJ6cUdpHonbtdFsC9nTGIbPLn
	6G+p12M0Q5u3zgrgRbJCPboTgTWX+kmBzH9Gwk8F4NQY25hs0k37qLMhbF3BT8KeWAPbs94rJ5h
	c7nTRhnTGq7tis79PzIgRbGAM21a1KboZjybhdC7q9LPL6I7vX/WKFdNmQ0eR09U+BpcXZ8Wkx4
	GiCqnBQaoMaCBW8JrFUZTdceevWPmyzcxnb97rug=
X-Received: by 2002:a05:6123:107:b0:5f0:3bad:1a03 with SMTP id
 71dfb90a1353d-5f03bad35ebmr4463385e0c.9.1796727318948; Tue, 08 Dec 2026
 02:55:18 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD2ExEhy9u1w=igS3=YrJw=xof0C8tcx9AVR9HRNQJbS+0a3TA@mail.gmail.com>
 <2e7f4f3bbec148fa8e9f0e29c772cadd@realtek.com>
In-Reply-To: <2e7f4f3bbec148fa8e9f0e29c772cadd@realtek.com>
From: =?UTF-8?B?5L2V5pys5Y2O?= <a2321117678@gmail.com>
Date: Tue, 8 Dec 2026 18:55:05 +0800
X-Gm-Features: Aa3M54rU5tErgE9miP7emmSx9RmKSLTl0eyhrOTMW0zzsbs9CPpFZDjEDEsSP0A
Message-ID: <CAD2ExEgUJeqmy3qr-W3+tNhQAzOu3d-cXqGuyehjxhDkWHVTMw@mail.gmail.com>
Subject: Re: [BUG] wifi: rtlwifi: suspected USB register DMA cache-line
 corruption on ARMv7
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: multipart/mixed; boundary="0000000000009ad36306621d2de7"

--0000000000009ad36306621d2de7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

Thank you for the suggestion and for pointing out the tab formatting
problem. I implemented and tested the cache-line-aligned slot-pool
approach.

I found that the Gmail web editor was converting tabs to spaces. For
this experimental follow-up, I have attached the patch file rather than
pasting the diff through that editor, to preserve its original whitespace.

The change is based on unmodified v6.12.28, replacing my previous
per-transfer allocation experiment. It introduces a slot structure with
____cacheline_aligned, changes the read/write callers to access its data
member, and sizes the allocation with sizeof(*rtlpriv->usb_data).
_usbctrl_vendorreq_sync() is unchanged from v6.12.28, so there is no
per-transfer allocation or extra copy in this version. The existing slot
rotation, locking and retry policy are unchanged.

I also added __aligned(ARCH_DMA_MINALIGN) so the slot alignment respects
the architecture's DMA minimum when that is larger than the ordinary
cache-line alignment. On this ARMv7 target both are 64 bytes: the slot
size/alignment is 64, and the requested 100-slot allocation grows from
400 to 6400 bytes, before allocator rounding. I have only built and
hardware-tested this on ARMv7.

Test environment and method
---------------------------
- OneCloud, Amlogic Meson8b/S805, non-coherent ARMv7 SMP.
- RTL8192CU USB adapter, ID 0bda:8178; rtl8192cu/rtl_usb/rtlwifi.
- Armbian Debian 13, existing 6.12.28-current-meson kernel.
- Same configured kernel headers and compiler as the previous experiment.
  Module vermagic and 745 shared struct/union layouts were checked.
- Only the wireless modules were reloaded; no whole-kernel upgrade or
  reboot. An independent wired management connection remained available.
- wpa_cli scan requests followed by 15-second observation windows, with
  association checks and gateway pings bound to the wireless interface.
  Automatic driver recovery was disabled throughout the tests.
- Temporary kprobes recorded USB control completion values and caller
  reads/writes. Probe offsets were checked against each exact module.

Results on 2026-12-08
---------------------
                                     Previous experiment   Aligned pool
                                     (per-transfer alloc)
 Accepted scan requests                          6                 24
 Duration                                  106.52 s           420.14 s
 Gateway probes / failures                   48 / 0            192 / 0

The previous experiment was used as a known-working reference. I did
not rerun the unmodified failing variant in this session; its earlier
stale-value and connectivity-failure results remain as reported.
The different run lengths above are not a performance comparison.

For the aligned-pool run, four snapshots completed successfully. After
deduplicating the saved ring-buffer tails:

- 29,422 sampled USB control returns: 21,313 returned 4/4 bytes and
  8,109 returned 1/1 byte; no negative status or short transfer observed.
- All sampled control-buffer addresses were 64-byte aligned. The 100
  distinct slot addresses were spaced 64 bytes apart, spanning 6336 bytes.
- 447 sampled reads of register 0xa2c: 0xd38000, 0xd3c000 and 0xd30000
  each appeared 149 times. No recurrence of the unrelated stale-slot
  payload pattern from the earlier failing run was observed.
- No sampled concurrent CPU write into the same DMA cache line, caller
  read mismatch, or write-payload mismatch was observed.
- The four register probes reported zero missed events. The generic RX
  and submit probes each reported 12 missed events at the end. The saved
  tails are samples, not a complete USB bus capture.

Wi-Fi connectivity remained working during the completed scan run and
the post-test checks. I have left the aligned-pool module running for
normal use. These are short tests on one machine; longer-term stability
and throughput/CPU-cost comparisons have not yet been measured.

Does this implementation match what you had in mind? In particular,
would you keep the explicit ARCH_DMA_MINALIGN constraint in addition to
____cacheline_aligned, or prefer a different alignment declaration?

Thank you.

Attached: aligned-control-slots.patch (tested against v6.12.28).

Ping-Ke Shih <pkshih@realtek.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=97=
=A5=E5=91=A8=E4=BA=8C 08:46=E5=86=99=E9=81=93=EF=BC=9A
>
> =E4=BD=95=E6=9C=AC=E5=8D=8E <a2321117678@gmail.com> wrote:
> > Does this diagnosis fit the rtlwifi USB buffer requirements, and what
> > upstream implementation would you prefer: a per-transfer allocation at
> > the control helper or removing the shared slot pool from the I/O caller=
s?
>
> The better way is like rtl8xxxu does [1], which only allocates one slot, =
but
> it seems like the design of rtlwifi doesn't fit this.
>
> I prefer extending shared slot pool to fit cache line. How about defining
> a struct with ____cacheline_aligned?
>
> [1] https://lore.kernel.org/all/20261010-rtl8xxxu-usb-dma-v1-1-e670d9c08f=
df@khu.ac.kr/
>
> > I can provide additional sanitized trace excerpts and the diagnostic
> > method if useful.
> >
> > Thank you.
> >
> > The following diff is the experimental change tested against v6.12.28.
> >
> > ---
> > --- a/drivers/net/wireless/realtek/rtlwifi/usb.c
> > +++ b/drivers/net/wireless/realtek/rtlwifi/usb.c
> > @@ -29,10 +29,20 @@
> >     u16 value, void *pdata, u16 len)
> >  {
> >   unsigned int pipe;
> > + void *buffer;
> >   int status;
> >   int vendorreq_times =3D 0;
> >   static int count;
> >
> > + /* Pool slots may share a cache line with concurrent CPU accesses.
> > + * Use an independent allocation for the complete DMA ownership period=
.
> > + */
> > + buffer =3D kmemdup(pdata, len, GFP_KERNEL);
> > + if (!buffer) {
> > + dev_err_ratelimited(&udev->dev, "USB control buffer allocation failed=
\n");
> > + return;
> > + }
> > +
>
> Please configure your mailer to avoid eating tabs.
>
> ---
> pw-bot: cr
>
>

--0000000000009ad36306621d2de7
Content-Type: text/plain; charset="US-ASCII"; name="aligned-control-slots.patch"
Content-Disposition: attachment; filename="aligned-control-slots.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxel1go30>
X-Attachment-Id: f_mxel1go30

LS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydGx3aWZpL3VzYi5jCisrKyBiL2Ry
aXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnRsd2lmaS91c2IuYwpAQCAtNjgsNyArNjgsNyBA
QAogCXNwaW5fbG9ja19pcnFzYXZlKCZydGxwcml2LT5sb2Nrcy51c2JfbG9jaywgZmxhZ3MpOwog
CWlmICgrK3J0bHByaXYtPnVzYl9kYXRhX2luZGV4ID49IFJUTF9VU0JfTUFYX1JYX0NPVU5UKQog
CQlydGxwcml2LT51c2JfZGF0YV9pbmRleCA9IDA7Ci0JZGF0YSA9ICZydGxwcml2LT51c2JfZGF0
YVtydGxwcml2LT51c2JfZGF0YV9pbmRleF07CisJZGF0YSA9ICZydGxwcml2LT51c2JfZGF0YVty
dGxwcml2LT51c2JfZGF0YV9pbmRleF0uZGF0YTsKIAlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZy
dGxwcml2LT5sb2Nrcy51c2JfbG9jaywgZmxhZ3MpOwogCiAJd3ZhbHVlID0gKHUxNilhZGRyOwpA
QCAtODgsNyArODgsNyBAQAogCXNwaW5fbG9ja19pcnFzYXZlKCZydGxwcml2LT5sb2Nrcy51c2Jf
bG9jaywgZmxhZ3MpOwogCWlmICgrK3J0bHByaXYtPnVzYl9kYXRhX2luZGV4ID49IFJUTF9VU0Jf
TUFYX1JYX0NPVU5UKQogCQlydGxwcml2LT51c2JfZGF0YV9pbmRleCA9IDA7Ci0JZGF0YSA9ICZy
dGxwcml2LT51c2JfZGF0YVtydGxwcml2LT51c2JfZGF0YV9pbmRleF07CisJZGF0YSA9ICZydGxw
cml2LT51c2JfZGF0YVtydGxwcml2LT51c2JfZGF0YV9pbmRleF0uZGF0YTsKIAlzcGluX3VubG9j
a19pcnFyZXN0b3JlKCZydGxwcml2LT5sb2Nrcy51c2JfbG9jaywgZmxhZ3MpOwogCiAJd3ZhbHVl
ID0gKHUxNikoYWRkciAmIDB4MDAwMGZmZmYpOwpAQCAtOTY2LDcgKzk2Niw3IEBACiAJfQogCXJ0
bHByaXYgPSBody0+cHJpdjsKIAlydGxwcml2LT5odyA9IGh3OwotCXJ0bHByaXYtPnVzYl9kYXRh
ID0ga2NhbGxvYyhSVExfVVNCX01BWF9SWF9DT1VOVCwgc2l6ZW9mKHUzMiksCisJcnRscHJpdi0+
dXNiX2RhdGEgPSBrY2FsbG9jKFJUTF9VU0JfTUFYX1JYX0NPVU5ULCBzaXplb2YoKnJ0bHByaXYt
PnVzYl9kYXRhKSwKIAkJCQkgICAgR0ZQX0tFUk5FTCk7CiAJaWYgKCFydGxwcml2LT51c2JfZGF0
YSkgewogCQlpZWVlODAyMTFfZnJlZV9odyhodyk7Ci0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNz
L3JlYWx0ZWsvcnRsd2lmaS93aWZpLmgKKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRl
ay9ydGx3aWZpL3dpZmkuaApAQCAtNiw2ICs2LDcgQEAKIAogI2RlZmluZSBwcl9mbXQoZm10KSBL
QlVJTERfTU9ETkFNRSAiOiAiIGZtdAogCisjaW5jbHVkZSA8bGludXgvY2FjaGUuaD4KICNpbmNs
dWRlIDxsaW51eC9zY2hlZC5oPgogI2luY2x1ZGUgPGxpbnV4L2Zpcm13YXJlLmg+CiAjaW5jbHVk
ZSA8bGludXgvZXRoZXJkZXZpY2UuaD4KQEAgLTI2NTQsNiArMjY1NSwxMSBAQAogCXN0cnVjdCBs
aXN0X2hlYWQgbGlzdDsJLyogc29ydCBieSBhZ2UgKi8KIH07CiAKKy8qIEtlZXAgc2VwYXJhdGUg
VVNCIGNvbnRyb2wgdHJhbnNmZXJzIG91dCBvZiB0aGUgc2FtZSBjYWNoZSBsaW5lLiAqLworc3Ry
dWN0IHJ0bF91c2JfY3RybF9kYXRhIHsKKwlfX2xlMzIgZGF0YTsKK30gX19fX2NhY2hlbGluZV9h
bGlnbmVkIF9fYWxpZ25lZChBUkNIX0RNQV9NSU5BTElHTik7CisKIHN0cnVjdCBydGxfcHJpdiB7
CiAJc3RydWN0IGllZWU4MDIxMV9odyAqaHc7CiAJc3RydWN0IGNvbXBsZXRpb24gZmlybXdhcmVf
bG9hZGluZ19jb21wbGV0ZTsKQEAgLTI3MTQsNyArMjcyMCw3IEBACiAJdTMyIHJlZ19hNzQ7CiAJ
Ym9vbCByZWdfaW5pdDsJLyogdHJ1ZSBpZiByZWdzIHNhdmVkICovCiAJYm9vbCBidF9vcGVyYXRp
b25fb247Ci0JX19sZTMyICp1c2JfZGF0YTsKKwlzdHJ1Y3QgcnRsX3VzYl9jdHJsX2RhdGEgKnVz
Yl9kYXRhOwogCWludCB1c2JfZGF0YV9pbmRleDsKIAlib29sIGluaXRpYWxpemVkOwogCWJvb2wg
ZW50ZXJfcHM7CS8qIHRydWUgd2hlbiBlbnRlcmluZyBQUyAqLwo=
--0000000000009ad36306621d2de7--
