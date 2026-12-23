Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054724;
	b=dirY6L85Uyh1zlcMEkMCSbRX09pDtt65x/lElfYw6U2F7XYtWa8ZogW4wqqgavPgW4oG
	 I8kJDpGULwQx/8Cr1Pew1SKGm3seB0PbbxbBhrEDck/3yQMYKQXP1spZQ1F1nsHH9VSfx
	 sOCZrHrGicWWsK8cxz3nquH97ZF+4WWYb5GaK/uyMUcmIW0a4k32z6ByNEqJf6cwL2CaF
	 nBt/97jkGC2ZCT870fdmy9JOg27dsnLGjtP+ztcOSD5SnoKjmn3Y9ROVZu6i61aLQUqMT
	 8Vqr0DGYc8a7EFT/93E+SfmSt3bDIxwWO4hENMcIdEP3ECbk2Xu4e1JZV3rUORhXGHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MS+lFq6ieHa2lZ+UuuUd9lp/6TYyYYcJ0LL0MDPP5e0=;
	b=eE4nrCbPowP3QW+wjvSRb5cQ2jngDtZvz3Wn8QrFejIfrSMdfA7XuIjNqRIDpdFiWGMs
	 nKug8X/7QHcxmf4/upiUFdPyLa+LxM0DdzWDcrwr7jFT6cLeHPROcCJLZSy/CfUISIk5r
	 9HJGOcLr/VMiKijdOg8nf8xCiTToXd90IFItALPT7PTwByl3bYERmJR38fL00Fgkojt1X
	 +rlq4sLCJxqcmq48+yMvvc1mi5/H7FJTI3ScrGD0r9UKFi/Q6u7mPt/7CI4eOPKxEsElO
	 1dbCL0VXKOV+OO+rfL5tfKsTkWvSvQykBq1JpgUQVrSRU01r7Tl7zah+pQoipeJMSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTzgltLZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4891A606A334
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 19:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4891A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTzgltLZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd03bf9e9so1479165e9.0
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 11:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798054722; x=1798659522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS+lFq6ieHa2lZ+UuuUd9lp/6TYyYYcJ0LL0MDPP5e0=;
        b=QTzgltLZGjEnAnWPhfgWzyGHD3jQjcJA1iDP/dTq3uXg6ESsh/TdpdNnDdHhG27OPI
         N25iI2zAVVWCsUh2sP5qjrvSrCJVYpMLesMLoVDbD7pMbjuUyopnyJZgkFTD/NTHTN0I
         2dW0e+S1YMBPlepiwde8m/lgiTVmBVexmBsao3CMoVcTzUxvxX4lkR5tpSk80FBE5XQW
         bWwoYVGr6yvJa3XEi0b5r4ymf9IWJi+t9igxR+qxBRQAO0pGoDYsjedCC2l/L0L4QGGF
         h1vXa1qybNNbR2U3hmKbx2iwXcv77Z0lMfrdrX6w9v0qjee/EQ/XpBnLVsgelT2/HJ88
         WjvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798054722; x=1798659522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS+lFq6ieHa2lZ+UuuUd9lp/6TYyYYcJ0LL0MDPP5e0=;
        b=ebL7vdGxHXLSFuMWoxgcf8cI9Xrxte7YZGEQtitob5ycNTRMSvWCQmBHLF7KoKrQbg
         TrqcPox4qD2KqBuCLrPFD1kf9Bsdw4j5bo0mBmHohFZ+0k+DrogtP+VxCsGwQjQj66LX
         9xD5+ZPJxQX5dG71WMLJC/uHko4g0sVKcO/iAk4w8k02141ocKMoWBy68z6ZTLfON/aj
         sCUBYDV0K1uooMzH5B2eNT7LgKo0U29fBja1erJkr3GaAyp1LbwlbDvubh1Qc+RbsJIN
         hGadAI1+eV4xa4X133mVOCKU57+NPvmpsIqBzyYhqhWw8DUAh5B/RlZJeaQ4lrgt/2Ne
         3G1g==
X-Gm-Message-State: AB4q+uFTMeeZH8J9C/bnim8GBL1yJWo3JFG2TvuQKzyZDlU/a6kTjwan
	/rrntb+3fpFblqVNPd+BG7NNP/Rx0xjaYmprr2PDJbhSSyD972YnqIaX
