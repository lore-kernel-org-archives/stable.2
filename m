Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053785;
	b=QILCdbGEe2jZdYHU5c16A8NKlXU1BlvsJ/ZA/QvmpFLIg8sAHQN12xObeO2WIIH1tSA8
	 lyN+GQTTJa79PYpSLcN76HdcTfrANTyUppoPEKih2INBWfLlwwmJlcW8++W64X56zJIAd
	 RbieChdGdRTYicUWbO5KE6RZN2aN1TOVtuQr/M3NCJMUZWJFmluyl7ZF7Oe1FZS9fM9v0
	 ZghKwVsznlZJlCzls+TilyTvp3z+YYb1xy1VxxDueB2i5/MqPJHRLBbJ1RHP8jQlqxuQZ
	 8MZZ2n6Vr0EOfbbfwK4/avx52giapXDaXT3+RBcHZnOGvjX621cEhBtzOFy37mQ6JPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053785;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WaFcStHd2LMzkakpN7R+i76lnTggBgCrjLbtqYYnvhY=;
	b=CQdZ8AvTlc3jFQy3Vhrx3PsTn+hlqwYp7vleGqi7Z7xHgNcE2FuRYYvTFC35a547lECi
	 O3LXz448DwBmV7TYGMIALmGMZ+Tyx+iV40/5dPcba1K/Tn9jzyerPKK/gjvtzk4uEi4Ub
	 BVnKtCMBcwDBUxz5KkJg2OeNc0c28V+SvKaQ6PD8BKBL/C4mbQxKje3uFeozbDixAqBnp
	 B2ox/0CLpD4C4zQ07wMKdcY33ddnWt8e5sFXSUbU8vf4fSjg19zSHqKYHBKCUinv9CZan
	 RlZEP/Do7zoVkYx9WGlopx2wDyUTu6Aw5+6Qp3hrAYWFCcBPKifwiVpQzv6NeTGq1nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GnBrDRk+;
	arc=none smtp.remote-ip=91.218.175.203
