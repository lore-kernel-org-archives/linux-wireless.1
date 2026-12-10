Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796885364;
	b=v9oghgLxFbLvyRVsfD8doWxDLcy8buxHGlfD3Xa4gx4+Unf+y32rpL0FmyXZjZiONEwk
	 i0RT2JO9TMzt9FXXCoLeW3tp/h5eWtf9o76BDUbyy0J40weseE850fp7B4UitnBA1KVx1
	 w91/ihBFog4acwPZ8bcf2vgJk0aVthCh0gcwn5R9RYm9sMx5vj81XbwRl/OO6zs9zb5fQ
	 r+Q1tkScm2p9wqBd1H6htk8cwRSnXIJWvdQl8G0upRHxE/mV5I6awwwHkFGZvky5Fiu4Y
	 jsTMltnnTWqVj9b8Vwe7czGahKFNe/jHNYqZmf1fQSNSCTIiSGy17DNgI63CIi5E/MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
	b=rW1D4QA4Ho/0tvnaX5TVH+RtIPlYxbxG1tuc7mOXbIL3PF+iA9SHjoTVfKTm8AvRJ0sF
	 c9IiRy9NCaaolw5oDa4P2kv6hCyTlnDtkKM77o3E7LUNl1gPTOyp204f9mwLRl1Zl+98H
	 EBnL4xLHmkL6VPwg5mECiEdTikDd/DAMT3sKK3S0igdRs9BR6dUVyu+shYbF1sSUuxM0u
	 J70ztY260WidWByBzTAHtUi7QwY3HRwrN5/+0eXMs5kjZ5xqefPcfA/TFq5XdQKdvP6eF
	 7HCrztisoX1tVV+x5cW/B83kucWb0+k8xGSX3Uv7Gg5cpPbHjPE1JHONC3dKYtpjGkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=CTxfQ9dv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7B5606A323
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 06:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=CTxfQ9dv
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so2825582a12.2
        for <linux-wireless@vger.kernel.org>; Wed, 09 Dec 2026 22:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796885362; cv=none;
        d=google.com; s=arc-20260327;
        b=EJozQ/h7hPogAzeGQn3QDoR7/oQgZIDtRQAI4PAlpGBXft7dz4nK8tSTyykiQB+aFg
         Z5ts6ZsbBreAl3RH8UsI80vIONkwZZkSuBHF0yfTngFzqgUMUWVjiNJBI3BhRgloDQUU
         wkZtMiC8xxa5/jJjdARliTOtyl0KA70uW0ffe5mHvarrc1VGRvoj31UKO57pQD2/ilXC
         asl/5l2O8rx1l/V0IRxnO1uNMJ1OeUPofpoZFHu99khoU1VsPkytN3y24X8kNFKQOSGq
         UrvvsVZT6P+FPYW9tINanuuRVHFHKb6Lqua8w6J/mntQzn4P2b5FqsuQFPJfAk2N1FCf
         YXcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        fh=3B8ebOWGcUrVSbBShrj6ADBJd6Po4C/LdFo/PgPwD+w=;
        b=sA/AmRdAeIaGHnUx7lnuyK+1cNYWt0XEOr0UHC7PahIYsxFg6K7COCQkpt5RFS11Sl
         5W3JfmN7E/4ut/fOt3UdxofBl9AhCVNZv44e5lyWGGllvxTMbQmMzeDClpkSmiRpVluF
         OEno6b2RgSyRa37dyW5uQEKUj53HyoVLe1ZjjL/E4NIMAtWjQJiFi3sV1dzP5M8M1++l
         t8d8g7lzOPZL/rarTlG9Bgm0SMOzg6+etuyYezTTJnc1HMssm0NKA30w/aa2cBhCHtEl
         vs8p+MNmji7UOp67TIX+GDRtfgZO9ynraLLkmlEpHBPW4rSdl7j1y61TjtMq/H6IcZtO
         p+sQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796885362; x=1797490162; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        b=CTxfQ9dv43WwzqtDW/AXnN/eXunL28JzzfYO21bcbzZFGzA5tMczS3Pwoxv0Hdy+gH
         aNouCD+Q1rbL4BoeOuJyp94/5tyxfPMyelwSFVrRxVF2MEtN+GlibxhsNFf9PQFyPFBE
         mHbaPzpTJ/c7IKXFeJuMYFzHF/nA9m5M6U+SJVfmQNuDMp4oVRp+7nb/Qqe73r1r0kVR
         U+knpxHbx+Q64YE9w7jV6ZVUngy0zhA8X7aCObfOa2p+/w6WjTxQzlOHBOFKjIpypGze
         0EuLdn2Jum6AWJkKF84lfCA0YtbsX78qPiHz+8gxucqrHa3hBs8zTex2IGp54mxbSZlc
         rfog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885362; x=1797490162;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        b=kBtxGQ2D1gq1RQTR2LoohPawFpePsJRQVGp1f2ZH3LvuPMoUTO990HivPaGuZQDRKq
         vabUoXT9KrRwWhV2U00/au4YYsRgJwksICIRjVXUibcNVMrUpbzxNBXra5WW+UmUOMfC
         TfHEdEfTyCwDJZCyemzU8uvNQCAk5zWTQHbLdtagimBMqQ7GXJ3fI87hKtpDtPASzqX/
         43EtCNGtjiuSb+lVOydsRC7URKe/fUsX7vIodmtz4/yQuXqdz1HHhqyrSBvBOmBq1Lo9
         jp4pv1+9AX+fYYa4FaLBkp8k921tK/Tnf+pwCuNK096maZulk7SZwg7KzTi/0cyzsPF0
         dWMg==
