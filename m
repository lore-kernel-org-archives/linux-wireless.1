Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.2.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850722;
	b=xe+qtQ6ta0kdRp7+r7VR0KtUgQ1nEulY1h8s4R69f34oBUWxE9MILHiXv/7rmbkjpipG
	 lX3S/eyZy2FMjJmI+Vx8pap6C7xHsrvgEYx0qONXQzcV3wTwrpLHLsgzMNSu7V2yOUKWt
	 fyaN+k6gwHg+0Ksex4YeM7LYYwv1zu6DrzH8l66oPEkYA6wgftirJr9sIa1a8UOCKrIDw
	 kgRsFGJSWFkzN3XlZT9Cl2sIZg9QSMFe6+FsHnOQBgTG17QuFC4GfNXyrfDxtVrC/cf1A
	 +/kNe9UkCQV6iL7Kcu1oRulhSPOM+5h7bDprsskaG9fsT3VhUauTHlXI9a9RJz5kaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850722;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:User-Agent:
	 MIME-Version:X-Virus-Scanned;
	bh=j2RIjzvdXpgrk7gEV2ZODsewqPG/MHhMK7qU82hHCto=;
	b=rs+9N10bdA3UC40HpIP1rEfGyGYvhUOVTRJdl4tTC3umuUSv/fZIOrSX9r5j/fxEdQAe
	 6CXW1iatbMSZv8o3Cns62wgGoGuAr8wrQjdH1f/b9QSrhoGxRr3buyEU5YEUsm2WH7HZI
	 /ylm+GTFegRXiB5j5uyXEjLYDE8Rgb/qMIU3gCjglucXu6zN0EQfzro0pxMyiG5CBzf9O
	 ap44BTH2RLCRYeMdjxceywS3vVZwIE/Q83Z1UBZVWEkziW9muizHodwNCLNXNhZPjmO8r
	 LdPk05SK2i+TtdMH3pWEzPyEabC7gjBlXsBpngzJyuslx7DIC51UXecF0DESxzOPJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jxself.org;
	spf=pass smtp.mailfrom=jxself.org;
	dkim=pass header.d=jxself.org header.i=@jxself.org header.a=rsa-sha256 header.s=default2501 header.b=KyzIIneD;
	arc=none smtp.remote-ip=188.40.2.6
Received: from www186.your-server.de (www186.your-server.de [188.40.2.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55763606A683
	for <linux-wireless@vger.kernel.org>; Sat,  2 Jan 2027 00:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55763606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jxself.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jxself.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jxself.org header.i=@jxself.org header.a=rsa-sha256 header.s=default2501 header.b=KyzIIneD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jxself.org;
	s=default2501; h=MIME-Version:Content-Type:References:In-Reply-To:Date:Cc:To:
	From:Subject:Message-ID:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description; bh=j2RIjzvdXpgrk7gEV2ZODsewqPG/MHhMK7qU82hHCto=; b=KyzII
	neDxTkC8iORSmZBvl0xIb1UrpQ46D0wT8HTKO530kSSf5l6kTY9gOBN9zXt2ooK+Ldbr8VdKJxUqj
	f7/U/lYLQSWrZ0lWPurA0/5XOCyGcCBQwCyCgfxukMg+z3kjm0jfFomZYKe1vbs+xBZtN+iBg7/Gw
	FBneEo1nF61FADLBaqivVWIG+phk9wUzjLv/P2z5RD493WuPqOHVMKfAIFNQ7g8yLvYZijzsYEFor
	C8xlGsafpgi8RH5i69g6uWhK8AMtQVEGtqlRyXOqYnxQlcsbunZfZYwUObQv10UNRprrG2mBNlYY6
	UwCAJEzZSwpsxGn1zprK57kddrXsA==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www186.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <j@jxself.org>)
	id 1xjnF7-0008Oi-0c;
	Sat, 02 Jan 2027 01:45:08 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <j@jxself.org>)
	id 1xjnF5-00047n-36;
	Sat, 02 Jan 2027 01:45:07 +0100
