Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083692;
	b=c9RRQtek0TTlSGt4YYlp4Q9xhmcSBW9C45vLWSpw5lALwHC04qhezAScEU6fvu9zXnAb
	 fhC4PuPPk2EfYtqerp7N9KC1YTwKtKt8UGh1Q73wzQeDpQqHKb2uY155pduEyfMTnofmX
	 WBtVghkqKbd4FCmJeZz5FGuwG/D97ueFbwnChCYWJHhiMsmHtSHBlkooFv40kC4rXZJAu
	 5oxf04yr+zT2zNth3Gp2r4fHpA7sXaL7SITxI4z/PQFrR3ShFBZn4zN6EAZeLXPD1u2aF
	 juNyeMJ2CvoiXWcefSavJxytbOu1XdCsHQnG4wah3TJ7QxzDCb1GLuFS7MYuJX3zZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0ij7RT19HomxKfjovvu1y8xiYyNJoCYFNDiB05lQdfM=;
	b=YcynOwfygf82e6wTOVjcKJ7iT6gXa5jcERupr0UZ+GiqZalseeKyS+xUaBuB57criSrl
	 AaDyS1IESRwndGwtbd/8T2gvzMwpWFsqv10AoPzKRcLdFrw8SZk439eZ2ldKvTidlVP9k
	 FSK3XRKmunxnfzXQYxkQDbRZbr72WtdRhgG81BZiql8Kyfz7GdfEMTuzGZvjwmCBIc2G1
	 zQsvBj5Z/zOU8AUmZLOzqFixXXo9RtqO7t72oEF2m5dKlIrl2FVjJDhvRhgoWKgIyqzQ1
	 jsWYDcMCCvNsrkNelkmhdpsFbhUM/NiRIWeE2e69/gmitO+xzq/4I0kuvRzZX9D4XbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+VIjJQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39195606A31A;
	Thu, 24 Dec 2026 03:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+VIjJQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD7D1F000DB;
	Thu, 24 Dec 2026 03:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083691;
	bh=0ij7RT19HomxKfjovvu1y8xiYyNJoCYFNDiB05lQdfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+VIjJQodagVoZVber12CHR7SBbyNveNr6mOk3Vlg4OWxQa9h/0i66L+4obRiPP57
	 nn9pCVL3222uPSyFjwcuffzcPiuZp557zjjPAJUnYth3KIuK1p7POE5ayvwG3PX9++
	 x81Z41nTytAd6+o0OZpsdYFGA9DlLFAKnWjzxWfiS/vm+w446hckEH7SUiWldEAcI7
	 uCAI+xLE44BnrED86uHALPgZdZRrZvwti4ELN1NlDjyVbFUDAdbCO7g4gjqtjOB0Yy
	 w9Hr92b3JU0Kh2b/EhsssJ+bgNPC5bFWWCLdfZmpFUYL7MfY+GKs+Jvs6gMW9idOnE
	 3A/WxRsrpll1A==
From: Sasha Levin <sashal@kernel.org>
To: Bjoern Doebel <doebel@amazon.de>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Chris Mason <mason@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christoph Hellwig <hch@lst.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.1.y 0/7] Backport of the pagecache folio refcount limit series to 6.1.y
Date: Wed, 23 Dec 2026 22:41:21 -0500
Message-ID: <2026-12-23-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222132225.1175764-1-doebel@amazon.de>
References: <20261222132225.1175764-1-doebel@amazon.de>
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

On Tue, Dec 22, 2026 at 01:22:18PM +0000, Bjoern Doebel wrote:
> this backports the remaining pieces of the pagecache folio/page refcount
> limit series (David Hildenbrand) to linux-6.1.y, completing the series
> for this tree.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
