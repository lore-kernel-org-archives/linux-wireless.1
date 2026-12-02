Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199692;
	b=SGmPio9WldNUt/HVra7o5RVVWBz2qcw9cq75iSpg38wKL/KCN5yCjZwHmKA4mJhB4rXI
	 f1kl8Br7rNzS486SQI0eCPynfrl26Zp2t2kApZlhjNrAKjyvRq1ifVZGcTo6dLDflnXQv
	 PeCQAODeJP1GpwJg9P626yTZAzcJH/0sVO8NAaQJWOnx8sbjKFREp2IST1Y3T1KZTL6nG
	 dMLgBDz8AbXVyDQvNYA396A+Qe6MJ4SQZmDrf+w9XVzdHDBkQ3jnuDYY+7xs/PdiMmb1r
	 YsBXsHOVzTxvsSSFH9iMRft+JkRNSTsmlQvaSxSz69umk/Gq4eeMh/oyUtW80kHcjYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199692;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cF5gVzdhFb+6NZ0rANAggfs38eicJY1qtqFtxvqo+SI=;
	b=jS7TU/8Zdl6ZEXCYBvbNlpghd6nS8uBQTG9iSBy/nQlEnDmSHe6xFEysiCrhPHSzw9kc
	 3lHaJSCyQ4a66EWDm3egQWsAd/g6kyml8ctOnKIydZSpjLw4ZBqFrz5CtjSL9cDgrj1R5
	 6TBE+/nUJzV/iCkfTpwvHQoWQFZfYEhdk3WMBNUQbqhA/vQ6QhaLFJULARR8cv7JjRa4Z
	 yl97858cVmIGurlDdD+15PxzPRy8QjuIHl3wVY7hLruKQEMSwC7ht4KeLYXxo52A/rKRH
	 tXWz/CM8M0ROGeI44IhK4jeWMTmf6n/RP8z7+NJeQbF94c4ZDpgxI7uy1OcNV65kWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wsmoc8Yt;
	arc=none smtp.remote-ip=95.215.58.31
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDA6606A330
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDA6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wsmoc8Yt
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cF5gVzdhFb+6NZ0rANAggfs38eicJY1qtqFtxvqo+SI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796199689; v=1; x=1796804489;
 b=wsmoc8YtEsYGba5xv7owneifFUU30c69DYPLmYYMeomaR5UbDBuLUPJLmHD51Lj5opJ2ycMk
 0g/icDo8GW8tGZ371TiH5yIkdVEOk2d8tQ+nQlmzOTZ58EajXy5SZ7+hz8frghrrQCDoJ91EKrO
 rTKJG0CYhi3/q4BFCyTEhHzE=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9ce7522af85b9196;
	Wed, 02 Dec 2026 08:21:29 +0000
X-Mizu-Trace-ID: 9ce7522af85b9196
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org
Subject: Re: [RFC PATCH rtw-next 4/4] wifi: rtw88: add RTL8189ES and S9082C SDIO driver
Date: Wed,  2 Dec 2026 09:21:25 +0100
Message-ID: <179619965980.61974.9485149529113904660.rtw88-rfc-4@linux.dev>
In-Reply-To: <010001a233729e69-b2b9f406-3afd-4fef-ba98-8ef74e920c50-000000@email.amazonses.com>
References: <010001a233720ab3-d59987f9-b708-47e2-a41f-9de0d594b375-000000@email.amazonses.com> <010001a233729e69-b2b9f406-3afd-4fef-ba98-8ef74e920c50-000000@email.amazonses.com>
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

Just one question about firmware.

On December 1, 2026 9:11:19 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +config RTW88_8189ES

Where should users get rtw88/s9082c_fw.bin? Both names are missing
from linux-firmware. A WHENCE alias may work for RTL8189ES if
rtlwifi/rtl8188eufw.bin is the same image.

https://lore.kernel.org/linux-wireless/d34cd45d652f4b88a02c4795b0e1aaf2@realtek.com/

Best regards,
Luka Gejak
