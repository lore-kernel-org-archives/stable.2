Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227194;
	b=WrIOJ+k0KhvrFCSJt3weo42DtETmiJ5Gm4yDAosx/2OsaiCfJwwlKcCcmFqRvm1KA1M4
	 aPgPwhz9WSxBbeJ+iHAjSqkWqS9brG6yMF6mgrbZMtMG/0jcGffGomOYRlA+QT8RYVcT2
	 y1jkQeKeZdPtRFOeKBEBJdOqo77VTFfuj3lxRlGJwprl2mRo9+lRprY42ByPSofI/dJ75
	 2SkAZnE51NR2YMKeYZbC/3x6mA4E60uhXJ0f9r1cZj8t9VqzmhwPNeWsRQBF1kcyyT8Ms
	 XCPOkIrNNaSQAJhHDprRjYzjCqEQ6R7usTF1q2QuBGt7rSNaUkEcSCe0WkvbUPS2Fgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eKgadd+KOSFSj6gyaj4xA+6ZTlm6gVF/HD8N/xwRdec=;
	b=rsCgaOKw6gzfWBjoTx1pV5/2gbdXV8ks51EeQBuTTG0GOJrFTaeNASIfB5qhBuvT3JTz
	 qX2iMcbmcFe8lz57Z7k2Ctw0dukaKTJyhIx6yqk8m8PDmyOCma2u4PrJg/GCNmPbF22Kc
	 sOmk6hpTCsKYIXtsox0TtwteLn2WhMyLr5IziO9yo2rYoG/nn8Jw5MBAesT46qA7kOkhM
	 s25dNaEl5fMDhLUmve6NMTTEWr+ZjUNyVR+C2tiztVv4jJb7Ilf8vGnKABtRaoik0fwUg
	 J0el+T3PvLsK2C/Eua1Jh1Hi31OGCH8WqAWt378IbKRKiKuzWBNSahsWGdDSsZqMfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBs6WrrS;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FDF606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBs6WrrS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so5128746eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 11:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227193; x=1798831993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKgadd+KOSFSj6gyaj4xA+6ZTlm6gVF/HD8N/xwRdec=;
        b=gBs6WrrSkit/gW6voNtmVehpIwA0F59JdVYhHDUdz4EEJ9T7LfNtozdAxARv89etwY
         vu3RQUiJ/PpGl9ZT8Bg4GaTAzfKFdlxA7nKHXOsL+LVv11XaszNHkpUjLoJpkUgVxyUP
         aFqDEysOkDWfqBFxw0qnhRVw3N0d2fbkfScIah2Cn2UuMGVfdG3u/Q53Ieo3QAR7bnRI
         K0Re9mOTSNNrInvDvKS8040mOyUW+OIi4dlRvnrKYAVpR1rE+Y5wcv1c7nV11oy1dDan
         o+4njV8vFIoMP8HxqH4SzwVPGoR2UWftqY7m4PAaJj4FaJ79hvK73k8l/fWEb/zji0+c
         SAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227193; x=1798831993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKgadd+KOSFSj6gyaj4xA+6ZTlm6gVF/HD8N/xwRdec=;
        b=zkPt9w08onag/gI90/qF2YvU8foUKQTyxopuAPGrgPwacwDwkIcnLx89KhMmxPWl2I
         iADE1MkZiopvOHuSeS/4TNIOg4zW1aN0D+Tlreg3TFaht1MTw0SLxoJX6OrKQFeue8hc
         KVSSMJD3r5n6R79HTUjIYznr/mGKeQIqFlygT4lw6BfeKuCpeY6HfAIVmlMRm6/HXoFE
         VIVyciyXlzIpYuAXiuQC/jE8wOcURnbCWI0iy/suaoddQUUF1G/2OztKyd2GMwqPujzR
         sAVmaH1Ail4RJ4PIez2w/YhdDJXri9vla3MgwdvSNDhc9+/I7qtlpnZyCtzK5pPq74I9
         jiPw==
X-Forwarded-Encrypted: i=1; AL+hErHuWBGLlQFIId9M8n9Pino58wKLqNzVUBp1be5OfD0K7B+AEvcIh8T0A/a0Wl7TPmzgc3s40jE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrOL6Wx8xnmPWoGY4WwYUy9p0fMOLrH/Jrcpvt9nWjWBRtfbri
	7Dodt4rU4XYgkiVpMXblXAa+cB8w4fTKOI2Ym6QKFqm/xTgWcrM7ErE=
X-Gm-Gg: AZFdTZfdiUrR2FV5C3PzwwLbwdACTjF+VjDyTZKG45rPVNXYT1rexmC+h87RxY5JUR2
	89SSKlOsNoxOvIN4DhvG+Xr8i4w2UDsQMNWat8ENPI3nDd1ro0YVC7s1eL96ZaHo3snOjG5mau/
	Xr4cwIKPRm/lKvkaSQkH6oLV/lRzkG/1y3UIAf0eV/sMYRZOGwjrpZgAGqcUvvnBE2Bk2g2IpxP
	hD+mSKr+hlqaX3C1z3kGhG3zjqth1y4PBj01cu1N550PUGzglY7yan50W03UAC3EeV6RFLtgsVa
	5ell38YPAjmML/lnxoix1E93t7oF/ho3p01TqTWE7ETT7Sm50XQv4w0OZzcoj7huAqs2axSrAV7
	rB1RnpzoPjnLu/TiI85PH78haT/NBK1I/6HHp1/iQU0b9KD+1JR+ZVXQ+Ghn7a4Ye6bHkjcw1/k
	hrVrglFWCdo0VNuMIcFro6awLthFc3AZNE01yW8dU4n7sJRG+FJnShrcNnYxdmsjcCzE/2OCslN
	liYEakYqZpvNKbsX3aE1NHD2SQ/hrpOKBtg1fF7Ye2dbvU6j7ZWWwMhoR2TItxz90b8SWxp/rlw
	5CiMXznXSnUc07uDa+IJaoRIO+4ZTDh/WQ7dh+zMSkQZj6g4jYUzUPRF6zvJRMEVtKS6m1AWIAW
	vREJLr3j1DRiM
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr18630587eec.26.1798227193462;
        Fri, 25 Dec 2026 11:33:13 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15075082eec.11.2026.12.25.11.33.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:12 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] apparmor: fix use-after-free in find_attach() after the xattr check
