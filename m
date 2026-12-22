Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974556;
	b=KVHtEmNFzpLHAAEpL6KNwIbioK46FdgbuRY1n5YmaxAT6iGZFYvvyVNf8QlwGlpCS0I7
	 8dgp/v1qBB9p5fesyqYyQ6AAy/HWlz9gsV86ZgktVdu6aZaIgssvtUWwvlk90xovpkII/
	 ZZmANZz0cTL1UEtNOJt+EfIMupr3nXVEQdrX/rlz3t8YO7AF93X9X9Mvp5yFaIYARaECV
	 jiywwF5yxIfBArCn1eMsMG9GZufjbxxd3UtA4P/fRr6Y8G7DBpUlqBIgUVHmkMRfRuAry
	 9kYKiWmkLwzwK1qLZEZQjzWRU2kkTbf4LgCz3zIykgv5xubgQ9fGX3gCJvt9RGnp7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
	b=tNNkDDYW7+RIB/r0msvVQrb55kigd1U8if/Levr+M/9NWU44P8i2WNn9VdcQF3o7AhYx
	 HgmH84vkU3CkPebzgqwsIkpTcg5zBpX8bDwjC+d1AWk0VNQntLBxSPM5y61FQVfwzZidE
	 lVELkxQq0b5hZZ3yzQXnlE9bBHaoESkbYIVBkpff0T3GjxXyhFhXqEiOTehxda8LpZiDB
	 6PwshuwDZpooiap6kzugKmEt/mip9e/bwsga9xbr8hGiFnXwg+Jtz3fQMJcp5BAw4AEWi
	 cnuj9V4+x4se+3qY1KeCNzBxgtS3bmppNqf8IKsK0aHMg0sUEGSkXMIWvg8tVakprmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L+82QnM6;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE83E606A336
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 21:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE83E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L+82QnM6
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1482897a12.3
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 13:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974554; x=1798579354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=L+82QnM664DlgibpaJipHpxO97UBAEq2wjF5brfcIFUMXfwRHNwy6v041Fv4+hwpPw
         E/pxmEBAYMfTeJjHTlazh8A/JTa+0RIjwvimh6pKRJyphISRWifp0mJWRv39+onypzNq
         Qt9POzWw+UzHOGdNQ7uChzERjKoHjCPBKI/gv5ODa/7O+spszyVULkepYmwtIHfFDTq8
         lPH3xfH7T2MsFfhvepyYx12tKQkO1a+MzuTtW8QHi+U2B/eCBkiTCDVCW+s29AVC7540
         yB7utiuikCaX7GrLHwu/i0kgWzhcVtY+rrbie1f38DPT+A+Oor0zb+UW88e3UVKzEcOb
         3OIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974554; x=1798579354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=wfrbFVnHyw/W7LBMT1QobysVVRglm6IZTOZqL4ZHqsgkEYsXQ5W0X7T73DF1l21tB/
         8T5222ECynp4Ru+PKKvnG9ez4ZltuzWgkGD8pt5C/4K5E27q/ZmAqaufGsMJtzQvM11r
         IXon4lKEaOh9UUf4QG7SeJ68WhFKhLK7EfUUYKeug77fNAXerrLS8nVBulh33Vptf9Lw
         +WMS7v0Sraljn1/5hexj6Z4L2v8oFIHfTyehsmQ5Q4qM9fqW37LqG689tmkbycSzEQyA
         YVJodCtyV6oIOEzvUOoYNeei6YasVuoZhpsoYt29zUz4kRdZI6NYYdQ/aA5G7bRaujEB
         Sayw==
X-Forwarded-Encrypted: i=1; AL+hErFgPyh9vLoppL9f01Eoi5AyJWTvGwlGf+0LAWY49p3wI8NOh4wdX/9gUENy0HPSI62mTC4v59vfgdUxK5fMtQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGXZ76zEXAwHs/vaYOc51FDnumgiDO29jV/LNof+qZcvWGpuBa
	8/0qRUubu0I0v1CXvJB+f2lFyAytDzdaupil3KtuoRoq5toHkWy8P2MROObApD3meA==
