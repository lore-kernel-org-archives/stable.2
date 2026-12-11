Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017359;
	b=dMFDz0MC4MzEZp90MnA9DSHEakibwKWTa0aG1FR+jJZu1gJGhY2gP8EM4lngaXMEqvh+
	 /xxwlJn/k1XxtSbcviWB3jCSdIoxnZfeS4UuN6r+HLSTV8PKFenLondH3QDAs0akHJ2/1
	 CWrcltSM153guVlD9Zi1zhVhRGMzrIdu2/l3CIXnzXd+TCRjzi4fzf1aSwulhTc9ipqs1
	 wiQdVCQ0FGsfXmVDkrU2AfBUOon03buWJ67V5eQeakL3tJlPV+k++p8bsrueJ1w9YfRYk
	 1ufowEtRRwbPTGoeUiAzp4VQAalqBa6XeFKxuK1lNayAY6uIItDFoxo6K2xgbeuIRnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017359;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=o+FIYh9kEX5oLfn0Oe1hi/VPceO42yiP+E3pqV2l978=;
	b=OEZVzlo9qrLScEpscVFt44rep0y/ZVS39fiWKcJcc+SR8pl4WJNojOmS/MesbnhqPOZV
	 qCcQnzNPNxUj9lB6x6gnsodnYYzWt/Y8aEhBEtk2u3RP+/32/xdCnvwne3jtC3WikIH6P
	 Jw5+OvrOInZ2bqCSgkX29JtWkZfBZF2W9xVJiXSvYJJpoLxNON7x3SYxoyl3zDZf6bGKB
	 KGD4k16sJ8vWG/HM2qMLYgzOPJkFO3YDuOjg0xfyYnvqhP6RZiSEhmuk32lJUPRqCRyzT
	 NkGCgjsHrJ8vqPMgkdt1/L8ibj5yleNi3e5jd5gtO2t1nTMNczO7xUet8Ecv8GN7uNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b="cb3NqzP/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
Received: from mail-200160.simplelogin.co (mail-200160.simplelogin.co [176.119.200.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454EB606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=cb3NqzP/
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797017357;
	cv=none; b=2Q//ovOvRGj6IzpKyZRPo/pzGdS147e+bv/4TQ4yeK7k2HaPhV31nJRz6oPDaCHxZH+q5j1gq5aqZvWx5GxLRlM3INzCBqJk3DEWG3DL/RVDhvNZT48OpTLR8FmFulN6a28s/G1gEvz815DSCJpQ/KLVSQ+/QSMoaq7a7TP0c7Mq14Ca5h+Y40+kOGW19IWuY4H9l16BX8sNL40cabmKQm/hPjBbWqG6HquGs80Ca1drN83X1UNZirlS2xEBIhcXzx6ql6GkikQnQhk50A4CPfBvjoiwXOov02HLdG/8soGr4r/IuIpo96WfoafKLLiDz62Tq7XwKzVEn8JunHNwRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797017357; c=relaxed/simple;
	bh=o+FIYh9kEX5oLfn0Oe1hi/VPceO42yiP+E3pqV2l978=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=omJ/1U6t6eJcDzqCkrkxSRWEJ6DgEO//qmq4bnJu1+hrL6YEdEASSiOqKE9P+djBNl6im7c2u1VtVlFeEGRo/n49Qd/7RCPY+w/twetUCqVRJzZd7LHKct8jjUq45RTNckZMaFbZaIikd14z9OjydXRqHEVeJONWai9H4N7/J5YGdPJHVD59l5xyNC82fM4P37Me1WW9sIhpUu16AmvsVvWvPuU3Jrt/y4r1n7KD8mZEJaMUN4+L8wEt6QS2+8/vy0TB9WOzHVMTyKL5dHI4AMtBqflbiAjaF8TDDIXAZ6odZ3tXGjK0gdXbT+ioaOCXoAaK/9ASmbjYn6bUo6Z0dA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797017357;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o+FIYh9kEX5oLfn0Oe1hi/VPceO42yiP+E3pqV2l978=;
	b=cb3NqzP/g06eSOhJPXY6z5OO5foBQxEc3f2k3CkvAuz64VGGMpmGI0DameQBHcjtDXeZ4f
	y//R0rXIoPTiDWJrOEb0wstE/MnbBV2obpRY3IlL28SfzYfIb6WHdIaCGOOr5pKy9z91Ol
	wzug28CsNjkY8Y/oWw5Qdt09lV7nI/E=
Date: Fri, 11 Dec 2026 19:29:10 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179701735704.6.3040549551865701971.1853860078@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1853860082
X-SimpleLogin-Want-Signing: yes

> This looks like a purely theoretical problem that can only be
> triggered in _highly_ contrived environments. I don't want to ack it
> because then I'm on the hook if it regresses something _real_.

Incus VMs hit this and won't boot correctly with a standard 32-bit
Debian image and 4GB of RAM. That's how I found the problem in the
first place.

Only the second commit is theoretical, but it was the same fix, so I
included it.


