Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747842;
	b=s1dLSw9m2jkpbxv17CA/enFnpkhNiYczGqE+noy/9ggNymG+/V1XTb32TNLqgSe4Y7+X
	 W2m4Al/tYYX7TokELGk7qR710tbEoKpyIAHERiuGEQ/wCDRMnOZOMB4vlMbCMENCMS81x
	 mkVDNe+qln6rusxkrYBhxabzeadRnDlU551gXEKdPOWgUdTS3+s0S9VY+3LkvP/QnohHx
	 7F+2YkPp9uleCvP74QVqx7H9HaOvisYdi2hHnR3uAwBfiTM2pPh6FCnz1WLKCvCbOPzs7
	 PjnfdA2e7kbrKyI2adi5ltHXft2Jxmuy4eDL9DlnYZXOK8eJYgBgg+9csrhcD3Oqwlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y2E7DXYG/km0zoU1L04DJb3p7/6ACLAulLYHADzwC98=;
	b=i2gIjhAq/Pspauye9RGtcPzhlSv01B6m4A0EtSWlrahDOYBTVqA/9cNl+c/rTl+JqK3L
	 jYYPxHzKKNwzsYyWpWTP7ZLyZp5OztIWuqedliUZOUwMb/NDqGXQ4Asy4+elPpNt80bBd
	 vaeloXFEU8U20PUExXtg59rvkt4mj3bw7z0undbj7OqbbB0aK9g5ycafxBw+HlGrBKCa7
	 MhgxwskCmRkatP6MivWkSsFtVglLe30Im+vMPDmobZM8IhAVDW3Ha4pvawvlpav5GjPeT
	 pohhDyL9prowHHCbSb2KIxm13sWzCTJ9nq6deM/N9ozieo81BCrYiQDcttcljl2NbMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLN1dFPA;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53F8606A32F
	for <linux-wireless@vger.kernel.org>; Tue,  8 Dec 2026 16:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLN1dFPA
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so41091311fa.1
        for <linux-wireless@vger.kernel.org>; Tue, 08 Dec 2026 08:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747840; x=1797352640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2E7DXYG/km0zoU1L04DJb3p7/6ACLAulLYHADzwC98=;
        b=yLN1dFPAKWwGu4zBbWwrV7BBrG4hmsY/cHJL+aIzMnlbPh6FsGojnvAUCEITCfD+J9
         iYXcSWd5oWubS53kbRYbT01tPjpfsbcHWzWHy9Q2rMYM5L7pt6jkNc31eqatK6ft7rqO
         Q8Fta6x9fYKPqm24A0qvNG+qJuMwZJH6U9w1dt4cMs91kF9Irt+DDRrfsXke/dTO/3Rw
         TPotg8F0Eylz3AE/vBpcdnXGpHWAdO9IRF6ytMv4HZqh6pvfyfAf4nX77zcEKGeg7xBL
         Bn7NNv1k/FvO2EQjQEeUpNb7FZLINhXBgEZgcqJFJQhNPzcbFY6a3P+R7VND8SePyOse
         8a3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747840; x=1797352640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y2E7DXYG/km0zoU1L04DJb3p7/6ACLAulLYHADzwC98=;
        b=SjEtC/hazV4TW8p9ZhYjFwLJEypV96kSyNXeTKZON7kf6FuRYcmtAQeL6Gnrgb3Cgv
         EaY7/fpZE65KN4Oyb5JZ4wYOCE9yUgpxOGeqj1kSeoULszWgJV3tNXCBWpeKkSuVvByb
         DyzMzsKqoEY3iFFxSfOmtu/5yClxy/DNBKXv/Ih+VFZfpgEcc2dsGKuY0njXE42r3EtD
         WI3HLx3S5oFMKAzLO6gmsFXPYfTMAcavlTK6J5vXgy4IU6CPlKS/eUwLhM7sHuKhAR1e
         x682btV05ufHS9zAFEyPRA+J2755F+LH9yrF6QwAkHDJ76ae7/kDRLsjaYDQTo37qRDi
         NxoQ==
X-Forwarded-Encrypted: i=1; AL+hErHk82BOz4mYqegCb/ZmTsRk1tXBTqWdRahVFIP2VCjLrgdozU/+ZBYibc252FNDOv8oI10+qXwop+nkJhI0qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uESwTzf1eNe4snpJdEjbKBu1/fZ5I7GQL8duRDMZ7ni2rx2s4Hl
	oViJkeOv1gNKi6zXlopsiJU0vUkgXo10cRaEu8Onc6Oj4V8CbPe2N+8T
