Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522396;
	b=kwkwq0oefG9FqEMgkXoAP9/IJbMhdNH0wlq72+m1Bh4JNZNK7+CVk854nTjE/tzGU1vv
	 wenlYiR7oEIwyIdk/AS0l6YLupQJkzbOQFaRlOop2J6IAXnHfiFG23RoGsEC9QaQ5K6Bg
	 vdYcsNI5c4J5nqWHBEEqW9rjSL11H3P+IHyCs3RYQedmYsZFh3CiLbliw6yvWdTFRM35h
	 32nZepguVcOCAxq3qlloZnlOhJSyGFl/g0tGX5YoLUuk6y6pXt6cxYFe8ovLRBY+HihRN
	 hFfwQFXQ6egO5lYT+licsT3Yk7NEmPKN3Alx111HK8XUMJ8TZWGtC+zSprGxqBx2FhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522396;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sN77ozD3oJWCKr/YS06aEDLkK0dAVD4jIoBrBkkDTyk=;
	b=Uh5Y1UnZrKWj3PwGxOU2rFIZX2MIL26HzcwCtDgOeaRFLSnn4N+eyTXJq7xfjgsFYtnt
	 uS4HF3IbkpBdqE5mB7OcUYykhUPhcSOa58pnfdo9YYGx2cIE7etMT8s8ySH7BQMUTX4a1
	 QnVeCTys0bGCgApfHhjFgPAd4qzcFaotep/Ep0IhhII9kVyfTMLWGFtufGwvjS2v4Kf2I
	 cdQY/1HWRHBYS8gVZtZ2X9x+Tsl1c3a1aKDY/OpQfSjQzAC2xCvnfwbIsRkF6pyfdXc5D
	 D/nBnJTKUHBUMbztEf+W330rxls56ZUbLDe38u+fPtEEpR6kONJkl6Ofb4aSFEjvTgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dyxExfqY;
	arc=none smtp.remote-ip=95.215.58.103
Received: from out-103.mta1.migadu.com (out-103.mta1.migadu.com [95.215.58.103])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D90C606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 05:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D90C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dyxExfqY
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EsyeGJblA0cNCEMwJ1fiwCa8p6M7Y6Ahx4xCDvYniJw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798522393; v=1; x=1799127193;
 b=dyxExfqYV37qYYDUy5DFTX752jHl4IG0EJR+LFQeTxVuvyr8S9WQE8RoSP7A6Ts94Vt2aDEC
 t9lcSs5PdbJOqFSQDXeg97fNCe7moF/z5ds6dbFWJ5gqS3NyqQY/U9owX0Ck5DKVV2Roa3ZI3/3
 IfMGEeq2AZ7THI6qaZ6aOmdQ=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0fbce1996ecf9695;
	Tue, 29 Dec 2026 05:33:12 +0000
X-Mizu-Trace-ID: 0fbce1996ecf9695
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 06:33:11 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>, Jeremy Fareau <jeremy.fareau@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: =?US-ASCII?Q?RE=3A_=5BPATCH_rtw-next_v4=5D_wifi=3A_rtw88=3A_restore_the_?=
 =?US-ASCII?Q?control_frame_filter_after_restart_in_monitor_mode?=
In-Reply-To: <560b532c4d8b4dd2b92ae91ef693431f@realtek.com>
References: <20261228122027.110673-1-jeremy.fareau@gmail.com> <560b532c4d8b4dd2b92ae91ef693431f@realtek.com>
Message-ID: <6A346E93-5154-4A66-9F26-7DF3F1863C85@linux.dev>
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

On December 29, 2026 2:30:21 AM GMT+01:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:
>Jeremy Fareau <jeremy.fareau@gmail.com> wrote:
>> In monitor mode, after an interface down/up cycle, the card does not
>> receive any control frame anymore: no RTS, no CTS and no ACK.
>> 
>> This happens because REG_RXFLTMAP1, the register that filters these
>> frames, is reset to the chip default when the chip is powered back on.
>> mac80211 does not call configure_filter() again, because from its point
>> of view nothing has changed.
>> 
>> Remember in configure_filter() whether control frames were requested.
>> Write REG_RXFLTMAP1 when monitor mode is enabled and control frames
>> were requested, to let all control frames through, and set it back to
>> the normal value otherwise.
>> 
>> Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
>> cards receive control frames again.
>> 
>> Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in
>monitor mode")
>> Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore
>channel when leaving idle in
>> monitor mode
>> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
>> Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>
>
>Acked-by: Ping-Ke Shih <pkshih@realtek.com>
>
>> - Keep the Reviewed-by from Luka: the rest of the code is unchanged.
>
>Luka, could you take a look at v4? Then I can take your Reviewed-by.
>

It looks good to me, you can take my Reviewed-by.

Best regards,
Luka Gejak
