Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.10.52.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930049;
	b=0ntmf0v0K65aCVW1IH/NQsaMXQNchhTfapz6QSqOIUfQe/vbCxW35TKhOCSUJdS68KB5
	 65DkT//b93AbtU0liic4vIrzS0Mxr/cRDGq0TH49ngthPmPKz7L+bFPxzfSLHBMbSI2TN
	 IJg7IzycxgKEfuRMLAY1WQE0hGlycby/oRTZZ69qk76PvpPJFTVdWwAB8TeA8gdjrGT/c
	 Y9sGkj+WM6Di71uGAG3mhp2X+1jnfa16dLDRiIKSZvqNwjQcJnaIWnUZ7WC6/Q3RqrPSs
	 4PSgBGWhesMgIA4ZtnKtAV+VXb9O7nPylhlGyuDR6tIhHW6C2QZC8TNrdpDfvvVvLqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930049;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Originating-IP:X-ClientProxiedBy;
	bh=nEik80oesVMd4G3hJ75mvsyPP1us6QwXhggba/kKKwU=;
	b=RUQPiMSmNelgFsnQ9AGpL0DqLEgVQLeAVLPClyjKEyeWfqCT2EqyRov8ePR+ahGhWvrv
	 7JoJap8rrTx8Xpc4vH4q29xyUL7TnDAIB3umWEHcvFZn4f25cw9pO9vEk9G0SUr3Onrfx
	 b65pB7XoIHe57y3uHTl5yhBmA+or+uJQkXpjP1NQBUhTUse2QbFqrvh07fYMkFo82x9Ne
	 pwLz8UHfPF+pNPLsrc3fS0mMOm6uKe3A4fw2V7cltM7y2AsZwbreZXWRJRDIFGhp0x665
	 vpux9K/u1+BB86jSh/ZD1aNKqRe4M/rSqdERn+jhvSB+bIkV1ZWwI92rp6PKQQreclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=plvb1I6Y;
	arc=none smtp.remote-ip=217.10.52.204
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B744B606A31A
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 09:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B744B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=plvb1I6Y
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797930048; x=1829466048;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=nxvktDtccB87iAXs6Mz2oOId0o37drMmUzsWfeuwxFo=;
  b=plvb1I6Y8HgGQ2AFXgqalImr8pbs0Z61rSFjOsQu0ecMb0rkZrtfUYNj
   xMVfawlZDi0ulIQzQPHD5zDwJKOnzxKP4bup9lsDMMsgvuvhuB7n4S9h0
   WPuPBOERPZNjvfsy1xsYwvl0h3ROz7vthnBtd4GajO/hxEVpj3uGswbV8
   A=;
X-CSE-ConnectionGUID: OH0FcKMhRiySv7CzFb9yGw==
X-CSE-MsgGUID: tXx6DqwaT0+L77HmhcBZRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="123351312"
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="123351312"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE822.infineon.com) ([172.23.29.53])
  by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 10:00:40 +0100
Received: from MUCSE809.infineon.com (172.23.29.35) by MUCSE822.infineon.com
 (172.23.29.53) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 10:00:39 +0100
Received: from ISCN5CG5251XQT.infineon.com (10.161.6.196) by
 MUCSE809.infineon.com (172.23.29.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:00:38 +0100
Date: Tue, 22 Dec 2026 17:00:31 +0800
From: HungTsung Huang <Jason.Huang2@infineon.com>
To: Arend van Spriel <arend.vanspriel@broadcom.com>
CC: Johannes Berg <johannes@sipsolutions.net>,
	<linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>,
	<wlan-kernel-dev-list@infineon.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add CYW54591 SDIO support
Message-ID: <20261222090031.GA1506998@ISCN5CG5251XQT.infineon.com>
References: <20261209071033.3750004-1-Jason.Huang2@infineon.com>
 <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216105906.1855007-1-arend.vanspriel@broadcom.com>
X-ClientProxiedBy: MUCSE802.infineon.com (172.23.29.28) To
 MUCSE809.infineon.com (172.23.29.35)

On Wed, Dec 16, 2026 at 11:59:06AM +0100, Arend van Spriel wrote:
> Caution: This e-mail originated outside Infineon Technologies. Please be cautious when sharing information or opening attachments especially from unknown senders. Refer to our intranet guide<https://intranet-content.infineon.com/explore/aboutinfineon/rules/informationsecurity/ug/SocialEngineering/Pages/SocialEngineeringElements_en.aspx> to help you identify Phishing email.
> 
Hi Arend,
> 
> 
> The change renames the existing 89359 identifier to 89459; please
> explain that correction in the commit message.

I checked with the team, but we could not establish the reason for the original rename.
We will retain the existing  89359  identifier in v2, as the rename is not required to
add CYW54590/CYW54591/CYW54594 SDIO support.

> Checkpatch also reports that Ting-Ying Li's in-body From address uses
> cypress.com while the Signed-off-by uses infineon.com. Please make those
> consistent on a resend.

Will also make Ting-Ying Li's From and Signed-off-by addresses consistent in v2.
Thanks for the review.

Regards,
Jason
