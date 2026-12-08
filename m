Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754275;
	b=d6J/6wNuinpOpqogIXYuWX5Z8w3c0XWmyhw4t7uiz0RdzTNeiYOWSl03qSTL3gRfH5B6
	 Kl2jLcwKh6vby6POHjrOH1/QtXMfMcaIHcksYbH+Wr4tbt11B08VwdWlpaBLKCVQAFqGM
	 1ja/pqnDo+6dSuE/rrBknv9uob8ECW4NLBRpiqAozhFKZdxegvCund3dk3U1MCXCi3djA
	 cK2qGD4SopCmms0FCTpJ4u2gkxQWabnZ3tN1/RAlkcz9fRu95c4NeLDZ0vjcjRPq2u/Y/
	 /LfoXm7wEKlIO29PI72L9S4WqMCnh85UoE8diA22IwsE5xCSwX8oio/MRVKc31E7aOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IolwSAkflXalb7rW/hLQ/gjz8lppR3hFCpZ2Q20UQNg=;
	b=B7qVSm2sWXd4/G14H98qXXNzpWOpcrYUOjjKukZsZ6SIga4/ND7h3iLSiXeT/uQr+d2W
	 ZwPafHGcJuo2S+8ZMFUPjvWASRTXnGmjCXHEh8uNzFBMycO48bvOHwsCjCuhGDEFticSM
	 3sH/A0EjqTmPlGYm4Z9M8d77ntSOjYLKBbwQx1SuTxGB/zGc6n7IoDpluPts/NKrlhyvc
	 ASZ71oLIVrpTgJyEhS4xj7e1j3Bo/z7vYRaQhSMJiF4XiXl6oC/CbcHTavHORYnkImBpN
	 aB5i6jksf2NrzH8NoP3oiqAIEcKjsp2mRVKyVfRjbeC3zpUJRozQLqPgrriRMXFas9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hhSeczM/";
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD456606A334
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 18:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD456606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhSeczM/
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so122722e87.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 10:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754273; x=1797359073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IolwSAkflXalb7rW/hLQ/gjz8lppR3hFCpZ2Q20UQNg=;
        b=hhSeczM/JQ0gHXweA/sOoGN8Z2kC3kgD/5UpjRo9Z/BgQpvE8lCBXm3C3DOeLKmwmq
         m5uZOhXw028MpH5+xjJ3ye55CzGpyY/u4n0LWEb1ISIY1wTBK78DJYSo0UuYCmSIADM/
         emORKUOoDAkU9Kj5STuJvfHs8MbXXkuGS+SFSvDRqfe6LqniIpB5IhEDmGAsxVYZwxAt
         cdrjwVu91USIpWAFWWAyKOX0NyC8T2bPMR0DdJ/tQuf0U2SUDS3jvFGNuch37DNE7N+e
         yKomjeGBQ2VDUlrfSOexGirYSrl+o8xuYWjJ7TyaQV/u4ilkwbq9Zah73jBImcZCn7X/
         F4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754273; x=1797359073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IolwSAkflXalb7rW/hLQ/gjz8lppR3hFCpZ2Q20UQNg=;
        b=Lx3yXxACVXppD6+H20RAPbgXVUgrg2+gj9bo34JXQIcplrrrPUoYd/id4F4AcgSdOP
         CnzegvMmun4AW2A4gLazy3EwGICDVX0BqPcp/bljs9M1QIdmgcvBfn5zwvk/tXl8VuZq
         kxrSNyKlhP6G4quptEbB0nntKvCvqYZUtAfb9etuBzzTSlNpy1WWaEYYum2oWt5KjDlm
         MYDmKJieGW6xsPJ/DXnVIKZ2SMqzQBEbWboozZrk+2LuIDG3jfbkZST3iTs2TWPdpf4J
         sQjomOG/n8OWq3Q/N6qO+9zn2ngjzz5UDrHlInIzAMYmXZuTMzROR+P5kdpp4aZCtKCm
         W4tA==
