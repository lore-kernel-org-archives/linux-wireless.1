Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467826;
	b=5ofmM/PjbD38xF7KjH3m4OPI0smk7D9V2X686mDlOMj9+/MxpYWFQH87kp/8Q3tayt+k
	 +oAiIuYY5QB+qjf1NIrTFk3WJ8g4vqKTgQrAmuPeCz1h9K3wYh5yu/Zs5NvhSRUjofLW1
	 AkXg3PdErbD2uDXI6QrXGmHLroPX/I00K9tqrFzUJy9WPN7zAyQldOgLtiUhraAExp0Ow
	 u8eFyOpK3c7J+rAmvyljAZobBgX5XRTTJ8W6QVPNDo7sc8m7xWJp8E2zdHeP4v0G0uDq5
	 F45DsWfeowUc0rkuKBtPMpoV97rGZdlYonXTsWIqTxa2XWoSYburnOyjm1C9sN+VUNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
	b=QpItdAJo24F5QlhUdpeSaItqDjqJkHjIrSeAznAczXhPu6SZRoAn5VcEJEIwipmdBazG
	 XI5QXGbwZDS3uspr2ljxtFjHdN/CpFDsdxhnw5SyUbx5cWRTtAZcpLLVkKwHpcdTec9RH
	 OFLZHrbkfIMCwIwkVqeVTJTvgJFj7F8NetnJPNCxzSWWwMngCIQM74IVdoQTV4Q8SqcbG
	 pB63A1dTKaqKAFmqw64jvanHLajheSc5RCfDIAfawJs9tDzKMdqBaHcIrrSsLr6pje1e+
	 Tk7gXYYCwpfBJlDPrH5zqwZsO2tW3euYZOvR+tqCviNim38efsSpZPaflaKqqaimoRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cpuLv5Ke;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268D0606A693
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 14:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 268D0606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cpuLv5Ke
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566cf8359cso810429766b.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 06:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467824; x=1799072624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
        b=cpuLv5KeeltUp5wCRd2UR0LxtN9rheihGa7Rf9YsIHcrFvSkx3Xo3lFLyR3tJxHk7B
         6kJcZPEXHXUH0bbXL87v9StnvAvGYRBgiKClGGI7O2KEXYqfwjQ56kPXj752bzA2tOua
         6D0npb68vyuupKczKWZpnw2hfww23LnkwlwgkWB/viLOAGNxqVG1g4kkqqLWC8W4BycO
         xGX5HxxXdZ4xa9UY4wJiVBMW1DXkttvEE5MwLNYtDN8cFYcAQR6kLYrFZDEKa4o6mtmb
         UCivZRr5NNbhWGYF2jMUcwAeflnOfuB1jsqepBE94MGw5fL4fqI/5V8kqyCQ9nPMQtzj
         H1Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467824; x=1799072624;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
        b=f1WgY5q9BTU8vilhRpYxD7YTCRZ76p2HbImd9xf2BJjY/DswTBJopR3s/8diRe3wTZ
         E4967PS1dej5Hk/OErzDMnb3M4pImb24tPSWThcAq9iU2g5kGkGOirOkVXGgwlbXUvJf
         0Fd31qQqNYA8Vpon77dy96BXyY0VAcmtJJFfa8WoiCiDiE0lDSIp25hZyQtjQTooRsbI
         1iZMdVbWu3ywTZN/ixfG0xcWWBnI+ySF3Bwmr5nP5dxM1AeLvNd4ncoE8E+eMa4Ea2rc
         w3Zgqvii0KmFXOw8mo+vz5Q1fGNOiEqp4JHbU4FjGHX1Gk39VSn1ZPXvlCxFbbeymcCh
         K6ww==
X-Forwarded-Encrypted: i=1; AL+hErFYrCD+FZfTaclK5pEJBHPiVXaCEh689EyrIVHYOUuoCdUVd9nXRgGsDBlR3DNjThY8IWyTRHXeXPk/K3bEGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHG6+E/xhmaBtGDNjfBG82+UlUnLCBWS3YFAmLcZstBuhSCs2W8
	kn3eCQx6fPk3jLMKlegWf64R0IzLWqCZmrEmouqsEcRQrggCgBAHtMBt6FxPkqJwdXbv5/bLJ03
	7NcK/+L4g
