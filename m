Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449221;
	b=lYbYo+Wm+Q9oA7BXHDfUUhGz01q8N8tM/dHL2YVXbZn0fTMH8ffsrk5Qk7ZT/DYoQuUu
	 sgbEA6o8WkNdHwhKFmrC9c40hz1h/8uZ/tHF208DxMcMG0MgyQ8AnAVqLbXxB0nNZvc+B
	 XxsYBkcDbE39+e6EQNruxEfaRVmX6o38/EByTjrbZxqj/QOQKV7qmnpHVelXO3KkIY1gW
	 /9wTtblZ3NHqvyL5uXYcyqNXIyCVvWdnL8C+t5AJt5NcOhpNkatTlhp+i8vUrkW7pRlI4
	 9uye/rTgYBCYCGihfKkRmxGokhMwhNHiQTyOg6HzJntipgcvxXP7rH7vLT2AGzwb6qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
	b=kqkBX0CkXezopbz/MkO5pFsx5V8V6sV/zDb9KsC0hG/oUJgDwriURiQxCdGwQ7iSHZFq
	 f4RYe670BORSq2ILoJOAD3/IKlbICR4hZ4rqkcyYy1K5BGMYljMqv7HLTLJQWJ5PKva5j
	 MXfCcoYT9LPw8zJXdaABdSKSd5vO4Khe7Y665qbfQru4ax48aNr0f9tv1w6HvaWirJDQU
	 9Cnw+0T42xWXGPI6yMs5+q9EUZncV6HXyHcKpx6UiCviONhrdh90Ivexi7bUf32gd01Gn
	 JbMDO3i+2y3Rd9gZ33lK8V9GWFJGpOkg8LS0r4V2MBF/M0rR72DiyHFbDpTTZ1oKEfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKK8eDGK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD01A606A684
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 09:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD01A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKK8eDGK
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso8577058eec.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 01:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798449220; cv=none;
        d=google.com; s=arc-20260327;
        b=aJDpQfjie4//OoWs+/tvnX16D6t4b77iY3Vn0bPj9TljN4A2EKL+Tn5OYdPFTLB0We
         XFFaRyw4AQ7CkrR3U9mGPmJYJf5ur2PfCl6JI00Uj48V1UUjpaE5ifaqrf1kiIa4BY3h
         x2YfwX/4DlW0NcwL3LW6J+Hn4jIe+a6b7iYNbtZzm1z7YpqLspBO3tXqMXSPpCeLqQsB
         nojC+vn5FxwyHy5GKF/EeLvuFUm3VuSMofz6q9FoLNaDKDBr+8tRD/2HV2Oo1mjh78vC
         SxZG9odjn9w2175Jtn5nwnRnak//nWo9BlFm5MfDLRpGbenFvtzzB2aKsPDxs8G4LgYF
         4Ccg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
        fh=YaVU00hZ0xsVn8yJu9mfuhnsrmahNLXfBXecSd55n/A=;
        b=qoSLiQ8jMOQPKpY+DD5Glz2EWv+vuhuDEsM4cOvvPVbUN3lKsrDhXKXwKQ9daBM69D
         X4mjJhrR29Pt9ZT56w+DOuugb/YJeAdeMxj7kw63IRLFvmCQrBHvR3s3vhmUl8W9bW+Q
         hnv2HkQ7h+qsFmYEZnwfGXx+gWjVntv3PFwVudH+RFu1+N5CPXjQ8CqUHtWlhQWgGZeJ
         uEoLhcIlgfsglg8DEmZW9HcVwFIBkp3sX8vC78ZX70/u+23HgLO118PlVkFy1RtcDpTb
         zL9mSqU0NYgAVu5dvES700xlm1qKEaSh3afgBGfljEZp4w7b1TBn7GjngSHxDiQjbmX6
         8FgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798449220; x=1799054020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
        b=yKK8eDGKf25DHJQ8Zz+5JPOC0fjVJV7/IdcqsBFrDAYIN8RGr30XSRhw3QoyRYWi6C
         VEfj15osBsy4/m1e2l0TyEuXnFVPfCs4DBhLZubLqCphpC9SV3etVVOoYyOf8rzQ6c7k
         BvhIfNspWUDoLw4KTYOqX0xAfuFrT7muIogj6ifBrNaPuaP8shquzfmWbYqw/NVsFL5w
         SYLJaI1z56s/ztWXELIchIHL5wm0gEffjNtS3iTBn4Nqg730o3QoFtZX0lQO1tLQBRkq
         eWOH0QKcfQI1dH3Yhoi3sxOnqMtBJj4GVCWbO8BIRc1WMDs0CDeX4sRWtFYpjWLHQPHB
         kGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449220; x=1799054020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=na0QQCdfKo9nBXzf3MnweHawNc5PIBun6h8E7m7m0Nk=;
        b=Yc39TMHfrWMA0mAiROcZL59QcX02GL2jmocrSjJI3cjgpeU07GwY7KE21A+XybJrPa
         KqwYcG0CRKTGeQ3neABoKJqNzb7h9xHzAy1EwdSkEtKclX/ixBzqBmmEmymhLafjMYZy
         KlCcGTzOV5h4PUawqNmj+kCWGDxGHwEV5am4cKwb7MQqSw8GGuRkwBm5IDfSb0smjzMt
         Q+WmNDv7JjUDOzg5zipoaXXgS1Jcz8EBJx8WLQgsRmbp8IWUPtiibYs2eQ0dMPJFAKaH
         zLzjj4DLxqF7o44VWYQuAGCJw4THxYIn6v5lCDxTKve1kmLZzEt0RP6rZkDvM+uU3hUH
         R25w==
