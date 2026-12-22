Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965386;
	b=umd/qzfnS1fyNe4To8HJSMYB1CHZpTfFvmFqaYOePPG5t14/3kgXAeBgwUwZ82ZeYSBt
	 peMeSbBV5uI6eapENMVK70nnRYDy7ds4WlIp9eW0L5PRponmg9JiLk+MwEI7YPsIgiJoW
	 A230SYcM8UVqJJCF8FLvg7AbInC+mjxZp1WYJFdpABIUML0fxeAQvmiP8iusYS+N/gsRj
	 dbv2ijG4wMoXB4pZ4WcNRGYTq+3PLuVduZ7ZcYIgFGqGRt38y9QcXRPNeYLjsLtETQhpf
	 ty0OD+Li3Jy7EQXqnneWDXeb82axMW2oBsa8o7aQZv2/cLkHiWY9uUz7G5YDnPsS6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eEzgU1DgjvxIXpuGKhKQxBYltk2oa2DoraRnmD/d7yI=;
	b=YGjl9peUhMhaESktZyPR28G8qAUWP4oUZRMFRzgpivOo763Lg3qYKPlu7irmcmdqgeiN
	 xH0T5id0rURzTctGD0vKIA3Uc3Sr/i/Si3FeXq375o1KZUuCXJYels0fhIdGuD7wg28Ij
	 qK2zTlt8mxys6b66oIPLBDU6yNJi1rKOpcopcyZxkTiqyFMW1dIKoA7FBBooIqVIStwbY
	 2ANspHQN89+iEFJ5emFS+W3So0CiGcQtw+ndMkvvV6ZRoEkM9+363z7qyo9qgQgiaau56
	 BNpUrstSwAf4Zp+Y0/ZGI36NlSRlldx4YbQNKTS+OCS7Kdoes3IStu7hY0tDIh4pwxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOBvRhVo;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3277C606A6A1
	for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 18:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3277C606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOBvRhVo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso766352f8f.1
        for <linux-wireless@vger.kernel.org>; Tue, 22 Dec 2026 10:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965385; x=1798570185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEzgU1DgjvxIXpuGKhKQxBYltk2oa2DoraRnmD/d7yI=;
        b=JOBvRhVoDY1AfUf4HZcYbavjIoGexXwmxAxUW7veFwv1Tx4qgeRw2Dih62yXB5S1Vj
         rP0CVJZ1sw3bBxCuyE9OFaSKTC0KTCwAUZB1BG2RHv33aKsXDJ6yp5klUvwFKg4uLuGq
         w+FiYUGPbMZRC07DRciDs/mA6BPzkyMDpTADcj2uktQuffBFVeRC3MuF+wcfPc9YryM0
         55oK4I/R/EL8x3BiKT0K7V9exYszabgw730ASXx10CmZ+h3jlN04fv3r9gJfObq36+KS
         hx5wCr09eFbVJyX7qx75PCNjlfFv12MNixKvf+KQVxkHdRIUL/kQzOG53kABEfl6d1/R
         UN2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965385; x=1798570185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eEzgU1DgjvxIXpuGKhKQxBYltk2oa2DoraRnmD/d7yI=;
        b=gbfU+EjCDWr6VZEE32LGfdkJqhJnP2vDSR2vY3U5qCVNxDcOnqnN1N5AC5FUpOCFQP
         U58zV3uoHDqEqDqQENUNj2NqB3pE1tcIv+mX56/zOyO2EFknvIEbGGIV0dCNa15BQgfS
         NRdunnz08hku9hdeVEN4yBrEfr4gin7dmL5AEjxtODt55omYOIPbgm3HCdgBQq4G91sS
         /C1jBjACx65tMDZPmPgnNpGsqc941R1HhLblpzLa42rHxkwhPlK4ikV+sQpvMdB7tTU9
         /8ZuzrNjBHpXZpZbm1DBjAyKsHDlvphRnuJiECc6Ie8xe0rvFjyab6qeLcn2xR0mDbki
         1sYQ==
X-Gm-Message-State: AB4q+uFx867BH5fCjzstkUPZIVIiUMHoelmYKUx+lG85H7M6I80fVQWl
	5rqXsGUBH8K9ynnldQYDiUVvzwgLIEI6enZadbS56FjhnmN0A64mHeKF
