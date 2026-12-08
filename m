Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705200;
	b=rdPOD06+cG+eugTHGeiAznBKAlVRmFodULHJE+mdVnDHxrmJ+5btk+Kpr6wTgr7MNrQg
	 9z1CsivyfYmAAi6WXZuZL18rQoRk29+X0ussvV6trwL/fW7JXL0x6cD+nMcOg0NGkwGyY
	 a3zuJf301S8ceJnr8CsLqeZWEB8IzfOvNKuzf7avt/sUDVGVWeQa/0WCBTIavI4QtOqLE
	 9TEjJL+bMHZOpSk/qF8YD1/2Al+G7RXZ6pg8SPaiuR6iYoRUEvPOHLWjqn//8CRS/2+Ya
	 zhhLAbiy2J8ZSXa9taMkhRU5xVZJWLRipYkC6iI0GXGphNAx0MqNcn85lIaa5lDvWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9N33aXfHCjHP4ogtETT8us5uGGvTPKLaVQ+8vJOvKy0=;
	b=YH8mysBIz9xvk6rYfxXSqHzOTuReafxxmt0sZa+6GlsZJ9Ft0AYWNXDo9EmxzFvRrkGt
	 cThYbOzFpdCDFL/I3LcHl3PtWvanttZ0Dr3zuqf+ZFQN4UZM2lM6fu8n/U+Rd6X9atMmN
	 4GC7rVKOKrSMfEJWJaguajNDRy0GiFCzqw+wL036PXnBLmDPc4tTLK/VygL6sH4Lno7JQ
	 zSUcbXZinqha5zYzUTfb/yX++B2AXTPKUkysMuV7wOsE3lua45xGRE6BeFw2cdnhGyIAN
	 RP4SAyGV8T86L5THEg6I9g69EzHEtUPPNCR8ZxtOHPgRPouy9uFy+a3vgXO0eZt/w5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QRTypBKq;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503E0606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503E0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QRTypBKq
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5578d07096so71317466b.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796705199; x=1797309999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9N33aXfHCjHP4ogtETT8us5uGGvTPKLaVQ+8vJOvKy0=;
        b=QRTypBKqgYPGiwvEptOo6XuBQmzh2RBSETIwx6XWY/DJ0UHmPJSjvy01si7/Aum3IK
         LCKne7PYwYL5iv+ei2wSya1gcRa7rDWnji4PL+/vM+gE/iGdb+rLT6y/bqYdzR0tTCcT
         9HsygPP8Kv2EsbN1MP27UJLiOMHFKB7srUhH2LzIqdn6D3SSvO8anley/+QVtAKCAsd3
         cm/n7Pd72ATIO5vtSSIcakfAGvlithlKclxx6Eq3wDhCwZ3jkROcnuWzph+v2QqPpZKe
         +qGDo1Z/RYmovA0mM89+xhWx4uvDdSi/ksgbm++5yxv02TXrK/6rFTmgbDCnG42vUGlS
         myJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705199; x=1797309999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9N33aXfHCjHP4ogtETT8us5uGGvTPKLaVQ+8vJOvKy0=;
        b=p3hvOTbwyoJTjbNm42E4JD/qhtkSFJkq6Mdp+XKNpTT++N6iZvn80LQ56J26NFt/cE
         up+WHm7YvKW0ubb3CaWIP/L+BN1glaX9hdSfrq2XkfgDl9Ejkn5ONHE38nXr4BMl2+J+
         2y6DUxm10BBIB58FeZqEB5v4wTQIiHROKXgFU+3BHK4iDiXUYR+9Cgq+/wjgJ+kfOrF+
         bNk9aChobQMt/XwZYoWLYPJ+tufRNml/3YvY6Wp9e3VQhXRd2+NkOexOj6ExnhHq9OFP
         ZJJppuREtVdnEaz6b3/hb0Wk1ENjftfHERx4r+fH5tNv6hk8Far6PoPGhAmpLjo9ztWN
         uscg==
X-Gm-Message-State: APuU4Z8rsz98FfMH9RUzClRV1w5nNqlT+CXj9tVCMDknwOFcUGy5DHgK
	SMsS3nL5Ulf7Taw65n2RkMRWxaUb2Rf9yAA46vbooUXappXz7aZA1XRSltk5tCDDcUzpQxEjHxy
	8WmoRk5E=
X-Gm-Gg: AZFdTZcTuI1CBhR2ccd5XltdjVMglcxZubUeMMRzFR7Kg3UhHdfuZr+1/0tDNLoKB83
	Wb2fURraJYHTKnqKxNgvcI5Kc3AS8oZxp+uH0jbAXYX8JEvwUaU5gMjVdxU68Z60yr4e0IkWLKf
	nqTsdHO+5+aB7YWjY6AdhP+J3GswOcwezkuLhwPyL7L2Bmf61qq4ApzJjKc1RZWgfnb0l9HOfUM
	tj9insi7V2r/jECViG1g8Rp6Fl1o99bl9cOf56jVX5swLWmnpjCD4JDGoPHT7RWKCWkXaaNX/+t
	Iu1SC/C2SLBrJPHbdfJ1ZJdDl4HIuTl4076IejgXyX71Jso749FAehsIVpcmT2NgZKgZacC11go
	b+XICpDedGdXR7mS/T4XLFhNgZ+heKEshe8f+Wcc4WfmTL25mnPu81V+3ZBhH38U6NOIhop53T7
	UR1x5dtTx3yNv+liMzON20IazxIq8+1BLerVuWDF/O7VXvOA6+TedfmQGCwbvUMgodEEZiCV4hj
	0sgXPs6oX1/rfx8YcG63bI2EwPh38C64asWf35Rlh4ZZAWaI181t26Gk8EWitNxWHjF5zcm/wNl
	EYCR8ilVbbChBZ7dz9zJ6i6t6HSe5eboBV9hnC/6grMMlaSIQ+oQoldqt99Av3cY/U7Ussv5lde
	3/HlQgj8OcjE7/hyPxS90UA==
X-Received: by 2002:a17:907:db0f:b0:c48:a838:c17e with SMTP id a640c23a62f3a-c5576fab242mr77125266b.14.1796705198651;
        Mon, 07 Dec 2026 20:46:38 -0800 (PST)
Received: from localhost (114-140-72-247.adsl.fetnet.net. [114.140.72.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm6971567b3a.38.2026.12.07.20.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:46:37 -0800 (PST)
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: stable@vger.kernel.org
Cc: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Subject: [PATCH stable 6.1 v2] Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"
Date: Tue,  8 Dec 2026 12:46:26 +0800
Message-ID: <20261208044628.55877-1-shung-hsi.yu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208042823.49025-1-shung-hsi.yu@suse.com>
References: <20261208042823.49025-1-shung-hsi.yu@suse.com>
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

Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
---
Missing the sign-off in the last email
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

