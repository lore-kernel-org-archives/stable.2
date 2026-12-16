Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382790;
	b=RqeJAZii4S76++O1g8/EuSbjgfFx6O5LyATsr4FO8ciY5jtoKO36LVS+/rNVv3mNCVRd
	 FQmPPP1Z0Ph+ra/0lXxi9IDSdbb/7himvSTd4ERaRG4Gf5QvwPdUqYnZCwyAVJp9m+g1/
	 sg3iGyzSEwmgc8vPow7GnBbYJf4tlba20BXwsT9K8cwE7dJCG+iwhYPl8Q5k512PjSks9
	 uc0wz6ltRWvUc/G7+mrMUX9cYbkEqyVDXNuOvevq1dRenURnlnABLLveFO8gLYidZIKXz
	 U1ThamDkDJK7v4fioHhiF5vdHJSpIpxtwwVy93L2HMr6UcKBtr+elrtnxCl6sI1da6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WsKFFgINykrqhttWG3Jfze1JHPB2ps9mS2m9+VBS+sQ=;
	b=sPw1pvam5nKd1ONUPbAAh2LRfzGlekhkcFFN8aRLQudh/RGlDFWwsnB2McHK1Qka4Zt1
	 7Ksd6t9TjG928+/Xzfe6bqbO5LK1P405AAOHu1T8hZf+S8pDrmLmMQE98LEiB28TQB5bC
	 Fm3BV4URW2LQdPvZ6Yq7nQ+rS3LJuSWu1Zl6lnSfDngr3jNldFS1xaQOF5niHJrijH7xv
	 RuZSw1dSkc+rjTL27PqDtTSfKwi/m/IJBnIjm85B3RnYi9UhD9ClYEb9kQTJrADR7PYcC
	 c4oVHlSiPlHKSJNJvAyse/zsS/8z7Ca11OfK1+Fyjar4yUxIx0xIWiVFfjvzSFOL+3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xph2fV+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FA5606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xph2fV+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA89D1F01565;
	Wed, 16 Dec 2026 00:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382790;
	bh=WsKFFgINykrqhttWG3Jfze1JHPB2ps9mS2m9+VBS+sQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xph2fV+zWRkks3UOahkk69jVlWVZvNGtYJOXwjrJnSI3svATFOTCUGNXC8o5x16Jb
	 4gt1hZlETsd7YXEphtJz94Hc1ch0WKZoFSEq7d6EFtzOj5np7NywgiPicoxpGa1dHU
	 cUiH7xUIdCaPR3oneIQTnfnj1OMtotySXsLCnbm2irPLAYE029LsLwsx+K20ZRObtD
	 vgquyi483bJU3iyV7gCK4jQ/UvtgonhSk01kHB0CQts7gBu7TtIos+1p290mhWSI9V
	 Cz3MMRDS9bqi9cTR3X21LG75oeO4UdvTwhpg5AumBmEGe86M0BIytwBltAEXTWeM/p
	 WyeZAgI7ooNlA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
Date: Tue, 15 Dec 2026 19:59:48 -0500
Message-ID: <20261216005928.1237286-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-think-marshland-9666@gregkh>
References: <2026121502-think-marshland-9666@gregkh>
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
[ sashal: Adapted the resume guard to wrap hfi_set_hw_table() and hfi_enable() because hfi_enable_instance() is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/thermal/intel/intel_hfi.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_hfi.c
index dd84b762dc530..1a563c9f2ebed 100644
--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -269,8 +269,9 @@ void intel_hfi_process_event(__u64 pkg_therm_status_msr_val)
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
 
@@ -342,12 +343,16 @@ static void init_hfi_cpu_index(struct hfi_cpu_info *info)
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
@@ -469,12 +474,12 @@ void intel_hfi_online(unsigned int cpu)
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
@@ -487,6 +492,7 @@ void intel_hfi_online(unsigned int cpu)
 free_hw_table:
 	free_pages_exact(hfi_instance->hw_table,
 			 hfi_features.nr_table_pages << PAGE_SHIFT);
+	hfi_instance->hw_table = NULL;
 	goto unlock;
 }
 
@@ -578,8 +584,10 @@ static void hfi_do_enable(void)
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

