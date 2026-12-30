Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635182;
	b=E989WehDRjeB16i4lmITm7PPQCqwbBL0X9cJ+BBLbhi2qppTnTELOAfXNyoWqaPeQEWB
	 3kG+9/UqRT4V4anbeBFuZCcRmPR/B85QEe6v4JVp19sIsP/ZEHF6WC1HxhbCkh03ER4mo
	 ARcrJEQVK1x6q4hg82OMgEPJ+BH5WWvNU30vN/EBfP3KJAn5V0nNfVC/DmjtCAldT8cvR
	 lbQmOAuEXkstQZNmwwHTVd91BY7HZIZIz2ekjIJGAsH2gL4m7Pd/G7ugDIfTKZl+a4aU3
	 IRs59IbAU4uHTClo7Tb9hfS/bk5773Gqo0z5q+Zphznq9lsVyVLGFugDwnNfu0iecZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
	b=LlB0fAWVpPc/4m17vvEsqrtWBHWQyacyjrJc6ks55IvKfOlYvaSyqHGFPZFmkTjvI9nc
	 ordLTRUMo+aQP8bsMUj2iSyMDhEaMHZPLW+qwQqL7MIu0xF2tmoftHjzpzVtFeVwpNWBy
	 D2BBUSPAG62zDoiMFEBedGiRQzC895m7X4xk2qDUyvwHsgbMDcStd8nI2/YOtXAxobGZL
	 aOqfcbq/CoWX8fwFbS6F2/EJ+OD9qKNjxczMFoK4wcSHlt6AnS0fT6ghMs5LPVXwJKPjO
	 nIsEbr5eafAMNQplyATMZ5NeAintEJiCF49mkcKINDCdJUdjQWKSaQSbMyOTrQRuLqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHrHOTtI;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DC8606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DC8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHrHOTtI
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca033a6aaso565787a91.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 04:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635181; x=1799239981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
        b=XHrHOTtIfUxG9xIYcyOoHkgz96tCmY7P+oB9TM3JLQ8njBiwpRa2e5F5puWbSd0w5y
         LiyGZyIkEwESd28YtkvRJOa5464mfRcELljzRFm5Vpz9Gf3yn/I86W8tiEZMuxJYGIzZ
         mBgiXEznHByqdk1+DWsDxmkRgsYK3PiM2q5G0u/32yc8SIwbgO1CrJNFRK9TzhwKTyEP
         VbfRDXKpX97KAt0LtxqtpCnlh/xi54MHZ+ojT06HN9H8w2c0DuFtn7G+xSG9/4OYUhdi
         6HamBo0Wo9ao5SU2thyRukj6Uqs1RrIayz1FahgzVD8wFnfx5iCZifo9F9/u3Lnw5bMp
         yy1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635181; x=1799239981;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
        b=ZVv4wqqYOQhcIJXjdX9exsdffFlCgYaw0Mz6mUw0li3W308n4jjj6KtTeQPcPCP/9k
         lyznVHESTLuJD1RWPdBpKZ7jg1Tt6eDSqJHm8SO+w2QqxuymmaOiL8HLSLrgt2vcpAlE
         QYjkwGeerPz1KGpQT6xamVckEQGx42ikzcXP4M+fQzborSKVvuJQ5szwgYKTu0q9pHiT
         GcQbhVFJRbisBryGMwfzPhAjO5GTr7qr8mVUZMp0VcSTbxLWeQjpOckimUe77HSIotR8
         NG8+gbkrWDqwKFFfZRKRWpt31q60IGPpgQqvxwKez2axU4aMWgnd8auvL5toHb0rMUa5
         hVew==
X-Forwarded-Encrypted: i=1; AL+hErFwVmrKj1iEX5FGixuSeBz7cXNQb3Gqnbb+b39PZIsX8+jBFcCO1RIEi++r3f7YVglq9CxW/Nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgP2BAA4U6ZOJ0Fm7+Eaz2+X1rvreNRTIcWzBQ2v8HvC63eHU/
	MX2wDd6mbRU++ACSWNaacyUj40wkgAmPcn97/z55fFR6QP+ANLmDYZV6
