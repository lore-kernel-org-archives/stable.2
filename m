Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877967;
	b=x0YW9x1WIKJhK0eva2JTb3S9+OC7tPUJe6BHFNuECBHfCB+6T/zm1evBufdY+bJjMoW1
	 vmrPfIG3OpzY78eWJZmJakhxC6FiZGGlwUIfKaFEReRTZNxumz81kDpS7pOHp7Evf7qzA
	 H2Y9ND3vjnIHveDVuS1KmJdc+E8swUa45ymsEQrJ9PbVj0Q7fj/4Ktm6v2DhgudFyhl/U
	 SjkouLbvqxDII8VcC3WCn4JJ9s6J2L6N6r9e/uYeB2U7In2Q27y4yj9JfdqyJa9sQEmFN
	 nG0I0Mr5c0rHFZIcd6Vn58UkMwoydWJ+/OM2p7cMyj8NTCMObTYOEyaBKzkMeIgAkVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
	b=XzxF3y/jpVQBfm8NHDyW6T0gNa86K3tIu6myVdXkwL2pA0Zs/qRtkUlIcitNIRCOTg2z
	 4zdCQLVYQ3FIN9qsamWJdJLtJsW9qavHy9qd7GspxjfCu5ex5TdtjidguhGx30XwoMDnV
	 EqDut3W0IC6dmXzMlQ4+4ofFXy4qsH35ye225ARgCLPW+BtrKK/R2hBEG5CeE+3+YrI1u
	 eWgGFAvq3Zirild6GxqZDYzvG6HWiI5VlaMROPq8sZHXmSvacXib2INfPAMGCD19P99wN
	 h5qQLHhuYN4yErDIPzO8MLQTQlBn/7NEv+z/0dzYJch6ANBn1L2pnT8zyij9mE7yTiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVn+f9DH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0525D606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0525D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVn+f9DH
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2339067a12.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:46:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796877965; cv=none;
        d=google.com; s=arc-20260327;
        b=JVbn2wXcpOjO0NFMTxmW1jfKMNHXgKeGcOkjakh9LC/fMLJrS2Tu5f1BiNvqEwJ9/0
         O6hkCm2YPG23piYBX7ODxrNqwMmjNdSR/7n+tVAZGjRdKctd44vSiyKShvFmVRMXlmW7
         SA7egz57wVGzkacAS5gTnp56cKmfzxux+bQ7BTuHH75pdndRxXdbE/zM6esWxK2yr5pL
         Co6uFiNwaXkJF+95uLUnJAxD+OVV5hBLG7UZla5Lr+KsBkXs6UCSAL2Byr7DM6PJjbpp
         TxJ+U4og+/QHoc+6h6DcWjvYqf+o8wbDnja4sWQzartuhT1z2gak6qz4CVpRNs9n5pac
         1l7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        fh=s7tFKapcVpSbvbAMoBWGkyHxq4TW03rOoG4m8yVAwSA=;
        b=i4fZmNo8ddCowE1xadJxR99pvNsYKFYUpLfCcSNpDgnNAoI5Fn2WBHMjZ1hkTxMDKz
         pyn3QkZRTeA1cNcyGSGKeC34eGoB3hGpcd1B0XRbJJKcGc1J/61P5Av3EQHTZ3SQYjxb
         2a+5P2qqY9OlfAElBOQNBxtBFcWI/IFIvc+ZwXC0URqTrZFUFwWCJHI0m6YTNyfiufQi
         tbc+fWFPm4XxAWBHiyCb6kTptdc8J3SYVzdRHiqKmZ9rSb/PuKmLxuFTx6/VLIf+Doox
         /Qy9f5RP9ptyGgvMuoRhgYvHc3XKF7neA9WUsk/QZyVPl6FHNTBBF4Tq4Rp85zjHrYL6
         OM6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877965; x=1797482765; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        b=RVn+f9DHzdZK7T/krl9WImSJRDHokGVlLwTMND7HRR8MWzgx2OvE8u3z0KfzuGkKFL
         6poH3E8JE4kzJ338sK8QZW7hhSE9hLUDAk5SZTuhaZoXS3OktQSExFV1vR04EPdf0WqU
         VYo72QXEhWRkbJpQe4kqiy8yFxPZUzJURH4jsQqzuxtyT357S6YuantuJ8YeVNmS0hy6
         poJHF7lsPDXQNWJkQFPctiWbZONT03/eeIwpB7bHbNOxkUkAulK8OAnBRzJb5+LB6pqx
         Dj1n9SE6SVS4Zcm3sGxREQqT0Z4miMcyT29d23BmYp3mb1Jza2XdF4RHgrw1uyccMVJw
         twpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877965; x=1797482765;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U5wPWZaQo845DE/qK10aW6fJYKmVkCf2eA2fh3xS24Y=;
        b=1m14EjYj++poRvi3mRB8/1knwBZDOZxVR01RlF4ZQ+B9YbIBJJcVC6UZwvSPh1n4yI
         ShfXC7cVbVxZJJL8B8M0yvQ3E6eOFGAUyNod5YjcJHzBxUPp41Gi4MUlCEwt3bsGGuZu
         9kFK4gI2jc6RVVRWU2A9X5N/Fm+ycmBYVlrrNfAk6dR0VNKnaTn2kYUSykhDl5weMNo1
         BQIWlkNYpq73S76mysQAzmRf+jmDeI+EqPvgaspLmPBWc3Bz8YV2LEc14Cg9MwwO6LDQ
         2E2nSiG3Lgs94QXKXCm9nKPsGPPIYkAMRjRm93IH1onhtTO0Rkmeemcd0OdsSugAfhyd
         ATEQ==
