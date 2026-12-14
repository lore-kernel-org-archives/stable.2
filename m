Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243843;
	b=RUTzaBTUORzSJVpco/pFL3YXbduiXCm8tEKt6nwAsqGCIkjOmNtQp2uVVqxQTlnjHY+0
	 AB9XxdjnjJDeISvs/lT54E/mmzknLaBvDRMUGmqq0rcGTTEuFSN1FnFHE96NsRriuRoBO
	 6vcjYtGiI8yM9cYKKafdHQRYuka3xmikWswLXhwchuNZlEkaJ/Syj/93o1PeCQjXmavmn
	 P2k+H0nRoRNf3GUtmK4aQfqo9wx2JXohyH6wBmcUrTpUwF7ozdDoOQbF6bQKUr68Xn0PD
	 isVaAoqGizvnUzs+U/wNsl9xCSvI/quSERWl/OELp9uQLTr26s4Smo/b8RVgQQ1lmfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TW6aHgKky4877fZ2FBAhfeNhRtevBELZJowjfTQOwkk=;
	b=RkQBkFFSE8YMAe59L103kA9FIgVOMR26O1h4jJUTenGym12WJb0ARs+Me/6P8CvXPASQ
	 kAgftzgs34QPeiYbmHu3BcBWF4KvkOWLOLF7louUMDUEew0MOZqRFmWHh2+24i1qAT8/X
	 DYtkD5wBvF6NUGOKa9HbHYQmOQk648elmKOtgSIa+mpn2Iz1Jx6hSqrs9klG/hYnB+eF0
	 Yg5sfIhtdDLyf6joSH7C7UAAgizslzMnbg8U8dXvC40q8iTwiEkxfQZ9LsVuI0S0ASQ4e
	 m1D6o6q+G81sEzMf1fkKJiF7o78Bl09yJxP1X3ghaRbMA43XbN2bqhO2KKq7kC2XzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZnzxB1m;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A095606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A095606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZnzxB1m
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd81927addso6859555e9.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243842; x=1797848642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TW6aHgKky4877fZ2FBAhfeNhRtevBELZJowjfTQOwkk=;
        b=AZnzxB1m2GxDHd9KLqrrugzXAxWrapxWwzr4UH+PmhhYaP/o8Nry8GkTHvsU/m8M2w
         llUZF5mmFzc3LYwU6WK0E/LxxKmtgcIqJ5k+mFwdnI19hZEotJr+qgfhxVvN8kmxZVMw
         tvyIcQAZEyuM/QWIwOdpJUR4i8jNCTdMTwO1zaWepGK+KAbSn8LEzCpUibbvrf/WBE2Q
         v0p38Fb4rgvEz/8krXe4m2hBcpYjBT1XXXhozkXDz1pJp6ZwuZV6NbELbzOXw4EQb1Gb
         arcf1kzDBRek4my3Ekis6jxhBDrV2wEyziW0X/4BGTkXlp/pdb0FuUsWFSz9N46azomA
         02LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243842; x=1797848642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TW6aHgKky4877fZ2FBAhfeNhRtevBELZJowjfTQOwkk=;
        b=Fp47JztVp9XMC9ZWYC00c7DsDfWjmH+ahVkvnldQ2DgfbVkdbFT5NWIFvt7xAPlSW3
         lTrfPUAdsr7S02gDsEdBMnHW9FJU61VFWW8b4Gj+vNOSVdL6kGhJF+csUjrA6oBILGKX
         4eZj+M377lkerY1Au/lBTFQnn55fD9VXF/yuwDRr4Eln/m2sTvGUtGok9opi7ww4C+qb
         7QxDBHq9Zq2beHHjQtFj+L3dmYC5BeKrcIWtE/KrZoeh9Fy6tGBWeBnP/rixJrQjxii+
         OvvBRZD0DqaKnE+kFH7zoFXucprrIEhavqPRdIfRvbRG37KsSHm13GgZRWvoFQcRtut7
         yNoQ==
X-Forwarded-Encrypted: i=1; AL+hErG1EYAB+fljZDZUl9ZmofYrMbI5hC/fIeDTljJsZsvFGDuIVMpXdgRTW3tEolM8BshxZWERxeI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N+rmsePyriUCEK5OvFUMzFRig/52JqeZ+MVpwcVlfd+AhttNk
	2Vr22QeWhnCTJsYbV8+GELuZMikiO5v3324+c6irTfU0qG+YhFP+QKQs
