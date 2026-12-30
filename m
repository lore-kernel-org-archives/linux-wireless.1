Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613582;
	b=mmpIYDou6Ix4kekswMhPY2fYXNWOijy13UPrMNwOOW6L6NxzrZlE/27T3kn9xFP2l0su
	 OyAJVqEfS6iXw2l6yiY6EqEHlp+gEFP9NuX5RPI9BPCT+NmLk8tr0SGnn5FMEoXgQ43C8
	 Um11Gcs/pIPB/ArdAWhzpAreA6/bxAk4DwyxyILgtPxaht9q+I8cCrkowELJmEuTQywfG
	 4n4+p2WzfW+rOZNnCaH52q2/dG77m1icXaw/QNguSrp/OA+K9oo9o1xRLf0NDWZLJCiGM
	 rs/4x2NFju/oIbPOOl06bXNYu+dN6qq/iLjvs0D+iPt7VFYnKLolcEdLz9C9/tV+3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:From:Autocrypt:Subject:In-Reply-To:Content-Type;
	bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
	b=G5Vb/BdF4x5rwAG9bX2/7Lw2jaYVQc/ZGBeH4wQJua3hlQP30pelkT6AzjoD0XkbB5Uz
	 IQVSby9Wxybh/F5Q765I0ketIr5OhJj800YE7AfJi1C+zxzim+m2bFLywdqDd9GLANcPz
	 Nnafwrs76PHuu19h5chVzz7f96OcJvvFI0lg3yB0B+VpTGhenU+ocyM85Hs2WhzU7XZGT
	 GqO793QdU50ID30W9jG7E9nk20H9n8XsPhgtAQqKidPxI1vvpK1zC0Kz0d0nctx8lfBqb
	 QBAQgQgTqrNruxJaraAr3wpOISlX7wMlYtn4RFBWSagi85YO2ZawEfTt5ke1l8xo43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hxm1Ddix;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B11606A31F
	for <linux-wireless@vger.kernel.org>; Wed, 30 Dec 2026 06:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hxm1Ddix
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so4528482a91.1
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 22:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613581; x=1799218381; darn=vger.kernel.org;
        h=content-type:in-reply-to:subject:autocrypt:from:content-language
         :references:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
        b=Hxm1DdixqnS0o9UbiRV/uOQDyuJOZHYZgZWPkDfe+BI+OA+N+nlkyeUzNP8qnAFfL5
         zu8CENOl6q4lqYph2JQbZVkgDdvtyINGgmSZjksrhFonXhU0uti5mgcnE8KYYEOzTUmG
         Qwm4qmBioiUVuGX8nd2HTKUbuVF9Vgxre9ROwkUV3bwIQzcztOOD+doPQQJnjD0vtqcC
         loXDRxJgim9saK3ON15/lJvlxIcMUv3qvyNjImJ624Ta6OqP4eYiRdMNiR3ZyUEkBSxx
         gNfDDiGj3JVHXFjOxawde436YvyBJg2+pIlG51DycFiAsozqRNCccB/lsGS5iOCMAnMw
         JI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613581; x=1799218381;
        h=content-type:in-reply-to:subject:autocrypt:from:content-language
         :references:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gAqBPqbvF+FpLKl515bbCanWhvD/z4eNfk0NnMeYGC8=;
        b=CwfofmGeDsrfF2fS3UsUgme6jqHHnP+nKs0IX5THL17gT1gqCWGI7izM3XIVuCzF8a
         hvBv12vimiZtHypYlEcDmwCaU8rKqeDs+CQbY8IfTBYOea0yvmKWsDCFLz1+ClzL+G1b
         lNi6j2DsYEnp2A2WJX1LYl5hBeX9JypHzElMUUdSJv42U4bY9wUUoJ1m8wpHs0M+Ynql
         yxAZ2LsruJjVA1T4TTGxOErWHtgas+YFurViPBigaizxV7lcQNxyjmtSnFoN6Rp5lsjF
         RTjG8q0IGNFQGSp9Vaw5JVKj9GVXfQ7Yo7vy+KWPSiN9WTx0Y0umLTJwz9E4XxQs2n88
         Yy/A==
X-Forwarded-Encrypted: i=1; AL+hErHwNHgAe76We2iDh+pYwRM+FrobDNdSuF+G/Hh9nuYRnvdPhZCAux+fxRIWXWwElDa2VuYZD0MGg9W/pddfeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2iQowYgxtK2aZhm22cbX1WkZn6SaO/CVJOdh5NB5kuVvuy4af
	c/oiR78HGhP95zmCpZEWb+DLZuMZUL5iUNWrgddgiCYONH+mz3a4OFZBA0KS/OhW
