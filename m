Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798829517;
	b=nFJ4zkHN6LHQ22Rr/5P15zTt6OJWCr/5vxnVCrAnbNfTII4kVLoXeIIVPUQ8QADSJWAH
	 +NnQE6iqlGn9NRE82CHTETJfOLAOoXyZ6LcunZTy1ErbYCnVaHSTlXRtj8zdTMysfVuE5
	 D1snogrUlnxtptM5TJ43ZyLE6hXFcWO8JuQHK4ZbMDEWmSwZslNnpM/KCgnWwmnwCfSxX
	 QNQCYTMZ9hYQ9+/YjgjVSBQRjEoP3fog92CDl2ZuQlf6oEUzX/Pupa5RB+4IMMX0g+s14
	 AtKTiFIIfAX8czwXcazdPhPq/LKHur0QfVX7Xk9zmrZ1aeHAnmnsUughtg6NyF3eViw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
	b=DyESDKcHQ6T00C4NC8hu/ne85bXiXHxObS+OG0u0VDWJQsgCuCks8l3vegY9RicnbRNp
	 Xwhk1VWsEUk8NG41sSBve9Yw60TeNulUk/01D+wZYA+FIpCmwPiBpk1lBEVJq5m6xl4wU
	 a7yTl+cIxj6qXSY7x7g2W8SdpPsabciBU32znvkFGbkQgL6UxdgjKwp3z2y+ZeO5EdfFf
	 ivuj/TIy7NQ5I10wkoqEB60IQpydM8X78buNwh+qgu07BmFBnWQ8VG3V6AzpszBMuNHFX
	 2+cz5vYOi3z8gphuVzu7LOYup8fi4AAHvclDKLTJUdRMRu0MlRckiH11CeqielI5B4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0Gj6DeI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69C7606A683
	for <linux-wireless@vger.kernel.org>; Fri,  1 Jan 2027 18:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0Gj6DeI
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e8420bdbso937039085a.2
        for <linux-wireless@vger.kernel.org>; Fri, 01 Jan 2027 10:51:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798829516; cv=none;
        d=google.com; s=arc-20260327;
        b=Vp7j9UIVPVfcmzS3ebdgaNogytq2CMPS5JIHFBQjJdGuT3+1P7SoPHQgVvV7OR6i/M
         RyUDZJl+hLEId9QrUsgHoKRmxCubIKps4uMLoRhMkgeMfb0eHjNSRKt9mAWyPIbFbUHL
         rcCtNoTIPWwVLN/d33PoEtCTb6e9kPlMgckeZydKqvMr6n8dHKqQyvl66lGUO5AbNac+
         bW6FTt7wBlUbBSKFu/vdKIC0Z+uCo0aAJTP9SJKrs7jHB1KwZDLrUtA+1YK0tBDk6IjD
         3N7H+SVe3cLtEIQ8Vb2Bfzkqgx1aP8BWcsQgOFVxfZe9P4dP+I03bVNLsYtQ0Vag22DJ
         R3Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
        fh=A6Vivuh0th99pI8xmBv/sfZnnCXEKvaXEbIDLQ4Rrjo=;
        b=jTDulmrcY7oBpdvepytEGSEA0eKDW8Mdd7rqdcvtfwGkfUe8ue9UMK270Hh1YZYEMR
         4yb2VmoY4GUKkLLS1noEPLKUgaKr5e7QUPFDl1jwwzueMr/eICb6kfieAwDMRu3/nvMj
         3yt5NebWYziyjIY/QFpZZDkQZ1bocNfm64gUn8DkABj8TevWl6fMleLkyG40fuNgj5Sq
         R+SDUfDfGfvWZ4mZHVusJeU9fMfddJGDmb4x772iAQOG37haV7u8B7kfglYU692QaH8E
         s65spCFuTRw52VHekE3UU8P209L54mpZDGEoIOhKLVaRZ74lJGqwKI70sA29P9bXYfzA
         TKIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829516; x=1799434316; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
        b=I0Gj6DeIbbDGoDDeYRaeSZ05nqJoeyVBQOkuU/M0YIddOjZPoud3KxwOAjmNZGgjAi
         Fnpl+/h5khpVstWNitJFk2pyI2prAGLrPyZuk5xd6D6BaVw/X5iBVxRX6NS20TC1+smy
         5anXe27XQ+ayWrqO+8nyag/QGQV6MEBGSDHE7uGf/LquN7zwdaK7yq9+68df0DozqOlG
         LedQOQsfLy8SqhmlexVc+1RfwwB6ypoywTWBg/7hOiqnb7N39CNjEVr9I72IK1U6pXlR
         ABUt38tQsWlsN39H494posIF5qD2sy5PDJ4VigTEXFpp7yx+KO37gwOP2zm70lutUEFJ
         DJQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829516; x=1799434316;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qpj07JFaNOLLgMQq9T25WHPfjVZ/LO/N9voSG+K620k=;
        b=ybFl37zNabGKWEkKxyCuAga8jDW0b3cW9BNiQA6Hm79D6XwRQQfsAwxD2ln/GEPngm
         lwojUgZ7lzNu2nrUmdkRiMIjzOOs6YMOTu/GdfPltXeN53ePMU3cpnHq0wkARpgOQfwm
         ugUcM+qxhXuET6y9FWYNc4lszHMDnPqxDml8dgmFyfXoK0GIsTxMgHXVJJDI1d0gAjdT
         JFuV5MQPfVMZTJEdbvLeE+bKOiQPFliYKJJpZo5H5QrrKag8DN2Lq6Lq/SSTiA34I7Xv
         MyI6bsqz9x2I4sfyC/WN685xu7wer5+qf88TmnuB8vUcYfhMRJYxixo2gahBPLgaVtxT
         pCZQ==
