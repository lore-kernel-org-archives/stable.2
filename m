Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797053946;
	b=ZEJv+bQXNVor9r59sHdGOrX0QYrgM9wZ9TjeXHhWK6QLAdx3l9iisNn/lYjXgCHzCAR6
	 tUA2X53lDzMqwZ8lB2KiZa74I847kZZz4XVwl5rNI9YnDO62kCwBLfptvQR1XWJh5mpvK
	 /sr6OBOOQsWUQeFs6cEPs497LHhb4b7pel9n7AC+8AdaxI+xBEREuf21vi89nUf+gEUq5
	 SIygOO+nnmAizxcJAOEuq65I2dlevqW4Ilf7yYCQx3wz8omoPZJBS5HpelXzifpkkvxqM
	 fNvXtQAu8xkEtSRB0D0IEmPksyQonc902vh+oRdr9fLZwMxLewMPgfNolsjMPivBEmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053946;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XrImJ/qRrZowl7T2XZ30HjrW/55nOtPtKrMMWwL5O4M=;
	b=OtMZZ8hTJOiNIDO59E0/iE+iYgw92ZP5VZNl/D4Nqv3Vwx9rBic5d+87qLhwabBfZ6wU
	 MkCDcZbfqtfL8hBPt4Kv0b+tz0LKxmwLAyjJO/+Jsq9tjaK19K2yVewTEkUagjVzO7upB
	 LrByeePabSTIJt431Zq4bF/kKKdyjR7gYfm+NRAvgoNHP0cZKxVsvq/SkTMVpqLqeZGKF
	 +q6c0jDm8qRu8D8Cr/qHs/heVFJ5GoWH7ZNaPcCWJrT6vfA6SlkBFPlFnef1xWPjIh9w2
	 wS2B4P7vGmS18uNat0Z7ROSWtawLZUTgN1yO7tvoK4oZYAjebEXTkdiJZwKFmmdcauw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtLlm5cP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4A8606A31A;
	Sat, 12 Dec 2026 05:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtLlm5cP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797053945;
	b=dJ4CMKR40t9VFS41DzqPZqWt1H/xJC36gKsSr6QT0HeWT1cB78lhMcUMCTkma9AosmLA
	 4d+L+3r8xyk+WXxhvUnVsjFgTfzWnJUbI/6lm/DzVZsaR5o66skfexo9FmFTA4BC5Jkm9
	 ZsqrPgeiSzwQBpanUZxekwaWClxM7njwjytS2OyxCwZ1YGyo0KvqMBSstxJ5F3DyIsoPz
	 l1F8r9s4EeZtf/NHbP3TGvSOVHQcV8KEQ8rwlAXy1jldZ4dhZ/Nk8T1DzCZjW72PL3M5p
	 v5uOL2vby4wx7yWHPYaSxterhtVYaG5hYALJPLQQOgDpH0rqKPsIR8sv3w+PHsIJd8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797053945;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XrImJ/qRrZowl7T2XZ30HjrW/55nOtPtKrMMWwL5O4M=;
	b=jJio0gjyDdPfVujMm7fFBQ0TgZb86fBkm56+mxwNpFIfOop1yuMSlC1PdEfFHkMTePMp
	 QZZuRrtzGiE98tak+PAi4aWXOOOJ8xrtjMapdbbrfcDQyO7GtrAyJAxjrG2qOECl1owWE
	 QNRyI1Onjsw/XxB7FKy6Hwnidq+cBj50LG6/Y4yjaJ4OfkExg9P/ilaJOJXKNWTW4z4QA
	 Gi1i2FSRs47SKUMTboR0ulmW0w0i+hZ6mflEVmwBFfXTFsgpcwkBgNUsXx4YFDzKwDY9W
	 WfjGJ83uCHcxwjfu8wn7Cf6GeGaJSMy85KC5jKrCCT7TctEg2d/FueYOVGsCsUlLo3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 453DB1F00936;
	Sat, 12 Dec 2026 05:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797053945;
	bh=XrImJ/qRrZowl7T2XZ30HjrW/55nOtPtKrMMWwL5O4M=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gtLlm5cPv77ZOEavyz+daevwCb+q0PFjLDHId550GLZ35DBY9qMWxLFbHdXK3eDzG
	 Y7WebgoLoIKm5tmgbNUP7Pmvxx0L7ZZGNZkXRzJcW1+J/vueOoCDyvnbDA4/sRcsRF
	 roPN3wp6WbaX6/O690e9fS0cXsbK7aqGIS4IPPiidcj/KcyteYAXFzHIFni0QgEp0E
	 k1HPHJYUL0LA0KpS+wPgQet6WWzKKzHIibSe61W7uuSEPuqC4c4S2PSc3fQZbmxf/E
	 XCTIdDWIjzEIX8EYhGgMhe9eWLERGIOksIVlE++zQMsGLW4S/5sHx0vt2iyUWarkdG
	 nQqQIg8WMcxMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C8BEE52C70;
	Sat, 12 Dec 2026 05:39:04 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 05:15:05 +0000
