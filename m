Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923086;
	b=C4wL+vyvKlUTocWkeIDv8t5Jmi5vzByLFtTDwuZsfWo/PFRbZqVOmSYsKzfZ0AKh+XaA
	 EGSOkyAtf/BjMF+5im+HxuxNXCiL/WGqWQQV2T+c64jVVzx6dPbtLTcKeKRqSbcvAxqJO
	 rGnWNiJ8EA7mthq/XdQoOFPJWMjYl5pFf51axmcuZiCNRWHp6dZtFHpPA0zIZBOCSwhJ5
	 /NOAB3cXGioYHooomZpIA2r1qih8I3C6geHUrCd0arAoJ0MxifdBNihkWHdF3xzcV05UD
	 uNTWdZCjTyKLc3a9SKtgu6D2TEVMuGib5tTLyoRa0rZIufOi+mLi8QyA9nIaUnLUcrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Yft0TECMaK2/eZQ16pkQDwUA7tQ48zezN0rn78WW+LE=;
	b=esLR4mNj6aaQQat0KuVXH1zftCiSzc2S0IszC3f8ZqzOFz3aztBR+RkXn36QdYnEhimr
	 XOwTKWOCsOcHm1mKJTu/EWaGgr6+I3HVVHXjfAd57OGcVJuWgaEy7fju6GKR0f6gfsasp
	 0hiAEzYjxxe3qI3NcTBup/wLcFTTjT1WzsmVk8ql+ljyxd9mbfd5MPcoMn9bUVNRKrry3
	 MUecK8pW1jisOLb8eTHwNeHWaSKzq1vlNkBVjGCUzMR8sKt7fY38S88fLzrkAnH253S0C
	 VghNTN9NBG0fIO9GOod4qycTAS7RVb593q94s8/d+izAqM20t9G3baTRdMvRetGWZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=tEin8VoZ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7945D606A31C
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 03:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7945D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=tEin8VoZ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so949739eec.1
        for <linux-wireless@vger.kernel.org>; Sat, 28 Nov 2026 19:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795923083; x=1796527883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yft0TECMaK2/eZQ16pkQDwUA7tQ48zezN0rn78WW+LE=;
        b=tEin8VoZEMXuWZWaph94e8YAJ9R+c3pTNYSejmgWtmQQTzTOYLrhEt/KdNHYYxsqQh
         sHhGI0c1ZA9SWnJlvlNwMxVfvWL3dh6k2LvIDFNHARhZ7qjmevy3GHfI8miA1jkVMEv9
         WteOWFkJyy5ykUT0Jpa06XuQV6tPFoJJs4ewZBJVBkG2PyR3jt7IL66Sa3Mq56/rjOZM
         ZzaFSBtKPiKFqhAnkTKc8vfScg6fptSjMlffV2x/isHt65ofN8MRq+q/j86YUbPn4zTN
         cC0upuqLJzVbL9wz6FhQ9T5Z+vegDiOLn7GzDfc4E8qPlz3ZtibojBBn3d3EZeNxNeKs
         H12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923083; x=1796527883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yft0TECMaK2/eZQ16pkQDwUA7tQ48zezN0rn78WW+LE=;
        b=r3mkwq6pYbWlX99a+Jv2lKWW4EsMoF+4iUiRInhYjNb2bx/7xI5aZZNj56ZkNHsdQH
         P8CDTStEiJGHeNkih0T2+uklhs73WcF5lNilNTRqd5SoV0H9tXmn3ZrJwZXqL/ErNs/n
         xsBxzMpXEJsNdR7FqlODGay+/Ef3uauLtFmLw4jdCJ3Q1Z+6PcssuCF08ihYGZ0kv6Jq
         S6Rx5DprOplhi8YCb0LwYgQEmOL2aWuip+34hZfmypw7Km8c2AFOkSXbCQ0GHrtrVILJ
         SSrU87f1+mhL6P+j9nRc2fOfO0UsAClfdWeM1wFvhuqWE5AI09RyC79VuubucCh83Bdx
         +riQ==
X-Gm-Message-State: APuU4Z/IXh6jIcRh2i/SLxmP3C42BI48W3do39ID3sWzEyavMaESANpM
	AsLfwakuf5DxDEiw2ZFTjjNvvm1bm3NP3wzrPY+eZRpEURHCdphOI2SVnc78KmYdtA==
