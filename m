Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612221;
	b=i601M8Irvzgv9SpBtew2e6WMaZCu+H1Ghdl9bvXo9G6/qpWfrLDjHnYvvHTeewU+ZQKX
	 SgflQCPq+09VKaW0EeyYC5mSj1KPKJJGu+0W+PU/6bIaocZauwH7Bus5qL33E/ST/rXz7
	 tTVLczCdAhAlXyEul4shFsLShrycq92Oh7p35oFZiZEgAuTwrR3arTtOG8PUhuiCC8AK5
	 gb8HHvSGjRFAxiE991r28clXJ7hCAQoNC8TAdD+57GJ64ZHQdi7o65iwVaQ8NomG23ic1
	 8WEPbqOrBoIGqvSX0qLTDhIU1Ftai5B/c6PIhwDtMRqTceUFnBa1bxlttyD94COGWkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612221;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y6xcHP42M/bMgNMNbFCyElYe2vdTTvQOrMK4AFbTc0k=;
	b=xFzkurnF+Xm1GkzJPDaILS0aqQEXTNCF9Se3UtLP23nLRLj1zq8KKUDT/ClTvNdrXuj9
	 qj7NLMFw784Vjfp0SrgT77YR7DTSgwVRPxzQOlNW7yt6n3SUKOUoXIcYx9ChmsCzyHVqm
	 sotAcbgMSctfahetXN/JpMXSC4pRXrDwg2zqTlp3+rrFEvrg4DaDyblvxXy4doADpFR6z
	 4DElnoGxkAlRNw1dQygCt6VmKGY53cvV4apeThHFmAf+SriWKxjGeMrGhcLz3aVz5CBjN
	 VcyJNAsmjA0hGYmaUwsbMq45Hh8jr3FJ+qqItS/OTcpc4g8n0y/Ckh+luiLU3Knt6hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jakejoyner.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66145606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66145606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jakejoyner.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-35159e0092aso290671eec.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:57:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612220; x=1797217020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y6xcHP42M/bMgNMNbFCyElYe2vdTTvQOrMK4AFbTc0k=;
        b=dydff8Y3CPQW4Yyfa2uTR/XVxdKkk87SdrbHGGSLGuKKpeWqca20lWQ4zl121pmUlb
         iXLwtcqhVzi5/ok2/yc/mhP1Xs5Z0YRNthwPZwuJjquM4WLJoPN7KsmbfH065twnkCGc
         KvPZ2NoJ3OUFE3dI72BvpoxC9P+E6itXDNq4YWY3STr709rJQ+gDBbpj57a2SDMJ6JWR
         lNO8OI3S4u2T/AUVXpBzW0NUiZ1Iuw+nsCpw/mA15bJ9ECuUazDGlavJgnuU8GBwodM8
         SBJ0p380TPz583naqRhs/R8L5Qbo7kbHD/SozPARNXcxIkrOKso8mIKvPWoVxHO0ewTh
         ZJ0w==
X-Forwarded-Encrypted: i=1; AL+hErEQX2qY9ozYjIXrKUacRruQopdB307pDsjzFXRZFuQf64TxnPaoOr1OntFDHi3/ZcNDyV17Bi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl6pVWGaL8Nqm1iW3q03gfXdOuCqr7ltXB40sGAATof1GZo31U
	O/A21FZ3wa2/CXsfU7pNrib7m4vzPTtE1RCKtx+kKpDikxIxam5Mj0yDL5EB1hXZ0cs=
X-Gm-Gg: AZFdTZdcKVV7WWi8jhXZgAsI4iG8NBdiv58dzIIFDsN/Tr5MCifPlsuXhJOPknkt5zV
	DzzkK+8+H1yvPLfH20FLWYjwUyMdJWWtJYii+GIkzjxtNBjMC5uaQ7fjbvDqRYf6RvovwaT2LXK
	Jhj+VMVpGlkQxfAHv0Fawsn/n1SD0ckO8blq8s+VAcKM6Sum3F3lI4bah+7HMvArfvDQHdaSB6d
	rgCQC41F/skcqYGXx4ClN6y8t6fUvPERQn/GSikQ0hOly54WoToCFlTEQcIm0IFuJ5ZdGgTT8It
	zfQasdK543vG3EcKiobVfooCMNLJarPgnnjFgKvtYJvVwEQGBrmVuipMjRXPD24tod8n8hKyN7O
	2qKU6m1rHbjxB+xV0ijrcLaZRc8BdFSa/+PQaNVL7LmUY9+OKVj8n7Y8WuARf6msyinzGk/bvjR
	bmdqbgIGaRACP6WOrgmfivdbtoCpy20XRLokEGckTV7Bcuwfj1pO5a4+eEDHbbwhFsx2EzhnjaR
	f8xemm+pGFjKtO3zQjzzZ5jtZWHU+oQNXJJjRJb9zUqdR7VdE05WxhfrfY4i9Owp/aWV/gaouZp
	JbOBZYWySFhQle4Ee0MkDvxQiT8OhIGUpwiaf1lMi7MxuDyvH8DJlYN4nw==
X-Received: by 2002:a05:693c:41c2:10b0:385:1a45:47b3 with SMTP id 5a478bee46e88-387606e248bmr10897988eec.1.1796612220467;
        Sun, 06 Dec 2026 18:57:00 -0800 (PST)
Received: from localhost ([47.156.153.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm40544464eec.19.2026.12.06.18.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:56:59 -0800 (PST)
From: Jake Joyner <jake@jakejoyner.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 syzbot+3f8f5b65af8de862dcec@syzkaller.appspotmail.com,
 stable@vger.kernel.org, Jake Joyner <jake@jakejoyner.com>
Subject: Re: [PATCH v2] dm-verity: fix shift-out-of-bounds and overflow in
 hash level sizes
Date: Sun, 06 Dec 2026 18:56:58 -0800
Message-ID: <20261206185658.83253.reply-1-jake@jakejoyner.com>
In-Reply-To: <20261129233042.GD2118@sol>
References: <20261123210544.196717-1-jake@jakejoyner.com>
 <20261129233042.GD2118@sol>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Sun, Nov 29, 2026 at 03:30:42PM -0800, Eric Biggers wrote:
> The commit message is awfully verbose, but this looks correct.  It would
> be a bit simpler to write it as the following, though:
>
>     s = (verity_position_at_level(v, v->data_blocks - 1, i) >>
>         v->hash_per_block_bits) + 1;

Thanks. Mikulas had already applied v2, so I sent this as a follow-up on
top of for-next:

https://lore.kernel.org/r/20261207024157.75198-1-jake@jakejoyner.com
