Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599620;
	b=a5RfhD7YBcla8XbgJi42YRaRVFi3394pnSUWT3h0cIF5RloRnH2lmdoIir+OQx0MujeH
	 O+S9Ni7t3S7Yj0CJTF5NAfP93f6nxlyibq+Q48mIYMrFV3tHx9QTtHMyRq54e5tl24NVu
	 KFTOqmcx5po621bfYkWfx0CusP+lllkwpHUuF2GlobN5mB0bSQnvsVfDfAly5y+GoUePA
	 hqE04Mdg6i1QYnXW6TKx/68fIDn1t9OP2O9SOIgqUuviTzqYe/qUNoe70j1vdZCV4Hb1v
	 Km/FdrBsenxuG2hi/VM8nKD86G5cnwwRcN08NUkryNSMJGQkNwqsQD6TCy0whCYw3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599620;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yYYyVwQUIUB6NwqmZ4g9TaQ6RRlxitQSICcwgcmKHjw=;
	b=uCQKjTMjKlNZ+INSpmoZOcNleVp2J7M/oSMRkE+MzRZpK6OuaBuE+whwJZ3/e1XJ3ZeR
	 z4pMpYvks6fsksU4ssvGDnNPe2FuwogngQODxLAp6M7iUs0tmGBOWp3xOIxXKzIbOqA54
	 5DUgCCSlS7P8/U6XnqDlL/xQXG3f1t2bYHRgDhbXkd+sevpwpksxbiSe5fLcTOe3YRbAH
	 B/aO0MhvGAcS9St/MW/BtSkW4UlCTpWe7ROTau5l2uEXk/o8FBiQXM8q0tSqkzJbh45HK
	 hn0uLva9hf0JclgkJbMKXoICpH24xAsxo3qBda+5saUhTZ4wBMvjeh8twV8c2O7yBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mPQ8zJSl;
	arc=none smtp.remote-ip=91.218.175.221
Received: from mta0.migadu.com (out-221.mta0.migadu.com [91.218.175.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B5A606A332
	for <linux-wireless@vger.kernel.org>; Sun,  6 Dec 2026 23:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B5A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mPQ8zJSl
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pYBxjWnxydf3WAonk7S++LKZ8jzcmQRwIKr/fQYubfM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796599616; v=1; x=1797204416;
 b=mPQ8zJSlgC3mm0zcErOpjdfYiR4hfL7J6t/xjuMp4dwoP4yu+4VwufOLoDo9XJBXgoM1TdIg
 wekkwEYfgjaKXuBmf2WHKq6JUqHY5g7zGBU7wwcSz8JosccGgWJrqR4pXiNlH7S9QEKJeV9XccO
 7+TU4aeQrp8Tbju7tAg6EYTs=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c4dc782b37d53701;
	Sun, 06 Dec 2026 23:26:56 +0000
X-Mizu-Trace-ID: c4dc782b37d53701
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v1 6/8] wifi: rtw88: add S9082C register tables
Date: Mon,  7 Dec 2026 00:26:31 +0100
Message-ID: <179659958241.692530.15823195389622152977.rtw88-s9082c-v1-6@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <010001a24b23db0e-793e539b-9ba6-49ed-ab50-9f282fbcdd4a-000000@email.amazonses.com>
References: <010001a24b236dcc-2fd75adb-7f89-4008-85ef-d63251ae478d-000000@email.amazonses.com> <010001a24b23db0e-793e539b-9ba6-49ed-ab50-9f282fbcdd4a-000000@email.amazonses.com>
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

One detail about the source of the power tables.

On December 6, 2026 11:36:10 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> Specifically from:
> - hal/rtl8188e/hal8188e_s9082c_tables.c (S9082C RF, MAC, PHY, AGC init
>   sequences)
> - hal/phydm/rtl8188e/halhwimg8188e_bb.c (BB power gain table)
> - hal/phydm/rtl8188e/halhwimg8188e_rf.c (TX power limit table)

The two PHYDM files carry a Realtek copyright notice, and their
power table entries are carried over here. Please retain that
notice in rtws9082c_table.c alongside your own.

Best regards,
Luka Gejak
