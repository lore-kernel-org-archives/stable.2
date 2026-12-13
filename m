Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192989;
	b=mg/SiHwXrYxDZ7WfY2VJGMVjreqxJv0B5IvUFY6i6CmhY5p4NxMO75dCktJoeVbFUwS3
	 90bXVkEGwKPQNQ6mmBDwfvywcnNxUfvQ8un4hg0r2ynC4toMKayQRJCi+Btm65g/lm0Ef
	 6rlgF7eZ2k8yPknZIej68z5BAYrICSO+YzeonKRQXg3bOpuS//FfweaV2IKV6H48H43Ex
	 vKLl8q2Dc784jeoNfq4fj+hXpqAyGa97cp6W7OECSvQPquNUspZG8neyWBCUnJh9rgjoG
	 khBzQPMcqZ1V9MZqoGSyohY/JwNM0LLcNCh1P1YVzCYDg4sK5LSbd9M3Bf2wLaXpuZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=USPGzkP3glUAwaKaTUAbr1mFgr8pZGHrCxqhvVQgl+k=;
	b=Zk9+iVQIvg27k0YCAk0aXnhvjQFWzz8cfjgY49WEg3OMhgD047farTMxey/g9Ki93QM8
	 JxbOXkrhZO7D1zS7muA++g4GstwUdV+OCAfr/P/tN/z9zvTKpK4JKVKdexo4mXO3OMVEO
	 jT63z+rOxIYBI/AjsqOS75N3xWmD2JcYoB8ICmZ0eJUMJFB4TK+52JhvOynfInXd/Wasr
	 KLlkQYl3F5NN8FnPc7X9E0hT5ktaki9ws7lKwFaZrc1bdKKvwAk2fzZycV+cBkXZiI/n+
	 2BGLQgy19h2LL9gYcyFa21bCE9QjlVsNkhaP6OdxMlgmCAJpGsFY8W1mI3yZuFgWuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ1quH+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E49606A31D;
	Sun, 13 Dec 2026 20:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ1quH+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C811F0156A;
	Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192988;
	bh=USPGzkP3glUAwaKaTUAbr1mFgr8pZGHrCxqhvVQgl+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TZ1quH+ZweUEIddkzKgj4F9eW5dGu8Hv/ZyBSN5qTneK1B8mCs4PuA5iH3ciDa+Xx
	 az8nuWKA+MKI3ZfKJ9l3jhXkluH4OjTqAQb0aretZex6VpoMY5Z66iR5Nyyb0+KRED
	 jgmPpXvWWFcG4PxgXmCMZEnxOUmKp4y6frHIfoKBPWZKDZ+VARJz2lZW0gm0EGrEmj
	 uPYj1MhUJ12ZnPqRqrOMPMe5JXwpCngZ+nBzaoSFJj1mKI7oq0Al3H6VZTgawLpdZK
	 xwJKEGWQpyTp8pEcJUHSW/cNEy5x8zJMmjavi26D4IaPdQ65++TbxLTZ53c0uoNheS
	 AsAY00l/uPk4Q==
From: Will Deacon <will@kernel.org>
To: Jirka Hladky <jhladky@redhat.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	kristina.martsenko@arm.com,
	luyang@redhat.com,
	dockseed@proton.me,
	jmario@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] arm64: clear_user: keep alignment padding out of the zeroing loop
Date: Sun, 13 Dec 2026 20:15:35 +0000
Message-ID: <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126161526.1745191-1-jhladky@redhat.com>
References: <CAL2CeByu46f48j8O9=237fvhpPUCsKjOZkFuuHU3xrr3wVF5Eg@mail.gmail.com> <20261126161526.1745191-1-jhladky@redhat.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 26 Nov 2026 17:15:26 +0100, Jirka Hladky wrote:
> Commit fe59e0358d9b ("arm64: lib: Use MOPS for usercopy routines")
> restructured __arch_clear_user() and moved the loop alignment inside
> the function. In doing so, the loop label ended up in front of its
> own alignment directive:
> 
> 	1:	.p2align 4
> 	USER(9f, sttr	xzr, [x0])
> 	add	x0, x0, #8
> 	subs	x1, x1, #8
> 	b.hi	1b
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: clear_user: keep alignment padding out of the zeroing loop
      https://git.kernel.org/arm64/c/0cb8169f600b

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
