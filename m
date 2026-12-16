Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446302;
	b=gF+yua9N1adWY0kSjqopFw8/DWmkqMgpRFguW9KwFtQRigRdhe+2LS5t30NNTrfHHCUJ
	 s6qaw0UQw8fcU+4UW2wxfsqhYvf2UISq67bRW/20RgYlvbZyX0SqVW+eaY9U98UEjTnmr
	 KP2wCrwzU5Pnl1Hnri6owcPo47WfEFJqyl+tikKeewz8flYcHdGo2ED91cs8TB0DOn8DI
	 5XWKVHm34BFrxV7ZGiej5Tubcp8qqKsMEgvFyXhkeMUDbPFTbwjqjPjg/aul57KRFVZSr
	 6+DDnBfIpD+EAlso/UV+cl7biZA71hIgIBXwyvTz2JfKGl7+yHF0of/29KpPGk015aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
	b=KsPY/bFkvnRy7D7GCj8KSJGKjVxtXdtrVbS12xA8A/R6I531POhritpdg1tuEUC0DPUS
	 DjViR3dbGm2f8aRgdYtulzG8MmFRjVZUYGoFbuArICsyghC+MEm5hrjQXVglFY+61KKhQ
	 u1F4bfxIvVdxTMvumSQu8ktIZQhMBYVu4NDlPImEItaWcthT+98V3o1i9yxonh/cihmke
	 88ASyqhi+ZXjv0p2SLDuEHN+ImdTc4ZblCGRZUxyzRQVnrNlgqXeQMJscnVQfYJkV0L3e
	 7y29yUIzSmTO6LydIVxk+6Q+yC4xWqw3gSMoqP2n3JJd6qgDrsJCji/VVBiJtFRqo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VT8sVuOB;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F30606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F30606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VT8sVuOB
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560203069c7so23533451cf.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446301; x=1798051101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=VT8sVuOBd8jWp02fm7GNRUZxT3JM24wxNWlf9eF3iRSIHn/fijB3oZp8M/IkH3dKon
         JXtxqciSyOONv/eXaxPM1vgr25Eog3Z3G4xNOSE8QshRorQQ+MMVWVbBqOwrKcO+8uSJ
         LKHbf8SHGbE5G8UDMuMoCO5S+jFdFCRow+3Z+zB5OWQyplLZTTDJG3GxfwmDk6vVm/FX
         O6cbFLLmpKG/NgBM5ACf2DYlVsCAOnp7Y4xPAH5aWIafW42CzOF0fSTF4Mj7QMUq47jk
         ce1FzcB6kenMG6pZaYt/pe548AFSqEHf06vBLZ/jrHSHob5QWrgpd83NJCOTMP5keTgC
         QF2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446301; x=1798051101;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=V3oOO56sPrM6BR8u7cYdhacJHmMla9L8Koh6rUjqJnf74IokDgGbzus+zCuxdPS59f
         wQfpED+kHVtPZBuS7jQJ6Cwn/hErldNZaAgkWpp1SCX8nYRhAoghgi60so18bInaVTCZ
         UbZD1gC/iCJmlUgXM97TKDdOnooqO9fsf9Fe5/H8mdkjnOOqfSUKY/RCIojDxVHIMSzy
         mFbLISJozf4b93mzZoM+VNmyEs1rJVpyQn86Wl03fzzkpVkAU9TRZIaTYGbdjeVkKdG9
         KhgWAUoeps2exGtg7jJXuy1vrpck4BS3bErw6f3P43SvQykAJHy4/ErS04BljttZqXEM
         Uz3w==
X-Forwarded-Encrypted: i=1; AL+hErEXFy8sTaDPpgAqpm8g9jijSBDczNa0xk4eWRik3/jHDjgnqtQgbpnsIZnAcG1Yqpvg14sddoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUquaROMplbjxGGDllnKQIECit+xl8lI9YbK5oiFXc5TkQ7vLZ
	l3lCELsxajjLUu4QRdU6Ogm6cF77hnvWECjrk8sWJSoOlrQsKS8eY1hY
