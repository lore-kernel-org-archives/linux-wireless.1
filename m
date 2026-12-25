Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222716;
	b=cXtHlO4u/GIWrlK4BKpGREF+7PzbRrbEHd9DlUPKWKoFaeeWc5bVdzIxRmiLL9HMAvOP
	 YT0VKCEtts0247q59AZzBV40f6Njnvo70IM9BWEScu6YoHR8YeYsmCutKW4yO62gYchyd
	 Pbva4bje3/WvwRK7cDBP5ZEzRdw4GtcOY5oYFv3+oejIIolzJVEO7yEseAKRY/6aV4l66
	 kA1PuPX/s0zcmam/AZDY0PD16jFokaTL0X9Ln4qFu45sPx421+NAF7aopYaqoqhZv1UWX
	 GH8WyKjL3VBDAMAj/UjrxXVGcZe7PWjbMyu3R8WrNj+Nniql+5rJl3Mcl7J5EQIHAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222716;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4qu15DjaWvXpEEDstHPhi/XRpqRMTseIwzWjXs1DXi8=;
	b=0tLydO3S2HHeZUoU6rHxblR0RKhnPWszWEJkC4dEAPucNijypScqbjs10sCk5wH4sCxo
	 oX2Rf3b2Nm1C/5dbbW/pPf8WDVM0gy3revJPcIPKnr48C5bjxFWpDDrHZC/xzHu7oj2SF
	 H6SJ4se78QkTfHc+gKC7749lg5VOl4H3/hckYmpMwbsYtLcfg0b0H1KGhE60u+XAWqeXw
	 voYCS5PWpe1QiJAaWkkeUlAV91vISY0ceUR6zXyzc1RUosuVH87B0OcE5NIsjL/1mHLpF
	 WLb9JFtqRftL2gIiJBfYfGM2kkHkCuO/NTGJOEDws4H7clmi2q7OjD9LfYHz+blr3Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=R8QSR3TR;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255F0606A31F
	for <linux-wireless@vger.kernel.org>; Fri, 25 Dec 2026 18:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=R8QSR3TR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798222713; x=1798481913;
	bh=4qu15DjaWvXpEEDstHPhi/XRpqRMTseIwzWjXs1DXi8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=R8QSR3TRgKxaUXqySJuoF67WKknRU15VXlAWFpDabSdZGh8YN1YyMK9+7/N50LnUX
	 0nTGU/HUgbSAe6KEgf97rdq0gdYanNbfMoECbBS6BsrA8NxjkMtsGwZ3EL5G5+WJYN
	 VDpeT79slg28qEu8RRFcjLbk5kj38FWy8GsHFFltwFu5jF8qf4KjlB+CKGKrlnGb48
	 1TDXR7YiFhxykV/YJwMf2RBlKzMzR/BFjwRAqXGA2nnKSazsd9uUPXg6y2TofCn2TL
	 yo6n3esbqnB265ROz2Hc949k7VtNTb/yxbf8Sx0FifZc/baWVudV25DzxFJBjtnnIy
	 j7yL+3llb6tGg==
Date: Fri, 25 Dec 2026 18:18:28 +0000
To: linux-wireless@vger.kernel.org
From: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
Cc: arend.vanspriel@broadcom.com, brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, jc@kynesim.co.uk
Subject: [PATCH] wifi: brcmfmac: reset dongle on repeated dcmd timeouts
Message-ID: <20261225181825.86423-1-robin.cohenselmon@protonmail.com>
Feedback-ID: 36477489:user:proton
X-Pm-Message-ID: dcd7519827246b1d446f856b75601ed2a71131aa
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
The counter is cleared on any successful control response.

Build- and load-tested on Raspberry Pi 5 (CYW43455, SDIO, kernel
6.18.65+rpt-rpi-2712): the AP comes up at 80 MHz with the patched
module. The escalation path itself still needs to be exercised against
a real firmware hang.

Signed-off-by: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
---
 .../broadcom/brcm80211/brcmfmac/sdio.c        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/driv=
ers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index 80bcbb4..7bab7e9 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -39,6 +39,14 @@
 #include "fwil.h"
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
 #define ULP_HUDI_PROC_DONE_TIME=09msecs_to_jiffies(2500)
=20
@@ -484,6 +492,7 @@ struct brcmf_sdio {
 =09u8 *rxctl_orig;=09=09/* pointer for freeing rxctl */
 =09uint rxlen;=09=09/* Length of valid data in buffer */
 =09spinlock_t rxctl_lock;=09/* protection lock for ctrl frame resources */
+=09atomic_t dcmd_timeouts;=09/* Consecutive dcmd response timeouts */
=20
 =09u8 sdpcm_ver;=09/* Bus protocol reported by dongle */
=20
@@ -3468,9 +3477,21 @@ brcmf_sdio_bus_rxctl(struct device *dev, unsigned ch=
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
2.56.1


