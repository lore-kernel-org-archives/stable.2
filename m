Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792210;
	b=35ahzovPnpVnPGsCZHdTXeB4bHBUQ66iCjIItkoN+WSKoHS2BKret25ADu8d0g/Vy7Rt
	 93xomHUxLwZJuGkHE/j1L1ckVKb0SD5uVVeALkyy04tLQnYg09WQpTZjyZsSGlMIG3cw4
	 rXqtypBPUROBHLdq26yBbt4nC/9IrGZWSd9pliEy4LZCXFTK0acLcND12YcrHy7lrjS4W
	 BY5AXPZORxq3/8vpUdAdRu1S23PVI+0joYU8PSnc2m4xzgGMXvJWvQffEbO70kHT/wZop
	 nHs8tE8tKcdusUd+Gjm3UwPO6reYka5Ps6ODKVh0LCeGkRhLxNQItONV22bv4pL7izQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
	b=cNTN3BKVRv1cwEC8j5v1dwn/wFQYrk9Guyw3rsvyo/Oef4mBP7tdz3rflRqWreTV2lxV
	 kUezORM3f6M7Ekl40+ZhUUhbO/t5mFibWiSl6pVeXPQTfWvtKZAyKFibiewUC5z+So2Lt
	 IZo+DVnD3SsnVizJmh0DjAC1eTYzdF5RzE2RQbGof12EDbVVUib5MgPit1+bcdzak8M5f
	 1j+FdLAGby2DDmznqSm56mhvGhxb1cOWeqWT3p9U0EVq1VTcH5dXs+CmaAITfZ82WXVNv
	 GfEMvB9kD/IjXIVnVdsRi4ua20KBOCu0JKN5MfWVyvLVKskguJMcFYWiscu/I0U55HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LkFK/FAT";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E154606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E154606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkFK/FAT
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so78296605e9.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792208; x=1799397008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=LkFK/FAToLBrrSqOE3DVLNRbJTdCRGO/jjrpsXPBbxvNmZNHqTe93xki3D3XQmPhro
         oMx95CTq1v8TkbJnyPyP/Ipbud2XkyYztacgGaG0vWYCQ0XAEJNsRIm81R6qvy27jdKn
         9Bm383foTANkwE4S8AnltAHKmwBT/rddVSw1r94TBnXCeB499Yv9/ZTX4t+kpyubnVfW
         a1GDrYrl5IaomDCWDBcImqBF3VYe73+oBT0+ccajYAmq/Jq3Rjlb6bu0OP4LntIBQUJu
         9YL05GzmPIxfPRPe+Uz7LsOzb67VAvIGM29sOqcUPvXYXkDmX8qGQBbYoACgfbf7cwYp
         0w7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792208; x=1799397008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=zc71a2AxwUSM8SEM+FP+ZWbAKz5r70JM9fgJaJYDMZ6OJ4xY4EezZXhq7m6OLMsBDh
         4H01+NXnGqBkNQzcs9wMvTSIJ+Zv9XpxGRt28XJQYW0wdx1cpncvu30u5sgF7hFdv3sk
         tAZwvwoH5tnIybdqVmm/XjcdRGKqv2aH/FQZRdx3gQi0hvlaZCQGPp3hf9CIEV6CCO60
         wFEPXGs9hDGKa3bLZA4GWuGXXG74zqRwynuEv5l3uJh5Zu5OKOEMpxP8rzmImpE9HE2C
         I5qrRmTGrYIRcgyMXQBk+89+zEgsAIV3TuIBg3bvgbPK2M4xb21c2ICB6sZ5XQ1sTKBy
         BxVw==
X-Gm-Message-State: AB4q+uHNh2Q41pq6F9XVtcrr1QfgCBtdBTwDOYUF2s+8ycx4/wbnGPc9
	gwLHtnoImyZPaQX+nLO4yWx203+iE4kBz5eKACy5wVAGRYlR8FRdK7u6llyiYkVRGnE=
