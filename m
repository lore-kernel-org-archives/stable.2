Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459512;
	b=vJ/S3q2bCe4C+awoy9sIT+zQEfVEWG+b3O4a4VeWk2HsNcP/Ck40fwhHJ/bC0BjnSz0G
	 AjMTdlbaqN8KfyBIJgS+6SxO8Zsp7WuzTwFj4JzTxGRYuLIgYzq/BmE/1hItVXMN5SfVq
	 n2lmIRnXheGjXNfg7VYPJfRBtxbJYeMoWRhkqS1oIHsHIkm3OH7cdnwpUiSekV/cVIx80
	 mCn/sSPQQ6xOZ3nNmooGwoCSQuR9quMJ3awCQFvCaXSy/OP5Dj1reXnYal+Ihek9IhUdk
	 +k0vaB/xZ4vIsKJZ36Pq4+l+aT62CaaTKIILbxwyUVR2dlEzf/FcLt2ZWK1yVeQBbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459512;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:
	 Date;
	bh=mbv16LSo+YI3HyvgMaDpCS55At9WsIV1ekfmqwWkXSE=;
	b=rXusv9Z66R7wrNuxSPlIK5wDDZVJzcQcGgXZ/D1EI0k9pM74oD5esGpjmSn+NgtGreyP
	 haqZhA0WxWtvZYJpqKWRrsLSV+UgFgg8T5kKUBjAcAb0bzpcm93f1v8M5AmTj9nc116EM
	 rlO0gSupEF92lPWeO0fSrHHS/RyokX2LDL2wLiBX7dyK9wbHytYmNX/uW706BrP/b9vjB
	 KkNqugS/E5w3qSaxGGJJmw7aVWYSPbP8BpI5ifcxT+kV7405Jj/pIYZl/X5QLt3xX/A0v
	 0El62vsRqjjI6/jsatK+ZiMaD0rAml4u5xU+1B+B9FDLVc3xY/DlfCgkhTdmC976W8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Wgmbzc0N;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17360606A31F;
	Mon, 28 Dec 2026 12:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17360606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Wgmbzc0N
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 98382C92FC; Mon, 28 Dec 2026 21:05:09 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798459509;
	bh=DR64v5yj7FQ5rYSlZ+5/298svA1L133RYx/Bs8FHlyo=;
	h=From:To:Cc:Subject:Date:From;
	b=Wgmbzc0NmqgeAavvG3mJdqNnWlSJJganKqegEg/bT8zWJ4Xz42HsK2GcjBces1ST8
	 8GivwbsgwBqPd/w4OO3I0S+JRRlFKH9NKpK3U9NRrn72bhp6j0iETjzah/a6V/IG/h
	 8kLWDa4vvQrFM2/zc8biyo+SnG6mw2HEuDQlhCoHnioHKnj3KVbPtsROL1Zf4uLvFL
	 a/HUwn4+729BZWe2fJyg0hztMhkbV7AgEYYdAB8XrMqlDUkPvOqKHMD4v/Yio8kS8s
	 /JR00sVBreLh93Zk9keQYgQguXetqx8UVOjl97gHTtFkGZ617Sd8B2FtqUBZv4oEBb
	 xBCp2RlMS0w+Q==
Message-ID: <20261228120507.stable-61.43985@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Erwan MALIK <erwan.malik@dgfip.finances.gouv.fr>,
	netdev@vger.kernel.org, zakinko@snowrabbit.org
Subject: Please apply 9181d6f8a2bb and 49d14b54a527 to 6.1.y
Date: Mon, 28 Dec 2026 21:05:09 +0900 (JST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Hello,

Could these two commits be applied to 6.1.y, in this order?

  9181d6f8a2bb ("net: add more sanity check in virtio_net_hdr_to_skb()")
  49d14b54a527 ("net: test for not too small csum_start in
                 virtio_net_hdr_to_skb()")

Erwan MALIK asked on netdev on 23 December for the second one in 6.1.y.
He is away over the holidays, so I am sending the request in his place
rather than let it wait until he is back.

6.6.y has both. 6.1.y has neither; the second one fixes the first, which
was not taken there.

Without them a sender can ask, through the virtio net header, for a
checksum to be stored in front of the transport header, for example at
the first byte of the IPv4 header. Erwan reported that on Debian 12
(6.1.195) with Open vSwitch this rewrites the first two bytes of the
IPv4 header of forwarded packets, after the flow has been matched.

git cherry-pick takes both onto 6.1.196 without conflicts. I built
6.1.196 with and without them, with no warnings either way, and sent
the frame of the report (two fragments, csum_start 14, csum_offset 0)
through Open vSwitch 3.3.9 with a conntrack action and VXLAN, from a
tap and from a packet socket. Without the two the write is accepted and
the header leaves changed. With them the write fails with EINVAL.
psock_snd.sh from the 6.1.196 selftests passes on both.

One thing from the history of 49d14b54a527: in April 2025 it was
bisected as the cause of very low throughput in guests on hosts with
bnxt_en. The driver was giving the wrong GSO type, since a7445d69809f,
and that was fixed by de37faf41ac5. 6.1.y does not have a7445d69809f.

Thanks,
Showta Ishizaki