X-Gm-Gg: AZFdTZdi6VF5eAA6qWVr+Z7ePP31ietwU9n2hnKhCS8ADyXWwOzxeV0E4s9iw/MBtt9
	Lu1fuCfslLPd+Feasko/8rcHc4RZaNTBsBTASd+ZMyWPbvjtDMjWaDiQqSzpy+Md3dRenZqyCza
	SWzq23mo32qNKFL5vMaVkGVb9JwchyS1TZm/Y2RQgbiYNuxS3ER9DmDf5zQmbu0cooC+oNLcl3Q
	HF90+kJw9EN3kVgfKcZMKJkkV73L4jlMCOTL08R1C4tuDKSYWDD1EEV40GIpwQmcpImvE9c0Zvv
	lFWEJe7/vysTAgTw3J4AW93KlFIRH3qGImAvsv7+Ss5FTRi5GQY8BwK/re9h08BnwWwL+F/vAGa
	svdrZA77QosCTtFjix8Ei4xWdVepQOhWKdIfuBycooh/GGz0tfSaraGYp7fnfCW4gyCuu6cPv/c
	Zc5OkBxriuVEBF0BAqA8d/Vz11mWMyEIsRdoI/8oydOocHjvn4v+JpqTsx4iOxE2wO3aRE188D2
	CEKUIlPfyn7AY2UGsbRMfWdbiyXgYKbr+kycaQBK+E3OcWHgRPhsq/QZEKzgWDxLGVLK8GR+d0v
	WlalLuJGkYKLQe3ErPZPtxaF+dEi3MoN/P4c7bfhY0s25ju4AMc=
X-Received: by 2002:a05:6512:631c:b0:5c3:a223:7c14 with SMTP id 2adb3069b0e04-5c3a2238072mr1119977e87.37.1796747839710;
        Tue, 08 Dec 2026 08:37:19 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb1:854b:e39e:e734:26a6:954b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm14947e87.29.2026.12.08.08.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:37:19 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
Date: Tue,  8 Dec 2026 22:07:09 +0530
Message-ID: <20261208163709.645211-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
References: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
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

On Mon, Dec 07, 2026 at 08:00:27AM -0800, Linus Torvalds wrote:
> What apparently happens is that the firmware restart resets a wifi mac
> sequence number, and as a result the AP will no longer talk to the
> machine because the sequence number has jumped to the past.  End result:
> everything _looks_ fine after the firmware restart, but no actual
> traffic goes through.

I'm not the driver owner, but I looked at the AP side of "jumped to the
past", since that decides how special the special cases are.

No ath10k hardware involved: two mac80211_hwsim radios (hostapd AP,
wpa_supplicant STA, WPA2-CCMP, HT) and a userspace medium that rewrites
the STA's data frames the way a restarted firmware would, with a 500 pps
UDP uplink on TID 0:

  restart loses (last TID 0 SN = s)       AP drops
  --------------------------------------  ----------------------------
  SN, block-ack, s = 0..2046              SN 0..s, then recovers
  SN, block-ack, s = 2047..4095           nothing
  SN, no block-ack session                nothing
  SN, then ADDBA, old dialog token        SN 0..s, as above
  SN, then ADDBA, new dialog token        only frames before the ADDBA
  CCMP PN                                 everything, as replays, until
                                          the PN passes the old one
  SN and PN, then reconnect               traffic back ~0.7s after it

The SN case is the mac80211 reorder buffer: the window head is s + 1,
and a frame more than 2048 behind it is "out of date" and freed in
ieee80211_sta_manage_reorder_buf(). Duplicate detection alone wouldn't
drop it. So it is bounded to 2047 frames and only happens about half
the time, which may be why it was hard to pin down. It doesn't feel
bounded under TCP, though: with a restart after s = 1500, a backed-off
TCP upload put 47 frames on TID 0 in the next 43 seconds, against the
1501 needed.

[...]
> I do suspect that this whole
> restart shouldn't be conditional at all, because I see nothing that
> makes me believe this is limited to the particular chip my XPS 13
> happens to have.

Agreed, and two things point the same way:

 - If the restarted firmware renegotiates block-ack (ath10k sets
   TX_AMPDU_SETUP_IN_HW), mac80211 on the AP only resets the window
   when the dialog token differs from the existing session; a matching
   token is treated as an update (agg-rx.c). A firmware whose token
   counter also starts over would most likely reuse token 1.

 - ath10k leaves data-frame CCMP PN generation to the firmware (only
   IEEE80211_KEY_FLAG_GENERATE_IV_MGMT is set), and both install-key
   paths, WMI and WMI-TLV, send key_tsc_counter as zero. If any ath10k
   firmware restarts its TX PN, the AP drops everything as replays
   until the PN passes the old one, i.e. until reconnect or rekey on
   any long-lived association. I can't tell from outside whether
   QCA6174 firmware keeps its PN. Someone with the hardware could
   check the AP's replay counter (keys/*/replays in debugfs on a
   mac80211 AP) after "echo hard > .../ath10k/simulate_fw_crash".

Neither depends on the chip. For comparison, ath12k disconnects STA
vdevs unconditionally on restart (the comment there cites the PN
mismatch), ath11k does it when support_fw_mac_sequence is set, and
iwlwifi only when restoring its firmware state fails. In ath10k the
list got WCN3990 in 2c3fc50591ff, which also has QCA6174 hw3.2 in its
Tested-on lines, and nothing else until now.

> Comments?

Scripts and per-run data, if anyone wants to poke at it:
https://github.com/dotstar-systems/wifi-fw-restart-repro

If Jeff agrees, I'm happy to send the follow-up you suggested: delete
the hw_restart_disconnect test in ath10k_reconfig_complete() (and the
hw_params flag), so every ath10k STA vdev reconnects after a restart.

Thanks,
Chaitanya
