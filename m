Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626586;
	b=GbpJLBCn4veCvRbTXUZXsUCUnGYF+Q5Fox6OoJeJ8imbCcEi7jkRU+T5TzD8a1EIa0O3
	 +IUvrRsTBQLIOLKdxePUkuRel+RFEVk7LUcycp2xkwnKRY74cFz/peFkHJXkh0nt386tH
	 y4NNX82bRKIJ9v8tjZx4sSDsGQzoy77S3X2RCRgr7M5guc5j4xPV+WT62L/c1gM/Ir0RS
	 8CEpQNgpiolrwWIfbLiqfdI+wcsV8gulOo1Q9lwtVdOSRIM+vAXwHSpqYVSTWeTpPKzLK
	 DD3o9N4yVPKAEkQvP5d391ezUX2OXGFf9suIi7ffAh6zsA1fZYxcSGzKwWhm+tXM0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626586;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LC8av0i5LEHG3lJ3pFVcG0An/nzohD0TwUCS23XL0g4=;
	b=HKM2fZ4amIpewd0Uq7JYGOFUk3eITSIpUWtrAyitYnYPaafMgo8JluS54+Qxg1AuwjX/
	 dVicPdbRSSsFkT5UFtQw7g+gAWtVHD++RbiGRsCsmAFrb009hLlFmmLk5W+eE7Lz9YKN9
	 Q9yOcvAfE0qpqduPaNYUy/Mo8ZwoYfjhBOng6ea+1AyAXD8LEmXEcrC4b8lrYQCTygaZ0
	 lnt6svS/K1ygF/dwXxUAbvANi0vewIA6FI3CdxzoiZudrG5DHiP8X6g7gpjM3OwSMSsvY
	 SfvHMlBdWaf7qhZqcCAj28NRuxZarTs3M34kMD3oApDM8U9N72m2SDd5CZUWm3Pvg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfNRG78U;
	arc=none smtp.remote-ip=95.215.58.212
Received: from out-212.mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3315F606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 10:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3315F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfNRG78U
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0v7R3RWt70f42C5dxKI+ehtxffQMATI0zRlpMMksVR8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798626584; v=1; x=1799231384;
 b=AfNRG78U54kMI4a46T+RCX0gHfl8TpSfptPD1wMvqq+FtQrdAReWMz4G4zmVpChxFH7jWcnL
 z38VPhIJN50oNw3CBnTLs9rxfANzbvmZJkCQexMNon3d+/IhyeBmiYKcDC1GEcO/hkPMBH+23zJ
 FwuYR5K55IHVTZMEIfoSIZLk=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 53e4fdbb86711e8a;
	Wed, 30 Dec 2026 10:29:44 +0000
X-Mizu-Trace-ID: 53e4fdbb86711e8a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 11:29:39 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>,
 pkshih@realtek.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_rtw-next_1/4=5D_wifi=3A_rtw88=3A_Report_?=
 =?US-ASCII?Q?short_GI=2C_LDPC_and_STBC_of_the_received_frames?=
In-Reply-To: <20261229124921.699650-2-hjf3108@gmail.com>
References: <20261229124921.699650-1-hjf3108@gmail.com> <20261229124921.699650-2-hjf3108@gmail.com>
Message-ID: <79693B64-D63D-4BD2-8455-012EDE178FD3@linux.dev>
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

Hi Jie Feng,

Thanks for working on this. Two comments below.

On December 29, 2026 8:49:15 PM GMT+08:00, Ho Jie Feng
<hjf3108@gmail.com> wrote:

[ ... ]

> +     if (rtwdev->chip->rx_enc_flags) {
> +             hw->radiotap_mcs_details |= IEEE80211_RADIOTAP_MCS_HAVE_FEC |
> +                                         IEEE80211_RADIOTAP_MCS_HAVE_STBC;
> +             hw->radiotap_vht_details |= IEEE80211_RADIOTAP_VHT_KNOWN_STBC;
> +     }

As far as I can see, both chips you tested get these bits from the RX
descriptor. Have you had a chance to check that the MPDUs of an A-MPDU
have the same TSF on any of the chips that need the PHY status?

I'm asking because the flags above apply to every frame. On those
chips rtw_rx_remember_enc() leaves both bits clear if there is no PHY
status and the TSF doesn't match. In that case mac80211 would tell us
in radiotap that the HT frame used BCC and no STBC. For VHT it would
also mark STBC as known and off.

We already saw missing PHY status on RTL8811CU in 47f754b3f838, so I
think it would be good to check that we have a matching timestamp in
those cases before setting the known bits.

[ ... ]

> +     if (pkt_stat->rate >= DESC_RATEMCS0) {
> +             if (pkt_stat->sgi)
> +                     rx_status->enc_flags |= RX_ENC_FLAG_SHORT_GI;

There is already a branch with the same condition a few lines below,
where we call rtw_desc_to_mcsrate(). Maybe move the three checks there
so we only need to test the rate once for both.

Best regards,
Luka Gejak