X-Gm-Gg: AZFdTZdCFtkjJN8OOMWi5k40nJozsIbc9Y6g1gqmlDAi/J8vTv3nV+fje0F12qKhoc+
	bjCqzXpf8ALaElxAqfqqCHbvENqeVewyayW9L8sjRfgn/n+KhSi45o4h5CZKk7Cu7W9lHCmLXMl
	PTBPlqvuvQrOZiF2eSTVkxMcAmiQkmDuRltbJmj52uD7PLT7W+EN4QArCikIU0+jcXanOnzklQ9
	YnnGh+9lhHKlGtrGN5q8XzYL1D20Tm28TmfKJuNhBH1mLL57BwsnOKXb49F+9YlhH6tKJDZHhpE
	99jYmhe2byFuheGiJn3Qn3xHGPNo5qJErV2g8gFitlRzjCSIOUTOvYhDJMsEAPQU/9my6khgsjf
	O3f36MB3qDR00NuAuccDfMDLTgeyiie8ElKj9RF5SbHgtt8SMThisf78ls5FhZ2WOknuvTXyiS/
	GitDav0Oqr82mbLG1qAHHEd/qwKDI8bNe9SME41EG0eDkuoPU+w9At08xTpNlc6jExlgr7Qo/i9
	eishKfZHyvic4XNYidM2Fgq4tlv8UctDfSFOWGyiP2GhobymJBl49QDfByQR27GjN8hvE/nXNYP
	WBewpdFRkwmIGCD2k1jju/oHRV8QWCHygAUG0g5AFKx4UevCTYM+DBQRfFhYsFgxLTAUUvnsN6/
	uSTZEzKp+lPAN/FBXDb1G0CxqqD4xTENvRKo26c19E7H+FBM=
X-Received: by 2002:a17:90a:eb03:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3bbbb7c28ddmr14680149a91.34.1798613580720;
        Tue, 29 Dec 2026 22:53:00 -0800 (PST)
Received: from ?IPV6:2001:8003:3317:cd00:126f:d9ff:fe1b:e2ef? ([2001:8003:3317:cd00:126f:d9ff:fe1b:e2ef])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm14493382a91.12.2026.12.29.22.52.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 22:53:00 -0800 (PST)
Message-ID: <c3ef3d1e-6ee3-4045-85c2-dde210b39959@gmail.com>
Date: Wed, 30 Dec 2026 17:52:54 +1100
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: Ben van Leeuwen <thepenwing@gmail.com>
Autocrypt: addr=thepenwing@gmail.com; keydata=
 xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp5qWiRcHN
 NEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5nQGdtYWlsLmNvbT7C
 kAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZkAhsDBQsJCAcCBhUKCQgLAgQW
 AgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5OOUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr
 2FY1AQDKnb39pHhwpHHxpxegdFxTklrs1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UB
 BQEBB0DfSboch+/2+T5yAFQ+qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJ
 YSxLWKk/Pc10iKEUIGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxr
 kuADaEb8Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca DQ==
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------TA6Y7ET0dhRYixpMhTtXiVma"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------TA6Y7ET0dhRYixpMhTtXiVma
Content-Type: multipart/mixed; boundary="------------YXa0kp0jpB0xtLvr6l0omhtW";
 protected-headers="v1"; hp="clear"
Message-ID: <c3ef3d1e-6ee3-4045-85c2-dde210b39959@gmail.com>
Date: Wed, 30 Dec 2026 17:52:54 +1100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: pietro.terrizzi@suse.com, ath11k@lists.infradead.org
Cc: linux-firmware@kernel.org, linux-wireless@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>
References: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>
Content-Language: en-US
From: Ben van Leeuwen <thepenwing@gmail.com>
Autocrypt: addr=thepenwing@gmail.com; keydata=
 xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp5qWiRcHN
 NEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5nQGdtYWlsLmNvbT7C
 kAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZkAhsDBQsJCAcCBhUKCQgLAgQW
 AgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5OOUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr
 2FY1AQDKnb39pHhwpHHxpxegdFxTklrs1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UB
 BQEBB0DfSboch+/2+T5yAFQ+qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJ
 YSxLWKk/Pc10iKEUIGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxr
 kuADaEb8Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca DQ==
Subject: Re: [REGRESSION] ath11k: WCN6855 hw2.1 fails MHI power-up (-110) with
 linux-firmware 20261224 on ThinkPad P14s Gen 4
In-Reply-To: <CAKWy_t_ncmork6mB7+-gWauVg1KG8FfrSOTzCjOWMJB-1Wiosw@mail.gmail.com>

--------------YXa0kp0jpB0xtLvr6l0omhtW
Content-Type: multipart/mixed; boundary="------------LuhZNF7CLIreaeXXFN6h6jCn"

