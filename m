Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798090906;
	b=Bcv39ttc4WsHoguSoLOBnTf3Dx5kXCqzzK4cNN/uQm2/Xz6ZBDwkHGSXo4eJUODDw5ZM
	 Ghvoi/6rVZMWIwmUj466ZvRc93sccdOZvHw71jIWytF/rGDxosknucS7qHZfh3JuBXj80
	 l+hN4XJqCtZsMXtjUN+T6woka1Xs5Cq80e5y7iOAcYkW+kKqtXbJgkpEcRUake8GO57eZ
	 na94HOa1Xn15E16yP7ZLecDkX9XeODJ+IhY6j5hX7eGThtKy09FDfq2QJF0i54BE8uf5a
	 y0N1mP0Uo9la8id2itZCo/hde/3eyCgvOj7ORoHzulS6xzegyeAqbBsuWuFCez30e9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
	b=O7CztbfJbG7w2mJwvhYBjMNgPPyoVRw07NBPqYg2uWPcu022P+2Dd3g88qePkwbkjXdE
	 nK7rgSrMq2NuKDFr88S+G5uYNPFhsYKxky6o74lnPveMKUkZLG6GNfpzqfSFBr82SzMZC
	 eInEkyNWS0add4fICJaSb7/gL7TkBjeHHefs+83wVS6np6WH9I20zQoD7CWPUUOZW8aoV
	 SSj7K+DE0SuXy1XziUj8bjBLqeSOT/2YOcwnnQC9tTkbBy3UdeSWKD9AfSe5a8szEWkf8
	 fQOwlcs1elkrynOjsOWcgsX5WfXmerns8FL+sAWVu7WHveRoQsUZWJ7CLgzLailFBHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cicY/x9H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255E7606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 05:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cicY/x9H
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so23362185e9.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 21:41:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798090904; cv=none;
        d=google.com; s=arc-20260327;
        b=VQ48qHv9DRK1MK7wgb4A5XTjTboWOEif0eLDMAOe0aA0t6wvZDfpeptYceItjrjlv8
         meg4cLeYA1xWcboZpaSqIvwtpsCdPY9zBXeENLNGwh/Qhl3EOOHgeY53i53vx6xQZGeH
         Ef1SKA1/PKwF/CxjNUqaCVeDhvEDe93r92HILw70aRnsJ0TJ2Yu3hyf0P3OOR+BAJI10
         qoW87FLT5pDnjkuBqyOma5GPYJY3yzw9pMf7c6rANPI04uKQMYHTompEOIEaplEdC8Xr
         zT8xCwksNpREKePVbCfjk1EWowkXcQSyl1bjavL58Hd50ewuU8G3TCTZPN3I2wn9U3K8
         57pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        fh=XPbchwI1k21BGqCCTL298y28qvuy76vSls3oGYvJk8s=;
        b=UrdfF8zKPbWkxd+bA3D36x7HQP/2Nk6u5FCwquJie7XwVqYZhfqa242jJrpMCy7gl/
         C02/nP+p5N8qrKSJH6iAxVUbMgWC4xLzXzi4wwktH9lhxRpCfPklvaV+hHdlyX4MRTjZ
         cbt06PxAoGaOrzUBRHs42PMiYMztaE6IBBD2STP1O9vwxOnt0pRMYXzGi+BgSCXK7pEd
         TN9s0pAYZdyc+5jz93X/bK9/U/Dk2G6+7E+3UR84+0QaM7678eiepaBgOiYUDzfNUdj/
         LFaTJrbTppA19YL1Pk/EOxKqxEre6XDe+pg6T7mGvbV4MBlSfUw3nc6ArVS0aL88pS0X
         XROA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090904; x=1798695704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        b=cicY/x9HqEjsdNzzV49uUzYka0j1BOg+jEAFe1SeIPwKfLWO+UnU8ahsg2UBnj1vVc
         7a9URWMj6ZtbXI62MaN79gAMZhBA4tWapr1Ndy5v7BBUtH0Le+K59ZExJwRchbgOj+h1
         lj2YsSz10kqai6GH79LNxsr6gMvIKlm5huRfzPiAcPIHqd+7XzF7wHzK5e59dSI0iuG0
         /1dbevGj0YUT/6GgmjGQCSEqBOcwYRaPjBSQo+G29d8WcexyDyZUacQeADnr85QJiv2T
         6djIDEYRVI8RXdRknHWCfODnhKD2AtGquoYdiQVXJH0ZxrrhGHYjXfw6TFGgDdDcOlUf
         9KRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090904; x=1798695704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnr2Wi6VK5Bv/mcvq2CU+/VDZ/HiJ+IjbLhGZ/B5oK8=;
        b=UXL9OmZzwsQO6cslBcVdSw2D1/TmLd2Ou7xYMyAmGy2JD73J18AWEON5PNdeXQ/SLh
         KybErvMDDA+KlZwLlcMf/T6QyfKoBFsVJcEk8Hw+RDmVCaxC9aKEU9ZJagaKgzjt1Evx
         H6sdzWLgvQtma6Guu6Y4U2vZ7ADB3/cyg17piwVbx2M1zn23oNkAsq8reBo75Ey23w+V
         i83xeCmxkPPcf/oj6sumCB4FKCGVEUAAqPp/R2P9ILRRoI0BNZG8vp8KSi4RlNCIqWmj
         WDeCgSq973dJBQBXiLb5RDXMxp87y+0OL/Erek1uIB4jaaPow9ZMQQ8PxHD7g9c0amuI
         qXuQ==
