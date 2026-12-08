Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704112;
	b=EiZc0s9XHqYmAs6Kb3z4Cv2aqbWQikl4hJYK6s8YN3KfS5cm12YeHV0Kw/ZApR5IHbne
	 lWXZDutlXstONkWcFvzgGMY71Lwb4ynMa4GwX8Q5DSWEEKhtZZeF/HZXa56ZfZKv04OFd
	 no3ZEbLlDe8tyqM1+4v2w12owSTHgzfUZIOwpFVLcIzpawhIs4RwmfD5mySxKbG0/IGrB
	 VItULVrtg9iiQApQJI0MaiBNEpOcitUjUCEsbLBkWaL822R5c36g/dI4DsZXV/5NoxvzK
	 GiFocnctHPwr6xPPbnXd9Fiwf0usLfb/+EElY4tB6bUjjo8xaQNkGjjh28aokqdPqnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A1jdmcPka2mpD9jxfn5cq4dXL4B9VCr61pN0iWvmt54=;
	b=fspRZH3MG9qkQ+ZxQNXhRjU00hqg/rEg30EBFNFjaBH+B5dzxZP2RlAB+UuuvaD0rLOz
	 xoyjgB1oe7O7aHTyr67Tv4VyyfRemPciullcb4Q2Gsl+XYErKu2Q4u5Q3OIP87a/8Sex0
	 s0Q9+tcEZsGxqFkFRj61RFEs0TGmkb92/B8xDxm9KUWnGXBIhTi7rJPtxlQ5gFkMq3Ogd
	 9brSBkvkVtIl5+XEzAEqdgIEkLs4lm7Lw/7mflYch4IWUKfpgUvUTAQ5bXcnAAqBRpWcZ
	 krkWZAK/CSCtfEDZPQVMksX5WZJq0vn9SpkkHxRwpplNy1AxWbd9TD7hHnrNQQyHdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AFsfCR75;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FEE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AFsfCR75
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c527383d51eso79509866b.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796704110; x=1797308910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1jdmcPka2mpD9jxfn5cq4dXL4B9VCr61pN0iWvmt54=;
        b=AFsfCR75SvVwADK0SM+I6Nh/mos2rPjheqQLNr9W1iELiRWxmcQDqlpytRvD8l2Hol
         6VjIw9ELMwSgpRDapTOI77Cy9Xoset4RkkCpgERwlXzjwagEz33kZgKOymiOMe47Jv5k
         JD0o7qdJEaZRRYd0s4gus5ini23LnpPm84/rlOnzopa2+C4v+FZvXDVE5Hsf2n+mtREl
         ymAWBgOg5W5VrZNburfqBY7nC2QqP9ushwrD3bPKJNHZsbxFGJStFwRiHhJG3WbYNOX9
         onUdTzPlPCWR+wWs2RYO6NGLYF9F3taJ58YlzhpjTH4AA3T8UqcObLi8ekRgKNzhh2p6
         bE6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704110; x=1797308910;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1jdmcPka2mpD9jxfn5cq4dXL4B9VCr61pN0iWvmt54=;
        b=wWpzbDKcv27s0C0aDtX0aoECz1n8tbYikUCbABcV1sdV3nOFy8mBYt6e03g594zH6Q
         UuVNj2H2+6njLLIcZ/wGksCvyYxxHkiiqv0AgDDQzqYDV2376WiVjgVfPC/HBwXzuboP
         7vmWY6rBqg9sy8u0eOK4IW+f+Gg0olEQvpK5Sang9ZyY3oWJhCvGXSR2l/4x7D6izfD3
         56T1zfNczgQ+N9T7AgkzjsmQ+z9iuX4VZu3OndxJ13peo26DOQCr3/nwJLsfxQwIRihd
         4IHiIb3ur3pelCo9hXyCzl4lJOmYjGfd0oAko5RGTcdOckDWiypdXPv8vBbm2Elow2FP
         1L7A==
X-Gm-Message-State: APuU4Z8eFE7bixdpK9j6k8XIXumvFIfbsJQ+ocN/CLTg6RxPd6G2LlL7
	6wgvWWYEDmnMkBuQSQbKXxwPASU3EDPU+gL3rWYrhCohIupgCCw6H+tReXiJHojsYMwlniWuMpG
	fS//X+aM=
