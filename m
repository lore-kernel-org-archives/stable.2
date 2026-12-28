Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441390;
	b=WaCPa2oVYVC4pn8kJRZYlm3TdDFMolIQ2qje5ZanGwikEw2ZVviUTva9i4XsxQYH1VEk
	 tlj7kPP4vyrdZT1+yDe8UfVy/ALXoX9KgXXkIuCmYqLthpLggMMKapqvrayJs9tiq24vN
	 2AaLsEMXnZrsxcXYJrPgQzZ1fRMQtmKu9LBburRemglHHT9rfqEmr4w/GTZWsB+xBnWVf
	 Xv3gVam1hdLQ0TRU1FQula9YmKchHjt6oVLOozEJkAdoHpeZ4W+4Iqq4iYB3oLWwRv7VO
	 Zh9dK8dJG4rsTY1gpYs2z/98t+2zpxMcb8Ue7RI8KFCijiDJRO8xLqzth76TegS6jNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441390;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UOX/kKt1BCE9hflQokzSUyvXe9JezdHQhiAA8Kg6aOM=;
	b=jjWiNNDvsR4WCnPyZeD7fP6TCdd5u4wEf3WfW/vJbBqf2O0hdZ31sTPLERImGo6Gh2yY
	 dBbUY+N8YrQBhvmuxvFU8uyCcRnhaCMVGOTqbE+8h4jchYEV6kQzg1j6Fs5bbiuI0c4Qi
	 cezGfp/CPpaElfoJshHaXVjB4n6LseMYNixoJlvoQo9U5zFc6DvyGbA4N853p/bTzFeoN
	 +A4rkq6OWWNUJjsSLxXhFWP6ooxR0r+UsJM0urZw8zTvi0rv/rX+PXRId+iUr2wsvxI08
	 uWQZ49TtFYLxvO+meZkhiaIyWuEyP/2KPsjQps+u8eF+O7Z0Lk+5IH1OrrMUVNs7qAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vGU875k8;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDF9606A31F;
	Mon, 28 Dec 2026 07:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vGU875k8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798441379; bh=UOX/kKt1BCE9hflQokzSUyvXe9JezdHQhiAA8Kg6aOM=;
	h=From:To:Cc:Subject:Date;
	b=vGU875k8lUvkTZeLwgwaZdRylTElKD6+PXyGw3V7Ubq9Rv2oiqLgz5gs9ozXge1ho
	 5mVQtDeL9Bpygc+Z1pwzitGdjBk/6UDZJ5q0E7NoipWcJtJbx3/Yc1gNQxvU/iqZ+i
	 U8iM8cD76kGuFBV3hC6gHVaNEb89emHg9u0ZQShQ=
