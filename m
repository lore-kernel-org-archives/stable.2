Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394450;
	b=mLn9XzQ2D30DuEgEKVGnPCDl8uJbvkvhED6yenUZk41CUBPnuN1K3Fyt09V64wfHS0yB
	 6w0zV7oBo+rGAwqMiQ1JaykekWl5vTP7HypWtd3PQlcEPQAkSAGdc3Mza27lAc2w3DqVw
	 dkSl7l+jNMPnxf2u5PmMpZAGd6NCATplQ/U56jEEqTDhmSBZanHDpwQXYwxO80MhYgxGM
	 PMCsLMvEElWYH5WcRbRubfiVDEJHVRcw2au35+2uZ89TUuyV6HsP8/YOZKWwiwTM0cEvZ
	 V6yrHBK+Z//vtQexYZzRJMnmEvdtAJys/R+UgXPXYa0xXkQQzTzVJ4yCF/yI3ns1E2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
	b=mtzrYCzo76WXr9oLXJUy4fi7fFtxIkLV8K2yI/icmGg2kBQ8V1Ebh9NnAyLnglB8zqmE
	 KHYtXEF7+j6CEIn5W3PzJ1KrebfJgVppGnUB6R/nypE968u4qK4rtOg47Gc6UIDi84jAA
	 mSA+0DWUbLleZg7pWnDB12epqkO3UZhUqIIaIWSR7wcznBzuEB7Gjx+Jsa5SjUIDN3v1p
	 KysWYAQ0eBR5REVsyan+xRPqOKCCAlpDK8CCeNnliQHSJp4atNf9AfXQ1Os80DLAU7cyG
	 4Hk84SQqhXBuJvuUR7lRD7Fc+gUKO44WfZgitZCB0Aj3HAKgXNAU0iX7JKHZj6TZG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcHqWhOZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89AE606A33B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 14:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89AE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcHqWhOZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so7767765e9.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 06:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394448; x=1796999248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
        b=PcHqWhOZMGCc7FyeQ71PRl92EIZ4zgqMXRmqBYJ9Ek3co80lJcDVDtrxBH8Rniflf+
         nIVb6UxYGex8fV2AkP33oZElW9WHZw/I0nAgKM5H0yEQ4zXQbIAFAEGs0bp98uzhL8vn
         LyRAY2wAQR6ru5nMZE7TZekA9dPxo/TV9FNjryIPg+sT+pdrPHZLep1g75Ms/+7t/sLd
         jjVt9Vvr+4I0/Cd2B+BRfWoBegkmzpabCx7fTFZzMc3znzI6J5bSN35ixjZPKBWCJpR+
         M0aX9Z1kzXMWsX/gtoAhQLpIqXOQpyHTbTwPbjMgpHLSFJ1ihUWeCgE4PHX7DsjVyd7k
         z9GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394448; x=1796999248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kHelPlkCpQdz9cmXZ9l301MOAvEIDqUpL0llBWHcF8U=;
        b=Lne4q9sgJ9yGGExuJY3KyXfL7JsDG09ZnUD2l7OXgnphCLyWMdjHppLoXkvHvBfoz9
         UY04pE63OzSMPKmWAV4478vNwVgkhuRfKM+35UzubcuRXhvorSBYcjxbeFKQoNKuB/Nd
         yinrJmSyPvJ2/GG2nCud1plmTpsUzojS9HQdV7xfsBHWteHeZKu+f27y1ruDm/3d1uW5
         wOaJZQE0QRlLyhQh/Gtho47Yc67ehe6ld5GqcFt+uvyN6puL+NNvRLCd4LKOClsWDL2w
         KQsnw5FTW0DUXRZQWj4P/DPD449tbEf6PPICFjAoR91RKp78UnLJ/TPETZVbLd79tdGQ
         WFNw==
X-Forwarded-Encrypted: i=1; AL+hErFjEXFTnDbHkVFY98UE2sUGoKsKBZYjYGJpfuGjcNJHE2lERO0G5gqKpkDFfpDJW6cPL2sMq6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qgXl+cTapmQIaIPV8wj5zdHoB24t9SZ/hdVH4hC0PGF8MrUw+
	6YCrQtysPUkdFVH4p1dbyaKTavZ1ex8e8lasrUSSmpLf6hXuZph624yH
X-Gm-Gg: AZFdTZc4diIGJsFNO+cJkEGE1rCg3oWHx3BdgzZO3jL45xbQr5DhHL/WD7RYl8zv1ih
	SCD9qpBcPSsj9DyeIWoENhqD5iIV8vyDs6LspdFh3d7yF35GGt+AaEkPmNTR/YK3Y2y9OxZ3Nif
	M8KGdTe6jwSYYaBb88X1KJ08dJSk+HCSlJTL81ol/ew+GxJ2f361R0OoWPvN+F2N6sudrr2x2h0
	QsEgDmZgEkeouZP9AmQK20puYBKGrut4+bY3VdpABOSFO1OBVGQb/SQ/5CyBH5CP4G4Cig16ykT
	mnOzZR1pQpTxXsq1LfEXAWCkoyfqacJEMh0IhefpEbUc3kDirAv1kALyXvy7v5SI0hRijjDzwrN
	VUXwdgH8ORyJh5YqApx/x1qVdpM/FBFNCMaqB/4rqKzOWA6VFa6b8P2uaTaaxQlYnuaxuo6xiwI
	Skfdp11mgvIEQfVrUX5Qz2uXydfL5rY1KzcowjVIp7sttJWhwuYMh3BIq2Hgk9rpIgqL9t9Cbnn
	FTOuGfk5xCYT3k/VfYj001ynrHILiNsQbhtjj370Yq0uL7q00SfXU6qs8862pop1VwiGGle6EVh
	oUId1wvrHt3D3rHufQM2sW8S0CHtsv1BFAkX1dztuCEsDBtS723Dq1D/Y5FL/zW4
