Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479719;
	b=GfLXnNlm8MYfDVmDbmWTFRfuQ0Pwve/yEAa1lisYaz3WFh01KXvFux8pDDRI3EiFi33z
	 Nd8Wu4DPEBjAxFDdF4vZppf5yZn3sBn9xdWLuTbKKyZLgkmTaH7fsfsISkbdtfP4lc+Kd
	 pW/+zuqIncVQe0KPCcV23MePxyqvh6AFHeH5Cj7DYBdvQpuiNS1fFe6GOaPDAEjMxAsKm
	 Edp3ho0lDCaIWwQQF0aQd7EeDyX/ZXVPgzeOhuM/6W0DbPu+tRAxk6fbVocQKWxOePUFz
	 TkenKwiAmP+IO8m39SVcn1vT7xd+aQMKrWnmNOKYn4Pa+MzfXW8pGeR+k4k8Ge1omGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479719;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=15OJndob2+hxEyQ/8EVNhUEZUSDrT5oHOC6Uj1pZK28=;
	b=o5kaL6uDN50WL0vyq4OjyA0iRmXYhgoVZ0i5L282UW31dX2GvfO/08z4iqGssWpwXOnK
	 x6YAA23QA0SRAtaWWqgYNzHv8qr5WLQDh6Aj6/82O51eNfGlRaY/5MLJiXCSNpR4rS1Td
	 CKTHCPtPmc1diSh8fjVRnwNAP1Icdhh5TRb6R3ajQ4SFzKYFSkqihbuap3eS7BQ5Jt2nW
	 GF+s++S3UO6ZmSBFsJ/du7svShu8sixhdo4OHls6zQYGXsCjaI4z/tUrz4Zm1OqBVLacU
	 neXq15vBeTN8Qb+W1wI1c2pwQ+6YeJN+wqeFJzS/sL6DrqiI/GVWsOvoyrwsTW3GW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Yl90Du+6;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA275606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Yl90Du+6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=15OJndob2+hxEyQ/8EVNhUEZUSDrT5oHOC6Uj1pZK28=;
	t=1798479718; x=1799689318; b=Yl90Du+6ndrr2xg0LnRAgdOlUzcz2ridTa3pJuxDRe4uvN3
	oId7HC++/oy7243XP0meqZJEfoCe9+lFev7c3rHMQll3m46NSNQoFAvocUUX+mk7/TEXRHuR1JPX/
	qJhOhYTrTRUqPGXZGxvmSNkUHcm6aS3cX4UwME77xCARtbez2QNGViHSnHwWarLwSPIepz3jfRsz2
	71vWFbyHW2mtaYKTZGMObcQPacL4+VJN/RFhYZQuKKFNGwskZFKr7WHcymeZN+97owDz4I1+Pz3pn
	XEK6zYhPBQo9J0aw1vFnHi9iC1ELp2Q47RXyEcqpHi5i4i6N22gJrLYe8Fbp98sg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiEjL-0000000DUgy-3Ukv;
	Mon, 28 Dec 2026 18:41:56 +0100
Message-ID: <4c9305fbe49fdb6d60951fd2446b1e100feb4e89.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: mac80211: don't drop BIP-protected group
 mgmt frames without MFP
From: Johannes Berg <johannes@sipsolutions.net>
To: Harrison Mclean <h.mclean@westnet.com.au>
Cc: linux-wireless@vger.kernel.org
Date: Mon, 28 Dec 2026 18:41:55 +0100
In-Reply-To: <20261225073137.8970-1-h.mclean@westnet.com.au>
References: <20261225073137.8970-1-h.mclean@westnet.com.au>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Fri, 2026-12-25 at 15:31 +0800, Harrison Mclean wrote:
> A station that has not negotiated management frame protection with its
> AP holds no IGTK. ieee80211_rx_h_decrypt() still looks up a BIP key for
> every group addressed robust management frame that carries an MMIE, and
> drops the frame when there is none.
>=20
> IEEE Std 802.11-2012, 11.5.16 requires the opposite: a STA with
> dot11RSNAProtectedManagementFramesActivated equal to false "shall ignore
> the protection on received group addressed robust management frames".
> An AP that uses PMF protects these frames with BIP for all its stations,
> including those that did not negotiate PMF, as in a WPA2/WPA3
> transition mode BSS. For example, hostapd sends a single BIP-protected
> broadcast Deauthentication (reason 3) when it stops. A WPA2-only
> mac80211 station in such a BSS drops it, and notices that the AP has
> gone only through beacon loss.
>=20
> When no key is found, accept the frame if the transmitter is a station
> with which MFP was not negotiated. Peers with WLAN_STA_MFP set are not
> affected: a station using PMF still discards group addressed robust
> management frames it cannot verify.
>=20
> The issue was found, and this patch and its reproducer written, with an
> AI coding assistant (Claude Opus 5.5 in Claude Code) while testing an
> out-of-tree USB Wi-Fi driver, then reproduced with mac80211_hwsim.
>=20
> Tested with mac80211_hwsim (3 radios) on 6.12.90, where this hunk applies
> unchanged, with hostapd and wpa_supplicant 2.10. The AP stops, or a
> broadcast Deauthentication with reason 3 spoofed from the BSSID is
> injected from a monitor interface:
>=20
>   case                                        before        after
>   transition AP stops, WPA2-only STA          reason 4 (*)  reason 3
>   WPA2 AP stops, WPA2 STA                     reason 3      reason 3
>   transition AP stops, PMF STA                reason 3      reason 3
>   forged deauth without MMIE, PMF STA         ignored       ignored
>   forged deauth, bad BIP MIC, PMF STA         ignored       ignored
>   forged deauth, bad BIP MIC, WPA2-only STA   ignored       reason 3
>   forged deauth without MMIE, WPA2-only STA   reason 3      reason 3
>=20
>   (*) locally generated, after beacon loss
>=20
> The second-to-last row is the intended change: a station without PMF
> already accepts an unprotected broadcast Deauthentication (last row).

Please write a readable commit message.

pw-bot: cr
