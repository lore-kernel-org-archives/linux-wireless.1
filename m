Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.255.225.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782527;
	b=WaoQl+3HxfwnJ6WkydZscMQC8PlwdTkD7OezDsDw9xgQ6kJlEU7u8huWKidaLW//4Hew
	 XgRBXJgCoEI8tbcjOSUYizU7zV0AOHTeoQ6uSWBH/TMtdQUiKupv6JbWpdKoZ0ud2CFRN
	 0vOVdJRI77N+AijfdV5Rk1pfo3qy9dGsyMrk2hTPm23sTLVZ9pyv0+innzaX0RXjo3dc3
	 nzayZwIeEx9Wk/q4Oo3sVQD3uM8SUYQLMSgcdeaU1q3CztjquFzCdOBVOeZ+PebPt2ITF
	 RST+NOLk9xJoaZnqvfyhjbPqSz9lXg66ldGSJUIbU0lPdmWrergMJC+ts/MgKsaSzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ThreatScanner-Verdict:X-IPAS-Result:IronPort-PHdr:
	 IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:X-Talos-MUID:
	 X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=bOJiP8Go8C6pLFU/i4K/BudB89KD56vLm1MB28pQ8AE=;
	b=Bog1Gku2Dk+QBdNr0xDcq9RgBvm7ooE0OdoZKHLOeD+OHPaVyDBQoTZVGu3sOywprUky
	 tpBLwA8Q8p7JK5jgueM3KlvinmE4Iutw15d3GHlSfOD35AEqmKt465D6pcgXlKfQapeBo
	 9qZSv6uIGcM3m1G1po4WlVW6sAOVk6RY1T9JParcPmW7ZWh6vDE4/Vwr+0mHUPxanR7cs
	 6VKcLJMuPVqAWCRrr/GtrZzPx+/fn25FGTC4fDoMFeqR5i0HsjLm2zyW7t09W9u8HA2Pd
	 Aj1BxsIt2bUGND6d73QnBWFahfHEiFV2gfn3eY2wxwmcJhijED4ALpF0QYW55d/sJ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=centrum.cz;
	spf=pass smtp.mailfrom=centrum.cz;
	dkim=pass header.d=centrum.cz header.i=@centrum.cz header.a=rsa-sha256 header.s=mail header.b=HgUkeqO1;
	arc=none smtp.remote-ip=46.255.225.202
