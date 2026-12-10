Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942824;
	b=P6qCAsgdLZM8Uall1s1c3tMjzhe4JriMAmdKV09PPgnxevZ73d1NRmnE+dwhwuPTn51x
	 ZJnvpxq69reWrH7tkdjKifIXrFofpBOFk1/eY+vo4cgNCUZX8RV5adUXKA+KW1H9/wbeQ
	 22Dai1jWcn8EGY9whflgC1RRCJArdhb648ER9c087YEJ43NBxlq1pOB2VCSO8zDbLs/ej
	 MycEvS+1eZOGMUbBSM+rtqGmvUXxwmkLTwdFnMupqW/wqqNq+NZ3O0iy3Hfnoi+JliZrK
	 Zu5EHHw0NQZLyHfOaoqZC5xsZkfbn0f9dAw9q+zzXjUE1Kvjsc5EfA1rXhMn9eY6D/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942824;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LSOEw/QP1DlQLX3EvHJDrRIv0m9r21yRBA37kNpzjhs=;
	b=WievrfB1DUNdcUVQmXit0Vkts9yzmTh3Ff6/aY1mXPrVKHM4hzvaIvrnqlgljOPHSK6C
	 C6i2DIQHCZ/kUKZXwrmbvp+QIGf/VvWBBZHkR5pmnBXKNuhftqp5D7TbIz6p6vdR5+oIJ
	 OtHvFxVylOSeBiQV+AHPkAcUAj8017XvTuudgBKfjpPW3gK23z6NDFEscvnWv0eO5Lsme
	 k6FkTmKpzMiA5Rh1eeh+BlQKdTyFIzxBEZP4SLMrIVJk8g8S5p5XwaxZNLZfv94asjIcj
	 Eco3A5i8kSNWd+hPbVJnpSgmmTyzvqcHIefz8C6As83S5ntNy5+GDXjDCNO8vJpvlBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fSGuC+7P;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D97606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 22:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fSGuC+7P
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fGwUs9MKjt4c6pV88CJbbRRK2gOszMu1utpwVUZUI/s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796942821; v=1; x=1797547621;
 b=fSGuC+7PxMZWuHP4DxUb/MXJRCDgqjDWqyqGdAPCZQkhU7adbvym5TjMWlUd/TTjcsGwz5Vg
 XzZSf/z5xpQwsx3Rehbry4iblHmXlZiEzMniHK84yPR3xLiB4j08jUPDyvDovzRiGiPD21aWxmz
 Jq/48FLkxdHdnHNR/BPLPkxg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2aa531aa67989040;
	Thu, 10 Dec 2026 22:47:01 +0000
X-Mizu-Trace-ID: 2aa531aa67989040
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 23:46:56 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>, pkshih@realtek.com
CC: linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
 christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 08/10] wifi: rtw88: add 8189e register tables
In-Reply-To: <010001a25ad9fa02-69fd32e5-8fba-4eb1-9f60-25fde2a2d962-000000@email.amazonses.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com> <010001a25ad9fa02-69fd32e5-8fba-4eb1-9f60-25fde2a2d962-000000@email.amazonses.com>
Message-ID: <8641AAE5-F443-4109-9AC2-EB7679431978@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Alex,

I had one question about the MAC table.

On December 9, 2026 12:49:24 PM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +     { 0x0700, 0x87654321 },
> +     { 0x0708, 0x87654321 },

These look like the first four bytes of the second port MAC address
and BSSID. The station uses the first port, and the common code
programs its MAC address and BSSID. Does the chip need these preset
values on the second port, or can the two writes go away?

Best regards,
Luka Gejak
