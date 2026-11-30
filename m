Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045061;
	b=5cwaDTCZ7p5SpxBT/9egBYNEY/giFKOywol/+Yg5eJTjsany70Ib6SobGsNzl7XKj9BA
	 KfRkJjzx2Hqx8WU1c17z243GwLZBmIUiUdkqIvJDOlZFZZg9c3vxdVI0SGMtSx2dlZQ36
	 EB2R7iZB9huxAwQf6dpKUWeK30mSG0kLbqm8SunxYHeZiy5+IoCYOItXRZ/VOSvBIOiZa
	 PEY56wyhUrAmwKLPyj0CDpCAEgboULIG57Rukg5tuDYIq/wmhydU4jMekNRtTCbrFhOrB
	 WDP3gAirVnPXPPEprIBAcQRCow7bkSNTkuhweY4T+cJduBHbpI5z7To86LyTx5nOejg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ciVbZmY8Sqlgh+IC+W+mD/CVqMovUa3Ut27J+HjuEDs=;
	b=Vec5Ppemdlc4hlZcFNoPR3QHDxBnOe7lVWcJv0e++kYcGD6lXeDb868Mp3J8ko0apT3k
	 8uIbI8lqLjddqrjHE1NuURTbnk0TFJcLfYdRDQpYdvC1hlp3niZnxPVFGBFWxiQVJb3R0
	 5X7UP4rnohqpwaflRAu6jyDlpE3QmY7OxJgxAqYve73KIe35DBeSeaVAnPPAeLx5n3LGF
	 R+Hub6GhSNyo1uoB1eiFIm8z7IXVeTf4qcb/YeYceh4+PMAQ0myCvfNRLIQGvjfxfHz81
	 QKD/Kw4vMW2izXaNa7zdoQMKgWfNGiWt2SnU9xEX+C8YpEoyMaT3jR1vD2zN3td3k4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7W2BnEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E23B606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E23B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7W2BnEN
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1998665c88.0
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 05:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045060; cv=none;
        d=google.com; s=arc-20260327;
        b=UQdU0KKENGN5M4Q3Gu2ZEixwE+eOBTmB2bNfBint72In3HS642iNMUPCTCiLSHL1AX
         YgO9xIKjS9PTOaHCSwUFNTwVxavVqQg5Vo0a4WBCwNSWkHuDJuZl6mhzOJf6dwNs+HLd
         ksFnAu+cn/qn1p/uQ78smZPUc7dLg+RwxXAm5HMPgTHiPnY8619NeKc69lmtaAYPUg8/
         YihO4d9wqVnKvvgZc+b2ZIqd2vIZ+YHJad20GvgBrHNaYePepOAmChmvVE/OJdvWIbbC
         DZy3BRq4ALSTFyuOvj7LzMc+7F/iy+rC+X18UEc80byywqlV4qnhiabOG8CDZxgyR99g
         OMrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ciVbZmY8Sqlgh+IC+W+mD/CVqMovUa3Ut27J+HjuEDs=;
        fh=9WldBRlRtbXZDyFR8AAB0r3m1QxMTnrA0PJPmHd+ThE=;
        b=Svte0iUl2U9MI+/UpeJemakyfOkSW+gjXWyBrMKsjd+E66mxjdMieyKDowrSebzKGu
         kx0VnQ4xi48v7Y9MF17Wnlwyd+McCAVoIYY/TZoS2XKwDsz8b7aFxmH5RR59O1A8r94X
         GYxpm0VvD4RYqTUYbRQtV2J5lmZm9gTlZRIGGN9um0zU/S5hqJ0dudF/WnCcgyohG1x3
         4WY8mMxaB4CWuthEWo65KMNSl1N38J1fOZ0eE0dTPjVb9VTUpDh4jluUcUqXNqfK3f4I
         C8SRgC6DcHDxmTjBvgvRM/4+2B+btPB6GAhp5AIgwormPtcWC/iWi/WezCOLeeioTYkp
         ZcYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045060; x=1796649860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ciVbZmY8Sqlgh+IC+W+mD/CVqMovUa3Ut27J+HjuEDs=;
        b=Y7W2BnENWILTvJpFcmr18qf3f5zNHxXsAIutKNlnGqqo0DVxITsNe0fUyssbEgPykF
         O0iiBYtk2fCwUWQflnnLFPenst06vg/T0atSbE7XZoC5fTpjzdCfE+P5pJyV5Knsrl0D
         CXq7iVaWX03TztF5Aftcv4WptLQZzCcOXKBXOElYGOilzov2MvwiGTtALz0e8ACx06bN
         NVaHtSDYzkv2KqH/bggPdz7X8v1xFfP9GV36MkrYqo0SlS8seBgxazz5MaCFBh4+KGeh
         hEX+/6HY3brP6y2G38Ns1tXBaXzGCSAwL+bg5DGq4fCLDjZRFf0w8YypMo5mdmvgLZXL
         Cr/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045060; x=1796649860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciVbZmY8Sqlgh+IC+W+mD/CVqMovUa3Ut27J+HjuEDs=;
        b=vQAUzdZhSyHBgVAYZhnvy4FscHw3x3RuuB22AXi1W5rpfDBVHhqCrVz806CunypwpW
         4j7LZtGFep/ofgkb+PWaFSRt8QNYr/c1Bl7LJ9tZ20+lXq4OGrSlnDBSMr/b2lsSXcKt
         M8m/HDwgoMThQ+0TXTgA8jryrpzFsR8e1obimvXybIFViCkRiNgdbRvO7tFRZXtxcyPj
         0VU+KCMuqVKYaMXSD7DfKKneS/NTd6Q5YDvBeR6R1LMpNYxjljA+Aw0YulY5FtWVnQYz
         1opPvo8mp0M+yfsxCn6u+Xd1v5d4U9zhuF/fPhzDllRN8jACJMtp6XMuRuABaUJNSs9l
         HkgA==
