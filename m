Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350467;
	b=rwOtguxHxcsch+xbr6Dw8H/3lB9O8cp5ALQd5FArqHBXEx6TeXRXUgQDOv8IdPqgD8js
	 LZ5vl6jpf1AKT6PNZcVPN8JW+SqIWTRT1lDhizWMIVqW7mhrPY32QHqhadVfFnfH0VAVX
	 Qcxjopb4BC5J9fGOZIbpW1+PwjOPlW3TGlZXcl8Ihif1ACacaAFGf/sF/1Jc1yhPF4KDy
	 FCLU4FAXFR7DY+ExOS1ovktGhIljRxB7BAyUWhqMudTv3VipTrKZ67bVKCyd3d4MsTFqU
	 FfzhhCvFsQOuggB7LoQMKgGjEs5JW/h21ujnNMxWqKMRYGDZEcoxY5TwRzZjt49mDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350467;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=22vMRK+h6tgs/B89DPi0FAMwVKVet7NV94Tail7wAw0=;
	b=dxUYrCaxTg+zYfSDJ310YgS6Foysi84T8YERNUPDtlrZ1vsEpy+AzGoqeQiiI/Fq9P2V
	 D4GJOUa/VhbvZiC7L0hZC8EbEDbD4whymOxYoHZ1yufmuhA6pVWyuko4mN/p8i7x5cI1M
	 GDGRnv6rsQ65NAjOYVnRTa3bsU/471u9n2CzilAUu6rykHPy9GafM8D+fDWuQlcrkHBha
	 OKTk/EdrxAdrrLVhn26VfjEYBf8W5KSrm3QsmWAIKda0prVbtp/wszsrOLGJGV20jhqrT
	 zzaVkNpxcyhcJiB0yFrc2JX11IIxnoDsJBeclyxov+hMXy5rw4lC0VHdBy7410etwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ypvpKCio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CCD606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ypvpKCio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A354F1F01568;
	Tue, 15 Dec 2026 16:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350467;
	bh=22vMRK+h6tgs/B89DPi0FAMwVKVet7NV94Tail7wAw0=;
	h=Subject:To:Cc:From:Date;
	b=ypvpKCioxcLAEA30jQKCCUXAZjlt/JcFw6u0mAnCfJHdHGnOgAJbz3tvaRBhyJJ5Y
	 MJpCpAHPdIn6yaVJYXLXKuLvF2eI4hAkL06TwhSxmIQnExbsBNyTUwcYycJ9MUuYKy
	 cwGQajElJcslNd37kfsDSHnIQqCnkzS3+VmYySw8=
Subject: FAILED: patch "[PATCH] thermal: intel: hfi: Guard against uninitialised hfi_instance" failed to apply to 6.6-stable tree
To: lee@kernel.org,rafael.j.wysocki@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:44:02 +0100
Message-ID: <2026121502-think-marshland-9666@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 8a578fc474fc74d3934a67ecbaaf81e22b2554f4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121502-think-marshland-9666@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8a578fc474fc74d3934a67ecbaaf81e22b2554f4 Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Tue, 8 Dec 2026 13:39:02 +0000
Subject: [PATCH] thermal: intel: hfi: Guard against uninitialised hfi_instance
 on allocation failure

intel_hfi_online() links per-CPU hfi_cpu_info to the package's
hfi_instance before allocating hw_table and local_table, and fails to
clear hfi_instance->hw_table after free_pages_exact() when local_table
allocation fails.  Because the thermal LVT is still unmasked,
intel_hfi_process_event() and hfi_syscore_resume() can then dereference
NULL or freed pointers or operate on uninitialised locks.

Keep info->hfi_instance linked so a DPTI handler CPU can still service
events if a sibling CPU later succeeds in initialising the package
instance, initialise the work item and spinlocks before publishing
hfi_instance->hdr with smp_store_release(), clear hfi_instance->hw_table
after freeing it on error, and check hfi_instance->hdr in
intel_hfi_process_event() and hfi_syscore_resume().

Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
Closes: https://sashiko.dev/#/bug/linux-02550489-11c2-419c-9a5f-9dfad590b556
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261208134006.225299-2-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_hfi.c
index c15484c88a79..c0c63ff839f5 100644
--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -271,8 +271,9 @@ void intel_hfi_process_event(__u64 pkg_therm_status_msr_val)
 	 * when receiving an HFI event.
 	 */
 	hfi_instance = info->hfi_instance;
-	if (unlikely(!hfi_instance)) {
-		pr_debug("Received event on CPU %d but instance was null", cpu);
+	/* Pairs with smp_store_release() in init_hfi_instance(). */
+	if (unlikely(!hfi_instance || !smp_load_acquire(&hfi_instance->hdr))) {
+		pr_debug("Received event on CPU %d but instance was not ready", cpu);
 		return;
 	}
 
@@ -344,12 +345,16 @@ static void init_hfi_cpu_index(struct hfi_cpu_info *info)
  */
 static void init_hfi_instance(struct hfi_instance *hfi_instance)
 {
+	void *hdr;
+
 	/* The HFI header is below the time-stamp. */
-	hfi_instance->hdr = hfi_instance->local_table +
-			    sizeof(*hfi_instance->timestamp);
+	hdr = hfi_instance->local_table + sizeof(*hfi_instance->timestamp);
 
 	/* The HFI data starts below the header. */
-	hfi_instance->data = hfi_instance->hdr + hfi_features.hdr_size;
+	hfi_instance->data = hdr + hfi_features.hdr_size;
+
+	/* Publish hdr last; pairs with smp_load_acquire() in intel_hfi_process_event(). */
+	smp_store_release(&hfi_instance->hdr, hdr);
 }
 
 /* Caller must hold hfi_instance_lock. */
@@ -470,12 +475,12 @@ void intel_hfi_online(unsigned int cpu)
 	if (!hfi_instance->local_table)
 		goto free_hw_table;
 
-	init_hfi_instance(hfi_instance);
-
 	INIT_DELAYED_WORK(&hfi_instance->update_work, hfi_update_work_fn);
 	raw_spin_lock_init(&hfi_instance->table_lock);
 	raw_spin_lock_init(&hfi_instance->event_lock);
 
+	init_hfi_instance(hfi_instance);
+
 enable:
 	cpumask_set_cpu(cpu, hfi_instance->cpus);
 
@@ -495,6 +500,7 @@ void intel_hfi_online(unsigned int cpu)
 free_hw_table:
 	free_pages_exact(hfi_instance->hw_table,
 			 hfi_features.nr_table_pages << PAGE_SHIFT);
+	hfi_instance->hw_table = NULL;
 	goto unlock;
 }
 
@@ -601,7 +607,7 @@ static void hfi_syscore_resume(void *data)
 	struct hfi_instance *hfi_instance = info->hfi_instance;
 
 	/* No locking needed. There is no concurrency with CPU online. */
-	if (hfi_clients_nr > 0)
+	if (hfi_clients_nr > 0 && hfi_instance && hfi_instance->hdr)
 		hfi_enable_instance(hfi_instance);
 }
 

