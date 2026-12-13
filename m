Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797144359;
	b=waHcobxIKgJSXhQMpQfM+unPPbkFm7lyIKZdj96PSnAF2yXdHDIA/j5KFZ/CP/jpFbQx
	 ZUJYN0dG8ibj1RK4MvY9xbhAJ0dHkxkarO666P25pq8bpCd4TbXFIcijJ278cecCqcawk
	 AqoSVDrRFdT/3pnZg3+IIIJSVSPrJwha/Y+W6iXfWBnZxgP2l73HcAUs6much4hVX/ksM
	 RYRB/fvBt6IKuO+9d+/DvN3jPMGAflgPT8YYny5+BBKs5rY7dC4Vxy+q02hxsP9onbx66
	 i/SnwBCIrCRKhcHyWDsV5kdyXIwfmlalAABzPmIKR9rlQnPRSQ6X25dGlVqBCWtBh1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144359;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g4g4+/HJ1bW1AZiyoYgzSp4SpA0WYee90Nj5BDW6bGw=;
	b=5GAZ3i+PRNsCMzInYTgCcUs760yg1p5qK62qDwyj0WyCmSvtRmKhDGNE7zApytS+s0+P
	 R67YWPXuF9ZgAtwQPDFoCLEqfb6HGTO9jyhyD9ipKHAusVa78WW4HM224AKfM8QOFr+OC
	 AnfzN9+V9ml5fJI3bAd3LJ4wIM8YqUGdoxcbsOFMFcCfRLWFzFIgpiOaWqFgcKky9wamX
	 CAWqMl9b+XeRltPKwBgopn2t1V+ThrZ2Dlk3m840o3fz6AwKQbNzqYOzIEezhBLDQby7I
	 ejgXyS1nupkLkMEW4fGaYoQmyMa57aEhr8zWn9bQlcXFLAYqtkkzqQsOM92mrIMzTxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/NX84Kp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D70E606A31D
	for <linux-wireless@vger.kernel.org>; Sun, 13 Dec 2026 06:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/NX84Kp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797144358;
	b=r2wy96PXW8qwQNzOHy/H1EgN0vU1FdKMiW66BxQntPHnPxxSDL6gwW+5ZxP1IqSv/6gn
	 sBxyEhLoduRZEaGatSCZLcRSUgBPzjGi2uAGobz6N5qclSPw32IA431tlBoDkDdciqdZ4
	 4dPV1CGI7BjmhbPYox8QUSBR0I/78mzysPeNT15sXX7Hl/hIjLhzaXPz625PpOWF3RqZ7
	 GJaz4jKiP9IGVIK0tfPxpfzEFUkYF8xfwVPD6wzfnaV8/b40zi1MbRTEb9nuB2xYi2ul3
	 WuxFKlgXH5yea5BHeRSMrN1L9ZO8CDTQGnc0Oxx1XyKWlKqtLp2y2kpTU+oT8SZmzhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g4g4+/HJ1bW1AZiyoYgzSp4SpA0WYee90Nj5BDW6bGw=;
	b=Hgw38jn/1uYDDC2LOgleCRxjuARQnaJ5ctwbUvdjDBBsuy7uaVhEVm/0w55nQxwDCkO8
	 Pg7KsOnIdkPAntthNEQZOEta1FaOypLQrVJWcazGTi2FCDzflCuH2rdCh211bGuGPw7Uc
	 RlkZ07kxMg2oatMZmZOdvZAqmUQXFXYz5AeRygEhd823zWaHN48zat/rJ6NKXcImtMq+u
	 B2qd1MJJ7mWWsNazCqCnJciBsTEY3O8lURl9rvijJhTodp2V88L9G8Dlr110Njg9Z53/d
	 2DBesz2SzmNL7LLSHxHcZkeOgAaEno3eC7CnYdhzB6kTIfbjIj0W5fyp3WuVXm529ew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C9E21F01562;
	Sun, 13 Dec 2026 06:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144358;
	bh=g4g4+/HJ1bW1AZiyoYgzSp4SpA0WYee90Nj5BDW6bGw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=C/NX84KphTGq95qRgpkCENIRZKf5FrGrEuc/Auq4SfLQfEb/vuEZbVfD7tRV9CCjV
	 sBKFDj8E+o/O/s09Hv7JkJZIufKkT4HrJegMO8Wrcll9ujlLHb7aEpHnralFUznSm5
	 CkgpGd+M67fkDxIwoy0NMbvnwEnQgZJW0rMcgUSxH4jSX7N6tdVhsbo5u1GDdJmFgU
	 LGfw2zTfTzl40M4T8PLCSaSxQ+QmbTllNyPsmbGB70GeZin+axtXBXRFgs6r106Ajf
	 Sd8pi0JJIXHBHpAsvnVVkYfr1wTlTrXsh2yTF83bvT8fJXZ02udsj3+NbO789Os8Dc
	 L0AyqsAAneXKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E64A05322F;
	Sun, 13 Dec 2026 06:45:57 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 14:45:58 +0800
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8821ae: fix the thermal delta
 clamp
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-rtl8821ae-thermal-delta-v1-1-e5c11bce8f87@gmail.com>
X-B4-Tracking: v=1; b=H4sIACU/HmsC/3WNzQ7CIBCEX6XZs5sINoq+iumBn0UwiGZBbdL03
 QU9e5yZb2YWKMSRCpyGBZhescR7bkJsBrBB5wthdE2D3Mq9kGKHXJNSUmjCGohvOqGjVDU6ab3
 xo1OH4wit/WDycf4un4HrGzPNFaZfUp7mSrb24c4aXQgN62xDt/5ddAzW9QNQ0zCQtAAAAA==
X-Change-ID: 20261213-rtl8821ae-thermal-delta-d2cfbf4d8794
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, linux-wireless@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797144357; l=1654;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=RLkL9Jz3E0vgSn5TxKAeFO75bQsoAG5aAxh2B1HLZAw=;
 b=g1ZmvAzdC81neodHbkaqqyAqt8Mq3nZklktvgCuP+UjKSiQ84Mt1uYUG75DXX0+E4F0drnkNy
 cmaqfaZTE5wADYJirs+WiyGLygvA1ZTXlhKy0Qyl9WWcHp27160/4hW
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

rtl8821ae_dm_txpower_tracking_callback_thermalmeter() limits the
thermal delta to TXSCALE_TABLE_SIZE - 1 (36). The delta swing tables
it indexes have only TXPWR_TRACK_TABLE_SIZE (30) entries. A delta of
30 to 36 reads past the tables.

Use TXPWR_TRACK_TABLE_SIZE, as the RTL8812AE path does.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: 21e4b0726dc6 ("rtlwifi: rtl8821ae: Move driver from staging to regular tree")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c
index 0e8547a29f0a..a2471b7e7450 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8821ae/dm.c
@@ -2117,8 +2117,8 @@ void rtl8821ae_dm_txpower_tracking_callback_thermalmeter(
 			(thermal_value - rtlefuse->eeprom_thermalmeter) :
 			(rtlefuse->eeprom_thermalmeter - thermal_value);
 
-		if (delta >= TXSCALE_TABLE_SIZE)
-			delta = TXSCALE_TABLE_SIZE - 1;
+		if (delta >= TXPWR_TRACK_TABLE_SIZE)
+			delta = TXPWR_TRACK_TABLE_SIZE - 1;
 
 		/*7.1 The Final Power Index = BaseIndex + PowerIndexOffset*/
 

---
base-commit: b866fd20c9077c979a6269594f9cf7f77df09119
change-id: 20261213-rtl8821ae-thermal-delta-d2cfbf4d8794

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