Received: from out-203.mta0.migadu.com (out-203.mta0.migadu.com [91.218.175.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032C1606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032C1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GnBrDRk+
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BRIeyQhILzO+9eCeFrgcJdGO3si7LnM63QBE+35IUIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798053782; v=1; x=1798658582;
 b=GnBrDRk+XT4pqvuewfrhJA8mbweoLGyePaOp0dwYfmxYztSAOhbsWf+iwWZh82crNmijeAmZ
 +vnzh2lfYFR0BG+dKqP6rBSM25YtjNS+Yln2dFND5D1MCQxkvonWSQW5gCS5tBXx297JgH46u4T
 qrCvWn37bxL0hUGgar0+459Q=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d820e34e5068f16f;
	Wed, 23 Dec 2026 19:23:02 +0000
X-Mizu-Trace-ID: d820e34e5068f16f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 19:22:57 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: soovwv@gmail.com
CC: alexander@mihalicyn.com, brauner@kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, ptikhomirov@virtuozzo.com,
 stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_nsproxy=3A_restrict_setns=28=29_?=
 =?US-ASCII?Q?via_pidfd_to_the_caller=27s_pid_namespace?=
In-Reply-To: <20261222145312.54636-1-soovwv@gmail.com>
Message-ID: <70D6E817-8630-4309-8A9F-CE4C49BFD1D2@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 22 December 2026 14:53:12 GMT, soovwv <soovwv@gmail.com> wrote:
>pidfds can cross pid namespace boundaries: a task can obtain one for a
>process outside of its own pid namespace hierarchy through SO_PASSPIDFD
>or SO_PEERPIDFD, via SCM_RIGHTS, or through file descriptor
>inheritance.
>
>Commit ee8323fdc827 ("pidfd: restrict task access ioctls to the caller's
>pid namespace") made the pidfs namespace ioctls fail with -EREMOTE
>unless the target is visible in the caller's active pid namespace, and
>commit 0a5864ad213c ("pidfd: restrict pidfd_getfd() to the caller's pid
>namespace") did the same for pidfd_getfd(), following the rule that
>operations which hand out resources of the target require this [1].
>
>setns() with a pidfd attaches the caller to the target's namespaces.
>validate_nsset() only performs the ptrace access check, which does not
>take the pid namespace relationship between the caller and the target
>into account. For a pidfd whose target is not visible to the caller,
>PIDFD_GET_USER_NAMESPACE, PIDFD_GET_MNT_NAMESPACE and
>PIDFD_GET_NET_NAMESPACE fail with -EREMOTE, while setns() on the same
>pidfd with CLONE_NEWUSER | CLONE_NEWNS | CLONE_NEWNET succeeds.
>
>The pidfd_getfd() submission noted that setns() accepts such pidfds and
>left it alone because it requires CAP_SYS_ADMIN over the namespaces
>being joined [2]. That requirement is met without any capability in the
>caller's own user namespace when the target is in a user namespace
>that is owned by the caller's uid and is a child of the caller's user
>namespace: CLONE_NEWUSER is installed first and the remaining
>namespaces are checked against the new credentials.
>
>Apply the same rule to setns() and fail with -EREMOTE unless the target
>is visible in the caller's active pid namespace. Callers in ancestor pid
>namespaces are unaffected. As the check is done before the task lookup,
>a reaped target outside of the caller's hierarchy answers -EREMOTE
>instead of -ESRCH.
>
>I led this work and used an AI coding assistant as a tool, including for
>the patch and this changelog.
>
>The problem was reproduced in a QEMU guest on c912c0c963de, and the fix
>was tested there. Of the 39 pidfd, namespaces, pid_namespace and
>filesystems/empty_mntns selftests, 38 pass both with and without this
>change. clone3_empty_mntns_test fails the same subtest on both kernels.
>
>Link: https://lore.kernel.org/all/20260925-gewischt-auftrag-tierzucht-c153cb3f9f74@brauner/ [1]
>Link: https://lore.kernel.org/all/20261117152332.1221-1-arpe1618@gmail.com/ [2]
>Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
>Cc: stable@vger.kernel.org
>Signed-off-by: soovwv <soovwv@gmail.com>

real name, please, unless.. hmm there's like a new rule or something
allowing pseudonyms.

>---
>
>Notes:
>    -EREMOTE is a new error for setns(). The check is done before the task
>    lookup and before the ptrace access check.
>    
>    On whether this should rather follow procfs: in the test the caller has
>    its own procfs instance for its pid namespace, so /proc/<pid>/ns/ of the
>    target is not reachable for it either.
>    
>    A reproducer goes to the maintainers separately.
>
> kernel/nsproxy.c | 3 +++
> 1 file changed, 3 insertions(+)
>
>diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
>index 2dcf105..0c17b87 100644
>--- a/kernel/nsproxy.c
>+++ b/kernel/nsproxy.c
>@@ -410,6 +410,9 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
> 	struct nsproxy *nsp;
> 	struct task_struct *tsk;
> 
>+	if (!pid_in_current_pidns(pid))
>+		return -EREMOTE;
>+

we don't need this, NAK, 

setns() already does ptrace_may_access() right below
this, and joining still needs CAP_SYS_ADMIN over the
namespaces. A pidfd handed to you over SCM_RIGHTS or
SO_PASSPIDFD is meant to work when you cant see the pid
in your own pid namespace, thats half the point of it.

The userns case isnt a hole either. Namespace owned by
your uid, child of yours, just of course you have CAP_SYS_ADMIN
in it once CLONE_NEWUSER lands first. Thats simply how setns()
install order works, not no "bypass" crap..

pidfd_getfd() hands out fds from the target, the ioctls
hand out namespace fds, setns() moves you, with checks.
Different thing. This just adds a new -EREMOTE error,
turns -ESRCH into -EREMOTE for reaped targets, and
breaks cross pid namespace attach people pass pidfds
for, which in my opinion is simply unnecessary, sorry.

> 	/* Take a "snapshot" of the target task's namespaces. */
> 	rcu_read_lock();
> 	tsk = pid_task(pid, PIDTYPE_PID);
>

--- Thanks!
