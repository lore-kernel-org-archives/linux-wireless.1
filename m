Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461998;
	b=pubvLcnI4bigd6elpvuZtBXRJqY6lKqR1pt0lkYMqYb/mZqBCkNEvKBxss0UR3SRr0XE
	 T9iSJipc1MmodE/7jtxmY0s4l1vFq/9+t7WLf2f77c1MXOoRI48qDUrY6cd9ABD9Vkvu1
	 JOcYbnHyRfczA0un+fQAVit1V0oP4y/IvC2uthU4rr/kzoUFezeumTS+iiKjwRXbzeuqp
	 RAPWVjtNFQF/N6+EYKgmN6gRq4E8cDA6+nyPoiooHIovtjkSfksiwjzmVxFS61msJucgY
	 z0c5eiRIGs/5JiIg9rXAd+P3gVawokEKA27pAIQX805YdTjZwj6KR/TaJ9wJaNhKvlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461998;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pfF/m74il3yNIEdEVjeInjDvfkWg9hpGK204DcTTAAY=;
	b=Gzpm0E8XsdvoVLid2Mo4W/vGfynKQl33jlrx8TRzUWB58UUv2vNSi5m30LZXlN8dggI6
	 8OF4gPYyC/ks6lJ2o9CpyJCcnlGOsz6d6TYHHfOSaNXoKn5QQSwRAnFS1exJZctohQpcp
	 AKPAmUePKag5s2erKAisw2DZB2rK8Dzk11pGNKDjaqzeow811hSOda7Eng/bjW0foHFle
	 Nj+pRQVI7Mj9aAMDiMU1vMVsQ57djP0rIUwuYP32F559RWqevH0/Uj755K6ClkvcjJTyK
	 xMYn1j5fByy92ih1PezRSk5DDIAhiuNXgK2atm73nJaqyIbysU4upXP+0nRgCMXikDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=t3b5p85n;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C105606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 12:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C105606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=t3b5p85n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798461995; x=1798721195;
	bh=pfF/m74il3yNIEdEVjeInjDvfkWg9hpGK204DcTTAAY=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=t3b5p85ndgrhnVPjC10EUsqaFUtNuj9Zb+GagHvU67OKlcH56/pOdu7FB+NbR3POF
	 lh/9CZM0LwoG2XnIAguXYtW1QRUC7KM+SDRmLlis8mT151IQ9OXCbYs0AHnf8620Rt
	 WZFKW7PFcfT6jJMiOXc30kpyaXn030cin8Ub22wAbUVmPWt6yXyKjjttNoYsuh+P5L
	 sfsXox+g9nS5LIiVi7BnwoC1Texa6KItjHYsL2tBphOEwGVALj+9mzLqanwdrL1HGO
	 yEAfc5cCLU/yEkC5/ayZ99TTmpjTNRewdpZacJ/tFTOloEMrHd/82fvV5kZKHD4Kw3
	 6OJstWX4mCjUA==
Date: Mon, 28 Dec 2026 12:46:28 +0000
To: linux-wireless@vger.kernel.org
From: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
Subject: [PATCH] wifi: brcmfmac: fix 2.4GHz HT40 capability announcement
Message-ID: <20261228124631.1248-1-robin.cohenselmon@protonmail.com>
Feedback-ID: 36477489:user:proton
X-Pm-Message-ID: 011c5b6fe9231be6f0dc1c049fc40acdd3f631f3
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

The firmware defaults to 40MHz disabled in the 2.4GHz band. To expose
HT40 to userspace anyway, brcmf_cfg80211_attach() forces
IEEE80211_HT_CAP_SUP_WIDTH_20_40 into the 2.4GHz band capabilities and
then tries to enable 40MHz in the firmware via brcmf_enable_bw40_2g(),
clearing the announced capability again if that fails.

The firmware only accepts bw_cap changes while the interface is down
and rejects the set at attach time with BCME_NOTDOWN, because the
firmware interface is already up by then. The announced capability is
therefore always rolled back and 2.4GHz HT40 is never offered to
userspace: hostapd refuses HT40 configurations with "Driver does not
support configured HT capability [HT40*]" before even reaching the
mandatory coexistence scan.

