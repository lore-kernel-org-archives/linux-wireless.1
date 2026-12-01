Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117604;
	b=Bn+IaG5NwnPvuYNZhMQ8xmfvbKotIrSf6SqYapNNJJFf6KOEfwK2sZ8Me/1Cq+TqCFD+
	 Jf9LZbGrYvuRJfA3/rQNlwV4hujLQFm49t1ieLDmP4Uz0B+l7SNJZ18wcja4QOrymjTKm
	 kaXEV9oLham3VKm6SI464+GH1i9hakABveZr4ROpo/X93L+6ANCaHAcMFVVbglYQL1V9E
	 ImuXxsDNaUT6xHZezXucyUtBcpCdYSGl2AlrL7ICktpskwr4Q/nuZtb1TIwBfKrRwlmQR
	 ZdsskalwA2Q9EeztNJ23SPD40W9YGP5WREbmtR5B6GMOY0uUoLU+V/JxYuGRcOmHfvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lfD/FvnlgeQbaNWBOK8ZmorE9SLLpFN4c4tgXcIhnkI=;
	b=WFbHZhKKcIlHOWeXlMmSj4bUdknlKgQu5/0/+ilGsolponfdc2OdFTLjXeFVTa0hTeBS
	 AtzQWfripjgRbyUtcirI9VYiH7uKxnLuhI08EQTHc3aaAYzgxwjLUkdKj34AE2TQiYxyS
	 IGA2bgNzEnqnT1f2t0a5XvFxo4CtwNG1odYdiKX+R+NF/xyFDJnlMZ6AXHiDBe0XBTm95
	 1T35V4AIxAxOft/rZfHMx4TUrWF05coZ1/3PBXImqH9nZMl+VNihPPnj0P5/QeFVQ55sI
	 2KgwYhIsTQE6qtmmO9XnrqXEEYBcT2gHuDUpwktQHPctwCnZA//qHhKY6558y2AycMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYvv+SUm;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7495606A320
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 09:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7495606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYvv+SUm
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so97599025e9.0
        for <linux-wireless@vger.kernel.org>; Tue, 01 Dec 2026 01:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117602; x=1796722402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lfD/FvnlgeQbaNWBOK8ZmorE9SLLpFN4c4tgXcIhnkI=;
        b=JYvv+SUmcASoyUXKZPT1xo6b1CqaW4Xp+AFjHprYWaNzPfrnMr3UxNiWg9ANydJ/j6
         5/FJ/wT313YyQJlQCAknIbFTdKr8OyEyMWuDr5HxkFJxRIdfiHU2pdFazOg5T1+Kq/Z5
         g8vnngoaPWEai1sfsgE2belFjJCkj8J1Ok7fiqKa4CUBScBcwWXZJLk0ObBt6/l2+R9I
         36Qj5UqNPCvDsi1xGIWRzC2EtQFmj9db0+s/43OaUFLlqy2RnX/KL8yFVhEMMNWH4St+
         LXstmdAT9kXbIjjv6kVZQ5aqjdGRn+pq+d7ApwFgOZHpE3lRyFxjXhhBys7Zgl2727tO
         llaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117602; x=1796722402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lfD/FvnlgeQbaNWBOK8ZmorE9SLLpFN4c4tgXcIhnkI=;
        b=NlJB8s8kSlxzF48XsIDhtBLTNLqe/RgJj6fFHISqXsEuuxgv+a4mWN95fr3fBWlIrl
         5F4nZO/w3M5Jv/qTAsrce8+Vz+lTJmMNElO2n3P4N0cagmHb84eL6/+Xc8lL0p8o30zk
         e6PsJE/gNfgTU9vPqyZcabGaEX1XCVf8C5Hc+4dIKYhGzQGG69207e/sD9s7Qhrcrcuh
         yLNjuLmtwnBCFIpa6T7GsmG0GOA29R+xTGS5x/4tSikmPtfU5ITfoHw4Sv5GGlJOZ9/l
         8r9BXFQj+WdC4UTEjG4FLerEOLvXOmCAN7MXEgLheXchu6RUx0ldrq35AkVdIdjTyntu
         OC/A==
