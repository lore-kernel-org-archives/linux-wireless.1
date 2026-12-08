Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749680;
	b=VfF4jSuPDGVRqV3Z2JBaYkoRjS4nCe5iViZb5o019Au26PqGa+EfYSORkFcPxsF8st9N
	 941Q7lOZlv2zi71Pza+vIzXHKLS+On319OlzmC62uePeJqDV4fA49fGuZJuBWmot+mfoo
	 vwsajuVrNwmuyz/okGEVwiZzzkHzN/kTMI///3OPWu5dEwr5yk8IoTTpmvIIJvPNdWyXT
	 rTspVAKINRqXbTkwph9RiJ2CdHUihdRiWDXdZ7yfDo/56UcRTaWw9pfX6A5cJSbMcQaLS
	 LLC733EJdCN6h0bT+nGVW7EYprYzN4K144FY5pUm84rEURfkhT368dQfXoxQE1/y0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749680;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KISssyyealj0juZ2kQxFETjkhMlBXGaKMU3p1fZMkOw=;
	b=O257xsTOOKLX126c5esiElJpa9lO7xXpeH80UUxKqweMxEwFGQHLvipIp4klcgB2qPGm
	 fGSgghguE/o9MqdkZCdIzEIV0shHtq7EinIxXkqiMOOmHuKzl/gleXG0I4xDHqW5VVkj2
	 4RiLm+VPYfRO907RvqsWt0acSFDlIXwYz/dXRMczz7Ls61TmD6QO6km7g5oTHEib+9DLP
	 1aB/M0MllO2Cr/PE+7z9MxmtCFMTzycEJBTaGK0Ndkx1/LdlBbCK5EyMKDdQb6GjWWjY0
	 YlqS1JvrXlsFHBs4aJxfO4kMGpgECydBTQLYlM3bBZ3gwSg6RpmyQ9w+Z0lPCDpW4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz8uGjnR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6AF606A32D
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 17:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cz8uGjnR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125EC1F0092B;
	Tue,  8 Dec 2026 17:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749680;
	bh=KISssyyealj0juZ2kQxFETjkhMlBXGaKMU3p1fZMkOw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cz8uGjnRnlA90zeZEInFhtVQR7WD+aO55ALoFsWXDniE7fC0z1w6JUPlxe0wL9B03
	 feRzifHWymqXLBgyxEt8c4fNBFQpuIRje8TqbPGgB3rBNGx1MtqccRWWT5zYr5QHo3
	 93jOoM9lHLdFZzuuN0eYMLKoAhFHxcqgf9fvEdBdvZpFcV6XM8kv0c02P4fAGJaKQM
	 7hdyKFZk2yFVzWS0EC3yDvM5juv/i3MSdCk3B6kY9Rq2X+ynBxUzG/GpVw9kL2yKtY
	 W7ls0A5Y+ShG13u7w3XMFd05fhcYSoTMzhJ5cqgFlLH9TyVMaNW7OsPLWoHD0uMq9Y
	 GSPKShNCSOedw==
Message-ID: <73bb26c1-dca1-491b-b53c-caa005f9bb71@kernel.org>
Date: Tue, 8 Dec 2026 09:07:59 -0800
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
Subject: Re: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
To: Chaitanya Tata <chaitanya.mgit@gmail.com>,
 Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jeff Johnson <jjohnson@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>, ath10k@lists.infradead.org,
 linux-wireless@vger.kernel.org, Felix Fietkau <nbd@nbd.name>
References: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
 <20261208163709.645211-1-chaitanya.mgit@gmail.com>
From: Jeff Johnson <jjohnson@kernel.org>
Content-Language: en-US
In-Reply-To: <20261208163709.645211-1-chaitanya.mgit@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/2026 8:37 AM, Chaitanya Tata wrote:
> On Mon, Dec 07, 2026 at 08:00:27AM -0800, Linus Torvalds wrote:
>> What apparently happens is that the firmware restart resets a wifi mac
>> sequence number, and as a result the AP will no longer talk to the
>> machine because the sequence number has jumped to the past.  End result:
>> everything _looks_ fine after the firmware restart, but no actual
>> traffic goes through.

[most of the reply omitted]

>  - ath10k leaves data-frame CCMP PN generation to the firmware (only
>    IEEE80211_KEY_FLAG_GENERATE_IV_MGMT is set), and both install-key
>    paths, WMI and WMI-TLV, send key_tsc_counter as zero. If any ath10k
>    firmware restarts its TX PN, the AP drops everything as replays
>    until the PN passes the old one, i.e. until reconnect or rekey on
>    any long-lived association. I can't tell from outside whether
>    QCA6174 firmware keeps its PN. Someone with the hardware could
>    check the AP's replay counter (keys/*/replays in debugfs on a
>    mac80211 AP) after "echo hard > .../ath10k/simulate_fw_crash".
> 
> Neither depends on the chip. For comparison, ath12k disconnects STA
> vdevs unconditionally on restart (the comment there cites the PN
> mismatch), ath11k does it when support_fw_mac_sequence is set, and
> iwlwifi only when restoring its firmware state fails. In ath10k the
> list got WCN3990 in 2c3fc50591ff, which also has QCA6174 hw3.2 in its
> Tested-on lines, and nothing else until now.
> 

The PN reset is indeed the issue here. I'm not sure why the nerd knob wasn't
set for that hardware version.

> If Jeff agrees, I'm happy to send the follow-up you suggested: delete
> the hw_restart_disconnect test in ath10k_reconfig_complete() (and the
> hw_params flag), so every ath10k STA vdev reconnects after a restart.
The Qualcomm team responsible for mobile connectivity concurs that this is the
best approach, so I welcome your patch. The router functionality is mainly
supported by OpenWrt, so cc'ed Felix to see if there are problems with this
approach from their side.

/jeff