X-Received: by 2002:a05:600c:a4d:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bbeb8c92b2mr43670755e9.24.1796394447788;
        Fri, 04 Dec 2026 06:27:27 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm45487935e9.4.2026.12.04.06.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:27 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id 969A1DC0535; Fri, 04 Dec 2026 15:27:26 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 3/4] NLM/NFSD: Fix lock notifications for async-capable filesystems
Date: Fri,  4 Dec 2026 15:20:31 +0100
Message-ID: <20261204142703.1100372-4-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 7e64c5bc497cf17872b38003307f320e8f077880 upstream.

Instead of checking just the exportfs flag, use the new
locks_can_async_lock() helper which allows NLM and NFSD to once again
support lock notifications for all filesystems which use posix_lock_file().

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/865c40da44af67939e8eb560d17a26c9c50f23e0.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/lockd/svclock.c  |  7 +++----
 fs/nfsd/nfs4state.c | 19 ++++---------------
 2 files changed, 7 insertions(+), 19 deletions(-)

diff --git a/fs/lockd/svclock.c b/fs/lockd/svclock.c
index ab5e9ba9015b..73204014d2c7 100644
--- a/fs/lockd/svclock.c
+++ b/fs/lockd/svclock.c
@@ -30,7 +30,6 @@
 #include <linux/sunrpc/svc_xprt.h>
 #include <linux/lockd/nlm.h>
 #include <linux/lockd/lockd.h>
-#include <linux/exportfs.h>
 
 #define NLMDBG_FACILITY		NLMDBG_SVCLOCK
 
@@ -481,7 +480,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 	    struct nlm_host *host, struct nlm_lock *lock, int wait,
 	    struct nlm_cookie *cookie, int reclaim)
 {
-	struct inode		*inode = nlmsvc_file_inode(file);
+	struct inode		*inode __maybe_unused = nlmsvc_file_inode(file);
 	struct nlm_block	*block = NULL;
 	int			error;
 	int			mode;
@@ -496,7 +495,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 				(long long)lock->fl.fl_end,
 				wait);
 
-	if (!exportfs_lock_op_is_async(inode->i_sb->s_export_op)) {
+	if (!locks_can_async_lock(nlmsvc_file_file(file)->f_op)) {
 		async_block = wait;
 		wait = 0;
 	}
@@ -550,7 +549,7 @@ nlmsvc_lock(struct svc_rqst *rqstp, struct nlm_file *file,
 	 * requests on the underlaying ->lock() implementation but
 	 * only one nlm_block to being granted by lm_grant().
 	 */
-	if (exportfs_lock_op_is_async(inode->i_sb->s_export_op) &&
+	if (locks_can_async_lock(nlmsvc_file_file(file)->f_op) &&
 	    !list_empty(&block->b_list)) {
 		spin_unlock(&nlm_blocked_lock);
 		ret = nlm_lck_blocked;
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 061ce98eb414..6487d9706de0 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8369,9 +8369,6 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	fp = lock_stp->st_stid.sc_file;
 	switch (lock->lk_type) {
 		case NFS4_READW_LT:
-			if (nfsd4_has_session(cstate) ||
-			    exportfs_lock_op_is_async(sb->s_export_op))
-				flags |= FL_SLEEP;
 			fallthrough;
 		case NFS4_READ_LT:
 			spin_lock(&fp->fi_lock);
@@ -8382,9 +8379,6 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 			type = F_RDLCK;
 			break;
 		case NFS4_WRITEW_LT:
-			if (nfsd4_has_session(cstate) ||
-			    exportfs_lock_op_is_async(sb->s_export_op))
-				flags |= FL_SLEEP;
 			fallthrough;
 		case NFS4_WRITE_LT:
 			spin_lock(&fp->fi_lock);
@@ -8404,15 +8398,10 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
-	/*
-	 * Most filesystems with their own ->lock operations will block
-	 * the nfsd thread waiting to acquire the lock.  That leads to
-	 * deadlocks (we don't want every nfsd thread tied up waiting
-	 * for file locks), so don't attempt blocking lock notifications
-	 * on those filesystems:
-	 */
-	if (!exportfs_lock_op_is_async(sb->s_export_op))
-		flags &= ~FL_SLEEP;
+	if (lock->lk_type & (NFS4_READW_LT | NFS4_WRITEW_LT) &&
+		nfsd4_has_session(cstate) &&
+		locks_can_async_lock(nf->nf_file->f_op))
+			flags |= FL_SLEEP;
 
 	nbl = find_or_allocate_block(lock_sop, &fp->fi_fhandle, nn);
 	if (!nbl) {
-- 
2.55.0