X-Forwarded-Encrypted: i=1; AL+hErF86EKGUHAcBOyeuixdy6CgYyARtFiGEBkZpjVx16Yqq/FBcNsZY8gPwYORHdJOPS7m69j3NXUVJA3NKxk6wQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SPq5tprPzrdj7j0JPV+wHWWytx3WPPUkBLzfszC47TSefDirc
	OX+s8F7KHKfPQKizo9j/hAVJo1LtMM9JaIDwG8HTtVCCB1tD25ED+8+k
X-Gm-Gg: AZFdTZeEQIzOVgLJ+kDwtg+a9VePr2EMcx7walh9/MDqDwdIB1sTPNrjC3VELt55d8X
	pU4zqNYLmTnKnBmxURuiGzHun8WPopAXpVHO1Hv+Nl2O3mdRc2GxPjZdh8AcBLSQz6h8uCd2T+E
	ncktG4I1y7K8U8TIpd+crkmwm/jHmLic3j7vO7dkonkShK0/1xYgSomPJO65Co0tHvLGS78SQfh
	VujShXB1pG9HSIJ6vc5LDBSlP/nsc44ZMds35VQ/9U1zQ/ZpxP/w3KA2CBmknklCrBxrh0MKZau
	G1mLfzTcHraCzedUTAc4031avKXZ8XfiQZBs0tIVU+OR24VGuIXtJ1HTms0j2ZYybBQ17a9ySEi
	bY5f0RW8nXiA0K08wE0HT5sJKJzN1LYVYXKGfulE40KVWpmAA6KYSTEmUZHHXCpkuWDpN0e2OTA
	LOI8niEJonfgjH8+IT8EnoBxQOyLDbX66Z3BTIhR49rCYN+Oi955ZycWM2hVUxxEgi5sdFKb/qp
	vMjVAaVqFRUDtPRuHS+MnAsbwBZv9Tshdb9S6p2Vb2nYW4cmGQm7eETt/gCCHJSFuNKQxFR8DY/
	VDeJ2WT5rC7BxMNUW6NTW6aIjw9Cwf2OvWk=
X-Received: by 2002:a05:600c:64c6:b0:4bb:6a75:d04f with SMTP id 5b1f17b1804b1-4bb88807d96mr690788965e9.8.1796117602161;
        Tue, 01 Dec 2026 01:33:22 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1053327295e9.14.2026.12.01.01.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:33:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: =?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Jes Sorensen <Jes.Sorensen@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [RFC PATCH v4 3/5] wifi: rtl8xxxu: update max report mac id on station add / remove for 8188e chips
Date: Tue,  1 Dec 2026 10:33:20 +0100
Message-ID: <20261201093320.1770825-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <1a3d251f7532436d852271707583e155@realtek.com>
References: 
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

Hi Ping-Ke,

> > +               if (priv->rtl_chip == RTL8188E &&
> > +                   sta_info->macid >= RTL8188E_MAX_MAC_ID_NUM) {
> > +                       rtl8xxxu_release_macid(priv, sta_info->macid);
> > +                       mutex_unlock(&priv->sta_mutex);
> > +                       return -ENOSPC;
> > +               }
>
> Driver declares this already. Can't it ensure mac_id range?
>
> hw->wiphy->max_ap_assoc_sta = priv->fops->max_macid_num - 1;

With ra_info in struct rtl8xxxu_sta_info there is no array left to
index by mac id, so v5 drops this check.

> Can we merge two RTL8188E branches into one?

> Maybe move into a function rtl8xxxu_update_max_ra_reprot().

Yes to both: v5 has one RTL8188E branch, and sta_add and sta_remove
call rtl8xxxu_update_max_ra_report().

Thanks,
Mehmet
