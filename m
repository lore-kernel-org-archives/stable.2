Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118162;
	b=lIxeIPeSQw0HSBvuQPFfzmE26q/AdiylaU1jb7X5z+5W4kDlyt0tfxtZqILrJcMyNxS7
	 0mWyeF3gHBCFyzG9YMNCjkK3OfKGRf7AhT8NsS0IqJWsfK7jQ+OTfiViUUkMue+Qv9dES
	 wWqqNP9mWOKh9SXKBmSiuM+9CYAxZev87d624+wO73IYbiyIeGfBSBXE18CxQpGHg06f/
	 5kqbmcxUfLSnRrp4H2mJ0WE7lM7yFwKVRI3DtgDXZ3ntbjMzQTr4Nfyc3IRFVe0ab0Fbt
	 HipAdXuqf1KO/k2d3sih08f9vuu44a1EurgKcPIl8ZFCBsAbcB14rEmEk4TgXThnTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F2sx8RnBg6txPWKmR0/3rjoBp3jSDQ6mt/gu93l9fUs=;
	b=qKqS0YDEm8QJsZggTY8Rm40V+DT9SaYO59Wl7B8FhmmUZdGJCJHUYmF6qN6rGLky9W1t
	 yxJdnIWROFL30ZvW+CY8o/3ge4zn6X0Axhc5ju3TWLFWG1aUzSr1bibe7U1SAHStFd2q5
	 v4Jn4qmHujc6Yanz9MktM9YNqHAZWMCcXdr0mIw4El7ffVYC6UDphdpLzLfdX1h5AzqyT
	 W8ZqjsEEetZMTed9PN/qkd2sVctWlnNTD++M47pJnmcMZNo2d6vpnZ7wS4fxhHX660Hi0
	 kNPM50vbGBak+txyZSJihD2uAoCZCL5nExn+lGf3z4AT34xN3+3si+76/enhwIX8tYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StRiyRrl;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C1C606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StRiyRrl
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so2510402a12.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118161; x=1798722961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F2sx8RnBg6txPWKmR0/3rjoBp3jSDQ6mt/gu93l9fUs=;
        b=StRiyRrl0F5XE6oL21IL1IsvyBOugMKvr4yqgWKL0n6VpxnF6wBRZKbI6OmqptFhqS
         K3GvAnTz6JlRkmGXE2Y5v4Q2XE8+VBTlZi9N2BG6pSUw/4B9XsLTw96f41XX7NPwXngp
         jL9vrD6hpb426UMorBXO50Wih7cr8C0dTQs+AydC6GPecHiHmqhpGsKLeUkueFToY4PN
         1RAj+vrCF6Z1talY4DIHMRJvjZOBEY6tcf3UdOc9+2JaJ1EDX47IbvsQH6gzDv2awDJ0
         fD5d6wJtKSFo8CRpS8z8i4iN6qOmZNqlZfFbrkIWzujF3x0ro9WB80VJ6mysWfFv5pg5
         8JoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118161; x=1798722961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F2sx8RnBg6txPWKmR0/3rjoBp3jSDQ6mt/gu93l9fUs=;
        b=Yo1l/xwEcZJN2XDiCqYSYuroK0h7bTU+t57sxDiYs8sM3X/p990tIkyPG8NHvLxdnl
         AYV79j5rEZT7C45ewMTtPnN/he1DMMi2VRA6tNo3JNGRYSryn16e6+vGDGLu+OeGD6lC
         c+nHX8dSiXSgUSy7FBfKeF764VrSIrI3KZlNULa2JxEzkx5jgv9r0jDs0R/PWaDYCKu1
         J/YWMy9xOy2CB5YHAi4ijeOaxaL86Va5FD5YJcJCGPCQGMlkbGfOvg/qs7O4Uwr5YKxh
         35DpAUmXhTEGKwhrJAjcOVfcmIZlKi3l0BWAax7AkpYk80HY0K3MddKk0v+gQrgmquQA
         xqKQ==
X-Forwarded-Encrypted: i=1; AL+hErFpI9qZTL+NJc42Zd4icXZBcZY4WDzt1F7FcPFA5kFhf9UiVNuFp0XqsfFa1e1qQdzcI0CQF2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZNfTm1G87xTvWx0p+FOX6URc+kdC1IbCM4G66pCt7xrJPvZBY
	EFzgW5Vq4WmvH8Dn1cAqo+hKktoAeRGo9s7gPpYUCwbDVGWJym24DNno