X-Forwarded-Encrypted: i=1; AL+hErGXSpvR3cfh1nqFQfwfZS7dvpJaw1dNKYjua8ibv3tAyRIQ1Hp8EBk7rGYxCCvUhI1W5ha6jNzg+QJ39/QjtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVyTvrp0RjWGDMQYGTgXRAJngadzUOQKhqimWeg6iE/iA5WpJi
	43dlKG7BKPpJAJ31KnMArcFPwRqbxtY04R67bG36SZ0xYgmbFsobQesNdVlGHdYGzi/uPQ9eISi
	C280jJzghRnGsL8I0iE9RN9rHH2DVDrTGWCF9piNMNg==
X-Gm-Gg: AZFdTZcpoNXtm7qCqyAFG3LABYskfB1Pz8ZwStYYQT4HG0UIPSoLjBn3BbAr09vNd+D
	tESdV8vNfbowW0yxZqGzi+dQRsvrBHO2F+5SMuFm8WVdUqjtJgkg+18YrTxg8r2IgRZb2xkNHRV
	dQKVrDAfEsxl1sHEZ0bwQNs0UIPTNzGFnuPk/aqpGjb6n0vnaXpf71Gw22VjShAcLfD1XsWsiF0
	QuFjOAly9WoorL5B1mFDGEUUIn2PkHI6djdx12kOHo5gNt17j5M4ODQje/UWUCLKrdPoASgp0Y8
	n5t/BXO/jLkcYyXS/X55kWxFurV51JnfwJ62tm8nqxvcMRs2W7jNswDFP6BOGyKcGYfVv084IbV
	IGVTqRJD8GTdN9q3z+hO+TlLxXZaUWh2zd1CUkBeNJVcXfNKUvroUvGicpd7WdKq+/6al7ng8/f
	lgAMptaw9JKWSQfUY5mnkv9c0PKNDOjxr94I7uTBxj/37XJCpiU/Fsxpum6MP6qD7CgEyCFxY/Y
	g==
X-Received: by 2002:a05:7300:372c:b0:38d:1c2:d942 with SMTP id
 5a478bee46e88-38d01c2db43mr27757978eec.22.1798449219805; Mon, 28 Dec 2026
 01:13:39 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227204822.831800-1-alan241093@gmail.com> <a6361399f7944b01a0ece674cdebd612@realtek.com>
In-Reply-To: <a6361399f7944b01a0ece674cdebd612@realtek.com>
From: Alan Almeida <alan241093@gmail.com>
Date: Mon, 28 Dec 2026 14:43:28 +0530
X-Gm-Features: Aa3M54okLHTY4r1b_yfj-DuhBl30elz4p0U1Ua7x7EK-zWBW-lK04AoTkA2o3hY
Message-ID: <CACfKefCiVugcdK9KqxurrPEc9qJnzChyzE7A=pi1k6TMN35w_A@mail.gmail.com>
Subject: Re: [RFC PATCH rtw-next] wifi: rtl8xxxu: advance the DTIM count and
 buffer group frames on 8188e
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	Martin Kaistra <martin.kaistra@linutronix.de>, Bitterblue Smith <rtl8821cerfe2@gmail.com>, 
	=?UTF-8?Q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>, 
	Mehmet Fide <mehmet.fide@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ping-Ke Shih <pkshih@realtek.com> wrote:
> question: How many stations did you connect to AP mode simultaneously?

Only one at a time for the results in v1. I have now tested three at
once, an mt7921u and two phones, all in power save. All group frames
were sent after a DTIM beacon. The details are in the notes of v2.

