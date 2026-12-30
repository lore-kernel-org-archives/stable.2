Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663514;
	b=bHDrIR6vcmJz0dW6LZb74atysQTDAhFWXi6tWQuXvSMgG8mVLvMwabj4RtqPFGYBxJg1
	 KyYSm6JfmWDFFjJpX272CN6QpTfBGGvvvw9mLUEEJbyLR3zeIneOfgL3vMp9v/w2uS0k9
	 ARH6txw3xiGB68G2uz76yhdy0tJHqAFCMPIt1t4ZcZp9rlTQCUlOpSRZefA4Zw/2XyYlD
	 VqhjjTPRURgHY8fYZrUzSvneGpJ2BFzKzmLPKa9J/bvtZYQUd1oPgqsqav1ser1KKjoQM
	 ooRqnqkt8FMpP7TsFXrzZQl/PSGAW9rfqxXPjI3Z+vAqLHq+bRjYdJQ07kkczGilzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wkHhTwgXJsHHhoFsx+Eeocseze8nQRQnzEQVwedlEzY=;
	b=wZaGiEukbownrGFEpvuHXQE95rj/oUh5Y28aP/vzDBx/OOZLVJBYu87i0mWxCok9rKJU
	 DaPiJNC6N3lHD7OD6ZTxGqF8UVKrRkyJxY1RKRhqD5cpU0cUtPqvFk0JUQk8LWeTXLe+L
	 x7W49vc10w9jjgjBHhB6v756brh2qKislu27cRlpE5yZZL2KUVz1ScUIjZy3ILRQhtcGD
	 EsbZJwBPH2GNraMJ8AqjxqJ0RsjbThAYbI0dk705j/71uN/VBr8MGxV7A6RPbtJ5vd4on
	 L94qfh1uGwk8EjEHtrbMCsQeOaX+HdwPRCuiTfX0CKGJJe0HY+aecTUFJCXkj6hXgNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hc3Pe/wU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A85A606A68E;
	Wed, 30 Dec 2026 20:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hc3Pe/wU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E081A1F000E7;
	Wed, 30 Dec 2026 20:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663513;
	bh=wkHhTwgXJsHHhoFsx+Eeocseze8nQRQnzEQVwedlEzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hc3Pe/wUQKd2fSzJyQoY81JNR0oOttml+5QCLNtH2FptIXTCFDXniIkv0CCvWnpzx
	 /UGGdG/aqgW/t/lxWC+Q/bBn2Ac3hC9TsPoVy3f7xaP+S/j7SOSCw2tyWTDJ6vb55h
	 z94OpX9ojThCK1rM4VcZLzhrYOadg3b+Ry6jIaUFIxZAhvmnCU7O/4U15AqPn7aWac
	 L3HmpfjDnqobFcb7gDxjsT3DyR99hmxezlHlFqpK55kxd5aC2mC+3+m2waZUhZoTul
	 gspCi02WktzpJlSPg/VDC4daFDMN0fFQ2l/OCrg/rYk+WByFxQdY+pp4aoYTvUTNLE
	 Favy54MOFROHQ==
From: Sasha Levin <sashal@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	hverkuil@kernel.org,
	biren pandya <birenpandya@gmail.com>,
	dickson.wu@certik.com,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 6.1.y] media: cec: disable delayed work before freeing an interrupted transmit
Date: Wed, 30 Dec 2026 15:44:41 -0500
Message-ID: <2026-12-30-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-6927f715-bf89-41db-b141-1bc0ae82a919@google.com>
References: <nh-6927f715-bf89-41db-b141-1bc0ae82a919@google.com>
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

On Mon, Dec 28, 2026 at 12:00:50PM -0500, Jiawen Liu wrote:
> diff --git a/drivers/media/cec/core/cec-adap.c
> b/drivers/media/cec/core/cec-adap.c

Your mailer wrapped this line and two of the hunk headers, so the patch
doesn't apply. It also carries my Signed-off-by, copied from the 6.6
commit.

The change itself is right for 6.1. Could you resend it with git
send-email, unwrapped?

-- 
Thanks,
Sasha
