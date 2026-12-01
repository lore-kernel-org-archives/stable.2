Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112773;
	b=X+aw7EghK0dIV++Lglr5lY/Kb+E2fJU8wYvSgJjY70ZQ1gKa60JnFaAOVPJHbPGjiVvy
	 whVUm06D/kuv8m/cGs6YwuspfqAkNH1jTTWY93H+Gq94O0mKKoo2Kj18fZJMSPghdKw1v
	 fNDNlzxKr0y1D00NtbN1tZlbRXrMiitq6AEQ3siHoND/+JIQFfxqjoRtawGFzX2K4Nbdl
	 gm5uftyprtB83GJjG2E+jyrCCgQD36lC2z4KKXaHsEjzIFArYZJqlwQa4zA6B++rNu11H
	 JtPkRGdwmggop5qvZTbM3i5QjbLi0ObdZG+gvelP98x+uNZtM0ywdCZxi5lwrL5DvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hgQ7qD2wn6TQv8uyMdWIQKBMfnc7ZojPa3T+7GBth3w=;
	b=T3P1tCI8ux9gEz7sOhbaFWfE9bx6fGmsk+JsnZpxYSaQMzg7QzSjBxHoifloBIHBLjfH
	 QEcaQeRWFiU6L8JIcUbuZQRDcxUGNS6kL7UI/qB6OMSds+uRWUEkRQhuX1ZO5jlw04VmL
	 jqwactK3FmlLMvnydq6+dbDx3qHal1ldKSpPT5Yk8KeBn3uiaK6kYSicdkF5He78TOGa2
	 u0ClQZ17n7o+TnrYGIQerYGnEnMUocaKS9AK4QJLuHLrnjrzj8/jHRMdBWB5h2hASZcwc
	 ucX04hq9B4Jrx4BJMuHE2Uld6i/qEIMyB6nHUdisamERKDTPWWr3ftiEu/Y5IqOIJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQb51aUb;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5FC606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQb51aUb
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b403511a3eso1814030a91.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112771; x=1796717571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hgQ7qD2wn6TQv8uyMdWIQKBMfnc7ZojPa3T+7GBth3w=;
        b=SQb51aUbkRv8NlnnGQUuud5m9hOA4gzd+amQbD+YkUnSZq+BG3f9shc21h80f7sRWi
         4ZaHY7Bur+PdgfIjs9S+qIFj4naf2rSRFdkqrG1n+u1WRyRQJ1SwlwvY39V6R1N8jaF1
         4A56EFCIKvOJkvSACpow5kc5mZSDxNPXfpcJDrUi6ZDHlGFkWLymnEd5h8ooz87XV+Zv
         oRT62y+5i3U3zFy6vNbGERcJDQzn9K7shxQEP+v2BxI7kdEg9A1TcyFTtBbEX7NoWJlt
         LHa6lG08VD+rOlPc+uXaATeniZAPGCy1cVbtUx6evl97XoUlUw84UrsLCvHtYdy4IGGK
         ugRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112771; x=1796717571;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgQ7qD2wn6TQv8uyMdWIQKBMfnc7ZojPa3T+7GBth3w=;
        b=BSh7n14w3gV/TgCQ6axE5TtA7aVsREYiL+psilzA9aNfpsPaBBo0qoHn9YYx18pTof
         gXwsmWexb7Zx45EJChnaSNhiVl9sQiogXyTFemydiSGNrpp4G5g9X2zfi7sheRAAGZbV
         umbAHSJc4iEEsSGqbeclpUxAUUDtjHKWuqw6kUhXm9RoQYGokcepL6mXnOZIK8UF+12w
         9871UCG/XUp6Jho1r0/U440sE1f0Zgyo1lLWRkUo9XT/xffPhBK4yCIbxwwXnNmi9+MG
         RmuI+GZd5AJ4PFhKT76UG5xvpOjCAXXkFNfzUel/KrIwh4rR2o1oUL3WWaAtEzBzIu4Y
         OwVw==
