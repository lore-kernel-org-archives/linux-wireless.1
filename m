Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036376;
	b=tBHbonuU1lXQ9s9et2FJNKGwoScT3SNniqrMpJ4y8y0yrx76RcjBFU/qylq5/QAlJkCM
	 uiS1/o3V1LjyR02N7cYYjicoWBgUddwj9mfRT4oejruqUJbfJMCY32dr00E2euvoABrZK
	 eA7+zQZ5vWBkGkdXGOAH3ya8sohNZQWuvZuSpSTECJK+KQ0ygr3oPlKz3v9bUjyJqwUjA
	 qSFyhgM9GDIqy5nS/copqmnBkHUNEmMhEEqm/xkGSxuWSFzKlx/pvVeSar3wTx2xXRu6y
	 KBbCiP3i2RMufA9J+4BBbAXFzaxouIPFcCgYWSw+XXhjWMU/HidtsW5RzuEKa8aTVUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=;
	b=ZA7RLyr1aGs9cC5JwAtruSaN9gyCGOcYDirNv92IpoggWmAc0+EFSeX59Usp+2Fat6Oj
	 Kz6qb+huuIfvv+yQSUmQpk2awpOlrToKApc/k85pVVu0NhjyAXHXEph6JgEIFNrILHsUv
	 dM255jL/zbikmnI+qqSgqjr2b077F9rZrMAwVtrt27WTOR2geWAA33kIVcXstPMM/opGl
	 5sMALKlBGhWtp4wY+r5j01YXGrQodPkJhLuW4QjVYybG5OaDR97vMbDPwuWzrrSwxyk/8
	 psrY+P3dCdCVMa9Ov4JVt89iC+G7XcZMOo8TNk0IBT+hT9wVOAdHpOY1I0ZXBu7ZYyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSMtEgIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63787606A31C
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 10:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63787606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSMtEgIj
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9213922de73so88301076d6.1
        for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 02:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036375; cv=none;
        d=google.com; s=arc-20260327;
        b=YBaRPrY3iFSibLI6WuhChO7l29zAp5L+fRM36U5fm7hTWVUD6pNlY4C7kVscTk5imM
         YD7uSp3pIOlvfRRdNyuzuqV/WvXupWymFSbsSl6KNI0Oa7D/Rq1NWhVi1LwdmQQgGK3V
         64sIp1wds0E9JrFoBWIhxb5hDxL5CWdU3whONh+8IcxktU0NRXh6K4r6fHls9uXLr/VL
         1w92+wMD9SwoyS3DRbwCPcguN708Vj/k7UkUVt+IwYya0c3EgxOTo0FCa+AuCJzICDiB
         m7zwjD2ajkIw+vJyEls4+rzv6smiULMkCgZjJ7ZA8T3L+TmdC2GnbKz1gcc+Y0lBMsGo
         cRMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=;
        fh=257NU1k7yWpMtvADl0QXIxasDlKNfhRrsESSisMuHik=;
        b=G5q2GsHhcLDI3qhLCIokFmhut4fyzz9vf/J98lTIQBUUFqS2S+3jqXm3mTSscEPwnP
         y/xs7QyyfpBit9vb0mDA7DkUQLfvSnTKUn/nmchWfUfSj6aLvDJR/vDvSk5tJdxVr7Kr
         C0YQKX8J7c7gkygFUMMOR09TUXrnsiWXPbYk9h90OYmXa2O7jzN9avhffyeybaeGPf/g
         YhnCRjzIwxMaShfF4CVGeDd0oQucijjfhBAjswXXUPZYTGPxtdHleOWyOZIK4J9myw8q
         6y5uh1Z2FTpdR3lBqjjGd9ErQ6Eswqt9oNLoP+1QCqGFSZVf1oBEybHtkcZ2IpDTF80/
         qEaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036375; x=1796641175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=;
        b=CSMtEgIjK2AXV6kCjhpSGTJC5hB9qL1ndpMpkDSVbD63UJ4dEAzIK7pzBedpnHwSsM
         LSTS9aXRLZthkZ7/GIMhm9PxwOhAJjXxi2ML1CG45NkfHGX6oOAgrKLRNuob14Z8i6We
         XH5dfWDFHCuuzTqXrtuuJZgykuwGa4e7nCRfAr+CZWUgv/p7PK0AVbGp7d2vyUyZYv5E
         UUs8foVtEZD0LqgAoVs6ttoIR0pVOl2wmxW/am0vLcsS4L70Kut3DG5VfwUzWI8vOWe2
         hNEcexvoArheUTGd8zJFc7xVP6BwMZgaaN3NXiQJ0nEvAPnYFvRd5529hxm3v/w9fw0I
         j9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036375; x=1796641175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1x2FVOhNg/BRn1KQoNl9lrio4zz1N3V6ejHKrq8fBJI=;
        b=jao59WViz5ZBNR7XUesf3Oa0x72g8twogfUXFVEuj5t+c53JscG+LstgU9bS6yX5dH
         jBpsnrnpHF+D0sXu/CIvuQimj1Z+Ah2QsanHY+tTSv8iMEuNfV6yVS3mLFE7cQJovY4t
         X2Jcc3uJxoT6D0Q87iOHRVo6SdDuO1aXLyntwR4rDLjbr05/dcwONbJGlK8uJe3Ln0ql
         DzXk07R1ll6zNUh9CmiEWIs7pzCVc35KCx5Iy2wEDCI7Nk+yqxX+lEgCWz1206urilCQ
         zDSnQKSY/PF2dWcXRRdcjvGYZZyo3Zj+p/vHqcNnZCxJl0uGfk+DYJH+B8a3wb9X+oXI
         VmNA==
