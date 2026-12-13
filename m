Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185541;
	b=XIuJRV3MMBMxp9k61zy3m4RSaeIXaGFVeQ+ijHBtB02RJi182z6qLaDOPVA3ZMIgJ1Lb
	 y+96SfA6fhNRiPjItjwroRzXqyaS1NVGhnplyBQaKRdn0istz0evEfqXow8o9IQXR5X9E
	 qOAe58u77D2qDDgmout0O6CC/ksSxqgGfV33H4uBew4oIuVT1JxNwImWrGmHEzYHXR4Mx
	 A4+hKFjAZ84Fb8nJr+2Xz/+Gw2fjdpnJJexZhP5KzGpXYc43K2MD01AtqJbY0vdg9q9gr
	 MBoeD8WyHNR//ZtPctdF1L0gYiebZ2Hrqoswqs9v3BzIZ8A1AZJAv8VvaDxpC9zGt3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=it2RV9kK8Q9JPnFPbl5chcbwodZ4muU0RiU9JJMzuqM=;
	b=DBhYsKEr/2mWpuc1jOjgYWg8DEjnreSn20NZ4Ar3cBhEi5Ydy2wUjYsXtIlEC0RRCm76
	 HsglrXyPex3f4/KQS9DkJQfX9deJ4Y964oigAFBKfhSRmJjV6SORjNPvp8T9zdyaHC4E1
	 8JL0KBj8BZtEDWF14+QJ2AwDB5A8C2bzuVHKy0HbReHSjeNawREy+Pd1ZeF/CAXqIUsGD
	 EcZTUbDuEK7z7TmvZ9fQwLH4Bzt2N1733TPQ34nqVN7eVDbjDPO1MNEFhZLTTjGQbxuMr
	 g8O8hVX1ItYzEyU9gZ74lqdgwqAt16ChwFuILI8G3DeLTi5XVAa8C08oepY7Sy4SBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GuSvm+nP;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5098B606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5098B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GuSvm+nP
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 508EF3F2AB
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797185538;
	bh=it2RV9kK8Q9JPnFPbl5chcbwodZ4muU0RiU9JJMzuqM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=GuSvm+nP3qwYO/bf1EZ/rdaBKWCyvC/UP9LxmgiWcPwJC1WXiZ9w+u4G0r05GvxpL
	 1Ox6Tjw1lCRKoE0F2d5aA56wnkVlrEeRpBHSsBMLniLF8wM+teYURCd66ITgevW11X
	 mEViHRYbQi/9PtuzvGhXDQBpzvPE+R7WwSAw102FHyN2ObvErsTYqUFP3OFKvCDnUr
	 ncSCpPe6rpBn/86iC/7mc7r4sfDbsSPHJ+LaFjCEr4wlBvCglzm2/qnifmb2goz45e
	 h2lZ9Dhmt3CfN7DbICTtJ/BTlORQjutWupsOwu9xmXabGYoA9kF5+2vTvH3TRhXqEI
	 jnLBYaGk1UD89otpBjNe5oYAhhgGaHr3ALvy5cO5KuIgVo6zMamJ16OvT3RYyriQeW
	 0qSaMShZ9B+Bq+gUqzkvb2e77O2bmPd6d6XsPSOydyGDV9u6TWUMXJDVkGogYdNpBL
	 V9dlkr2g6i+FKw0SWBIaY/ykCw0ZFMZ1+bh6H6XEKRU2UXhPx4XH+IqKjkjRr6QnUU
	 qraYXyaqxRtgW4uNn+8c1iCwcr05uwBcp1WkudOuiqABorPtM1MgefACks5ZOTJsOV
	 UaULd9m1rVCqgliO32M3KyXyXUSoLIFYgB0TixpmqL4oePsxPSaNfJXlJTc0/BGT0N
	 4AwjWkGwDBiN5k5dISvfT+Zg=
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so1875353f8f.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:12:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185538; x=1797790338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=it2RV9kK8Q9JPnFPbl5chcbwodZ4muU0RiU9JJMzuqM=;
        b=RS+3MJntNxZ2aczPkHkxNMXzLyaSg5lJvuAeXqjGnroHiUSqyPMGVYsvZbFbBc0nCN
         m6Kd86WFCoTZko+SvuX34kzwX8kuQl6k+4gSGaHgPmen/6GpBff1iIx+8ntnj+Fi0r3p
         +67VH/apsqCum6I5HM/npHOc5sH8TP0b52Yd1cIEKbh2Wi66HTdxov7JFNt9UwlNAYVG
         EMjCgzyR78ZnogEcGbjOvEmvKgCAcu0zOSSy8QxucfTIhui6M6gYrkk6WWSc8t79mi2e
         IhAI5mKAsUn/RbbMpjrFSw1CxmxLG9QmYkNwbD9ywkb7w3EeRj6Pu+9qxs/yEpCD0dm8
         2uGw==
