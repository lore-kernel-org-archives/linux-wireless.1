Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796105654;
	b=paBO1y+6b+S0GHjFUEU/fJFATA9f1LBblUf1ruObGm+4K/4AaI8bQY/d9HuQwgUE19Qv
	 94YV/ykKu5ek/fF+EZIumqptzuu0HVdRUVEMV6pHqqUb7isyhmWsEOCfZLZdTL0DMibxA
	 l0uNbqvv66AhJx0T94VOtfoj9fMCBseHCgTqf2lhOo7W5B7XOn5OQGkNm+O8A+E3qnL9u
	 hy95isAXvkMOjR6rxSjwXXm97MULDf2riJxtONlPvylXQ1EQV5/y3c0tk2YCR45yeViWf
	 ZFzD4MubNqeYoUjdydujLhDAF5gbeIE7EG3ux6RQYfukLwwDdGH8IfUemDwalCmhIag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YNXQPkQhQv+krFoRyutEY0w5RkWHUQhverk3yRriWFQ=;
	b=2nRJbkM5b2ZHbiLGSe0YsIg4HYScb499XdghME/HPi2RYOOF+O/ujpoosgiiuEkYPg04
	 izv93lqAjYcqOGsoVLDxMW/vUdqutLB8xu/INN/vDSepM24/6hQdoUcbn61k6NTZcCO+W
	 Db2mO8ApuXI5hiqgSUlcd9Pcovqjjai/hWilA7Fns8Kc/2SuLvTZam2x9LySnkqZegct+
	 AKjH0OjNtOS6088NDZhsPPJvivkWMedwUJcvH+k6LdsPJES4DjXig11YHP5lNvDskZB23
	 qeAxPR0XOEHn5xPnpvJTomqTjvBsVOmsy0bnXqFvf31//rCY9bGVoIfTIkC0zMZxH2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uNHVN/XD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285C2606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 06:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNHVN/XD
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b76e3c8cso4980433a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 22:14:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796105653; cv=none;
        d=google.com; s=arc-20260327;
        b=VSPaiHqLtrbSwO0Mz1kencoztztxx3NJPf/jXEoEJfcXkJzQylkGrosdI0IsckDZrf
         jsYrTE8TXer7t2eu0tNei+x6hYyHRJ1hviZyUXBgQkMdPJqTP2A/37hSOGDvy8yJWj6T
         hdGNTzbGEpoaM0fpqiqQIzZmpxXvsIwPVQI29I9nLifCeGBF9xYcalRq2Y97b2+HiMMW
         U0lZ0VXc244htolC2HfWLuMTz3UyYuADQScRT0gRwe/y3o1JKQi+kNlBPCInlCGprzia
         n8igsswZCdCbLgiJhYasd6xGEchBYGZNATDNX+dP7M0bBCehQzeWEdhWDN/df0PpKqGv
         DSrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YNXQPkQhQv+krFoRyutEY0w5RkWHUQhverk3yRriWFQ=;
        fh=kiH9BsJ+TyHZ/0f9lp96S1R8k/374lMiI4doNuDXH6k=;
        b=jLBveZZ4KQ15NW7RJ2MpcDeUu+DERSRWndLLOnJCn6SEAeIfr5jCESoOWfPRu7ApwB
         v8J0cOf7jjmTZ2o536BJz/pF5NVZHU1LZj1XdhuWdIaEwCcEROX84k3YD38psN37ZI26
         hMFcCHdWHTkpHGUuB7x+73/AXIebwwdVD9mspDY/waJCMN++D8pKZocvE6ITdqK1ilo2
         OO/y2fYwP+CTz72iaVNU1a1TkLZKeDUp/d+DrUqGvsC3k5bvp1USR84uepqB0Ux48Xu9
         +uGxHk3EldRSiFKyOoP7Y7EfbxJzyVzDEKRamWs5+MgKtpPrZsBNbyEfMgTc/8C2XgLO
         Br/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105653; x=1796710453; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNXQPkQhQv+krFoRyutEY0w5RkWHUQhverk3yRriWFQ=;
        b=uNHVN/XDofs74qpGybdjHah81kXc9XfmRV389f5AyT/rgYjClcBwetj5c9vxNXm+wG
         CwtspbDsxg28j3VWWCK1D9ZIDblKajqgQPVeb1cEkDEoSyxZs2rqzm0UmzSxI/sEckL3
         rgsycM7LF6OOORrOoWZdeFnQ4To0UnCOvF0kqJYiyzLK6FHT1QcZ0Rnv4quFoaLWI4H7
         n2ZQKC53v0C++AjQKGEQfJWEPIeEH98FBDxSieOA4pBs42CW4GGkpsqQVTikw5M0iBtu
         wqjs4Me1j825jecGCkbjBCdwIvTqDq/82MG+0LnCfFjleE75JwUvPMlExjtqSDim22NW
         xbdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105653; x=1796710453;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YNXQPkQhQv+krFoRyutEY0w5RkWHUQhverk3yRriWFQ=;
        b=xQaLJ9r6tXQjJt5burW9bTN8va8REWELMQFgJy0Gl8ZcaGrgXMWbt3Vzl1NwR+Z0OB
         F415vE+JowDHPNnYnbze+z2PijMC7WZ+2do0KvGmhGGwUuFaQ7Z+1mu06ovnaxMeCPCt
         boX9cu2BuI/9GEI63opqsERrse38pUA7HOuBk32J39FMcw1VTI1WGfEWka2RgbPj0DLq
         HD1rlS/vzNaCKYeBjohOz3cPCbKQyMTiAWmWCYf6WAtKT0Cj4ge/EAgGzwi9uAZoeu0a
         aWJVPxO4INgMGa+x0xz7iN6kHL80/T39cY3ln+IxaIk7JW5sYVhOF89pTTs+Ma8G/MxV
         Apjg==