X-Gm-Message-State: AB4q+uHY4rHeDKb+yO+ugOq6D/EXyQRKhQSEOEL9yqDNYsL5eE9Wi9lk
	dfah0DChE8hy84fMt1T6F8nROvxqKh/wRjfVYVX+762QkoUmeY3xKhJ4LUjtASYO/vgtg5HHmfL
	sxATLQASS4pg7EFKMzBcIWD4brjaawxoLr/kC7HXz
X-Gm-Gg: AZFdTZfWyNxSS2iEIQoRqK3EQ2b9dl9EnNpoC3pYYZPKX3nKfGO4kqipcjLsfTp7XVq
	WIUHQauMZVg3F4Ol9d1vADXmbU0UwrbfxJbqXSu9v0VTIE+k120N8FuR1niZQtxIcWd8qqYngzY
	WYZGJIGIxOgH/DtlYRqiLpZdclZT1fbiTc9s7pFtuWmlRdtCwdrfgI2TjW7W6LZcsZkKqFVL5Bb
	WwHrzA6HIqnzukWY2q4XxMcjLx4vvI+mvTJ1S/qjED6oSVvJcReiIMzreWhnZxrsFskws/MbrZj
	ZoWhGncvaA1ES/oghTrGKYZ+VA6KCt3wMd+ppCtxvifNJlM6Dej8bVkG5TgEqhn+/yRvRjn0YnK
	i65l/IEkuum23DEfYPx8onSwJ7PaDGcL3t6XN9hALek33JsRQVzPw6cnj/5Xqm86prfzxcRgs3r
	cy0X56qaaRfkSLSDgEnf6QERM+29GOjC71I8OdElyOiXclsSdPIiVum7ORP+R5aiUypVy6HNvx5
	7g=
X-Received: by 2002:a05:6402:2788:b0:6bb:db98:d973 with SMTP id
 4fb4d7f45d1cf-6be65e16e77mr3303822a12.22.1796885362343; Wed, 09 Dec 2026
 22:49:22 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-ath10k-series-v1-send-v2-0-839018ad2a94@nagashi.ma>
In-Reply-To: <20261209-ath10k-series-v1-send-v2-0-839018ad2a94@nagashi.ma>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Thu, 10 Dec 2026 15:48:54 +0900
X-Gm-Features: Aa3M54q0cRUKWqdnLXaUVLRB23b513BojLrkzyx_rokIf29WbFiC2qQKLIqPHWo
Message-ID: <CACB3TCJDp1N9ZV20go_2LpJmmJ9FHbGRgAPw-kixC3GrpCY6nQ@mail.gmail.com>
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath10k: WCN3990 station fixes for
 failed connections
