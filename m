Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951205;
	b=He54PjxkIReRbRraDTH8aanPG6GzmtV2LTvZklvhAgJFzeovJAvriYvf6BbG3fWcUt7h
	 9rhhU7PvD0a7t8P5kV3iDCVduEmzMeFZINUdxSAHCq/WjTrTL/7pHeV/ame0jsy4VTNE9
	 LOjhsewcsDmcD41e08d7rJdrKaDCAck5VdxegPfVKK37lhPzGXO4ahAltxPENZIFBEPLj
	 K7vMm6eodCU6+2+HRbLgIDgGaExT6nbMUIokpofT+d9YZ1vL63mDLC0GkUBTtH9f3z6ip
	 2tCilA7Bz5PX4Mv7PtZXzSk86eJWQeY58TISe5MfFZsUBosSahKdg2Fs+20CD/vTGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NjEoBeloeO7qgk/gtYIgYF/bNzt9ReDHx8QvcoSTuJU=;
	b=P/H50OuzxuulreX8aAoqCuDzX+6cwVvPnVEC8RYKqnle4m24ECCNOIgFfsiD6Ljs7q8i
	 qKmAYYVPXlMGXydHI20rptZZSNffILV/NsCf7IMnLitAhqesXEZpt5FaOgs+hVshJSzRV
	 vUUWd8aytmKHm6NwcnDiWp8LUGqd1BurLsD5+LEiNx7s/hqyL5ofGogpEL3DUgr4l0Mjv
	 MmzZUKpbyzoVnFSI/INAcwC5HxNwcpyJ0++Km1SmpO/XDWsT1VzHJjNlEVPdvTh7bp8Bw
	 eUM003ocUjz1prTwe72uhFmnNwpinrSBSmEZhdzMFhoKdH+C5qqmSl8+gaOBgZB0HRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGaVCKTQ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6AB606A685
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6AB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGaVCKTQ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1605521eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951204; x=1798556004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NjEoBeloeO7qgk/gtYIgYF/bNzt9ReDHx8QvcoSTuJU=;
        b=dGaVCKTQ5uOZ5/2hdmlF6lcCqZjemEezBnYLWPzMW4sj1w75HxiiHlx+xwXENMADi9
         Bbd9kjdVj7N+h0HSgMtq8V6dIYEsRe2jZa5nnpsW5pc+D/0ZYK26NHnkzdgVyNz18vjY
         W2mHAVYoFgYShj7bcCx6j+5CGN1cyrNSpSDL/sSfO1l0Xya74fXsiJ4WLlyLZO1YJMVo
         MXqBV4GW33BvM9fECA/20vThMeH7msRc/xRv1cxC/a3DozBuv+TUEjM009lQz2d+XGXb
         67D89LltzimSPmTdFBRaktfcdF+VxFPBqLX1ADEfyTtONcV1EHBkZK8neutCdabKMXHD
         1ebQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951204; x=1798556004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjEoBeloeO7qgk/gtYIgYF/bNzt9ReDHx8QvcoSTuJU=;
        b=sCxuAE0XlbA4ISzCZzmgK/AKFh+5ttosbRkf3L4GHVJObOvaW6f7fZHHD/qpf5pV4p
         zQDj7rfO7AlDgqozhtEnzPHWJOPSR9HhPZdl8f/RPUlv3OJx/w7HjS48usQceyq6F10N
         TmJR18HYoan9Rco2k7v7On5K3eeE2xTOfObGye7LrFSuz41IdYmAK8KmQx2iq+JXkZR5
         t+2Do94mrEzGQiJ0/NiNtuPucFF0ep2U5oFkrWAHHkbMZLCBXNay1lPEGQ0P4ggOk+YH
         7a8TTGDp7/kTBGzXYbtWYGbSNV5qXqfjE1MQvpy+Rv1m+uaw/F5LRGPW7UMJaLjzW23Y
         vCbw==
X-Forwarded-Encrypted: i=1; AL+hErE7jzKTAYYeqRIKU78eEdzG1LLJ+EjsYyKSrMflKKHn6dGLaaNGfRpWjbzwuMtWs5ahHGB+43k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9yh0h/EPz05lIVjsVSCb5qbS9WbHoZeOjvj8s/690lw8JL6+I
	TJdC9ocOCygABsL4fT2f9T9NnRVU0DY4ZQmtUXvUcaBUKxjMGPRq/o9m
