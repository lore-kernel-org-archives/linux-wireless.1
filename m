Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798495622;
	b=0sckiiHQAT1cMynrOE9UQqfttUlY6Tak2/ub1MwUgKxcBGSj255hM8uKtw9ie2e0KW0e
	 DAeGOIj0ziTz1eIfe481dfl+l8Yp6oi9LklBSbLp5aO6dIAZ+oKuMImC6SOMaMRdvqvet
	 PBRMdEV+8ohw+AfRCmL4s9GBUa2OuVW8p0EFd8loRUtzm9bQgJ3njpLTsbwPKy0atyGoJ
	 JqkAnwbUQnIQSystHSfNpqzmPx3QChJMPbGFa5MZSNsXJRhVy4/OyOAgBXi49byhwmps4
	 ZKRgyK/fNsCdQNJkyJVea0RmfXKbdADK3CPmqyp5lGPvxuQAjMHFD3QosxqFqal/D3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=;
	b=LgUw/AdusgRrvpFLfzbgcEcdRVTLaMnWdpSm94fBMOC3ExE84Q1WewVWaPv7bcbyaILM
	 0bs5vTmoc92UUIQAiy9Tk++2oLNFSoBAlSSGTx4r7h6FhS/OFMag4NC/Q7X5/uiUTLRAp
	 bSbulqtowdzNSvJ0QKYBAc/Ie3Ldgyx19KI+wA/28oD0S2MJFTZJM03BKmAVsIpQTmNsu
	 EkYJfrJ828BAyObGRJci233e4HgRPiiPwNfhfRZ2w+0J6yIYQogbFZN3WEqMP0sAr93N5
	 s7C2hIzAlOgbxiNsqw1UqGWgio9DBNDFAJeW3Z6McFVIiqoGvXdGA4mNWD06UVAQdNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MKMA3amq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC08606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 22:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MKMA3amq
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b8ed09eaa3so46237277b3.0
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 14:07:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495621; cv=none;
        d=google.com; s=arc-20260327;
        b=YwT5/DRQ3mqgFeezhsfKDcOd01/3enEi32pwNxsG0JpMLU+oJDKI02J/ILD4D4gHts
         UgkA2O67k2+EqzDnpQINZFL5ESGulrHPriHFhm5EBNj4+GLufgi6/Sj0cbb0AmmZF937
         KHzjVjy+ZjG6W+7Is8RofW/pGrAm4EfCpzp8T70lYHafMpM6mih3DAD+RMyRzymoiBia
         L8oX7cek2jYGL4OWpgV5YLBcGisYW8NUHh6fnD/9OCEA9XH81EdcALQeGjLGs9KYVgSt
         DnoQxpLqJzpJbaYbx3zQ09n+6qXa2zxMnwhBlCNpWr9utZ1PCj5KiKk7KepJs9SMVwel
         yWxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=;
        fh=1sLLHyz16lSI2bd5RFSd0y1wJhnGJ/Q/sTEeyJPxsJI=;
        b=qUAGPj4KnWe4k1rL3bbqObOCOIXZ9UMmyxmqyW/lnKCWCi+FD7B3swTmKXYbWFiRag
         wVBQ7Tu6we1jsgWMDiGfDh5ZmTtIFg/EN5cRBE/V0B1N4Da41n29W7arYK4JLdGV+xJ9
         8SZFZ0vFjP7vieEG+5+7oT9KqNtIhOwfVJFbhilXsuVZMp0t0rrAQ+jkRwp1QxxQ6nqx
         Omo3WcDzfYynC9E5LZ/Xl1bynWE6uwN7cD4CROFYM1GiClqOxugX+Yz77eiSopuHjeB0
         5dFaOLFZ/DsbM8wFrXmwFRJY4laIcwprJyYGYcgWeteevfozmyF8z5OjCvu5CxiUZv/w
         AbHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495621; x=1799100421; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=;
        b=MKMA3amqLW9AuIDmvCFhwJIuJLvdiLJjDZE9shksl4Wd7f+/v7B42HJQbiGUsWbIgC
         dxP1U3bi1QI40L27dOtg1zNviIemJjCwl5tBeipUnCuz+xN1z+c7Ck0absfMxOC4cWIl
         jlSxUY6VyO2+sAX9Ye2nViQp6NEGvvmH/gOwfhojyEd+1mePSYEqG00LxNUBKkFBoEbH
         iueMUbe5eaVl5+Oy7AKoa7E3I63AkfADopO7V9VGrPOMgNAzYHnJ0ThRbiEf0U6OymWM
         or5wA1OAZerdhK+j7K+2JraqIe3mz2/pv+Y24ocN0kQlWEp/hdatImBHrWY1ivK5fszt
         nFKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495621; x=1799100421;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=;
        b=XiY5jb06vZHSWgA5DIbVhG3W2oDXIPDYP8fl4yMAT3UC5jaIaMmhBYcKbf4scqIJba
         vCY1c4/xUu7xHnx8BHzs41+vc5fVCv63RsD6Clo9B423bJOgIgjMLNNCBib0vFrJSrT9
         NJp/KTytumnYA8aJeEGqNuBS4NRvUHEPP/lFx8bQJm6bMncSGdXeyGHFPOz/wLv+X/gA
         l+aEB9k+iRnJQL45AQptJYTIkNm60MCxEOcvgB/G/gLcqyeczeAJfk/D+qR6KNcedn7n
         xvfEvFK5CNoVTtOP74u/mtHGIWWds3yfVy5RwBnlXelSHJCVWamS8gueMXpkCI7PRWwr
         S+4A==
