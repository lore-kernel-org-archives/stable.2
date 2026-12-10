Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864519;
	b=Gv+AkIHGdDaMdB1UACNu0X3VbCHTTs27BdXHkamMemmry2gbDnICCYB1xdUhTVrGgMkq
	 uMyRBVppOk4tzXWaLaKKq/+DRDx+9X+eyr7S6ICJrep29/CZHtrd8LXYbYPqkHoNPL4Ae
	 +fKUrFyDUj3euRmXPNlSVWJW6Li6rAQadZBvhuJhTHvv95bPUicOZa85itFPKQ8/NvbkA
	 XvlHDdMilxf1D1isudCGCOK9OcuXMfB5dEUIbA8nM29v/LVcyJvPtnnu0VsLsg8IL5wbd
	 5DVqRpz9sKEEJKAg4434wh786ZW0phxtij51bUfUNQ2BYJ4fYe7b29GHVBFnolkNixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
	b=niOAAO4gGPVLsGjWYBN4QrFXffBl3H7OCEwUBu0ISew0vCaLuLLI8/nEAcO/VMZWTMHm
	 lQlURKirFjB7QYh/dQJC1ZZ9S5szU96ZyHiNLeJlkN1pVUUEhh9r6gvmSsiWr0R9/lIRe
	 YunDIms8LG/MD1PXHxfpOTvTmoCq3bKlnSikDaz/iuIjP3j/XoGh3RyINjic4UPNTwum4
	 yqNUJd7v5oWmH35T8uOuXlAdmWPmmrBbRj030S8FESG2F4v2wro/3orYRvaQGoawWy6Hd
	 34b/IdWA0xvS04m5Da/HQsJN2ZtX7o3cL8Lw/EbeKETR55Q8fxMfM0cWpx5f5GoI8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpEM8GBB;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEB8606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 01:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEB8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpEM8GBB
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso512410eec.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 17:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864518; x=1797469318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=IpEM8GBBIbphrkQKPJhf2nX/lUbuDFqxIsV7Abaj1/bXOHwGlWEpeqYCv9eQXDXZff
         3XDMViRpPkpilx596PbTufr7yBzvzzDAJLqZcWNvoYhmfSvShaVpgH8l1pYHpjejPN/v
         WxjIpw9XFA+BDOT69t6DjWWlq5e7sjrUQ/BzaYMQFGChVaQBczW1NZL9qlKcaciuV63T
         ouFu/4MrDd7WRtceqoOjN1wZ2/sHemm1a44T8fSA4AQWq0EebMXyvCYAA+ZAbDf/VBBb
         8T1oCyZsnKXi1pDUeY1oI4L7QsDCiz+jvhK1ofesXnZwCpsmTxOwUaF5LD62wwo8uwcb
         wDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864518; x=1797469318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=VQbwyfWiQT2QkuMWqwFCWezmbeyWDowRpMa7sLjna+UVdIMkACEgs1F/TAqYW8Wnfh
         lHD8Fw9m+l98ZMcPrF8ihkZRbWh6AVUXzGBzq85VRcb3V192eKfeiU8tTzFtCBC3KAWS
         s9YAO9SJbBoTOa1iEyJYgo6GXbqdJ3XSOUqDoBI88Q/p7gD7nvMMiAB7kS2QGvunBqn/
         6kADvRwIO+96RAr03mb9BwIgUFEZAbulzTaeean3Ji6KteljJUG/l6siVWoR38Rxy+rG
         ggn5s5KdntEywa5LhcbJ124gHY0SGyBqGwwa0euJINOPhxOS47bPG/PMXLUXZ7WRZWfm
         +BNw==
X-Forwarded-Encrypted: i=1; AL+hErGR9wfLPq3+r9PKCn0vVMiXlx22BEYoDg36xFFi4fNk6cUwE/UvEkNvVwIwxiuVRE/0QJbssLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoCKYt6MHr2lob9pte4ZQy15zVDggHFA4eGgXptFZh7U0yC9Hc
	2lp7KeUtA0/nL7QCeJAWwQu9NNwCosLRUCu5NBGZZvJwhycZea0ceYgt
