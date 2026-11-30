Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044942;
	b=G9DoPBPl2RUgb31MW5njl7/P4+b6z7GSBV9C25W5KbE56E4XwUAb4DMchvJuIkJljU9q
	 lIFn5Hg0KQSTwGvx0j3ZD1r5BfHmIE5ZscCgmNpWD04KLhMAjedRssXXEBks+LwIKoCtF
	 5n4iUOAgHZCW8HO7WCR6OtAbfQma6xGjDtsDAmTisj18ySOSRleuZRgB/PB2OrEBZ3GBR
	 6/9z7wdmi1wiKQD4hbBu9HbooyG6R5WJG0T8jyPJ7mnMoe5HP6woDKZQ5+vgU28v4n3Hd
	 Jy/XGl3F54Ob4/4Lj9fRnsHsMwHLfF7StvpSop5RGmH8uSJac9vsQMsZcdjuAdtip7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AlmHWsKUiQM0PyRmE2XryOtLUws5goLsCIP9NdvcCL4=;
	b=InSAUyPkfWjYDbDzgINvgj2b+QmUcDYtCQeUp7yWG/16Lwd6nFud4syajaeIA5b78Wzo
	 1eISEUk8mSidzZeUJgJNvD509Q3aqNH0RLUYiPt8z7+4MC2hDwfsP+tAM4UzHWgRhe8K/
	 RmkiW3f4xiG3AJQYh7pl8JrovYtrFK9y1G8UkVChpA5b+gxaRclSmTBIvzJ/wV08b/BLa
	 PsKl6aASBmhCShPpYyVeQsfil94M3OF+a2313/GuCjG28fGk45GCST5oIidR2Mm16yQgz
	 UgRuYTevOAqO2071RVGR4zC+wopXIQd0UnmEmulw78MW03+QPCexLmV1tWPAbAIWd5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVX5lmZF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE94606A32E
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 13:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE94606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVX5lmZF
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862b76e3c8cso4550938a34.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 05:22:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796044941; cv=none;
        d=google.com; s=arc-20260327;
        b=aKfi4hjIchaoQOnLr764onS6ntKCAG8aqtrJTx/PQqJROROAwK+bhyuhHRb6xqmPT6
         8kBBufQjN91B1dLQbC5KHGz57tVcVkJK6uCXH/U3KQUA6V98ukKxUcycAq5fMviKtHmO
         so+TMbOHjkGj7LPEEafMKj4MBxsHml8MXHUT9haPGFJoJWiOpoNXt1JXsobElmNV1ji+
         GaEotPZImEJg2a5betorQTEpP5UO+oX2BUGBi6VMh5R2Wc3CYSTlY8jMs1VMznu8uMa+
         4pAuyHeJxXSVhv+0jw2roX5EgQvZu9Y+76KRzQwuOZc/Tzuz4dEEHvNRA+nbQrqTBXxE
         1FxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AlmHWsKUiQM0PyRmE2XryOtLUws5goLsCIP9NdvcCL4=;
        fh=IxFgA4GYFaZy7m9iVmjQZDosrD2rqfgjlh7WxlCsJBc=;
        b=GRt0AlgieStYsPyF2TxUInjFYQOguweirmAgzX8Y+Dp+LDr4ikmp1Gd4hEi6h0F97Q
         Ep3TlDwSdTQuDdeM3SllL1mKbhagqcltR9kE96PppOucHQky5koJmsVFjh5+51Vovtsl
         zsvmyrbeQszomq4/HM8F3ShLljEyzWcgJEPUR3Ibo5uT9SgI4SX01MR8dCfO8auOepYK
         v5eoS2VqDHQy4S+L4v51xH6i+8boMWF9WtAnEH50SGVzIWikApDRWYd6z5Bh60hN94G3
         g90wcF/taHOP8oKXAiG3fNGaIKpGjhYaDGFPPoYBuLO8TAWsp3EeWd22eIThH9ZoSVE2
         El0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044941; x=1796649741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AlmHWsKUiQM0PyRmE2XryOtLUws5goLsCIP9NdvcCL4=;
        b=nVX5lmZFeDaQEOy/sycCxf1MExHC/rwcOa5cI00/VZY7NLJuddMuUrCKTn13X2R0ZY
         HDuV8S2b+OylKJLMGIGfbKOCISrnTmekj8YsPx3/Ugsbz6CbCh+adHaeWOw6wjbgWYqU
         c7FrBwc5SXxFvfuW5wRjNYMQA4PtLOil7tQQ8MRRiQtAMTZj6JyglsWs4dXcxUJlSFN6
         EOVIeFJIZnY/+JKYQz6cI521jTXsbyDnqL5KUziSgjUkMzpz0uH+AW5DPXrquoQD/LKR
         9+hpTPSaC+VVEDIiakUOPFfh9hfQSyhs6KAZ4rNkhL8rF8oIPOpBoellbajoKyze6T3W
         0SWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044941; x=1796649741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlmHWsKUiQM0PyRmE2XryOtLUws5goLsCIP9NdvcCL4=;
        b=Zi6Eem7nLmP6ZufcNuyXnLl8UKaztlLhWu4K93iWkRzpHqU9I7gp1ut5Ry396U+kVZ
         sX52zKJFAMx/zjbklDO8EDZG4VpShXVsU6M5nfcVdEIyErQDq16qneG+TN3TAm/i59in
         iEktqqJsdBqdyoFNytqNKgqsZtcSNg0qJQFl549nUVZJjDkHm8Mk8lHh0/9fXalLlwEw
         jkTCLDD5U7EvuBk3Xk7P8V8IUIMYmrRqVJlK/W1tU1e2CFLKnfI00pLL5BB4pzuHXefs
         Z+N62qjsj0l8pA/rEiwf7SnZZFotG8Zdqfzx8heSzdr31gJGxe2iUI7/cm+8XRbxRu6U
         8u0w==
