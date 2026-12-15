Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374395;
	b=xUronQTCl/unMEAnSsCvrvByUTkLoQv4QDIODayTyR9ukBN2f8oa0ent3suUFafXHDJQ
	 q2sDQLnNouwc8sYn5FrnNuLFB3mNxAXHTCjyIgrbXRWaUVhzbad9QfV4Z3WlGa23OBWLT
	 VnCFQZIQRne7c54Z5yW1bf4a7aZmaZSdsbK5Zy6oOcfpcd3PZFFS3HIJ+mj6zPTAbFUyD
	 opAtvrMyzM+tp/Av+1PvCtzqDO2unfXgIIjjBVhWlUhFcwshBKQ/qwsz6J1ft1IcNXOdL
	 U5GkpZdh56Z8esWlE/6kJ1bAZi7OW99ltsApredyB7ab1ccigD0LPw0649UZHE4QSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nwgjQc4RV1Zu7gtLat46MdvSI+rtlvk+MPZa9/k7kj8=;
	b=Xdb3KnHK44c5jmUi8bJVaOk6zmHH2bM7MaPg63sjTZuUPIPb1LsoTuSomawyiUr1V+g3
	 MREWtFZZoVmsPZDTbRcBWRDw+68FQzcOZxRxtbCuEvlevX9MBUH3B/6PBZNBZRgqGluj3
	 PANcU8r1NkEXX/wrsdibHC/g/QG0516eoA5NQeoJLgiXSpOBttqn9MrEp51X6BeDav3fa
	 M9wFGSJv2H9IlZznA08srP7Y62n0iQZcsaE2K4r4Ibss7MGSMW9Q9fMYOXbgl0wNljwVh
	 e5IF/SZLs8c6fftNIrxmq0DNQi5blmP/BsII9Y2r2aNOhsw7q/2lEcBlUdLE/2a6/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFDdaZkT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A9A606A332
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 22:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A9A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFDdaZkT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13258915e9.1
        for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374393; x=1797979193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nwgjQc4RV1Zu7gtLat46MdvSI+rtlvk+MPZa9/k7kj8=;
        b=pFDdaZkTr8r5Tvar0u/HlA8HYHEXfj/e0PjUYhkAK2Wtsnpl6jyhurMMQ7ZKMKHzys
         NscdX+B01A2iRt2rmaa9ITZcPatCrxWveJM2YL2S3TPDvVfNFw8lw+6qrZU4XR0LSJVf
         Zb8yjQp1/f4+gMcwgH50Ws/RN+UCzPEVzb9wacA8A3w3ylCvL9j4YPdT3gFPzHNE/3gc
         pjymFPwxTssGcyZsK7dgYqMSWg1Bpt6itetr8q0m322T1iXraPQXHm3oCWms4nCdXC4F
         R3KpTAXDTzCQ1WeYGnWTf1iF1t3VKu6GVDC23xia2fDp65qF5dxKAE/TtO6OhqpFIU/F
         wxgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374393; x=1797979193;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nwgjQc4RV1Zu7gtLat46MdvSI+rtlvk+MPZa9/k7kj8=;
        b=HpfrgIr8VLIvzyWd51M5ux0uoHc6VWuwRk3N5moVTs7Ep0KOVfndGodMvRkKl3W8v/
         0hY/Ix24/i7RkoAMyOSMVPq397bxSnc2zngbjxAhD1FOaTv3AcrLTeLSVQ5B454TWQh4
         mC5Gb9UnzC0fPmPa4BmFw/ReyAe3leM1L3i26izjRp/T8+R29jsGRAg17DDS0SrOSew0
         wrKmapAeg7AwzytzNTDhJqFcb1O3fAFztzxLSlfSCCUXlyEoL8SsfrfAA+ER0nEHoNcD
         SiE0E8m1/TOjoS7rM/1SMSdDAZq2Ox6flbl63AEqW2q67UMXcQ2h/Ar5VAP+j0SlKh7b
         TGhA==
X-Gm-Message-State: AB4q+uE4vBz3UeO5tXLkDgD8ZaWG47+W2wt32UcFwHHClfhTLrt3mJug
	Cc90L5daka8JYY6y6IcKoA54JGys4H/AwnBnXjXnapN1F2vUSqBXSWgTA7AY1YJ0
X-Gm-Gg: AZFdTZcXvhC57f8C2US0AgI48KelBLq/dt1YI5x6bdCuUY8LFJxXGCmtBQa2Or3lg/p
	D71+xYiaCZlQKAuvmeV7EwHPXtQn9jCW2l06msNoqeSILvYQPFGjaW3Wr0bSQZPeRnyM0Sy4alD
	EoAaXXqfmpTAIoUzTM+exxPhXn11L4af7Uz0qx0QKbO+Y4dL6WZ6SCeKayTSv6xz3bIw9fI17Zv
	YTUZ/iYqNvv81EQUisadOZT2WBxT2Uap3VIxfgbTqa3lxwm0rKltoY+jetGXM90uq1blID1Ug2C
	XHIDmNuHykbv3Tzl8Lgb1Us5WTsJKWEWWCDHwIiQVDop2rgd/Th8RyDu2wWn+708HcLXzn9usDP
	ydUTft7KquCa4OiDQqNxq9TBX6yJpWMKjQuZcaI2RFHNVLcYOXf4E18qgeYz06rSnFO/TtyaY3i
	mnV+FxlTLO2dpDinRtoC/q6RbIzONVzCYyJMmnjLObX5NrFW548/CwwifGCmo/XycqkaORfLfK1
	wPl8BoS+ZZaoLLzbxbaWQbGij7A0v3oH2LE4zXUh7gINLnQA2AylbxfdPd9l/cLpEMlIVqowG74
	8/u9Sv6RDtYQKfz7atBRbG9sKGs=
X-Received: by 2002:a05:600c:c174:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd936afd04mr7234015e9.5.1797374393322;
        Tue, 15 Dec 2026 14:39:53 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm6354375e9.3.2026.12.15.14.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:52 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Tue, 15 Dec 2026 23:39:52 +0100
Message-ID: <20261215223952.182008-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266739@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-9-wafgo01@gmail.com> <sashiko-outbox-266739@kernel.org>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, v2 has:

Fixes: 8369ae33b705 ("bcma: add Broadcom specific AMBA bus driver")

Wadim
