Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317721;
	b=lso4KTVpQaxnhOVjcKjnf8YxExwi1OziQf7Wsi716edqiqSSGpLCcKQz68zBGXGhA6jH
	 Pc8Rwo/Kjs4AZMAGunEoynBu0cd0GFruwLN5PcpIk6EXazaB+qiR+eGCkANF+IhuLkrdU
	 11Vb2QsrLGXHxCisvozNXs73+dAfdiicU75LKM3hCPOJ9DiW/8Cuuy6yhhJu2/ZrSq6ek
	 KUvjrs5npDTn0+9doNKgan+akYHA5RDNxwld1nfIbVp5F2MkvXQs90fRmDqRM9MI9gEww
	 fuwfOG67vViwMAYywe3uJCSL/MWHSD6Tc1Q8SYSAh4Z5S996cdSf0ENGWr6AqsuB06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
	b=cnS/RUCX+CxewLTdx1T8W5TwcbGd1aCp4IE139tGrFCXvc1JWd1s4slJwSmNTMqaebCN
	 JcWyef8L9knyZsKhC5ItSM5OhhDDBs9UtFfC+CJsbD+Iv0mdeyGTjlcInp1xlMe4X+PTL
	 QJWne69Uv82a8cdxBNHGWR0yGUOJU//VxhWdsnrPKL0e1OBwxE/abgh9MLssOceICapZL
	 1n1sYE4TZV6/w1t/RhPeBc1nI/Obhdwbv45fzNw9fKWWTj5mp5GJfVSGoB3JPJ4lUW0QO
	 apNbOITMulaKzJHXKnCI6OlkUei4eXUK+CJC/avP0ZO+pcMP2rquKMSEzrBABGF1Y8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lEQtNmNy;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09143606A31A
	for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 20:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09143606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lEQtNmNy
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598e3634b5so729473066b.1
        for <linux-wireless@vger.kernel.org>; Sat, 26 Dec 2026 12:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317719; x=1798922519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
        b=lEQtNmNyZaGDRIw1ZN+4l6Qykbx75duWy/rMPTCY1cZmy0FWBpd8j5kusCAuTA3PBj
         lY/GQsAAzlMD7bBTonO4wU8EIMDneyQhzACq88fvjxYjXiFmjXFrkmjhqvo7S84+Wqnh
         ZidQArzN+0/VlVnLoGzykG48LQbDFTQDlLFZfNOOYvqWfnkhtuAST1gWcFnKiovtWQkS
         qzik4liTQ9sPVrmpGP3eMOMccj7WKodWobghTzUFPSh7zllW9Woza98J9phoXjhe5HHP
         hoZRH8/KDWhfap+eLDPHhwlfrYkPWNO+Jj8/svDnHQnTc7kwgsLagKbJorgG/R4YX+f/
         71hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317719; x=1798922519;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=op3gyXcoxXdRmYUqNz7Y94Q1W+xgqF5zzW5A1nqih/A=;
        b=ZPPYCo/zwAdz5h2D0NUbRxBkOUtPK93aC1uzu0csoh26I10syGyselrRsN0J4hGqcT
         GTfKz88ZB0hzyXyOagtAmqaS7bA0sBPrpulF1MGU/W45Xs9PlFhAhS9w2iN9PNs3AYep
         E2SXjRRh5wrAQeGgHHpgRjiBW5yi9IKcjgCzaGG5ptS6//XfzZsal4VWZ18xk64Vhdfj
         v4cEe1CWI4wY0xTBi0cxmy1/EOnM+C+i+7BH7cPrRoJAeqIyR2BUKB9o202Ns2EPI+XS
         G9MVhPLhJnEPvmOhR0LnKSJLYXlDYOe9KCZJjwMCqWnPTEZLObmTVapwhiswkFTsrhn3
         GiwQ==
X-Gm-Message-State: AB4q+uE6HWNHqZ5gZraACOaEqn7dcvznlyTvItj+/kMJ6QWmfAwfmjRA
	LmuMjvcRw0LJ/6fjYpvyOn09uXg/CyA3gNfYGJDyUYP/KlC9tdjW8RGbI6p3i9d1lA==
X-Gm-Gg: AZFdTZfq6BrJsPWpU2w+0Zu4qzVPC+moUdy0cvJfDugP9uCCd3mdqAuUDokKEmCj7oI
	ESj+nwJKpA9TNmV/ZZx1Y/ew5B6Pvn7zHWtIPUY5aUBbfoYRLQPKZOBMBpWRGXYFmx2/WkKivig
	U44FLN6VMamZztFNJF43CKewDWXJTjFpJ7AHPPYUkATvCVMGImuXXoFGghCQIgxwMN5FCj7klf9
	ZkNK95AVLpEcXKJngxoqECiucdfLGNrBjTznBOB1KwqATt0QQ1HCA1jZNDSa3JTz2B3BzXNutwA
	o2Gp6RcqM3zmHeYypKJksnaLbE+ig+poe5eA5srtj6vUNcQs25VKN7g7wy1u6dq9cW+qzP2TfQw
	ssa7Hsmao5byDfCsx3S/GqkvGge628XX3dwkN6SLqfBjr7LXaGTKcuG0jNwW8zmkYXAI+RJFkV3
	ty02lZbIOm3py3bJ9ZrXkBTR8RS5RjiYIfWk8jEUqf1v4XSrHm9dhzgYcWwX80aLib9qg1+rg3D
	l7bTz3FVWLCz9q5pyBIlw2Gw4Bs6JcJlk9NZ2DSO5B7lmoeaPI12hyV+DHVT3BekglZfGQMYwjG
	+Dj4cx1h2DPr4HK37UBk8XcGzUKzW1eMhj+DhDmob+A4ig+BFvpQ7M/fjVYl58o3uOjpGB1OfIn
	qWLhN94HbCwOtmW4mJEOXxhWSoTCvqhslG8hsNa6Zh34FHxKjiw4zvDwVo2DkPmREgLAZCMQfxt
	6oDGamLJGuPUDfv3CAzDTTrxKvjYFh627B8G0GbcHHF3dZNeGxIoB5shH/5TkWYDJp7QqEkG5tk
	hqnTdsFvvSp9PceGx30VK+J1mwJPTygh3DRWbSwynVwSWjGYESyfghZWLCFCcyWDPjB87CwuS21
	FrB/YZhIe0U+j+/Y+OWmsRTZJ6s02G7ZEFlPAJGCjGcvD/6OMIfDGS9m7s3v9FXcU6Sbcg0Ss+M
	=
X-Received: by 2002:a17:907:1991:b0:c56:7a27:5989 with SMTP id a640c23a62f3a-c59ea80cd6cmr922467066b.18.1798317719458;
        Sat, 26 Dec 2026 12:41:59 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632746sm620386466b.49.2026.12.26.12.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:41:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/3] wifi: ath11k: select the hardware mode
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:41:57 +0100
Message-ID: <20261224-09-1251609-julius@bairaktaris.de>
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

On Tue, 22 Dec 2026 21:33:24 +0100, Julius Bairaktaris wrote:
> ath11k always takes the highest priority hardware mode the firmware [...]

I withdraw this series. Too many of my patches are pending, and this one
can wait.

Julius
