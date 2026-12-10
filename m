Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796909283;
	b=YJfJm/RBHZiW+gp3ABxDP57FQ+Zi8RG1gMfNlPivmrm/Jn9Or3wbPgCTlGH9ClynK+0N
	 vkm4VWGCpSB58/my7xDNeloYE8CWUVpZxVtQDKQXjdcZ4Yx8S9hReQ5SvMzc+MxXk1IaJ
	 p3WH8FABNApL6aaA7ICA4iqfG2QjFrYOHlWR79HixI8dDrQ3RGQ4qybNguJTCLX7BKUX5
	 P+/osz56QkxOJ9X6NnrFief9+1aGLvL+hbnQ7aBBoKSlMiu1FU7jtjdax3/GKBTRuef3S
	 63uc1O9O5DcI7P2ltnYcqtUUK15AIBKKxKlFLroz/FspeE9I1mX5d+n9H478pVxRXAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
	b=jTTVYXXxwOxhXSXhTNogdgnkKGriQ/lnBXgBRWjTevMjIEQFVcKYAphfh6rdKOkKfMB4
	 VjC1OQLY0Zt2KNnf/tpwj5r1jBRo63ZTQFdOWtGYhL9foL8Fh58cx5pV2+662iYpIsfkC
	 qpAEWqo+2lPSqkzeF5A7HTV3hcA9cjo+HkAnCDua5nPryzk5kLvzd3cCIgmdyCjFhmKhz
	 cX2vT36XuiMRDYQ7z8NI2J7sihkS44s9XZ09SWGS2OIqJvKApCoflLLQlIqGZv7jiRZMr
	 96Ty7O0c2Bj2lZtUO6M22AXjmfaYSBhmys2G0eWhLk6MTkdT2ChQ3ttE1y3t89GPnwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYAdpMoG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FD0606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 13:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYAdpMoG
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b22635df33so2442871fa.1
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 05:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796909281; cv=none;
        d=google.com; s=arc-20260327;
        b=Cczi5zg1yklgdk8xu8HSZQLEtHKOdxiOf8z48OPMpfFpTJHyiVtf0rEzI9kzQsMmtE
         WUlbkP88EUmw0v/Kd4anzGCGiuw0S+Jm+pxZGQqDbhmrhrMUG7bbg9YpfvlxjgBbsJ7g
         LFTMJs9qxhxZTN9INkMqKUQesSfFDE8ehKzphclsLVoX5QN9dknkQ9a93y2YiCCghnqR
         /j+6CQkjLViRTThhAgFLhVcR2/HepbJTXWHc6QilbUNybl8gsA940CIqVyldslP0FcpL
         r2MzipAflrVXpGBrjmn0Eto+8EsqA92WPrCl65czyoGNYoPB8A+b9IHB2JD2N2tVErBU
         6c2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        fh=nksVzTaWHCbdsAFHHcUC0HMzuIq8veiK+cvzDEMKIK0=;
        b=Xay8hl86Kk5htoh8cwzuhKxm+5Wdo8z9qPMfOVUFmrkpMhpRa/xPOXCdZpLpkEw6OV
         nvB5gzZBvuXD9c5N7KX/p+7Ubt8DubYK0P1kU85hoZ3FtHqzP+RI7qp4IbJQgFknVuuS
         //yJg3VJ1+M08Th+/UbG/zhUbw1PhuCQTMmAE4c5aj0rHN8XnGvsIDWGwOnfMSwsFDHh
         6+9B/4UQ9SH6bg0xSsp0rWepo8i0LhqttUE2x4k7dcIzRSUISXO6/wx673YSoIbS3Ng3
         kE0Kbew3dffWkq/Rp4ehQ1uWrYZhx4uMtLWytkWl5hj2JLNKX2cvUWAvXeAkhrgOBQdm
         rxLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909281; x=1797514081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        b=JYAdpMoGkDE5vl37fKqWJJNrZD6W+UOZPqO9CS4iaPk+7ukIYqmmdTIdRnRSG0EtM7
         MjKZEbykE3WYQm74l8D6iFJBEifB1JJD5259atFM0FxosBA6tU6S8xT5TwWjnYdpRg2B
         jL2s2aNRbbW+pduu3yaMRSkEwQdEva/w4WkI4WjMlCXMUdeZ5/x3O++kFOa/Epo3wCdD
         R3nMFneT0N3g+Qt81kqFlkp9KgCSckIBhbKYsbYYXGU+FuX1CJs/X9xj7VObkRdGimzZ
         7nLDjbDnVHdwAdsFLpHZBZyE/k/9LDJawL1TSZ5F5bpGmW3p+K6S/9xu3Gumm8sQgXk3
         NXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909281; x=1797514081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0Nw6+LvbKjXBNO4lW2JtzMqDJI1dkkk3C0mTkz1rwc=;
        b=ofWeOCcNJQvfbI1NeiENxQZIXEdoNSNtSOARvTK8FRbZAnragMB7hd9SEkLmJFCPju
         CYaSdeqVxlr9TnoF3UYCpGvKEWGuyZYFFbrPflNt/brE7ICNIgzV4Ur/wfb9DlrcRhLx
         MP2LcUrhE3PTP1BkDi/ufWFsNyhWf73zQ0oDOX+8Cuzw9BTLJrH9E9EANHgjPMz6r6b+
         hCWMS/Ag6u35WxAUGCd0BlRi3ndIPwOGLH0YOvrZ3Cy3AuFROXx0bhHnTusm0cmzqM1i
         +aJYovTOHVg+AdwgxTQeAchr15exJ2HdMe2pyp6qPfLQbc0YQAFIuvNBxBrCw1LJuLeK
         ei7Q==
