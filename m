Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316405;
	b=KHJSOPOc2Yw3twadJstVBfUJcJfqua/sIOSfcOMjXjIvEla23HRPqCtpMEhF4g2mhfjd
	 LgSTqffmP7rYMHoQD+igHBUABKTJDHSrIFkps9HIt8sDX2XOZltbiO2YriHwlX7ajGiGY
	 7A9OLPQQ1FLTbQ57RWzwQn50VrxmdUSTfewbb4ma108UQbLqhn1NPQXJdJfoH7YPq15hT
	 rd/SX9h1j9hgexAgvMGHGWqt4WPkqkmOtgyGJzpjtQbcIneokGOl3QE252deIV4BqAbuV
	 et8+K690YHiA57oIMD/zjoHPaa3kv9p8sD49gVRJ9S1zRT5dqxNo0pQPWLreSA565bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
	b=qP82VQ5GQEsTa4kB/IGKv54GP3UVHihwhLPHGLzX23exDVzkZDy02QdaZ5Z6mceguD2R
	 vt7P7WcHE0QtYJXxBgYCExDLYwcUNXc3io+sFDW9oQVnw1iXBHrEQoP/Zc6V4MS4EfIAT
	 hFtsoeOyAkTFkKxprtt08Fgj+eY1sic1/ooR65sjtq93gLH5lesa7JSUIG74ZrEAhkaTc
	 mRn28cKGCepa4bA+QIHURRNu2S9ljb4do0jmWT3EORPdqwLNP+hBXyzjGO56HoWRxrFC+
	 9BIazza5i2ZbkaqMIbJgZz4cpQglPYffhfuni4j2gpliUi0LlL3VC4LlPQsf3bs/SKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wyAn7e+v;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC2D606A31F
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wyAn7e+v
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c526cd606f0so550353966b.3
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316403; x=1798921203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=wyAn7e+vXQRrdW+yBPd6csyZpYrlDIK7m5Z5NJIFZCeJrUoaxSyVHcw/bDT00bTT6w
         dI75QER+yPNHdx6n2ihCaeYl9OThzLxUWb4aaz4+CsDRD69eZJge4akKLHOiuJ9FJvdo
         fGNt7xYbPDI1ldG4J/pIK+Z+vvzDqSA8iWLMyd/gcpyDJr+W2+7TPYapeu1MucSLcnc/
         0d5SFe/PYcJLlQyKdCG9Ase6fYwulOwYVjfMqOAiXNno6d3lGyLmdjrfLFHM9gpyyUwO
         IJ9K3gH+cUfVHAtWoRZU6WePPaw4+jTAB4E5P4tt+je+OY4i+bCe5DaJWUH7z/iWTXSR
         lA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316403; x=1798921203;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=HqCm2C/07BtbehHujm4H3BCZ9E4BB+oHA9keHVUJ9ZTzu6xIcLqqA+cUricWyxWbzB
         ZSKVw2gXbFeTogPkjCIUuf2B6gCuwGSbSstlp1kN+iJj0LndwvFlEUADTbZPNdiulm9n
         uIHiyaS5OMaMHo9OjNvcE+Nj+Bhs54/SGSabWRU4qUQSZ2NqDQIxgQNHHV65AyKHShTr
         Y+BWQ1TaGcUJ6Hd3P3nOjSc6foweS2yG97KKiU59XZndi8LLlkQf0+BnGQY53D2TlJ1C
         4umUml0wOrBvIgUNOn1faxbav8NiKWazQ8G1ErI6BVhED4u4UvwmWr+R/XwMyltfV+at
         77wQ==
X-Gm-Message-State: AB4q+uEJ/Itm6o1EEedTVCc27vyPK++FAh6NBMNbSvuRBbA3ApxcsSnp
	xksUtIvIJ6sjf7Y4aAU8mK8uxpfj+ziueCgPwK41h2jqpZEsOsdhmLUpa3d7n0A5dw==
X-Gm-Gg: AZFdTZe3had+MwLj8rOo71lIRVMDvZiN+/BHy0WOaqdily60z3ticAe2BRoV6QVCvpV
	wiB9oaI6QB9ejj77N5DXkmcGuqqu25Ae2FkRTUfloKdnI0t1qI5W5Ct2T+8+ZTeS55GZP4MrvOI
	bLP7XCHZ1ILsn1CLOG52uuqaHV8saDmYS+Ac9Qib3OCgqPtb6y3JVnHdKNNRWVY4S7gYIIEf4iL
	FZiQbbZMVN2NFEbG9CBZ4TsZDPbd3stVlkfQeFlGkgVfTVtgwzPCj1oqrobFd3bWWat1dn6GVJ6
	vG+ucFjLpQJCnn+bMEcpZiLOSHYBxL42T5FssaWad1osIktTEuY1PQHVces3lzCjGNIHIQ27B5v
	9P7EyV7Qlov3CZVzC38rff8C/PtdgA42/xPxQT0QdvgR4MU0LMyjzggd2m6sVPtL50b70Nd4AxM
	eGwi+ql2E2ZkhejwfEvIB8jV0j1BZjesDbmKz4S2HglbWTZ4tM8GAoylLBmaDeZjomn5O17ZxK3
	53IevD5mS2462zj8bmXlJ4W+2IYhQE3yQ9kH1Xom5lF9zJSVXzrARGgmKbJ8jp4ALaPpldDycbJ
	YUDZzFizmMj5bAF34vDdc2/5uiBnWRyPfBSTt0kh+CX8UMbDAkWhU1UY7BD/VN29fKO0G2v2F+Q
	PIGjstMjEA9UQTE4yEa4xCT7sU+nIYdOLcQVVZKk4dRSOYbP1IRF1Z3uBE3anW7gnOBzP9sKFDM
	Yd39ZPP6bw+AVdwOqAixROxdrn48TlJ2GlIOTmG/9bqC3VfxvE+4fIUGgwDTfNcVTGNQYnyxOlV
	gZRnNnbvbqdtVqago61Uw7CRyS24tLR2UxnvxYe9wWGD9TCb4b3T5h1HY4f7KMCFtNw2XfJ9T0S
	MVimwc8MaWdA8uOtrGjQbc/svu/wIiE2mDd2IR3YFIbeOlYLLtXj+wz9mcmaZFdWDfHM6SxPEfY
	=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr933051466b.13.1798316403509;
        Sat, 26 Dec 2026 12:20:03 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm629176866b.74.2026.12.26.12.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:20:01 +0100
Message-ID: <20261224-02-1252274-julius@bairaktaris.de>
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

On Wed, 23 Dec 2026 13:21:08 +0100, Julius Bairaktaris wrote:
> 1/7 and 2/7: a radar hit that the firmware reports during a channel switch [...]

I withdraw this series. Too many of my patches are pending. The radar
fixes will come back first, the others as part of one bundle.

Julius