X-Gm-Gg: AZFdTZcBarEho0dACEF57P2y/CAYBm2j845ginJ256izblMxaKQAAAvFub1oRN7ewNT
	9qKvjobyuwQhSZhnuj4I+EiHgjcRxIL8nKHOeD+RKNxmlsiHT001qBYBJD9rRpSDeqHURGHo6Co
	G4L0tElRXenwa5hp8D+yiuUO2laBnMhQyURrvrr31v6CqnK+704ERFAOf5hR844E+phezFmR3px
	ekSGFzYDPmAfmbMm8a3/rVK/yk2tCmwdj8joaBXj8xYMnuvWH/6NJNaWsbG/iCWyFRQdkiv4oUg
	+YS79iP9k5oFX+BaR/VdIXlROy2IpfnAMjISJSzb8Wb6LkS+zd4yK6mHDtL/WXxWe5d4iBBdZ1H
	TJRSYDVbzANNJUWjid5aaN87hnFFedEJsPYFXLivzzM7RvZGaZchwV35P0T+X7OvfCYCi+hm87q
	7G4El3hX5BH3mAfdohmGKJYdjTKYu7fS0bUeGpVeqEuxipv7Qdd+67oAJ4QflUs0rPYyqxXaea7
	OkNFJzN1tGaXkB6Y4mx0SecwojBLEij3VbXcv++zzVxv/f+EcN2lKl/U7bvWCoa7DMuxkkSLGq+
	q/Qk8m9XR9R7KjJGtRm904CpuwUYkvoeyp2HCLERBTSrdK6PY2DBmgIaLLXbJEEGDYrp4JTb5sJ
	HpqvPJAPfX9WS8S0HuQET1dPiM3hfr32OQb7+NW5pXP2nGWEGGvU+v1C+43t5kfCvAHh3vldi+k
	J42qQL9lD//uVpUutvy9mMn84Wy319QavNwvZHrleFBlYTV4i0qLUVP71zAQYSjptobzb09E/wM
	3ezvSLELrueUEns8i3CP2l1EbFNQsf8WiX5hqvkc0OZ3g5iw26ivJRPemIfbNr31CAANzyx65tg
	qoM/V/zNcDanNzbXXi5s+9tWHkq5JTA=
X-Received: by 2002:a05:6402:2750:b0:6bb:2a86:1a37 with SMTP id 4fb4d7f45d1cf-6d2ff8cc233mr2286749a12.31.1797974553890;
        Tue, 22 Dec 2026 13:22:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm1006646a12.18.2026.12.22.13.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:22:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	kvalo@kernel.org,
	usama.anjum@arm.com,
	john@phrozen.org,
	sriram.ramachandran@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	rosenp@gmail.com,
	yaojiale02@163.com,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_murugana@quicinc.com,
	quic_msinada@quicinc.com,
	aaradhana.sahu@oss.qualcomm.com,
	aishwarya.r@oss.qualcomm.com,
	slakkavalli@datto.com,
	quic_cjhuang@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_rgnanase@quicinc.com,
	sven@narfation.org,
	lkp@intel.com,
	harshitha.prem@oss.qualcomm.com,
	harsh.bijlani@oss.qualcomm.com,
	quic_rdeuri@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_jouni@quicinc.com,
	gaole.zhang@oss.qualcomm.com
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
Date: Tue, 22 Dec 2026 22:22:30 +0100
Message-ID: <20261222212230.1376522-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> OpenWrt's 7.3 kernel: 14 runs of a second firmware assert sent 0 to
> 20000 ms into the mac80211 restart for a first one, a plain assert, a
> debugfs hw-restart, and three hw-restarts with an AP taken down during
> the restart. After each, ath11k reported both radios recovered, with

Parts of this are wrong. The delays are loop turns, not milliseconds, and
my script fired too early whenever it repeated a delay. According to the
log of the 14 runs, the second crash came

- during the mac80211 restart in 5 runs, 11, 17, 36, 116 and 385 ms after
  ath11k requested it
- before that request in 1 run
- not at all in 8 runs, which had a single crash

In two of the three runs with an AP taken down, only the other radio was
restarted and reported as recovered. In the one that took the 5 GHz AP
down, that AP did not beacon again once it was up. It does the same after
a plain down and up, without a firmware restart.

No run ended in a reboot or a kernel warning.

Julius
