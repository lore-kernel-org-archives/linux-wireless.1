Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915326;
	b=qMwzWLlymKLWwaifEt/t5UCmhiMsSQBae90rzXEQ5bMLsL6LBxClxSfsqXcUrltKdVxo
	 vIyjo/WHR4Am2N/eSYnaRt3vJobiJq4jwmlwkvwXXLg1D36ksmMsmC3w0uykkm9Cm4sYR
	 W/ZeUfEiTPtof5cUeS17MjaGtfozD/CJr+rWym13JIBBzVnj2M82REB1F7+/Toe2G26pD
	 MoqZn0KgCN8wXQ9GOXgpVdBtpf+CDZ7nADbCQV7w8KbDJnUWGbX/2u13qVjl16widaPLJ
	 71QcWEmiiWI6L+sBqj8nNIJHFHC7mOkM5xxHudoWVRTvSY3QEkul+s+lTOuRAtqiunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915326;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=zKUlIdSECd6JQq/rZORPVavzHr3U5o/cU1V9xlN+TYw=;
	b=RMofFlMuiPw1sBOaizbPNlSv4I2N3MoBJHZb9V9G+vpkySQyKe7wvIpRTBcZRJfe2a/5
	 iUfuK2uO5RmL3t8pAnCBNY7Rr1HMr5HGVOVvCZStIXXT1ebg13eabrPZpx8MT6u8BRCej
	 weJLSG7W7nSrxzVW0Z8H9fQhsUiBvzXG+1PHsSCezBVKQyhCjiLyC1hjPuOSEAQx5/hmm
	 crnlo2DcBSuMKSHdht6s/gJvL0eRdTkZUumh68A9ktGLBWwVtKy3SQvojmjqWkG42oQVo
	 5+ItLJk6mI4qv6CW9GA07gdNhE8nPbNGDvd7fshpMSQc49M9zn3CE6Kak7REzR0bdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="F26LM/0O";
	arc=none smtp.remote-ip=95.215.58.166
Received: from mta1.migadu.com (out-166.mta1.migadu.com [95.215.58.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CC0606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 15:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F26LM/0O
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zKUlIdSECd6JQq/rZORPVavzHr3U5o/cU1V9xlN+TYw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796915324; v=1; x=1797520124;
 b=F26LM/0O0ckrmKv3sR9s5Gf47ohPBC1vj5mmKGgwyAxhcK8za+qWBkUtXlVUJoOUdOZovOZF
 b1cav5MUzK1hjisYbu7Qu0BmMQ2ZvppxLQ4eU4WvlIb8IngnAY/phQMuCz5VbOHFYhndGJedvQH
 QD1c7MtHQbBF/INvFE+0vg+Q=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6ae50b4c864df854;
	Thu, 10 Dec 2026 15:08:43 +0000
X-Mizu-Trace-ID: 6ae50b4c864df854
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:08:43 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Luka Gejak" <luka.gejak@linux.dev>
Message-ID: <1ea24a80089b29814aee0440112536ab3bcbe0c4@linux.dev>
TLS-Required: No
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: Print the logical efuse map for
 all chips
To: "Bitterblue Smith" <rtl8821cerfe2@gmail.com>,
 linux-wireless@vger.kernel.org
Cc: "Ping-Ke Shih" <pkshih@realtek.com>
In-Reply-To: <d53b0340-23ad-4085-981e-cc9c86105223@gmail.com>
References: <d53b0340-23ad-4085-981e-cc9c86105223@gmail.com>

December 7, 2026 at 5:47 PM, "Bitterblue Smith" <rtl8821cerfe2@gmail.com>=
 wrote:
>=20
>=20Sometimes it's useful to see the raw bytes of the logical efuse map.
>=20
>=20Some of the chips already have prints for this. Move them to a centra=
l
> location in rtw_dump_logical_efuse_map().
>=20
>=20Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
> ---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