X-Gm-Message-State: APuU4Z9OYyqXsJsoCN+G7LkcOHNnu/KoM6kZdwrul5tROsQyAVVa4KeY
	ceCFia5eGD1usarbRVEZsxvC2fQAh1x3BX+ChIiX4Vbi6ChMgTg9PnKhAMOeUkEnMsmGEAnkuZI
	Ld09ASZrWiBLVsAtntwv3WOCVCxVJuMqC6eGtyyY=
X-Gm-Gg: AZFdTZdSPBzX+h4FX9PretW0zGknqP7qM9SWrTK/ez4bMKwBTPn2aAodt0/kz1871Dc
	Vm+U7iURwnHSLU+nDyoXP5YQjTgpwvjiLhIoAtIZqCctRGENL13vR5h6HGqMDSwXDVZoDV7M6cY
	QSpaYMtfcQGomURqo7GFmPVysdCVZahoKS8yeoAqOZcc+e/9dy0NdlPuYanV8S8q3uLY9TwIQpc
	jYFdYjtuDUTGgk0Wd9FDexCvB+P9ANJWD7HzsgBo9gDXtnDB7lhGxRLsEjKN4xnfwn8OQqtqH9s
	vqSMqWti2m7JRcWTCHAM5yiTguquI4HTUJsNSFIzjAsvLoLb3+qPtAhTrqSXauTsrkvxgDRULTX
	44E7MNC8yyE0aU6Qu9lkaMeROLMIzXD+6ZAsOjtdbzeS5q7A1Xq4/StQ5A9VyZuBmmx9WLShXOy
	9UvfCpRgRMJrKpBCXPY7t8juk9OPnLKRc=
X-Received: by 2002:a05:6830:6413:b0:862:abc2:9c52 with SMTP id
 46e09a7af769-8631562e308mr35537051a34.14.1796044940635; Mon, 30 Nov 2026
 05:22:20 -0800 (PST)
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
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 21:21:43 +0800
X-Gm-Features: Aa3M54qLV7wLZwt3bgIfSx7p6Kme6W3mi9t-FEzk7wT_HROBarxoBZnZlEKS0qY
Message-ID: <CABOQOSWzLpDoi=5v-QmZd6=Pb8x7TLOLhmqZ_NyWWmEe8ftWxg@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtlwifi: rtl8192ce: report no signal for
 frames without PHY status
To: =?UTF-8?Q?Antonio_Mart=C3=ADnez_Ram=C3=ADrez?= <antoniomartinezramirez@gmail.com>
Cc: linux-wireless@vger.kernel.org, pkshih@realtek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 at 21:20, Antonio Mart=C3=ADnez Ram=C3=ADrez
<antoniomartinezramirez@gmail.com> wrote:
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
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
> --
> 2.47.3
>
>
