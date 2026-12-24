Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104206;
	b=lClpEuXv3Ttw67FscRAB4pmmoCuwo4gm+P06mp8zB1MntybGnKlZBc7IAaOFmgkigXrS
	 JPHQbmzsCjBVzwy5+1pn2poxsW6YN4lf6U6R6Pj03hKErqwK3C8Q8QlvPgOja/F7PK4mR
	 o0tMxrCC8kL6AvyCBCnZQXS6ujKqMx2GXH7MXGsg4+SkAKxHfJdHuFFIgD/lJ1cdPgOn3
	 JyYQR51hbP6EZxMTiqcdGhsxPYqdXTNiGVlCsylIafCC4lcbPhd7uqnRjJS8QFes5Wvv8
	 H9NQ/ds0C4lois3X/Wb64yrF97gXQ+Fv8pbxHQghHciUtCyw6hxHLbwMCiV2CCoYlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104206;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MYicjqow6KKjgWRWVYgW69tvffmjQtxbNARr0TafBVk=;
	b=Fk9ByChCHmlw2pNSSw7WFMW84k34CRk7HDtPnCzp7iDiZe1T/ETA/W/8y/2doiBQ6sA1
	 VqN3aGrXx34IycMMBJPhGX0iqoYDtgo5KYCu/nTEatV7RH6Nf64fiDi3uoRZWaQtPpCvK
	 ZE51he21UdespEeGVkWgXlfU8t4Q/NbQNL0agJRgagyAnSuwhIhIO4rweVIzw4Oui5iMp
	 PEJyLp2rL7lBW0S8aE4NgsLh6Ct8dGkRiOrGxuBacFiPEz6ZdyXyJec3U2QIHc9hSZfIs
	 pzTEIHfktIFZ4f3fXqK+EtRyMNPmiZ/IAUCGYwsyOhCR3rY+sHTB4c5xmHWqRCdQ0AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Vh+yHCPB;
	arc=none smtp.remote-ip=91.218.175.38
Received: from out-38.mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFC1606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 09:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Vh+yHCPB
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MYicjqow6KKjgWRWVYgW69tvffmjQtxbNARr0TafBVk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798104203; v=1; x=1798709003;
 b=Vh+yHCPBIfLhDtT7sVf/vsLX60xNoy/eY4MnY2TpNqryFkdUJxS5IlxVnqSlpcx8AA5oiYl4
 PL1517nOkeDrzln8J+Jt6ssd5nczeL/B+d2HUG6uZgz2gP4skzIQBjABFWQb0xymy+JfRTzyRcD
 +6jp8EgY5rKohzdBb3ckCmXg=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b7ba8e7292d9f165;
	Thu, 24 Dec 2026 09:23:23 +0000
X-Mizu-Trace-ID: b7ba8e7292d9f165
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 10:23:22 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ping-Ke Shih <pkshih@realtek.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next=5D_wifi=3A_rtw88=3A_8822c=3A_cor?=
 =?US-ASCII?Q?rect_index_of_backup_RF_for_two_paths_of_DAC?=
In-Reply-To: <20261224063906.48311-1-pkshih@realtek.com>
References: <20261224063906.48311-1-pkshih@realtek.com>
Message-ID: <29DAF171-2386-4E24-9AB6-D52DB8155A44@linux.dev>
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

On December 24, 2026 7:39:06 AM GMT+01:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:
>The original (wrong) logic will backup both paths' values into one
>slot, and restore single one value to both paths. Fortunately, the
>backup values of both paths are almost the same, so it doesn't much
>matter.
>
>Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
>Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
