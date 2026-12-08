Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710920;
	b=mg80ZMQnr4z0znn/lGbOuXKAc5LbkPkww/eMJJi9zHrh5GW+RumOvJySK2IkvnGoabuy
	 JuZIrbK7iByxzHlRKwg13pdYM5VW6DkbpUNIUDQjO0num5bsi2dbDFCrOuoxLnJdVlqmK
	 hcd2zEukTdQT7h/uPmIShQeIBk0jHOMkbhwmpPKKrvHWIik4tEQ0bfrBl+Zevd32bsUIe
	 PMmpDwSITzRLsmaMU0JIXXGv5U5mVJoej2U2jPI+YRvSSBSANTAgpQD0TMpCsrr5Ml0sP
	 qbr9ZAWtIymLEM6mxaQMZs2GuEhuY2p0joJvr+g90HYuoYrYlOqqYbsFAzCI0h/TMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=t0+KmCCe759rd6l3yFYgm9wPeDXpjTKB+gI7xdJ00/c=;
	b=ODmY7NyCgW5t84640eFYlHjskBGIACgPd8yluMOAuaTar1qBSWoMgkx4YQe8K0SpL9yD
	 a1/TKuWnhqZQepVUGqmICR7cvwCDmxbQGfCwioutHT90furacZvHjomgkWR35X2qFiAUV
	 AitA9ivSbTzF8ygaygdm9xazxtIaLYqUY10SLCemHvwz71LyTP3XVR3fD+H/khksPPg4P
	 +lGB+wN6p0nlakTgBDcfb69QY1iSu3861/X/Gvgur4F2TaBn+fiYYQbD6P2ly15sEMggO
	 8jOfgchef/csop+woufe68JMO4GfgW7NHUihFCfZOLdSWKbVAKcd6T28VcFu2IwoOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pitzkj3t;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC99606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pitzkj3t
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso39259875e9.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 22:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796710918; x=1797315718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t0+KmCCe759rd6l3yFYgm9wPeDXpjTKB+gI7xdJ00/c=;
        b=Pitzkj3tOXVkuHhOMD6vovOFRXb2JsMviW3K+qMZJjztfpxfNvadsmTlqWnGzSCA67
         y6rfX8DTVwzQXfS4bcLYlfXEFiYPsKe22oMEfe0w0G0I4NNxZk0u2kTaRkMnqi45J5N4
         u57OEcJR4LSTT3tUVMEQ2P9USo1GYKqcDYkECIyLJOfqTk3e44x1C/iua1Kxzryjs9hV
         UDA1gYZGyRIQVr6x2cI66/giRboXIYKFhDiPv3WqbwNb5fKYXXela5pC/zcGVNnOdBSV
         /X2m7vZtpQZ5SEsGVeFGDS6DeVENOzbU94JuaT7JsFrq47j4+qOKZyhozf3rnCkCoF7C
         t7ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710918; x=1797315718;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0+KmCCe759rd6l3yFYgm9wPeDXpjTKB+gI7xdJ00/c=;
        b=U5AYMSf0DLYdfESArPF/ns3kXLtU8iCkgAUViPCKPVNtnlA//v82Z22qyXYZoMFoef
         /JM6JWnN/UG+m0dSQ7/TqkegLIF6v4cellUG0yArR5eYLN4d8bk7k8bTIfvOl2KXPGWT
         VpEIG0t2kyqo1Xd3Hw1TbkCM3h8TEFkmkW9lsZZEMIY2YqQKawb/zmdm52sK1S+EII0b
         OVPGu1NWH6VUC4tzxQDqu5rh8rX5vQ4ZR3KZKVinS9Rp+belldUEtxElNB2SnJRy+n9m
         oO+6gnuBTrGgpb1Tl51rSW9dUjLgmLVQ1xyP/WjSiZOJ4BY9Rakgnicai17CFFVMPXxs
         o6Iw==
X-Gm-Message-State: APuU4Z+XRxiJhc473/Ij7KdO8wxsUQ8TuAuwu+NImP6E+sxbJ5HRaLzx
	MFgDC6hN8Tn5vp/R4tJTEvg7dODIfIG2qDpfjN6ROucLCUQZGbkpBsEHpwIf99okx2tOGeJ5S0F
	I6ewhf+A=