X-Gm-Message-State: AB4q+uHONZE+CoEPxumStL0oNjk2rzJLXesZThqNd2agneOeACMLUZ8s
	UzBstqgN9sORPfGwKMMYilAcG9MnhNcM/wTAXu7UiKRUpiwKE69Kx6Up0qiO/827vquiCV5+3rk
	MbG7alfhd1HRDHJuqP8jCOqo74aiFJTFtIOjjufve
X-Gm-Gg: AZFdTZfTNjx8EYr06NjS3V17VNIOFDGQ0Px8zWc+Cm1VPz7k9W3WvGFM4CYH70TyTrm
	X+SDs9MhzxTwVU6LcssJIUpk0cw7uQ/XW67/fba7MK1+uPQ5cSm3jd5ehtTynMcEnOju8vJXOhF
	OUU05bwUmCZQ6b3WJGI3Dh2nC6gFPeuf+WKHhCJxNOWG0pX+CwOAJk26a5Wynh6uPqEZo/tPM7O
	Lq/1FddI0sPiv8Mqei/i40ahdt1/DzdTJhTCdUUJ4mDOxVmIwfcSlM83v+Dw2n5A6o9CcAp9EwG
	qmWScDXZUAVul5Pyh74Zr8G/3ud7zbNKVOhx6VSdNV+6SBrU1rGLy4xet2P9WsNRI/PyBIzGyW4
	sJ1nKqWojqZQAnJdKxuZguQYhRHQmkt0bkYYvJNWcfh046M3V8eeUmlHR+Z0cezrYzs40nMUgWx
	G0qtkn4NQF3THfUTG3ps56lIGBjDjn/NqtZ25XoEDcirjxKTbeV+DCSiMGjUuicFuQx2C8dhqjJ
	CWSQxU2tiHXKkBFbGmdwT8TnRej7Q9ZSSW1JlFuvTovVCLralAxjv1q/mIERWENMzM8bJxEu0Xy
	GhFSdKmaVp6w+rGPvmIwT31E15RPdTt9/QFIe1J+XcQkfxGrXHVC7Nq59tmS0LPumqv0etsTyh9
	8EuGDjG1/IjLOSP2B9qMqHnYqowiv5E99XmUkJuTRhcmtZ2SVyyTm
X-Received: by 2002:a05:690c:d8e:b0:8b9:502d:6fa2 with SMTP id
 00721157ae682-8b9502d70e5mr32596747b3.39.1798495621378; Mon, 28 Dec 2026
 14:07:01 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222192245.297995-1-julius@bairaktaris.de>
 <20261222192245.297995-2-julius@bairaktaris.de> <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
In-Reply-To: <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:06:24 +0100
X-Gm-Features: Aa3M54oeSyePnuYyUt0jLQVgB65sDjWSdJCkTjf26zdpP0fFrb3-Xt4eEKaa-A0
Message-ID: <CAC1t37+ceh1hBhGnbtiLtS7R54Paa3fXm0gv9dpr1rSb+j7S5w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments
 of a received GSO frame
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	jjohnson@kernel.org, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"

On Mon, 2026-12-28 at 22:19 +0100, Johannes Berg wrote:
> This whole idea seems questionable, why bother for statistics?

My ath11k patch merges TCP segments before mac80211 counts them. In an
upload test 14.6M segments became 1.36M frames, so "iw station dump" and
the netdev would show about a tenth of the packets.

> Also your LLM got confused about documentation style and you didn't
> bother to read it.

I was unaware that this is wrong.

Julius