X-Gm-Gg: AZFdTZc31qee79heoSjGCfSd2o4U5R+vCXMOPfUbiav1EZX6Po2GNSILxZq6urvBOdu
	5gqL4kTK4WyK2EvWko3MfT85WImg+uTkOOWGNcmaq44XQPezFZGiGhOS4AypUJv+L3KTqDcjW+1
	7rBQlcS+/qrpNkLVqwRKpIJN6zJ585ZXMjt1gthP91LSAyH1w8La1a8Az6f0O7kjTo68S/VCUuD
	FhX3ROJ3VfBsHasA29FK+WD7Iaxk4G2w95a+5eieYEBvqGv6C3kSSkKliZ7WCAK3p+FlupzNERD
	jgw30WE6QMmYzzlidBWJryMRwna4d4t4L9XTk6j2m0ePujig5hP4PGsVLlQPLlpY8mkuXkd0NkE
	8a7ixOzKgxXI3gcGXl7Ml5Zb4joxmwzgmm/yHSrNzOpb4pUhZoRShbT9/CrwaV5QoZi+Biefgkg
	g04PmdL+xYLnrQamllybYTprJpAeh+m3+MLoXOXWa0qcD7NRum78U3A2Nkn+R+bk9yx4ONm+IP9
	kPpPmefMlTCNnrz9Fo1BtiBC7eBqmBLg2KJL/j/bVB6VfWw78kfElX3t/IVXNBuxNVfcD5AXbcL
	YUPOdU5iUpbCcamxzr/spZDf8HAvyI38KzsVS0XQe/BmlcKEHivCKPt2HFecITtE1rjegJraycR
	NbpzRV/l2pdl/29H7bCf8oQPd8Rw/KScgPdBBa0Xfd+1sE0SjJUUX6NjUXJThy2Jv0qq9OWT+2F
	AS2KqVPT9eXygVnjp5v14Nr36510ULCY2JfpZw7tD8mbHwra9JlQga97YXa2hDJi2z5CtA6o7hM
	PuTSgG4Cdp7bbUJpNV1WzvYLVYwBhlhnfg7hQQscuTuzTC6sLHNjP/wPZr0iOdVKoY40ZCG2nqp
	AD11mBXDa0yQfFqg+vNhCVIxqN47a2WVH3qxC9+SjdfwGa6os+lXba4N8PIFi8U=
X-Received: by 2002:a17:907:96aa:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c59ea826446mr1216854866b.40.1798467824516;
        Mon, 28 Dec 2026 06:23:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm764465866b.80.2026.12.28.06.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:23:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	tamizh.raja@oss.qualcomm.com,
	nico.escande@gmail.com,
	john@phrozen.org,
	kvalo@kernel.org
Subject: Re: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
Date: Mon, 28 Dec 2026 15:23:42 +0100
Message-ID: <20261228142342.1262144-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
References: <20261222201106.1923711-1-julius@bairaktaris.de> <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Christopher Griffin wrote:
> On the IPQ8074 (40 MHz) v2 counts too many under a full TCP load:

It does on my IPQ8074 with the same firmware too, by less: up to 336 in
24 runs of 12 s with 545 to 173194 retries, to a VHT80 1x1 station. The
largest gap came in a run to a station that had gone away: v2 counted
5523 retries and mpdu_requeued did not move.

> I don't know why the IPQ8074 firmware reports them differently

Here the difference is about the number of PPDUs that wait for a CTS
(response type 5 in the flags of the completion TLV) or an uplink MU
response (type 4) instead of a block ack: 5520 MPDUs and 5528 such PPDUs
in the run above, 340 and 340 in the load run with the largest
difference. In both, every PPDU where the TLVs differ has mpdu_success 0
and an ack_ba count of 1.

> Taking the larger of the two fixes it here:

It is right here as well. With it iw stays within 13 of mpdu_requeued in
the 24 runs, and shows 3 retries for the station that was gone.

> No PPDU had more MPDUs acked than tried, so the "if" doesn't change
> these numbers.

Two of my runs had one such PPDU each, and without the "if" the counter
goes back there.

Julius