X-Gm-Message-State: AB4q+uGpnAV4HZkE/KamUFiRW+eKUKJBGvJa5BN/m9STx7/mszP8vqUU
	1Yko2XknU4N4q71f5g46n8g3l0nLQLtIyXvuLhPAjItLMOpHC1bbZEOLwfOAVNN6KIYz/gLh3Pe
	RJ9WQcJjX+k8OGSwTuYBCHZYoA0JgPjA=
X-Gm-Gg: AZFdTZcr/SeUK13QVoc9oatojOXikqzJL3ajVlvvrYgacZBcFB0EXSL5zYvyEZOtNuD
	kLqeGJ78e7L291GWQEX5sY3YkCp/7CQdrLGU82WL72na3sclf/Lr+hyTgUqis6nuoTwUwoUcJR3
	tfp4eiDBvT5GHxbmxRCuVEfHoOICQHLbPukPfHik+0YykMAGhHPQapOj2X1Oc8IVA9pV87CDGZ+
	QKueX9U5uRCKMd34J0SY/H2jI6FHcJowzEl0bqXQq3Pv00yg95me3nMsb5NAMgqrkzaz2kJS5sV
	RnEA8+1MC5wQcUMznKfAKCvYg1LwK12cvnoGd2gpXUQ3rnH+AlM06U899oUCqr4GJ8okhql8wXn
	1AUOFoRJLtSW59WvA811VpzYfkyV48hB0E2Ikfag8rVMSciPUtuxRbtKOdnHd1wTd+EARoZ1zoo
	TNQKpkzIIFREgcWh9T
X-Received: by 2002:a05:6000:2381:b0:4ed:fd2c:fe06 with SMTP id
 ffacd0b85a97d-4effb7a6177mr13693252f8f.6.1798090904296; Wed, 23 Dec 2026
 21:41:44 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com> <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
From: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Date: Wed, 23 Dec 2026 21:41:33 -0800
X-Gm-Features: Aa3M54pl5HNmpWlgL8isSIItDK9nR3MTg3NfARI_cTyQikIcKpCydg4J8In17tA
Message-ID: <CAPDEY+Vt6E_2TO=uufnt557_yFZViaJUPKQApAQMbrXgMVQG8Q@mail.gmail.com>
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-hardening@vger.kernel.org, 
	Bill Wendling <morbo@google.com>, Kees Cook <kees@kernel.org>, 
	Justin Stitt <justinstitt@google.com>, Ping-Ke Shih <pkshih@realtek.com>, 
	Alejandro Colomar <alx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:43=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 11 Dec 2026 23:19:10 -0800, Mariia Nikitash wrote:
> > In preparation for removing the deprecated strlcat() API[1], format the
> > complete firmware path in a single snprintf() call.
>
> The v1 code concern is addressed and the implementation is equivalent. I
> agree with Alejandro's comment that the commit message should explain the
> removed conditional: an empty mp_path emits no prefix, while mp_path_len
> controls whether the separator is inserted. Please add that explanation.
>
> The generated-content note identifies CodeMender and the part it produced=
,
> but it should also summarize the prompt and state how the result was test=
ed.
>



Hi!

Thanks for the feedback! I'll update the commit message. And in the v3
changelog I'll summarize CodeMender's task and tooling based on the
original submission and add the testing I did.

Best,
Mariia


> Regards,
> Arend