X-Forwarded-Encrypted: i=1; AL+hErFK1uof/cwEtJou8BEBLFWovUmF9Qq7V+q/r3TXgE+t69rwuSLhpJ3DRuiXj2As8QzIhyzFYh09LL+FXaa32w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl5RuUM8Zqgs3pJUNNotS0UolkKuSSDvQfHtysqjs+skygcJ2o
	lyrf8Fsh+9b+Gfmrk/RcDy80Ki+IU69xF/jjS4KFebkeAuOpi69HOUhE
X-Gm-Gg: AZFdTZd7IZgL+MNj75iVfTppY6Ac33Oz4r+dPngBNAv3GpZXDSqDUfos2wehsPO7nlC
	P+nmroF4YbbzJcnKtncnJ/dyXw2mFW3LMJEQejeTJQaqnw6sX/o1CQibGIru3yb4ZGtUjHOmNdA
	JiOMpk+eIOpKJj43gTEeishj2tmkMyv+avNSetzt2Gmiotjo+nqdzMCB6IcsBKii3EyTPkwVH6n
	WbHoalEZTE5k7CFfEyBHjMDi4NdD8LQsO807S5pLnUHa6nF+NquoBZOfY/Z4clTZO+frWSIFIAd
	giUXtrdB3SRfJ8Uq/S8P4giFxUrzMC9ClCaJYEXurSpfdaEv29x+6q0R8mwKIcn6HfpZUALWf04
	dACeGHwT4FteFcegDUnfAJ2+VEaiTabZv1MyXWCHlAPAdblZqKEwnlVOAzDokmcsYN/Pj3S+6g1
	0s5+h24AyjPaT3jFImqQWB+USeGX3CMXbPtkodvLcF0ZEoCruyyC3K1Ey+Sgt4Uh/mI3IU59sEM
	l2J4hJD1UD1X0dg8n3qeu1aSAEOum5NF4XVB0nYWVssCzH3tw0zUBIjV8n9rASdoXyAy6HeJsnE
	i8thWNIlGBUwhhtdDmhJW3xVqJrDa4zBo3esayWJ1RNOsOxxnV4=
X-Received: by 2002:a05:6512:3991:b0:5c3:a326:5e85 with SMTP id 2adb3069b0e04-5c3a8fd5b56mr820605e87.12.1796754272670;
        Tue, 08 Dec 2026 10:24:32 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb1:854b:e39e:e734:26a6:954b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e35sm82856e87.12.2026.12.08.10.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:32 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Felix Fietkau <nbd@nbd.name>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
Date: Tue,  8 Dec 2026 23:54:22 +0530
Message-ID: <20261208182422.724124-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <73bb26c1-dca1-491b-b53c-caa005f9bb71@kernel.org>
References: <73bb26c1-dca1-491b-b53c-caa005f9bb71@kernel.org>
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

On 12/8/2026 9:07 AM, Jeff Johnson wrote:
> The Qualcomm team responsible for mobile connectivity concurs that this is the
> best approach, so I welcome your patch. The router functionality is mainly
> supported by OpenWrt, so cc'ed Felix to see if there are problems with this
> approach from their side.

Thanks, sent:
https://lore.kernel.org/all/20261208181717.710199-1-chaitanya.mgit@gmail.com/

For Felix: only station vdevs that are up are disconnected, so AP and
mesh interfaces are untouched. An ath10k used as a client (e.g. the
uplink of a repeater) now reconnects after a firmware crash instead of
staying associated with no traffic.

One question I expect, so answering it up front: why not just send a
BlockAckReq to move the AP's window? A BAR can only move the
recipient's window forward. mac80211 releases frames up to the BAR's
start sequence number (ieee80211_release_reorder_frames() loops while
head < SSN), and after a restart the new SN 0 sits in the half of the
sequence space that 802.11 treats as "before" the old head, so the BAR
does nothing in exactly the case that stalls. DELBA, or an ADDBA with a
dialog token the AP hasn't seen, would reset the window, but nothing
short of a new pairwise key resets the AP's replay counters, and an
EAPOL-Key request for one would itself go out with the reset PN. So a
reconnect is the one thing that resyncs both.

Thanks,
Chaitanya