X-Gm-Gg: AZFdTZcmqqadD5bKa1Fkls889j5AJLA7NGwaQiy/DGlNEG6U5MoMenK79CJE3CpH1LP
	E66elZpPyFCJJtLC5JYsFJw1Iqe5HTF4Y21H76TkdsJRweZrBAn0Mh5ms8iehH9gONRaTTtlFFB
	Aua0BFQd2jEsT5hGGql3RZMEAcSuLxA7WEUCdGiHAfdfS6XoVUb4u6FsA+0oyBGPsdX744RIDek
	EP1fHjI3mIEbnkG7BWIX9j1xBVXsCDQ0z2/jDMSU+GY4e+2KWBH6g8fC4ZYJDrHva0273BFSJXT
	PuWqxl3RmZaTAJm2EwBXHZW4tQIaRvRVb7AM8A3I2Dkw/B9l2g51WNEYC7hvGGEp9X2TR7ahNB1
	Zh8ZqUgoulk/5VERRTkaRAv6m+MdBC8eOeiRQeDGht4sZmrijlR9gLOMfL2AXKKS9MFJ80AV/pK
	aJWm/3+7A6wnx4BCtKupTCXXhIwjByMzJUmU49uM7lrI3qKASUAdfnUNUxs5wfJeCTarFs6cWiA
	2vyeKpgBjbBGK0d46bVblNHpeDDfUUyGjqt+u+GRgmDVnzc7hJ4ry6PLWi/obxFaWbNxSnFz3zE
	Xp1oJMCaYrLOJv4Z1FpEWLwL/2i5k5OSv5tfvulmywZatkwC7tTsDCb6zC0=
X-Received: by 2002:a17:90b:3c83:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3bbbb48d68bmr21348560a91.11.1798635180983;
        Wed, 30 Dec 2026 04:53:00 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm52510238a91.15.2026.12.30.04.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:53:00 -0800 (PST)
From: Haocheng Yu <l1za0.sec@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Wed, 30 Dec 2026 20:52:49 +0800
Message-Id: <20261230125249.4083194-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261229173856.55fd25f2@kernel.org>
References: <20261221112817.585657-1-l1za0.sec@gmail.com> <20261229173856.55fd25f2@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 05:38:56PM -0800, Jakub Kicinski wrote:
> The issue Sashiko complains about looks real / unintentional.
> Can you try to address it or at least explain it away in the commit msg?

Yes, I agree that this is a real inconsistency rather than a false
positive. The serializer change alone leaves match_validate() using the
old type-only test, so a nonzero-code NS/NA key cannot be round-tripped
and the ND/CT_ORIG_TUPLE_IPV6 mask rules disagree with key extraction.

I sent v3 which addresses this in three parts. The serializer and
match_validate() now both use sw_flow_key_is_nd(), so ND is required,
allowed in a mask, and treated as overlapping CT_ORIG_TUPLE_IPV6 only for
code-zero ND keys. An ND mask is now accepted only when both the type and
the code are matched exactly; otherwise a wildcarded code can still let
the mask inspect the ND/ct_orig union for nonzero-code packets. I also
zero-initialize the packet key in ovs_vport_receive() so stale union
bytes cannot be consumed by masked lookup.

I extended the QEMU test to exercise OVS_FLOW_CMD_NEW, GET and DEL
without a UFID. The v3 kernel passed all 12 checks in three fresh boots:
a code-1 flow without ND installs, looks up and deletes; code-1 keys with
ND and ND masks with wildcarded code are rejected; a code-0 NS with ND
still works; and a code-1 key with a CT_ORIG_TUPLE_IPV6 mask is accepted.
The same test against v2 fails the nonzero-code flow installation and CT
original tuple cases, and still accepts the wildcard-code ND mask.

Thanks,
Haocheng, Yihe

pw-bot: cr
