Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634910;
	b=4SKV7/lYHgrpBJ/Rs7MHWnsRxuEte75DbA/08GLkK2EAz4B/Vj9a264tRtYDVqpwBOOe
	 LqTxRhMMBP6rsO5bpHzEOx83Kf01dUwFr80ecinLqz4zs78dgKZD3roFYhYoz7l/FjcwJ
	 nvIHNinbkOb+zQomTIlt0/NF8NWRsrFD/xslOiuATKT/JncHNpEuNUbbCAdDuXQZywZFx
	 F7vr0SvKiT+BmnzEGS2WCkbOGq1Kv6Y2sr+Q3tzFtcwsrkxGwUoOO9S7RkTb0z6pwhqf+
	 6ED7ClaWOCMWtVJGOtBoTdAmecVWi0o78gLfbgzcH5umKq+r5EbdJ/71rzyaEDZDWRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K3lG2aqc61IiooPTfysA8a98fJKsKnAUAeI7+jYZzL8=;
	b=wUnQRmviSMlJI2rFyMPpo2kmrBe/j6ml5/rVvYBnStslhhmnluN4GPSr0yK0RyrQLGrv
	 XQHBoenos7H66FKZMHMzZXbNgIMSYf9FGwTLA+z6vqC8ltsspmUQ3tvlUIOvWOCl12JT+
	 cIUwzgsGVM+jhRADtZgIOrsK9bIgadZSfmh4k8b0rXGrvvVv2uYk4yngYz2lfXePNl7wI
	 9kBHPNN5YqmA9F413XBdLoII+hj2GsASuK/QKod9jjML2mTtPi4CBAFfz7eYQKPvkzkeI
	 yuJ0rLzNbOAVCikJgXfNcDAdBH8HJ7JmnwF+Sg1f77wzXAlqjf/P5gBdAlKL2NlMcGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lJXL/kyc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56388606A324
	for <linux-wireless@vger.kernel.org>; Mon,  7 Dec 2026 09:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56388606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJXL/kyc
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862aca1ed4dso1105200a34.0
        for <linux-wireless@vger.kernel.org>; Mon, 07 Dec 2026 01:15:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634909; cv=none;
        d=google.com; s=arc-20260327;
        b=FaU+HBZoqadH3jZ7lTm5pJAAYQiLzOj1fd8zHgEHLyug1UodRABKV9yWJ7ZTzJM6Fs
         RBNy1RCVW8zWBGY4cy5K5waRbSy2JCKMVBH0ycdXsXrhnfQdHaIBHVLPMjJie6oNlzRT
         MbuZ8sT8+NXSOVv0A/FxyweYOscjaxpI/KTmR1/gl1gjNfeB7yKs59gEHCKcigHFxCuq
         Z++9M8kxswYE3oqICIQRJir4wWxVRTGqXdLHjPXyFOCyhyUdroMHB0ioaQdsPboM6F6A
         CSlm2un7G+EvoldyYonW9wNHGYkwGttM6XzZBimvU2AXv2kEy9D1nZr+vHFV6qoI1eTD
         vHaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K3lG2aqc61IiooPTfysA8a98fJKsKnAUAeI7+jYZzL8=;
        fh=gktCN06uf9FkNHOJRcNlLJh8ttqUBnFEtuXi+Ys0aJI=;
        b=JWn0FdJSGUz4fY/j4C8y7PSWQhTtbibMghpMzG5lMBriutphLFP+d8uDRuaUcHxj2K
         rRMZhmfxJwqGJgZvci+mxlUZFalUGCTno0daPtXtK+W3Kk6YQ5ChXvvylsSQV0CYrGWt
         3Gu+gIPx4lKsmzB6LO+Q/eIkFkJtKPY507kRp0rVf1wnfxdLdCwuQ818sZLv8ucSNWYE
         K696ya6mWkF54xAx6pBQ240m506u+01xRIHwU1VxCz0dPWywaBMMZiUznvjnGgdBhrs3
         3gvq6bTtx/4UC7mlfYiQpyhkp+xs+1NL6Cto2T+Xw9KNN/iNKC0heY3/LUykAJeXRg52
         o6sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634909; x=1797239709; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3lG2aqc61IiooPTfysA8a98fJKsKnAUAeI7+jYZzL8=;
        b=lJXL/kycuELbuNBXEPFAZK9TwTyRLwNN5UzrHYxQGTAvoXjZQSFago9laPUhoo8C6N
         G5wwHESWheX/XzOhFFnl5O5cuaNP7E5xCletAuVhUqkqiLnrFvpt741l62DojlkmvtTI
         nCMG9C37UXLLJBaXb9MWWIVFQEVP11fNJK0tM5R+m8xHhnLm9jfQgbSM9kz5clwox5i5
         J9l4MgkD9I54gb+8iD72WTX5Pb2ghTg5TBAi8ka/vf1cTNZs/QZ4QS34903l7/1LAS+h
         T+9l9wiGBbNcfGzTeh5dWuvvsTe0ZR/ysvlSla6pZg/N9maNurr1aaWHHBGhltVXcxmH
         BeJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634909; x=1797239709;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K3lG2aqc61IiooPTfysA8a98fJKsKnAUAeI7+jYZzL8=;
        b=DahGTXy/V/cop3FSEGacZsozl5ualiBZOCdzpKIUMkrNykGI6bSQjgJUBPtyyhnBkS
         CNyeFfTdtVvZvRD0FfSngP4nuTzD7qqjTGV1MpB0XLEuEpVCJP4L8oRT734urHNerEt8
         qzoHfGumuAVKYj0on7pzsxeTGvz7BEp3Lp0lXRk+IStzsGApUA6LyL6uE4uGM2Uki6Kh
         mvHONX+kGoTa46n5Ga6+CKnxn71B7/AygvXwNgqSZgZb1FvUHwC7oRCyGfpiq0JzV7Fo
         C4SNvDLpGw1FEB5oIv+0fNl+vXyIpTjbeQSjuwbScPLRyvfJLxD5jUIYBpRAt1btJj5F
         bwmQ==
