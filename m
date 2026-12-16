Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415991;
	b=vUeQBf97To3F50I2a4seu6A7TIhRcEdtlTe5wGzXY7bPD8WhbjsSEez63BX4NqO3szl4
	 5PWuDpUh4bgkkjOV03lC0V+PDEhcOVYzQ4OkDqyeoh4N/J5jdbKsb2ardf/qCQBhgOPrn
	 Rmp+2T4HKuy51qVpoprVsqdlpcL0x9B58Sj1D84M4m8lDXJFuaFbdElrLngKvdhzeORKS
	 NB+y0EIhJ94sp8ox6tchPwZuK3d8lGOTkEGhC2aRj/BZl0xXq/P2JxtjZE/hcRqCrvwM2
	 bl4bP7lqKXlkaikl/5mX6rL6bY1YXm/zwXGbJs8gouv9SZmHyzhOmQWuS9S9ws8ozxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415991;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=pMpPh/VcOTx8RCGWCA3ZQBvtWaFYcFevBai3O2ZGUuE=;
	b=lUTbqpPA4qqrOC6TrJkyeiSJAqY/2UVTZZHUej1EWmOjOXpYip04cumpYRCDU3GlwSpa
	 +CIltxFwf+1i1bpQ6JOuTGtMwJpzV1VHMRlxel+A4TPDMmTzj5WX9kzXgpKsD3dsn6viX
	 dO3w+EjzTN9sSwGMRfjJYocm+NQOhpUfUSDmjUkMFCcGCxqOwchtJuZZ1mjf/3kYlDnW5
	 A2TuRjDMGLISFMJHxAmK0U2am/e93/O6gHfb5/HTn3lPp5o1L8jl+NcFj8TZu24oXURaT
	 +cJhlXxD4t//dxHU2OgA/F4Rah6+NZzCJjmmOuzuOXlbt3wNmo1//INy8uKZXkNO2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=caK6mDsu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DYIHX5ch;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06B6606A329;
	Wed, 16 Dec 2026 10:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=caK6mDsu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DYIHX5ch
Date: Wed, 16 Dec 2026 10:13:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415988;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMpPh/VcOTx8RCGWCA3ZQBvtWaFYcFevBai3O2ZGUuE=;
	b=caK6mDsunjN1MuXm6BlDEGMuxeuunO3WcO1f2VeJCGxuQMEe7oZmYhEvKDMkDWesmSGJTH
	Qtjxf0WcUxAoKgwPBhL1vgj0qbUPS8Pd1afp6tdFEFF0wANVcHtZYnueH4xmE2URbL/HcT
	GPX1t4avmun9wJLnRIT6vWBGMPXb3+rXqE/Hk2WbyBNVIINr/Eh5kN89G+MOzfSXOsr8SA
	ES3wJY/HiekqA1WVC9GXEkwf3778KKnTrvNdcudA09+njgSsYh8T6XMl9dio3KSVz8F7BD
	F/dKL1a7M9w2wBOTx0OpA+/OgWQX33lytmzHak0mf2NJ1ogL4pyJAUrR3Zt02w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415988;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pMpPh/VcOTx8RCGWCA3ZQBvtWaFYcFevBai3O2ZGUuE=;
	b=DYIHX5chxqghsSvjcgmh7axVHaCO3XLeaGnXh0hdBDmtH13XO8oZri5yYiUj3ikbK0JfDG
	HPT/7zisKRflTtBQ==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel/uncore: Add Granite Rapids CMS PMU support
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, Ian Rogers <irogers@google.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-2-zide.chen@intel.com>
References: <20261215193523.985078-2-zide.chen@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598793.3929465.16414101201246972547.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     ac354a8107dc97a7712df4f564a29e8ba4ceb8fa
Gitweb:        https://git.kernel.org/tip/ac354a8107dc97a7712df4f564a29e8ba4c=
eb8fa
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:10 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:34 +01:00

perf/x86/intel/uncore: Add Granite Rapids CMS PMU support