X-Gm-Gg: AZFdTZfKUr9+2ItiZVgo0vIm0NF3nQusIxS1GD76r5O8TMFdc0AHOC2UDDmwD7q5QrG
	smI4P28jzqdVltv7PggdjQgUaKwAd38ofSYWNuHtsiNfJqDlxqy/bxWtyGqWQe2DQOFXGdNhJe1
	alDDeRIk9JLrG6xlKmK+Lj9dkjVGtTbf0IqhLioeG13QbL3k0WJl+UL6vZUtenTE3nPrMc0c6kD
	upkJPuMwOVeFjHVPeU3iPJam2x7UmcJY6gXDmPJS7+NRi5ire0+IH/58bHzlJooB/f8Dfx/N5MQ
	Mj3B1aE2ZFNHnCJAfjZmKmjtzTftY++oidkA2igE9RpVF17mWSdfpMPxpRKeN+2Mdgm+dSXb2p2
	QNC5Ea80cV5z+0tKcXtM9BhvrjTjZKhb/GpDCJlGb8zxMb90kXX3YvckZTHeKFxc3HeGoydOzlc
	JdDJs7RlEr23EEwKlQzH+9MAg/TZ9+CqxESe51diO3EA0TW6t8/zHhVVfb4hyT4rTU/CWZt1X7H
	//KgFBjTUSs0n/80N6qbvb5pQIqG2GFTSz1QNb2hcwQu6p5prk2ktaSJGlttvs2qvHuammsqyq3
	QsebRPvowXMEB1oW4yKq0amlFgkwj6gKichEHwO+uJ6lE7TQapNSI4U9VsaacVMg+vwyCQxNHob
	FiZ9qj32LwHNGQ3KnkvW/BA==
X-Received: by 2002:a17:907:db07:b0:c55:5428:e6f3 with SMTP id a640c23a62f3a-c55770b6d88mr84455766b.31.1796704109905;
        Mon, 07 Dec 2026 20:28:29 -0800 (PST)
Received: from localhost (114-140-72-247.adsl.fetnet.net. [114.140.72.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm61101825ad.48.2026.12.07.20.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:28:28 -0800 (PST)
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: stable@vger.kernel.org
Cc: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Subject: [PATCH stable 6.1] Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"
Date: Tue,  8 Dec 2026 12:28:21 +0800
Message-ID: <20261208042823.49025-1-shung-hsi.yu@suse.com>
X-Mailer: git-send-email 2.56.1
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

Since 6.1.192, bpf_nf/xdp-ct and bpf_nf/tc-bpf-ct fail because
test_bpf_nf.bpf.o can no longer be loaded:

  failed to resolve CO-RE relocation <byte_off> [138] struct bpf_ct_opts___new.ct_zone_id (0:4 @ offset 10)
  libbpf: prog 'nf_xdp_ct_test': failed to load: -22

Upstream commit a87f34e742d2 ("selftests/bpf: Update tests for new ct
zone opts for nf_conntrack kfuncs") was backported to both branches as a
Stable-dep-of 5e8c349bc8d7 ("selftests/bpf: Fix flaky bpf_nf test when
random NAT port is 0"), but the kernel feature it exercises,
ece4b2969041 ("net: netfilter: Make ct zone opts configurable for bpf ct
helpers"), only exists since v6.10.

Reverts 6.1.y commit 2af4d8146c6702f579178094ba44e160790438d7 to fix the
failure.
---
 tools/testing/selftests/bpf/config            |   1 -
 .../testing/selftests/bpf/prog_tests/bpf_nf.c |   7 --
 .../testing/selftests/bpf/progs/test_bpf_nf.c | 108 ------------------
 3 files changed, 116 deletions(-)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index 93cd02c417fc..59cec4244b3a 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -62,7 +62,6 @@ CONFIG_NETFILTER_XT_MATCH_STATE=y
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
index 2dc3ee964ee8..917234b35c68 100644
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
 
@@ -241,97 +221,10 @@ nf_ct_test(struct nf_conn *(*lookup_fn)(void *, struct bpf_sock_tuple *, u32,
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
 
@@ -339,7 +232,6 @@ SEC("tc")
 int nf_skb_ct_test(struct __sk_buff *ctx)
 {
 	nf_ct_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
-	nf_ct_opts_new_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
 	return 0;
 }
 

base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
-- 
2.56.1