X-Gm-Gg: AZFdTZcyJTpVRqyHjDeP6CAfb4lxiITF7nEV9xDEr2us0G2FiNZ/Au+kdDuPUWciyAb
	aQP1G7u9gN/DwsivyADznQwtRSIPaYnAAsrV6ME5zLgWOx2FQNMn3btzLQerTemcvOKpakSxL2B
	YSl0kv7bv891zZ1MtffbfQq8DWKVTFs1N25mcKrA6fQpF4tUCucr8OwfJME4h5fx6tIgg8px1pj
	Rtjk+hWhFyG4O7oJ533oN/dIDf98gnBA4SaqrZY5/g9X1Nosg9MOK4AB4+T7fgJUSGzhep/gGLl
	u2WJvD22v/3GuNxMgO+FN3t834ZlLUBCO6qHnfw5TEpeBGiICFtUtlQgEhXyoxulp5mQpm+fLZa
	NaiZjiwO/f3EpjnAYZaj63EMigLjuPxECCZeDlJCqBzjfDAwGh7KjTGMo+u6vlDeaRdBy0aFdSS
	EM3qb5GzcOaODwqgllj8tpUk2kXRkxU030q8IuvQpIEp04Oz/EMkV0z9FryMerTZM0dKwBVaQd2
	PHWfKCfd6xdLphrwc/uBn+OJWR7bV8Lnd2tMj5R191zQ3d0cGD549n58FBrN7dOGb4rDuuyU90X
	a8/hW7P9RPTP5+IPO2+kb5Bt+SraQuRFemVm8+uRBwn3thGPMfgGRbNqxWsMkBxzyCB4pYfzRRl
	b4mHkD6g4Dyn7xhQmG3r/aLka6C1XXf2WAtLNamc+5lon/7KjiVA4Suqw/yv4Wqp4onaxPm/38H
	g=
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr483892695e9.27.1798792207533;
        Fri, 01 Jan 2027 00:30:07 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm74480260f8f.38.2027.01.01.00.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:30:05 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	live-patching@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 6.1.y] ftrace: Fix BPF fexit with livepatch
Date: Fri,  1 Jan 2027 10:29:57 +0200
Message-ID: <20270101082957.105780-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

From: Song Liu <song@kernel.org>

commit 56b3c85e153b84f27e6cff39623ba40a1ad299d3 upstream.

When livepatch is attached to the same function as bpf trampoline with
a fexit program, bpf trampoline code calls register_ftrace_direct()
twice. The first time will fail with -EAGAIN, and the second time it
will succeed. This requires register_ftrace_direct() to unregister
the address on the first attempt. Otherwise, the bpf trampoline cannot
attach. Here is an easy way to reproduce this issue:

  insmod samples/livepatch/livepatch-sample.ko
  bpftrace -e 'fexit:cmdline_proc_show {}'
  ERROR: Unable to attach probe: fexit:vmlinux:cmdline_proc_show...

Fix this by cleaning up the hash when register_ftrace_function_nolock hits
errors.

Also, move the code that resets ops->func and ops->trampoline to the error
path of register_ftrace_direct(); and add a helper function reset_direct()
in register_ftrace_direct() and unregister_ftrace_direct().

Fixes: d05cb470663a ("ftrace: Fix modification of direct_function hash while in use")
Cc: stable@vger.kernel.org # v6.6+
Reported-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Closes: https://lore.kernel.org/live-patching/c5058315a39d4615b333e485893345be@crowdstrike.com/
Cc: Steven Rostedt (Google) <rostedt@goodmis.org>
Cc: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Acked-and-tested-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Signed-off-by: Song Liu <song@kernel.org>
Reviewed-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/r/20251027175023.1521602-2-song@kernel.org
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Steven Rostedt (Google) <rostedt@goodmis.org>
[ Backport to 6.1.y: the functions are still called
  register_ftrace_direct_multi() and unregister_ftrace_direct_multi(), and
  the error path already calls remove_direct_functions_hash(). ]
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
Hi Greg and Sasha,

I ran into this while testing live patches on Debian 12, and I think
6.1.y is missing one half of a two-patch series.