Date: Sat, 26 Dec 2026 04:33:07 +0900
Message-ID: <20261225193307.970107-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When a profile has xattr conditions, find_attach() takes a reference on
that profile, drops the RCU read lock and calls aa_xattrs_match(), which
can sleep. It then retakes the lock and, if ns->revision did not change,
continues the walk from profile->base.list.next.

An unchanged revision does not mean that the list position is still good:

 - ns_rmdir_op() removes a namespace and all its profiles without
   changing ns->revision.

 - aa_remove_profiles() and aa_replace_profiles() change ns->revision
   before they modify the lists. A walk that reads the revision after
   that point and sleeps while the lists are modified sees no change.

The reference keeps the current profile alive, but not the next one. When
the namespace goes away, the walk reads a freed profile. When a child
profile is inherited, __replace_profile() moves it to the list of the new
parent, so the walk continues on that list, does not find the head it
started from and uses the new parent's list head as a profile.

root removes a policy namespace with rmdir while a uid 1000 task in that
namespace executes a file on a FUSE mount, and the FUSE server delays the
getxattr reply by 2 seconds:

  BUG: KASAN: slab-use-after-free in find_attach+0xebd/0x1490
  Read of size 8 at addr ffff8881041e0538 by task exploit/78
  Call Trace:
   find_attach+0xebd/0x1490
   profile_transition+0x3c5/0x1970
   apparmor_bprm_creds_for_exec+0x11ed/0x21b0
   security_bprm_creds_for_exec+0x2d/0x40
   bprm_execve+0x3ce/0x1360
  Last potentially related work creation:
   call_rcu+0xd/0x10
   aa_label_kref+0x97/0xd0
   __remove_profile+0x4cd/0x680
   __aa_profile_list_release+0x77/0xc0
   destroy_ns.part.0+0x5b/0x410
   __aa_remove_ns+0xe4/0x1b0
   ns_rmdir_op+0x43f/0x830

After retaking the RCU read lock, check that the profile can still be
reached from the list head, and restart the walk if it cannot. If it can,
its next pointer is safe to follow for the rest of the RCU read section.

Found with an LLM-assisted code audit.

Fixes: 8c62ed27a12c ("apparmor: fix aa_xattrs_match() may sleep while holding a RCU lock")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
Tested in QEMU on 19ccdec18fd3 with KASAN: namespace rmdir,
namespace removal through .remove, and profile replacement that inherits a
child profile all crash without this patch and are quiet with it. The last
two need the revision to be read while the removal or replacement is
running. The policy had 402 and 41 top-level profiles to make that window
longer. No delay was added to the kernel. Replacing a profile in a loop
for 5 seconds while three tasks execute the matching file is quiet too,
and profiles with xattr conditions still attach only when the value
matches.

The crashes also happen with "apparmor: hold candidate profile reference
during attachment lookup" applied. That patch fixes a different problem.
This one applies with or without it.

 security/apparmor/domain.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/domain.c b/security/apparmor/domain.c
index af9e843..76f32ac 100644
--- a/security/apparmor/domain.c
+++ b/security/apparmor/domain.c
@@ -374,6 +374,32 @@ out:
 	return ret;
 }
 
+/**
+ * on_profile_list - check that a profile is still reachable from a list head
+ * @profile: profile to look for  (NOT NULL)
+ * @head: profile list to walk  (NOT NULL)
+ *
+ * After sleeping, a list position is only good if it can be reached from
+ * @head again: @profile may have been removed, or moved to another list by
+ * __replace_profile().
+ *
+ * Requires: rcu_read_lock held, and kept held while continuing from @profile
+ *
+ * Returns: true if @profile is on @head
+ */
+static bool on_profile_list(const struct aa_profile *profile,
+			    struct list_head *head)
+{
+	struct aa_profile *pos;
+
+	list_for_each_entry_rcu(pos, head, base.list) {
+		if (pos == profile)
+			return true;
+	}
+
+	return false;
+}
+
 /**
  * find_attach - do attachment search for unconfined processes
  * @path: path of file in question (NOT NULL)
@@ -441,6 +467,7 @@ restart:
 
 				if (attach->xattr_count) {
 					long rev = READ_ONCE(ns->revision);
+					bool on_list;
 
 					if (!aa_get_profile_not0(profile))
 						goto restart;
@@ -448,8 +475,9 @@ restart:
 					ret = aa_xattrs_match(path, profile,
 							      state);
 					rcu_read_lock();
+					on_list = on_profile_list(profile, head);
 					aa_put_profile(profile);
-					if (rev !=
+					if (!on_list || rev !=
 					    READ_ONCE(ns->revision))
 						/* policy changed */
 						goto restart;
-- 
2.43.0

