Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022765;
	b=RF5mcY/aYrKa93IneXiJfvtAGojSiG7DG1W5kw2JmRXaedgcYCVuFoF4ua7l1OqspNKE
	 yAo//DPwit2h3RqgTeFxYPz/koPRQvwiU6FMLYI53vBNz3YSJDt+xw3RfT/OsTcB/7Js7
	 Wfs4aoumgP5hUbjmBL1WHrz8/Njz5v+cMPaUfb6ndy7DgChySg3lmnKgC/HnTHWKKlnGH
	 zxXh50ewxom5p7/f2Atfw2E1t4qZY2/CPJT+0nposKeuuCuJ0xEJcvtdBnDFky4sao9Lv
	 eVP+wgHc+d7hWRkh+AxQicbQ8rPIXin2V3IOBnA6iRORIxY71e1kyDgtnhAXosbiRjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022765;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8pk5YMNE1iIheoxH18z7VbXKVGDunJW1FUGNud6xvbo=;
	b=JoR/Y8xy8ONt3K3GF0lx/YyixL7CFyFo1xMvVyb1EoFLfksGmLVLn1rXFyB+Y5RcHEyQ
	 5LREBs4ImSEXLD2lkx4yD+LdVVZgLCh3uKwtFGsQ2qVnNXKlWmpoqlo+mQZLIUuKQ+tqs
	 o7JW+yIr4pPtua5uxiXowLZx9OpgoXI1MdwBik88Jq440GNYwlwC0bTDUCjDOI/j6u6yE
	 M7JACyMuy5S7LdnrHINXC94DbPdk2q0+0On46akkzAnpieBXh+2GN/RNLlhYYStAeWZUl
	 7ZN0E1+WWuhuEXp0FmT/tbM/zGeaqC6iEHVQL70BtTim0tXBsmCb8ZbbsAAC4bOr1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=kGvSEz4L;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EQsKaYae;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B286E606A327
	for <linux-wireless@vger.kernel.org>; Mon, 30 Nov 2026 07:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B286E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=kGvSEz4L;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EQsKaYae
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796022755;
	bh=aqQlCjHBOuRTnfrJSg0GCZeIT/gywSb0BQyYzskkn5Y=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=kGvSEz4LfjYURGbo4YtLqJSc4IqZY1lpq4TnSFCKsZSqCVXqMYK6WnPO1nupPm/48
	 hXCkywuwk4YEe6A+hm4D1Ask10OKJQsBTYCDHa01ZKOIxF2KnKC4HS/hbUD0ke43c3
	 E6aNbCBCFl6Qe2BEtKZpb6drFAc1xFcGnibQUhiCFU2e07t+NOGTBqRscZoBt5UaFw
	 1XwIQWwuryx0Nw3vOJAoJ9QgmkcrEpdGuS3Xar3WKUwKvMD5TZ72U4A1OS2yT2rb+y
	 q/S4Yq2a7V4nJo4k1mT2CnwxywASNNKKSUixKamkbg1bUYhqdPetVR6sVsnaVy3hL+
	 bmCFOMnwvDZmQ==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id iejIeBHeRZm5ht8R-d5mEg
  for <linux-wireless@vger.kernel.org>;
  Mon, 30 Nov 2026 07:12:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796022755; bh=aqQlCjHBOuRTnfrJSg0GCZeIT/gywSb0BQyYzskkn5Y=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=EQsKaYaes5wcS43t3/rk5Gj3xsnPU/5NH1f589sJYX9GlEGw4zodTlGIB3XmQsS5j
	 qWRXep6DZ/Wxzix6SFSFm7vNKX5vgN+og6DX9zXRoIFX+oUT1bwVBzJLSg1ag37v8D
	 CWVSGrpLJ3ILk03ZeOBVmZZrVA7tRjse7zaG8TTLwXyVMk4xLfHEtwNgP4PS23/V9h
	 d9smXhqd3raxaYPpJTUZ8Ke0vdV3PckUODbvLLdp+ieVidLAG6CjwdMdADXUsc6vf0
	 jr4xJoO+c4N9vznY06LCqDsNaC8Hrcu+OTgyHeLEObMfjdqjqA+1F1MVaj3JGoFwEd
	 e2+WQKjnXVbBg==
X-Session-ID: dDoncrJ6THqyN5vwtd-QBg
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: UZblaxElFqJZ+Hm9FxKm+6E=
Received: from d20be28ee783.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id dDoncrJ6THqyN5vwtd-QBg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 30 Nov 2026 07:12:35 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211_hwsim: clear the old chanctx magic after checking all vifs
Date: Mon, 30 Nov 2026 16:12:35 +0900
Message-ID: <179602175450.3865049.370366726427368713@skku.edu>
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

