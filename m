Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803849;
	b=VAOTaGJBpfDbtc/X1jZ9IfAtnV0THOh0OuDgWx2QKyF+ZSMDOgAm2Kk/riMKvRFGhNiZ
	 DvNh54o5feQgqfNk5rdJUmVF80MCXVsdyuZ1FgGUqAB5f1xKOj37DaAEqZvt5lAK5AZL2
	 xTVeYxQdbQA91vHCv14/ZxHrSrDByA99wDers+J24nufTwufeoJ+XKseGSxjYvRxro7Dk
	 peJw1XmbJNJtaH+8Z97yTwQUq5msjxXbWjVmhMocZbrPOfQYjxvKGndi9J8QJbzLfUZrH
	 fCiK5psucxlNH2HOQU/xNQKTCESPV+QfeZEZAPsEA2gTjWjstBYfOEXW1Ee9EswoaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803849;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TA5sAvuHod5RUB2ZO4ijs/9k59MdVwljkOvJGxESoow=;
	b=CwcwyMi0dyUpTxYcJybNvtWItBMylpVe/MMxV6Gutm0CAnXAVrs49mIwNtdPMo1PPUSk
	 tvuO2dT5LpMAGjiCv55Bc95ZutowcK1QqKrOQgkS83v7wcO3wPDBCvvAX0bECezqX2mmZ
	 7YIVfedHP6fC07mjFze45iH9Tv2ax41KJxWohFEJnD6G0NHEOIDHvZaaTsbjTjf4uqrwQ
	 NVxTOrhSNEjdBTR8qE6hiUD3OyU+hlQ/8yP625kdqXN6LseScnCuMiZSj3a3gXy0TZarH
	 EMvHiAIzPxF5Mb6sftkzSyHvh9d+QqA4Eq/fqYbEObAAFmJ647wpK2gogM8DffT8GTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cD4wNIaR;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7B7606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 08:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cD4wNIaR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796803846; x=1797063046;
	bh=TA5sAvuHod5RUB2ZO4ijs/9k59MdVwljkOvJGxESoow=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cD4wNIaRsfnvjNhz9HpCBMRf8sljv4GGPr/X3Tf1lzVSN3J4kJD7MnjQxYYDgWUCh
	 FjYKpXjLVnHe2WRbHV94VwQr4t4+ltxeG3KgcQB4eVv+a9kt72sKMxSyY4KdN0bOCz
	 3QtfaQdWhYy4SUHt7F7CHN4OG53Cig2f3UU+K5NptA9rSsVR7FphoIWBYH0j2+Xr91
	 4J0MN//WwxJMQdq7ZfW3YfKX1IYqU5/yD1bLxfkTwe7veOXI9Fx9SfFAE8+edC7mXk
	 ltLY4NyFoVrhm87cKnDBanguPNMnmJ4wVeVZd1M+ZGOmEZ2csxKE3aRxvA05BK8Nbb
	 JK1aLm9c0r1pQ==
Date: Wed, 09 Dec 2026 08:10:40 +0000
To: =?utf-8?Q?Alejandro_C=C3=A9sar_Cosentino?= <aces.cos@gmail.com>
From: Adis Veletanlic <adisveletanlic@proton.me>
Cc: linux-wireless@vger.kernel.org, miriam.rachel.korenblit@intel.com
Subject: Re: [PATCH wireless] wifi: iwlwifi: mvm: fix self-deadlock in WoWLAN key programming (Intel 3160 case)
Message-ID: <4mynu-s1qQSEIp618n7RUlgfeqJuCKI8H9-CS6oayTAvQzn9sUe6HifvLiC6hR7QF5zhEqHQc6ceY8IQC-VI_Mr1b4csUkFedig_4kxIvNc=@proton.me>
In-Reply-To: <CAPQxSbui+QR_yhwCVmCPmKzcGPdVpW0kVasF_QGV7Ac9wfyKXw@mail.gmail.com>
References: <CAPQxSbui+QR_yhwCVmCPmKzcGPdVpW0kVasF_QGV7Ac9wfyKXw@mail.gmail.com>
Feedback-ID: 138116827:user:proton
X-Pm-Message-ID: 876836831a51ad112f21d377b8acdb16bdd73a79
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Hi Alejandro!

Thanks for the detailed report. AFAIK the 3160 should also take that codepa=
th, as its firmware has no unified D3/D0 image.. The deadlock comes from co=
mmit 6ba40cd3a99b and should also be in your 6.12 kernel (it was introduced=
 in 6.8). If you want to confirm before testing the fix then a kernel with =
CONFIG_PROVE_LOCKING=3Dy should report recursive locking on mvm->mutex from=
 iwl_mvm_wowlan_program_keys() when you suspend.

If you can test it, a Tested-by: on the original patch thread would help: h=
ttps://lore.kernel.org/linux-wireless/20260927-main-v1-1-660ffbc9837c@proto=
n.me/


To Miri and Johannes: a second report of this hang on the 3160 might be wor=
th considering for the patch.. Is there something blocking it?

Thanks,
Adis


On Saturday, November 21st, 2026 at 8:44 PM, Alejandro C=C3=A9sar Cosentino=
 <aces.cos@gmail.com> wrote:

> Hello,
>=20
> I am reporting a possibly related case on an Intel Wireless-AC 3160. I
> found the patch "wifi: iwlwifi: mvm: fix self-deadlock in WoWLAN key
> programming" by Adis Veletanlic:
> https://lore.kernel.org/linux-wireless/20260927-main-v1-1-660ffbc9837c@pr=
oton.me/
>=20
> Hardware: Intel Wireless 3160 [8086:08b3] rev 83 in a
> Pegatron/Garbarino A24 laptop (BIOS 208).
> OS/kernel: Debian 13, 6.12.117+deb13-amd64 (Debian package 6.12.117-1).
> Driver/firmware: iwlwifi/iwlmvm, 17.bfb58538.0 3160-17.ucode.
> Wi-Fi: connected to a WPA-PSK network; WoWLAN magic-packet trigger
> enabled for the failing tests.
>=20
> Observed:
> - With WoWLAN enabled, a pm_test=3Ddevices run failed to complete and
> required a forced power cycle.
> - With WoWLAN enabled, a real deep (S3) suspend also hung. The last
> recorded kernel line was "PM: suspend entry (deep)"; the machine did
> not respond to the power button or the scheduled RTC wake and required
> a forced power cycle.
> - With WoWLAN disabled, short and longer deep (S3) suspend/resume
> tests completed, including wake by the power button and RTC.
> - This Debian kernel has CONFIG_DPM_WATCHDOG unset, so I do not have a
> blocked-task stack trace for the failure.
>=20
> The proposed self-deadlock seems consistent with the symptoms, but I
> cannot establish that it is the cause on the 3160, and I have not
> tested the patch on this laptop. Is the 3160's firmware expected to
> take the non-unified D3/D0 key-programming path fixed by this patch?
> Would you recommend another diagnostic before testing it? If
> applicable, please consider including the fix in a released kernel and
> stable backports so it can reach distribution updates.
>=20
> I can provide further logs or perform a controlled test with physical
> recovery available.
>=20
> Best regards,
> Alejandro C=C3=A9sar Cosentino
> 