X-Forwarded-Encrypted: i=1; AL+hErFLoLOaDGwKNAPr3MsqEWci4CWoAsT7Vy1SU954Dt1KhMxhJuuKfWhUMt5Tjky9mdnocxInWOUgtyx2yhJiag==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrcwPz7YrwPUGlx0Q6AnLdgb6Ayd1aW+NbYL5ONvBjcQzIGQ8p
	luSrnFLG9G6DI2LGk/btcmfLNay6DE1SiYKHRNZcHiR34yT0LRAh6g8eWnCQtXqwwk5pZl9XFqy
	pAjPfOf90C2I+aMlJ7blAu9TtAv3GOVhQjA==
X-Gm-Gg: AZFdTZdXRXHQzXQt9KQwW6+vcHd+xTSopB86fA1zCoX7tUvirtGlpQ5cefBmQaVKbe4
	FW0en5yq0xzrVEwuIP+3RzStz1Mi+5xtuT4d3nKio71l/UZa7LVTu8D9hd14ntz5d/5BjjzrwJM
	+MwZV18weYciEmDBb/8V21tlPzjxHm82zO9EXCosO63n2YfQ2ceaG32ETAZqp1KNRGGNUlDqYw+
	jnmv+LkLPyUKVm1m5M/GLv48aLCNoPez7NqtAIm4UurBR35F7y2yHg/ikxMWMaKOUaE4dHgVpMs
	S9liQc9e3ezm+kYD6cyMHeqpNrCWUkiKganpymCi0qn+9vOu5hfMuXb6iA7MfEzwPZAnUl7Nn4B
	4j6IPpyZadsBJmHd0vb9LPGAW4LYd92Ff6R8BVEcZ/8/pQjQry0VWRawoaZ/Br1jSDPVdSURovg
	ckvw60OuBR49GeU2jCZwONQ3V1i5moOf6Q/D4C5zCVU+LrMLI=
X-Received: by 2002:a05:651c:3259:b0:3b0:10d3:25f9 with SMTP id
 38308e7fff4ca-3b0447b4f56mr13876591fa.26.1796909280905; Thu, 10 Dec 2026
 05:28:00 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260311194531.70441-1-festevam@gmail.com> <177344689795.3706356.13043407533958417879.robh@kernel.org>
 <CAOMZO5BdxG2_raZ--ZrrTn=_i2HKTM=pCB0hWi4+CBRno3DGtw@mail.gmail.com> <avu_tZSgwxgnLvla@google.com>
In-Reply-To: <avu_tZSgwxgnLvla@google.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 10 Dec 2026 10:27:49 -0300
X-Gm-Features: Aa3M54qw_89o6iJiIyylvAb37q5vad4R-byfSkuKK6TsGntWXNdc2O2E7yF8ei0
Message-ID: <CAOMZO5Dy+hdO2t8J15j2mWKxjA_1tmNn5MtqQ1df9hFWw4TCnQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: net: wireless: marvell,sd8787: Relax length constraints
To: Brian Norris <briannorris@chromium.org>, "Rob Herring (Arm)" <robh@kernel.org>
Cc: conor+dt@kernel.org, linux-wireless@vger.kernel.org, 
	devicetree@vger.kernel.org, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kvalo@kernel.org, linux-kernel@vger.kernel.org, Frank.Li@nxp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 11:45=E2=80=AFPM Brian Norris <briannorris@chromium=
.org> wrote:

> This must have hit my spam filter.
>
> And it looks like Johannes has this set to be filtered out ("not a local
> patch"):
>
> https://patchwork.kernel.org/project/linux-wireless/patch/20260311194531.=
70441-1-festevam@gmail.com/
>
> Anyway:
>
> Acked-by: Brian Norris <briannorris@chromium.org>

Rob, can you apply it? It has been 8 months.