Received: from LAPTOP-CMUBEGLT ([58.213.113.68])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id B925E2F; Mon, 28 Dec 2026 15:02:57 +0800
X-QQ-mid: xmsmtpt1798441377t7vxacio2
Message-ID: <tencent_141A510BEACE81654A20ADC68D1E26DF9007@qq.com>
X-QQ-XMAILINFO: MrLR1hYx713myEh/mNpbJurWwHOFCGleIAKvy7HOouVooELmQ5tMzOlTvaKoRn
	 WhyTlmbuhtYTLpDxOxhsmbF9lFkZ0eviDnMwYXXvmbI5KLYYhu/kOwaBPc0KG5Y9N1QE+mrD6d3u
	 6x31K40LrlL1fa+7MB+RO+W+em8oYyLHev0ONVDd5dyItsWEeK4F7JZJHM21H53bHXZaKmiNmFlf
	 gzqcQja33pqoaD1lJYPsw54DG+3D1gvNOcaWIETyV+5aAXhQxkj4Pybaqi4DqbSoozqRx1K+K8LT
	 UNK26oF5BAbVUzthipfas9OkvRHmBBeE/MuYZWzlfNpfzGIbFbuvC1nXBhL0Hbk9jRcvk3mEHW/v
	 GH0AdOjw3HZfjSrr91k9e5DOylO+zRZmRxPLpPgXP3bKizcOE/suUPp1yPvKas6Lwo30NLk3nmgx
	 Dw1tw5pIyAN8J6nU5/3KqOYWQxmcbmmJaWE2m8BJF2Bgf14DsekHR94CNBjf5AdeG/TOK7kWkr/G
	 D9cGlVTP1Tp7XDMmRVPX9l8kxYvcPNGwIGbrSTK7QLBW8noNK8BMG6JRZrvuLS2aBebq2zfzMEAa
	 9UkLFsbCDDybB5DzTL0Y8szNas2CuLRECLdSk9cNUIae8rycgFyEfzfAc5GDBiu/9HoMECGzHzjq
	 i3oWgoBjcZDgUvixqR2OGygrPH7jZ78TDvQsMErq72Qmv5TowiCmuxF4y+s115l1VMJdM95s9jIe
	 1VTH2hmzBpXky1qif8lsFu4DAxMSFrbHA8xgNXtMpKUaWTIzILtw/QG4WZaFhcNLTVcLfv744Fb5
	 8e11j3HRW0k5Bh9gubM9BJKxIhlGZvBv8FvlHYn6n4YRx6tbnEBRkW7tAzjWiKlulgeYT+ZhmVzV
	 OLyY05HgTIEDv3Qm9dRy0nntx3CyvRbR5H/EJS7AeJ8X23Q0jtKxX2AtTiNapYy6772apgcZgt+r
	 AoPlFHCD6jk8H3Ec0qXZ/vvDiAxbWhDIlqcVJHCT+c/DkigNNyANJ9pWbNgfMd9+Io0yFgLvhum8
	 Wk4q41XZD5R2xrpesFfHw78RbFFcXCHB8GHYgwjxiMeCIMBpoWQvZWnfLjpVG1th4o0nzCuxjYx7
	 vsBpeBO8SX7Y9yLljIFYWZEoxizUuxhdltvK7mOhZKke7IsFkSEIYvUySvVZGi48X2zEjFa6H032
	 AoCFWLBRIzJ/idEg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Xiang Wang <2502644103@qq.com>
To: Rob Herring <robh@kernel.org>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Xiang Wang <2502644103@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/ethosu: Hold a reference for the active perfmon
Date: Mon, 28 Dec 2026 15:02:56 +0800
X-OQ-MSGID: <20261228070256.996-1-2502644103@qq.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

ethosu_perfmon_start() stores the perfmon pointer in
ethosu->perfmon_state.active without taking a reference, and jobs keep
the perfmon active until the next job switches it in
ethosu_switch_perfmon().

If userspace destroys a perfmon via DRM_IOCTL_ETHOSU_PERFMON_DESTROY
while a job referencing it is still queued (before ethosu_job_run()
activates it), ethosu_perfmon_delete() skips stopping it and drops the
xarray reference, leaving only job->perfmon holding the last reference.
When the job runs, ethosu_perfmon_start() sets perfmon_state.active
without incrementing refcnt; when the job subsequently finishes,
ethosu_job_err_cleanup() drops the final reference and frees the
perfmon while perfmon_state.active still points to it. The next
ethosu_switch_perfmon() call then reads and writes freed memory in
ethosu_perfmon_stop_locked().

Fix this by taking a reference in ethosu_perfmon_start() (under
perfmon_state.lock) and dropping it in ethosu_perfmon_stop_locked()
whenever perfmon_state.active is cleared. Also check
pm_runtime_get_if_active() <= 0 rather than !pm_runtime_get_if_active()
so that both suspended (0) and runtime-PM-disabled (-EINVAL) states drop
the active reference without touching PMU registers or calling an
unbalanced pm_runtime_put(). Finally, stop any remaining active perfmon
via ethosu_perfmon_fini() in ethosu_remove() after ethosu_job_fini() has
stopped the scheduler, so an orphaned active perfmon cannot leak on
device removal.

Fixes: 17cdb54644e7 ("accel: ethosu: Add performance counter support")
Cc: stable@vger.kernel.org
Signed-off-by: Xiang Wang <2502644103@qq.com>
---
Testing notes:
- Build-tested only on arm64 (W=1, zero warnings); no Ethos-U hardware
  available locally.
- Verified the reference-counting lifecycle and concurrent destroy/switch/
  remove paths with a host-side ASan/UBSan model reproducing the UAF on
  the unpatched code and confirming zero UAF/leaks with this fix.
