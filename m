Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221168;
	b=WOUKS4skdzX9xHph89hlW/uOeLXfKkZWk+p77OHm7C5ejcds1wDTLnUnne/J843ILZZa
	 r7qU5F3afPczwy7CNutL5QBbuk+AMxFeCwSI0guk++WcZpxyxDP82kfqS6YRNfEFo3EsC
	 tjPBON7N+IKqTCdSoHGnE/H/c2z/ErPbgZkmvvfS02yj5twdNDwlNRIMGsMbkzOfi2PH7
	 A68zMqV8N6WU0h119BEHnkk6sn8qUlzl544CeVA1Ln92p7AfLNXeWApBLfOxGYP52J5KN
	 vPMNiS4AWZNx23Co/6CgmwF2PN3D4QOTvynS4yr0LOaOWgRfw5f1CKL9kQACAtjASow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221168;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MURwAp3mheMU2Bi3UF+8gTWSLR/8fuoP1O57uozXBsA=;
	b=ZC8ibTrDaq4oobJqfr4Y1NctIZDYXywfeP0VdSuj6vN87zCv9w6MZSULJRm6tUlYnCzr
	 dJxiBX6Ss7DrS3w2lcOTQfznkESQR7gytGmosYWRycj1CNCjJ3FzyGJcH8PxWvL3Ggszo
	 Sus07gJcScDyXWBmm+EpXVOkf3lP3LHDIOqrBm8PJBkOMdbBHWZbV1DTgtfFfSneVF75H
	 t29GmUFrxKKfG1xiNjJUImMbmEyy8A5YhaTxeiF/+93iRfgm9PmeHpzAn6CbqSoq3jzna
	 nQdCjKXBY9CrA+WfsUek3zROqP+4YlFyuIXUvdr8suYubiCyJGpxao3KNsb5jefRAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gfea/kuF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EF8606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gfea/kuF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E481F000C1;
	Wed,  2 Dec 2026 14:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221168;
	bh=MURwAp3mheMU2Bi3UF+8gTWSLR/8fuoP1O57uozXBsA=;
	h=Subject:To:Cc:From:Date;
	b=gfea/kuF2SM0U76RpNfCmdseVqfDxOlu5Wmem2m3QIpRixP14H6JBHxCJQrB3ChLk
	 gzafL8D5Xq6lwL0QiXgerw8QsfgUaYfC/ywqmpf3P9Ni6RamWT2ypBU9lSl89cXwyO
	 AX07t8q++uDURw1nsjkN+rbS9gQKrHPeUqe1siSA=
Subject: FAILED: patch "[PATCH] landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER" failed to apply to 7.3-stable tree
To: gnoack3000@gmail.com,me@dw1.io,mic@digikod.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:12:46 +0100
Message-ID: <2026120246-game-askew-4ecc@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 0ad8ea7fa7dc0f0d0e45f7ed4933d5433dac4291
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120246-game-askew-4ecc@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0ad8ea7fa7dc0f0d0e45f7ed4933d5433dac4291 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>
Date: Fri, 13 Nov 2026 21:23:23 +0100
Subject: [PATCH] landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In landlock_get_fs_access_mask(), only add the
LANDLOCK_ACCESS_FS_REFER right if any filesystem access rights are
handled at all.  This prevents us from accidentally treating
non-filesystem layers as if they handled LANDLOCK_ACCESS_FS_REFER.

landlock_get_fs_access_mask() is used when initializing the layer
masks for doing access right checks, so this bug meant that we
unintentionally denied "refer" (e.g., link, rename) operations in
layered cases, where the same operation would have been accepted if
only either one of the two layers had been enforced.  If the rulesets
individually allow an operation, the composition of these rulesets
should also allow it.

The bug only manifests as soon as one other layer handles filesystem
access rights.  Otherwise, Landlock filesystem path walk is guarded by
an early exit for the case that no filesystem-enforcing layer exists.

Reported-by: Dwi Siswanto <me@dw1.io>
Closes: https://github.com/landlock-lsm/linux/issues/67
Closes: https://github.com/landlock-lsm/go-landlock/issues/66
Fixes: fff69fb03dde ("landlock: Support network rules with TCP bind and connect")
Cc: stable@vger.kernel.org
Signed-off-by: Günther Noack <gnoack3000@gmail.com>
Link: https://patch.msgid.link/20261113-b4-landlock-refer-nonfs-layer-v3-1-02d7e42bcdfd@gmail.com
Signed-off-by: Mickaël Salaün <mic@digikod.net>

diff --git a/security/landlock/domain.h b/security/landlock/domain.h
index 935e18b12b3c..d9ebf4857fce 100644
--- a/security/landlock/domain.h
+++ b/security/landlock/domain.h
@@ -262,9 +262,16 @@ static inline access_mask_t
 landlock_get_fs_access_mask(const struct landlock_domain *const domain,
 			    const u16 layer_level)
 {
-	/* Handles all initially denied by default access rights. */
-	return domain->layers[layer_level].handled.fs |
-	       _LANDLOCK_ACCESS_FS_INITIALLY_DENIED;
+	access_mask_t handled = domain->layers[layer_level].handled.fs;
+
+	/*
+	 * Handles all initially denied by default access rights, but only for
+	 * layers handling filesystem accesses.
+	 */
+	if (handled)
+		handled |= _LANDLOCK_ACCESS_FS_INITIALLY_DENIED;
+
+	return handled;
 }
 
 static inline access_mask_t
diff --git a/security/landlock/errata/abi-4.h b/security/landlock/errata/abi-4.h
index fe11ec7d7ddf..9784ca645073 100644
--- a/security/landlock/errata/abi-4.h
+++ b/security/landlock/errata/abi-4.h
@@ -20,3 +20,24 @@
  * that rely on these protocols while using Landlock network restrictions.
  */
 LANDLOCK_ERRATUM(1)
+
+/**
+ * DOC: erratum_5
+ *
+ * Erratum 5: Denial of ``LANDLOCK_ACCESS_FS_REFER`` in layered domains
+ * ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+ *
+ * This fix addresses an issue where ``LANDLOCK_ACCESS_FS_REFER`` was implicitly
+ * handled in domain layers that handle no filesystem access rights.
+ *
+ * With this fix, a reparenting operation is allowed in a layered Landlock
+ * domain if and only if each layer, enforced on its own, would allow it.
+ *
+ * Impact:
+ *
+ * In kernels without this fix, if a domain combined a layer that handles
+ * filesystem access rights with a layer that doesn't, the resulting layered
+ * domain would deny all ``LANDLOCK_ACCESS_FS_REFER`` operations, even when the
+ * filesystem layer granted these operations with a rule.
+ */
+LANDLOCK_ERRATUM(5)

