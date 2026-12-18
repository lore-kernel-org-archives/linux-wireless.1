Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622985;
	b=iKLLmvdXFDIDoB5WMz3CKs9OIT60lRKPtPEsCzUzH2n3YtQUg6llgNdDWEIZekRidrjc
	 +JCCGviLu8po59Fgi81iiVnonbrYOhXf0ygw7p587Jd52uP9OCSpa+m4mIwh6u9mJycLI
	 DxhZ2nEE70ICf7QjyQTTTlprwUeMw++3hElht+yPeoIqc8NOV2l+4sw23tiAuIW1ipZjK
	 U1Qv+zEMWf7zXpYvQfKrDjDp4JjRpB6jhPhARKK0SJ5RjEAdHviC/BF+9XzQLKrCPIMj0
	 nJSiB3xoKnKXmtnKHlBzAFr5MEnVbprOhHOE+nHr0pDjkyr22vjuy4fI3a4sqGM3lCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622985;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
	b=yci2IWGJ9eeUw0WqUIVU03fnk6NYh60xt8lpQF2ax78BrOv7Su/sGp4THzKaLxDEL8c9
	 W9IeSnpArY0wD1TSwnPGf+VbCVXsuQKr9KEJEv8LxaHuIhY9OChXdYsV8Gy5gXf2GZiGs
	 Z3Qhqe8A/R3iaygAwDVAmqGyyGp6TbGwj3mXfzNbmSB+e3Rbt+2mEkoNk9HNRIImvXBK0
	 mRADT5UukD0UF3x9mx9z0nVwfvdHjQMGzQA6r8XrSWCTqn5mNpFcYbw2W1GJX7Bc3Fd9X
	 knWtDmMaYQXQvIWO24xsden+EzBmwKSHuqcQPKNo/5MNnMTys9ZiCdwBtdFpPPC7qZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UJYo2tF0;
	arc=none smtp.remote-ip=74.125.82.98
Received: from mail-dl1-f98.google.com (mail-dl1-f98.google.com [74.125.82.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C072606A32D
	for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 19:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C072606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UJYo2tF0
Received: by mail-dl1-f98.google.com with SMTP id a92af1059eb24-1b7839816d1so3255235c88.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:43:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622984; x=1798227784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
        b=cgnSYaCzEqc65Y9fQkpiIvrvDb9niWv6Of7/uMUaMLC2h+/JsaW0ruhfdRJ3FVP9cr
         PBCGVjQ2VjtTN5ZVbk/RK2HNuDjT0tDmNmdQg5uqaOIZTRLtIARYDr12rYgCzLG1aHQm
         gczTyct+uQ3AHDBw3OSR1JMmVN97i0iymgFagUnymMgY0HSTk9ho73H8Bz50KLrbyero
         NOIipUQ/ZzY732++jGcanwwwlaU7ByTBVHMM/nsA3boeWk/euaHL0Y3hhD5Z3VfvTxcI
         LjBGsa9HM7v0Xg3IWpayvBD/jWLwcifSBHkQt/qOyPPR4mQd4vfW5pVoQ4ZY1K8S8UxY
         OOdw==
X-Gm-Message-State: AB4q+uFmJ1WSrytC6auvmFfVh/l566rjpIYo0hAA6tJlOaZoVdlFlbad
	1CMgT6SdDEAWZkg0Rewl5s2AvV3xGTqcdJVEZ/opL86JiXvf+cTBILeRbWWVNEheS6WCA6v9+50
	onFQi+3GphGMRou2VmJnA1OUy4yUZmRY47QVY+1x0cOr18UVDuhhJCYOOJJF/MtLS2/ADdLNRdS
	Tfz/SlniIYeijPyuOTSN9FGwAhfC8yolJEr3H3GLo34pikDWCD/IOIkH89hg4Iwc201ntScrrmV
	lFK74RRG9jwYiZt7BFiisjA96Bv
X-Gm-Gg: AZFdTZfNJmqSEqYk1ug9UR8HASITOO+VqJEO8CliuToScDnF357JRxsTGlmjhsIXRZK
	0hEs8Uwcx3bik+kvvMjuo7YTLsGa+ciF5w3Pbkq3KQF3UgkLJUOmXEMFtACLjRKclEQ4YyuAa/X
	IdKT03iov2UqKhj/TNDkyecVR/bvtjMrR0iiu1GINioG3B6jDmjI3GmffnJevLNTbI3JV756Jg1
	XvqNH92xloxXisnfXQshzdPmOcT4O9cmnsN42S0ZhF8oa7VWAQaNJESZhS8wR0tkVXIgDkvm24z
	VLPl5WshS93lXkn5P9FkTUoUdJJ6cE0ppYk+O5m0YHO9cFCv73Cdz5ewlPwkv713M2cWLPG/fs5
	LoA+NuHsrOB07NtA0VmNl4A+9Bs6EfrimcuQofLVf/jK3hw4TpVF6r9fC7g0O48agIhNsKtDSqj
	tCdfWdCy8H16TBXt+AhlF+TMe+kvIHvOLNWl7S/GMj+SP4myk=
X-Received: by 2002:a05:701a:cb84:20b0:1bb:8e57:ef0f with SMTP id a92af1059eb24-1bc0a410ea8mr6064583c88.11.1797622984066;
        Fri, 18 Dec 2026 11:43:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id a92af1059eb24-1b78437d280sm197802c88.19.2026.12.18.11.43.03
        for <linux-wireless@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:43:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so272670285a.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 11:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797622982; x=1798227782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYuj6y42L9VbNcjMHuEa2s6YfJQHSsgPut8U3JGTrz4=;
        b=UJYo2tF0CEgR9MCB7miIlQ7wX6b7ML0LC+ecrNzPc5tNrAPZHNq9bz0f4M3dNusUiP
         d9Mck14TGFF7GTpS38Hf19iHu6yJlZWsJ3lyIefkXaqNJuFV7ekiVQfrOa4q8BjkznO2
         AcAvE+/6k9FlyHQ85npEED/3lmtrTGMSv9wYs=
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr1291855585a.29.1797622982520;
        Fri, 18 Dec 2026 11:43:02 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr1291851385a.29.1797622982055;
        Fri, 18 Dec 2026 11:43:02 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm604741085a.38.2026.12.18.11.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:43:01 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Mariia Nikitash <nikitash.mariiaw@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-hardening@vger.kernel.org,
	Bill Wendling <morbo@google.com>,
	Kees Cook <kees@kernel.org>,
	Justin Stitt <justinstitt@google.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Alejandro Colomar <alx@kernel.org>
Subject: Re: [PATCH v2] wifi: brcmfmac: Replace strlcat() with snprintf() in brcmf_fw_alloc_request()
Date: Fri, 18 Dec 2026 20:42:58 +0100
Message-ID: <20261218194258.1802909-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
References: <20261212071910.311041-1-nikitash.mariiaw@gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Fri, 11 Dec 2026 23:19:10 -0800, Mariia Nikitash wrote:
> In preparation for removing the deprecated strlcat() API[1], format the
> complete firmware path in a single snprintf() call.

The v1 code concern is addressed and the implementation is equivalent. I
agree with Alejandro's comment that the commit message should explain the
removed conditional: an empty mp_path emits no prefix, while mp_path_len
controls whether the separator is inserted. Please add that explanation.

The generated-content note identifies CodeMender and the part it produced,
but it should also summarize the prompt and state how the result was tested.

Regards,
Arend