- Keeps the existing lazy-switch behavior intact and is scoped strictly
  to active perfmon reference ownership (general DRM unplug hardening
  and the separate get_values() copy_to_user locking race are left out
  of this patch).

 drivers/accel/ethosu/ethosu_drv.c     |  1 +
 drivers/accel/ethosu/ethosu_drv.h     |  1 +
 drivers/accel/ethosu/ethosu_perfmon.c | 16 +++++++++++++++-
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 4a24bbd..a156dfb 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -389,6 +389,7 @@ static void ethosu_remove(struct platform_device *pdev)
 
 	drm_dev_unregister(&ethosudev->base);
 	ethosu_job_fini(ethosudev);
+	ethosu_perfmon_fini(ethosudev);
 	if (ethosudev->sram)
 		gen_pool_free(ethosudev->srampool, (unsigned long)ethosudev->sram,
 			      ethosudev->npu_info.sram_size);
diff --git a/drivers/accel/ethosu/ethosu_drv.h b/drivers/accel/ethosu/ethosu_drv.h
index 2193bc5..b5f8211 100644
--- a/drivers/accel/ethosu/ethosu_drv.h
+++ b/drivers/accel/ethosu/ethosu_drv.h
@@ -58,6 +58,7 @@ void ethosu_perfmon_stop(struct ethosu_device *ethosu,
 			 struct ethosu_perfmon *perfmon, bool capture);
 void ethosu_perfmon_stop_locked(struct ethosu_device *ethosu, struct ethosu_perfmon *perfmon,
 				bool capture);
+void ethosu_perfmon_fini(struct ethosu_device *ethosu);
 struct ethosu_perfmon *ethosu_perfmon_find(struct ethosu_file_priv *ethosu_priv,
 					   int id);
 void ethosu_perfmon_open_file(struct ethosu_file_priv *ethosu_priv);
diff --git a/drivers/accel/ethosu/ethosu_perfmon.c b/drivers/accel/ethosu/ethosu_perfmon.c
index 26f6253..e43709a 100644
--- a/drivers/accel/ethosu/ethosu_perfmon.c
+++ b/drivers/accel/ethosu/ethosu_perfmon.c
@@ -54,6 +54,7 @@ void ethosu_perfmon_start(struct ethosu_device *ethosu, struct ethosu_perfmon *p
 	writel_relaxed(mask, ethosu->pmu_regs + NPU_REG_PMCNTENSET);
 	writel_relaxed(PMCR_CNT_EN | PMCR_EVENT_CNT_RST | PMCR_CYCLE_CNT_RST,
 		ethosu->pmu_regs + NPU_REG_PMCR);
+	ethosu_perfmon_get(perfmon);
 	ethosu->perfmon_state.active = perfmon;
 }
 
@@ -71,8 +72,14 @@ void ethosu_perfmon_stop_locked(struct ethosu_device *ethosu, struct ethosu_perf
 
 	ncounters = perfmon->ncounters - 1;
 
-	if (!pm_runtime_get_if_active(ethosu->base.dev)) {
+	/*
+	 * pm_runtime_get_if_active() returns 0 when suspended and -EINVAL
+	 * when runtime PM is disabled; no usage count is acquired in either
+	 * case.
+	 */
+	if (pm_runtime_get_if_active(ethosu->base.dev) <= 0) {
 		ethosu->perfmon_state.active = NULL;
+		ethosu_perfmon_put(perfmon);
 		return;
 	}
 
@@ -92,10 +99,17 @@ void ethosu_perfmon_stop_locked(struct ethosu_device *ethosu, struct ethosu_perf
 
 	writel_relaxed(0, ethosu->pmu_regs + NPU_REG_PMCR);
 	ethosu->perfmon_state.active = NULL;
+	ethosu_perfmon_put(perfmon);
 
 	pm_runtime_put(ethosu->base.dev);
 }
 
+void ethosu_perfmon_fini(struct ethosu_device *ethosu)
+{
+	guard(mutex)(&ethosu->perfmon_state.lock);
+	ethosu_perfmon_stop_locked(ethosu, ethosu->perfmon_state.active, false);
+}
+
 void ethosu_perfmon_stop(struct ethosu_device *ethosu, struct ethosu_perfmon *perfmon,
 			 bool capture)
 {
-- 
2.43.0

