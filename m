Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545796;
	b=I4PuKuB1lC306Gnlnv19Kb8G4rFcY4xtzhGYZiTqpzl5Au3QjCyIhG7jyfpEKtkXhmqT
	 kJ+xvfTyS+ADJOBX8xEHemrxrEGa5FuPhxc93CxGQwzZoumqFCKh3qfovWtKCTxcXk38e
	 ZL1G2lIpmUsabLAjkSekY3P+SthD7iyoLOrOQe5cn2hSHz/V29q8G3fQOfG1dFuJK24zB
	 dbC4qr3+HwftZElsG1ETaDSPH9IFhqARJeYtoBzKO4/5e5Gyph6S6e3j3OOTUjPYzN5Ek
	 7ERWVfXKnyMypxtxXJjHmV4Rg9mcnA66XDh9tKApY2q/E58Df/vhjuBhmdF9xyZCH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
	b=N7fQHMegn2L//nHdruVckxJ4S67ebQhGPClirmWnQjLao0ytwwR9tbo7qEJOLeshM8X9
	 7cbQHQ3uurqGJD+DYLZ04NsrJuBv0VdpG++dx0Oj1SKl5tZhQE+OnYUsQcoVf1Vzyj/PR
	 4/KAM40fzFS1NsWQTW+Rhb0GYfgtAikFyiSIvilVgGGJ9nQ98Y884nS4zpfFmMUgS7MzH
	 58TM6JF8eXbTk66c3OnefjOxD/EB26ZI4oFM62pXAWvVKkmYI/atMuzRzLhXINZedWUet
	 /HmVq2mcbG1XqWorfq8Z7GSTzD/EuXxLOc3hljKX/yvYAgOyLzqZ12pg9xKOIJu24ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/SrQT5R";
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37EC606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 12:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/SrQT5R
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c344338b16so55381551fa.0
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 04:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545794; x=1799150594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
        b=p/SrQT5R7JYexS+CaZnOcV2NXTsdHkIopgGsKap743UtHvC8gU+1KPFDz8b9ssKh4l
         bLCf3A29DF1+Af+R+s/HhEhu9aO0oP1isSRE72KUJsDiXj1gHSvAaCr1qkmffFIhA8o5
         aUtqPtM3Ll93okLwlCQMhCUbKULRgg8JaX8VtnFA0i2UMFXVUfJWoUFukkxB5V3xDR5o
         tfwgFuDHlKyFbrXcn47iVeJTDIXaUiMoZ18EOrGf34SWyS6xC+VBIT8rJu+iRVvDRikd
         bVRcmvSnBLmnchzXgiFUhKxDOtn9QafISc8DbgKD6Ynb3NfmKRERCkZ7bj5VCyrZ5heS
         iD/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545794; x=1799150594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7hRXCTjER/PgHz3+yJZCNV6YCptC7X4YYIel7lnNkk=;
        b=CpCSOo7n6PDT+TpZ6emrBBjeXyzBgoQlttLpazd4K//QQpiZGLwGzmIKGshmg+y0CM
         90WXBxTpOd7Ez0+oXVFMdvprpXIalmcZxcDTzv7ej5v85JIgAwm9NWVjnGVgrYWCC9+a
         2v0WEWRaJQ0i3vUL0OW26xwhelKHRahCct3x+zHs9NnmgVJGZGOGl6A0OXxl0cgZJQ/o
         W11IuYY9vJ5f3ABhIgvHSW4juZJcvz6eELXzgEhmNFoyUlRg6lBsGlUUX2JbCI5bxGEF
         5ZZCXQ7Nh/BJg/BwqNAGFNndG78aqCpeqjWsMBfTjlcBI4DcjRWWSY1cwXOpP0x0jTht
         qHtQ==
X-Forwarded-Encrypted: i=1; AL+hErEtVxeuoBqFs3VkbTrpSszLS9u/PY5j7zdIVTIWpZAj+Ho4PyZMI3IarfH3mq79nNnQnCmlhWeR7lKV68MCnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiEKcSwhQOWvdHUJiOovmWra/fGyMFwaBXw91xLgISNwD8bwn5
	36VMRWGjBEU62uLHHAraIo5mdTrPuyzs7yopNBnRdwYOiCuD+JYfEsox
X-Gm-Gg: AZFdTZcIns9t45bN3zbet7RQOylrAD2vKBArkgQPDIunLp+2DtWcN4mHQQ/FC8Z+jI3
	cjSgOjGUohrp2ZMjvJoc9yFRx8OWSnVzbRXFntw+8qsEZ8icbDcgUd8gnUZWFBj2oKTZVn+LpAd
	p3/KxGVRsxS9Vf2WNFMh0UZin9xu5OSVfL5DKrV+4c/zcLNwPVFZtepco9kOLvYGv4RruJoF35e
	mccyjKYoGk5blPjqccxflIQB7qt9NreNzjf5olIELjWlesUenU1IRlK4nSENEJ8OQH3J0INpfDc
	/UK6MAdn6cnBUiMbYjWmgh3YDA3l8TOVptqB9g5Btr+l5zz7slOEKHFB2xzIzZWJujpbfl9bNvO
	pG+tpNKmkmh2I1iTC9DIJlztDxzZtQlNJhQ5ud4GuqhrQKf2dID9mNxIZRTNMrdMaK9Cx75t46I
	MLMOSRceeeyoPk4B5BX2SeN1bmkiGA1c9rBzXN9FG1SyKOC+Bpi0DX/wHGVtC7UOLAj/Msn46A6
	yg+ZLvISKFbvVp7Wt7zMWoUR2oY9/dnFnq/9GMshEiuSvejp9sIN5n84UwQqIHYKLt8q899UYBj
	BIJ2WjRT0ZEIFpjgUT5KoDYIoRIF9zWxotE2m45dfzdtspdiARoSeDKxm/d1JGiHWp7sPO3r+RB
	3fOtG753+hQ==
X-Received: by 2002:a2e:be09:0:b0:3b5:24b7:28ec with SMTP id 38308e7fff4ca-3c2519f4247mr42427981fa.1.1798545793534;
        Tue, 29 Dec 2026 04:03:13 -0800 (PST)
Received: from [192.168.1.68] (host-93-124-126-216.dsl.sura.ru. [93.124.126.216])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3e2csm33377141fa.29.2026.12.29.04.03.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:03:12 -0800 (PST)
Message-ID: <03ce69c8-352e-4229-a91f-db11b8fab6dc@gmail.com>
Date: Tue, 29 Dec 2026 15:03:11 +0300
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: =?UTF-8?B?0JzQsNC60YHQuNC8?= <detopuse@gmail.com>
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

 >   ath11k_pci 0000:02:00.0: failed to power up mhi: -110

I can confirm the same failure on an HONOR BMH-WDX9 running Arch Linux
with a Qualcomm QCNFA765 (17cb:1103, subsystem 105b:e0cc), WCN6855 hw2.1.

Wi-Fi kept working after upgrading linux-firmware-atheros from
20261124-1 to 20261224-1. It first failed on resume from s2idle
on 7.3.6-zen1-1-zen. The same MHI timeout then occurred at boot
on both 7.3.11-zen1-2-zen and 6.18.71-2-lts.

Downgrading only linux-firmware-atheros to 20261124-1 and rebooting
was not enough. After a full shutdown and power-on, Wi-Fi worked
again on 7.3.11-zen1-2-zen. The kernel log confirms that firmware
3.6510.41 loaded successfully.

Thanks!

