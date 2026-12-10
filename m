Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928044;
	b=GwVOpknK+OzDMHsQrPIWolAA2g+mQ3F9X2GNGOPw7W2vT4Gi1y/Iqwh6Uy+4h/ggM43Z
	 G7TmSh+3iWPtUwPgGyJGYN+Zd6dF7ssDgoQnDyN7+Y0TJzADLFuqdXPuXAx/LE4B1P4VG
	 reunC+Hl23uIZ37Crz8Z3mTKtjKlHoJbuWvJ3NYPaxlp7AyCWZOnmjgRwnWFWnKvt1yFk
	 HJaPkYcPNeU1BKRWsHnhNKHl+x0+sr7fQ6q33JMIgtJ9tQO2A4WRZexyQfv9fFl4D5Xz2
	 j4VWPo/t/qlYYq2+dxasFdzITuzK64HmcdupMj/DL1gFos2zRigc/tzTcdlNsBIVSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=izwF4cBCTdOB1cyYUcZFCVpAMgMZVtz/Yte8O+OL1RY=;
	b=ZIJXEM8B7xkO9TyxGkQU4cga4ejdNvX8jIZXKUGard8nVBswvevzKalaKdTAgwBPEhAj
	 XihfjoGz8FA4NroSc/FBpJgqs55Ug+BsgG/Z2evpZPgBE8ZOkBTxyDoRozC/2Eje3BSwU
	 LBv4adneLW8h8mICBVzoxOPjQdNUSwqg0TKirImr3H0YlHj3ftycoIs3kuAyU5Bh/MGwW
	 64mU1vS6JtstwkL7xg2Z10YEY6bf9uql4AT97ggGLj6XgMfrk3ZB6LhQ9J4bGSrPR32Ly
	 a57qz/oRPYP3n1Np8afb9qDTYlgYq/wyVakALRWKHiHyp71NHlibP60Q4jnqwTr+Jmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEyqE5M+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1523606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEyqE5M+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A6D01F00A07;
	Thu, 10 Dec 2026 18:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928044;
	bh=izwF4cBCTdOB1cyYUcZFCVpAMgMZVtz/Yte8O+OL1RY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YEyqE5M+uKIx2L6MI20+RZpqfv8LkPzcxD3hiZRgpKRbuNDEs/EQ//lZtO9dJ4zlh
	 ijOvck4WuUXncru9ZMbtRKkrFiuWES21yy4JfqB0bTGSOHuAZKwyHYVGhXNAYNHDI3
	 pZ0Ko4nZg9I+1qCu0I0WOc5JPSFW8hQA7EDDYC/m5dOkiBE1QYlsR9yWFexedimeMI
	 R8d+KEevIf4KkMtroTj74uLr4f+EKs8nhNpw5mj7BGOvDEoKpYCXkq+1QDk/r0epL9
	 xG5oaM3rZ26HmUstorc3+0Oi5MJJJleilJaUm/fjI7QWwJxgwsj+mbHca1TGlUaOXO
	 7nByBrU6j1Hbw==
From: Sasha Levin <sashal@kernel.org>
To: kernelci-results@groups.io
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	KernelCI bot <bot@kernelci.org>
Subject: Re: [REGRESSION] stable-rc/linux-6.18.y: (build)variable has incomplete type 'struct cb_notify_lock_args' in fs/nfs...
Date: Thu, 10 Dec 2026 13:40:30 -0500
Message-ID: <2026-12-10-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179690394364.33866.12181818153068015655@kernelci.org>
References: <179690394364.33866.12181818153068015655@kernelci.org>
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

> /tmp/kci/linux/fs/nfs/nfs4proc.c:7333:30: error: variable has incomplete type 'struct cb_notify_lock_args'
>  7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };

Dropped "NFSv4: wake blocking lock waiters when a delegated lock is
released" and "NFSv4: remember that the server may send CB_NOTIFY_LOCK"
from the 6.18, 6.12, 6.6 and 6.1 queues, along with the 6.1-only
dependency "NFS: avoid spurious warning of lost lock that is being
unlocked.": they don't build with CONFIG_NFS_V4_1 disabled. Thanks.

-- 
Thanks,
Sasha
