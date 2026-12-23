Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035284;
	b=3cRUubAV+XLhD9FiL6Zztsr5chq5wtoLTUc+dnwTlhu+grBZT+N1/tQhcSUs12JlB2Aa
	 52ziJsGIxZ1hQfssVLEHbsMDNzTe89bgeUF0fQl13jVwrrnp7OpX94E1KzP3Uy+jvtBfq
	 Mihtb+H246/9XzhFDBR6oeh/CMH1f4nGXZNV0Wp3CQIKgVc2xdbUHFVg0MMs+DzhutUuc
	 SgwVk5bqWUTlnoTDS9x5sA9e9HS3lNX6Vz9cekPlrp01XSaUJ5ERu44P3srgQPNIpl1vF
	 s+KwScqfPtdi9pC5QEZVXMVU+zZv9wmQm7+B7w2mMBlgnjh3wtfruXoFdJ60WRhKwoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
	b=WNnxELN9pd3nIDD568COneCxkeIebwD++6dg5d3lzWsOrzcipCgW2tJDQ51GsvaXpRkC
	 uUDk4YR8JpcsN36E8HcoSDYnKNQQ1PvCKKe8ynUy3VsjUPwDwJVJQ1Z2TXs12rA4RD2xx
	 yJ57rQnxyJlOdENwJRUJY5mdU/lSufcf43BvTot+EECigy/2PusDzJJ9U8Ny9YCGkiQ0O
	 eZmrUM5EuemF3/C4QRO1MBg3akis2bL91UQxKB+gBf4Hpqeio2ZgRQZH+6dv87o0QZobi
	 3gQbJKYmKV6spK6t1wwdQzqY7XWzmVPC7UP7G9RM6rjWnSpc7jFCxXtf5qk4Ecb9uDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GGoi0zIA;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A82606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 14:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GGoi0zIA
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3360117eec.1
        for <linux-wireless@vger.kernel.org>; Wed, 23 Dec 2026 06:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1798035283; x=1798640083; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=GGoi0zIAkVPSP/WgK53Cqp4fQYbliuotULXy/Jh+5M77S0m3nhpQx6x74my8NZU0mo
         7fMGvdU6psL91J4szqN0lJk/XGz/3RfVibvJ9hxXmxv+9x5Pj+B58tLWOmIBjvf/WKW0
         Ooo4CvUfwgdiZTln8SBfPxlAr2qCX33YAnpFFKa2ccS0xszhZYhWwk00Jza9+GewG5Lh
         KOYldwOoGsfUCwSrpsGM28g9TfZBjjvbjjCPQJ8jSrC91UELrM/z1mLnqFRUwuIl0+ji
         I3IOl2SAcwwfWYvdPmpWXp8/sS+ORKA70d7NEIqZ/cwAtUqIrmaaNYtJpCuNYxcAyoCO
         m9Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035283; x=1798640083;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=EaQNp29JqcV5Zdz2RCA34pV4bquReHyQWNELIZrT59PeKIWFcFq7RCvBn5lGfd1pd9
         QB30WyFglbhwy/HIkUmMy4HFckFXa4Yj/njLxroppStdRB6LBkP3jGz8ETC/x+R9xHNH
         cqbtKIUdAVAhGCvHx1Kp5fRaht/pt+oOsMfoM107bEkurS34fWDrbGxhPAYMyGQ19Ghh
         rmUUD2WYj2ogNbDltNPozGPmZnuKh91gS7e9mxZTlZl4inLQFe6YChdh5kT6SbwsNA97
         9l9N2eYxQnsqLcV/gWt+6tgvLEbmC7dp48Nn8lmlwyrJT1XJ0ebB+n965NyRjZ3iiixR
         8CRg==
X-Forwarded-Encrypted: i=1; AL+hErEX9ZjGMt0H4j9nu9R2kkOKYko7sPwkJ6p+yfx7KtuEn8vYcHOf42Lrj15fNa4mtZDvz2WfEOgRmrvv+BWPhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFB+6S+CEgQ8EwotHXLnzkjuA6jsOnNGw9HrRxoPuEnA9SWsUND
	Z5nmcMu5rkINRwhqQA5P42PK3Ni5nL8BiUs89x/ERgCZxc+qcLhlScr9K3chcLy5AuY=
X-Gm-Gg: AZFdTZco/7HKBtU202P0gzGauqpFsQFPYaM/597/GPSAduUDcMblCTRTHlnWkiPQsOW
	Mt+hz0AM0moUZfT4C5dleDqLftE5HOhW+L+PWnU07mwRYgWhm/V0mJFpKWHQyVqBs+oYnuRIWyQ
	E46m65J9f3kk7mkNJbNveaRGaHPOBXX7QwfqhErAwSZWfDlRjNEYjHLi+FILX/7N335Px8/HL+r
	v4dSUS766ckFrqZCQhvwJvfZ0P7USSR8/kG24Y2mU3y4WbsBMsA3Z5VKYVMRcS/vdIkFuKHCUvV
	Tjlh63b6GHtU37V4PMiapCKFKibUncuzhA2eWV9BSDUjqiN5dDrOk+xB8XNGPGYRib0N/tafSUU
	oAgLS3P18iECwZ5MwlW//x4Is5mmYKE/ft6aSNrOkBC1PrTBm2f5EE7x/ne3wG6ivlUzrXrId0l
	Dqj4COf76ewZeXCE/EJS4SJkPuIAmUPhwnvNENZbfbIq+3SIBW3hKI0VWDaiZHC9dM0ZBzPWVQ5
	JputjbI82GiMLKJYvNGu14IDn2SB50jJaIjWFmndAPx7Y6GsZy1Gnqzodr3NR2GEJ5YjuFpP5+P
	QCICWrHMOlhLhnpQRGUKkt6f5J7jljn3w8+vxy98LA/kiIMcRORFxCsU1p7S9+Wv0XBV7HyJHwf
	+J8DEI+41I6YU/g==
X-Received: by 2002:a05:7300:818d:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38b278fefc4mr8605480eec.26.1798035282994;
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm42425351eec.27.2026.12.23.06.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Date: Thu, 24 Dec 2026 01:14:38 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Muna Sinada <quic_msinada@quicinc.com>, Sven Eckelmann <sven@narfation.org>, 
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>, Shashidhar Lakkavalli <slakkavalli@datto.com>, 
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, Ramya Gnanasekar <quic_rgnanase@quicinc.com>, 
	Kalle Valo <kvalo@kernel.org>, Dinesh Karthikeyan <quic_dinek@quicinc.com>, 
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>, Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>, 
	Jouni Malinen <quic_jouni@quicinc.com>, Venkateswara Naralasetty <quic_vnaralas@quicinc.com>, 
	Roopni Devanathan <quic_rdevanat@quicinc.com>, Sidhanta Sahu <quic_sidhanta@quicinc.com>, 
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, Goran Sustek <gsustek@gmail.com>, 
	John Crispin <john@phrozen.org>
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT
 statistics fixes
Message-ID: <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>

Hi Julius,

I can't speak for Jeff (or Johannes) but:

On Wed, Dec 23, 2026 at 01:26:50PM +0100, Julius Bairaktaris wrote:
> Resent without changes. The first cover letter had the Message-ID of
> another series, and patchwork split this one into single patches. Please
> ignore the first posting.

You currently have 264 pending patches on patchwork, and 150 > have been
sent in the last ~2 days. Not only that, but it's the end of the year
when people are taking time off and review time (which is already
precious) is even scarcer. I would suggest slowing down, nobody can
review at the rate you are posting and you are spamming the list
daily at this point.

lachlan
