Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907021;
	b=4RNbNGhsN4JomXXNQU6Rz2YFuzctQtRyY3fdHaeOgfTOHrRIMFR6Dof78PVMOEO8tmUa
	 WqMVef/3/8aBpSN/+bRgErmfuVswdn2cC+d47nlc1UGecMQ7JNmX5v9fuh8wtEdY/9un4
	 375hH+3yv4wVw6n/bPNcpD9lGhqwQFH48pVg0Hs3M/cSXawdu4btVU6A+KJgSBnBg73pt
	 3gBtocMFEb5au+aZu+6E/5cEO7yfKAw+trwlAWSRGW1EGINz4OfSnBOVNULHAchqMoZWe
	 QZmMc2njYiSZFbCu4VWPnbpvZcE45srR97o9ssjDM1UN4RWDKMJz6Ls2zrGNMyXqzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9+YPniDTakApOULK29tKHpk3mDF+KbyEDMHpG4V3Xc=;
	b=SoTlBT/MV0uKhdaIZlap1sxVq+HvWxZtezoeoLO3NCr58rGlsOtBal2Gx7NC1L/lLhe3
	 MhRICQyX6VP85KX+jV40uRPU2dwMc13VjQcBO4gK2O7eK30gqIZVJxr43L49BBBt53Vjr
	 +n/K4bfyTLj3odlyGbX2AiRszg7nXemh/ttYau0PBp5a0XKqhpG3Ut92mvhaT5LaWYKuk
	 vuApoztHREY0u9Q5Oe36llpFyFRiWEOtiTu4wRD2IWZfbXRwlc1uT8PLtiWyWgxzGOClC
	 OPTftddUxb2k+aYHplOt34lqSyUu2gRDS974o8bRr1SIOPsnt9Gdni3eN8QCeCv/l/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP+tqbUp;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0759606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0759606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP+tqbUp
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso326922241.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907019; x=1797511819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9+YPniDTakApOULK29tKHpk3mDF+KbyEDMHpG4V3Xc=;
        b=nP+tqbUpc8diLt14uXC2OodILrSfSDBY0joXpWgtgxEKoAw47plHvBHzDGoiGILpgn
         FJ4T1x1vC7FqGmNXSRls1MTeBZWdIt7VvcTc54iMD8xtOAYaqUriXct4a1AgQakDzMZB
         e/CfZNiCCCuk8UVqa6Rh/z8FK8FtKtAHggaqoNVqWJ56TjLaIiiOsUcEZfk5a80dwpwK
         OIyrjJjBpMGsLHaTlS6eUE2/iDwYMXpf+IgHiAIy8k1+BMVxNNdmOA5SCW/knfv+4Q11
         MiRcg1A4yHwkfkkCi57+PnvRHanxBoa0kZXCaE7ayYs6y0FSJmSmyQRzH+xtSp5afK1h
         lW3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907019; x=1797511819;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H9+YPniDTakApOULK29tKHpk3mDF+KbyEDMHpG4V3Xc=;
        b=gKFXj6Z+WGDUt6EHVuaJ9KFNjg4LGWZw+0DYHiBdssPlFx+o6Y7r8GZc2hX9lF69dX
         S02khBmkr/eyqW+7vqwX+kIUbqJ9YYbuJU6ezPc5n/9pvwx1MmWkOzQSzhBZs/IC5n6S
         MSGxiTSdXSjti/Zgz3q8962uSLGUhL0knPinQOKa9PysVOZYSpm7m7llgK3rzEcjGclz
         o+KQVUVMGZHWKW7AUQy5W2oex6WfaKQxO/Jevx1geN7YW4kHQFfEJtRCDtsx8uLElGqi
         jYKNJQvHqDLv+XQnFnVM+u/OAA0SwBZS5jLNpUf1OlS4K846bUcaeRFyZtMCirRtDemm
         LG5A==
X-Forwarded-Encrypted: i=1; AL+hErETEU60A1B60DvPwPJhzPNrurWoEbCYn9rkYcy9zBF1lcY3OffoIUzLfD8eO7qFrqU7+u/4RFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtZ+CvwYE1GlfgQuwObngs1ktEK5775pOCYMnbaTndxuhPmMeh
	2bmAez3i9WE9WLBwfZs3FYPI0cVZUiokZYdZW/+SbZyFBHLc7JAS49IG
