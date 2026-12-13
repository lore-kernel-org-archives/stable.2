Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193010;
	b=rJ6poVIfa9N7pin5hK461QwFIyJdv4sY9WvKZKMVGA4VODUGWGl4Zny9E7HGc2NYt56Y
	 WWcXMxfCVi8V6cF3Lkk48yKaC1BXL/9QI0Qi8OeWkyx5RtwRhMAf2wPjdr6t6JvV5xUjV
	 XeyT0JWREHnFIwFCf8CtYN8ifwTob5cfOknrnsMEjzsGHrslYzALst0W+4jfSWSpWX7fa
	 lZD0EqIQZh20RfwUgfiKUnIjzkJFDgUJBBu4+lFWv/nRGilPBvVhFIcgiKKB+Eg/0AZPN
	 MOOF9BdvtEk6moa/xZPuMZgVzZe7bc0nWWDaLWpag7xvQT+cg0EguQwQNe9aIb8S4mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G2HfT8oXxTFq9hOFOrNOq8FXRUs1qoXYmV0gFmvzXOg=;
	b=ojeuG75m7cp76KdrmE+td77O8MHlVlLThmD+hvKytD+mjkYhmoxkURKUp9jb02tzo8tm
	 PqjGoc5xGRX4hSzCET2lyY6pKgemax3HS1aQCVz8zojeeVSVuxbr5/64WBZZgaMPYQIEo
	 1yOedtKgLW16JWmVofllP7odn7CvgM4sfh+hQdKU4HIO5yL7H1lp/c5khYBwxbaPWp+In
	 NFjJWQUv9qmT4rn3PCBjnD+tyNXA73iQ6h/21jRqDLK2kUwPyTGybtzKn/OpxSKIGDwVg
	 911j6KYSpipfh3CNRWa1cGNT/c2gZXi01KK17j1dGhLj2CtTpLRQLK1GlPtZGDovkLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLxh0cn7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F07606A31D;
	Sun, 13 Dec 2026 20:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLxh0cn7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4271F01562;
	Sun, 13 Dec 2026 20:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193010;
	bh=G2HfT8oXxTFq9hOFOrNOq8FXRUs1qoXYmV0gFmvzXOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLxh0cn7dstqMNG1L1BDdHxeub15GvCe74hmcZX/ZLEpt5Ln8EX2X34Buq1icTwc5
	 0j4Ag+HHmLRECLHSpKUak07ZbQCPFt11nG/9Vh+xUnMbXNJaEwSFizewTfdMg6/FhO
	 xdQq3lzFAFaxz0XCkWRW+IBS6o9MUMI+aS5smKFJa960i22em5SLaUyfwNIOSYhUlq
	 1Y2IZGqyN06Vg261dS3UhcgSM1OcNEvXRp4PcgafGLdcf7fAIszWT3SGbxCRLapJX+
	 3dpLHTbX7Y29EZySNeDDMbQ6hDJejL69Y2F38YJSBHvZ2KuVLKxxGSz4o163csSu9A
	 /5/+cxzqkNNTw==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Nilay Vaish <nilayvaish@google.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	david@kernel.org,
	yang@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: hibernate: save MTE tags for all pages of a hugetlb folio
Date: Sun, 13 Dec 2026 20:15:43 +0000
Message-ID: <179717995830.1338142.14885347951125843536.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211002150.826553-1-nilayvaish@google.com>
References: <20261211002150.826553-1-nilayvaish@google.com>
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

On Thu, 10 Dec 2026 16:21:50 -0800, Nilay Vaish wrote:
> hugetlb keeps its MTE state in the folio flags only:
> folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
> leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
> every page of a tagged hugetlb folio fall through to page_mte_tagged(),
> which tests the per-page flag. That is false for every tail page, so
> only the tags of the head page are saved and the tags of the rest of the
> folio are lost across hibernation. page_mte_tagged() also warns when it
> is called on a hugetlb page.
> 
> [...]

Applied to arm64 (for-next/mm), thanks!

[1/1] arm64: hibernate: save MTE tags for all pages of a hugetlb folio
      https://git.kernel.org/arm64/c/f7f07e6f9999

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
