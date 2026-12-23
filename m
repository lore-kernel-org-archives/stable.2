Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991103;
	b=tPrrr68wTojoIsGK9k82JUlSA6iyjoOBu9TTTDLksFWgDjXm5S2QNT4MEnTdoRcIpFbx
	 AaU3u4hoFl/9sWbDxXz++6C5qdOcbprBS+R2/VzlZV0j7qlsEpdVkxYR44/TgeAsQdPe+
	 dg8IFohKew/YnNX+KE3HeXdQrBilrUjRldmzWz4AJOy+vdE+4Wo9JAMbazpXKxw/7IIPs
	 gI84tvtqHx1pwgphXg0RRkgZV3LKuPPiv8FyjS54QdxYXyfTCI9fUT3NSHyi0RQAHqfBB
	 L4ocwaO5JP/CWOFpSAKlhIXWkFdExyekJGB53X6vdp9dnXczevRK/QbhZFrfHmPUlow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jI0vuw1TfGVWnZFI5iLKGT8U2pXPCDakBvJaxs0kPIM=;
	b=vjxl92VHnVRcRm2BOc3VRWyPU6IYlnE5hYBPANxWTpCdLIUvlQJ/33krRy4h6dmkc5lk
	 ZtUUgvQXUasA8aAuKlI5EdK2LSZqA/B9Rhf7Iy+Vq+X7usxdVaKsITfNXXCyFox4nAtbx
	 QTzk1xwVWPteV9WqRm6Keaqd80Kb9RXph7ZjT7mQ8zlmtPnieXHsa2LPjVSSJ1rUESOeH
	 L7Wkj1duos52eV4UX5ZiNSIVK0ylvneIj5lLGCduxApZ793ssJ4fiCKA8hpy1wdaL791D
	 jMBgIaj2/BwL/4jxKsIuPgVXcKU6oQw6/Ej5+ShFMRXefP5pkrADsFVqhkf/JUrlBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sZIH7U68;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41F7606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sZIH7U68
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2476966eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991102; x=1798595902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jI0vuw1TfGVWnZFI5iLKGT8U2pXPCDakBvJaxs0kPIM=;
        b=sZIH7U68cJPrvKEx0Vo2Ae/jxa1OqX1fnD7telZktr4i7IR1UzqXjW9GDnS5lgISDQ
         f0VvhvhOj7Xc0wsU2aXVyTAMh2s7Ho9gp0Wa/kEpM0f/xMHU0wefssHJd6WAAn0ytX5R
         jKge+pZaeqKl/KhZRlH7VHuqH3FyscoUUpOjSfe1bHHE4sgHawrc4TYy9DIKSCNzmi27
         GtPxqIkxo3Jc7iAN/OCLqdM6TyTCDr8x68FaqBFHMBtOqXi/zdCi4aYlmJqJ8FK9r7q2
         S0ob3+D5SvXFyETlClaV6eMmvsaqMb1VyX64xTbG/yhsnB9pO0Eur1Kan3SxgkQtHJHp
         Mv5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991102; x=1798595902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jI0vuw1TfGVWnZFI5iLKGT8U2pXPCDakBvJaxs0kPIM=;
        b=ncoz/5bW+SB8Uandi7PVVGnkbPOE/6XJyx/y+vTsPph9b530oYfha18whLm42epzwY
         nrDqF+DhvmkIjAJlMfba2tD94OVBYw6aSzh4QRpn7odrks5JxkQqBtdTsN9LCX29H4L0
         5KyZm61OYt6xCqnsxBS+M+FZlMaR+i4op0l/BkThn/jLnxzuG9dYE8JkHHPf4qvUPWdp
         YOnbVSmvU2SpDJPulcKhnd/L9cRbT2jv0/QRJS+WkhfEnF6gFxetkCxF2v4y9Xal84C4
         BaTHRR3I0W6GfFEdeDgIcapDhtn7FoIRRC+w4qzxOF8IzKXc8bf1bY/3ptu2mYTzNVo7
         jXWg==
X-Forwarded-Encrypted: i=1; AL+hErG0lKTqZTC9ptjVkzMVjvkYNA8Kqg3KK3cp8QOStuosPDKJfw+4Jr1KEDi1Xs0oSbLMTYnbzWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhMKqctIO3OoZXbIrqopVoNET3qaqCd/NDZRcqFVFPV9fBBnP6
	uWVf72gh8SnxEEijVFmvVuu3S1NpT1El9q8FcQbT8ZURPSH6I4XldwFiMnOzpLHPLszelJE1AMF
	X17es
X-Gm-Gg: AZFdTZfbjnN64ezwvZqMsvvX/Go7mtFuQs1+yw7hH32NPlp2xBzcqOhDxsdrYOdoJ8n
	OfCVeUzg9NO4jBpS4SteQFBlexOtLcwFUWCAbBOV64pe1p9Zq8bFoH5pDwhX0TptSP+hTB22cZw
	aaeF6yJBNFV2v/juKItxNe83OwzuzgQpGSoTchS5euM9D6i/9onPddF74Fml7NbPUwHd6t+vQJD
	3JIUOXO7iK7iYpnpDdWzzxiteiYaMB3cpW/nqZOKNQ+ySfg3le2MzeRrpeDSe+1Y9Nj1idPae5D
	aQAgwUTzwqNZTCSwdU1eHVttBJrTqZEE/avVPTs/qoPAPbFmPgFo1KhGaqd/9pfi6jHNqp3YlKF
	YHoh7lD+eTSrb1q64dnIwykh/sts+thURxqpndB9rhnUjl6wi0ZkFFxnh9WTTkvI4vB4FTwY44m
	KPTCNfXPn3L3Z3UBwno09+rmsNbQ+pQ9Loe+v4KWL+nMrSYKp/KQsmI/6IodTa604YLWJSMNTqC
	X2OP31jI0a5P8M1pjrVZJ/mOl33dZ7ye1t/5zbw0N9vji50nIQ9IQ/sy8NrP9e2qQMOOx5kjQsv
	g5Tthm4Pfi0zGOD6JqFdGcF3y0aJ3B+mk/+Wdo/JQNtVmvKrqUygWaNVYFc9zevm1peY5zPcD1d
	kxRNqzhnn7azKSk/bWfKjPw==
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr5345931eec.10.1797991102105;
        Tue, 22 Dec 2026 17:58:22 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm37531270eec.20.2026.12.22.17.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:58:21 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	Jan Koester <jan.koester@tuxist.de>,
	Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ksmbd: match SIDs exactly in the DACL access check