X-Gm-Message-State: APuU4Z/YifJJoEE9Pz7GF74Io3g5s2XWEVZIJIH1hVGAURX1YEQ7Gxer
	Acbxh+2UYOIUUSMFjHvTTMMNrbpr4QG3uUDQmxUIkFriLM2CwuFu05yGMPUXBdVAzrtAIza9Fca
	xVBY/4Wz+FE5oTC1FKceXgTmt35Epm5zrWldvHIs=
X-Gm-Gg: AZFdTZfuUK++F4p4npshQ+NA29zTlBTWo+okTyDtRhxT0zMSdu1eJhSFnEjilfCHtB5
	Cn+fVXowORHkSCznHhjHfT4C7HtabpxhrvN6joEAmt2vlVcyPp1r/D4ohijZDazfoj7XSJLxShp
	dPP+aSxAA+pVjWPWkU2IjPcobfjNBvb0MKxqLyI48V3HPq3y0xqE6pdjDDvZjIm3mFkoG2tgvhd
	Bixc4X0m866qjRLDHvHfFE4rvfba/UA+C5zcjqz91Q/FQXPFuk6akP2e6TbKB1ovjd3C822amtI
	XOR39Zaxxc65J28gJZpXA36MaQlsRA8hWCPfuNVbM4joWr9O6Ig32s8JkyMM7c8Hl+NMCwAdK/d
	QiNPuIxQEndKcwqqMa8n9K/5MkSVHR5nDbA==
X-Received: by 2002:a05:701a:ccce:20b0:1b5:9075:2334 with SMTP id
 a92af1059eb24-1b590752388mr13725943c88.12.1796045060206; Mon, 30 Nov 2026
 05:24:20 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130094232.8734-1-antoniomartinezramirez@gmail.com>