> > +               IEEE80211_SKB_CB(skb)->control.vif =3D vif;
>
> Is this necessary? mac80211 missed to set vif for buffered BC?

No, ieee80211_xmit() sets it before the frame is buffered. I removed
the line and tested again.

I sent v2 as a normal patch, with the LLM disclosure in the notes.

On Mon, Dec 28, 2026 at 1:25=E2=80=AFPM Ping-Ke Shih <pkshih@realtek.com> w=
rote:
>
> Alan Almeida <alan241093@gmail.com> wrote:
> > In AP mode the driver uploads a beacon once and the chip repeats it. Th=
e
> > DTIM count in it never changes, the multicast bit of the TIM is never s=
et,
> > and group addressed frames are sent right away. Stations in power save
> > sleep through most of them, ARP requests included.
> >
> > rtw88 lets the hardware count (REG_DTIM_COUNTER_ROOT, 0x5a8), but the
> > 8188e does not have that counter: 0x5a8 always reads back 0. What it do=
es
> > have is a high queue that holds frames until the next beacon, whatever =
the
> > DTIM count of that beacon is.
> >
> > So do it like mt76x02u: get a new beacon from mac80211 for every beacon
> > interval, halfway between two beacons according to the TSF, and let
> > mac80211 buffer the group addressed frames
> > (IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING). Once a DTIM beacon has been
> > uploaded, put the buffered frames in the high queue, and the chip sends
> > them right after it.
> >
> > Limit how much is queued per DTIM to what fits in the 12 ms ATIM window=
.
> > The frames go out at 1 Mbps, and about 10 frames with 60 bytes of paylo=
ad
> > or a single one with 1400 bytes were seen per beacon. The rest waits in
> > mac80211, so it cannot fill the TX buffer of the chip.
> >
> > This is only enabled for the 8188e, the other chips are not tested.
> >
> > Tested on RTL8188EUS (TL-WN722N v2/v3) with a DTIM period of 2:
> >
> > - On air, the DTIM count is right in 419 of 419 beacons and all held fr=
ames
> >   follow a DTIM beacon that has the multicast bit set.
> > - A phone with the screen locked answers 45 and 48 of 50 broadcast ARP
> >   requests in two runs, and 5 of 50 without this change.
> > - With a station asleep and 50 broadcast frames per second offered,
> >   mac80211 fills its buffer of 128 frames, no beacon update fails, and
> >   after that a station still joins in 0.4 s and answers 25 of 25 pings.
>
> question: How many stations did you connect to AP mode simultaneously?
>
> >
> > Assisted-by: Claude:claude-opus-5-6
>
> No need this tag now.
>
> > Signed-off-by: Alan Almeida <alan241093@gmail.com>
>
> Only a small question. You can send format patch by next version.
>
> [...]
>
> > @@ -5843,6 +5852,67 @@ static void rtl8xxxu_send_beacon_frame(struct ie=
ee80211_hw *hw,
> >                 dev_err(dev, "%s: Failed to read beacon valid bit\n", _=
_func__);
> >  }
> >
> > +/*
> > + * The chip sends the frames in the high queue right after the next be=
acon,
> > + * whatever its DTIM count is, so hand them over only once the DTIM be=
acon is
> > + * in place. What does not fit in the ATIM window stays in mac80211 un=
til the
> > + * next DTIM, otherwise the high queue fills up the TX buffer of the c=
hip.
> > + */
> > +static void rtl8xxxu_send_buffered_bc(struct ieee80211_hw *hw,
> > +                                     struct ieee80211_vif *vif)
> > +{
> > +       struct sk_buff *skb, *next;
> > +       struct ieee80211_hdr *hdr;
> > +       u32 bytes =3D 0;
> > +
> > +       skb =3D ieee80211_get_buffered_bc(hw, vif);
> > +
> > +       while (skb) {
> > +               bytes +=3D skb->len + RTL8XXXU_BC_OVERHEAD;
> > +               next =3D bytes < RTL8XXXU_BC_BYTES_PER_DTIM ?
> > +                      ieee80211_get_buffered_bc(hw, vif) : NULL;
> > +
> > +               if (!next) {
> > +                       hdr =3D (struct ieee80211_hdr *)skb->data;
> > +                       hdr->frame_control &=3D ~cpu_to_le16(IEEE80211_=
FCTL_MOREDATA);
> > +               }
> > +
> > +               IEEE80211_SKB_CB(skb)->control.vif =3D vif;
>
> Is this necessary? mac80211 missed to set vif for buffered BC?
>
> > +               rtl8xxxu_tx(hw, NULL, skb);
> > +               skb =3D next;
> > +       }
> > +}
>
>
