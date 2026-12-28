Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479510;
	b=atES6YIIfm9KzzFC34Ck0zVJuVK34VwiQ1d+ZUXXq8yV2UbbOgvyCEOz5t/Sl4j6glu6
	 cDsUxy3A5lLfJSqQ9Im0uMENxCLfoITWP98h2fmFo3w3+oUULsyWLvMh460Dfi997RLhs
	 5fZX8GBix3qGmabarP/iipx+ac6tIv8YMGAwjpVj2jHP9Vt36Y7MgCuu/J5O7oVou+lt0
	 wsuMX24QnknyDglBfwZTfzeD5nVK5oksUeUy8TG1z0hv6faPXaybLI/znFefFcu5gmOkW
	 9h/sIM+ixFtiTc7eVleCWvStaEFjzMx5YWWp7Yjl0YsLrjcdBnlX3n8m579Rp63ZzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479510;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=NMUyfaRklVR1o1J99DxY0Qx/qc6MB7gJko+VugR72kI=;
	b=ijpA3iPvE+Wa2nr7omALYIhPsTIlTWXI42K+eQzIJrjghvvwTM/7QZ9UGn+e4ukcoVeq
	 jJDSRoM1mwt3PgH4Y03S0/w6qw8yVMtAPyYaTgEuoXNXqnNzTEn+SdCgjVSbe2HClFgte
	 xQSJcTzPjDfdKfKhg0zvZVEdvthCJE3zenkH2zSaVFBIf3RPwd1eEGRzbZkCiGzwxm1/1
	 FHepInImhKEVpSZKkLcmgxNBDPZvjUQzz+ieFwg9AAOkzbsfxymUFg93avveRch7+ZDvi
	 9Gko4HDXjbLCKLsFB6X2aLzg9PklLuidz9A9YnfcvB0LEpPYb0Ho7FDZ1XNW2a+W+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=fOKehPmj;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BA7606A685
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=fOKehPmj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=NMUyfaRklVR1o1J99DxY0Qx/qc6MB7gJko+VugR72kI=;
	t=1798479509; x=1799689109; b=fOKehPmjJbqUA3t3IJ70tiMzpDWvOVgAWRdh3TR3RxGj041
	8JjRdH1xTQc4Zvh4mlSnrFVAJWzljJOPgqeuacII0fCNnHBjLIsQkqldX+1S07Kh8tTk4w/39NhZD
	4ln10G5e7pKzwCdWnb+qrp7oKRBOiwJZPyr1ox8azZlWic55dHjebyKnn46Ggb4lJEbWuI3Y7bMxF
	JonX2SMeuipxcJU7wg8Qw2SxOeoxqKBqGczUxVUpNri1BBpo+vhQMZ71cDXXCF+fzYIeL99i0rc9W
	uerOBLzEDZdw5dMMinkfImRohIhl+7VgFCdkvxMvr7CYg7Rwcd+WNRzcjTRgc2zg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiEfx-0000000DUHN-0M8P;
	Mon, 28 Dec 2026 18:38:25 +0100
Message-ID: <0604722e08795bc98c0c220204ba49332c53e45c.camel@sipsolutions.net>
Subject: Re: [PATCH wireless v2] wifi: mac80211: apply ap_isolate to AP_VLAN
 stations
From: Johannes Berg <johannes@sipsolutions.net>
To: Christopher Hill <ch6574@gmail.com>
Cc: linux-wireless@vger.kernel.org, Miroslav =?ISO-8859-1?Q?R=FDzek?=
	 <miroslav.ryzek@gmail.com>
Date: Mon, 28 Dec 2026 18:38:24 +0100
In-Reply-To: <20261202140941.16134-1-ch6574@gmail.com>
References: <20261202140941.16134-1-ch6574@gmail.com>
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

On Wed, 2026-12-02 at 09:09 -0500, Christopher Hill wrote:
> ap_isolate is set via nl80211 SET_BSS, which is only accepted on AP and
> P2P GO interfaces, so ieee80211_change_bss() sets
> IEEE80211_SDATA_DONT_BRIDGE_PACKETS on the AP sdata only. AP_VLAN
> interfaces never get it, but the intra-BSS forwarding decisions in
> ieee80211_deliver_skb() and ieee80211_check_fast_rx() test the flag on
> the station's own sdata, which is the AP_VLAN for stations assigned to a
> VLAN (e.g. hostapd dynamic_vlan). As a result, mac80211 keeps forwarding
> frames between stations of the same AP_VLAN although ap_isolate is
> enabled, and client isolation is silently ineffective for them.
>=20
> Copy the flag from the AP to an AP_VLAN when the AP_VLAN is opened, like
> the control port settings, and apply a change of ap_isolate to the open
> AP_VLANs of the AP as well. ieee80211_check_fast_rx_iface() already
> re-evaluates the fast-rx state of the AP_VLAN stations afterwards. An
> AP_VLAN that is not open takes the current value when it is opened.
>=20
> Fixes: 7b7b5e56d7bd ("mac80211: implement ap isolation support")
> Closes: https://lore.kernel.org/linux-wireless/20E87267-920A-4FD9-9443-05=
0AE7676E45@gmail.com/
> Signed-off-by: Christopher Hill <ch6574@gmail.com>
>=20

Doesn't apply on wireless-next, and I'm not taking a conflict for such
an old bug.

pw-bot: cr