Message-ID: <d0ff744ffb87098df0613c9fd937f856c755aa72.camel@jxself.org>
Subject: Re: [PATCH wireless-next 2/2] wifi: mac80211: mark a stopped TXQ
 for waking under the queue lock
From: Jason Self <j@jxself.org>
To: Nick Hainke <nick.hainke@posteo.de>, Johannes Berg
	 <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, Alexander Wetzel
 <Alexander@wetzel-home.de>,  Manikanta Pubbisetty
 <manikanta.pubbisetty@oss.qualcomm.com>, Felix Fietkau <nbd@nbd.name>, Toke
 =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?= <toke@toke.dk>
Date: Fri, 01 Jan 2027 16:45:04 -0800
In-Reply-To: <20270101123354.162922-3-nick.hainke@posteo.de>
References: <20270101123354.162922-1-nick.hainke@posteo.de>
	 <20270101123354.162922-3-nick.hainke@posteo.de>
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-FQaCyv0q+lD0QeNSBlbz"
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Virus-Scanned: Clear (ClamAV 1.4.7/28228/Fri Jan  1 07:25:12 2027)


--=-FQaCyv0q+lD0QeNSBlbz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I tested this together with my patch "wifi: mac80211: wake TXQs of all
ACs with fewer HW queues" in mac80211_hwsim (wireless main
08d0d57c8b4e; your patch ported by hand from wireless-next; your patch
2 not tested). Two hwsim radios in IBSS, a software scan, and a frame
queued 0.2 s into the scan, 10 runs per case:

5 HW queues: without your patch a broadcast ARP request stayed in the
vif TXQ after the wake, 10/10; with it, 0/10.

1 HW queue: the broadcast stayed queued 10/10 with neither patch, with
only yours, and with only mine; 0/10 with both. Unicast ping (station
TXQ) was stuck 5/10 unpatched and 4/10 with only yours; 0/10 with mine.

So on single-queue hardware both fixes seem to be needed.

Tested-by: Jason Self j@jxself.org

--=-FQaCyv0q+lD0QeNSBlbz
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEE9hGpCP+hZcaZWE7UnQ2zG1RaMZgFAms4SJAbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEJ0NsxtUWjGYmOgP/1jttaRkZY2ZyJufm+Jb
xaj08kXkRDhxRdf63eGATXCyE878V3JYSeSAQ8ZoDQvrhbw/D5Izvbsf1RZz+OQz
0K4/K9FJJDpwZzzOu1ujI+PpGaeufO0iRhkvIqCiex9GQCzZNRW2du70eWAMMZff
pPUGNrrikt+HR8iw/jCQ6kb8i/PH5A4EXRNdQsWhc+Z6moSf+vvUW+ht2UJAlr8S
S9AktlBcWlxMKMhPLrtBs+hIyldyU46iAd6PFUt32ZH2B7Q7ljQEtZ3W616GTOsC
0IemvtyX5g6mHK865ORTJGhltYrKFp3rnMdvOflCGdk4lkIwnlFoI7bywWZ1K4S9
fU3llDCPV9UIEfmxxxRamAHPINX+co7ajZu40WHYKwEcP7WEf8ysoIOFid+YEjSB
47fBs5/s19V7mqvoTPfblbwMfZKpL17N2o75JKnatsM4w7vGMppWP07PPyOeCMEq
j0m/bsKRg0xpkOEcD6cz7IdQS3ocA9IYJw2xTsi7vCezC4WvdGkQEmQcwbtU5Nu4
SB089LeWhkzIPjmoh85LGLEsFPLEmoKK1gwtBtHiCHNtzSzGmkT5DaRflyt9Bsw5
cm9bXRyDOFS5eaiQAjAv7C99x63lLA1TS6M4NNN3aWB6O5J02o7HZ7qeVAqIKwzt
mlA6sipG+iBucy3iZYRYxDqZ
=nSyJ
-----END PGP SIGNATURE-----

--=-FQaCyv0q+lD0QeNSBlbz--