--------------LuhZNF7CLIreaeXXFN6h6jCn
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGksDQoNCkknbSBzZWVpbmcgdGhlIHNhbWUgZmFpbHVyZSBvbiBhIFRoaW5rUGFkIFAxNHMg
R2VuIDIgKDIxQTFTMEZRMDAsIEJJT1MgUjFNRVQ2MlcgMS4zMikuIE1pbmUgaXMgaHcyLjAs
IG5vdCBodzIuMS4NCg0KV2ktRmkgaXMgYSBRQ05GQTc2NSBbMTdjYjoxMTAzXSwgc3Vic3lz
dGVtIFsxN2FhOmUwYmVdLCB1c2luZyBhdGgxMWtfcGNpLiBLZXJuZWwgaXMgNy40LjAuDQoN
CldpdGggbGludXgtZmlybXdhcmUgMjAyNjEyMjQgdGhlIHByb2JlIGZhaWxzIHdpdGggbWhp
IC0xMTAgYWJvdXQgMjAgc2Vjb25kcyBhZnRlciBwb3dlci1vbiwgb24gZXZlcnkgY29sZCBi
b290LiBUaGUgZGVjb21wcmVzc2VkIGF0aDExay9XQ042ODU1L2h3Mi4wL2Ftc3MuYmluIGlz
Og0KMzU1N2E3ZGQ4YmM4MDBkZDg0NGYwNmQ3YjI0ZTMxYzA5MWQ5ZDdlYTBlM2JiOTYxNjFh
ZGYwODYyYTc1NWRlMw0KDQpJIHJlcGxhY2VkIG9ubHkgdGhhdCBmaWxlIHdpdGggdGhlIDIw
MjYxMTI0IG9uZSAoMy42NTEwLjQxLCBzaGEyNTYNCmUxMmIyM2RkYzRiOGQyZDJhMTBhNjUx
YTVkNmZkY2QwMGY2MGZjYWU4ODRkMmNmNWRhZDE3NjI3MjExZmNkZmQpLiBFdmVyeXRoaW5n
IGVsc2Ugc3RheWVkIG9uIDIwMjYxMjI0IGFuZCBrZXJuZWwgNy40LjAuIFdpLUZpIGNvbWVz
IHVwIHdpdGggaXQuIFRoZSBsb2cgc2hvd3M6DQoNCiAgIHdjbjY4NTUgaHcyLjANCiAgIGNo
aXBfaWQgMHgyIGNoaXBfZmFtaWx5IDB4YiBib2FyZF9pZCAweGZmIHNvY19pZCAweDQwMGMw
MjAwDQogICBmd19idWlsZF9pZCBXTEFOLkhTUC4xLjEtMDMxMjUtUUNBSFNQU1dQTF9WMV9W
Ml9TSUxJQ09OWl9MSVRFLTMuNjUxMC40MQ0KDQpUaGUgY2hpcF9pZCBhbmQgc29jX2lkIGRp
ZmZlciBmcm9tIHRoZSAweDEyIC8gMHg0MDBjMTIxMSBpbiB0aGUgb3JpZ2luYWwgcmVwb3J0
LCBzbyB0aGlzIG1heSBiZSBhIGRpZmZlcmVudCBjaGlwIHZhcmlhbnQgaGl0dGluZyB0aGUg
c2FtZSBmaWxlLg0KDQpJIGNhbiB0ZXN0IGEgY2FuZGlkYXRlIGZpcm13YXJlIGlmIHRoYXQg
aGVscHMuDQoNCkJlbg0KDQo=
--------------LuhZNF7CLIreaeXXFN6h6jCn
Content-Type: application/pgp-keys; name="OpenPGP_0xA11420689178B907.asc"
Content-Disposition: attachment; filename="OpenPGP_0xA11420689178B907.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

xjMEah/CEhYJKwYBBAHaRw8BAQdA31wZ9RGep/hLVRCtqWSSNj+7/28AAxQJV1Dp
5qWiRcHNNEJlbiB2YW4gTGVldXdlbiAodGhlLXBlbndpbmcpIDx0aGVwZW53aW5n
QGdtYWlsLmNvbT7CkAQTFgoAOBYhBDlJYSxLWKk/Pc10iKEUIGiReLkHBQJq4uZk
AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEKEUIGiReLkHKkcBAL+6nE5O
OUmOD8h/7zUx9X1DBQajB2KzoxCmYPOr2FY1AQDKnb39pHhwpHHxpxegdFxTklrs
1/r6beM2rGG1LKzmD844BGofwhISCisGAQQBl1UBBQEBB0DfSboch+/2+T5yAFQ+
qy+MzijA8boguIusSenVZ0fXVAMBCAfCeAQYFgoAIBYhBDlJYSxLWKk/Pc10iKEU
IGiReLkHBQJqH8ISAhsMAAoJEKEUIGiReLkH7n4BALWmGwDM6Xe/+oxrkuADaEb8
Vg1XOL1Ao/7u1MhLBW1sAQDApRJCoYxxfnSa1tR4VQlHvTOFaF2r9oMaXq28iHca
DQ=3D=3D
=3DjWga
-----END PGP PUBLIC KEY BLOCK-----

--------------LuhZNF7CLIreaeXXFN6h6jCn--

--------------YXa0kp0jpB0xtLvr6l0omhtW--

--------------TA6Y7ET0dhRYixpMhTtXiVma
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQQ5SWEsS1ipPz3NdIihFCBokXi5BwUCazSqRgUDAAAAAAAKCRChFCBokXi5B3/z
AP9RKYZIRAa9CZC4fmDPD+tFZ4YiEMMCWxLRVaw4Ze7JJQEA8FaXHaFZirodJ10BTjiqh3ILV/27
xidhWZgXZz4SbAw=
=soZf
-----END PGP SIGNATURE-----

--------------TA6Y7ET0dhRYixpMhTtXiVma--
