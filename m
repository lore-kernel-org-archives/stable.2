Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747518;
	b=C1GXdTJgf30MFeqY4N6/KFbyqSadhtyP2najPQS8+KGyoDQD+unVjYFCH2ECv1RFLLvb
	 8ZuWSW/wBOi7HfcGOIVbkkIiY3GK48knGUaRl+Xg5VwHe0NhhDLK22Q3gP0Xqpee/fKH4
	 7ox60uHfhEve8yNaMMqiTGpRYqagehBJZe+6Cb3pq3A4YEFBOw0pY0yBdWUNr0ZkZDMxj
	 Cx+ZnAxyXUorWHiplZEI7lONmVUb7/853ilBu1gvkqj/l2yI+wunArNDdQesam8wF7ur1
	 E6khJrogtE9aBNbQwTROGsvzeM1QzQx4jzGoZS/1DqDJ1sLHPftdVvuFJbaeIT8vf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747518;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HPtW5f8uIFkkeKh8jZwnfJZv7MvLwqTImOOB5DCgM8c=;
	b=Ug1bPVyLiFVuwejirXCwUVNpny2YkdhInx5zvfrZPXkkbun9miqMduv3lr+rj6eoYMf6
	 JhOLf0gULuvD9HTyvkJAJ8eXrDv06Fcl15zwishLCBrQcFQLQVxoShlwUbuCashg25Yvj
	 SewZuqlEmSSSTZALnee0vpKJaROQjSn9JrPsIH0XUC5lGJq7j3wboSWLOypGgPHMk0IYQ
	 w+bI5lX/hbLS11Y0bYfr+GKJuMRRigxk1aO8GalfVZmkVB3FUWJi1934d1LVDr5NLHWvo
	 RYZ/+kJPTaK+OfCkJ/tAGt6wvmssFw2howNykkt+IlatrAGObkgM1dowDrGXJuN0d1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=E+7P9dt2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEAA6606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=E+7P9dt2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 892181684;
	Tue,  8 Dec 2026 08:31:54 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 75B4E3F86F;
	Tue,  8 Dec 2026 08:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747517; bh=B5aIvq3hGhwEu0O4sOw1GLkQxW2T50LMRiGcfGOBwSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=E+7P9dt2/BZWG/52yE48ckll/gKb8gXpYeYhgdmufprKDZhjefc26lXh/lcxA+X1K
	 1eb9A7J+4X4yIGHC7zUY48YydhXRfVYWwMyDL1uyWYVH3VG8ooKIAc4l3FrGWvm+e/
	 QZidJqRRrp0ER7ZnrUpOHIx0KOXbBB2e/xgyRA28=
From: Ben Horgan <ben.horgan@arm.com>
To: will@kernel.org
Cc: james.morse@arm.com,
	ben.horgan@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	tan.shaopeng@jp.fujitsu.com,
	jic23@kernel.org,
	gshan@redhat.com,
	andre.przywara@arm.com,
	srivathsa.rao@oss.qualcomm.com,
	catalin.marinas@arm.com,
	linux-arm-kernel@lists.infradead.org,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	stable@vger.kernel.org
Subject: [PATCH 08/10] arm_mpam: resctrl: Choose the mbm monitor index using the cntr_id from resctrl
Date: Tue,  8 Dec 2026 16:31:28 +0000
Message-ID: <20261208163130.1840164-9-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208163130.1840164-1-ben.horgan@arm.com>
References: <20261208163130.1840164-1-ben.horgan@arm.com>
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

From: Jinjie Ruan <ruanjinjie@huawei.com>

resctrl assigns MBM counters per domain: mbm_L3_assignments takes a
domain ID, a group can have a counter in one domain and none in
another, and resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
are given the counter to use.

The driver ignores that counter and looks the monitor up in
mpam_resctrl_mon::mbwu_idx_to_mon[], indexed by CLOSID and RMID. However,
mbwu_idx_to_mon[] is scoped by MPAM class rather than component, which
corresponds to resctrl domain. Whichever assignment is written last for a
monitor group selects the hardware monitor index for every domain.

On a system with a only one hardware monitor counter per domain then this
can lead to a monitor read returning 'Unassigned' when mbm_L3_assignment
indicates otherwise. Consider also a system where are more hardware
counters and resctrl uses the same counter id for two different monitor
groups, and one of them has more than one assigned counter. In that case
monitor reads for different monitor groups will access the same monitor
index for the same domain and so the same hardware counter. This makes the
counters unusable as they need to be constantly running without reset to
keep track of the total bandwidth seen.

Stop ignoring the counter resctrl provides; translate the counter ID with
assigned_counters[], which maps a counter ID to a monitor of the class and
is valid in every domain.

