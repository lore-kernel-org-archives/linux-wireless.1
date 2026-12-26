Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317534;
	b=3DyGf1KDdDIG7MXd7Ug+9xhuQelKkeKBgrLj3EiNOmz94k+DOi0O5kmyic+mblTE2YiG
	 wVgz2yyN4d9R8b3NPmAoiHzphtiVESaOwHxihlCWVpWyjzDLIvshefyrF0fzPaP12rJtT
	 jYKXCZQxg9iVWdBRji0P/A4b1xySs5yyqbmu6S1mYJnuUkGwxN6FomsC0NRCfD2hgq/oQ
	 GlQoCVS76vSM05nHKx/Ed4QINT9UGF4fU7YyKNb5ndL/aMT/OcyIZhVosi/tvRQ5LXhWt
	 pS9l+LgDttkoewh4R6NdIOW1ky0oZw6kA7xYYQxdvlC/mzpm6WNJIHDX4lLZcJBZP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
	b=fntBitQ9WCjDLCmoHTp/tMUEg3KIyPkqH8ewVZjsmF0E0LRGBQTrees9yFqLmWQi76AO
	 lfX2zCUscmHcI4YvErljY/jZAKNWBbyPuVyJQAJ8IUvVciRbia+kvHjN+dEWOFdxpm9Yp
	 1gRarPmMgAr+v1z901+Ifbelk+n2/Y2V5g3240AAbVFraKtX+Fzbob14w/mEVzHC/vRYq
	 nb3x09ByikYKqZN3HJG2Xe8rB+t22IVSagd4fYy/t0fN+G6aP7NUEDkC+TI+R9Qn/bJ+l
	 7RPp5eTMJOjeKFxPXnY31UPmfJQpdg+FRLNytnWVFig7oKIVBzKbNqcwlBO0xgyaovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mGGrCxvW;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60736606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60736606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mGGrCxvW
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ca0025c1so667893166b.0
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317533; x=1798922333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=mGGrCxvWBnU/YXn8X8rLmubCE9W0QzCKtDSZTgB2/vw26ZfWd+TPgmsnbtUTa1m1nj
         pZ/yWyA7LOrcA43TvUxsPJtTqIsQygtH3ybyMmKgqKQ/Zv5jGu6dJzO5h/R3P3rGCE/V
         zPiNDNWrTbJhHhCosFlSs2vVdhkmqA+DwKveeNxu97wCgbLHm7/A9fG9E/ziwUchhD02
         yqebDwCHqM7//RbgRpL30SKMyMwWjQkEWmGnw6fY/mQnp0J2ddtTnZPL1lwk1G/Im16u
         phblbE2kq8sbqN7StBciUMy1s0FBMSILaOyhbMI9qMY6mzK+Go2BQOvEQYiWEVJ32nFO
         p0Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317533; x=1798922333;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=jOJdP1D7GLbYuHLxS3O6JbRWs02rELN+JA2OHqIf0JnXQ3k2v56tICH32WlivO1DfP
         4+NTnmmVNvJTS8rgOqd2n65h2c9rdw+rtzLO051GzfAFpk5gUp2HFJ72nBL13GTsvGDj
         0wsrMrrEDs/ctsXZwBX0BojncFTzv/Gf5yuqkQJC6dJcrl44GfKjbBq8pVXSMpX3jXDh
         tcqiZ+5orjN5YqTASIGu74cJgYGALbvVUnr4+mc9f9J2ulkYlqwhnMDIFfyYJ1+iOKAK
         DcHqm0xz3tny0gA9yxx3JXIw/TC8zLtnR2ZkFQFSUDbchB7viUTg0FpY5lXEcu7qnMIt
         QlYg==
X-Gm-Message-State: AB4q+uHH/2lhYzz3aLmX5vdh4qjNXqcrAu7YjJENJo6VEGIaQCg676Tn
	7mJ/NBiTpBoLhHiRga9YIahM+x8S2JMyfDfEBUD9gUJSzM5JwPOOdj8gIgVBUZkbiA==
X-Gm-Gg: AZFdTZdTrjvo9DQBeP2Gup8zZHwuJ16/Jpq5iptyE4r0R6yiYITxqhyOU7v4wMGyJyZ
	SLlVE1QJSNbLksV1GBBXTi6qfF4xTH5SxIelmcgEabVou6PicChd+M/v2+Oi2Fm7Q4pmAlt0B4H
	6haSzQk7QkLtSUbEcT5CjToIOJ2xJsyEvozsxwBxEfGZHt412ggEov8Wbc0pw0VbX0ifPh8kImX
	RlfJgLu2nLF8abaYQuIbpVZmp4UQBL+6Au+zhVyBQ/mWTXwIDCDn5atLUFmmD5g6t7dJxofW5E5
	d9Sv8uyxtUz9B3Y6+HxOl6w1ClxZiyoXoeUjyfD3FlLEyDn5Y3GPgWH2Md2mPKDCAF4Gp3iEmA/
	jW5BFm7b+a4zlBAAgXw27/J3+9TakvDTIHoyzo9VzSxHp/OOVnAD+TPyD/FqV5Lgenq/FVP5aZS
	08oL0rPECpSWFJRqmRDi+/zbG4o+XcbTSWn7VpAXHHK/ePSENpiOkW37rMHZzt3ZglSXgag2/Tx
	73EeiycuWfQWCN4FIOyocucHVGcwtp3oY70WkKOLdVSNF5sqSFLLx+/Le5Wtf4Lis47XrqRYtZY
	nXYAQCOJejIcR+psOHDM52MIhVnpWK4JGoxpy262STsPSi9XzbYvbFBQDGprlJqxtCZKSmMTGLo
	IBfEp36zFG5hcWbXCLI7D4j/rGCR1/5kky/37zHym5yEUit/JX9UfxsrBiNTKcqvujEUHyQj3Xw
	GH4XotQicQoBSNXwN/6GeHi6zA55Q64P7u/JMkboOdeK/6djrooInpwOHosq+mDK7nK+LoGptww
	9AZP4tVL5Ywb/isO8lhZgJFud+gHnRr5SGDicsAkfkS+6xahI08c/p2mnvCU3qD2OvzGaVSd2BT
	1mffjo03RGJL3fTPLPbm5xcM73KxwT5vd84ggFjYzv33LHDwPSbI+XPaTjmc+0+jh1bl3xH9ooM
	=
X-Received: by 2002:a17:906:9fc7:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c59ea94ba16mr1004362466b.49.1798317532775;
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm632708966b.17.2026.12.26.12.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 00/11] wifi: ath11k, ath12k: monitor mode fixes and filter flags
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:38:51 +0100
Message-ID: <20261224-08-1252275-julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 13:21:15 +0100, Julius Bairaktaris wrote:
> 1/11 to 8/11 are fixes.

I withdraw this series. Too many of my patches are pending, and this one
can wait.

Julius