X-Gm-Gg: AZFdTZfGDWMSRg4Mb8rKr5rVHTbWqX3+MseBuK6td1MkUENYEt4EdA8HPCYf/o9wzDX
	+AzeXXde1h80MIyDdOouFW0o+Co0VmGuKae+aKi2Sgix7YTrykdJkNBEfGF3QEjoSJD36Uo4xGJ
	/I5KAKq61nUqT26WKkiopBmH+0pL568Le+IHO+65OCDQYjSPQZEm57G0nYZJPV4UL/kPX5N9rcG
	FqSo0SQNYQFTmv5wzNeFvcjlqxYb1dvXE5+ZzRrLowO/zVsAijhnuHiJMbw1A//3CHBrr2NCk2R
	3ik0FZ9gKeKvczg6kpaiAC4cFUscFm+s8E98WeqFrmVP3u2A70jrb7uUD5ecCQQ6Zw9ERQXwYMR
	xNF9FawKr9BtsQywTIEMFS6pCXf1a8YzDJ+QTXeRbiCWsjNuvXTn1F/hEoR4EixL0stmL3bE7re
	EcKxG+5eanrmpkuPM/dN33SiTm8FqbUPLx3RYQQEmnBGywYRZRLWkMlJ8ev/F9CWqX6vxruCsPc
	MMcIXIepTV+LYu54e9vHom6jXu4fXKEmd9g3OPW0adpZiwtuX76gwX8p3zp7QbIqgfMQ5JZ/iwC
	p14GuHzS22kNCmLcrSyZ0VOFPYtZkppqwcFHT+ibGrF4WYG7AwV9vux70sm+lTvhHGMjylLjJHJ
	L4i1cTN2vx1m5v9zEjVsPLg==
X-Received: by 2002:a05:600c:314a:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bbeb6ecd1emr245938975e9.3.1796710918028;
        Mon, 07 Dec 2026 22:21:58 -0800 (PST)
Received: from localhost (114-140-72-247.adsl.fetnet.net. [114.140.72.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm52718268eec.11.2026.12.07.22.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:21:57 -0800 (PST)
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: stable@vger.kernel.org
Cc: Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Mahe Tardy <mahe.tardy@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Subject: [PATCH stable 6.12] selftests/bpf: add cgroup skb direct packet access test
Date: Tue,  8 Dec 2026 14:21:46 +0800
Message-ID: <20261208062148.63971-1-shung-hsi.yu@suse.com>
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

From: Mahe Tardy <mahe.tardy@gmail.com>

Commmit 9aef3aaa7059c4dd0cc875107e05bb3198a7fc33 upstream.

This verifies that programs of BPF_PROG_TYPE_CGROUP_SKB can access
skb->data_end with direct packet access when being run with
BPF_PROG_TEST_RUN.

Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
Link: https://lore.kernel.org/r/20241125152603.375898-2-mahe.tardy@gmail.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Stable-dep-of: 5add3a4ad1a3 ("selftests/bpf: add verification for BPF_PROG_QUERY attr size boundaries")
Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
---
6.12.y's selftests/bpf build has been broken since v6.12.110, because
bpf_attr_size.c (2a4f2e2216da) includes
cgroup_skb_direct_packet_access.skel.h, and that file is added with this
commit.

This additionally requires commit 37074dd2b851 ("bpf: fix cgroup_skb
prog test run direct packet access"), which is included since v6.12.119.
---
 .../cgroup_skb_direct_packet_access.c         | 28 +++++++++++++++++++
 .../progs/cgroup_skb_direct_packet_access.c   | 15 ++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c
 create mode 100644 tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c

diff --git a/tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c b/tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c
new file mode 100644
index 000000000000..e1a90c10db8c
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/cgroup_skb_direct_packet_access.c
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <test_progs.h>
+#include "cgroup_skb_direct_packet_access.skel.h"
+
+void test_cgroup_skb_prog_run_direct_packet_access(void)
+{
+	int err;
+	struct cgroup_skb_direct_packet_access *skel;
+	char test_skb[64] = {};
+
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.data_in = test_skb,
+		.data_size_in = sizeof(test_skb),
+	);
+
+	skel = cgroup_skb_direct_packet_access__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "cgroup_skb_direct_packet_access__open_and_load"))
+		return;
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.direct_packet_access), &topts);
+	ASSERT_OK(err, "bpf_prog_test_run_opts err");
+	ASSERT_EQ(topts.retval, 1, "retval");
+
+	ASSERT_NEQ(skel->bss->data_end, 0, "data_end");
+
+	cgroup_skb_direct_packet_access__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c b/tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c
new file mode 100644
index 000000000000..e32b07d802bb
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/cgroup_skb_direct_packet_access.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+__u32 data_end;
+
+SEC("cgroup_skb/ingress")
+int direct_packet_access(struct __sk_buff *skb)
+{
+	data_end = skb->data_end;
+	return 1;
+}
+
+char _license[] SEC("license") = "GPL";

base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
-- 
2.56.1

