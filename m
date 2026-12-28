Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460158;
	b=zEAD0MIbG42aIUw5lHII6wBDL6iv66MVKx8MMAZFaAiE5k7Bmk9xJOwFDn6XQH0ctung
	 9ujj0CNAEtB/9nWw6GaC1ZWEE+eLF7Qf62KYBqTKwoEl5tc+edSLSKFX1v3d2BrxajgNt
	 YZt02VmRSarZ8OjJiZIr53tArP01cJJAR8/gtxKYBGit56OrXGqGcqg72mb1ceoI6LxSz
	 R0kky5Vr3uB7PVFYuvPw2mwlvtFyAtWMohG8yF/GQeBm/TreJvxR9tU3gNiRDPnZxcMbV
	 DDbWCc/aOdBwF6OyYqjPzOy24bsBa3U8r8MGh26cQr/KB0r7Twqzeo9ExmbtlpUf03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460158;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HAcShlaj84yYwUSxWfgWVsSEXOAMrvivSmB50y42DRs=;
	b=3RnFx/FYTyF75/+RpiB6lgI+M0tgzqVhTLvDhIzB8DzIW7ByHA833DQNmtgWa6Ws+7ma
	 zhjFIBwYBDUfS0dL/TJH7Bh1DoLBl3QnpQhql+cvUhNjXcK3MY75OqC8nf2O3vUt0gNDn
	 LIJp/bhP5OhHRerLEM98KbBNOCLnBtsiTTzv2Jkacu+Btq/6pBKddd6Ui4g+NWsPpXBKt
	 McHQmimzkac3EMn2W+Heutu9v6EoCVF38VHLyQv6aguMCzHEduxqMDYW4MRj8rjS4/Gj7
	 Jp04H63hWq1dbtWtKUQDCN9vqHdZXGaHjukwz8E1fxQeafWd4MjUOzH0ijH03ENcsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=krhpd1ZA;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FB2606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 12:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=krhpd1ZA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798460156; x=1798719356;
	bh=HAcShlaj84yYwUSxWfgWVsSEXOAMrvivSmB50y42DRs=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=krhpd1ZAdWAZPr27bMLCmeCGFjvBEVsHsaS2+tqq9ayVrYsImTf0HI5STuNx96lSl
	 Y1VEr0qKkLdhVCX9c9EFT/VrQhlp9B6hyMsGsXaKynNvzXtebMeEK3UQ9dYO5NWCkR
	 W+GhUsrTOwbtym+AnJk0fkmy9acOlUOOjGucw54doLjZ405NleL5pWAAW4m/+ks6T1
	 Dq8QfqTf6BGS1YHR0eeaF5WSJH//GSQPurIu4xMJBfOUEqoyNa8LjVzh0cffZ5NYBM
	 6y9f3LqG51Z5cgbFauuk6Zmm4FBJK4OBvBuzhPyrS9Eb7K1iGPkeKtriih6E4T5dhq
	 SGptYv5UtO2eA==
Date: Mon, 28 Dec 2026 12:15:51 +0000
To: linux-wireless@vger.kernel.org
From: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
Subject: [PATCH v2 1/1] wifi: brcmfmac: reset dongle on repeated dcmd timeouts
Message-ID: <20261228121552.796-2-robin.cohenselmon@protonmail.com>
In-Reply-To: <20261228121552.796-1-robin.cohenselmon@protonmail.com>
References: <20261225181825.86423-1-robin.cohenselmon@protonmail.com> <20261228121552.796-1-robin.cohenselmon@protonmail.com>
Feedback-ID: 36477489:user:proton
X-Pm-Message-ID: b0ee208f88b1ba627815cbb6d3c230e6607c95ad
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

The SDIO mailbox crash detection only fires when the firmware sets
HMB_DATA_FWHALT. A firmware that hangs without setting that bit (e.g.
deadlocked command processor) makes every dcmd time out with -ETIMEDOUT
while the driver keeps waiting forever: no reset is ever scheduled and
the interface stays dead until a reboot.

Count consecutive dcmd response timeouts in brcmf_sdio_bus_rxctl() and
escalate to brcmf_fw_crashed() after DCMD_TIMEOUT_RESET_LIMIT (3)
consecutive timeouts, reusing the existing bus reset recovery path.
The counter is cleared on any successful control response and after
escalation.

