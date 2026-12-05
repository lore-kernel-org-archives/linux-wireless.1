Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514055;
	b=o32/bp040RaLtcETxSrq1CxxCtjVISVba9QiMfeKkLOZ2SqSiYQY19lCAxQeSx4J9Xh8
	 FhfpBT+Sv0sEkYy5cfwxh4Vf44G33OgFUov7RiSGPIxv6yzqr7XnMzswA7mhQp9oJ7WHg
	 c1ousdj42RRWVtzoiApqA6OJ/PltGY6mJi1Qk1/Hi1PJPhW1zK6xKIlMsVWVZS1IDYMcm
	 aczvXwb7gl+JTIuqcx3t/x5AkQeTQJa3lqgPylM+6guY5sawrYNephNCYaJnMOUDPb4qy
	 TAKMcOSi1PIIwsTOII/D2an5t5eDQ/+04kYX56Q8+PCAuh5cuycLCqSNCy/9dxsNwdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514055;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xJ/1B2ACrpr53Fdj+Ht8YQmKY2CjacwteVP6aLALcl0=;
	b=5pKK0yAKHgqkOR+D5U1VUW8mM9+j+bM3WOmuM3PLo5bRtY5kDIS2PzTv4osjjB32n9jk
	 uMSvZupGcVakR6dzj4QpH+x+hVW1MOM1vYSkJgIkQf+ilaOCs65h9HVi0AQmcYcUaSs8c
	 lDLKSJyQzQ1LOJEmb6gXpjZksmq2tZFmSAI2WhNHSMd1Tl8qvVLg3WD2D66O5FEw2hbtM
	 mGa/wnW2JZYUxel/JdwCOwOKbKNR634i398T1pqh1yAH8SfWGlxd3dqJ3lWZJpwQpT7cL
	 qxqprP369gMaZY5QU9hdha5Y4osWLQ82C6ojGwXQqPU/PnMFDv71jbYBeYHic981/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JhGC4Vhl;
	arc=none smtp.remote-ip=95.215.58.133
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ABD606A31F
	for <linux-wireless@vger.kernel.org>; Sat,  5 Dec 2026 23:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ABD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JhGC4Vhl
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xJ/1B2ACrpr53Fdj+Ht8YQmKY2CjacwteVP6aLALcl0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796514051; v=1; x=1797118851;
 b=JhGC4Vhl2FdQyTnJdWQaMdWzKUHeI4wexC6GTjwpRwdXi+beD6A+J0tPh72Wgg8My6n0sccK
 +syl4iu8bGODmZngoxNMoU8PG5BvbE8vCpzpdn5AowtcIsLmrBtRLKvWFHwqiUe7RpMFu/oL5t+
 5QUViCr0K77dBF9M6d3epHww=
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c77cf8d3f4b854a2;
	Sat, 05 Dec 2026 23:40:44 +0000
X-Mizu-Trace-ID: c77cf8d3f4b854a2
X-Migadu-Flow: FLOW_OUT
Date: Sun, 06 Dec 2026 00:40:40 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: =?ISO-8859-1?Q?Pablo_Mart=EDnez_R=EDos?= <pabloriosmartinez@gmail.com>
CC: linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
Subject: =?US-ASCII?Q?Re=3A_rtw88=3A_RTL8822BE_=2810ec=3Ab822=29_n?=
 =?US-ASCII?Q?ever_authenticates_on_5_GHz_with_a_?=
 =?US-ASCII?Q?Huawei_router=3B_poor_2=2E4_GHz_link=3B_?=
 =?US-ASCII?Q?same_hardware_works_fine_on_Windows?=
In-Reply-To: <CALTviDnyjs+tN8gDRizjDoDdEsQzEBYAEWFO4TVEihGuHSigUQ@mail.gmail.com>
References: <CALTviDkEWERPrtc51WFB1K3Sn7wLdt6YhB=_Ck4PwBPdLcojBQ@mail.gmail.com> <2c8319def838488cb8a3e4d5dc44f357@realtek.com> <7d68ebe2-d24e-4c07-9b49-7f76551a12bb@gmail.com> <CALTviDn=ypR2HCjVxu7U-5RDRU002YNxCbPqeH7a+5LTNxCNbg@mail.gmail.com> <36da0b32-9f97-4e82-a06e-53dcd42125dd@gmail.com> <CALTviDksF1-AoDXUDpyH0eQLbtrMBJ+DsnSuKGm=3W1E3q_O7w@mail.gmail.com> <8f5486b8-9bcd-4c6c-b0ab-500bb80ebf00@gmail.com> <3E4C2E08-4DB8-4017-954D-C2412CEB171A@linux.dev> <CALTviDnvzt5bCti+0x0bqNBfDwBKRRUog8QtrBgeS9DnnbDu5Q@mail.gmail.com> <E271B0DA-1A99-4BC0-A227-5BDE48C52356@linux.dev> <CALTviD=k51ukkAcOMpFPvo=pM6J0BREa2EJpqVbunHQkAopR_w@mail.gmail.com> <79770308-4769-474A-91D9-018540547533@linux.dev> <CALTviDnyjs+tN8gDRizjDoDdEsQzEBYAEWFO4TVEihGuHSigUQ@mail.gmail.com>
Message-ID: <2C78E6E2-6B5F-4F4A-B975-78D77E78B3CE@linux.dev>
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Pablo,

Glad to hear it connects upstairs now. Thanks for testing the patch.
I'll prepare the same change for rtw-next.

On December 5, 2026 11:59:06 PM GMT+01:00, Pablo Martínez Ríos
<pabloriosmartinez@gmail.com> wrote:

[ ... ]

> is rate adaptation known to stay at MCS 0 here, or could the 2.4 GHz
> coex path with the shared antenna limit TX?

iw shows the last rate the firmware reported. Coexistence can affect
airtime and retries, however the firmware still picks the rate.

Could you try the same short upload on that 2.4 GHz BSS beside the
router and upstairs, with Bluetooth and power save settings left as
they are? An iw station dump during each upload would show whether the
reported rate rises close to the router. If MCS 0 also shows up on
the Ubuntu live image you used earlier, would you mind grabbing
coex_info during the upload as well?

Best regards,
Luka Gejak