To: Jeff Johnson <jjohnson@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	James Prestwood <prestwoj@gmail.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Tawheed Makhdoomi <_@tawheed.cc>, Michael Auer <mick@yoxcu.de>, Fabricio Akio <fabricioakio@gmail.com>, 
	Orel Fichman <orelmz@gmail.com>
Content-Type: text/plain; charset="UTF-8"

In the cover letter I wrote:
> v2 has not run on a device: it is rebased on current ath-next and only
> build-tested.

v2 has now run on a comma four (10 December). I saw no regression.
The run did not reach patch 1's path, and it does not show patch 2's
effect on the ~20 s hold. Details below.

Setup:
- Kernel: vamOS LD-7.2 (7.2.0-vamos-7626c37), that is Linux v7.2
  (8d3ae59288f1) plus the 29 patches in vamOS's kernel/patches. Three
  of them touch ath10k: the MAC address, in-order rx A-MSDU and
  SET_KEY wait patches named in the cover letter. On top, backported
  to 7.2: ath-next 0517d60096ee, then v2 1/2 and 2/2, all three
  without fuzz. CONFIG_ATH10K_DEBUG and CONFIG_ATH10K_DEBUGFS on,
  debug_mask 0x12. v1 1/3 (PMF peer flag) is not in it.
- For comparison, the released LD-7.2 kernel the same day: the same
  base and patches, without 0517d60096ee, v2 and the debug options.
- comma four (SDM845, WCN3990 hw1.0) with its own board data and its
  own wlanmdsp (WLAN.HL.2.0.c10-00459), and the stock hw1.0
  firmware-5.bin. Where noted, the same file with mfp-support (md5sum
  7218bcced78fedb354472ea6c6510539), loaded by unbind/bind.
- AP: WPA3 only (SAE, MFP required), 5 GHz (channel 44 when checked
  earlier that day). The WPA2 runs used a WPA2-PSK network.
- The v2 boot started with country JP. After the first unbind/bind the
  global country was 98 ("iw reg set JP" did not change it). On the
  released kernel that morning, WPA2 throughput was 239-256 Mbit/s
  both with JP and with 98.

Results on v2:
- Reconnect loop (connect, ping, disconnect), time for "nmcli con up"
  to return: SAE 100 of 100, mean 4644 ms (1890-10420); WPA2 50 of
  50, mean 1917 ms (750-4570).
- Wrong SAE password (time until "nmcli con up" failed), and link
  taken down for 1 s during authentication (time of the next
  connect). One run each, v2 vs the released kernel:
    stock firmware-5.bin:  25.82 vs 25.93 s;  6.12 vs 6.23 s
    with mfp-support:      25.60 vs 25.37 s;  4.85 vs 4.85 s
- WARNING, call trace, "firmware crashed", hw restart and invalid
  msdu_id: all 0 after the loop. WARNING, call trace and "firmware
  crashed" were also 0 at the earlier checks (after boot, after the
  wrong-password and link-down runs).
- 0517d60096ee: in all 180 disassociations, a "set param 45" (TXBF)
  line came before WMI_VDEV_DOWN. One disconnect traced by hand: set
  param 45 value 0x0, vdev down, vdev stop.
- Patch 2: "down (never up)" was logged 10 times, with no "firmware
  crashed" in the boot.
- Patch 1: "skip down (not up)" was logged 0 times. That path runs
  only when mac80211 replays the station state on a hardware restart
  with a connection attempt pending. No restart happened.

What this does not show: the ~20 s Auth hold that patch 2 targets did
not appear on this AP, on either kernel. The runs above set a cloned
MAC, so NetworkManager re-creates the vdev on each connect; they are a
regression check only. A test that keeps the vdev (connect,
disconnect, start a reconnect, stop it after 6 s, then reconnect at
once and time it) gave few valid runs, because the attempt meant to
fail often connected: 3 of 8 on v2 (2.26-2.29 s) and 1 of 8 on the
released kernel (2.31 s), none with a hold. On v2 "down (never up)"
did not increase during this test. So I have no before/after numbers
for patch 2 yet.

I worked this out with Claude (AI), and AI helped me write the English.
I did the device tests myself.

Thanks,
Shunsuke Nagashima
