Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219360;
	b=G/sT/KgV3dNoekcnGZ2iqxXAsTbmvACxsYqcVuDvkXFW7sHftaol0QExA9r4FKC6i6Lz
	 Ikxc1dpiJ7DK9NIp5eDVDsyQ3RWhyrwDibDqTEBK6Qr1acx2V3HWSLbaw9krfdxJosy81
	 /oN1ud8rsLLsPzJsSjN5kV6HiFjb5QC5Qt4ZD2LfqmBlGuDS5nkF1i7xJeSEVyNc+8mo3
	 KmnGIb68b4yJveDGI33hQC3BFOuBNlzbc9tvgYl67GwRLKQzARjDEwRY974wzyX6UmHfS
	 TfoItd6cEL6xHz47Ix/3Ue9NzzBC2MwGmgLpLZYFvYLO4hWgRn6yuC+Z9l42R3h3MkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GmM6r2eJFMUk/+sw7gETHBDi3zrTC7kGAHxBLph+fe4=;
	b=t++KkqaLNIfEiDAsnl9jyJbaLnhm8HAaJQuVyhLo3yUy6RcKfUVYZES9e2sAvaVDjAfM
	 KqFzZbLCn2v+zbhM1bvritoLtbOFGgocfKCzw+g2+SOzYjRbHrPzT8enRXnZ4ibmi5XDa
	 tAoi9gj56cAYPlbxZeTl3eXC1sWfR2X3YpnmlkZQlHPIDZqSGwweV1g+35OiK8Q/sJHlw
	 n+6+Ckeh1fj5gTRpHMCyfkGwu+3F1/ia7ktd63+OqGs+cayIvb1V8lKp2SSnrAMkmwSx4
	 sHB2qT3BpwpDqpiqLqRGBdCzycXXmxS2u1KC658EWuwWNbWdY2souo/bFDn7vY541FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwCBw23E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD66606A327;
	Wed,  2 Dec 2026 13:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwCBw23E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C261F00893;
	Wed,  2 Dec 2026 13:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219359;
	bh=GmM6r2eJFMUk/+sw7gETHBDi3zrTC7kGAHxBLph+fe4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iwCBw23EzzkuZtrFMirRWrMovsh/PZ8x6BZcVpSWbX4DBBTw5AUtCOfibQ6lU+FFp
	 IBf4yKZJdID0AQnyEgo5indWabqlI1wbLQotghy577C188xK4i9yNLFbegp4Ro0C0x
	 Bw8tp2M3tzZRA6jDjZDY+mvTVVj24BBcrvwFYGA5K/oA4uMbXjg8ttCc2y8Er1zz+j
	 e735f2KasVTeUujxoXSTLK/cr2wQpYxkBUrFupKuRkqonAT0XnXJjv9xFfmg/oYHd4
	 mNTZuk4vBTjVyAARSB7AIeUwFo38ry9PX/eow+Wg+lfcdeh8BkZbvS87GvoP9gATK8
	 lDMyTcpGNXxCw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	jbaron@akamai.com,
	linux-mm@kvack.org
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct pages since v6.18.51
Date: Wed,  2 Dec 2026 08:48:32 -0500
Message-ID: <2026-12-01-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201180905.2170289-1-jbaron@akamai.com>
References: <20261201180905.2170289-1-jbaron@akamai.com>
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

> Reverting these two commits on v6.18.66 fixes it:
>
>    git revert --no-commit d73f79d1a2c2 daeffb841bb9

The revert of the c7bde43f6daf ("mm/hugetlb_vmemmap: fix incorrect vmemmap
restore in rollback") backport is already queued for 6.18 and 6.12. Could you
test 6.18 with only that revert, keeping the c0b495b91a47 ("mm/hugetlb:
refactor code around vmemmap_walk") backport?

Once you confirm, Muchun's adapted fix
<20261130035130.2441486-1-songmuchun@bytedance.com> will be queued for 6.18 and
6.12.

-- 
Thanks,
Sasha
