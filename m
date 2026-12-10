Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905139;
	b=gn7hgZRbAIFyIIvTs50F76COtsHHg9NPn9JP5S2FrHNF6xz6C2VQlxB2D16vroniO5ha
	 djMdbeWGG7nH7YXhvGyoE8Iukwv2TaU3stsXAHV4v2C5+084KM6MewBj27vYN6JGHxLHA
	 qeh/G/D4F2+ZDhvjimDgX9LThKeQ+0V/FNK4vaQbMlhLF0faaohvMJr5MFG/AzWf0XATQ
	 b7sxp8UuK7OkRIgQVvDvuV9np4+Q3EQdnAX5kS8IPB0dxf4TANym8TVYEbK2PdWvFGCDi
	 4moEAC6+OlVmX+E54i4NajIPdCjGHjzNGGpsD0eCfEdVuNjI95F6DfvV3Fhmhhu13cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cf3ey1RxdyjZHsql4/93LNVTwZvLd7q7ouseAOiJpxw=;
	b=I57JV0yiogbBXpSNDE1EQ+FHTgPj14jdu9jp2aXS26QgyjCntaOLDknF5XzWtTJwskAu
	 4URiI4ml+6g9w3R6v1Rt+2o5E2BbADz1sstqv6ZvANaCV9Cxi/y7SBTrAjK1qRMy4NVwS
	 uRVhHut8miJY+el0M740FWq67dGEFHxbVJqnyBrEDQb0Bxuq5oq97rt0jArTdBw2WeftE
	 oqJewiHumNGZnMn3dm5RMlX8vlJNjGfZM8SKH/XlAugG5QqGajCo2I9LCgqjtEnUEyrdb
	 nM/GDUzDAvX2CNVVtdTWFleOeMa8oMcP2gKyK2/07w7e5Tl0P1TkMzbfDN+q97ttfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Kf5jWc;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B82B606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B82B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9Kf5jWc
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so710249c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905139; x=1797509939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cf3ey1RxdyjZHsql4/93LNVTwZvLd7q7ouseAOiJpxw=;
        b=p9Kf5jWclJrGxa2LQjJbzXTVyNmgMs1q+tmMFtgQnUu3ILcI3S8xGXqxHMmYWE8ZI1
         7m8iVLxyt8+mOQDTj9PoajNuz844PGKbupEC/N9XbQPqyHaJihGJeWW8riamPO3tl5qN
         02Ts8RAjzBHXhssR1P8r31ZQYP45l0S9XQI7ZcfenrOALzK7smd9smNMOKaFI8cH2QYz
         /DygPuQ8SAJPEJefT3QUeNUx96ck7ch6l5Dq8Iye5GDACs7snFqjw0J1igEdEjo0LQDX
         66pr5sUz/1OSSzXGKCwj5cM2hqbc7YPxJxkIPEr3WoEjxYyy/Nvp8j+rh8ZzPc7UvY0Z
         1Mgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905139; x=1797509939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cf3ey1RxdyjZHsql4/93LNVTwZvLd7q7ouseAOiJpxw=;
        b=HZb7zkbGc4iI5PRBvA6E94uA17EFZ+ZHyinMCjDErJOjChGWz0kJfkURTIK91HiSuM
         8LEl+2fj4+dz05OdrvP6oWhXfGhd13/1RZOFTQAxLm/RQ73v31GcGNjp10QkfHySsSof
         OP36dGCfWr1BJ2/AD6uHdJXhMXMU3pcA/e+aIBAunr34F490mty0GvMUF4b0S3Sc3yrI
         QLDrplQBDoi/mUUv/LspROQc2/QsWC8FV0VQVpGZrcynrPcH2jxbczmvFN7mRag+MXdb
         tONRZ0oGYwV7PPh0o8pUInW/BOjcrhAUZwlKUp/j+q+/NSuefQ49Ibrb+y771H1u1rNx
         i+kw==
X-Forwarded-Encrypted: i=1; AL+hErEXCVUANb0K3hCF/bnAtDpQTcWv3maFOOyGKeOyP3x6a7jmS5++EJXwzm85AHwAPIRRqvqJjEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+FR3rNm9cFrxvAKmv49Jw/jP6rcXNv0rrcCUBpcHBzWj5i6MQ
	G9R+rPGCQQDbAjzkIjC/Ch6hXw3+VdjqQzkV/ZM6iw3ZhmU+wuDrybwD
X-Gm-Gg: AZFdTZcwFSu3nUj7gLpryULe3kznXbPppvgcaskzeCeWEYEeefC7hBwZI9JKTli38/M
	8Kt//7Tta2vkJGr1lM4N2wfSeP/WCfk7ni3LtO2Qv1rhhYg+/TfQjR6kzLXX7rhDktilyg+0eWS
	bLUYWOdzmd1MdLWHOgkexNY4A4KmvfdpcQGllRA5IRO3jhVjaWeEclbspPorQL8EOSBIS9S19gE
	0CdwqU5du6qhQ9HGqKYpYjLSOeyg+3E240NYPZ4xjGKkQDEhfAiS5ND4NkbGeXdcbgPUCcezgxh
	oyA1o2VuK0MbOIZzUJjM6Y47Nkvnc2eKDMLxNrAk+c1WEW6CoSerzktwpqlSzX4ardFSCTLtfC5
	I2A9Ip9wn6R7xHnIhsoQALTThVIo0o5byiEIAIoOr308yI/PtOCjbI95h5O8Z4DVIMaYmoFbx70
	uf07iqQXo7vuex/2rrc20wDrMX7+i+ilk/5RVC0lr8TXYX2K/n/9AZP8G1M2K4wdQegXvNAzjt0
	Exv07Ay3DF22LaWrriKiNvIEXP9yxByl/z/VG++NkE0My7jvapQvN58vCWqVGSYoidcbJw0tukQ
	cR0N/V988GhUQ9M/V1QnxiRK2HwTOe8d9W1FuOaXOAlGhW2PbAwXR764rOKBkzyxu2iMS90xjtn
	c
X-Received: by 2002:a05:701b:4181:10b0:1b5:10cf:c458 with SMTP id a92af1059eb24-1b5fe85cf94mr4973594c88.23.1796905138174;
        Thu, 10 Dec 2026 04:18:58 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:1c55:12c1:2281:701d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm21998953c88.10.2026.12.10.04.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:18:57 -0800 (PST)
From: Pragnesh Radadiya <pg.radadia@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: coreteam@netfilter.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	stable@vger.kernel.org,
	Pragnesh Radadiya <pg.radadia@gmail.com>
Subject: [PATCH nf v2 1/1] netfilter: xt_physdev: defer br_netfilter request to nft autoload
Date: Thu, 10 Dec 2026 17:48:19 +0530
Message-ID: <20261210121819.50452-2-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210121819.50452-1-pg.radadia@gmail.com>
References: <axqCemVzNU6gMov2@strlen.de>
 <20261210121819.50452-1-pg.radadia@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

physdev_mt_check() calls request_module("br_netfilter") from its
->checkentry() callback.  nft_compat runs that callback with the
nf_tables commit_mutex held, so the synchronous request waits for
modprobe while holding the mutex.

br_netfilter_init() registers a netdevice notifier, which takes
rtnl_lock().  A concurrent netdevice event, for example a device
rename, holds rtnl_lock() and calls nf_tables_netdev_event(), which
waits for the same commit_mutex.  The result is a three-way deadlock:

  iptables-nft: commit_mutex -> request_module -> wait for modprobe
  modprobe:     br_netfilter_init -> rtnl_lock -> wait for RTNL
  rename:       rtnl_lock -> nf_tables_netdev_event -> commit_mutex

Reuse the existing xt_LOG pattern.  When br_netfilter is built as a
module, physdev_mt_check() marks the probe as done and returns -ENOENT
to the compat layer.  __nft_match_init() maps "physdev" to
"br_netfilter", calls nft_request_module() and returns -EAGAIN, so
nfnetlink aborts the batch with NFNL_ABORT_AUTOLOAD, drops
commit_mutex, attempts to load the module and replays the batch.  In
the reproducer, the triggering batch commits after br_netfilter is
initialised.

The probe flag has to be set before returning -ENOENT: the replay
calls ->checkentry() again, and a further -ENOENT would fail the
batch once the completed module request makes nft_request_module()
return 0.  As with the existing one-shot probe, a failed module
load does not prevent a later rule from being accepted.  Since the
flag is global and transactions are per-netns, a concurrent batch
can also commit during the module-load window.

The legacy ip_tables, ip6_tables and ebtables paths are unchanged:
they zero-initialise struct xt_mtchk_param, so nft_compat is false and
the synchronous probe is kept.  A built-in br_netfilter also keeps
using request_module(), where a missing module is harmless.

Tested with a QEMU reproducer against netfilter/nf.git 6902a2bb7
(7.4.0-rc5+) and against mainline 07aa4b02beee4a (7.4.0-rc6+): without
the change three tasks deadlock, with it the batch aborts, a concurrent
netdevice rename completes while modprobe runs, and the rule commits once
br_netfilter is live.  The iptables legacy path was re-tested on both and
still inserts the rule.  CONFIG_MODULES=n was compile-tested only, and
only the NETDEV_CHANGENAME event was used to trigger the inversion.

AI assistance: the bug analysis, reproducer and patch draft were
produced with an AI coding assistant (DeepSeek V4.1 Flash Free via
OpenCode), starting from the Bugzilla report and the netfilter
sources.  A later review with GPT-5.6 Luna via OpenCode, using the patch
and kernel sources, corrected the changelog and Fixes tag; no code
was changed.  The submitter reviewed and tested the code.

Fixes: 8e2f311a6849 ("netfilter: physdev: relax br_netfilter dependency")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221013
Cc: stable@vger.kernel.org
Signed-off-by: Pragnesh Radadiya <pg.radadia@gmail.com>
---
 net/netfilter/nft_compat.c | 18 +++++++++++++++++-
 net/netfilter/xt_physdev.c | 15 +++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nft_compat.c b/net/netfilter/nft_compat.c
index 88ddaf47f5..a1105b43a4 100644
--- a/net/netfilter/nft_compat.c
+++ b/net/netfilter/nft_compat.c
@@ -558,7 +558,23 @@ __nft_match_init(const struct nft_ctx *ctx, const struct nft_expr *expr,
 
 	nft_match_set_mtchk_param(&par, ctx, match, info, &e, proto, inv);
 
-	return xt_check_match(&par, size, proto, inv);
+	ret = xt_check_match(&par, size, proto, inv);
+	if (ret < 0) {
+		if (ret == -ENOENT) {
+			const char *modname = NULL;
+
+			if (strcmp(match->name, "physdev") == 0)
+				modname = "br_netfilter";
+
+			if (modname &&
+			    nft_request_module(ctx->net, "%s", modname) == -EAGAIN)
+				return -EAGAIN;
+		}
+
+		return ret;
+	}
+
+	return 0;
 }
 
 static int
diff --git a/net/netfilter/xt_physdev.c b/net/netfilter/xt_physdev.c
index a388881c68..33f88e4c00 100644
--- a/net/netfilter/xt_physdev.c
+++ b/net/netfilter/xt_physdev.c
@@ -134,6 +134,21 @@ static int physdev_mt_check(const struct xt_mtchk_param *par)
 
 	if (!brnf_probed) {
 		brnf_probed = true;
+
+		/*
+		 * The nftables compat layer runs ->checkentry() with the
+		 * nf_tables commit_mutex held.  Waiting for modprobe there
+		 * deadlocks: br_netfilter_init() takes rtnl_lock(), while a
+		 * concurrent netdevice event holds rtnl_lock() and waits for
+		 * the same commit_mutex.  Return -ENOENT so that nft_compat
+		 * defers the module request to the nfnetlink autoload path,
+		 * which drops commit_mutex, loads the module and replays the
+		 * batch.  brnf_probed must be set first: the replay calls us
+		 * again and has to let the rule through.
+		 */
+		if (IS_MODULE(CONFIG_BRIDGE_NETFILTER) && par->nft_compat)
+			return -ENOENT;
+
 		request_module("br_netfilter");
 	}
 
