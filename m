Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769525;
	b=5Y+PJLbeU+K+XPuSJaHRSx6UZ+WWNHyL+AWxDH7O6uMlENsm9nbRDvUskakvBZec68Me
	 ozud1u0fQ16Bif6OGhLi41f/EA9IWfycOaf1oT419RE/8OrpYZusUGML+spYZPs218il8
	 0vLsveAoOwReTFjS4jYZZX/v8PcN6mpa8CPQL+VEMwdIHJi+J50hr4KYh1uYiODu3KJnT
	 T8hVPavlNBZ323a+JDnRBWwnzH74AKnOPBfZkr5Y78E0vxZu9LZpxoXSnUM/N8Ub3XnsW
	 WskPV2gptrkEhYwgtDw6Z6/ZClG6nvv/7Tpr45myTkP5equkywh7G8zPBlXdK3VYvmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769525;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZbGY/s512RVYLwVNGzQfI35fItp6uXscpzY1TQb1bPw=;
	b=gWKn2I6BgpgMVXRjOAnmq5zK5Npyz+3l8pRApycxh8CkNyXJbDa4vMSgHgzWkyK/j/u7
	 UfXWHc/jf9o+s0kzd4PKydBTdOWfF/aMvvfn14jIyW95E3LQ5fVl8tmuC/Z6hSH6w7Lb9
	 4pLniyMsSItKY0hqp/3/k/iPTk1tj7giJvcxaaHnl9q3odFzVKZtEelb8Vr1f/xLj+gug
	 bmtsX04ypIbIS9bMlZdMMIOwxppAWTLOVG46WsSQXrsqID8lp+fadni9s0cl0VinUZk6Q
	 QRqGXq5VoFefV+lBjFP03jkQxgMC4y/H7nRtjeiGTludh1HlhLW5wx52LFUTLvU2/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AKN20UmW;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D32606A31A
	for <linux-wireless@vger.kernel.org>; Sun, 20 Dec 2026 12:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AKN20UmW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797769522; x=1798028722;
	bh=ZbGY/s512RVYLwVNGzQfI35fItp6uXscpzY1TQb1bPw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AKN20UmWS61Ep2t8m6gxmbL5b+n+hn2eG/CCEkjoRLRbbNKY4QoYzaUPgpsT6H2ic
	 G4lsiS/f1J43cY3bT/I/ruZivZjeX/bhsgVGcbgX1go7Mj9q/5wX4hYNpPSi7cXZTX
	 +iKXvbjuXpQEvHwao+TLsG8/bMMqrstYUsSR8Z7hOKkcZmMT3DoVHfBCmyeV4qyB1D
	 CAmPT5h3iRStOQn9I45kCplc3BTdW1O9z1rokSyPtP771YvKy3bBxBls67jRHvI7FG
	 GK+OCvtkjjvJLI6E7ONRIc3pXeq43SbZWa2fJBlSlmgPJzWYTKFyMl5/nr5oNqMCBR
	 GtK1L3oRGo3Jg==
Date: Sun, 20 Dec 2026 12:25:20 +0000
To: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
From: LordSpoon <lordspoon@protonmail.com>
Cc: "pkshih@realtek.com" <pkshih@realtek.com>
Subject: rtw89: 8922ae: invalid kfree() in rtw89_regd_setup() corrupts slab at probe (Lenovo ThinkBook 16 G7+ AKP)
Message-ID: <lf4dTZypfiTNx96pEJvaBSCPh7wf_Jby3MhL9RG8g8Ta06Imm4TIAPCAFJTN0bPFPfDNFDwRSP2YGPYNVj1ax4dgqSLQGwqpWJnKYiCAE_A=@protonmail.com>
Feedback-ID: 102287389:user:proton
X-Pm-Message-ID: daa235a185c7959b2a0f1c49279409e86adf1df0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On a Lenovo ThinkBook 16 G7+ AKP (RTL8922AE), rtw89_regd_setup() calls
kfree() on two pointers that are not valid slab objects, every time the
driver probes. With slub_debug=3DFZPU, SLUB reports "Invalid object pointer=
"
and refuses the free. Without slub_debug, these frees corrupt the slab
freelists. The system then oopses at random, seconds to hours later, in
unrelated subsystems.

Hardware / software
-------------------
Machine:   Lenovo 21TJ (ThinkBook 16 G7+ AKP), AMD Ryzen AI 7 H 350
BIOS:      RPCN22WW 12/26/2025 (also seen on RPCN18WW 06/26/2025)
Device:    RTL8922AE [10ec:8922] rev 01, subsystem [17aa:4922]
Firmware:  rtw89/rtw8922a_fw-4.bin, version 0.35.80.3 (8ef4f0cf)
           linux-firmware 20261019 and 20261124
Kernels:   reproduced on 6.18.67, 6.18.68 (Arch linux-lts),
           7.3.6, 7.3.7, 7.3.8 (Arch), 7.3.7 (CachyOS)