mbwu_idx_to_mon[] is left alone: resctrl_arch_config_cntr() still fills
it, but the read and reset paths no longer consult it, and a future
default mbm_assign_mode may use the array, so removing it can be
considered separately. Unassigning a counter now resets its monitor,
where before the lookup made the reset a no-op; the monitor is reset
again when the counter is next assigned.

Fixes: a5ff6ef2d73e ("arm_mpam: resctrl: Add resctrl_arch_cntr_read() & resctrl_arch_reset_cntr()")
Suggested-by: Ben Horgan <ben.horgan@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: stable@vger.kernel.org
[Horgan: Trim the commit message and mention the user visible
effect. Minor indentation fix.]
Link: https://patch.msgid.link/20261124074552.1701376-1-ruanjinjie@huawei.com
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 drivers/resctrl/mpam_resctrl.c | 49 ++++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 8c8e7d7e8ce0..a2ccd25c6727 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -465,6 +465,14 @@ void resctrl_arch_mon_ctx_free(struct rdt_resource *r,
 	resctrl_arch_mon_ctx_free_no_wait(evtid, mon_idx);
 }
 
+static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
+				enum resctrl_conf_type cdp_type)
+{
+	u32 idx = resctrl_get_config_index(cntr_id, cdp_type);
+
+	return mon->assigned_counters[idx];
+}
+
 static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
 		      enum mpam_device_features mon_type,
 		      int mon_idx,
@@ -502,19 +510,25 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
 }
 
 static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
-			     enum mpam_device_features mon_type,
+			     enum mpam_device_features mon_type, bool is_cntr,
 			     int mon_idx, u32 closid, u32 rmid, u64 *val)
 {
 	if (cdp_enabled) {
+		int code_idx = mon_idx, data_idx = mon_idx;
 		u64 code_val = 0, data_val = 0;
 		int err;
 
-		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
+		if (is_cntr) {
+			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
+			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
+		}
+
+		err = __read_mon(mon, mon_comp, mon_type, code_idx,
 				 CDP_CODE, closid, rmid, &code_val);
 		if (err)
 			return err;
 
-		err = __read_mon(mon, mon_comp, mon_type, mon_idx,
+		err = __read_mon(mon, mon_comp, mon_type, data_idx,
 				 CDP_DATA, closid, rmid, &data_val);
 		if (err)
 			return err;
@@ -523,6 +537,9 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
 		return 0;
 	}
 
+	if (is_cntr)
+		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
+
 	return __read_mon(mon, mon_comp, mon_type, mon_idx,
 			  CDP_NONE, closid, rmid, val);
 }
@@ -554,13 +571,13 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
 
 	mon_type = mpam_feat_msmon_csu;
 
-	return read_mon_cdp_safe(mon, mon_comp, mon_type, mon_idx,
+	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
 				 closid, rmid, val);
 }
 
 /* MBWU counters when in ABMC mode */
 int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
-			   u32 closid, u32 rmid, int mon_idx,
+			   u32 closid, u32 rmid, int cntr_id,
 			   enum resctrl_event_id eventid, u64 *val)
 {
 	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
@@ -576,8 +593,8 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
 	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
 	mon_comp = l3_dom->mon_comp[eventid];
 
-	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu,
-				 USE_PRE_ALLOCATED, closid, rmid, val);
+	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
+				 cntr_id, closid, rmid, val);
 }
 
 static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
@@ -605,12 +622,22 @@ static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon
 }
 
 static void reset_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
-			       int mon_idx, u32 closid, u32 rmid)
+			       bool is_cntr, int mon_idx, u32 closid, u32 rmid)
 {
 	if (cdp_enabled) {
-		__reset_mon(mon, mon_comp, mon_idx, CDP_CODE, closid, rmid);
-		__reset_mon(mon, mon_comp, mon_idx, CDP_DATA, closid, rmid);
+		int code_idx = mon_idx, data_idx = mon_idx;
+
+		if (is_cntr) {
+			code_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_CODE);
+			data_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_DATA);
+		}
+
+		__reset_mon(mon, mon_comp, code_idx, CDP_CODE, closid, rmid);
+		__reset_mon(mon, mon_comp, data_idx, CDP_DATA, closid, rmid);
 	} else {
+		if (is_cntr)
+			mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
+
 		__reset_mon(mon, mon_comp, mon_idx, CDP_NONE, closid, rmid);
 	}
 }
@@ -633,7 +660,7 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
 	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
 	mon_comp = l3_dom->mon_comp[eventid];
 
-	reset_mon_cdp_safe(mon, mon_comp, USE_PRE_ALLOCATED, closid, rmid);
+	reset_mon_cdp_safe(mon, mon_comp, true, cntr_id, closid, rmid);
 }
 
 /*
-- 
2.43.0