X-Gm-Gg: AZFdTZcW55yhqUUn17tiMnyNRQo7mXjmjwVDw+2EvcuCEUWZ9ROQisE+3RY65FBYxqI
	DbF0nm2iozwY2Tla+soXX8LmNgXEjjNeBDMZJvKNduoIqe/uh0Uz0zCx3pbXya+ZRXc1dL2qDIa
	vnunvCQXiogp66oU2A4KMuFWohELDHcO/Ki9kXuMw+WqoV3WfPlzXl0/u0ZxICV59sWHVTGDsJu
	nT8/qO8W+nw6sMmYAzzZoF5MwxKWSRxxOgqnDxSgf+C56ytyYArGzTcQ/g62yzpL0WIVrJykJWb
	BjhfkHkD9frbAM/lwoQ3bsuL436YJPCpK3B7NMw1+0g1q5EQkA5ov6SrQed0sac2PThapfxXd6R
	B1hgIZt0EvuspdLmPKKCQFQJd08ow0AXz68sAJPKnkYJmghj3vhg856OjWTA00byauqxGIHCn0J
	gzGu5HgAJQPLtcsxeTtr8avJTCZI+3VBmb4ubIw4Nl9GAfe03+mwKpyJDeRI5nyJWQiuk0mCSBm
	OB8zmbHM7UEiabdHOaztp/pMyVdDX/ykzgbEGiNuhXKrpzNZoat8N8aYlEvaiBU5xTEVEuaDEq4
	UuE1nMNuCKxeHJEncPeDEKYekdXlOtfSdFGI6lEGOX7MIzGK+2gm4+Ju
X-Received: by 2002:a05:622a:34c:b0:560:4613:e730 with SMTP id d75a77b69052e-56046141d76mr27411301cf.17.1797446300942;
        Wed, 16 Dec 2026 10:38:20 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-5603e0d0647sm24823241cf.25.2026.12.16.10.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:38:20 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v5 1/2] smb: client: do not treat batch oplock or NOCHANGE as read-only
Date: Wed, 16 Dec 2026 12:46:01 -0500
Message-ID: <20261216174601.cf4d115eed657e6c@gmail.com>
In-Reply-To: <20261216174601.c6c1e20446e2757b@gmail.com>
References: <20261216174601.c6c1e20446e2757b@gmail.com>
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

On SMB2.1+ mounts with forcemandatorylock, smb21_is_read_op() treats
SMB2_OPLOCK_LEVEL_BATCH (0x09) and SMB2_OPLOCK_LEVEL_NOCHANGE (0x99) as
read-only leases, because both have bit 0 set and bit 2 clear.
cifs_new_fileinfo() and cifs_reopen_file() then drop a granted Batch
oplock, or a lease kept across a NOCHANGE reopen, to no oplock, and all
later I/O on the file goes uncached. Return false for NOCHANGE and for
exclusive or batch oplocks, matching smb21_set_oplock_level().

Fixes: 53ef1016fd0e ("CIFS: Store lease state itself rather than a mapped oplock value")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/smb2ops.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 4a5a2f2dd..b0c8dc1f2 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4609,6 +4609,11 @@ smb2_is_read_op(__u32 oplock)
 static bool
 smb21_is_read_op(__u32 oplock)
 {
+	oplock &= 0xFF;
+	if (oplock == SMB2_OPLOCK_LEVEL_NOCHANGE ||
+	    (oplock & SMB2_OPLOCK_LEVEL_EXCLUSIVE))
+		return false;
+
 	return (oplock & SMB2_LEASE_READ_CACHING_HE) &&
 	       !(oplock & SMB2_LEASE_WRITE_CACHING_HE);
 }
-- 
2.53.0