X-Gm-Gg: AZFdTZe/7hVy5D+7cW6a3ksEF+4wZOf12GGhOwdLP7G2fyvwBVE82bzrUu/Cy4zXSum
	+A30hgkugziy/iQfgUbKZVTspVA4zjuEdPeVoAwjEDoZcxTilvUsRtE2qj8t0AVpbdde3VnzYA6
	cDB7kCM/zo9uphf1Sm3bc2xVXC5gwvEFzNxTzpQWP6Cl7ZJPZCXP7ECGiYKJRDiaj+srkrTFZNF
	rSCwhBtI2jrZa1j2cquhiNeNkg6HQjCtFW7pCOi5tu2M8bWzSNVAvLJKr5KTZG039z4FBnvnxB4
	6Hy8ag3d9m8zPhh3AET7YfWq1CFIcT4DmFEwyMeHd+lI+N0bdMztHq4pLrbuxAdN6HlJFqbrJQl
	rRW6O4YeJrJwHLhXynk5BtYAcX0YohDwstMoRDqTd2Kykwj9msCiOtOKVwWIdWf32DlgQzcuK5K
	3u3azWIOLPDJFM0ChokN/W3MyN8TlOgncm7w0N4mf866wGYODpD6dkO9jpIXfG3xR7ICKRDOq+u
	kOq+oPdmbWa2gfdesouvSM34lQfSXTq8KTJnJ3hd3YCs20MQvTq7+9TMexPhdxAUOsX3aRoCNOM
	kQG9Gh3etcj66zridcpeRJZE4Ejy2hhsk7POufGIVvlxtDA6f2wOtsac9KU7
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr7922747a91.67.1798118160909;
        Thu, 24 Dec 2026 05:16:00 -0800 (PST)