Build- and load-tested on Raspberry Pi 5 (CYW43455, SDIO, kernel
6.18.65+rpt-rpi-2712): the AP comes up at 80 MHz with the patched
module.

The escalation path was tested with a test-only module parameter that
forces dcmd response timeouts (this parameter is not part of the
submitted patch). This exercises the driver-side escalation and
recovery path end-to-end; it is not a reproduction of a real firmware
hang, which remains untested.

After 3 consecutive forced timeouts, the escalation fired as designed
and the dongle recovered:

[    6771.781864] brcmfmac: brcmf_sdio_bus_rxctl: dongle unresponsive after=
 3 dcmd timeouts, resetting
[    6771.781868] ieee80211 phy3: brcmf_fw_crashed: Firmware has halted or =
crashed
[    6774.401624] mmc1: card 0001 removed
[    6774.619928] mmc1: new UHS-I speed DDR50 SDIO card at address 0001
[    6774.620313] brcmfmac: F1 signature read @0x18000000=3D0x15264345
[    6774.765479] brcmfmac: brcmf_c_preinit_dcmds: Firmware: BCM4345/6 wl0:=
 Aug 29 2023 01:47:08 version 7.45.265 (28bca26 CY) FWID 01-b677b91b

The SDIO card re-enumerated and the firmware reloaded successfully. The
AP came back up (channel 44, 80 MHz) after restarting hostapd, as the
bus reset drops the AP configuration. A single timeout during recovery
did not re-trigger the reset: the counter is cleared both on escalation
and on any successful control response.

Signed-off-by: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
---
 .../broadcom/brcm80211/brcmfmac/sdio.c        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/driv=
ers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index 72dd43b..ee02226 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -37,6 +37,14 @@
 #include "bcdc.h"
=20
 #define DCMD_RESP_TIMEOUT=09msecs_to_jiffies(2500)
+
+/* Consecutive dcmd response timeouts before declaring the dongle dead and
+ * triggering a bus reset. A hung firmware may never set HMB_DATA_FWHALT,
+ * in which case the mailbox-based crash detection never fires and the
+ * driver would keep timing out forever without recovering.
+ */
+#define DCMD_TIMEOUT_RESET_LIMIT=093
+
 #define CTL_DONE_TIMEOUT=09msecs_to_jiffies(2500)
=20
 /* watermark expressed in number of words */
@@ -472,6 +480,7 @@ struct brcmf_sdio {
 =09u8 *rxctl_orig;=09=09/* pointer for freeing rxctl */
 =09uint rxlen;=09=09/* Length of valid data in buffer */
 =09spinlock_t rxctl_lock;=09/* protection lock for ctrl frame resources */
+=09atomic_t dcmd_timeouts;=09/* Consecutive dcmd response timeouts */
=20
 =09u8 sdpcm_ver;=09/* Bus protocol reported by dongle */
=20
@@ -3284,9 +3293,21 @@ brcmf_sdio_bus_rxctl(struct device *dev, unsigned ch=
ar *msg, uint msglen)
 =09if (rxlen) {
 =09=09brcmf_dbg(CTL, "resumed on rxctl frame, got %d expected %d\n",
 =09=09=09  rxlen, msglen);
+=09=09atomic_set(&bus->dcmd_timeouts, 0);
 =09} else if (timeleft =3D=3D 0) {
 =09=09brcmf_err("resumed on timeout\n");
 =09=09brcmf_sdio_checkdied(bus);
+=09=09/* A hung firmware may not set HMB_DATA_FWHALT, so the mailbox
+=09=09 * crash detection never fires. Escalate repeated dcmd timeouts
+=09=09 * to the firmware crash recovery path to reset the dongle.
+=09=09 */
+=09=09if (atomic_inc_return(&bus->dcmd_timeouts) >=3D
+=09=09    DCMD_TIMEOUT_RESET_LIMIT) {
+=09=09=09brcmf_err("dongle unresponsive after %d dcmd timeouts, resetting\=
n",
+=09=09=09=09  DCMD_TIMEOUT_RESET_LIMIT);
+=09=09=09atomic_set(&bus->dcmd_timeouts, 0);
+=09=09=09brcmf_fw_crashed(&sdiodev->func1->dev);
+=09=09}
 =09} else if (pending) {
 =09=09brcmf_dbg(CTL, "cancelled\n");
 =09=09return -ERESTARTSYS;
--=20
2.56.1.windows.2


