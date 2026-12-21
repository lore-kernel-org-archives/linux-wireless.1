Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851245;
	b=dct0sLqTx7OT2MMJu/hX+Rpy+7+lGdujtxzBKLn2EVmjHcwFgchF3AvqbS2/TGDiE/RW
	 vlqLXnWxUmYoNg1uHVWSltW+JhL28cuYD8hnQ9qo7M53lTir+GBCLeN+GkQW1yj1bmtzo
	 +zshaOhTKtnroWjOtkf7R119BnB5w/+MuuTmpcdx04Q7t1RZAyT0PYcfvruV1MTjUFVdE
	 7v5uGSVYDhDQTgHL3k6709Bms2Lipp1Qal566QIFVTfgGoTpsRRBuNxJt0PrCxt62Ixsf
	 lEmfhn8Ct9Tfag8X4V3Pb+8WiMqeu6plgrkxbYwejGi7Y8qrJs8LH8Jldw7RNNgHJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851245;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=eD7oTOeaSZshHVpHSXiJwXk8Ecv9vF8zwUWQVmUG4vw=;
	b=CPBgyeSX/GL5vD8f91tU0jdAnw9aUgdGooZd/TBuL7DER/VYZeXKzTHo5osRcI72OUXf
	 +HNHuaeb5Ijp5l2EDSaZ0NFEhks8rH5Lb7GG3CZr8yARo1U9Uu29Ho3BN/3Kt9eOECKj4
	 IetHJJyQXmwp05o8pq3OlhGazkml3ujUacfMAeKVX3gEDq+In61jEXHg1HTVxK6oUmqcA
	 VfSvcWqlb0oVZwoxSZyMvWi9/RB1Qz3u7FKKQeny6x681uy3YY3lc3iecQaezS4LLbedB
	 sx/UkkDSUV7kIO03PfvmCR4qdRC3Cy2+DLw8ExeidJsGnaPm1wRpCftAC5J2UPSKmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=oUUbjg+2;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591F7606A31A
	for <linux-wireless@vger.kernel.org>; Mon, 21 Dec 2026 11:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=michael.bentlage@web.de header.a=rsa-sha256 header.s=s29768273 header.b=oUUbjg+2
DKIM2-Signature:  i=1; m=1; t=1797851236;
 mf=PE1pY2hhZWwuQmVudGxhZ2VAd2ViLmRlPg==;
 rt=PGxpbnV4LXdpcmVsZXNzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:MSpPPuSVQKlKLbBaj99BfvcosCrG
   e4AM41Vr4FKyT98U39+0WrpOkLrvW0OXESYf00jRFVy5M4nsg/lNMygJKncne2oybLp1g3k/t8c
   fiinEPSd28uKAmB0JLWyj2Ac6rrC4Axz2E6c77cop2VXiRhm5ZktHEVNMb2A7fFH/23FhGYBeGp
   e2dB3Q1LmeZ4sZeEUo0JqXgxKAwEHRZZIRiHjDgxru0RlI1HY2mI4Hnn8lZq5I7yAfJ4TtXGhvL
   u/eJIKEGudtgpFB9bLsIlUn0IbX/tNdO86WXgvsD9NwHj8Y/dy6R0+TU3d88U+x1gD1/eqFJ1IS
   JIm15dolstKmXQ==;
Message-Instance:  m=1;
 h=sha256:
   ZSB1k0JxmsBjXGd36Ltc50eq5sZaJK3t4jg0rrw1BtM=:
   eD7oTOeaSZshHVpHSXiJwXk8Ecv9vF8zwUWQVmUG4vw=,
  sha512:
   dIk8vDLfL0btf2GqmEhA6NBwhztE1rDFxQ1tPtaXbT5FxqciNNv1L5tk2uoSm+9fLSMYwH+vb1iUu3yI8SUISA==:
   dx4JOSh9FUSFw0FE2oLgT6Jv7qAsIFC+8sKhBZEHrZ0kd9/mXbiAE+TOhJ++BlygareBLowp/bf5uBUJzevPOw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797851236; x=1798456036; i=michael.bentlage@web.de;
	bh=eD7oTOeaSZshHVpHSXiJwXk8Ecv9vF8zwUWQVmUG4vw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=oUUbjg+2Uvj6kPzaukG/W/t4on2dGMINDP17CAlDdOPXDIjJaiShvwLakX7mdhhw
	 yBr/xuGtImZmmhVVVxHj1Mb+j+VTRGqGHhlBYffmPkfw67JhMoRGe6XtjboXVVzLK
	 PcwdX55QwF4lyguJaUjxdfPQzzixb/7AnG4WDjmevdxulZd3kG3QP+yALH58ZqIZq
	 /xrDNxQugG+/4/mvFDcXhZ/fyd8VQ0t1cJnLlr6TlyQt3/t2xfVpQBaVUEuO/KXKC
	 pZfyx1lYmnIR3XGQx9Eu1ztF+Ur5o5BcjwTTZ4bCJmFeyBsOzS3x69LZhUBzlJ5WD
	 Ni/3Qt8pB8+Z6Eddyg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MP3CA-1y0a081PjQ-00OPV0; Mon, 21
 Dec 2026 12:07:16 +0100