Received: from openbsd-7-1.localdomain ([159.196.181.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm29575121a91.2.2026.12.24.05.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:16:00 -0800 (PST)
From: bcoles <bcoles@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: pablo@netfilter.org,
	fw@strlen.de,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Brendan Coles <bcoles@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] netfilter: nf_tables: do not leak an address in NFTA_SET_TYPE
Date: Fri, 25 Dec 2026 00:15:46 +1100
Message-ID: <20261224131546.80436-1-bcoles@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Brendan Coles <bcoles@gmail.com>

nf_tables_fill_set_info() reports a set's backend by formatting the
backend's ops pointer with %ps. That pointer addresses a const global in
.rodata, and kallsyms holds no non-text symbols unless
CONFIG_KALLSYMS_ALL is set, so the lookup fails and %ps falls back to
printing the raw address. NFTA_SET_TYPE then carries a kernel virtual
address instead of a backend name. With CONFIG_KALLSYMS unset the
fallback applies to every %ps and the attribute always carries an
address.

The address is not an arbitrary pointer. ops is the first member of
struct nft_set_type, so it is the address of the backend's own global,
and a set created without NFTA_SET_DESC leaves desc.size at zero, which
both hash backends decline in their estimate() so that
nft_select_set_ops() settles on nft_set_rhash_type. Subtracting a
per-build offset therefore yields the kernel image base.

The dump is reachable without privilege. nfnetlink_rcv() gates on
netlink_net_capable(CAP_NET_ADMIN), which resolves to ns_capable()
against the socket's network namespace, so an unprivileged user
namespace satisfies it. kptr_restrict governs %pK and does not apply.

Only emit the attribute when the pointer resolved to a name, as
net/can/proc.c does for the same idiom since commit b98179a6e194
("can: proc: remove pointers from CAN specific proc output").
Userspace must already tolerate the attribute's absence, since every
kernel before the Fixes: commit below omits it. NFTA_SET_COUNT is
unaffected.

Fixes: 0014af802193 ("netfilter: nf_tables: export set count and backend name to userspace")
Cc: <stable@vger.kernel.org>
Signed-off-by: Brendan Coles <bcoles@gmail.com>
---

Found with assistance from Claude Opus 5 (Anthropic), which read the
nf_tables source and spotted the %ps fallback. The claims above and
below were then checked against the tree and confirmed by booting the
kernels named, rather than taken on the model's word.

Affected configurations:

  NF_TABLES=y,  KALLSYMS_ALL unset  -> kernel image base, byte exact
  NF_TABLES=m,  KALLSYMS_ALL unset  -> module RODATA allocation
  KALLSYMS unset                    -> unconditional, every %ps
  KALLSYMS_ALL=y                    -> symbol name, nothing disclosed

CONFIG_KALLSYMS_ALL has no Kconfig default and depends on DEBUG_KERNEL.
The in-tree defconfigs for x86_64, i386, arm64 and ppc64 set it, so
those are unaffected; riscv and s390 defconfigs leave it unset. Note
NF_TABLES is tristate, so CONFIG_MODULES=n forces it to y for any
kernel that wants nftables, and the goals that remove module support
also tend to remove kallsyms data; the two conditions are correlated
rather than independent.

On how common this is: general-purpose distributions build nf_tables as
a module and set KALLSYMS_ALL, so the combination is unusual there, and
the module case discloses only the module's own allocation. The builds
most likely to leave kallsyms data out are embedded, appliance and
single-purpose images, which are correspondingly hard to survey, so I
cannot say how large the affected population is. One confirmed case
follows; I make no claim beyond it.

Talos Linux v1.15.0 (released 2026-12-23, kernel 7.3.10) ships
CONFIG_KALLSYMS=y, CONFIG_KALLSYMS_ALL unset, CONFIG_NF_TABLES=y,
CONFIG_NF_TABLES_INET=y, CONFIG_USER_NS=y, CONFIG_NET_NS=y and
CONFIG_RANDOMIZE_BASE=y, read from the config embedded in their
released vmlinuz-amd64. Booting that kernel unmodified and reading the
attribute as an unprivileged user gives, over five boots:

  _text                 NFTA_SET_TYPE         delta
  0xffffffff98000000    0xffffffff9a50e188    0x250e188
  0xffffffff95400000    0xffffffff9790e188    0x250e188
  0xffffffffa5800000    0xffffffffa7d0e188    0x250e188
  0xffffffff83400000    0xffffffff8590e188    0x250e188
  0xffffffffa8a00000    0xffffffffaaf0e188    0x250e188

The delta is constant while the base moves, so the attribute discloses
the running image base exactly.

0014af802193 is an ancestor of v7.3, so this is in the 7.3 longterm
series. That matters if the affected builds are, as the configuration
shape suggests, mostly embedded and appliance kernels, since those
track longterm releases rather than mainline.

The same construct was fixed in CAN by commit b98179a6e194 ("can: proc:
remove pointers from CAN specific proc output"), v7.4-rc2:

	/* %ps falls back to the raw text address when the symbol
	 * can not be resolved (KALLSYMS=n, stripped module symbols)
	 */
	snprintf(symcheck, sizeof(symcheck), "%ps", r->func);
	if (strncmp(symcheck, "0x", 2))
		seq_printf(m, "  %ps\n", r->func);
	else
		seq_puts(m, "  (unknown)\n");

That changelog gives the reasoning directly: "exposing kernel addresses
was acceptable when this code was written the times have changed".
nf_tables_fill_set_info() has the identical construct, and this patch is
the same change applied there.

A #ifdef CONFIG_KALLSYMS guard, as used in
net/netfilter/nfnetlink_hook.c, would not be sufficient here: the
leaking case is CONFIG_KALLSYMS=y with CONFIG_KALLSYMS_ALL unset.

A more thorough fix would give the backend a name rather than deriving
one from a pointer. struct nft_set_type carries no name field today,
which is presumably why %ps was used; adding one would take the pointer
out of the path and make the reported name independent of the kallsyms
configuration. Happy to do that instead if preferred.

A reproducer is available if it would be useful.

 net/netfilter/nf_tables_api.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -5051,7 +5051,13 @@ nf_tables_fill_set_info(struct sk_buff *skb, const struct nft_set *set)
 	 */
 	DEBUG_NET_WARN_ON_ONCE(ret >= sizeof(str));
 
-	if (nla_put_string(skb, NFTA_SET_TYPE, str))
+	/* %ps prints the raw address when the symbol cannot be resolved,
+	 * which is the case for a .rodata symbol unless CONFIG_KALLSYMS_ALL
+	 * is set, and for every symbol if CONFIG_KALLSYMS is unset. Omit the
+	 * attribute rather than disclose a kernel address.
+	 */
+	if (strncmp(str, "0x", 2) &&
+	    nla_put_string(skb, NFTA_SET_TYPE, str))
 		return -EMSGSIZE;
 
 	nelems = nft_set_userspace_size(set->ops, atomic_read(&set->nelems));
