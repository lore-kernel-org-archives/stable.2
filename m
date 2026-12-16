Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382928;
	b=i3IkTz93Yg0tfFc3cErwpepYKYqSvlRgdvMycFXeUkKrk5TSRPK53hbk2U7q+7LrbCjM
	 ovkJmhPpbbEt/myZKe3k3nQP90BSOXhXIEuUTw/d2P7L0Ne08HjPPZsYhKGZupZ429gvt
	 3TcyzNdoowP4mgGUtG+/Z3Lp2GlBh7IEYEYkGSImpdsh9t27q9D1VjIj6Lhplge7EBCW4
	 bmy7WB/PBTeF9K1un8A2PAuHvVeaBYGcMWFFkdEUBG+QRr0cnKM7C1A1bZhMga3G7X29C
	 RXXXXztebgbMfhHN3hZcAIpoVvdWpchjbhev1jJTU5/xdRfoDraysozNrV3zAR+QQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xrawW1PbYAk6eKuz8kYa4fpJOBuY0vMcH9n3Vac7Ggs=;
	b=LKSEy4UUpFEgFlGPpiR/v1oR1Hs75i4t3HM6Rhh3Y0hFriP4L5N5HxNPSH5lj0clk/U5
	 S7HgB4V2f99Ykkdo2crLYbiK/XQV4o/hG2NljCGMfZ+WN1CL9vRV4hlVQ/eN6H6TqFLHk
	 0vMHXbr0qTb0Rm4LtvXvo2Utiuuts4nozQl083iOkk+NMyduYnAaYWZsBVCNt6aGh9ZlN
	 DTkeNWodHyX1JWU00jpNCtgTmn0oCZcFV3k885g9aqHiBhW6lV5vClj46SXfzoQr3sky2
	 fKJtzNGdQ+m6zijDxnnUH7vi0c/P78lxCsdFIRHBpOVfz2cVbkNm9k0T2RSLtglgV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koqgXZG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3FD606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koqgXZG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973CA1F01565;
	Wed, 16 Dec 2026 01:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382928;
	bh=xrawW1PbYAk6eKuz8kYa4fpJOBuY0vMcH9n3Vac7Ggs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=koqgXZG6zEeXEjY2z7iN18PIbOIWg3Y5mxop6xcxYu7ewfaYX3IY8uzYUc9axeMxs
	 mlcgiaYldOZVLFoDxrSOF/p14TS9AXyfnJ6ElOgfeuk+z/gbaOTtt/EFK39PXcWUNu
	 SaAkqBe1w7GblRMW3IcnYk+x2ePtXbBnCpcPNUEQcnwjlokILHRxNjwnDMSsvsftAs
	 Qg8LrxJrGm/v5XBokSPQjDXn8TBDmjwCBJnILI0BqKmtw9B6guImxIizi75KSgCpjh
	 WrM/Uszns5uZZMnGKWTDlFBfK318L6roDRsRr82UtnJ94YwIcJrNapUp/ngU/4ZwYf
	 X6XbQ66HhAz0w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
Date: Tue, 15 Dec 2026 20:02:06 -0500
Message-ID: <20261216010149.1252511-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-elephant-greedy-fe6c@gregkh>
References: <2026121502-elephant-greedy-fe6c@gregkh>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 8a578fc474fc74d3934a67ecbaaf81e22b2554f4 ]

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
[ sashal: Adapted the guard in hfi_syscore_resume() to cover separate hfi_set_hw_table() and hfi_enable() calls in hfi_do_enable(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thermal/intel/intel_hfi.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_hfi.c
index bc09d0bb1e5d8..3f15dba02ddc8 100644
--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -270,8 +270,9 @@ void intel_hfi_process_event(__u64 pkg_therm_status_msr_val)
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
 
@@ -333,12 +334,16 @@ static void init_hfi_cpu_index(struct hfi_cpu_info *info)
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
@@ -460,12 +465,12 @@ void intel_hfi_online(unsigned int cpu)
 	if (!hfi_instance->local_table)
 		goto free_hw_table;
 
-	init_hfi_instance(hfi_instance);
-
 	INIT_DELAYED_WORK(&hfi_instance->update_work, hfi_update_work_fn);
 	raw_spin_lock_init(&hfi_instance->table_lock);
 	raw_spin_lock_init(&hfi_instance->event_lock);
 
+	init_hfi_instance(hfi_instance);
+
 	cpumask_set_cpu(cpu, hfi_instance->cpus);
 
 	hfi_set_hw_table(hfi_instance);
@@ -478,6 +483,7 @@ void intel_hfi_online(unsigned int cpu)
 free_hw_table:
 	free_pages_exact(hfi_instance->hw_table,
 			 hfi_features.nr_table_pages << PAGE_SHIFT);
+	hfi_instance->hw_table = NULL;
 	goto unlock;
 }
 
@@ -569,8 +575,10 @@ static void hfi_do_enable(void)
 	struct hfi_instance *hfi_instance = info->hfi_instance;
 
 	/* No locking needed. There is no concurrency with CPU online. */
-	hfi_set_hw_table(hfi_instance);
-	hfi_enable();
+	if (hfi_instance && hfi_instance->hdr) {
+		hfi_set_hw_table(hfi_instance);
+		hfi_enable();
+	}
 }
 
 static int hfi_do_disable(void)
-- 
2.53.0