Message-ID: <9b2106c2-6f93-4c83-acf6-64f282c46c3b@web.de>
Date: Mon, 21 Dec 2026 12:07:15 +0100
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
Subject: Re: [BUG] rtw89: 8852b: fw 0.29.29.19 breaks 5 GHz, 0.29.29.18 works
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Timlee <timlee@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <6697c6dd-10c4-4e99-a486-db5c5f3bd2e3@web.de>
 <646e44b1181a4733bbeae96281e65e78@realtek.com>
Content-Language: en-US
From: Michael Bentlage <Michael.Bentlage@web.de>
In-Reply-To: <646e44b1181a4733bbeae96281e65e78@realtek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wGAa6Ws4mPVFeHSy2xPApQyu5gRvrVvRzwX2gg0BnFZDPJgD0f9
 gPEIPZEdn6dQYowMHGgxNL/cRo7iiUSxl6hQJQY6JphkRNr1NgORUjUovPRUXtGPOWE5JF3
 XQk5QO8kHuzxFCZ0Ub4xzD5EVwvaNxj3m8XOTFsvPnh/ImGAjAE+gRD2K887DpkfIk+QgFx
 uq/llP20gqJomwDdPoaTQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:cw/9DMUOKyE=;irCCAzbSn6HW2SeSi/fCDusi5cZ
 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
 wrXP4g+Q02qnMSc/ckiV+rMQ

Ping-Ke Shih <pkshih@realtek.com> wrote:
 > Perhaps this is the cause, I build three files as attachment.
 > Please load them and check the version like above, and report
 > test results.

Thanks for the quick reply and the test files. Each file was loaded
from /lib/firmware/updates/ with a driver reload, then wpa_supplicant
tried to connect to the 5 GHz AP (channel 52, VHT80, SAE, signal
-77 to -79 dBm, power save off). Two rounds, order 4 1 2 3 0:

 =C2=A0 file=C2=A0 BB=C2=A0 radio A=C2=A0 NCTL=C2=A0 TXPWR=C2=A0 PWR_TRK=
=C2=A0 result
 =C2=A0 0=C2=A0 =C2=A0 =C2=A028=C2=A0 32=C2=A0 =C2=A0 =C2=A0 =C2=A00a=C2=
=A0 =C2=A0 43=C2=A0 =C2=A0 =C2=A032=C2=A0 =C2=A0 =C2=A0 =C2=A02/2 connecte=
d
 =C2=A0 1=C2=A0 =C2=A0 =C2=A028=C2=A0 32=C2=A0 =C2=A0 =C2=A0 =C2=A00a=C2=
=A0 =C2=A0 43=C2=A0 =C2=A0 =C2=A032=C2=A0 =C2=A0 =C2=A0 =C2=A02/2 connecte=
d
 =C2=A0 2=C2=A0 =C2=A0 =C2=A028=C2=A0 32=C2=A0 =C2=A0 =C2=A0 =C2=A00a=C2=
=A0 =C2=A0 44=C2=A0 =C2=A0 =C2=A044=C2=A0 =C2=A0 =C2=A0 =C2=A02/2 connecte=
d
 =C2=A0 3=C2=A0 =C2=A0 =C2=A031=C2=A0 32=C2=A0 =C2=A0 =C2=A0 =C2=A00a=C2=
=A0 =C2=A0 44=C2=A0 =C2=A0 =C2=A044=C2=A0 =C2=A0 =C2=A0 =C2=A02/2 connecte=
d
 =C2=A0 4=C2=A0 =C2=A0 =C2=A031=C2=A0 44=C2=A0 =C2=A0 =C2=A0 =C2=A00b=C2=
=A0 =C2=A0 44=C2=A0 =C2=A0 =C2=A044=C2=A0 =C2=A0 =C2=A0 =C2=A00/2 connecte=
d

(element versions =3D second byte; all files report firmware
0.29.29.19 (b65396df), except file 0 =3D 0.29.29.18 (9e3d777f);
REGD 00 49 00 33 and chip info CID 0, CV 1, RFE 1 in all cases)

So the failure starts with the step from file 3 to file 4, i.e. the
new RF parameters (radio A 0x32 -> 0x44, NCTL 0x0a -> 0x0b). With
files 1-3 the connection completes in about 4 s, same as with 0.

With file 4, as before, M1 of the 4-way handshake arrives but M2 is
not acknowledged (8 x "ack=3D0", no "ack=3D1") in one attempt; in the
other attempt no M1 arrived at all and the kernel logged:

 =C2=A0 rtw89_8852be 0000:03:00.0: rtw89_hw_scan_offload failed ret -110

I can test further files if that helps.

Michael

