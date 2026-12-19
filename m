Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676104;
	b=sgaloYJ5GEHa1DevsYJbDk9cbF3GZ/Au/4JNDThotMhDbTGCru+WX4chYKJXjszeZtqP
	 pSWS1ZKhpJ+mDk35Ed06CG7bmUpcz+PcpmEqwKSSGDFdt1lSJO1f25f9QDqL6pBhYt3d4
	 xSE6SNDITOqsoBuL1dlh8d7KcF870xZ1kgWrg7qXy4CAmKA39GaS6NNoZG/gtO2wsnDp7
	 DdfzKFy0WSw0WNZvmxzbPA1jIfqQSvQUlYZlkR5ET7MJOZm5LTLBdEJk2P+WgQQIFfAD0
	 pkDvHWhMpui3/4TvIt5MayisP0lLSqcMBLC/pGNLkSA58i4ZB3N5RV/ycv39uDLVRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
	b=Y2vBOYxbU9/mqbgI2OaJPLV5sRExRXbOqvAWsUoMqKCIKQKDQ6010b1cTOvm6cw1llHH
	 U6+zQEaZa6n25Lw2DU5VTVKHVQgxqxE4wpWIOoSHxB2nnO9yqPjV/dpvCrlmRoGeHwdrz
	 r7e8T2Ds8vEOTWhOH/HOxASo3b8T+ng5xKNrowpuDqINI5M+65IK0nB+ECRMByGJAknZi
	 Tpojp30kcYenVqlTxx+0yRdMtYt+wl/TQmlftb2wJ5Z0pS4PidTnhB9RWnak+yQc4xMrf
	 QVUC5bVDT0y3zNWPQ3UVhAWYftfa2Dbz2qflmpJEoIspAk0SfY5Rm8gaRaPrMPbun+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gONCRVTt;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561E8606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561E8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gONCRVTt
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f59ea0afa4so420275ad.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676103; x=1798280903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
        b=gONCRVTt3kpYxuqHhfLEDbPyVM/l8wgTeLnhbkuhy4pUaYF6DcDZnp5pCame+oJqDn
         wFotLhIAqvhghsMQfc1yfXBk+xFr8NwutYMZ7eGqRjrexdQYi3Ojzxb/ReO1eVfn/GWv
         514D3JS1rZ+LrAfRMcnoycYbya8oBlwfI2i3xxy6Jx1srbnNCB1IoKvhAY29lZse8Iu1
         Pi0+RQKTmHUmBsMuzP9x/nBgFH1dTze4EggIJBnfAZQao0hQLnz4ltsT8NyPQbmYs6WL
         sO1lvPHck08ptfIKDWy0oG+TCFam0J+0UJh1D6hyWNvyYx14c8jq49AIIh8bsDHG547m
         QX0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676103; x=1798280903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7SXluePzdLC8FZQjNxMg4zX8NNnJvx2kTB40uYbCaYA=;
        b=yQPCpqgc02hHpj3jrtA7pj9s7/7BplujPRysYYnnA5JmK8gZJehS0yCfxICdBCsYVN
         Eyb97YT34tYw90HDot/hkix/Wk+QEUDDr9TaYsRbuHZ8ZZUDINqxYIimWAbw2PdW7UQ+
         gMvJbfrLcV+w4Stm//lR8mV1aNLj0zyO/Q7pQgGSYly3NWHXlfFKWqe72ntO29juCBlS
         ehaGd/80tnSEOeQcLMApFA81QJwXFATPME1bR2C8y6jkM5qYvHMV4xmgclkw4u24LEQd
         N1b7bPEeFto9zBhu6vJsWFGmjmbvNdRaQUftXe0wO5RlMhrXwtfA4xka1XL/IoTpZHnN
         QQCg==
X-Forwarded-Encrypted: i=1; AL+hErFSAybxFiIvpVJn05XB/rL47je7zZth4quL/cFKlrKVxQHQJvXlSV0vuYV7zawu+fHQTGg6M24=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcqrqULQ4wlGkfoSJugad//8tOPZ/f+DxwRPXydDn8X+N2ZGUW
	hoSZ7pQzFeq7eGg12qbjrCpLId2ebdCjVrCVPiGf+O48T8lX04vVIxpg
X-Gm-Gg: AZFdTZfY8gdLIbbMQ3A5iCrD002mvza8z55FEu3D7nINX7M2XxkYs8gB1yTXf2KFDM3
	ZC/qIPyfeDtQK69yGJdYNFE6AlOqsHe2WP9p4t900MZzzI2lXJSU2HY+dEIaS+BI1tC2awy5wwS
	S9JvR10yV72Fyu7e8BZWLgxrDs78FHNH8mOz9tigvt0a0MaLz9D0AFcAM2jrvVVNia6NMDwLF3y
	IpU6HTM8KtPc1DYEPRRdhZ9c+3fWza0Fas5QrlmigKBhvmHElATRcOiN83Gk4lpjwkPb1GqamMf
	V/2DCNpt7DddYUTiftLwun9YJT6Uby0uX7ug9BfRnEy5R/9USsL4MvMhpSTLPaRrBoASFMvlsMw
	+wYM8bLh97Ku1efTnFVedePYuv42gsn31mB1OLdvxPCDPPtdFcOgufaW/ka4/F0EfeWoKhpJYDl
	NFsU8vVFdKDBsiLq9j79K7tbIGS6o/mi/n1jqFiwCsHodDLoYSzeGUYjWofAR3YgSUT7nktZWqd
	inPKWoVQ0P6nq9O87IGEndgj+toFyu6uP3B+Fw4pwBmi4d9VsugC+mlYgU6XStGV6dWR+OcjncJ
	2SO4ZTX5Wq9oKyezTfYlRpj3Gb0oc0UlMipSAsgxsOlo9gTv6ZqXAjSE6RY=
X-Received: by 2002:a17:903:90b:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f59103e507mr9204655ad.52.1797676102766;
        Sat, 19 Dec 2026 02:28:22 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm8969815ad.32.2026.12.19.02.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:28:22 -0800 (PST)
From: Haocheng Yu <l1za0.sec@gmail.com>
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org,
	jack@suse.cz,
	rostedt@goodmis.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH v2] fs: defer filesystem inode freeing after initialization failure
Date: Sat, 19 Dec 2026 18:28:09 +0800
Message-Id: <20261219102809.1340911-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261219061005.GC989762@ZenIV>
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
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

A filesystem alloc_inode callback can publish its inode on an RCU
protected list before inode_init_always() succeeds. For example, tracefs
adds the inode to tracefs_inodes, which remount traverses under RCU.

If inode_init_always() fails, alloc_inode() calls the filesystem's
destroy_inode callback to unlink the inode, but then invokes i_callback()
synchronously. The free_inode callback can therefore free the object
while an RCU reader still holds it.

Use call_rcu() unconditionally at the tail of this failure path, just as
destroy_inode() does. This also defers generic inode freeing, avoiding a
special case on an already slow error path. Filesystems that handle
freeing in destroy_inode without a free_inode callback still return early.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
v2:
- Use call_rcu() without testing ops->free_inode, as suggested by Al Viro.
  Keep the failure cleanup consistent with the tail of destroy_inode().

 fs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -349,7 +349,7 @@
 				return NULL;
 		}
 		inode->free_inode = ops->free_inode;
-		i_callback(&inode->i_rcu);
+		call_rcu(&inode->i_rcu, i_callback);
 		return NULL;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