Subject: [PATCH 6.12.y] neighbour: Enforce min/max to
 NDTPA_INTERVAL_PROBE_TIME_MS.
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-neigh-612-v1-1-c49e601093b6@certik.com>
X-B4-Tracking: v=1; b=H4sIAFjYHGsC/z2N2wrCMBBEf6Xss1vNIiH1V6QPuazNiqSSVFFK/
 91EwbeZw2FmhcJZuMCpWyHzU4rMqRa168BHmyZGCbUDHUgrUoSJZYpYM5pBG63MEI6kofr3zBd
 5fbfOoHtF/RvGHy8Pd2W/tKFmOlsYXbbJx4YKp7DM8w0b3/8PYNs+It9/Yp8AAAA=
X-Change-ID: 20261212-neigh-612-89686189d426
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>, Jakub Kicinski <kuba@kernel.org>, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797052504; l=5022;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=djEknda7fIyiR8aI4Dh+xXnhIoIK6nxDiwTJW5hxxxA=;
 b=g251M9iXs6Za72WubbFX79apqt5hVxQQndtS0ulqCEhfYXDRIwcUYnYij0uBiAKAEkqv6ZKqQ
 U4BBV0X+PfkBqO+pm3VzPOqSFZVvsM9k/VwpJw3xcc7Tz1VfpjjpK4R
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Kuniyuki Iwashima <kuniyu@google.com>

commit 6d79b223ec44ada58ad37db42f539b60985a7722 upstream.

NDTPA_INTERVAL_PROBE_TIME_MS sets .type and .min but misses
.validation_type, so no validation is applied:

  # ynl --family rt-neigh --do setneightbl \
  --json '{"name": "arp_cache", "parms": {"interval-probe-time-ms": 0}}'

  # ynl --family rt-neigh --dump getneightbl --output-json | \
  jq '.[] | select(.name == "arp_cache" and has("config"))
          | .parms["interval-probe-time-ms"]'
  0

Moreover, nla_get_msecs() uses msecs_to_jiffies(), and u64 is
silently cast to u32, so a larger value can bypass the min check:

  e.g. 4294967296 == 0x100000000

  # ynl --family rt-neigh --do setneightbl \
  --json '{"name": "arp_cache", "parms": {"interval-probe-time-ms": 4294967296}}'

  # ynl --family rt-neigh --dump getneightbl --output-json | \
  jq '.[] | select(.name == "arp_cache" and has("config"))
          | .parms["interval-probe-time-ms"]'
  0

msecs_to_jiffies() returns MAX_JIFFY_OFFSET if the value is
larger than INT_MAX.  Also, INT_MAX ms overflows int NEIGH_VAR()
when HZ > 1000 (Alpha, MIPS), and passing a negative integer to
queue_delayed_work(unsigned long delay) causes sign extension,
which wraps around the expiry time to the past, resulting in it
being handled as 0 delay in the timer wheel.