X-Gm-Message-State: APuU4Z9U3waGxhFuxcvGdkCdLNDea1rv7CozAQGhEnOh0skYfermPXcb
	JWTCEPmU6Uji3ap4IVYK+bu0DYqCXmOWH5CQFYKgW0J9ZKI73p7xjVMi6wYPWq20LSsQCKjL8UM
	xFCLLfm9IHin2SHi4SOe35YHY2rfCmf+nIAQAu4E=
X-Gm-Gg: AZFdTZfq3aiU5s6ljQuWoyqKnoCphONaoN6AjY8dVhgMb/Lb4WTWo9ypTiRRY2IpaDG
	86g0IB+dkku9DPVvKj35YBYnbYwmeto0TKkqnPBfJGENi/NQAomFKhHMckbnwhYCPkllRvmwuFO
	Z71ItQnTV8UCJ6pLnqGIx5VJL9QCaLgZG4Z0wMjA/0QfuUh/FKk4rndz4/HZGuJMqzT8t84g2fU
	2tsskndMW4sXEstv+sZmD1l/GQFxPTC0mHku9ai7vsdlb9BDBX3ei/crnZy7GpFThDZ3KPKyjc9
	TjDc6s7ty6T+uWb3GUM6TjbroH/ZJ2fqpnhvQpaRxDfIRqWZ9N5PmI3yDqIhPbJByljDkWhvhEF
	s9YPIaqWhHXgMykUTEVNaS3W8dRIrmVAloSPKrUgc0l6U/5HxpFNCmF7hI/UKvlQMuUsc4gKIjO
	Vljnr4oazLG0Tkeev+U5YVgFsBrOhAL/tU93EUoD3L0TpNw3bm7UAy
X-Received: by 2002:a05:6808:4f09:b0:568:2816:33bc with SMTP id
 5614622812f47-57a0ccd186fmr34043110b6e.66.1796105653068; Mon, 30 Nov 2026
 22:14:13 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129125021.2677784-1-hjf3108@gmail.com>
In-Reply-To: <20261129125021.2677784-1-hjf3108@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 1 Dec 2026 14:13:35 +0800
X-Gm-Features: Aa3M54p6XhUaWFEdUJ4uQN_RcfeeBC_ETJM9zs-kjtPI91ez2NuTQf_6eDPihNc
Message-ID: <CABOQOSU5kYtapQtnAsSujHEc0N2jNYnaCXTg+Q0t_+Pn46iutQ@mail.gmail.com>
Subject: Re: [RFC PATCH wireless-next] wifi: mac80211: follow the BSS color of
 the AP's beacons
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 20:50, Ho Jie Feng <hjf3108@gmail.com> wrote:
>
> A station sets bss_conf->he_bss_color only from the HE Operation element
> of the (Re)Association Response. When the AP changes its BSS color,
> the update is not processed in the mac80211 stack, and the driver
> is never notified. Most drivers upstream handle this in their firmware,
> but drivers such as rtw89 do not, and so the connection will drop
> until it reassociates.
>
> Parse the BSS color change in ieee80211_rx_mgmt_beacon(), and notify
> the driver of it. The parsing has to happen even when the CRC is
> the same since the CRC does not cover the element for color change.
> Therefore, elements in the profile can also change without changing
> the CRC.
>
> The CRC same path now calls ieee80211_link_info_change_notify()
> unconditionally, but it returns immediately if changed is 0, and the
> only other flag set before the CRC check is BSS_CHANGED_P2P_PS, where
> setting it also clears beacon_crc_valid, where the CRC check fails.
>
> Known caveats:
>
> The station switches on the first usable beacon with the new color.
> Switching on the BSS Color Change Announcement countdown would need a
> timer like the one used for channel switches.
>
> Same CRC beacon can also change WMM and MU EDCA parameters.
> This requires some interaction with S1G checks, so due to the
> complexity of the change, this is left out
>
> Testing:
>
> rtw89 with RTL8852CE. Previously, on a color change, it drops the
> connection and requires a reassociation. With this patch and a
> separate patch to rtw89 to put the new color into the device,
> it stays connected.
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