X-Gm-Gg: AZFdTZd0+xfNiQRHsedmBDb4Gx2Hqw47id30kK3g/mNnyaQCzD9I/1GL0j5ANTG8gtm
	6XjhR/KqGrEQXEq66LzOiQ74zwEfWvmRPTx2oIrWbvqS1rScyv+8RYPtga8Cxu+8IC+6Ps6jSTM
	gj/12tIrfawDJtrl5yQPQstacPfV6eBhYk2wufcvgvmScaaokk9hnAUx+K6a2RhLU0AhXwPeTp0
	Z6FMaG5l+MTMLH+63HUNOlzPQBofwUqiSl8oy22aQ5w7pCN2OkMXG3q28350DNETvawygQoTXWC
	ID4dGavxrQfkQVscjiaIyHRDY3cbj4hJsMbsOGJY3Qv8Yk0QZvbrjnCbW+hf1qKfkqXi8ItCyuO
	XD0HG4n3XNs7FW2H6wRWzXyaEBePHvtFtRehDmbKcNNr9y0qI+XUSSq/Rujg0AbGSGh4V4Qm0eB
	TEMhX+JaH0h/aooa4smhsMB5UEURbbdyLOHFNYLv1Q8vcAMMRnJD47uSl42GlAI+BHZBB5Iqv1E
	AdjeZ5zf/9/fQb1ZhGlRkoG9QImddyFbLkmh4eWc2D6prlSHIONaex4bZ6WbdgeqQq3zQETz2Ff
	R7bhx8FmN9z0SE9EW6pSUczyb+Z/uJOg0AzqkOMlqvnhv4vT4yijKisEVUt11zoKYc5LiC/0WjD
	tKaKLPeufUCxKdVvNCSWE0iyYiR0s/vidRnA=
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr89921115e9.0.1798054722390;
        Wed, 23 Dec 2026 11:38:42 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm300373165e9.7.2026.12.23.11.38.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 11:38:41 -0800 (PST)
Message-ID: <b455ac0d-9392-4192-9cdd-22c48c86e872@gmail.com>
Date: Wed, 23 Dec 2026 21:38:40 +0200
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
Subject: Re: [PATCH ath-next] wifi: ath11k: support system suspend on WCN6750
To: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org
References: <20261208-wcn6750-suspend-pub-v1-1-79920c899cc8@oss.qualcomm.com>
 <6dbcece8-6711-4833-a36e-d85e5ba1d763@gmail.com>
 <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <b09cf5be-97eb-4832-991d-d0e86b015967@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Your fw not from linux-firmware? Do you try
> https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/ath11k/WCN6750/hw1.0/qcm6490?h=main ?

No, it's the one that ships on the phone. I tried the linux-firmware one
today, but it doesn't load here:

  remoteproc remoteproc2: Booting fw image lf-test-wpss.mbn, size 7734064
  qcom_q6v5_pas 8a00000.remoteproc: error -22 initializing firmware lf-test-wpss.mbn
  remoteproc remoteproc2: can't start rproc wpss: -22

Probably because it isn't signed for this phone, so I'm stuck with
WLAN.MSL.3.0-00417.

> Was supports_suspend enabled in this test? Did you verify that WPSS
> actually entered suspend?

No, sorry, that comparison wasn't a good one. It was the driver without
your patch,so ath11k did nothing at suspend and I didn't look at WPSS.

Good news though: your patch works here once I add the other SMP2P
entries from the vendor DT to my smp2p-wpss node:

	wlan-soc-wake-out {
		qcom,entry-name = "wlan_soc_wake";
		#qcom,smem-state-cells = <1>;
	};

	wlan-soc-wake-in {
		qcom,entry-name = "wlan_soc_wake";
		interrupt-controller;
		#interrupt-cells = <2>;
	};

	wlan-ep-power-save-out {
		qcom,entry-name = "wlan_ep_power_save";
		#qcom,smem-state-cells = <1>;
	};

Nothing uses them in the DT, they just have to be there. I haven't tried
them one at a time, so I don't know which one the firmware wants.

With those and WoWLAN enabled I did 35 suspends over 5 boots. All of them
resumed without ath11k errors and wifi stayed associated. Most were only
a few seconds long because the modem keeps waking the phone up, the
longest were 23, 47 and 62 seconds.

This time I also checked WPSS with qcom_stats, and it does go to sleep.
In the 47 second suspend it was asleep for about 45 seconds. Without your
patch its sleep count stayed at 0.

So the crash I reported was my DT, not your patch. I also haven't seen
the data stall from my first mail in these runs.

One more thing about my setup: I carry a small out-of-tree workaround for
receiving broadcast frames on this phone. I need it without suspend too,
so I don't think it matters for your patch.