The BIOS has a duplicate _DSM for the WLAN device. This is logged on every
boot, shortly before rtw89 probes:

  ACPI BIOS Error (bug): Failure creating named object
  [\_SB.PCI0.GPP5.WLAN._DSM], AE_ALREADY_EXISTS (20260408/dswload2-326)

rtw89_regd_setup() evaluates this _DSM (rtw89_acpi_evaluate_dsm() appears
in the stack on 6.18). I suspect the error/cleanup path after an
unexpected or failed _DSM result frees pointers that were never allocated,
or are not at the start of an object, but I have not confirmed this.

Report (7.3.8, slub_debug=3DFZPU, reproducible on every boot)
-----------------------------------------------------------
BUG kmalloc-512 (Not tainted): Invalid object pointer 0xffff8b53f91f8238
---------------------------------------------------------------------------=
--
Slab 0xfffffa9f84e47e00 objects=3D21 used=3D20 fp=3D0xffff8b53f91fbe00 flag=
s=3D0x17ffffc0000240(workingset|head|node=3D0|zone=3D2|lastcpupid=3D0x1ffff=
f)
WARNING: mm/slub.c:1269 at __slab_err+0x19/0x20, CPU#10: (udev-worker)/537
CPU: 10 UID: 0 PID: 537 Comm: (udev-worker) Tainted: G    B               7=
.3.8-arch1-1 #1 PREEMPT(full)
Hardware name: LENOVO 21TJ/LNVNB161216, BIOS RPCN22WW 12/26/2025
Call Trace:
 <TASK>
 slab_err+0x6c/0x8b
 free_to_partial_list.cold+0xe7/0x144
 kfree+0x236/0x430
 rtw89_regd_setup+0x4c1/0x840 [rtw89_core]
 rtw89_core_register+0x2dd/0x970 [rtw89_core]
 rtw89_pci_probe+0x8fc/0xb30 [rtw89_pci]
 local_pci_probe+0x4a/0x90
 pci_call_probe+0x55/0x150
 pci_device_probe+0xdb/0x180
 really_probe+0xe9/0x3a0
 [...]
 __x64_sys_finit_module+0x7f/0x110
 do_syscall_64+0xce/0x580
 entry_SYSCALL_64_after_hwframe+0x76/0x7e
 </TASK>
FIX kmalloc-512: Object at 0xffff8b53f91f8238 not freed

A second report follows immediately, with the same stack except for the
caller offset:

BUG kmalloc-192 (Tainted: G    B   W          ): Invalid object pointer 0xf=
fff8b53f8b9b078
 kfree+0x236/0x430
 rtw89_regd_setup+0x4c9/0x840 [rtw89_core]
 rtw89_core_register+0x2dd/0x970 [rtw89_core]
 rtw89_pci_probe+0x8fc/0xb30 [rtw89_pci]
FIX kmalloc-192: Object at 0xffff8b53f8b9b078 not freed

On 6.18.67 the same pair appears at rtw89_regd_setup+0x1fe and +0x206, with
rtw89_acpi_evaluate_dsm+0xa5 in the stack.

Impact without slub_debug
-------------------------
Over about two weeks, I saw random oopses, typically NULL dereferences or
LIST_POISON (dead000000000100) dereferences, in unrelated code:
  - snd_ctl_release, snd_card_file_add, snd_ctl_led_register (ALSA)
  - __uvc_find_control (uvcvideo)
  - devres_for_each_res via dev_cache_fw_image / fw_pm_notify at suspend.
    This left the machine hung with the lid closed.
  - bio_endio via btrfs clone_write_end_io_work, after btrfs
    delayed-inode.c:1420 warnings
  - find_entry (sysctl, netns setup), wq_adjust_max_active (btrfs worker)
  - a process left spinning unkillably in kernel space

memtest86+ passed. Booting with slub_debug=3DFZPU, so that SLUB refuses the
bad frees, removed all of these. Since then: about 4 days, 18 suspend
cycles and several reboots on 6.18.68 and 7.3.8, with no oopses.

Second issue: resume failure (once in 18 resumes)
--------------------------------------------------
After a short suspend that came straight after a spontaneous wake (6.18.68)=
,
the device stopped responding on PCIe and did not recover until reboot:

  rtw89_8922ae 0000:61:00.0: [ERR] PCIE SER clear polling fail
  rtw89_8922ae 0000:61:00.0: failed to read PCI cap, ret=3D134
  rtw89_8922ae 0000:61:00.0: xtal si not ready(W): offset=3D90 val=3D10 mas=
k=3D10
  rtw89_8922ae 0000:61:00.0: mac init fail, ret:-110
  WARNING: net/mac80211/util.c:1821 ieee80211_reconfig+0xc1/0x1b10 [mac8021=
1]
  ieee80211 phy0: PM: dpm_run_callback(): wiphy_resume [cfg80211] returns -=
110
  ieee80211 phy0: PM: failed to resume async: error -110
  (then "xtal si not ready" / "mac init fail, ret:-110" every ~3 s)

I can test patches and provide acpidump output or full dmesg on request.

Thanks
Jerry Tao