Attempt the bw_cap set first, exactly as before, and only when the
firmware rejects it (firmware errors are mapped to -EBADE by the fwil
layer) cycle the interface down/up around a retry, following the
pattern already used by brcmf_p2p_set_firmware() for the apsta iovar.
Devices where the direct set succeeds keep the exact previous
behavior, and transport errors are returned unchanged. This function
is only called from brcmf_cfg80211_attach(), where the firmware
interface is up.

With the retry succeeding, the announced HT40 capability is kept and
obss_coex gets configured (BRCMF_OBSS_COEX_AUTO). This does not bypass
coexistence scanning: hostapd's own 20/40 coexistence scan still runs.

The down/up cycle happens at attach time, before event registration
and netdev registration. The driver's cfg->dongle_up state is not
touched by the cycle (it is false at this point both before and
after), matching the pre-existing firmware/driver state relationship.

Tested on Raspberry Pi 5 (CYW43455, SDIO, firmware 7.45.265, kernel
6.18.65+rpt-rpi-2712). Before the patch the bw_cap set fails with
BCME_NOTDOWN and the 2.4GHz band is announced with capabilities 0x1020
(HT20 only). After the patch the set succeeds on retry, obss_coex is
configured and the band is announced with 0x1022 (HT20/HT40). With
hostapd v2.10 configured for 2.4GHz HT40, the coexistence scan runs
and completes, and hostapd falls back to 20MHz when overlapping BSSes
are present, as the 20/40 coexistence rules require.

Signed-off-by: Robin Cohen-Selmon <robin.cohenselmon@protonmail.com>
---
 .../broadcom/brcm80211/brcmfmac/cfg80211.c    | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/=
drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 28a94d9..b993c7a 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -7316,7 +7316,7 @@ static int brcmf_enable_bw40_2g(struct brcmf_cfg80211=
_info *cfg)
 =09struct brcmf_chanspec_list *list;
 =09u8 *pbuf;
 =09u32 val;
-=09int err;
+=09int err, ret;
 =09struct brcmu_chan ch;
 =09u32 num_chan;
 =09int i, j;
@@ -7331,6 +7331,27 @@ static int brcmf_enable_bw40_2g(struct brcmf_cfg8021=
1_info *cfg)
 =09=09band_bwcap.bw_cap =3D cpu_to_le32(WLC_BW_CAP_40MHZ);
 =09=09err =3D brcmf_fil_iovar_data_set(ifp, "bw_cap", &band_bwcap,
 =09=09=09=09=09       sizeof(band_bwcap));
+
+=09=09if (err =3D=3D -EBADE) {
+=09=09=09/* The firmware rejected the set while the interface
+=09=09=09 * is up (e.g. BCME_NOTDOWN): bw_cap changes are only
+=09=09=09 * accepted while down. Cycle the interface around a
+=09=09=09 * retry, like brcmf_p2p_set_firmware() does for the
+=09=09=09 * apsta iovar. Devices where the direct set succeeds
+=09=09=09 * are unaffected. Called only from attach, where the
+=09=09=09 * firmware interface is up.
+=09=09=09 */
+=09=09=09ret =3D brcmf_fil_cmd_int_set(ifp, BRCMF_C_DOWN, 1);
+=09=09=09if (ret)
+=09=09=09=09return ret;
+
+=09=09=09err =3D brcmf_fil_iovar_data_set(ifp, "bw_cap",
+=09=09=09=09=09=09       &band_bwcap,
+=09=09=09=09=09=09       sizeof(band_bwcap));
+=09=09=09ret =3D brcmf_fil_cmd_int_set(ifp, BRCMF_C_UP, 1);
+=09=09=09if (!err)
+=09=09=09=09err =3D ret;
+=09=09}
 =09} else {
 =09=09brcmf_dbg(INFO, "fallback to mimo_bw_cap\n");
 =09=09val =3D WLC_N_BW_40ALL;
--=20
2.56.1.windows.2