X-Gm-Gg: AZFdTZdhbSV9W29Eid+Qse69nV2qboH59h2lcNsrRbpRwS0VxpulaOcTDqQ4cRnclaR
	0F1ZvMpsfLIazsAWyfv3di2OAE+dG2xCcHXjuqiLlI0J3U/I9YzhPx1GNePoMTWhlI+01tR2bo8
	wHeVvXgLFASZHgHu/5QcXCAeMr5wFKvGrSpqQb40kI9VCIyukOy3TUmVcDvS8KiO5nWwbfc+ixo
	RRT2Vzq99fXV9UnRCz7vQidrZY18o+rb0v+taN1KxCVZJNJDtW9mFOPCl8bDdPwvv4JAB/9UqHv
	c75H0MLVFMXcTp2s3sY5j89yFsOinucu+hwIjZ1Z5bTGnHdOIgZJeYDud+dUmk8JcKfJsty56in
	Y5GLJPSXQ7QcVIh9PbuvAbVIBwm9YFMuUYuA+VE+mmCElXxqh0aSAKwZefCPMxkd2qOQ94NRFRH
	8T1v+HXPMJ9ykRYvjw0BcSCJyN0o7PIWRIuMCpQInEw9kMf4PYukaw66k8kztOhwcx247d+2uAK
	cOorUd5w5vrH49WX5kryjCnPJQqXaTrDJW6i9IogoNMXZCVwIUJoXFytUht1bMq4+nTe5eWiF7E
	SS0Gb50fTu2EHXBcfdnm2w8MtvaMI5ZS2uFicT+lzxAcOyihYiQ+c2bVDClXA65Ips7s3HVq92V
	zkMOT
X-Received: by 2002:a05:600c:468a:b0:4bc:2ae7:6dad with SMTP id 5b1f17b1804b1-4bc34d7c74fmr116530365e9.23.1797243841883;
        Mon, 14 Dec 2026 02:24:01 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm302308485e9.3.2026.12.14.02.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:24:01 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH 3/3] smb: client: bound SMB1 TRANS2 data area in POSIX ACL query
Date: Mon, 14 Dec 2026 13:23:52 +0300
Message-ID: <20261214102352.73068-3-suruurism@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214102352.73068-1-suruurism@gmail.com>
References: <20261214102352.73068-1-suruurism@gmail.com>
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

cifs_do_get_acl() passes the TRANS2 DataCount and DataOffset fields
straight to cifs_to_posix_acl().  validate_t2() caps DataOffset at 1024
and requires ParameterCount + DataCount to fit in BCC, but does not
check that DataOffset + DataCount stays inside the received response.
The ACL parser reads up to DataCount bytes from DataOffset, so a
malicious server can make it read up to ~850 bytes past the cifs_request
allocation and leak heap contents through the returned POSIX ACL.

Bound the data area against smbCalcSize(), as the POSIX lock path in the
same file already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/cifssmb.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index ccda0cefc1022..5c6e3d81210b5 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3546,9 +3546,18 @@ int cifs_do_get_acl(const unsigned int xid, struct cifs_tcon *tcon,
 		else {
 			__u16 data_offset = le16_to_cpu(pSMBr->t2.DataOffset);
 			__u16 count = le16_to_cpu(pSMBr->t2.DataCount);
-			rc = cifs_to_posix_acl(acl,
-				(char *)&pSMBr->hdr.Protocol+data_offset,
-				acl_type, count);
+			unsigned int rsp_len = smbCalcSize(&pSMBr->hdr);
+
+			if (data_offset > rsp_len ||
+			    count > rsp_len - data_offset) {
+				cifs_dbg(VFS, "%s: data area offset %u count %u past response length %u\n",
+					 __func__, data_offset, count, rsp_len);
+				rc = -EINVAL;
+			} else {
+				rc = cifs_to_posix_acl(acl,
+					(char *)&pSMBr->hdr.Protocol+data_offset,
+					acl_type, count);
+			}
 		}
 	}
 	cifs_buf_release(pSMB);
