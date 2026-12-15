Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357538;
	b=fLsbrjndgpjR+h4zgJ+lrerQXa0u7QKnKe7qnT2tlwf2myoy/eGssbsCIunvDq5Fwv/I
	 COKc1g7vU14IZ54eYiFJcM7IiyPtPk1iU2TnXI7slcgODmOeVPgAklVCwsL1UD1UMZHIS
	 g4DnnXggYoFDUD3RbDu47biXqnrlBQ6arOPoMIhFUvHsLzAe2zZBh46SnOVY8YkVo5CFf
	 9HtmnVeF1bqKwhxIJGBkcl5rW/UCBLDM1pt9emob7FwHnkQiev7h6QpMECSTp6pFNLCs6
	 Hn8qWXg0SUCtP1R8KP6AmlsyKnjMPm8Q2pWGYEa9HHfn8SPddf+4yJoYwYbFrGFXuSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357538;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IO9n2LTwhBPl1XvxzayGoDzGmebl3gdPsKIPvmN8aeM=;
	b=GrLSMkvwwfQVpXlBGExNr/4ZLGxvVvUht+wKVw3dbTWjJTHJwo3WdB2LKukNdLVkG89f
	 75CtNt3FVBf1mFv171QaGHS4P8z6Y012IwSHSeKNET72pYM1Z4kpI+oxDK+1TVdFK/XdN
	 cjA+eFGodoqUyuF1zkuRq8T0tUaN9HM1eIFlH30JvXkW2kWGrskcT/4tqjP74LR8Qrxmg
	 HXDjeb9UsYMH0weaHjyVF3HwGQXtH45r8pWR5fRxcWg3deaNTHF8DaSFz4uX7SIEIOJYd
	 K2owdIdIigl5o4R5PcED0Y8kz7uoNTgQpvU1JOB9foRHrgWsM7cObIfXvkva8itQMLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNq+K7RV;
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D07606A31D
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 17:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bNq+K7RV
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lsUMsBw81YKlacRiJA720vW5cWqcVqBApiSOesHZYds=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797357536; v=1; x=1797962336;
 b=bNq+K7RVIXeSmU46wgGNCa44DX8DG3fUXHGMtYZo7JEr6hVi1YFT848nxxU/aNDYoisM2bAR
 EEBrCoOeL2JWPf6Py2ZVmaLmajyTTGJlJ+ACsIfH8WTqBYtSEn6DdEpxK0ids4eSWSkE734PYru
 oAfv+Jbz6ucmigmmA+qkeTXY=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b754a7d96044ef4c;
	Tue, 15 Dec 2026 17:58:55 +0000
X-Mizu-Trace-ID: b754a7d96044ef4c
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Alex Novak <neur-alx@agentmail.to>
Cc: pkshih@realtek.com,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v3 08/11] wifi: rtw88: sdio: add chip hooks, central register scrambling, and TX retry fixes
Date: Tue, 15 Dec 2026 18:58:51 +0100
Message-ID: <179735752312.127981.16480722051831389855.rtw88-s9082c-v3-08@linux.dev>
In-Reply-To: <010001a2742916de-74cf6202-c7d3-4a63-bf61-32ce2d132f11-000000@email.amazonses.com>
References: <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com> <010001a2742916de-74cf6202-c7d3-4a63-bf61-32ce2d132f11-000000@email.amazonses.com>
Content-Type: text/plain; charset="utf-8"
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

Two comments on the SDIO changes.

On December 14, 2026 10:46:19 AM GMT+00:00, Alex Novak
<neur-alx@agentmail.to> wrote:

[ ... ]

> +	if (rtwdev->chip->ops->sdio_use_cmd52 &&
> +	    rtwdev->chip->ops->sdio_use_cmd52(addr))
> +		return false;

As far as I can see, with direct SDIO access the S9082C callback in
patch 10 leaves the H2C mailboxes on the CMD53 path once the MAC is on.
The vendor driver writes the main and extended mailboxes one byte at
a time with CMD52. Have the CMD53 writes been checked on S9082C?

[ ... ]

> +				if (ret == -EBUSY || ret == -ENOMEM) {
> +					retry = true;
> +					break;
> +				}

On RTL8723BS, I think this also continues to the next queue after
rtw_sdio_8723bs_wait_tx_oqt() times out. The OQT is shared across the
queues. If it stays empty, each lower queue that has a frame and enough
pages can wait another second. rtw_sdio_stop() waits for the worker to
finish, so those waits can add up when the interface goes down.

I think an OQT timeout should end the scan. If one page pool is short,
the worker can still try the other queues.

Best regards,
Luka Gejak