X-Gm-Message-State: AB4q+uGc2BIYgeVwkVfwPTUu6tJRD5rjXO8LgoXd7m4Px3Rr8+r54Zk/
	VQLYgjGlG46yuYRpOYNMBxyaF2z8WxuoBbfYIekjicBZkJoBg1jzbXg3LonwnVGr3GmErphC+EI
	Na7+ntpvlEEN5JOOUoXUacKmHIVjTI24=
X-Gm-Gg: AZFdTZfyPchpyCCr3eA3raBxk1mopyc4ZFT7HTnaq75fWD699bdXvVl+gXr3V48FJmh
	xYVqggK8wesCfuBTXt9LZUr7/ewPzNyHmu7MYIedF7povXLXl0HKmNPfAQQkGiiFHzsCVCCDUtA
	6J+ShyGrLgPnw8k0gEgsmE4uBISMRNVk3w436v//CXZGvoeDNwOKXQAyOFRw/DbeWoFCEYecd3m
	GtEjU6Lvg5oqUlf2BoQCSL1I+E/aZ0E2X8zEuFBmFiXMGCsxDoJCv7zfi8fP/FXH2tpWA8U3iDb
	87LjxQ3js4ZtlJw6aBES43GgJE/Xgd3u/7mvGFsocPzKo9dECPrSLgvy4Drnr9uEJmN5jhhR+1k
	C013NSRWEHiEfu+h+3GsjNEydJe8FYQqDcsXIn7v0uhh1B9PAg0OKa8sqbfAl7ppf73LC4HQ8w5
	t7YYaMBDH1C3C72dYTYsgR/CUb4VrgCFc+uF8LXMAYkZ4FEltP3baQ3Il8qcxyDQWSpITQewvZn
	m9+lbKBjcx2i6Pa7IRaaGQMscl4zVE4fUM=
X-Received: by 2002:a05:620a:4623:b0:94a:4944:dbfd with SMTP id
 af79cd13be357-9562c5d205emr6674945785a.43.1798829515797; Fri, 01 Jan 2027
 10:51:55 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Damian <lempickid@gmail.com>
Date: Fri, 1 Jan 2027 19:51:44 +0100
X-Gm-Features: Aa3M54pCbbNsdMoMI7czWGP3b5yu6A4yPVNVB0_MSgZ6MlDN2Txt1K7AuP2NeVE
Message-ID: <CAE=1M64NfFKe1MvaTiW8+16B9D48fsr43GV+mkSuyxvPneU1tw@mail.gmail.com>
Subject: [BUG] wifi: brcmfmac: interface teardown UAFs in fweh, msgbuf IRQ,
 and brcmf_add_if
To: arend.vanspriel@broadcom.com
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"

Hi brcmfmac maintainers,

I am reporting three interface-lifetime bugs (use-after-free and NULL
pointer dereference) in drivers/net/wireless/broadcom/brcm80211/brcmfmac
found during AI-assisted code review and verified against live mainline
source. Per Documentation/process/security-bugs.rst, this is reported
publicly with no embargo.

Affected commit:
  torvalds/linux master 4282ca8931bb8199f569bb2bb46752b22b6b31f4

Affected locations (drivers/net/wireless/broadcom/brcm80211/brcmfmac/):
  1. fweh.c:183-193, 261-320; p2p.c:2438-2455; core.c:962-993, 1541-1547
  2. pcie.c:1112, 1154-1155; msgbuf.c:957, 968, 1200-1210, 1250, 1262;
     cfg80211.c:967-979; core.c:962-993
  3. core.c:881-906

Triggering conditions:
  Active brcmfmac device (PCIe msgbuf for issue 2; any transport for
  issues 1 and 3) with concurrent nl80211/P2P interface teardown and
  firmware events (unsolicited BRCMF_E_IF_DEL, duplicate BRCMF_E_IF_ADD,
  or normal TX/RX/event IRQ completions during VIF removal). Under
  Documentation/process/threat-model.rst, firmware-triggered cases are
  regular driver bugs, while concurrent P2P/VIF teardown vs IRQ/event
  worker races can occur during normal operation.