X-Forwarded-Encrypted: i=1; AL+hErFGTBQIsyrTeUoOhJeehjSf5q1cCuE/xL/ngqGHlUtH2nnprCJ8RhxWwFF+1dSr5gYE1hOl5DE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PME+ndpx6vn2ifwnLRLaW9PNsuTdTbe8jzr43yAHhLvLRb1ts
	SvVzwO8sU6rYhjjKW4n5hQKdFnX67AnA92ujsm220JV1PA5eqERyK6Si6tc94wNofb7+pJeNqOV
	u/ZQBud28s3XOAJ54YKx45d4pwjB/ifJIOOX79qZ1z2fs5WWBKqPpDaCN52pbcuvMdB6hUnEXJQ
	==
X-Gm-Gg: AZFdTZd9EfoHRONDBVuxXeZE9M16xNgKhXzyqwOPAueDhn784K0jT/HMnVrVyIL0EZf
	x9s9qT8XSTY+Ru6tZRDWAP2MjDRU4DVvgFLXq9f8G68WLF51LKb3U/MqOrOpOCzmlEEy+x08WGs
	t4Pl4HY25mpwwoMAKVtaYVYr6Eysj2ZPrAqsS47Qi1JoYan4vdw427NRMm/Ciy5n1MIAvkZuudH
	fo+VLF8fabzm8v8PFkD4xg1LEQp95ankNfQNOqZdhFu79W/Eqt1UNn4N5dKgECzAVRwmXXTLVC1
	eQuS7aqZfqNhW7Oc5Zg31M+vegiYco+zdI+fJGb8sIAK7lrxg6hv0p7qRezdIFnekvzMpwmNTSG
	4dnRDVNwWvW7iUHsEU0/Tfdi5dbq+4JusnJ0K1uC5VQcjragPnhZD5ANH7cXPKrII8ObomJKnN+
	RM7S9fu1RfRVvjQyLlUPbY/o8P2NcyHNe4HVQI1A+xTQ4wXOrMexgYAr5XPF0ymaA3rx2wSF1ll
	a635xjxaDo=
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr42304755e9.17.1797185537802;
        Sun, 13 Dec 2026 10:12:17 -0800 (PST)
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr42304405e9.17.1797185537253;
        Sun, 13 Dec 2026 10:12:17 -0800 (PST)