Let's use NLA_POLICY_FULL_RANGE() and limit the max to 1 day.

The same max check is applied to sysctl as well.

Note that this controls the probe interval for NTF_MANAGED
entries, so the max of 1 day is unlikely to break any
deployments.

Fixes: 211da42eaa45 ("net, neigh: introduce interval_probe_time_ms for periodic probe")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260909233143.2401847-3-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.12.y: omit absent rt-neigh YAML schema ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.12.y has no Documentation/netlink/specs/rt-neigh.yaml, so that hunk
is left out; the code changes are upstream's.

Tested on v6.12.121: allmodconfig W=1 build of net/core/neighbour.o,
base vs patched, no new warnings. Under QEMU/KVM, setting
interval_probe_time_ms to 86400001 is accepted on the base kernel and
rejected with this patch; 1 and 86400000 are accepted on both.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 Documentation/networking/ip-sysctl.rst |  2 +-
 net/core/neighbour.c                   | 17 +++++++++++++----
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index bc41d23a3376a..0b0c771e95cdb 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -221,7 +221,7 @@ neigh/default/unres_qlen - INTEGER
 
 neigh/default/interval_probe_time_ms - INTEGER
 	The probe interval for neighbor entries with NTF_MANAGED flag,
-	the min value is 1.
+	the min value is 1, and the max value is 86400000 (1 day).
 
 	Default: 5000
 
diff --git a/net/core/neighbour.c b/net/core/neighbour.c
index 172974574f18f..d04266d30c378 100644
--- a/net/core/neighbour.c
+++ b/net/core/neighbour.c
@@ -2304,6 +2304,13 @@ static const struct nla_policy nl_neightbl_policy[NDTA_MAX+1] = {
 	[NDTA_PARMS]		= { .type = NLA_NESTED },
 };
 
+#define NTBL_PARM_MS_MAX	(24 * 60 * 60 * MSEC_PER_SEC)
+
+static const struct netlink_range_validation nl_ntbl_parm_ms_range = {
+	.min = 1,
+	.max = NTBL_PARM_MS_MAX,
+};
+
 static const struct nla_policy nl_ntbl_parm_policy[NDTPA_MAX+1] = {
 	[NDTPA_IFINDEX]			= { .type = NLA_U32 },
 	[NDTPA_QUEUE_LEN]		= { .type = NLA_U32 },
@@ -2320,7 +2327,8 @@ static const struct nla_policy nl_ntbl_parm_policy[NDTPA_MAX+1] = {
 	[NDTPA_ANYCAST_DELAY]		= { .type = NLA_U64 },
 	[NDTPA_PROXY_DELAY]		= { .type = NLA_U64 },
 	[NDTPA_LOCKTIME]		= { .type = NLA_U64 },
-	[NDTPA_INTERVAL_PROBE_TIME_MS]	= { .type = NLA_U64, .min = 1 },
+	[NDTPA_INTERVAL_PROBE_TIME_MS]	= NLA_POLICY_FULL_RANGE(NLA_U64,
+								&nl_ntbl_parm_ms_range),
 };
 
 static int neightbl_set(struct sk_buff *skb, struct nlmsghdr *nlh,
@@ -3631,12 +3639,13 @@ static int neigh_proc_dointvec_ms_jiffies_positive(const struct ctl_table *ctl,
 						   void *buffer, size_t *lenp, loff_t *ppos)
 {
 	struct ctl_table tmp = *ctl;
-	int ret;
+	int ret, min, max;
 
-	int min = msecs_to_jiffies(1);
+	min = msecs_to_jiffies(1);
+	max = msecs_to_jiffies(NTBL_PARM_MS_MAX);
 
 	tmp.extra1 = &min;
-	tmp.extra2 = NULL;
+	tmp.extra2 = &max;
 
 	ret = proc_dointvec_ms_jiffies_minmax(&tmp, write, buffer, lenp, ppos);
 	neigh_proc_update(ctl, write);

---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261212-neigh-612-89686189d426

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