1. fweh event worker ifp UAF and P2P double-unregister UAF
----------------------------------------------------------
Root cause:
  brcmf_fweh_event_worker() (fweh.c:261) runs on a preemptible workqueue
  without holding RTNL or wiphy_lock.
  - In brcmf_fweh_handle_if_event() (fweh.c:186-192), upstream performs
    no drvr->iflist[bsscfgidx] == ifp validation at all: after
    brcmf_fweh_call_event_handler() returns, it checks
    armed = brcmf_cfg80211_vif_event_armed(drvr->config) and, if !armed,
    calls brcmf_remove_interface(ifp, false) -> unregister_netdev(),
    which blocks on rtnl_lock(). Concurrently, brcmf_p2p_del_vif()
    (p2p.c:2438-2445, holding RTNL) can time out waiting for
    BRCMF_E_IF_DEL and call brcmf_remove_interface(vif->ifp, true). Once
    RTNL is released, netdev_run_todo() frees ndev/ifp, and the waking
    fweh worker runs unregister_netdev() on freed memory.
  - Independently, fweh.c:314-319 reads drvr->iflist[emsg.bsscfgidx]
    without locking or refcounting and passes ifp to sleepable event
    handlers while concurrent VIF deletion frees ifp/ndev.

Suggested fix direction:
  - In fweh.c IF_DEL handling, take rtnl_lock() and
    wiphy_lock(drvr->wiphy), re-read drvr->iflist[bsscfgidx], and if it
    still matches ifp, call brcmf_remove_interface(ifp, true) (matching
    core.c:1541-1547; calling with locked = false under RTNL deadlocks
    in unregister_netdev()). Handle or refuse IF_DEL for bsscfgidx == 0
    (or guard rtnl_lock() in brcmf_del_if() with if (!locked)), because
    core.c:965 takes rtnl_lock() unconditionally for bsscfgidx == 0.
  - Reference-count ifp across brcmf_fweh_call_event_handler() so
    teardown does not flush the fweh worker while holding RTNL (which
    would deadlock against IF_DEL handling).

2. PCIe threaded IRQ iflist[]/mon_if UAF and mon_if ordering bug
----------------------------------------------------------------
Root cause:
  - brcmf_pcie_isr_thread() (pcie.c:1112) is registered via
    request_threaded_irq() (pcie.c:1154-1155), so it executes with BH
    enabled and preemption allowed. It reads brcmf_get_ifp() and
    msgbuf->drvr->mon_if (msgbuf.c:957, 968, 1200, 1250, 1262) without
    rcu_read_lock() and without teardown calling synchronize_irq().
  - In brcmf_del_if() (core.c:962-993), drvr->iflist[bsscfgidx] and
    drvr->if2bss[ifidx] are cleared at core.c:990-992 only AFTER
    brcmf_net_detach() / kfree(ifp), so adding rcu_read_lock() to
    readers alone would still leave the UAF open.
  - Similarly, brcmf_mon_del_vif() (cfg80211.c:974-976) calls
    brcmf_net_detach(ndev, true) (running synchronize_net()) BEFORE
    clearing cfg->pub->mon_if = NULL at line 976.

Suggested fix direction:
  - In brcmf_del_if() (core.c:962-993), clear drvr->iflist[bsscfgidx]
    (via rcu_assign_pointer()) and drvr->if2bss[ifidx] FIRST, wait for
    an RCU grace period (synchronize_rcu()/synchronize_net() or
    synchronize_irq()), and only then detach/free ifp/ndev.
  - In brcmf_mon_del_vif() (cfg80211.c:974-976), clear
    cfg->pub->mon_if = NULL before calling brcmf_net_detach(ndev, true).
  - Protect msgbuf.c iflist[]/mon_if lookups with rcu_read_lock() and
    rcu_dereference(); in brcmf_msgbuf_process_event() (msgbuf.c:1209),
    end rcu_read_lock() before calling brcmf_fweh_process_skb(...,
    GFP_KERNEL) (passing msgbuf->drvr) or switch to GFP_ATOMIC so a
    sleepable allocation never runs inside RCU.

3. Duplicate IF_ADD skips cleanup and NULL-derefs P2P_DEVICE
------------------------------------------------------------
Root cause:
  When drvr->iflist[bsscfgidx] is already populated, brcmf_add_if()
  (core.c:894-906) logs ifp->ndev->name without checking ifp->ndev !=
  NULL in both the ifidx != 0 branch (core.c:897) and the ifidx == 0
  branch (core.c:903), causing a NULL pointer dereference if the slot
  holds a non-netdev P2P_DEVICE. In the ifidx != 0 branch, calling bare
  brcmf_net_detach(ifp->ndev, false) (core.c:899) instead of
  brcmf_remove_interface() also frees ifp->vif while skipping protocol
  and p2p/btcoex VIF cleanup.

Suggested fix direction:
  Guard ifp->ndev == NULL before logging ifp->ndev->name in both
  branches (core.c:897 and core.c:903), and replace core.c:898-900 with
  brcmf_remove_interface(ifp, false).

Reproducer and patch status:
  Identified by static code analysis; not yet reproduced on hardware and
  no compiled/tested patch or Fixes: tag is attached yet. Trigger
  outlines can be shared privately with the maintainers on request.

Best regards,
Damian (kaczordodgers)
