Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840129;
	b=5patL+bS8/CoIBRwmQy34c3k8xZnEQnbWa7b+dcDMQy2r7JWzPEWJSMEehleYY+o3y0n
	 MUEJDiYZNbmtlKLsIyxQA91LmK/iIZYjcHCYopmvQejicZR/HNc3zSTAH3MTXRwvVcg1N
	 e1MS4UjWENBg5wHX2wUQvC1VhHaFHTs2BGBfEfJVyzNWCk/f1UV0wJuwr1No1zkwzEn3h
	 qq5VtUNC9J39EsED1NEb6/JVV6BKpZ+wZsWt6I0CLH7PRA0b0U8lWcGF+1hP9lgjT5Loi
	 RY4MD7ctxIA8S36B8Vii2Jdve8CZOd5HxHiZtQNlcGUVNgEMbjgecvHUTbxkyju5tbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840129;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vjY9TZ6qSF/PgMOsCJn+ohnt4R2ai26l2cBVK0ephL4=;
	b=xeMd2lv9xABMDImiiGoxPy+iVVhol4OEwO5EDFHVZkUbD0vRIMax2/T1vqY2IlLCwyVQ
	 1vTs5CgHbDsVOcCmwVuYheI7pkxuJsZkNnFDoTCOy5WNs/BHVig1AwFf5mVWBFLdDqfR0
	 8p77L7CT46AhImZyzfSTIqqxEc3qmqjA+Ur/VKHjszjTfxq8peFJDVobUvVmY7tBibUsF
	 mFxiYbL07MwXUEcPN3ABKuczvrKHH9MhXZRCpKtYzHjZDmC/03um43mchmL1oWa4J1bIW
	 XKzjgEB+0uOwckuMEHJzDcR06Vja/I4W0VKij9LsRzrW/5bOFzTETZacrr9+Xq2n36g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=cNuQU7xM;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0C0606A31A
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 18:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=cNuQU7xM
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BHRc4KadhVrTrnECfCuEqp22NMOxloJ/NbwWPhEPJ9c=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796840126; v=1; x=1797444926;
 b=cNuQU7xMdiLuGzDUcXMdEqcT8skcv7ij0yeWoEKRj2xT4ofMN/uhaLQyzGrb1oIj9edSVMnL
 OfUCKITeiAcD5ixOr41CxxXrXq2BWkKIvffVAzz0UHwxpqBcoSVl+ZtDxS1TdolOwuf6ElHkDWW
 X/ufjMrMMwdWOTYgfXycoe9JDNvvR0oxeDNkTXB5wRKXz7ehekHwdN3VrY4UjU5nzBAVrcoio//
 YNH7kiza6VkDT22Jqf9uDAd/unB0TLyFyLcA+eBVTdWcuHh3y/K2rzpW9E9213QIKePoPsQ+yzr
 I1v8rL2I+HGmEo33Z5v09fEJfqvmqPZPs3tlCb64P6MMA==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc0635ad835ca18f;
	Wed, 09 Dec 2026 18:15:25 +0000
X-Mizu-Trace-ID: dc0635ad835ca18f
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: synicalkid@gmail.com
Cc: =?UTF-8?q?=C3=93scar=20Alfonso=20D=C3=ADaz?= <oscar.alfonso.diaz@gmail.com>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	fjhhz1997@gmail.com,
	brite.airgeddon@gmail.com
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for real chanctx drivers
Date: Wed,  9 Dec 2026 11:15:16 -0700
Message-ID: <20261209181516.18605-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com>
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com> <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com> <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 4 Dec 2026 11:34:28 -0600, synicalkid@gmail.com wrote:
> - Deauth injected from the shared-chanctx monitor VIF, targeted at the
> managed VIF's own MAC: sendp() reports success, no error, 10/10 "sent"
> -- but the witness radio caught 0/10, and the managed VIF never
> dropped its association. Silent failure, not a visible one.

This reproduces here on an AWUS036AXML with Felix's mt76 tree on
7.4-rc2. Either of two series I have with Felix fixes it on its own.

Ten deauths at the station's own address, sent from a monitor on the
same radio. First transmissions heard out of 10, lowest to highest
across four witness radios:

                          stock    [1]    [2]   [1]+[2]
  5 GHz, USB 3.0            0       10     10     10
  5 GHz, USB 2.0            0       10     10     10
  2.4 GHz, USB 3.0        9-10       -      -    8-10
  5 GHz broadcast probe   9-10      10     10     10

Each one that went out was sent 15 times, since nothing acks a frame
addressed to the station itself.

Could you try either series on your setup? Thanks for testing this so
carefully.

[1] https://lore.kernel.org/linux-wireless/20261128194156.112602-1-lucid_duck@justthetip.ca/
    (on top of Aaron's v2, in the same thread)
[2] https://lore.kernel.org/linux-wireless/20261123152154.99634-1-lucid_duck@justthetip.ca/

Devin
