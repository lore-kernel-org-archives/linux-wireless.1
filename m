Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544513;
	b=SeunyHR5hI3/u+jn7pBUxkfNRNoIlyBQcTGcSwlMyE28oqlpIPGl7lER9o3/idz6NhJe
	 PVtoxDpMpeOWgx6E3EMbVpH1G7fzgNfxXhMrFMPTNxI9mhZL7/xfZ3BG9dn+wwPq/X3Qj
	 Stooxkah6TOn2WzacvpwQzZggsi46eQRsl7jRIZhTuPU9D8fnOCgbc3r7wGNCLLBU8bM+
	 rXyWFHPViAkIdah+zLquKRUzcwKpYayO7+NRn2GvGwP0DrtvfbDZeUXmdsg1GfXeoXQLQ
	 /XhaL57G3yhaDBh80e/DfEGCU9DYcfTrlbupjKrXEFy++4Dt8mMxN9tFj9C2k7jO3jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544513;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lH8n4rPmLdxzjtazNlMbDZC1XR5nsU+bJaRtHr+8d5A=;
	b=RxIPKWMHelQ2BiQZhw62edY7dUbuDfCuR+E6n9GCTj5ODel+4128GrqL+NJwZS/b6IZl
	 R8TmybnzBt0Jc342wjApw0bqfKp6FT+bp7JL1PSaU06gcZNeNpSpYplpjP075+m9aT3ma
	 rtX35cb/It9B/3onngMXZQVFHgkuJLFqQGdLitE3n1J2089o2/cQODk6WyhxOGxx0Wspe
	 ypxxKYDcDtz8FyD24HS4brdPyjLfT/mYdFsMye0c/AH9rjVUHHX/ECN//U8qP0kVHW+yy
	 Ab8aYjeS87Wh9DGoZ0QyxVrnrMzdXhaSZ+DxhgnHnfd0TYuK4dPuOeOcXbTb2AXeLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TtNO2+eI;
	arc=none smtp.remote-ip=91.218.175.226
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE79B606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE79B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TtNO2+eI
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lH8n4rPmLdxzjtazNlMbDZC1XR5nsU+bJaRtHr+8d5A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797544509; v=1; x=1798149309;
 b=TtNO2+eIp6ozM7cqz0crvNjAoofRR7+WkgcDa9iJ/44SeYPY9ckL6WZvAhtZa83XKlnqAuZV
 ZEc7Oi+QXaZuDYCu6M1vRyofx6xDTnr+SHHewzq0JfDlVFNR0RGdlkJ69wadlPHOWnyr8SIxOCl
 IQz6jTZIXa/plKw9AAu0e9Ts=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dff454642ae58937;
	Thu, 17 Dec 2026 21:55:07 +0000
X-Mizu-Trace-ID: dff454642ae58937
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: listen to every beacon in LPS without firmware beacon filter
Date: Thu, 17 Dec 2026 22:55:02 +0100
Message-ID: <20261217215502.154016-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com>
References: <20261216-rtw88-lps-beacons-v1-1-ccdc9afee64f@gmail.com> <20261217135648.27546-1-luka.gejak@linux.dev> <CAEsGsFnBV6eKN_LkGkaxA6M4+2LUVgwYaOrNc=X5pmgjeSw6Ug@mail.gmail.com>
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

Hi Mayank,

Thanks for clarifying. Two things I'd like to check on the RTL8822ES.

On December 18, 2026 1:26:12 AM GMT+05:30, Mayank Raut
<msingh2127@gmail.com> wrote:

[ ... ]

> What I measured, on the RTL8822ES only (beacon interval 100 TU, DTIM
> period 2, idle with power save on):

Was this on your public JMSC200A kernel tree? Could you share the exact
commit and the firmware version reported by the driver?

I saw that the branch also moves SDIO receive processing to a
workqueue. Would you be able to check whether mode 1 still loses
beacons at 710012757cc3, before the later SDIO receive and transmit
changes?

[ ... ]

> Since RTL8822E support isn't upstream yet, I think the better way is to
> drop this patch and make it a per-chip setting that only the RTL8822E
> sets, as part of the RTL8822E series. All other chips keep rlbm 1, as
> today. Ping-Ke, would that be acceptable, or would you prefer a
> different way to handle it?

Dropping the common change makes sense to me.

At 100 TU and DTIM 2, regular DTIM beacons are about 205 ms apart,
which is well within the default mac80211 timeout of about 717 ms
before rounding. The original patch description mentions reason 3, and
it seems that the mac80211 poll failure path reports reason 4.
Could you share the beacon timestamps and the kernel and userspace
logs around one disconnect with rlbm 1?

If mode 0 is still needed with just the chip support, I think it makes
sense to handle it in the RTL8822E series.

Best regards,
Luka Gejak