X-Gm-Gg: AZFdTZd/9iIJe2Re9dJmxFQyQSJm822itc4kMenn7Q+V8O45NerwtTvH1A6O1pkCHGS
	d2QyRG9OFJXut2+XAKUCrkiPO4ptBXAvBknViTvSUDE2BCVNtuwfk3bSmVRN1wK+ttw7yWvFig8
	gpWekLcJbsdKfDeIbDuNMP1ZNNscVEyTWm4u7uDEMRQl8i7wg/IioEvyk7BnjEQHf6zx4ADOD9D
	Z0LkZo6lJCRqoVFeZMjmENd0gJnkhDMUuMYzI+93/AxDzp2IDG5BCcU7ktjTO0nOWFTNu7yYOT9
	LJuMb7JfSwR19W8CQYsfyoXarEXm/Re8BjNopISoM/Oe7v6Mr/ajLGJe+2VD6v2HnaczHqchlWW
	Dyp5h17363ZeJYE7qrAHDmLySzkO9c6nFKw994w4VKZ8O7hwarN5dsm/0/tO3epQfB41h8Xn/EB
	Qdi8oxjL5l0WB3e0qydl/gyRHk1IruFpU4UxCDzG/HqiLiIH+7uK0/oicy0nOV01+sxlIoPVYqN
	tQl65tvcU+p+qPw8HcXD22UY88PaX1xKSl+xZWHpsebMod9seBbrdGtttGM895rUd9EbmLq378g
	DBgal/DpqcD3GzHOuXrUgapajqojpTfmEb8W2KnfAaMeNaadnKjvxAABb5FMr0uvSm7YIOUEqST
	ImLVkjN2GCR+V21ZH1PQ3k3kFIfgp5ZpaMcn5OQYhH4b03c4+bAyqJNkSEZ7VAvJcSSKoRXSJ2c
	BHDYuvtMPK6TBlNxQ00LL2a39lb25FqJ7adjZM/HiqwjkkpGtlnddiJ2QWECU/2b+vhIO/RVFoM
	U4=
X-Received: by 2002:a5d:5d0c:0:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4f00dee9088mr5294477f8f.25.1797965384503;
        Tue, 22 Dec 2026 10:49:44 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:44 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable+noautosel@kernel.org
Subject: [PATCH ath-next 5/7] wifi: ath6kl: hold RTNL while ath6kl_stop_txrx() removes interfaces
Date: Tue, 22 Dec 2026 19:49:39 +0100
Message-ID: <20261222184941.63865-6-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
References: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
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

ath6kl_stop_txrx() takes an interface off vif_list before it takes RTNL.
If user space deletes an interface at the same time, both can remove the
same one, or the deletion can free the next entry of the walk. The
deletion can also still run when the WMI is freed.

Hold RTNL for the whole loop, and refuse a new interface once
DESTROY_IN_PROGRESS is set. When the loop is done, no deletion is running
any more.

Fixes: 55055976fe15 ("ath6kl: Implement add_virtual_intf() and del_virtual_intf()")
Cc: <stable+noautosel@kernel.org> # part of a series, not tested alone
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/cfg80211.c |  4 ++++
 drivers/net/wireless/ath/ath6kl/init.c     | 10 ++++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index b7391d130..bd5ecbdbf 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -1599,6 +1599,10 @@ static struct wireless_dev *ath6kl_cfg80211_add_iface(struct wiphy *wiphy,
 	struct wireless_dev *wdev;
 	u8 if_idx, nw_type;
 
+	/* set before ath6kl_stop_txrx() takes RTNL, which is held here */
+	if (test_bit(DESTROY_IN_PROGRESS, &ar->flag))
+		return ERR_PTR(-EBUSY);
+
 	if (ar->num_vif == ar->vif_max) {
 		ath6kl_err("Reached maximum number of supported vif\n");
 		return ERR_PTR(-EINVAL);
diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index f0e636019..180c442cb 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -1901,12 +1901,18 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 	for (i = 0; i < AP_MAX_NUM_STA; i++)
 		aggr_reset_state(ar->sta_list[i].aggr_conn);
 
+	/*
+	 * Interfaces are added and deleted with RTNL held. Holding it here
+	 * keeps ath6kl_cfg80211_del_iface() from taking the same interface or
+	 * the next one while list_lock is dropped, and once the list is empty
+	 * no deletion still uses the device.
+	 */
+	rtnl_lock();
 	spin_lock_bh(&ar->list_lock);
 	list_for_each_entry_safe(vif, tmp_vif, &ar->vif_list, list) {
 		list_del(&vif->list);
 		spin_unlock_bh(&ar->list_lock);
 		ath6kl_cfg80211_vif_stop(vif, test_bit(WMI_READY, &ar->flag));
-		rtnl_lock();
 		/*
 		 * The netdev notifier of cfg80211 takes the wiphy mutex to
 		 * close an open interface, so close it before taking it here.
@@ -1915,10 +1921,10 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 		wiphy_lock(ar->wiphy);
 		ath6kl_cfg80211_vif_cleanup(vif);
 		wiphy_unlock(ar->wiphy);
-		rtnl_unlock();
 		spin_lock_bh(&ar->list_lock);
 	}
 	spin_unlock_bh(&ar->list_lock);
+	rtnl_unlock();
 
 	clear_bit(WMI_READY, &ar->flag);
 
-- 
2.54.0 (Apple Git-157)