--signoff was missed when generating the patch
> ---
>  net/mac80211/mlme.c | 60 +++++++++++++++++++++++++++++++++++----------
>  1 file changed, 47 insertions(+), 13 deletions(-)
>
> diff --git a/net/mac80211/mlme.c b/net/mac80211/mlme.c
> index 4ea214e250..be99493547 100644
> --- a/net/mac80211/mlme.c
> +++ b/net/mac80211/mlme.c
> @@ -5897,6 +5897,39 @@ static bool ieee80211_twt_bcast_support(struct ieee80211_sub_if_data *sdata,
>                         IEEE80211_HE_MAC_CAP2_BCAST_TWT);
>  }
>
> +static void
> +ieee80211_he_oper_to_bss_color(const struct ieee80211_he_operation *he_oper,
> +                              struct cfg80211_he_bss_color *bss_color)
> +{
> +       bss_color->color = le32_get_bits(he_oper->he_oper_params,
> +                                        IEEE80211_HE_OPERATION_BSS_COLOR_MASK);
> +       bss_color->partial = le32_get_bits(he_oper->he_oper_params,
> +                                          IEEE80211_HE_OPERATION_PARTIAL_BSS_COLOR);
> +       bss_color->enabled = !le32_get_bits(he_oper->he_oper_params,
> +                                           IEEE80211_HE_OPERATION_BSS_COLOR_DISABLED);
> +}
> +
> +static u64
> +ieee80211_recalc_he_bss_color(struct ieee80211_link_data *link,
> +                             const struct ieee80211_he_operation *he_oper)
> +{
> +       struct cfg80211_he_bss_color *cur = &link->conf->he_bss_color;
> +       struct cfg80211_he_bss_color new;
> +
> +       ieee80211_he_oper_to_bss_color(he_oper, &new);
> +
> +       if (new.color == cur->color && new.partial == cur->partial &&
> +           new.enabled == cur->enabled)
> +               return 0;
> +
> +       link_dbg(link, "AP changed BSS color %u%s to %u%s\n",
> +                cur->color, cur->enabled ? "" : " (disabled)",
> +                new.color, new.enabled ? "" : " (disabled)");
> +
> +       *cur = new;
> +       return BSS_CHANGED_HE_BSS_COLOR;
> +}
> +
>  static void ieee80211_epcs_changed(struct ieee80211_sub_if_data *sdata,
>                                    bool enabled)
>  {
> @@ -6390,15 +6423,8 @@ bool ieee80211_assoc_config_link(struct ieee80211_mgd_assoc_data *assoc_data,
>                 ieee80211_twt_bcast_support(sdata, bss_conf, sband, link_sta);
>
>         if (bss_conf->he_support) {
> -               bss_conf->he_bss_color.color =
> -                       le32_get_bits(elems->he_operation->he_oper_params,
> -                                     IEEE80211_HE_OPERATION_BSS_COLOR_MASK);
> -               bss_conf->he_bss_color.partial =
> -                       le32_get_bits(elems->he_operation->he_oper_params,
> -                                     IEEE80211_HE_OPERATION_PARTIAL_BSS_COLOR);
> -               bss_conf->he_bss_color.enabled =
> -                       !le32_get_bits(elems->he_operation->he_oper_params,
> -                                      IEEE80211_HE_OPERATION_BSS_COLOR_DISABLED);
> +               ieee80211_he_oper_to_bss_color(elems->he_operation,
> +                                              &bss_conf->he_bss_color);
>
>                 if (bss_conf->he_bss_color.enabled)
>                         *changed |= BSS_CHANGED_HE_BSS_COLOR;
> @@ -8842,11 +8868,15 @@ static void ieee80211_rx_mgmt_beacon(struct ieee80211_link_data *link,
>                 bss_conf->sync_dtim_count = elems->dtim_count;
>         }
>
> -       if ((ncrc == link->u.mgd.beacon_crc && link->u.mgd.beacon_crc_valid) ||
> -           (ext && ieee80211_is_s1g_short_beacon(ext->frame_control,
> -                                                 parse_params.start,
> -                                                 parse_params.len)))
> +       /* Our EMA profile may reappear or change with the same CRC. */
> +       if (ncrc == link->u.mgd.beacon_crc && link->u.mgd.beacon_crc_valid)
> +               goto apply;
> +
> +       if (ext && ieee80211_is_s1g_short_beacon(ext->frame_control,
> +                                                parse_params.start,
> +                                                parse_params.len))
>                 goto free;
> +
>         link->u.mgd.beacon_crc = ncrc;
>         link->u.mgd.beacon_crc_valid = true;
>
> @@ -8994,6 +9024,10 @@ static void ieee80211_rx_mgmt_beacon(struct ieee80211_link_data *link,
>                 goto free;
>
>  apply:
> +       if (bss_conf->he_support && !elems->mbssid_nontx_profile_missing &&
> +           elems->he_operation)
> +               changed |= ieee80211_recalc_he_bss_color(link, elems->he_operation);
> +
>         ieee80211_link_info_change_notify(sdata, link, changed);
>  free:
>         kfree(elems);
>
> base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
> --
> 2.53.0
>