In-Reply-To: <20261130094232.8734-1-antoniomartinezramirez@gmail.com>
From: =?UTF-8?Q?Antonio_Mart=C3=ADnez_Ram=C3=ADrez?= <antoniomartinezramirez@gmail.com>
Date: Mon, 30 Nov 2026 14:24:08 +0100
X-Gm-Features: Aa3M54qiPY9rAQUHaHqhWH0eN6a5u1eH4wyD3wkYJAxXDR-yFD4HKUtSFS8GIuQ
Message-ID: <CAMy3UiF+-nh7ahgdoQsVyP=iFhzZhsTdgQSRAW6pu3uRAnLUAw@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtlwifi: rtl8192ce: report no signal for
 frames without PHY status
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ping-Ke,

A follow-up on the hardware testing.

I have now tested a locally built RTL8192CE module containing the same
two-line change on my physical RTL8192CE (PCI 10ec:8178), running
Debian 13 with kernel 7.2.2-antonio.

Using an entry kprobe and a kretprobe, I captured the following matching
RX descriptor records:

    entry:  phystatus=3D0, recvsignalpower=3D0
    return: phystatus=3D0, recvsignalpower=3D0, signal=3D+10 dBm,
            RX_FLAG_NO_SIGNAL_VAL=3D1, return value=3Dtrue

The RX flags were 0x20102, compared with 0x20002 in the previous
observation on the original driver.

One descriptor pair was analysed. Both probes recorded two hits
with zero missed hits, and all trace buffer loss counters were zero.

Wi-Fi connectivity to the local router was verified before the test,
with the modified module loaded, and after restoring the original
module. All three ping checks completed with zero packet loss.

The tracing probes were removed successfully, and the original driver
was restored and its identity verified.

This confirms the expected flag behaviour on physical RTL8192CE
hardware. Delivery to mac80211 and station signal statistics were
not tested.

Thanks,
Antonio

El lun, 30 nov 2026 a las 10:43, Antonio Mart=C3=ADnez Ram=C3=ADrez
(<antoniomartinezramirez@gmail.com>) escribi=C3=B3:
>
> Without PHY status, rtl92ce_rx_query_desc() skips the PHY translator but
> still assigns recvsignalpower + 10 to the RX signal. The PCI RX loop
> reuses stats and clears rx_status for each descriptor, so a missing
> measurement can be reported as a valid signal value.
>
> Tracing the original driver on RTL8192CE hardware recorded one RX
> descriptor with no PHY status, zero recvsignalpower before and after
> the query, signal +10 dBm and RX_FLAG_NO_SIGNAL_VAL unset.
>
> Set RX_FLAG_NO_SIGNAL_VAL when PHY status is absent and retain the
> historical +10 assignment. Follow Ho Jie Feng's RTL8192D change,
> d25adca7a8d5 ("wifi: rtlwifi: rtl8192d: report no signal for frames
> without PHY status"). Limit this follow-up to RTL8192CE, for which
> physical hardware and the original-driver observation are available.
>
> All eight rtl8192ce C files compiled and rtl8192ce.o linked with
> W=3D1 and no warnings. A full module build and runtime testing of the
> modified driver have not been completed.
>
> ChatGPT and OpenAI Codex assisted with RX-path analysis, adapting the
> RTL8192D change, temporary tracing and drafting. The requests were to
> investigate this hardware and keep the proposed change minimal.
>
> Link: https://lore.kernel.org/linux-wireless/20261130005208.3375-1-antoni=
omartinezramirez@gmail.com/
> Link: https://github.com/pkshih/rtw/commit/d25adca7a8d556f24816b67e6b8e5a=
ab62e920de
> Signed-off-by: Antonio Mart=C3=ADnez Ram=C3=ADrez <antoniomartinezramirez=
@gmail.com>
> ---
>  drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c b/drive=
rs/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
> index 9947205..005093c 100644
> --- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
> +++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ce/trx.c
> @@ -331,6 +331,8 @@ bool rtl92ce_rx_query_desc(struct ieee80211_hw *hw,
>                 _rtl92ce_translate_rx_signal_stuff(hw,
>                                                    skb, stats, pdesc,
>                                                    p_drvinfo);
> +       } else {
> +               rx_status->flag |=3D RX_FLAG_NO_SIGNAL_VAL;
>         }
>
>         /*rx_status->qual =3D stats->signal; */
>
> base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
> --
> 2.47.3
>