X-Gm-Gg: AZFdTZckOxUb3pGQ1xNKhaPJ/4+juT5+MK6t+z34/V3Py4qbA3ByMAXMB/sNjyg5wvV
	sua9k3fHeYWpTnxD5hvCk4nEVCPBsfHIoVFvTJZxTXBxUnrQDg64mbWUSvNbIGheSt6HjOZ9utw
	1qK6NDCRBVZyY8VCA2fGR6tnQ3P1s3gTBt1X75LiEEkkKGsenxAO4U4WSitEVPaelghOS9c/EC7
	/ykX8gAwYn/jlrprD36VhYowXeAHOPOa0NNLa57/o8YQd9yhXdOKgdigG188jB4MA5eKUitsWnB
	0es3X+AL3bSweN73flOaw9HGw3AqKNzoswGut8FDGW17iE6GiwgaafTV2Q/IsWKgLfpR57C37/j
	iwNG3163qOuc0ijJqXTL/0Mzj6X8Yta5rzr/Zwh3bJ/xUAYHkj0RfYbd5nQs8iShOVnK3lVYANJ
	F2y0yd5vyp65FwvL0/iBw6uCx20acsL73CiZLfqu5F+lsOkO9WxnPEIKJ4xK0Spfb87TxuKy1PM
	vcoJlU9whGFFZr70XRbukPoM6CRJhYmezwE5M4wgHljku4X18DBf2pboYJTzzNiLPv9AOb8HxzH
	w6UDH8nr0cSS+2n9r8EsdoM96KEsO+fnx6g=
X-Received: by 2002:a05:6102:290f:b0:7c3:1395:a090 with SMTP id ada2fe7eead31-7db48f3fbedmr3394953137.6.1796907019356;
        Thu, 10 Dec 2026 04:50:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id ada2fe7eead31-7db481730a1sm2229022137.2.2026.12.10.04.50.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:50:19 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2] smb: client: apply traditional oplock breaks on SMB3 connections
Date: Wed, 09 Dec 2026 16:24:47 -0500
Message-ID: <20261209212447.ee02da59030d9d13@gmail.com>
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

On SMB 3.x mounts, the client ignores traditional (non-lease) oplock
breaks.  smb2_is_valid_oplock_break() passes epoch 0 for them, and
smb3_downgrade_oplock() only applies a break with a newer epoch, so the
cached oplock level is never lowered.  With a server that grants
oplocks (ksmbd by default, or Samba with "smb2 leases = no"), reads
return stale data after another client writes, and a later local write
can overwrite that client's data on the server.

Apply a break with epoch 0 unconditionally, as smb2_downgrade_oplock()
does.  This covers traditional oplock breaks and lease breaks sent
without an epoch.  Apply it as an oplock level, which clears
cinode->lease_granted, unless the server supports leasing and the inode
holds a lease, so later opens do not ask a server without leasing for a
lease.  Breaks with a nonzero epoch keep the ordering check, and an
epoch-0 break leaves cinode->epoch unchanged, so later v2 lease breaks
are still ordered.

Fixes: 9bd454083668 ("CIFS: Properly process SMB3 lease breaks")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v2:
- Apply epoch-0 breaks with smb2_set_oplock_level() unless the server
  supports leasing and the inode holds a lease, so traditional oplock
  breaks do not set cinode->lease_granted (Sashiko review).
- Drop "v1 leases" wording in the commit message and comment.

v1: https://lore.kernel.org/linux-cifs/20261209054415.83c7b6001126a819@gmail.com/

Tested on v7.4-rc6 with a two-client test against ksmbd (oplocks and
leases): with v2, stale reads and the lost write no longer reproduce,
and /proc/fs/cifs/open_files shows no lease key after an oplock break.
A minimal reproducer is available privately to maintainers on request.

 fs/smb/client/smb2ops.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a3..e284e08e3 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4463,6 +4463,9 @@ smb2_downgrade_oplock(struct TCP_Server_Info *server,
 	server->ops->set_oplock_level(cinode, oplock, 0, NULL);
 }
 
+static void
+smb2_set_oplock_level(struct cifsInodeInfo *cinode, __u32 oplock,
+		      __u16 epoch, bool *purge_cache);
 static void
 smb21_set_oplock_level(struct cifsInodeInfo *cinode, __u32 oplock,
 		       __u16 epoch, bool *purge_cache);
@@ -4476,7 +4479,14 @@ smb3_downgrade_oplock(struct TCP_Server_Info *server,
 	__u16 old_epoch = cinode->epoch;
 	unsigned int new_state;
 
-	if (epoch > old_epoch) {
+	if (!epoch) {
+		/* Oplock breaks and epoch-less lease breaks carry epoch 0. */
+		if ((server->capabilities & SMB2_GLOBAL_CAP_LEASING) &&
+		    cinode->lease_granted)
+			smb21_set_oplock_level(cinode, oplock, 0, NULL);
+		else
+			smb2_set_oplock_level(cinode, oplock, 0, NULL);
+	} else if (epoch > old_epoch) {
 		smb21_set_oplock_level(cinode, oplock, 0, NULL);
 		cinode->epoch = epoch;
 	}
-- 
2.53.0