Date: Wed, 23 Dec 2026 10:58:03 +0900
Message-ID: <20261223015804.18298-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223015804.18298-1-choam2426@78researchlab.com>
References: <20261223015804.18298-1-choam2426@78researchlab.com>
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

smb_check_perm_dacl() picks the ACEs of a stored DACL that apply to the
caller with compare_sids(), which compares only the sub-authorities
both SIDs have. So a shorter or longer SID matches as well. An ACE for
S-1-1-0-123 is taken as an Everyone ACE, and an ACE for the domain SID
S-1-5-21-x-y-z, or for S-1-5-21-x-y-z-<rid>-1, as an ACE for the user
S-1-5-21-x-y-z-<rid>.

Explicit requests already count only ACEs whose SID matches exactly,
but a MAXIMUM_ALLOWED open still takes the access mask of every ACE
that matches by prefix. A user whose FILE_READ_DATA open is denied can
open the file with MAXIMUM_ALLOWED and read it, or also write it when
the ACE grants that and the POSIX mode allows it. The second walk of
the DACL also matches by prefix when it looks for the caller's ACE,
Everyone, Authenticated Users and OWNER RIGHTS, which decides whether
the POSIX ACL and the rights of the caller's groups are consulted.

Use smb_sid_equal() and smb_sid_is_owner_rights() for these
comparisons in both walks. The NFS mode ACE S-1-5-88-3-<mode> carries
the mode in its SID and is still matched by prefix. As a result, an
ACE that matched the caller only by prefix no longer keeps the POSIX
ACL from deciding.

Tested on mainline with the equivalent change, in a QEMU/KVM guest
with a raw SMB2 client on a share with "vfs objects = acl_xattr". One
user creates a file whose DACL has one ACE for S-1-1-0-123, for the
domain SID or for the other user's SID with one more sub-authority.
Before this change the other user's MAXIMUM_ALLOWED open succeeded and
READ returned the data in 5 of 5 rounds for each SID, while the
FILE_READ_DATA open was denied. After it, both opens are denied in 5 of
5 rounds. ACEs for Everyone, Authenticated Users and the user's own SID
still grant access, and a CIFS mount with read, write, rename and
directory listing works. On ksmbd-for-next this change was checked
with the KUnit case added in the next patch.

The problem was found, and this patch written and tested, with the
help of an AI assistant.

Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 fs/smb/server/smbacl.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e..2e1f2b268 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1201,7 +1201,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (ace->obj_len || !ace->sid->num_subauth)
 			continue;
 
-		if (!compare_sids(&sid_owner_rights, ace->sid)) {
+		if (smb_sid_is_owner_rights(ace->sid)) {
 			owner_rights = true;
 			if (!is_owner)
 				continue;
@@ -1212,12 +1212,12 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		counted = member ||
 			  (is_owner && smb_sid_is_owner_rights(ace->sid));
 		if (ace->flags & INHERIT_ONLY_ACE ||
-		    (compare_sids(&sid, ace->sid) &&
+		    (!smb_sid_equal(&sid, ace->sid) &&
 		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
-		     compare_sids(&sid_everyone, ace->sid) &&
+		     !smb_sid_equal(&sid_everyone, ace->sid) &&
 		     (!authusers ||
-		      compare_sids(&sid_authusers, ace->sid)) &&
-		     compare_sids(&sid_owner_rights, ace->sid) &&
+		      !smb_sid_equal(&sid_authusers, ace->sid)) &&
+		     !smb_sid_is_owner_rights(ace->sid) &&
 		     !member))
 			continue;
 		/* Other requests count only SIDs that match exactly */
@@ -1283,19 +1283,19 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		ace = &sd->aces[i];
 		if (ace->obj_len || !ace->sid->num_subauth)
 			continue;
-		if (!compare_sids(&sid, ace->sid) ||
+		if (smb_sid_equal(&sid, ace->sid) ||
 		    !compare_sids(&sid_unix_NFS_mode, ace->sid)) {
 			found = 1;
 			break;
 		}
-		if (!compare_sids(&sid_owner_rights, ace->sid) &&
+		if (smb_sid_is_owner_rights(ace->sid) &&
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
-		if (!compare_sids(&sid_everyone, ace->sid) ||
+		if (smb_sid_equal(&sid_everyone, ace->sid) ||
 		    (authusers &&
-		     !compare_sids(&sid_authusers, ace->sid)))
+		     smb_sid_equal(&sid_authusers, ace->sid)))
 			others_ace = ace;
-		if (!compare_sids(&sid_authusers, ace->sid))
+		if (smb_sid_equal(&sid_authusers, ace->sid))
 			au_ace = true;
 	}
 
-- 
2.47.3