X-Gm-Gg: AZFdTZcpjCEMVX9M0eTbxAUkzVZkJNGdaIgrnIdLadnG1PMPKVLCCcKwpJ6mmyIpF6j
	YOY4RW/9/Tgi2QIY9lR7xfUdqhaA6d1HjL7ivZJW1F/eYv/m6buRzsM1peW4+71SeUCrVxn2BWa
	Nd9on0Wz2sYiBy+Xj07woVaw363Q3Hi8BcpXsa8LHRwdYxLI9CKZfPW2locIzR7zW8aROblVhNJ
	8vxbg7ND+a5Uv/CcP/ziSCNZoHvvmTfH2k6Sz3g9kPkIFLPq8czSnt6tdt0cX9DjHngtrsv7E85
	6Sct9A5oTcHTKxRFUBf60ser8/XUOdmgWXTuwk1KDpBQoJ/9FZdWP0EjWeBnEAUlzKFk8zkP0gX
	6vRMG4QOGMJ1634ZxbxwtFJHb5N4b8EYdFArALcGdu4MGLa9ZnmxZHmP0W1EynPFwgWZlP05h0b
	bwfqZmYP8CHIFF28EgW2IIW7svP8s7Kdbu6I2XGXkLC+L49pYV47Dz38o64sW6pxBnhHheWHhWM
	FcAb+RufJc3X4eEEI8vB6P2aDuFkyyj1a+w9y7//3WxyEyp5Is6U4ZojtrRrYU252sAUm4r1T3k
	ervm3e2oEa8hWEw0EN91XNnOzljHnW5cr48oz422uTZXOWLF1t4WlJtlNDv6B83tlKM=
X-Received: by 2002:a05:7300:7fa6:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389ccb3fcdbmr1825476eec.13.1796864518073;
        Wed, 09 Dec 2026 17:01:58 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm26748796eec.3.2026.12.09.17.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:01:57 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Date: Wed,  9 Dec 2026 18:01:25 -0700
Message-ID: <20261210010125.723547-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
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

test_memcg_sock() creates a pipe for each tcp_server child it starts,
through which the child reports whether it could set up its listening
socket. Two error paths jump to cleanup without closing that pipe:

- if cg_run_nowait() fails, both ends of the pipe are leaked;
- if the report cannot be read, e.g. because the child exited or was
  killed before writing it, the read end is leaked.

The leaked fds stay open until test_memcontrol exits.

Close the remaining pipe ends on both error paths.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Tested on x86_64 (7.0.0-43-generic host kernel) by running
test_memcg_sock() from the unmodified test_memcontrol.c with a non-root
cgroup as its root and comparing /proc/self/fd before and after it:

- with pids.max=0 on that cgroup, clone3() fails with EAGAIN: both ends
  of the pipe were left open without this patch, none with it;
- with a 512 KiB stack limit, tcp_server() segfaults on its 1 MiB stack
  buffer before reporting: the read end was left open without this
  patch, none with it.

An LD_PRELOAD fault injector forcing every other exit of the bind()
retry loop showed no leaked fds and unchanged PASS/FAIL/SKIP results,
and test_memcontrol tests 1-14 pass (the inotify tests after them block
on this host kernel independently of this change).

This is independent of "selftests: cgroup: fix unreaped tcp_server
child in test_memcg_sock()" [1], which touches the same function; the
two patches apply in either order with the same result.

[1] https://lore.kernel.org/20261209225026.714127-1-studyjinhuang@gmail.com

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 tools/testing/selftests/cgroup/test_memcontrol.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..c0dc41cb8cdf 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1444,12 +1444,17 @@ static int test_memcg_sock(const char *root)
 		port = args.port = 1000 + rand() % 60000;
 
 		pid = cg_run_nowait(memcg, tcp_server, &args);
-		if (pid < 0)
+		if (pid < 0) {
+			close(args.ctl[0]);
+			close(args.ctl[1]);
 			goto cleanup;
+		}
 
 		close(args.ctl[1]);
-		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err))
+		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err)) {
+			close(args.ctl[0]);
 			goto cleanup;
+		}
 		close(args.ctl[0]);
 
 		/* Skip if address family not supported by protocol */

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

