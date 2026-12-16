Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391508;
	b=e2o0ARW+bA/ciArmlteC2fio3NGblKtxZYN6BHVYRdCajcpw/IDft3smFYparMemYjEX
	 NkW2iDadadID8xibZUXiy9QjbV39HA3eXiK3gSV6k8dasVcp5j+wID2uomkVo7QyNyY1m
	 buqoZc/07flcWDrOqKYxiSDsfaa/19hTLQX/s3EAeoQzQHLgY/4QxRUxpsCxYi8HM8ZSx
	 wgpGFf4xqiqywreZlDsrXG2lFHDzCv4ZuB5KKNSuQyW6hsnst9voFC0JW7ZHYEoVAJHTm
	 jv1Y5USaLU9YtOh7r5cCgA0c0TW5cfdBzEvjB9o5+hNSV5HzA8Kh5nTZ+bZcdx/HWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UfuD4Vz3rPhoe4tvq7tdf0ITM8SUJ0BV++UbSbAnGJ4=;
	b=Mwt+K9PxGQpao0b6NXF0277NuJeJuK+flsGjIsWQSqrui95EBKYtw0v9NKMgiokbkM7V
	 +kMkV5YKrMv6ADMZXwSVMHlOptNAs9VvNe9Bylwe9OdVPCj6sFy5ePw6yCN5YnQChGCx2
	 OQYKU5PSFdZi4gFrgqUr5o/UPRPB4f/H1cuyW2DS3p03pXcCQzvuxB1TpWlMtbX9u7rOY
	 khDtBP/BghgPrcqnKIM14+30hKVoJaew5ouB8zZwQCkFo507kIT9Ahu1bBh3exJf+fBuA
	 cJ0BSZWBeyyXtLwCZbErRzKDnuH43KYoE6zgGyX1ZBsdpKByRA3vcQEFB1XponOKjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBvLUPjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11BA606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBvLUPjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129881F00936;
	Wed, 16 Dec 2026 03:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391507;
	bh=UfuD4Vz3rPhoe4tvq7tdf0ITM8SUJ0BV++UbSbAnGJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZBvLUPjZHt2eUXu67jIRlv029vU15ajmcLFDzgH+s2nDN1afK13pRZq6c3osQU+VI
	 YPCT55C5fVbj3PlYxhie+7aIjLuuOpIJzTPD59GztrE4YIhj03T6RfCrphHh3Z20lX
	 txuzyO5Sc+jZNEw8MSKeqcf4wgPDFljrhP3dU+zbgOL3HdV0UW3LJcSgctePaAhfIv
	 E5MHF202aRwjTvHsv7yeDXRNSlcZ6y8XB6m/g2SCo9EnwKS08dx4oMc0diiQ0Uw4Na
	 33YMc4VzrBbmj9IHrOL/yZl99WBu0V6q3YOzp9r6vf6QhoGT9iKG05j7qfuBKmJljC
	 0gE5SkDgJLwlg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Jeff Vander Stoep <jeffv@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] lsm: Preserve full ioctl commands in audit records
Date: Tue, 15 Dec 2026 22:25:04 -0500
Message-ID: <20261216032453.1782549-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121539-mullets-drainable-0882@gregkh>
References: <2026121539-mullets-drainable-0882@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mickaël Salaün <mic@digikod.net>

[ Upstream commit eb221044db2d687be7253cd203df4ee648232c3b ]

Ioctl commands are unsigned int values, with their encoded direction and
size in the upper 16 bits.  However, struct lsm_ioctlop_audit keeps only
a u16, and the common audit formatter uses %hx.  This logs 0xc00ffeee as
0xfeee and makes distinct commands with matching low 16 bits
indistinguishable.

Change cmd to unsigned int and use %x.  Pass the full command through
ioctl_has_perm() as well.  Its driver and xperm values remain u8 values
derived from the same low 16 bits, so SELinux enforcement does not
change.  Commands that fit in 16 bits keep the same audit text.

Cc: Jeff Vander Stoep <jeffv@google.com>
Cc: Paul Moore <paul@paul-moore.com>
Fixes: 671a2781ff01 ("security: add ioctl specific auditing to lsm_audit")
Signed-off-by: Mickaël Salaün <mic@digikod.net>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Stable-dep-of: cd045136b894 ("lsm: don't call d_path() when current->fs is NULL")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/lsm_audit.h | 2 +-
 security/lsm_audit.c      | 2 +-
 security/selinux/hooks.c  | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/lsm_audit.h b/include/linux/lsm_audit.h
index 584db296e43b2..fc68ca94f05a0 100644
--- a/include/linux/lsm_audit.h
+++ b/include/linux/lsm_audit.h
@@ -44,7 +44,7 @@ struct lsm_network_audit {
 
 struct lsm_ioctlop_audit {
 	struct path path;
-	u16 cmd;
+	unsigned int cmd;
 };
 
 struct lsm_ibpkey_audit {
diff --git a/security/lsm_audit.c b/security/lsm_audit.c
index 737f5a263a8f7..a7891a75d0aab 100644
--- a/security/lsm_audit.c
+++ b/security/lsm_audit.c
@@ -231,7 +231,7 @@ void audit_log_lsm_data(struct audit_buffer *ab,
 			audit_log_format(ab, " ino=%llu", inode->i_ino);
 		}
 
-		audit_log_format(ab, " ioctlcmd=0x%hx", a->u.op->cmd);
+		audit_log_format(ab, " ioctlcmd=0x%x", a->u.op->cmd);
 		break;
 	}
 	case LSM_AUDIT_DATA_DENTRY: {
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index b0ca5d560250d..5dbc9bfbbbb61 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -3931,7 +3931,7 @@ static void selinux_backing_file_free(struct file *backing_file)
  * operation to an inode.
  */
 static int ioctl_has_perm(const struct cred *cred, struct file *file,
-		u32 requested, u16 cmd)
+		u32 requested, unsigned int cmd)
 {
 	struct common_audit_data ad;
 	struct file_security_struct *fsec = selinux_file(file);
@@ -4002,14 +4002,14 @@ static int selinux_file_ioctl(struct file *file, unsigned int cmd,
 	case FIOCLEX:
 	case FIONCLEX:
 		if (!selinux_policycap_ioctl_skip_cloexec())
-			error = ioctl_has_perm(cred, file, FILE__IOCTL, (u16) cmd);
+			error = ioctl_has_perm(cred, file, FILE__IOCTL, cmd);
 		break;
 
 	/* default case assumes that the command will go
 	 * to the file's ioctl() function.
 	 */
 	default:
-		error = ioctl_has_perm(cred, file, FILE__IOCTL, (u16) cmd);
+		error = ioctl_has_perm(cred, file, FILE__IOCTL, cmd);
 	}
 	return error;
 }
-- 
2.53.0