X-Gm-Gg: AZFdTZfj7/9dut8lqYjNPvhzEELaX2kZnJGf2omywOTLd5aUm425ii6Eeaet3t3IWGJ
	EhevvrcUL773heCOBcbV9ieNnTM2OLwbEj0v8E9Nkqz/aqN2+ec4LCBfZNitn8wXBUxR9NFzsLk
	9nbVE7svLtmGBkw4ahq7Lhka6oGiUh+8eDZZOkk/3yJU9i5HyFCYPdgwAXKqZbLAs+lAD66SOD1
	UTiuvynuZRqMsSOpAqs1aJrK6yigeTlZxG7LFAS9I3DLUS5Dr5TJbCumvcLFeg42GWXxRmiB2l1
	humYtO4k9mNXQTu6r03pD4/tTnb25hh6N4sG1VISs/1abxIJIuUgQjCJGU4twFX0jCczQu7mbs8
	b/vcNNtQ1pE4nrgM29W0u4W/yIgE/eem1DyoAu6CGLrwAx+16I+MdGGwg4STswoTzrr4mssIsKW
	tqVeah/ZE/4JKFtyckuJ3rpB2v7yFEeBUm702TxwvqL0KCeAHcu7HMoOeVxbO/tUGUlfAUXmGeZ
	om/JN0mp6XAxuSchyZG8oFuf4OwDxmrWVZDdg0qjeQRv9wIFUseRhLq7BhFetgjl31uoYvnwW4R
	p7k3adK8MJTWSD13oPh/zvmz2/IDe14LdRrJkUqkFDlcZy7TPRfx4745H4ACZdAVL68Z
X-Received: by 2002:a05:7300:f68e:b0:369:f291:49da with SMTP id 5a478bee46e88-38571814b1dmr28797829eec.40.1795923083442;
        Sat, 28 Nov 2026 19:31:23 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm97503694eec.24.2026.11.28.19.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:31:23 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+d6d1a359db0eecaf@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH wireless] wifi: mac80211: keep AP_VLAN link state consistent on set_links failure
Date: Sat, 28 Nov 2026 20:31:16 -0700
Message-ID: <20261129033116.3361033-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

An AP_VLAN's links are tracked in both wdev.valid_links (cfg80211) and
vif.valid_links (mac80211). ieee80211_apvlan_link_setup() and
ieee80211_update_apvlan_links() update the cfg80211 view first, as
ieee80211_link_init() requires, and then ignore the error from
ieee80211_vif_set_links(). If the link allocation fails, the two views
disagree. On open, the VLAN then has no mac80211 links, falls back to
deflink, and ieee80211_link_vlan_copy_chanctx() dereferences the NULL
ap->vif.link_conf[0]:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000091: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000488-0x000000000000048f]
  RIP: 0010:ieee80211_link_vlan_copy_chanctx (net/mac80211/chan.c:2548)
  Call Trace:
   ieee80211_do_open (net/mac80211/iface.c:1507)
   ieee80211_open (net/mac80211/iface.c:476)
   __dev_open (net/core/dev.c:1762)
   __dev_change_flags (net/core/dev.c:10026)
   netif_change_flags (net/core/dev.c:10091)
   dev_change_flags (net/core/dev_api.c:68)
   devinet_ioctl (net/ipv4/devinet.c:1189)
   inet_ioctl (net/ipv4/af_inet.c:1009)
   sock_do_ioctl (net/socket.c:1328)
   sock_ioctl (net/socket.c:1449)
   __x64_sys_ioctl (fs/ioctl.c:598)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Make ieee80211_apvlan_link_setup() take the link set and use it for
both updates. It saves wdev.valid_links and restores it if
ieee80211_vif_set_links() fails, as nl80211_add_link() and
ieee80211_set_sta_4addr() already do. Fail ieee80211_do_open() on
error; on update, the VLAN keeps its current links.

Cc: stable@vger.kernel.org
Fixes: 90233b0ad215 ("wifi: mac80211: Create separate links for VLAN interfaces")
Reported-by: co+d6d1a359db0eecaf@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/mac80211/ieee80211_i.h |  2 +-
 net/mac80211/iface.c       |  6 ++--
 net/mac80211/link.c        | 56 +++++++++++++++++---------------------
 3 files changed, 30 insertions(+), 34 deletions(-)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index 7a64aef6890d..ed05927f195f 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2260,7 +2260,7 @@ static inline void ieee80211_vif_clear_links(struct ieee80211_sub_if_data *sdata
 	ieee80211_vif_set_links(sdata, 0, 0);
 }
 