When interfaces that share a channel context move to a new one together,
mac80211 calls switch_vif_chanctx() in CHANCTX_SWMODE_SWAP_CONTEXTS mode
with one entry per interface, all with the same old context.
mac80211_hwsim_switch_vif_chanctx() clears the magic of the old context
while it handles the first entry, so checking it for the next entry
warns, e.g. when two APs on one channel finish a channel switch at the
same time:

  WARNING: drivers/net/wireless/virtual/mac80211_hwsim_main.c:282 at mac80211_hwsim_switch_vif_chanctx+0x1b4/0x240
   drv_switch_vif_chanctx (net/mac80211/driver-ops.c:414)
   ieee80211_vif_use_reserved_switch (net/mac80211/chan.c:1865 net/mac80211/chan.c:2041)
   ieee80211_link_use_reserved_context (net/mac80211/chan.c:2435)
   ieee80211_csa_finalize (net/mac80211/cfg.c:4813 net/mac80211/cfg.c:4848)
   cfg80211_wiphy_work (net/wireless/core.c:609)

Clear the magic of the old contexts only after all entries are checked.

Fixes: 7f501452364e ("wifi: mac80211_hwsim: add support for switch_vif_chanctx callback")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype. A reproducer, which runs as any
user with mac80211_hwsim built in (a radio limited to two channel
contexts, two APs sharing one, a third AP on the other, and both
sharers switching to a new channel):

#define _GNU_SOURCE
#include <linux/genetlink.h>
#include <linux/nl80211.h>
#include <net/if.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

static int nl;
static char buf[8192];

static struct nlattr *put(char *msg, int type, const void *data, int len)
{
	struct nlmsghdr *h = (void *)msg;
	struct nlattr *a = (void *)(msg + NLMSG_ALIGN(h->nlmsg_len));

	a->nla_type = type;
	a->nla_len = NLA_HDRLEN + len;
	memcpy(a + 1, data, len);
	h->nlmsg_len = NLMSG_ALIGN(h->nlmsg_len) + NLA_ALIGN(a->nla_len);
	return a;
}

static void put32(char *msg, int type, uint32_t v) { put(msg, type, &v, 4); }

static char *req(int fam, int cmd, int flags)
{
	struct nlmsghdr *h = (void *)buf;

	memset(buf, 0, sizeof(buf));
	h->nlmsg_len = NLMSG_LENGTH(GENL_HDRLEN);
	h->nlmsg_type = fam;
	h->nlmsg_flags = NLM_F_REQUEST | flags;
	((struct genlmsghdr *)NLMSG_DATA(h))->cmd = cmd;
	return buf;
}

/* send; return the ACK's error, or 0 at the end of a dump; the last u32 "want" seen goes to *val */
static int xact(char *msg, int want, uint32_t *val)
{
	static char rb[16384];
	struct nlmsghdr *h = (void *)msg;
	int n;

	send(nl, msg, h->nlmsg_len, 0);
	while ((n = recv(nl, rb, sizeof(rb), 0)) > 0)
		for (h = (void *)rb; NLMSG_OK(h, n); h = NLMSG_NEXT(h, n)) {
			struct nlattr *a = (void *)((char *)NLMSG_DATA(h) + GENL_HDRLEN);
			int len = h->nlmsg_len - NLMSG_LENGTH(GENL_HDRLEN);

			if (h->nlmsg_type == NLMSG_ERROR)
				return ((struct nlmsgerr *)NLMSG_DATA(h))->error;
			if (h->nlmsg_type == NLMSG_DONE)
				return 0;
			for (; want && len > 0; len -= NLA_ALIGN(a->nla_len),
			     a = (void *)((char *)a + NLA_ALIGN(a->nla_len)))
				if ((a->nla_type & NLA_TYPE_MASK) == want)
					*val = *(uint32_t *)(a + 1);
		}
	return -1;
}

static int family(const char *name)
{
	char *m = req(GENL_ID_CTRL, CTRL_CMD_GETFAMILY, NLM_F_ACK);
	uint32_t id = 0;

	put(m, CTRL_ATTR_FAMILY_NAME, name, strlen(name) + 1);
	xact(m, CTRL_ATTR_FAMILY_ID, &id);
	return id & 0xffff;
}

/* beacon head: header with BSSID 02:00:00:00:00:<idx + 1>, SSID "ap<idx>", DS parameter */
static int head(uint8_t *b, int idx, int chan)
{
	uint8_t h[] = { 0x80, 0, 0, 0, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff,
			2, 0, 0, 0, 0, idx + 1, 2, 0, 0, 0, 0, idx + 1, 0, 0,
			[32] = 100, 0, 1, 0, 0, 3, 'a', 'p', '0' + idx,
			1, 1, 0x82, 3, 1, chan };

	memcpy(b, h, sizeof(h));
	return sizeof(h);
}