X-Forwarded-Encrypted: i=1; AL+hErE02WR8ZCORwR2JYGJo0u7AawlR7rTdux76wHq42z9IgYruOtWOlwrNF7u7ZdpbGzSixQ84ku4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oF681ZNO+d1K1W85xe8+EAeTSpGqy22WE5sDaH2JbYc6wNc0u
	hh7xkVEuQJAU7TMu+RH1U42cpI2AH0PDgp0AN82RAzDNJbqJ6x7U1zEc
X-Gm-Gg: AZFdTZc2SEp+tegU+fq315AtidMStdMrblVAzLgI3a6Zo1gwUhBZCJdns/CRvuJmv7X
	fROo/FJIqyTlmiEiVCgnQRTVO1sVnoQ7f0MAELrpxTFJlgHv6BD86R3K94qI7PluEb2lwdQpHS4
	90/oudvG/c5WluK9ElUJDR4yQGdcpyKp8Qmo6BLj81X6rJLfgaRIfZyE8OXOaKQB53ZSOQINyMc
	Tv6l7N4E7kDMjKCZF1esMJ8hqzZ6DbSPSTdPDEx2Lr807FSLHYJ47OcJzG/QcOSI3HWDCR4KHIG
	IdpyI+cl5DwH0dl0t9lCYW/KfZ/phy00+MGqjmBjXpZ1OQLl/c3lX6ExmMegdFSJb+Xf2an/3Jw
	16ugmWfClA2MHtSvNC9CS1CSTj2cf+CnlqkJMjM7qQQfisuTSwf3Uf2ry/2OesEXrG/yU/yMUoY
	Vpt7oYpZBdHf9hVsZPL0sJlF9I7646h66Sa9kAsJu6/X31vhLrBThtdrZh3t9hWUGoONZv4LREx
	n9YMITzfyTJ5B/0XJGOjo44qjYZTY+o8BSXoIWg80f+yP/LzcA2/QWylVV8RhhSft4LV55thPEu
	pcYcHT8fD5oVosUTKMb2VlBniVjtOeWovVFq6gb93Pwcp5VVh4LP8qY=
X-Received: by 2002:a17:90a:e705:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b41c7e4cf5mr54019757a91.2.1796112771493;
        Tue, 01 Dec 2026 00:12:51 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm59647290a91.16.2026.12.01.00.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:12:50 -0800 (PST)
From: Wenwu Hou <hwenwur@gmail.com>
To: rostedt@goodmis.org
Cc: mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	frederic@kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Wenwu Hou <hwenwur@gmail.com>
Subject: [PATCH v3] tracing/hwlat: Bind the sampler kthread instead of setting its affinity
Date: Tue,  1 Dec 2026 16:12:17 +0800
Message-ID: <20261201081217.3881097-1-hwenwur@gmail.com>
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

