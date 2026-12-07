Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662206;
	b=4RiS2xvvcjUQNRYLVVEJm9Iv+CJnGiK1tp6kD+wMn5dClV35HRY9zWwLH7kGFIQj/Kzc
	 MQfNYm1W88fkotFUicFaEPHNUuiI43SrIq1MmqpO8ehy/iopxahE/xRfxu2WDBHxXHeL7
	 1AL91Y0WDb0VqMdOjxti4jr8Y6VtM5elmspl7J/cqmW4ydNN9BtmhQd3YolhPbnj+2sKd
	 JBVOjxV/cu5vNwGPUIprAWm8HV6p3vN6DFNZL7AnmZlfuOFCEVWg4CVv0zN9rwXWQbDqk
	 YXGuuiqUz6rScM0I+SQWfBlG3oJxzqaa5wxDA5ANlLVRd1HuzixiWBS/qm/tSE8i+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662206;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z0Z/UpmKKUqENmWbulhRf2VIx/LfypHjLzEZWEkIwPg=;
	b=iymw2N27ef1G08cmnfaDvUDqS/lXaT02EHxAtIkNICTTvGJ+a0IIx53UNoa9ZBNRQbCr
	 B1YoSLk6xNMx7U4i/Biz4mfelHMwqYRpsXrxCdFCCYAoRnmB0iclgrCgHQJEZ7skx4VhC
	 9nsSlE7WoC5Cq3PevO1akL+tiWaytfMKJButaQ+41ergyCF4qP7YekTT9aJ3kmm4ksTuv
	 b7/CPfmB3dZIhsGigaK9CQlsVWEMhSSp4YmsHYgmvPUKIIAZkc2HWmBIQy2I1JMS14/wl
	 r6iW35DcnnVZFqvxnd7aHFbIwzsau8T6YCCXWsinkack+4SM/5PjyP1EaxhU63vNBew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kq2eS+sf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 534F1606A326;
	Mon,  7 Dec 2026 16:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kq2eS+sf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9FAA61F0093B;
	Mon,  7 Dec 2026 16:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662206;
	bh=z0Z/UpmKKUqENmWbulhRf2VIx/LfypHjLzEZWEkIwPg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kq2eS+sf3rcJ42K3NRQLDwnRjIHpZF9gU+7bTPAU3LvSecv0kIWhx5z4pFPmjroF+
	 sK7UEb1s0d1FH+zYF3cyFNQQsrprLbkxe1LZVORYT/u6THFS7YqQIdw1RLzGJDuQhY
	 SXab+6xbreVZMHcn34K01w4gG/iCIn0S+RmyPoTiikJxNTQVPF48n5Uzz1vpO1D4Dk
	 sTPTqt0EzAOT5LZEMmRofpDn99v74HQajAgGdn0JeCsOpl7AzAUmSJbR+59wH65jqK
	 0/Z3A2rqe6T5vSF15uahcAKeKDfCtDQmFn886ZbHwXFaT7IER7jQglEXHVY7rRUZ6+
	 wNqG4jovieOSA==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>, HONG Yifan <elsk@google.com>
Cc: Masahiro Yamada <masahiroy@kernel.org>, linux-kbuild@vger.kernel.org, 
 linux-kernel@vger.kernel.org, kernel-team@android.com, 
 stable@vger.kernel.org
In-Reply-To: <20261203191820.2576904-1-elsk@google.com>
References: <20261203191820.2576904-1-elsk@google.com>
Subject: Re: [PATCH] kbuild: serialize scripts after scripts_unifdef
Message-Id: <179666029019.634644.7658809424373409366.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:18:10 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=710; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=APkGEHZby9NdJDnBe+pxpMW/0UUaSqowb6bD5V1AG6E=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrFtxDYEAUcbgyTRMBd8ssi5CVDZY9cIt7eav4Y
 gzAg96aiUqJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxbcQwAKCRAHUgpwFiYS
 aWK3D/9br23wVazoBlGqUWYvWa1ChSUApa6GECt/c3FneQl5waDbAfj+HEei38uF3bW+qfjKGOo
 k9DktztGVUYKhWDNIJHRV4ZBLBAdPuSmE/v9BDWsmyQAJIFIgpBTCXYyzmaYcGdLzm9Tqj6QERs
 XtKv3JNwlusBSY1Zn9GuU4HyEr5DNUQYxR0wet9hczL2IbYxcSd+n1duQ+xWmra92Kc4ZutE9Ux
 U/RWUIKXuVXkEjRU67dabNZXymOavqY9wNfxoSolUG8j65Lhg1tSY1O2b3jRFaJHvXzM200hC+o
 ZwU+fouawlHWoTaMWXqad/u+Q7kA7E2GU4oA1Pf0lVfC9y9IHVu5c1sxXNi/OV6rUirSpLMt4CE
 4G2Hf+uajghmOsVGEOw9k+UGXo6AUUlbAeBk0pcUojQiUkWSUVzrfiUZU8jiMKve3QXQkpKzb7/
 BK92lQIPQ9cJJvJeEof9dycTaJqUSn2f/dINizZG7leBhW8bMnQn30hkbmt9d7QBf9mm/GQL9dQ
 wQlHv4CwZIMqEib1Npe1g94mDA6sPdJSrOPWFoPLBq5zlkZznDX37Y9C1PnZUiFOsVkWNt/Iys8
 4tGAT3ne5++kLlvL0mZ9TbuAX2O7mf7BlJDU+JYGaGWsblgl7jHoF1nmKco0DrGSKWSoYZIEtwy
 OeF/Ej9FuluEIEQ==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Thu, 03 Dec 2026 19:18:20 +0000, HONG Yifan wrote:
> kbuild: serialize scripts after scripts_unifdef

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kbuild: serialize scripts after scripts_unifdef
      https://git.kernel.org/kbuild/c/8d730c7b

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas


