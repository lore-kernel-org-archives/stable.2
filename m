Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705119;
	b=Id9YLgVVMHxkLOSCSoX891rQUZAvYubDmT2iWZBXccIaetmsN4EV/SnBtJwYhKb0H4C9
	 ZDqvsZktKEbuP1NHXQWJLgjMeUR9taHV/YVdZU8K+hofvjX+fXzAelKlAFiSa5VdiBpLo
	 OWECS5ZMLEgrpvxsGoxhIcfSRE8hrkxeLL1hT2X8uBMfiR6bw3bBXtY4tT3+ODwl9qEVm
	 eUMcYrCcc5yty9H4HCuJDPBDEmTOUU6jvyABRmmDbv845vnCDWFcaN2BHh8SIIJtGw6Sv
	 80liE3z5FzzAZ62uK1VyKe9G/UKq9ezDhWWp9ayKwMVIlYq/jw11uIOG7WSGGkbwE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+de/0iGIWtdECGJ3d3Xd17NDulqcz8s3t2p5eNUaGVo=;
	b=gYHrsuvvPmUoTvbEmDpQRPWtgDp5gu60cEU/m9sHm2hgmymfg2b/Qac8ad47u+0Z+csi
	 ZYfUkxUv0/7c+3BYejLhSjwhoGZ3/V3g0d727mb97taEU5QrUrpqCA1Q9kn9Oj85l+YMC
	 CbO05+0//tvfeohFkt9L/yAivXejEQnvi9OCoe6GYeSC5DedwO/Er2yDeXZvc2BAi4nSU
	 IQwpBjTUca3ZrPcEp7RGhS25Zr00N5qh1koouICcNo/8BXUed6QwRgnEBxtaSIihLe0Eq
	 3w3SQtt+aPSSM42nb4duJg6aYa5k++4vM5xT2dPGN0YMKvPJlMnwlvvFamUUskELPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e9bO8r7H;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66F1606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e9bO8r7H
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso4554486a12.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796705117; x=1797309917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+de/0iGIWtdECGJ3d3Xd17NDulqcz8s3t2p5eNUaGVo=;
        b=e9bO8r7HoNg3CXFzNOIS8L9BduFDD+JDS3RiDc1qDR7UpCq8rwekCZJljw7OqN/BY4
         q5EXzEbnOVrBxQsE5FCsMNokcO7GHKp+PHlyJhwhTQ01lHehSV/f/lLflTWIt8pyBWsg
         AECtufQHFuTssUKZFiMNiU5agbfPdovng/Id0svGWZzOp7WgfUcsAlAtaP6Sp4zrqEfk
         VKnsCNJsdGdMKgWCTG7jjKa93+fJMAK1S9tP7NTa3eXGipylK6pxQhyu7FcB1w9K0yfa
         GLooenQkIRGfdP2y00sLLaOMaH3STzl6PEgT8haVoxLdaiGkmB9IXjOB92dLlgF72LsO
         rFbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705117; x=1797309917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+de/0iGIWtdECGJ3d3Xd17NDulqcz8s3t2p5eNUaGVo=;
        b=Vh0slbEyY6xubgTXyOJGsnFYi0LuIYuIKeLt70bJGR/PUEUoIQKNVIys08fI3bgxQP
         7HgS8BsDqrLShQUc5RYW/K1FRTyy7+zOOKRXiuznBmieFt7LZc+SEF6AUs/xQvDrAOhA
         sHciIOmeduLKneISTQT0OtY1nI108Y/g48zKeR6BmLgv2Meam/glakYBcRgpBYg/Z5Um
         NQN4EosCziI36XI9tWaNQz6wPuMod/RK3NJ0n6yyj3omaXPKOvqqe6UoLUKnzYf9Yyne
         KOiQ6s5FZzVs3WHsa7kc+M+MkPjKKnNmnoJaLnUTfZf98W/fdj6G+L7X6MOqMm9wLKeK
         kLRw==
X-Gm-Message-State: AB4q+uEpqmhWNT25JxCxGKCykOeXL3drRmaiJqB4w6ysOAwG9Q3Yyz8n
	8nDspmmjKKalYAWlRrnGCqT2p3Q141sH4VWIGsn+WQ94rWBqYwBnvT4pvwvn6IyNAaa+5ZH3Y+y
	Ca7YLbYM=
X-Gm-Gg: AZFdTZf5DUK/nCcVON/16OI5VXQp0heGMfjNsGkNkyItv2rW8cjCdGM0WC9Nai75uz3
	K6vZhbmJGUYWJzSAhRjdrHsCgqe7mAGmFI48TWzzqk/DU1H9E9RItZDsLOEU9JrOhztBkPZjznY
	BnXNiLn/wNo3aIRrHizLEvdT2K7q2fcfsGLDd2AMApAYbo7qGQwHPWTdMr8zaYtA7V7yaWpwa4A
	4RnPuzlvbDR83XOp1zzvn9FSqKAeQaaQSBq6vjWu/68sD4PJqtJGAodhCmtSllV5mIBfgpNcKfB
	J28JXvesxkXta92mmvTOzDNwZ0Bm8fEEiU44PUN8eqtr4aJwFS+jux3BfQwGuvICBdbGupg5OKs
	70ZzFtrcltXZsq779kdOhL+9C99qQJgjGL+0kDxMbvTc9clSoqyCQBH0MNFW8DWMr58K3ko5Fjo
	iM+cy5A3rrnTr109bBe+D2svCMlK/hzHZ+zqpxME6UkzpxeLfsEMEBbRC+pn0zhRQLLmVqkMTsO
	OCtq3nQxRPYn9AxVyPWNSl6+/vswm13x4SmKQhgGb8pbBaNZrWhWzUjWSxLaKVjqvQtCTm3kNwr
	41aV3ufz5DDRIF8Ki2HSO5leTJEl4OMPMUqUvxkb24qjIGnGwWzJyLV54qhYWPEy8yI7amUL4pK
	5qn9CJV3nQMNPneOiHnXVRw==
X-Received: by 2002:a05:6402:2350:b0:6ba:4bf3:4a2 with SMTP id 4fb4d7f45d1cf-6bcc1645c6fmr6344340a12.17.1796705116903;
        Mon, 07 Dec 2026 20:45:16 -0800 (PST)
Received: from localhost (114-140-72-247.adsl.fetnet.net. [114.140.72.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm7148030b3a.44.2026.12.07.20.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:45:15 -0800 (PST)
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: stable@vger.kernel.org
Cc: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Subject: [PATCH stable 6.6 v2] Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"
Date: Tue,  8 Dec 2026 12:45:09 +0800
Message-ID: <20261208044511.55533-1-shung-hsi.yu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208042326.47886-1-shung-hsi.yu@suse.com>
References: 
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

Since 6.6.162, bpf_nf/xdp-ct and bpf_nf/tc-bpf-ct fail because
test_bpf_nf.bpf.o can no longer be loaded:

  failed to resolve CO-RE relocation <byte_off> [138] struct bpf_ct_opts___new.ct_zone_id (0:4 @ offset 10)
  libbpf: prog 'nf_xdp_ct_test': failed to load: -22

Upstream commit a87f34e742d2 ("selftests/bpf: Update tests for new ct
zone opts for nf_conntrack kfuncs") was backported to both branches as a
Stable-dep-of 5e8c349bc8d7 ("selftests/bpf: Fix flaky bpf_nf test when
random NAT port is 0"), but the kernel feature it exercises,
ece4b2969041 ("net: netfilter: Make ct zone opts configurable for bpf ct
helpers"), only exists since v6.10.

Reverts 6.6.y commit 0ba57948dc23a01d3f43bfb15ee49d4654817fdc to fix the
failure.

Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
---
Missing the sign off in the last email.
---
 tools/testing/selftests/bpf/config            |   1 -
 .../testing/selftests/bpf/prog_tests/bpf_nf.c |   7 --
 .../testing/selftests/bpf/progs/test_bpf_nf.c | 108 ------------------
 3 files changed, 116 deletions(-)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index 9b6ed235c12c..5751614aef6a 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -76,7 +76,6 @@ CONFIG_NETFILTER_XT_MATCH_STATE=y
 CONFIG_NETFILTER_XT_TARGET_CT=y
 CONFIG_NF_CONNTRACK=y
 CONFIG_NF_CONNTRACK_MARK=y
-CONFIG_NF_CONNTRACK_ZONES=y
 CONFIG_NF_DEFRAG_IPV4=y
 CONFIG_NF_DEFRAG_IPV6=y
 CONFIG_NF_NAT=y
diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_nf.c b/tools/testing/selftests/bpf/prog_tests/bpf_nf.c
index fad98f01e2c0..f80660c00a1a 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_nf.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_nf.c
@@ -110,7 +110,6 @@ static void test_bpf_nf_ct(int mode)
 
 	ASSERT_EQ(skel->bss->test_einval_bpf_tuple, -EINVAL, "Test EINVAL for NULL bpf_tuple");
 	ASSERT_EQ(skel->bss->test_einval_reserved, -EINVAL, "Test EINVAL for reserved not set to 0");
-	ASSERT_EQ(skel->bss->test_einval_reserved_new, -EINVAL, "Test EINVAL for reserved in new struct not set to 0");
 	ASSERT_EQ(skel->bss->test_einval_netns_id, -EINVAL, "Test EINVAL for netns_id < -1");
 	ASSERT_EQ(skel->bss->test_einval_len_opts, -EINVAL, "Test EINVAL for len__opts != NF_BPF_CT_OPTS_SZ");
 	ASSERT_EQ(skel->bss->test_eproto_l4proto, -EPROTO, "Test EPROTO for l4proto != TCP or UDP");
@@ -129,12 +128,6 @@ static void test_bpf_nf_ct(int mode)
 	ASSERT_EQ(skel->bss->test_exist_lookup_mark, 43, "Test existing connection lookup ctmark");
 	ASSERT_EQ(skel->data->test_snat_addr, 0, "Test for source natting");
 	ASSERT_EQ(skel->data->test_dnat_addr, 0, "Test for destination natting");
-	ASSERT_EQ(skel->data->test_ct_zone_id_alloc_entry, 0, "Test for alloc new entry in specified ct zone");
-	ASSERT_EQ(skel->data->test_ct_zone_id_insert_entry, 0, "Test for insert new entry in specified ct zone");
-	ASSERT_EQ(skel->data->test_ct_zone_id_succ_lookup, 0, "Test for successful lookup in specified ct_zone");
-	ASSERT_EQ(skel->bss->test_ct_zone_dir_enoent_lookup, -ENOENT, "Test ENOENT for lookup with wrong ct zone dir");
-	ASSERT_EQ(skel->bss->test_ct_zone_id_enoent_lookup, -ENOENT, "Test ENOENT for lookup in wrong ct zone");
-
 end:
 	if (client_fd != -1)
 		close(client_fd);
diff --git a/tools/testing/selftests/bpf/progs/test_bpf_nf.c b/tools/testing/selftests/bpf/progs/test_bpf_nf.c
index a1b1a5f121d4..2befc824eeca 100644
--- a/tools/testing/selftests/bpf/progs/test_bpf_nf.c
+++ b/tools/testing/selftests/bpf/progs/test_bpf_nf.c
@@ -9,14 +9,10 @@
 #define EINVAL 22
 #define ENOENT 2
 
-#define NF_CT_ZONE_DIR_ORIG (1 << IP_CT_DIR_ORIGINAL)
-#define NF_CT_ZONE_DIR_REPL (1 << IP_CT_DIR_REPLY)
-
 extern unsigned long CONFIG_HZ __kconfig;
 
 int test_einval_bpf_tuple = 0;
 int test_einval_reserved = 0;
-int test_einval_reserved_new = 0;
 int test_einval_netns_id = 0;
 int test_einval_len_opts = 0;
 int test_eproto_l4proto = 0;
@@ -26,11 +22,6 @@ int test_eafnosupport = 0;
 int test_alloc_entry = -EINVAL;
 int test_insert_entry = -EAFNOSUPPORT;
 int test_succ_lookup = -ENOENT;
-int test_ct_zone_id_alloc_entry = -EINVAL;
-int test_ct_zone_id_insert_entry = -EAFNOSUPPORT;
-int test_ct_zone_id_succ_lookup = -ENOENT;
-int test_ct_zone_dir_enoent_lookup = 0;
-int test_ct_zone_id_enoent_lookup = 0;
 u32 test_delta_timeout = 0;
 u32 test_status = 0;
 u32 test_insert_lookup_mark = 0;
@@ -54,17 +45,6 @@ struct bpf_ct_opts___local {
 	s32 netns_id;
 	s32 error;
 	u8 l4proto;
-	u8 dir;
-	u8 reserved[2];
-};
-
-struct bpf_ct_opts___new {
-	s32 netns_id;
-	s32 error;
-	u8 l4proto;
-	u8 dir;
-	u16 ct_zone_id;
-	u8 ct_zone_dir;
 	u8 reserved[3];
 } __attribute__((preserve_access_index));
 
@@ -240,97 +220,10 @@ nf_ct_test(struct nf_conn *(*lookup_fn)(void *, struct bpf_sock_tuple *, u32,
 	}
 }
 
-static __always_inline void
-nf_ct_opts_new_test(struct nf_conn *(*lookup_fn)(void *, struct bpf_sock_tuple *, u32,
-						 struct bpf_ct_opts___new *, u32),
-		    struct nf_conn *(*alloc_fn)(void *, struct bpf_sock_tuple *, u32,
-						struct bpf_ct_opts___new *, u32),
-		    void *ctx)
-{
-	struct bpf_ct_opts___new opts_def = { .l4proto = IPPROTO_TCP, .netns_id = -1 };
-	struct bpf_sock_tuple bpf_tuple;
-	struct nf_conn *ct;
-
-	__builtin_memset(&bpf_tuple, 0, sizeof(bpf_tuple.ipv4));
-
-	opts_def.reserved[0] = 1;
-	ct = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4), &opts_def,
-		       sizeof(opts_def));
-	opts_def.reserved[0] = 0;
-	if (ct)
-		bpf_ct_release(ct);
-	else
-		test_einval_reserved_new = opts_def.error;
-
-	bpf_tuple.ipv4.saddr = bpf_get_prandom_u32(); /* src IP */
-	bpf_tuple.ipv4.daddr = bpf_get_prandom_u32(); /* dst IP */
-	bpf_tuple.ipv4.sport = bpf_get_prandom_u32(); /* src port */
-	bpf_tuple.ipv4.dport = bpf_get_prandom_u32(); /* dst port */
-
-	/* use non-default ct zone */
-	opts_def.ct_zone_id = 10;
-	opts_def.ct_zone_dir = NF_CT_ZONE_DIR_ORIG;
-	ct = alloc_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4), &opts_def,
-		      sizeof(opts_def));
-	if (ct) {
-		__u16 sport = bpf_get_prandom_u32() % 65535 + 1;
-		__u16 dport = bpf_get_prandom_u32() % 65535 + 1;
-		union nf_inet_addr saddr = {};
-		union nf_inet_addr daddr = {};
-		struct nf_conn *ct_ins;
-
-		bpf_ct_set_timeout(ct, 10000);
-
-		/* snat */
-		saddr.ip = bpf_get_prandom_u32();
-		bpf_ct_set_nat_info(ct, &saddr, sport, NF_NAT_MANIP_SRC___local);
-		/* dnat */
-		daddr.ip = bpf_get_prandom_u32();
-		bpf_ct_set_nat_info(ct, &daddr, dport, NF_NAT_MANIP_DST___local);
-
-		ct_ins = bpf_ct_insert_entry(ct);
-		if (ct_ins) {
-			struct nf_conn *ct_lk;
-
-			/* entry should exist in same ct zone we inserted it */
-			ct_lk = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4),
-					  &opts_def, sizeof(opts_def));
-			if (ct_lk) {
-				bpf_ct_release(ct_lk);
-				test_ct_zone_id_succ_lookup = 0;
-			}
-
-			/* entry should not exist with wrong direction */
-			opts_def.ct_zone_dir = NF_CT_ZONE_DIR_REPL;
-			ct_lk = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4),
-					  &opts_def, sizeof(opts_def));
-			opts_def.ct_zone_dir = NF_CT_ZONE_DIR_ORIG;
-			if (ct_lk)
-				bpf_ct_release(ct_lk);
-			else
-				test_ct_zone_dir_enoent_lookup = opts_def.error;
-
-			/* entry should not exist in default ct zone */
-			opts_def.ct_zone_id = 0;
-			ct_lk = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4),
-					  &opts_def, sizeof(opts_def));
-			if (ct_lk)
-				bpf_ct_release(ct_lk);
-			else
-				test_ct_zone_id_enoent_lookup = opts_def.error;
-
-			bpf_ct_release(ct_ins);
-			test_ct_zone_id_insert_entry = 0;
-		}
-		test_ct_zone_id_alloc_entry = 0;
-	}
-}
-
 SEC("xdp")
 int nf_xdp_ct_test(struct xdp_md *ctx)
 {
 	nf_ct_test((void *)bpf_xdp_ct_lookup, (void *)bpf_xdp_ct_alloc, ctx);
-	nf_ct_opts_new_test((void *)bpf_xdp_ct_lookup, (void *)bpf_xdp_ct_alloc, ctx);
 	return 0;
 }
 
@@ -338,7 +231,6 @@ SEC("tc")
 int nf_skb_ct_test(struct __sk_buff *ctx)
 {
 	nf_ct_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
-	nf_ct_opts_new_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
 	return 0;
 }
 

base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
-- 
2.56.1