X-Forwarded-Encrypted: i=1; AL+hErEZ7mJE/i6pvh+QYFZ5Baddg7QGPxXxDtQOQJpq2wnaUCxV0yxTEt+8RIDoTnZ9YLHSWK9knBsgNMQNpHGL2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z//Mh1CCfxdnXEcD9jzB72xPsaqoj1JVfOJHgJkDpZBmmMxtwCh
	tG13LdP/y1YGrYxKxQAGz9OOuM4UvA1z67cGuS6KwGYB4JnLh8t6X86LbHr0M/VU0lSYJDydCCH
	TLNADNDIf/1rP5qSrAgomBzaMmeI+lFSrB8avJnBZTRT9vOU=
X-Gm-Gg: AZFdTZf6ubNKkfQfusKz1vw7uC2CVSengBcqnK5WPQY8L5jVyX6UhMaGm3seA70WIT/
	Xzg1Fmng4/PDXl2k9C8LnrpkkduqpGbg+f5VofghRr0qzm+eAsuKxhuJzuT1rv2PCBz207ub84D
	UcdZCAaWEF70ysgnwYJ+B8Pf2ah1YK03H9cyuBOdCHHy7QGIyuBawdQo988r99Cz37jygYDBh03
	03pJDid951pI//dje7O11nT4lRyYJ/hILirnkXqwMuMKgPwRQh9RSym/uVM8I8yp52SREobt/q/
	p7sPubfCTXJI0dNe/XTm61kQlg5jq1DUcj709SNj7vmYq0oYrB1O3dQQW67O4YG1eGT0/rinTet
	V2cQrenpBv95GW7eugrh/9NipJ68mvDp6LIVZ4fzZnQBZfFALlZA6mLlcSCe+KUs/awBhmNVntM
	hN4WzM2Hrp1xnzzjy46+aUUGA0VWGECmujdJTUXV4OmvHRtWI8RVnft6l44BJTEpjiu36Tgu9hV
	BHG6YNDlls=
X-Received: by 2002:a05:6830:270b:b0:862:a48e:24d2 with SMTP id
 46e09a7af769-863f89b2a22mr7941089a34.15.1796634909117; Mon, 07 Dec 2026
 01:15:09 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207043311.618844-1-hjf3108@gmail.com> <a032559579ea40e4a94fe962e4bee2e3@realtek.com>
In-Reply-To: <a032559579ea40e4a94fe962e4bee2e3@realtek.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 7 Dec 2026 01:14:33 -0800
X-Gm-Features: Aa3M54pwsFf4X17LV4oxGhLoOmN7-VEALlLklN7a4Ojlydwet-dLxbXeKLyz8v8
Message-ID: <CABOQOSVbS3j1nYLkLHnENXUc6fJB-UBq0R+O03J0Yi_NweRm-Q@mail.gmail.com>
Subject: Re: [PATCH rtw-next] wifi: rtl8xxxu: Advertise RX STBC
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 21:47, Ping-Ke Shih <pkshih@realtek.com> wrote:
>
>
> Ho Jie Feng <hjf3108@gmail.com> wrote:
> > The vendor drivers support RX STBC for all the chips.
>
> I looked up the vendor driver on my hand, but I can't find the info
> about RTL8723A and RTL8192C. Could you share or confirm that?
Both can support RX STBC according to the vendor drivers:
RTL8723A:
https://github.com/lwfinger/rtl8723au/blob/master/os_dep/os_intfs.c#L112
https://github.com/lwfinger/rtl8723au/blob/master/core/rtw_mlme_ext.c#L7056-L7057
RTL8192C:
https://github.com/pvaret/rtl8192cu-fixes/blob/master/os_dep/linux/os_intfs.c#L116
https://github.com/pvaret/rtl8192cu-fixes/blob/master/core/rtw_mlme_ext.c#L7819-L7825
> Ping-Ke
>

Best regards,
Jie Feng