start_single_kthread() sets the affinity of the kthread it just created
before waking it up, but kthread_affine_node() overrides that mask on the
first wake-up. See commit 60ba9c38b931 ("kthread: Comment on the purpose
and placement of kthread_affine_node() call").

In round-robin mode, move_to_next_cpu() compares save_cpumask against
current->cpus_ptr, sees the replaced mask, and switches the tracer to
MODE_NONE on its very first iteration:

  hwlat_detector: cpumask changed while in round-robin mode,
  switching to mode none

So the tracer no longer migrates across tracing_cpumask. More importantly,
tracing_cpumask is not honoured at all, and with isolcpus=/nohz_full= the
thread cannot run on the isolated CPUs it is meant to sample.

Use kthread_bind_mask() to preserve the requested affinity across the
first wake-up. This also sets PF_NO_SETAFFINITY, preventing userspace from
changing the sampler's CPU affinity.

The mask is now computed and validated before kthread_create(), which also
avoids creating a thread when tracing_cpumask has no online CPU in common.

Tested on a 4-vCPU KVM guest, bit 0 of the mask is CPU 0:

  mode        mask    before                    after
  none        0b0101  Cpus_allowed_list: 0-3    0,2
  round-robin 0b1111  mode -> none, no migrate  migrates 1 2 3 0
  round-robin 0b0101  mask 0-3, no migrate      migrates 0 2
  per-cpu     0b0110  2 threads, cpus 1,2      2 threads, cpus 1,2

Fixes: d1a89197589c4 ("kthread: Default affine kthread to its preferred NUMA node")
Cc: stable@vger.kernel.org
Signed-off-by: Wenwu Hou <hwenwur@gmail.com>
---
Changes in v3 (relative to v1):
- Clarify that binding prevents userspace affinity changes, as discussed
  in v2.
- Remove the obsolete affinity check and check for an empty mask.

v1: https://lore.kernel.org/linux-trace-kernel/20261111020755.1422284-1-hwenwur@gmail.com/
v2: https://lore.kernel.org/linux-trace-kernel/20261125084600.2306377-1-hwenwur@gmail.com/

 kernel/trace/trace_hwlat.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/trace_hwlat.c b/kernel/trace/trace_hwlat.c
index 5be9031f1ffe3..fbd35f7bfec1a 100644
--- a/kernel/trace/trace_hwlat.c
+++ b/kernel/trace/trace_hwlat.c
@@ -314,20 +314,12 @@ static void move_to_next_cpu(void)
 	struct trace_array *tr = hwlat_trace;
 	int next_cpu;
 
-	/*
-	 * If for some reason the user modifies the CPU affinity
-	 * of this thread, then stop migrating for the duration
-	 * of the current test.
-	 */
-	if (!cpumask_equal(current_mask, current->cpus_ptr))
-		goto change_mode;
-
 	cpus_read_lock();
 	cpumask_and(current_mask, cpu_online_mask, tr->tracing_cpumask);
 	next_cpu = cpumask_next_wrap(raw_smp_processor_id(), current_mask);
 	cpus_read_unlock();
 
-	if (next_cpu >= nr_cpu_ids) /* Shouldn't happen! */
+	if (cpumask_empty(current_mask)) /* No online CPU in tracing_cpumask */
 		goto change_mode;
 
 	cpumask_clear(current_mask);
@@ -338,7 +330,7 @@ static void move_to_next_cpu(void)
 
  change_mode:
 	hwlat_data.thread_mode = MODE_NONE;
-	pr_info(BANNER "cpumask changed while in round-robin mode, switching to mode none\n");
+	pr_info(BANNER "No online CPU in tracing_cpumask, switching to mode none\n");
 }
 
 /*
@@ -423,15 +415,12 @@ static int start_single_kthread(struct trace_array *tr)
 	if (kdata->kthread)
 		goto out_put_cpus;
 
-	kthread = kthread_create(kthread_fn, NULL, "hwlatd");
-	if (IS_ERR(kthread)) {
-		pr_err(BANNER "could not start sampling thread\n");
-		cpus_read_unlock();
-		return -ENOMEM;
-	}
-
 	/* Just pick the first CPU on first iteration */
 	cpumask_and(current_mask, cpu_online_mask, tr->tracing_cpumask);
+	if (cpumask_empty(current_mask)) {
+		cpus_read_unlock();
+		return -EINVAL;
+	}
 
 	if (hwlat_data.thread_mode == MODE_ROUND_ROBIN) {
 		next_cpu = cpumask_first(current_mask);
@@ -440,7 +429,14 @@ static int start_single_kthread(struct trace_array *tr)
 
 	}
 
-	set_cpus_allowed_ptr(kthread, current_mask);
+	kthread = kthread_create(kthread_fn, NULL, "hwlatd");
+	if (IS_ERR(kthread)) {
+		pr_err(BANNER "could not start sampling thread\n");
+		cpus_read_unlock();
+		return -ENOMEM;
+	}
+
+	kthread_bind_mask(kthread, current_mask);
 
 	kdata->kthread = kthread;
 	wake_up_process(kthread);
-- 
2.43.0