X-Forwarded-Encrypted: i=1; AL+hErHh25ABZQVRDtU4QAjD72x/jEff8efFbgPCUYohaTDiVnHpzfIVnfShX2xyLWi+f0OSa7neXfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWq0j7RDLvW/9YytgemJg7UksUpRS4QCvhQ5qcqwdsG5MIMkF0
	7WbP1Q3w/9q/1AIvrV9A4ey2jsWckXed4AjhJ9s2TZKYV4dT6T4gFjqpDn/XWDYJcIBhYOMF5Wz
	seSz7BCOq3qlX0r3c7Xg1JNsLunH925M=
X-Gm-Gg: AZFdTZceeyf8fAQHFxWxWO80tKhJBxh+R8pmKt22jUrHhkzO/VDIZgoWi0gKxlHvkN+
	iiFs2dxmmFQx5D8hAT0eH+Y6vHzy4YSjOjP4VIEvID+/CzCBv7moydbQLsVY8sZVr5RTuksKjS9
	LQEyz/CsBAhJVSgUguOIQXNro4niTQlwcp3dXXiGHKscwzP+C2yX0P6eI83xeFRN4tQSXJ+I3lP
	4IUx2dzi7foU4zFLiAAqzcvatW2Vmiq7kvpT/7i/MuXdkcgFmXrnSOAwtbZQ+FSMenamONnUc+F
	CL0gzSkb7s6+Ky1IP+lkqCjj8Hbz8DvA6Vc++TEPgfaZJQDzFSFlZy6AemhTJxIBjtwGRFuoMg5
	ukZphtqcxpd0Mhq7hLNpozycbndxzTw1cCJw=
X-Received: by 2002:a05:6402:548b:b0:6b9:c43d:893 with SMTP id
 4fb4d7f45d1cf-6be65fa10aemr2799690a12.35.1796877965191; Wed, 09 Dec 2026
 20:46:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com> <20261209195920.2815958-1-amarkuze@redhat.com>
In-Reply-To: <20261209195920.2815958-1-amarkuze@redhat.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Thu, 10 Dec 2026 11:45:53 +0700
X-Gm-Features: Aa3M54pBliY-yba7LNqzWHXIPRxdLSjSqnlcvVdp4LTxnu6X3Dhy7UqASrZbWZU
Message-ID: <CABjBT5UKgGJYnpE_6cXkVx2XMqrXH43zGO3bhA8C=Zwajq6C7A@mail.gmail.com>
Subject: Re: [PATCH] ceph: do not copy unset bytes into snapshot file handles
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Xiubo Li <xiubo.li@clyso.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 19:59:20 +0000, Alex Markuze wrote:
> Please zero-initialize the whole struct ceph_nfs_snapfh after the length
> check in ceph_encode_snapfh(), then populate the fields that apply.

Done in v2. It clears the whole handle with memset() after the length
check and only sets the fields that apply.

> That still encodes zero in the no-parent case, so please account for
> the NFSv4 upgrade behavior in v2.

The NFSv4 change is described in the v2 changelog. I tested the patch
with nfsd exporting CephFS.

I kept parent_ino at 0 when there is no parent. NFSv4 LOOKUP used to
return the inode number there, but the other callers have always got
0. An NFSv4 client already sees both values today because READDIR on
.snap returns 0 for a snapshot's top directory. With the patch the
handle changes once at the update and then stays the same.

v2: https://lore.kernel.org/all/20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com/

Thanks,
Anh
