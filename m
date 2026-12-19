Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655708;
	b=5lj7o+uTfmwri1nPAaDcz5LKzcCLLQXqD/09+D2/t4x6weyH95Ciz0en5+Q7AQJCxS8w
	 zWIKS1XSqmiu5iS5DBPSkHhGv20x3JwYTkPieUKT0km3oCJwtoBowLAvJsDUXatUjTgDU
	 dZscD1YXcVZnH62EXpMXqj+SAA2CJVVeIXX6dKYW3pXOE3I2E3veOPUZVSXP+fZEm0QYn
	 HXBc4wbWa8RjjcMcOej2iOTyDCHmgNm5JL+BjhPIOSw9LBFhUrBO8wkfkHqa9rNy8Pk0r
	 OAIeaEMMnvalHsLqYqO6jL8wK7O7If+4jFdO0AC0IANIac/yJWeC2tvUza98EbS0fPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
	b=08KMFiUG7lJT0Hnyj83dxp6pMfDNbWekw/gqeq33r8l7CVDeXMDsRK8VCGMRsv/t5lnj
	 ZaVuuiEcKtjXE60eMKAfIntDwEU7zrf2ioEopb8fBVMNK4TRBkvnKpzz2hVxoI0adHb9n
	 ComE8xfQAvsaPh5ZT+l+Vaa7ZZhwCRTQaNBUnl6ldIhbHaNCBQbovGj6R1kmoYQN5/V5o
	 i+tXOeald8A+gDltW+AXJqKOz3leA71NXfRUkTiocXiYZ3Qful650aN0VrBpUkSEMgrJO
	 pRI3WUER+C3zJA0DH5sRFfBzngHkUzl2FgOm/+cCZst79kBv7o5a5+Ty6oaXpTVOdTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NheduAZm;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE5D606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE5D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NheduAZm
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b8b7405d17so792439a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655708; x=1798260508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=NheduAZm4VanoORMHNqQXAKtp5Fot2lk+IELT2aGmWnIH/X7CjfGofDA9qrHfE/Bk/
         GA3broNH4Ivb/XRp5A7GPHhP2/sBPGkTgbJGUUz4MRwHgE8tk6btqpn/MZZg38WY07ph
         JOQoyi0kCg2M97POJn27O5Y4NVr/DbzIBMH4zGKoEnOkLBLuQjf9QWpVFkQtQi8hSH0C
         yoNX1lKDdx4ruvvxc8i64txIJWG56NrXsxGDBW+PYAvOfmt0NjxOub5op3AVt9SEsa2l
         3v9Q2c+7s+nXp8pQ1IZTbuaXlWu4jvZnyPffNql8FxlH+YkYjb3XH8YbyMYFZLFzRqkS
         x29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655708; x=1798260508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=KC5vw+2kK5IEk3TIkByFLx4P1R9VC7sm7nCZJdTDvCqPJIXKat/nfIxaQjGjJDTy4Z
         FYgIXXrUa/MFK5EcFRW3nw44jfGY805bQyU5pC7uSPeWc27I9JxaX7z/PjHvFKNrYkeH
         vJAeFQgREB8s1sM6Bz8TVGt+eabslbO7ztmh2p3nsSF1hi5qFFlBfn6z+1U5X9B0PkNA
         bXjtbsGYu//x4t8edCzm7xirL46K2OWVJvMH13lckCrfckggh0jN4whM9aiOtrvvGJRI
         lfKa4U2IdLTOh8YdHJ1R9jWR8uTtto2qYaqBTIogCIOvUCwKviNN7Koy5kwJzSc7QVTG
         /uJw==
X-Forwarded-Encrypted: i=1; AL+hErH93iBIsMyvGaJ3toyGCZYVgjN/fU4pe3NJRX8AFY3hPGE4PZpm6JoSnNHMG5rtX/fxeBsxLqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVk/JNHdgMk8NwCnkQvIw84TYo8UgROhf6w5JaeScfWAfvHtzq
	6r7Y6jOttVeLR/9G/91B0mxq2CmHCI3vzY1C4eoU0FbVA1+HHzIJFhlA