X-Gm-Gg: AZFdTZeQ3kjXbOQv2DMb6JrL5eq360B1iotc9pV8ErmDuOh6rl4TrfUIpWTWhrUDD0D
	8d+eq/rG9iyPtAGjtWmN4e3vdzoZ1DbUFRS6A8O1f8lJGaZRHdSN8fIxuJSxTEWCZi2/dbqoAT/
	c31I/2CfqXsyeU8KKEh4za/06x6oHguK65/OippqxLH83fza+BF6r4ncnp7wJzz+R8oKPi/mLTG
	24l549Y3i0vykH31jk9dn7xr0mPcTNq1UFY0Ouy0jWTRs8V8SjRTM10mwCQMEtWjrwPH+VwdMw4
	GBSkC7y79ehgJJnTgoCrPgeUMSOe5aLdtsKS4j5+LCEGItgbJugcZB382hVzG9p6/aJ+Ef+cT+D
	2JBDGLe4pI6c6zjvPtjpBgRC4gfHJadB0BUfe/6Hswae8akt/ltxN1VlUaWsL4gBJuMeh95w9tX
	3MN0AcLO7y2vJBbm2qAcZZCcaEpqiiVn3WMQ/xI1k9r2oWo86ieXuVqAlaPQP+naW3QNdGz+K0/
	AqKO10YtwxpS2tc4Ghi2HDFIkQENOkzTQ8NWv4jCppF/nAMmREyXh7EWtgbD55BumYS+SdnJetp
	JDqODAkYeJ1DIqZT+06Oylx6PDVrBJhkfJiQhcqzWRri6hZyo1ZuIGnzOCBK7ICKBY6mMov5LRy
	jSxEj8PIU8wwRGPqk6ohX3A2Muc08x+9BiE0Sx9DiuA6A
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr2885136eec.27.1797951203794;
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm33932584eec.27.2026.12.22.06.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
From: soovwv <soovwv@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	soovwv <soovwv@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
Date: Tue, 22 Dec 2026 23:53:12 +0900
Message-ID: <20261222145312.54636-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

pidfds can cross pid namespace boundaries: a task can obtain one for a
process outside of its own pid namespace hierarchy through SO_PASSPIDFD
or SO_PEERPIDFD, via SCM_RIGHTS, or through file descriptor
inheritance.

Commit ee8323fdc827 ("pidfd: restrict task access ioctls to the caller's
pid namespace") made the pidfs namespace ioctls fail with -EREMOTE
unless the target is visible in the caller's active pid namespace, and
commit 0a5864ad213c ("pidfd: restrict pidfd_getfd() to the caller's pid
namespace") did the same for pidfd_getfd(), following the rule that
operations which hand out resources of the target require this [1].

setns() with a pidfd attaches the caller to the target's namespaces.
validate_nsset() only performs the ptrace access check, which does not
take the pid namespace relationship between the caller and the target
into account. For a pidfd whose target is not visible to the caller,
PIDFD_GET_USER_NAMESPACE, PIDFD_GET_MNT_NAMESPACE and
PIDFD_GET_NET_NAMESPACE fail with -EREMOTE, while setns() on the same
pidfd with CLONE_NEWUSER | CLONE_NEWNS | CLONE_NEWNET succeeds.

The pidfd_getfd() submission noted that setns() accepts such pidfds and
left it alone because it requires CAP_SYS_ADMIN over the namespaces
being joined [2]. That requirement is met without any capability in the
caller's own user namespace when the target is in a user namespace
that is owned by the caller's uid and is a child of the caller's user
namespace: CLONE_NEWUSER is installed first and the remaining
namespaces are checked against the new credentials.

Apply the same rule to setns() and fail with -EREMOTE unless the target
is visible in the caller's active pid namespace. Callers in ancestor pid
namespaces are unaffected. As the check is done before the task lookup,
a reaped target outside of the caller's hierarchy answers -EREMOTE
instead of -ESRCH.

I led this work and used an AI coding assistant as a tool, including for
the patch and this changelog.

The problem was reproduced in a QEMU guest on c912c0c963de, and the fix
was tested there. Of the 39 pidfd, namespaces, pid_namespace and
filesystems/empty_mntns selftests, 38 pass both with and without this
change. clone3_empty_mntns_test fails the same subtest on both kernels.

Link: https://lore.kernel.org/all/20260925-gewischt-auftrag-tierzucht-c153cb3f9f74@brauner/ [1]
Link: https://lore.kernel.org/all/20261117152332.1221-1-arpe1618@gmail.com/ [2]
Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
Cc: stable@vger.kernel.org
Signed-off-by: soovwv <soovwv@gmail.com>
---

Notes:
    -EREMOTE is a new error for setns(). The check is done before the task
    lookup and before the ptrace access check.
    
    On whether this should rather follow procfs: in the test the caller has
    its own procfs instance for its pid namespace, so /proc/<pid>/ns/ of the
    target is not reachable for it either.
    
    A reproducer goes to the maintainers separately.

 kernel/nsproxy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105..0c17b87 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -410,6 +410,9 @@ static int validate_nsset(struct nsset *nsset, struct pid *pid)
 	struct nsproxy *nsp;
 	struct task_struct *tsk;
 
+	if (!pid_in_current_pidns(pid))
+		return -EREMOTE;
+
 	/* Take a "snapshot" of the target task's namespaces. */
 	rcu_read_lock();
 	tsk = pid_task(pid, PIDTYPE_PID);
-- 
2.55.0.windows.2

