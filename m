Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599627;
	b=FnWqgUNGPrRimoDGV+jPCMlaLlfuu+LfAvcMJR/4eF+V16+TxR457JqS2ERKMcYKmT0p
	 Kq5oaxpHIehpo2Us52zL89JZPTbDe9wKYF1ZJafYlgGjtmfQYx27cdZAPTaIvnTeMboRF
	 8ydR0tFYb12lwY0m5ZjNkHOX2e6f1fMjWlGMtGhl4JJEvQer9syulto70AblFJDPMLXEd
	 +XcMmtaOiMZ3Dhmoqc8tA9pqEVQT+Ts/EMCdD9xNxDUr5+3q1ESEmuDYpt5lpObLnf978
	 7uXaz01RBlPqW4XZ60H+iH30evdoyYMPXqa0Jv1g/QOFffRwGG4Zx5nnHPCt7yh21qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599627;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cwyKdmFITlKZR9XGOu6+4NyDPl82HdOyTAKuEcYP5Ks=;
	b=tP2pSn+ruZxpsTgfg7c2jnhwNX64osrD16pWL5GC4v6XmBSGl0yk5rf0HTYN9c+HYuZu
	 9se8HLS0idi1QgN9i+BUdkEfH5sj8pmzt1DgDxdrAN1auK/JoncCk/UEsgMJkx5s/M7z4
	 76OJj7OvTdngQg0W8d1kA2UuLWCSUo4yu/WviMLSIJj+poYnzSAODINPSEj8gKz5/cPlp
	 O1Ke9a9wKKnV/YbxcecHSl+oetLsPQqwoSeZNinLjJQRx1dP0y3lmZoi4DHpk9L/lNT0h
	 JCEWivb9op87yW7Y9sjHBeQ/dtMmhvd3I3OO7vka5+qVYjdpeX7d90p3F0+hRLnhrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r+XUGAfV;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053EE606A31F
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r+XUGAfV
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VrKf5M1tUbYSP8ISFEuobyOPVcIZEJFdjPeEAb4y4qA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599625; v=1; x=1797204425;
 b=r+XUGAfVKIwIGVwOfh67u7mkdkKy+j6iL/yB9EdFeJL4POgl/dNlaWc6F8xsVNyX7oiWgDZj
 odNIrW854pKV7g2O0L0rzLT4CYQAWvURly6Jl+pKua0YPkyWXcs9zMc+Ni/50T13PQWLnMM6SJ8
 ljC5rtdrpWkHpXpz3yy77KzU=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4900e9feab04ef14;
	Sun, 06 Dec 2026 23:27:05 +0000
X-Mizu-Trace-ID: 4900e9feab04ef14
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 8/8] wifi: rtw88: add S9082C SDIO driver
Date: Mon,  7 Dec 2026 00:26:33 +0100
Message-ID: <179659958260.692530.14643467157590481625.rtw88-s9082c-v1-8@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b23fe41-af000176-1404-4fc7-b2f8-d058dfd98a51-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com> <010001a24b23fe41-af000176-1404-4fc7-b2f8-d058dfd98a51-000000@email.amazonses.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Alex,

I have one suggestion about where the SDIO IDs live.

On December 6, 2026 11:36:19 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +		SDIO_DEVICE(SDIO_VENDOR_ID_SMARTCHIP, SDIO_DEVICE_ID_S9082C),

Please define these IDs in include/linux/mmc/sdio_ids.h with the
other SDIO IDs. The binding already includes that header. Then the
chip header can just declare the hardware spec and keep the chip
constants.

Best regards,
Luka Gejak