int main(void)
{
	const int freq[3] = { 2412, 2412, 2437 }, chan[3] = { 1, 1, 6 };
	int hw, nlf, idx[3], i, s;
	uint32_t wiphy = 0;
	uint8_t h[64], old[64], csa[8] = { 37, 3, 1, 11, 5 }, ds[3] = { 3, 1, 11 };
	uint16_t off = 4;
	struct nlattr *nest;
	char *m, name[4];

	if (unshare(CLONE_NEWUSER | CLONE_NEWNET))
		return perror("unshare"), 1;
	nl = socket(AF_NETLINK, SOCK_RAW, NETLINK_GENERIC);
	s = socket(AF_INET, SOCK_DGRAM, 0);
	hw = family("MAC80211_HWSIM");
	nlf = family("nl80211");
	/* two channel contexts at most, no default interface */
	m = req(hw, 4 /* HWSIM_CMD_NEW_RADIO */, NLM_F_ACK);
	put32(m, 9 /* HWSIM_ATTR_CHANNELS */, 2);
	put(m, 15 /* HWSIM_ATTR_USE_CHANCTX */, NULL, 0);
	put(m, 18 /* HWSIM_ATTR_NO_VIF */, NULL, 0);
	printf("NEW_RADIO: %d\n", xact(m, 0, NULL));
	xact(req(nlf, NL80211_CMD_GET_WIPHY, NLM_F_DUMP), NL80211_ATTR_WIPHY, &wiphy);

	/* ap0 and ap1 share a context on 2412, ap2 has the other one on 2437 */
	for (i = 0; i < 3; i++) {
		struct ifreq ifr = { .ifr_flags = IFF_UP };
		uint8_t mac[6] = { 2, 0, 0, 0, 0, i + 1 };

		sprintf(name, "ap%d", i);
		m = req(nlf, NL80211_CMD_NEW_INTERFACE, NLM_F_ACK);
		put32(m, NL80211_ATTR_WIPHY, wiphy);
		put32(m, NL80211_ATTR_IFTYPE, NL80211_IFTYPE_AP);
		put(m, NL80211_ATTR_IFNAME, name, strlen(name) + 1);
		put(m, NL80211_ATTR_MAC, mac, 6);
		xact(m, 0, NULL);
		strcpy(ifr.ifr_name, name);
		ioctl(s, SIOCSIFFLAGS, &ifr);
		idx[i] = if_nametoindex(name);
		m = req(nlf, NL80211_CMD_START_AP, NLM_F_ACK);
		put32(m, NL80211_ATTR_IFINDEX, idx[i]);
		put32(m, NL80211_ATTR_WIPHY_FREQ, freq[i]);
		put32(m, NL80211_ATTR_BEACON_INTERVAL, 100);
		put32(m, NL80211_ATTR_DTIM_PERIOD, 2);
		put(m, NL80211_ATTR_SSID, name, 3);
		put(m, NL80211_ATTR_BEACON_HEAD, h, head(h, i, chan[i]));
		printf("START_AP %s on %d: %d\n", name, freq[i], xact(m, 0, NULL));
	}

	/* both sharers switch to 2462: the new context replaces theirs */
	for (i = 0; i < 2; i++) {
		m = req(nlf, NL80211_CMD_CHANNEL_SWITCH, NLM_F_ACK);
		put32(m, NL80211_ATTR_IFINDEX, idx[i]);
		put32(m, NL80211_ATTR_WIPHY_FREQ, 2462);
		put32(m, NL80211_ATTR_CH_SWITCH_COUNT, 5);
		put(m, NL80211_ATTR_BEACON_HEAD, h, head(h, i, 11) - 3);
		put(m, NL80211_ATTR_BEACON_TAIL, ds, sizeof(ds));
		nest = put(m, NL80211_ATTR_CSA_IES | NLA_F_NESTED, NULL, 0);
		put(m, NL80211_ATTR_BEACON_HEAD, old, head(old, i, chan[i]));
		put(m, NL80211_ATTR_BEACON_TAIL, csa, 5);
		put(m, NL80211_ATTR_CNTDWN_OFFS_BEACON, &off, 2);
		nest->nla_len = (char *)buf + ((struct nlmsghdr *)buf)->nlmsg_len - (char *)nest;
		printf("CHANNEL_SWITCH ap%d to 2462: %d\n", i, xact(m, 0, NULL));
	}
	sleep(2);
	return 0;
}

Without the patch, the channel switch warns as above; with it, it
does not.

Found and tested on mainline 9437ee8b6cf6 (v7.4-rc4-571, with KASAN);
the patch is against wireless (35c42b20ac87) and also applies to
wireless-next.

 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 49ec2948c68a..66b81cbf399d 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -3484,12 +3484,16 @@ static int mac80211_hwsim_switch_vif_chanctx(struct ieee80211_hw *hw,
 			break;
 		case CHANCTX_SWMODE_SWAP_CONTEXTS:
 			hwsim_set_chanctx_magic(vifs[i].new_ctx);
-			hwsim_clear_chanctx_magic(vifs[i].old_ctx);
 			break;
 		default:
 			WARN(1, "Invalid mode %d\n", mode);
 		}
 	}
+
+	if (mode == CHANCTX_SWMODE_SWAP_CONTEXTS)
+		for (i = 0; i < n_vifs; i++)
+			hwsim_clear_chanctx_magic(vifs[i].old_ctx);
+
 	return 0;
 }
 
-- 
2.43.0