6.1.160 picked up 3e9a18e1c3e9 ("ftrace: bpf: Fix IPMODIFY + DIRECT in
modify_ftrace_direct()"), but not the patch before it, which was only
marked for v6.6+. With just the one, attaching a BPF program to a live
patched function can turn ftrace off:

  WARNING: CPU: 1 PID: 577 at kernel/trace/ftrace.c:7660 arch_ftrace_ops_list_func+0x193/0x1d0

After that the live patch no longer does anything until the next reboot,
although sysfs still shows it as enabled.

As far as I can tell, modify_ftrace_direct_multi() can now return
-EAGAIN, and bpf_trampoline_update() then clears tr->fops->func while
the ops is still registered. This patch moves that reset into ftrace, to
the places where the ops really is no longer registered.

It is easy to reproduce with the livepatch selftest module:

  insmod test_klp_livepatch.ko
  bpftrace -e 'fentry:cmdline_proc_show { @a = count(); }' &
  bpftrace -e 'fexit:cmdline_proc_show { @b = count(); }' &
  cat /proc/cmdline       # shows the original text again

I saw it on 4 out of 4 boots with Debian's 6.1.0-59 (6.1.195). One of
them also crashed with a NULL pointer dereference in
bpf_trampoline_update() when I disabled the live patch afterwards.
Without a live patch, the same two programs were fine in 3 boots.

The latest 6.1.197 (Debian's config, cut down to the modules my VM
needs) shows the same: the live patch was lost on 4 out of 4 boots, and 3 of them also hit a NULL pointer
dereference. With this patch on top, 4 out of 4 boots were fine: no
warnings, and the live patch stayed in force the whole time.

Song, Jiri, could you please check that I got the backport right? There
are two small differences: 6.1 still has the _multi names, and it already
removes the hash entries when the registration fails, so that part of the
patch is smaller.

Thanks a lot for your time, and happy new year!

Seke

 kernel/bpf/trampoline.c |  4 ----
 kernel/trace/ftrace.c   | 19 +++++++++++++------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index b509357..bb5af4c 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -496,10 +496,6 @@ again:
 		 * BPF_TRAMP_F_SHARE_IPMODIFY is set, we can generate the
 		 * trampoline again, and retry register.
 		 */
-		/* reset fops->func and fops->trampoline for re-register */
-		tr->fops->func = NULL;
-		tr->fops->trampoline = 0;
-
 		/* reset im->image memory attr for arch_prepare_bpf_trampoline */
 		set_memory_nx((long)im->image, 1);
 		set_memory_rw((long)im->image, 1);
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 2369a91..01fa120 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5668,6 +5668,17 @@ static void remove_direct_functions_hash(struct ftrace_hash *hash, unsigned long
 	}
 }
 
+static void reset_direct(struct ftrace_ops *ops, unsigned long addr)
+{
+	struct ftrace_hash *hash = ops->func_hash->filter_hash;
+
+	remove_direct_functions_hash(hash, addr);
+
+	/* cleanup for possible another register call */
+	ops->func = NULL;
+	ops->trampoline = 0;
+}
+
 /**
  * register_ftrace_direct_multi - Call a custom trampoline directly
  * for multiple functions registered in @ops
@@ -5737,7 +5748,7 @@ int register_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
  out_remove:
 	if (err)
-		remove_direct_functions_hash(hash, addr);
+		reset_direct(ops, addr);
 
  out_unlock:
 	mutex_unlock(&direct_mutex);
@@ -5765,7 +5776,6 @@ EXPORT_SYMBOL_GPL(register_ftrace_direct_multi);
  */
 int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 {
-	struct ftrace_hash *hash = ops->func_hash->filter_hash;
 	int err;
 
 	if (check_direct_multi(ops))
@@ -5775,12 +5785,9 @@ int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
 	mutex_lock(&direct_mutex);
 	err = unregister_ftrace_function(ops);
-	remove_direct_functions_hash(hash, addr);
+	reset_direct(ops, addr);
 	mutex_unlock(&direct_mutex);
 
-	/* cleanup for possible another register call */
-	ops->func = NULL;
-	ops->trampoline = 0;
 	return err;
 }
 EXPORT_SYMBOL_GPL(unregister_ftrace_direct_multi);
-- 
2.51.0.windows.1