X-Gm-Gg: AZFdTZelB+6k4duN18nRpDIZKSeEanQ+EXentkdg0ZMuqz5tp+N2Lc857mTb+5plZYo
	bz83QD1Fumyubi2iZk+oAJeS60GlUzbPT1yd0JnzevGaMsNyDe7VK2qhG0NJ5VK2k2diBxuxxyQ
	gCiXBwDjxsIVZw+I8yLlAfslF5nC5Viz+gNEhhMw1uN3YMeMBoZOtBjCmrFEtNmPWCDyO6D/uUa
	3vus/vG96MUsMpyqmfzTZfo7YNVIdJzzQE9RHa1YLRU8tavAP+lYZKWyEHiuF84C8zvrJv9ZxwR
	5TxAPz/YKfU3i/rs8YVUyYdNgkNQqFIDUlMgwl6TNkNdKzph/w86RYyzm6APDzWSqcmy3r+mOlG
	GuqRo/VQdw/M1DGs/A66y9VtT7Uf+93fLJIbMMezMXFDefV3R4YObqXKWmuA3Gpp0k75Vw461rW
	DBGqjHzG5kCbgKP+/aDBJgUMIaoxrMPLoUmPk/J7a40Sc+fu7Ma9CNRgWFDTV6WgwKxnoBO8VS6
	zEalhPhObZ2McBVWizW0LYiLfcBCjnmAbUW0AKM315io2spoLaKyCv3BjIbfkoJ0vJpov6eRi29
	OcoJxX5/doK67l0hNzdjr2VCm7C5zSHHc5WmNvO8IeTokMSzGxBYvLrTNI0=
X-Received: by 2002:a05:6a21:ed12:b0:424:9fc7:c5bb with SMTP id adf61e73a8af0-42cb7979428mr612842637.69.1797655707549;
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm485658a12.15.2026.12.18.20.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
From: l1za0.sec@gmail.com
To: cel@kernel.org,
	jlayton@kernel.org,
	trondmy@kernel.org,
	anna@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	horms@kernel.org,
	yebin10@huawei.com,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] svcrdma: allow initialization when sysctl is disabled
Date: Sat, 19 Dec 2026 12:48:18 +0800
Message-Id: <20261219044818.3929348-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

When CONFIG_SYSCTL is disabled, register_sysctl() returns NULL even
though no registration was attempted. Treating this as an allocation
failure prevents the RPC/RDMA module from loading.

Only treat NULL as an error when sysctl is enabled. Always destroy the
counters at cleanup, including when there is no sysctl table.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: ce89e742a4c1 ("svcrdma: fix miss destroy percpu_counter in svc_rdma_proc_init()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sunrpc/xprtrdma/svc_rdma.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/xprtrdma/svc_rdma.c b/net/sunrpc/xprtrdma/svc_rdma.c
index f67f061..bfa6741 100644
--- a/net/sunrpc/xprtrdma/svc_rdma.c
+++ b/net/sunrpc/xprtrdma/svc_rdma.c
@@ -213,9 +213,8 @@ static struct ctl_table svcrdma_parm_table[] = {
 
 static void svc_rdma_proc_cleanup(void)
 {
-	if (!svcrdma_table_header)
-		return;
-	unregister_sysctl_table(svcrdma_table_header);
+	if (svcrdma_table_header)
+		unregister_sysctl_table(svcrdma_table_header);
 	svcrdma_table_header = NULL;
 
 	percpu_counter_destroy(&svcrdma_stat_write);
@@ -246,7 +245,7 @@ static int svc_rdma_proc_init(void)
 
 	svcrdma_table_header = register_sysctl("sunrpc/svc_rdma",
 					       svcrdma_parm_table);
-	if (!svcrdma_table_header)
+	if (IS_ENABLED(CONFIG_SYSCTL) && !svcrdma_table_header)
 		goto err_write;
 
 	return 0;
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