Add support for the CMS (Common Mesh Stop) uncore PMON unit, shared by
GNR, SRF, GRR, and CWF. One CMS box exists per CHA box, at a fixed MSR
address: 0x3400 + 0x10 * unit_no + <reg offset>.

CMS is not enumerated in the discovery table, so it is added as an
extra MSR uncore type instead of going through the normal gnr_uncores[]
array. Since the CMS unit numbering matches the CHA unit numbering,
build the CMS box rb-tree by mirroring the discovered CHA (die, id)
pairs, ensuring CMS boxes only appear where a corresponding CHA exists.

Make generic_uncore_msr_ops global so the CMS type can reuse it.
Opportunistically add the intel_ prefix to match the naming convention.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Reviewed-by: Ian Rogers <irogers@google.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261215193523.985078-2-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_discovery.c |  4 +-
 arch/x86/events/intel/uncore_discovery.h |  1 +-
 arch/x86/events/intel/uncore_snbep.c     | 81 ++++++++++++++++++++++-
 3 files changed, 82 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel=
/uncore_discovery.c
index 99a1b97..94012d8 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -531,7 +531,7 @@ static void intel_generic_uncore_msr_disable_event(struct=
 intel_uncore_box *box,
 	wrmsrq(hwc->config_base, 0);
 }