-void ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *sdata);
+int ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *vlan, u16 links);
 void ieee80211_apvlan_link_clear(struct ieee80211_sub_if_data *sdata);
 
 /* tx handling */
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 63a371c79183..b0af77e3c178 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1432,11 +1432,13 @@ int ieee80211_do_open(struct wireless_dev *wdev, bool coming_up)
 		       sizeof(sdata->vif.hw_queue));
 		sdata->vif.bss_conf.chanreq = master->vif.bss_conf.chanreq;
 
+		res = ieee80211_apvlan_link_setup(sdata, master->vif.valid_links);
+		if (res)
+			goto err_stop;
+
 		sdata->crypto_tx_tailroom_needed_cnt +=
 			master->crypto_tx_tailroom_needed_cnt;
 
-		ieee80211_apvlan_link_setup(sdata);
-
 		break;
 		}
 	case NL80211_IFTYPE_AP:
diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index f43c0dec8cc9..b79ae41e2f39 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -14,8 +14,6 @@
 
 static void ieee80211_update_apvlan_links(struct ieee80211_sub_if_data *sdata)
 {
-	unsigned long rem = ~sdata->vif.valid_links &
-				    GENMASK(IEEE80211_MLD_MAX_NUM_LINKS - 1, 0);
 	struct ieee80211_local *local = sdata->local;
 	unsigned long add = sdata->vif.valid_links;
 	struct wiphy *wiphy = local->hw.wiphy;
@@ -24,6 +22,7 @@ static void ieee80211_update_apvlan_links(struct ieee80211_sub_if_data *sdata)
 	struct sta_info *sta;
 
 	list_for_each_entry(vlan, &sdata->u.ap.vlans, u.vlan.list) {
+		unsigned long links;
 		int link_id;
 
 		if (vlan->wdev.use_4addr) {
@@ -36,45 +35,40 @@ static void ieee80211_update_apvlan_links(struct ieee80211_sub_if_data *sdata)
 		if (add == vlan->vif.valid_links)
 			continue;
 
-		for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
-			vlan->wdev.valid_links |= BIT(link_id);
-			ether_addr_copy(vlan->wdev.links[link_id].addr,
-					sdata->wdev.links[link_id].addr);
-		}
+		ieee80211_apvlan_link_setup(vlan, add);
 
-		for_each_set_bit(link_id, &rem, IEEE80211_MLD_MAX_NUM_LINKS) {
-			vlan->wdev.valid_links &= ~BIT(link_id);
-			eth_zero_addr(vlan->wdev.links[link_id].addr);
-		}
-
-		ieee80211_vif_set_links(vlan, add, 0);
-
-		for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
+		links = vlan->vif.valid_links;
+		for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
 			link = sdata_dereference(vlan->link[link_id], vlan);
 			ieee80211_link_vlan_copy_chanctx(link);
 		}
 	}
 }
 
-void ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *sdata)
+int ieee80211_apvlan_link_setup(struct ieee80211_sub_if_data *vlan, u16 links)
 {
-	struct ieee80211_sub_if_data *ap_bss = container_of(sdata->bss,
-					    struct ieee80211_sub_if_data, u.ap);
-	u16 new_links = ap_bss->vif.valid_links;
-	unsigned long add;
-	int link_id;
-
-	if (!ap_bss->vif.valid_links)
-		return;
-
-	add = new_links;
-	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
-		sdata->wdev.valid_links |= BIT(link_id);
-		ether_addr_copy(sdata->wdev.links[link_id].addr,
-				ap_bss->wdev.links[link_id].addr);
+	struct ieee80211_sub_if_data *ap = container_of(vlan->bss,
+					struct ieee80211_sub_if_data, u.ap);
+	u16 orig_links = vlan->wdev.valid_links;
+	unsigned long add = links & ~orig_links;
+	unsigned long rem = orig_links & ~links;
+	int link_id, ret;
+
+	vlan->wdev.valid_links = links;
+	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS)
+		ether_addr_copy(vlan->wdev.links[link_id].addr,
+				ap->wdev.links[link_id].addr);
+
+	ret = ieee80211_vif_set_links(vlan, links, 0);
+	if (ret) {
+		vlan->wdev.valid_links = orig_links;
+		return ret;
 	}
 
-	ieee80211_vif_set_links(sdata, new_links, 0);
+	for_each_set_bit(link_id, &rem, IEEE80211_MLD_MAX_NUM_LINKS)
+		eth_zero_addr(vlan->wdev.links[link_id].addr);
+
+	return 0;
 }
 
 void ieee80211_apvlan_link_clear(struct ieee80211_sub_if_data *sdata)
-- 
2.43.0