X-Gm-Message-State: APuU4Z92BbO3Q2OO5xtFepSQ035OuqSFZv0h4ucH3/mrXfU/PtHnbWWz
	TYhbdpwbzhxDzqxHTjGzJ6i5jFSNWcv1FB6MXhIFykuAKavvw6CgZguVqiM5pTmLZR8mckHpppC
	Os8hXNoacyR7jRAiu8heOoRneMAXZB/GkWw==
X-Gm-Gg: AZFdTZc5516mYgPlB6mZ9oH5sJnZO4GLIRaugPdqDXiKxyvYOBagj71FT+qY8jRciD7
	CSFYff6jRuqeVhZGzj4uAny+/3a7jy/Q4Q2wj2yeGmxWip45pW7OXHQHY5Qfe48djmKF6MlwYgt
	98bL0/XY+LcDuChs45joAJi+MiT6Oy1HY8SLtDP8ILJ8NCH9O+3Pksca8WAyQGTZOSOb66S2BXt
	5HySoVxnjjQDpFI9FGFOzLvLbyzDFiMudiRgBHXoYmotqE1DloOiETMXOUWoR5O3qk1L45qlUDw
	WteHN0tRDBrIDc3soQsoHEQqNfklp9slIOGeU6famkhEv4lplhYrxI+UntY7SA6deqjh63Dynwf
	oV0yTSRIBloypxf1pVx8FW2aDXu8CNXIYr+EFNw==
X-Received: by 2002:a05:6214:3a86:b0:921:94e4:6456 with SMTP id
 6a1803df08f44-92194e46538mr196249126d6.17.1796036375373; Mon, 30 Nov 2026
 02:59:35 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
In-Reply-To: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
From: Morgan Wong <pbodq2@gmail.com>
Date: Mon, 30 Nov 2026 18:59:24 +0800
X-Gm-Features: Aa3M54o_q6q6lI2L8DLxEAtnKmyFlqC-X6OPYA19g9AsS2MIzzGfS6d3RDDRVUE
Message-ID: <CABzKGg0EdhCpdHCC03gofUftRLPQwOBjKKmpSOwFyfC_kjAHGQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please ignore the request of patches. There is nothing wrong with the
original code. I overlooked and made a mistake.
Sorry for bothering you.

Morgan Wong <pbodq2@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8829=E6=97=
=A5=E9=80=B1=E6=97=A5 =E4=B8=8B=E5=8D=885:03=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Unbalanced unlocks or repeated locks in the normal path cause kernel
> stall in the long run.
>
> Tested-on: Linksys WHW03 v2 with both radios,
> IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
> QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
> on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports=
)
>
> Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4"=
)
> Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akoll=
i@qti.qualcomm.com
> Signed-off-by: Morgan Wong <pbodq2@gmail.com>
> ---
>  drivers/net/wireless/ath/ath10k/htt_rx.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c
> b/drivers/net/wireless/ath/ath10k/htt_rx.c
> index ab2d373b4750..59b575dd5776 100644
> --- a/drivers/net/wireless/ath/ath10k/htt_rx.c
> +++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
> @@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath1=
0k *ar,
>   spin_lock_bh(&ar->data_lock);
>   peer =3D ath10k_peer_find_by_id(ar, peer_id);
>   if (!peer || !peer->sta) {
> - ath10k_warn(ar, "Invalid peer id %d peer stats buffer\n",
> + ath10k_warn(ar, "Invalid peer id %d in peer stats buffer\n",
>      peer_id);
>   goto out;
>   }
> @@ -3965,6 +3965,11 @@ static void ath10k_htt_fetch_peer_stats(struct
> ath10k *ar,
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
> + spin_unlock_bh(&ar->data_lock);
> + rcu_read_unlock();
> +
> + return;
>
>  out:
>   spin_unlock_bh(&ar->data_lock);
> @@ -4017,6 +4022,7 @@ static void ath10k_fetch_10_2_tx_stats(struct
> ath10k *ar, u8 *data)
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
>   spin_unlock_bh(&ar->data_lock);
>   rcu_read_unlock();
>
> --
> 2.56.1



--=20
Regards,

Morgan Wong