=20
-static struct intel_uncore_ops generic_uncore_msr_ops =3D {
+struct intel_uncore_ops intel_generic_uncore_msr_ops =3D {
 	.init_box		=3D intel_generic_uncore_msr_init_box,
 	.disable_box		=3D intel_generic_uncore_msr_disable_box,
 	.enable_box		=3D intel_generic_uncore_msr_enable_box,
@@ -742,7 +742,7 @@ static bool uncore_update_uncore_type(enum uncore_access_=
type type_id,
=20
 	switch (type_id) {
 	case UNCORE_ACCESS_MSR:
-		uncore->ops =3D &generic_uncore_msr_ops;
+		uncore->ops =3D &intel_generic_uncore_msr_ops;
 		break;
 	case UNCORE_ACCESS_PCI:
 		uncore->ops =3D &generic_uncore_pci_ops;
diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel=
/uncore_discovery.h
index 142e1b5..cececf6 100644
--- a/arch/x86/events/intel/uncore_discovery.h
+++ b/arch/x86/events/intel/uncore_discovery.h
@@ -151,6 +151,7 @@ void intel_uncore_generic_uncore_mmio_init(void);
 int intel_generic_uncore_msr_init_box(struct intel_uncore_box *box);
 void intel_generic_uncore_msr_disable_box(struct intel_uncore_box *box);
 void intel_generic_uncore_msr_enable_box(struct intel_uncore_box *box);
+extern struct intel_uncore_ops intel_generic_uncore_msr_ops;
=20
 int intel_generic_uncore_mmio_init_box(struct intel_uncore_box *box);
 void intel_generic_uncore_mmio_disable_box(struct intel_uncore_box *box);
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index 1b460cf..a921b54 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -6495,6 +6495,32 @@ int gnr_uncore_units_ignore[] =3D {
 	UNCORE_IGNORE_END
 };
=20
+/*
+ * One CMS box exists per CHA box, at a fixed MSR address:
+ * 0x3400 + 0x10 * unit_no + <reg offset>.
+ */
+#define GNR_CMS_MSR_PMON_BOX_CTL	0x3400
+#define GNR_CMS_MSR_PMON_CTL0		0x02
+#define GNR_CMS_MSR_PMON_CTR0		0x08
+#define GNR_CMS_MSR_OFFSET		0x10
+/* Type ID for CMS */
+#define UNCORE_GNR_CMS			50
+
+static struct intel_uncore_type gnr_uncore_cms =3D {
+	/* Keep the PMU name aligned with the published CHACMS event list. */
+	.name			=3D "chacms",
+	.type_id		=3D UNCORE_GNR_CMS,
+	.event_mask		=3D SNBEP_PMON_RAW_EVENT_MASK,
+	.num_counters		=3D 4,
+	.perf_ctr_bits		=3D 48,
+	.event_ctl		=3D GNR_CMS_MSR_PMON_CTL0,
+	.perf_ctr		=3D GNR_CMS_MSR_PMON_CTR0,
+	.ops			=3D &intel_generic_uncore_msr_ops,
+	.format_group		=3D &snbep_uncore_format_group,
+	.attr_update		=3D uncore_alias_groups,
+	.cleanup_extra_boxes	=3D spr_extra_boxes_cleanup,
+};
+
 static struct intel_uncore_type gnr_uncore_ubox =3D {
 	.name			=3D "ubox",
 	.attr_update		=3D uncore_alias_groups,
@@ -6598,15 +6624,66 @@ static struct freerunning_counters gnr_iio_freerunnin=
g[] =3D {
 	[SPR_IIO_MSR_BW_OUT]	=3D { 0x2e0e, 0x10, 0x80, 8, 48 },
 };
=20
+/*
+ * Neither the free-running IIO counters nor CMS are covered by the
+ * discovery table, so both are added as "extra" MSR uncore types, in
+ * addition to the ones enumerated in gnr_uncores[].
+ */
+#define UNCORE_GNR_MSR_EXTRA_UNCORES	2
+
+static struct intel_uncore_type *gnr_msr_uncores[UNCORE_GNR_MSR_EXTRA_UNCORE=
S] =3D {
+	&spr_uncore_iio_free_running,
+	&gnr_uncore_cms,
+};
+
+/* Build the CMS boxes rb-tree by mirroring CHA's discovered boxes. */
+static void gnr_uncore_cms_init_boxes(struct intel_uncore_type **uncores)
+{
+	struct intel_uncore_discovery_unit *cha_unit, *cms_unit;
+	struct intel_uncore_type *cha;
+	struct rb_root *root;
+	struct rb_node *node;
+	u16 num_units =3D 0;
+
+	cha =3D uncore_find_type_by_id(uncores, UNCORE_SPR_CHA);
+	if (!cha || !cha->boxes)
+		return;
+
+	root =3D kzalloc_obj(*root);
+	if (!root)
+		return;
+	*root =3D RB_ROOT;
+
+	for (node =3D rb_first(cha->boxes); node; node =3D rb_next(node)) {
+		cha_unit =3D rb_entry(node, struct intel_uncore_discovery_unit, node);
+
+		cms_unit =3D kzalloc_obj(*cms_unit);
+		if (!cms_unit)
+			break;
+
+		cms_unit->id   =3D cha_unit->id;
+		cms_unit->die  =3D cha_unit->die;
+		cms_unit->addr =3D GNR_CMS_MSR_PMON_BOX_CTL +
+				 cha_unit->id * GNR_CMS_MSR_OFFSET;
+
+		uncore_find_add_unit(cms_unit, root, &num_units);
+	}
+
+	gnr_uncore_cms.boxes =3D root;
+	gnr_uncore_cms.num_boxes =3D num_units;
+}
+
 void gnr_uncore_cpu_init(void)
 {
 	uncore_msr_uncores =3D uncore_get_uncores(UNCORE_ACCESS_MSR,
-						UNCORE_SPR_MSR_EXTRA_UNCORES,
-						spr_msr_uncores,
+						UNCORE_GNR_MSR_EXTRA_UNCORES,
+						gnr_msr_uncores,
 						UNCORE_GNR_NUM_UNCORE_TYPES,
 						gnr_uncores);
 	spr_uncore_iio_free_running.num_boxes =3D uncore_type_max_boxes(uncore_msr_=
uncores, UNCORE_SPR_IIO);
 	spr_uncore_iio_free_running.freerunning =3D gnr_iio_freerunning;
+
+	gnr_uncore_cms_init_boxes(uncore_msr_uncores);
 }
=20
 int gnr_uncore_pci_init(void)