Received: from t-14 (2a01cb040dd62200acd87ec2fba55acc.ipv6.abo.wanadoo.fr. [2a01:cb04:dd6:2200:acd8:7ec2:fba5:5acc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm152014155e9.2.2026.12.13.10.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:12:16 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: John Johansen <john.johansen@canonical.com>,
	John Johansen <john@apparmor.net>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Maxime Belair <maxime.belair@canonical.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] apparmor: check admin rights on the parent ns in ns mkdir/rmdir
Date: Sun, 13 Dec 2026 19:11:58 +0100
Message-ID: <20261213181201.1545866-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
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

ns_mkdir_op() and ns_rmdir_op() create and remove a policy namespace
under the namespace that owns the "namespaces" directory being
modified (dir->i_private), but they call aa_may_manage_policy() with
ns == NULL. aa_policy_view_capable() then substitutes the caller's
view namespace, so its aa_ns_visible() check compares that namespace
with itself and always succeeds. The namespace that is actually
modified is never checked.

The .load, .replace and .remove handlers pass the namespace that owns
the file, so a task whose label is in a child policy namespace cannot
load policy into its parent. The namespace directories do not apply the
same rule. A task that is confined in a child namespace and otherwise
passes aa_policy_admin_capable() can reach the parent's "namespaces"
directory through the "policy" symlink. It can then create namespaces
under the parent and remove sibling namespaces together with all of the
policy loaded in them.

It can also remove its own namespace. destroy_ns() redirects the removed
namespace's unconfined label to the parent's unconfined label, and each
removed profile is redirected to the removed namespace's unconfined
label. A task confined only by profiles of the removed namespace
therefore ends up unconfined in the parent namespace. A task whose label
is a stack, "<outer>//&:<ns>:..." with the outer profile in the parent
namespace, keeps its outer profile, but its label then resolves to
"<outer>//&unconfined". This happens immediately when the namespace
component is that namespace's unconfined label, and after the next exec
when it is a profile. Its view is then the parent namespace. If the
outer profile allows mac_admin, the task passes the parent's
policy-admin check and can remove its own outer profile (or, through the
same check, replace it).

In practice the caller must be root in the initial user namespace,
with CAP_MAC_ADMIN allowed by its profile and policy not locked. Root
in a child user namespace can pass aa_policy_admin_capable(), but it
is normally refused write access to the "namespaces" directory, which
is owned by the global root with mode 0755.

Privileged LXD and Incus containers can meet these conditions. From
their sources (not tested here): when the host supports stacking and the
daemon runs unconfined, a privileged container keeps CAP_MAC_ADMIN and
runs under the stacked label "<profile>//&:<ns>:", whose namespace part
is that namespace's unconfined label. Its generated profile allows all
capabilities and mounting securityfs, and does not deny writes under
/sys/kernel/security/apparmor/. Root in such a container can therefore
remove the policy namespaces of other containers, discarding the policy
loaded in them. It can also remove its own namespace and, as described
above, then remove its outer profile. The kernel side of this was
observed under qemu with an equivalent stacked label. LXD and Incus
document privileged containers as not root-safe.

The behaviour above was reproduced on v7.4-rc6 under qemu, with a task
confined in a child namespace and with stacked labels. With this patch
the namespace mkdir/rmdir requests from such a task fail with EACCES
("not policy admin"). Namespace mkdir/rmdir by a root namespace
administrator, or below the caller's own namespace, is not affected.

Take the parent namespace reference before the permission check and
pass it to aa_may_manage_policy(), so the request is allowed only
when the parent is the caller's namespace or one of its descendants,
as for the policy load files. Drop the TODO comments that flagged the
check.

Found with AWP (https://github.com/canonical/awp) using the
Common Criteria driver (--driver cc).
AWP drives the Frama-C analyzer; the analysis, the fix and this
changelog were prepared with AI assistance (Claude Opus 5.5).

Fixes: 4ae47f33354a ("apparmor: add mkdir/rmdir interface to manage policy namespaces")
Cc: stable@vger.kernel.org # v4.13+
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---

Notes:
    How this was found and tested: found with AWP, as stated in the commit
    message, while looking at the policy-load write paths. Tested on
    v7.4-rc6 under qemu (TCG) with a busybox initramfs and apparmor_parser.
    The behaviour described in the commit message was run before and after
    the patch, with must-deny controls and a root namespace administrator as
    a positive control. Not tested on hardware, with a distribution policy,
    or with LXD/Incus. Build-tested with W=1 (no new warnings). A reproducer
    will follow privately to the AppArmor maintainers.
    
    Affected range: the check has been made against the caller's own
    namespace since 4ae47f33354a, first released in v4.13.
    
    The LXD/Incus paragraph is from source reading only (lxd 45b1aef, incus
    767b9a0). A privileged container keeps CAP_MAC_ADMIN only when the host
    supports stacking and the daemon is not stacked (lxd
    lxd/instance/drivers/driver_lxc.go:668-673, incus
    internal/server/instance/drivers/driver_lxc.go:853-858). The stacked
    label is set at lxd driver_lxc.go:942-943 and incus
    driver_lxc.go:1086-1087, only when the daemon is unconfined. Both
    conditions hold when the daemon runs unconfined on a stacking host, the
    case described in the commit message. LXD and Incus both accept an
    existing namespace (EEXIST) when a container starts
    (lxd/apparmor/apparmor.go:171-191, incus
    internal/server/apparmor/apparmor.go:80-96), so a namespace created in
    advance under the expected name would be reused. It stays empty, because
    the caller cannot load policy into it. LXC itself creates a namespace
    only with lxc.apparmor.profile=generated, and its default configuration
    drops mac_admin.
    
    Maxime Belair's series "apparmor: mediate the policyns permission
    rule" (not merged) adds aa_policyns_create_perm() in __aa_create_ns()
    and an aa_policyns_perm(..., AA_POLICYNS_REMOVE) check in
    ns_rmdir_op():
    https://lists.ubuntu.com/archives/apparmor/2026-July/014862.html
    https://lists.ubuntu.com/archives/apparmor/2026-July/014863.html
    It keeps the NULL namespace argument to aa_may_manage_policy(), so the
    admin check is still made against the caller's own namespace. The two
    patches change the same lines in ns_mkdir_op() and ns_rmdir_op() and
    will conflict textually.

 security/apparmor/apparmorfs.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/security/apparmor/apparmorfs.c b/security/apparmor/apparmorfs.c
index a99366467..f2c1ef4be 100644
--- a/security/apparmor/apparmorfs.c
+++ b/security/apparmor/apparmorfs.c
@@ -2086,19 +2086,20 @@ static struct dentry *ns_mkdir_op(const struct mnt_idmap *idmap, struct inode *d
 				  struct dentry *dentry, umode_t mode)
 {
 	struct aa_ns *ns, *parent;
-	/* TODO: improve permission check */
 	struct aa_label *label;
 	int error;
 	bool needput;
 
+	parent = get_ns_common_ref(dir->i_private);
 	label = begin_current_label_crit_section(&needput);
-	error = aa_may_manage_policy(current_cred(), label, NULL, NULL,
+	error = aa_may_manage_policy(current_cred(), label, parent, NULL,
 				     AA_MAY_LOAD_POLICY);
 	end_current_label_crit_section(label, needput);
-	if (error)
+	if (error) {
+		aa_put_ns(parent);
 		return ERR_PTR(error);
+	}
 
-	parent = get_ns_common_ref(dir->i_private);
 	AA_BUG(d_inode(ns_subns_dir(parent)) != dir);
 
 	/* we have to unlock and then relock to get locking order right
@@ -2137,19 +2138,20 @@ static struct dentry *ns_mkdir_op(const struct mnt_idmap *idmap, struct inode *d
 static int ns_rmdir_op(struct inode *dir, struct dentry *dentry)
 {
 	struct aa_ns *ns, *parent;
-	/* TODO: improve permission check */
 	struct aa_label *label;
 	bool needput;
 	int error;
 
+	parent = get_ns_common_ref(dir->i_private);
 	label = begin_current_label_crit_section(&needput);
-	error = aa_may_manage_policy(current_cred(), label, NULL, NULL,
+	error = aa_may_manage_policy(current_cred(), label, parent, NULL,
 				     AA_MAY_LOAD_POLICY);
 	end_current_label_crit_section(label, needput);
-	if (error)
+	if (error) {
+		aa_put_ns(parent);
 		return error;
+	}
 
-	parent = get_ns_common_ref(dir->i_private);
 	/* rmdir calls the generic securityfs functions to remove files
 	 * from the apparmor dir. It is up to the apparmor ns locking
 	 * to avoid races.

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