Received: from gmmr-1.centrum.cz (gmmr-1.centrum.cz [46.255.225.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D216606A31D
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 02:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D216606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=centrum.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=centrum.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=centrum.cz header.i=@centrum.cz header.a=rsa-sha256 header.s=mail header.b=HgUkeqO1
Received: from gmmr-1.centrum.cz (localhost [127.0.0.1])
	by gmmr-1.centrum.cz (Postfix) with ESMTP id EFFEB270D8
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:15:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=centrum.cz; s=mail;
	t=1796782524; bh=bOJiP8Go8C6pLFU/i4K/BudB89KD56vLm1MB28pQ8AE=;
	h=Date:To:Cc:From:Subject:From;
	b=HgUkeqO1SABAUORPJEk7UHUPPCyiiqztbls3CNYevUaiKqKtb0/I4zxWWR1MJ0RmG
	 tuz3VRWtgKuchIDfLNFAbTaClTeUWp2bJ+fgOqgHfiylQ76/9lbksYz0fOtce1+g71
	 +q2ptMdKMlCXFvTf1EV7zID2puW8XDZJzi/1ai5g=
Received: from antispam66.centrum.cz (antispam66.cent [10.30.208.66])
	by gmmr-1.centrum.cz (Postfix) with ESMTP id EE880270CC
	for <linux-wireless@vger.kernel.org>; Wed,  9 Dec 2026 03:15:24 +0100 (CET)
X-CSE-ConnectionGUID: J+ioeEFxQEOJ92bj6yht2g==
X-CSE-MsgGUID: fWse7yU/R+SI3lor5ECHcA==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A2HaCwAjuRhr/0vj/y5agRKBRwKEJoVqkUeMKZIwgX4PA?=
 =?us-ascii?q?QEBAQEBAQEBCVEEAQGFBY4oJzYHDgECBAMCAwEBAQEBAQEBAQEBAQoBAQYBA?=
 =?us-ascii?q?QEBAQEGBgECgR2GCVNJAYlIAYIHAYQpDwEFQRkPDQIZDQJzAQGCfoI6ATqgW?=
 =?us-ascii?q?pwegTIaAmWEf9gABYElZ4EtgR8uiGIBhXwbhSWCDYE8C4M4gQWECy+CYIJqB?=
 =?us-ascii?q?IIiPFCICogiigOBShwDWSwBVRMXCwcFgWgDgQYyPDIdgSM7Fy9YGwYFgRyBH?=
 =?us-ascii?q?oESgQNbgSsmXQEhJWGBdgKCUIElWwIBRkEOB0VTCSVDEkckIggSCQETGiwKg?=
 =?us-ascii?q?Ro1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVI?=
 =?us-ascii?q?QuBCxoFB20HE209NwoLGQQ9mSKCMYESk3GTfIpDk1uBPoQthFSdEQYTL5dqF?=
 =?us-ascii?q?wOMPoYxmQijQz+FSIFvAWCBLjMiMIMjUhmOPQsLHNF/gTgHAgcPAoJCiUCGJ?=
 =?us-ascii?q?YFOAQE?=
IronPort-PHdr: A9a23:zFBy/hDLfI5iOwcDV1FLUyQUjUQY04WdBeb1wqQuh78GSKm/5ZOqZ
 BWZua4yygeQFtyDsqMUw6qO6ua8AjJGuczA+Fk5M7VyFDY9wf0MmAIhBMPXQWbaF9XNKwEcI
 oFpeWQhwUuGN1NIEt31fVzYry76xzcTHhLiKVg9fbytScbdgMutyu+95YDYbRlWizqhe7NyK
 wi9oRnMusUMjoZvJKQ8xgHVrndVdOha2H9kKU+Xkhv/+8y8+IJv/zlKt/8u+cNNUL/2c7gmQ
 bBdET8rL3076Mr3uBbMSgeC+mESWXgMnBpSBAjF4hD6XpPvvSb/q+FwxiqUM9DoQL4tQTis4
 L9lRxDxhCoZODA37XnbhcNsgq1VphKhvAF/zJXPYI6JLvp+f7jScs0cSGFcQ8teTS1BAoe7b
 4sSE+oMOPtToofhq1cSqxa1GBKhD/3zxDBWmnD23LU60+U/HgHAwAwgBM8FvHDNoNnoKKseT
 eW5wa/VxjvBcvxWwy/w5ovGfB8ur/6CQ6x9f8rMx0YzGA3IlUmQpI//Mj+JyugBrWqW4ux9X
 uyvkW4nrARxryCoyMctjonJgZkVylTe+iVn3Y07Ise4SFB9ZNqlE5tbqiaXN45sQsM8QmFou
 z03xaEYtp69YCgK0oknxxvFZ/ObcomF+xTuX/ueLjlknnxqYq6/hwqs/ki6zO3xTsa63VVKo
 yRFndfBqHMA2RLc58WZRfZw/0Ws1SuT2g3N5e9JIUE5mLTYJpM83rI9lIQevFreEyH4m0j6k
 a6belgi9+O16Orneq3rq5CdOoNulA3zMqQjltahDegmMAUCRWqW9OSk2LH+/kD0QK9GguMon
 qXDrpzXK8UWqrS2DgJU1Iso9gyxAC280NsCmHkKNFdFeBWagIf3I1zOO/X4Deung1SrjTdr2
 +jKPr3/DZXJKXjOiLjhfbNk505HzQoz0chf649JBr0bPP38REnxtMDCDh8kNgy42froCdRl2
 oMfX2KAHLOZPbvdvFKJ/O4jPemBaY8PtDrjNfQo5eTigH05lFMFeKmmx5oXaHS2HvR8JEWZZ
 GLhgtIbEWcUvwo+T/fnh0GcXj5Ve3ayRb885jQhBI26DIbPXpqtj6CZ3CenAp1WYXhLCkiPE
 Xfzd4WEWvcMZTmIIsB/iDMEUaShRJEi1R20qAD6zL9nIvLO+iIErZLjyMR15+rLmBE29Dx0C
 dmd0m6UQ2B6n2MIXSE53KRhrkxm0VeOyrZ4g/NGGtxJ/f9JURk1NYTaz+NkD9D+QAXBfs2GS
 Fq+RNWpGik+TsgtzN8Wf0Z9B9Kigwjd0yayHrAVlL2LBJks/6zE0Hb+KdhzxWra2acnl1UpX
 85POne8hqFj7wXdH5fHnV2WmaqybqQcxCDN+X+bw2SXpE9WXxZ8Ub7dXXARfkTWrcr25kfFT
 7K2EbopKxNPx8HRYpdNP9noi0hWAejiItnabnmqs3m/CAzOxb6WaofuPWIH03bzEk8BxiUS+
 XGdMQEgTgK7vckbD3Q6EEjxYkDE+uR4tGmmSwk/3VfZPAVay7Op90tN1rSnQPQJ0+dB4X95w
 wg=
IronPort-Data: A9a23:8DNdTq5ahi2f1X8x444GTgxRtGXGchMFZxGqfqrLsTDasY5as4F+v
 mAbX2iGOPuPM2SkKdl0bdu080NT75CExoRjGgI5qyA9Zn8b8sCt6fZ1j6vT04F+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYHR7zil5
 5Wo8qUzBHf/g2QqazhMuvrawP9SlK2aVA0w7wFWic9j4we2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauO60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 v0W7MDtFl15VkH7sL91vxFwS0mSNEDdkVPNCSDXXce7lyUqf5ZwqhnH4Y5f0YAwo45K7W9yG
 fMwCnMMaR2uqfKP7ZWZG7NmhJoyLNWxM9ZK0p1g5Wmx4fcOTpWGWKDW/YYBmjw9gNxUAPOYb
 NhxhThHMEqGOUASfA1NV9RhwY9EhVGmG9FcgFePu6s0y2PeyhBrzb2rO8i9ltmiHJsJwBjC9
 jycl4j/Kh8lL9HA2AfCyDGXp7TLmjmmdakyH5Tto5aGh3XWnAT/EiY+TVigofi5olSzUtZDJ
 k9S8S0rxYA29Uq2XpziXge1pHOfpTYCVNdKVe438geAzuzT+QnxO4QfZmIfLoZ76YlsH2Nsi
 QLhc87VOAGDeYa9ERq1nop4ZxvrUcTJBQfuvRM5cDY=
IronPort-HdrOrdr: A9a23:Gh2Ao6FS6mi90fggpLqE/8eALOsnbusQ8zAXPo5KKSC9Afb3qy
 nIpoV+6faUskd1ZJhOo7290cW7MBDhHP1OjbX5X43JYOCOggLBR72KhrGSoQEIdReeygcQ78
 hdT5Q=
X-Talos-CUID: 9a23:gDJiRWy5dDc8WJCZyHVABgU2WcEif1Dz3E79BG3pU2xrFqyVVQWfrfY=
X-Talos-MUID: 9a23:XyAIOwrGIftodrkOoQQezz9dL8o38pnpMgM2sM4CvNPZGAdQMB7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794870000"; 
   d="scan'208";a="164662862"
Received: from unknown (HELO gm-smtp11.centrum.cz) ([46.255.227.75])
  by antispam66.centrum.cz with ESMTP; 09 Dec 2026 03:15:24 +0100
Received: from [192.168.88.123] (unknown [185.22.236.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gm-smtp11.centrum.cz (Postfix) with ESMTPSA id A87D7100AE11F;
	Wed,  9 Dec 2026 03:15:24 +0100 (CET)
Message-ID: <f321be2a-5375-41de-9932-61a9fc748d90@centrum.cz>
Date: Wed, 9 Dec 2026 03:15:24 +0100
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
Content-Language: en-US, cs
To: linux-wireless@vger.kernel.org
Cc: Ping-Ke Shih <pkshih@realtek.com>
From: =?UTF-8?Q?Miloslav_Mrv=C3=ADk?= <mrvik@centrum.cz>
Subject: rtw89: RTL8852BE AP mode: high UDP packet loss with no corresponding
 drop counters
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

With an RTL8852BE as an access point, UDP sent from the AP host to one 
client is lost above
roughly 5-10 Mbit/s, and none of the drop counters I checked shows the loss.

Setup:
- AP: RTL8852BE (AzureWave, 10ec:b852, subsystem 1a3b:5471, RFE type 1), 
Linux 7.3.4-arch1-2,
   rtw89_8852be, firmware 0.29.29.18. AP via a NetworkManager hotspot 
(wpa_supplicant 2.12),
   2.4 GHz channel 1, 20 MHz, HE.
- Client: Intel AX201 (iwlwifi, Linux 7.3.7), 1 m away, associated at 
HE-MCS 9 NSS 2.

iperf3 from the AP host to the client, `iperf3 -c <client> -u -b <rate> 
-l 1300 -t 10`:

   offered    lost
   5 Mbit/s   0.5 %
   10 Mbit/s  7.9 %
   20 Mbit/s  34 %
   TCP        31.0 Mbit/s (iperf3 -c <client> -t 10)

In separate runs with a simple paced UDP sender (1300-byte datagrams, 10 
s), similar packet loss
was observed: 14.8 % at 10 Mbit/s and 33.7 % at 15 Mbit/s. In those runs 
sendto() never
failed. The station's TID 0 `tx-packets` in debugfs 
`.../stations/<client>/aqm`, which counts
dequeues, grew by about as many packets as the client received, not as 
were sent. For example,
at 10 Mbit/s 9616 were sent, `tx-packets` went up by 8197 and the client 
got 8192. So the
missing packets are not accounted for by the TXQ's dequeue counter.

These counters did not move during a run with 22 % lost (15 Mbit/s):
- the interface's tx_dropped,
- UdpSndbufErrors and IpOutDiscards,
- the TXQ's drops,
- tx failed.

The qdisc is noqueue.

The same happens on a second RTL8852BE (subsystem 1a3b:5470) in AP mode 
on an older kernel
(6.1, rtw89 as in 6.2, firmware 0.27.32.1): 20 % lost at 10 Mbit/s, 48 % 
at 20 Mbit/s, with
the same counters silent.

With an Intel AX200 (iwlwifi) in that second AP host, with the same 
kernel, config and client,
the loss is 0 % at 10 Mbit/s and 0.6 % at 20 Mbit/s. TCP gets 37 Mbit/s 
on HE.

As a client, the RTL8852BE on Linux 7.3 shows no such loss: a ~10 Mbit/s 
RTP stream from the
AX200 AP arrived with 0 of 24,458 packets missing.

Possibly unrelated: a Pixel 8a (Android 17) as an HE client of either 
rtw89 AP stops receiving
a sustained stream within 5-40 s. On air it still ACKs and Block-Acks 
the AP's frames, but
nothing reaches its IP layer until it reassociates. The same Pixel 
receives the stream reliably
when connected to the AX200 AP.
I can report that separately if you prefer.

Thanks,
Miloslav Mrvik

