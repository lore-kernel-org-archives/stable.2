Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606209;
	b=R48D7x2BTxG1cIPz2qeb1M7S7EuDduWchvzpHul/YQ2AAQct8XtEkfUCzhMYCj29imgI
	 14cRdFtT2+Sw8CnVvCDymJphfSJ2xCLPXV9wgG6Y+eKobBPdxlFQaXS14y9Qa6qwdUZdf
	 AkMC0jeB0wqniOFaiLzoosPQSXth/FiuohsYkyO09OybK+/V5aqVEiZcJCXMsCsKau5TR
	 ZF5QI/mDaBvvT1nkjrvV2fzcnZx0uW3mqJ+gLPfpbkwV/GtmaHFx/VHbq7aUt/NfdR3c2
	 aMRAuGZMhn5sqZ/I1d6+l8wCRpQ3xRVJn0R/WkmeRKsLq5zcpL6vxVoUg7QB97VIqCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
	b=PgcSzXLzkGwGqcuKZD6k+htwpF/y7oeOOKAwcJcHEMnTNWv2z9jtTa0UKegTI7o8zPH3
	 /WTndJhqsL1qqOmyFR4NN4x3r8FiBKTHkmbMYN12Z1NNVrMeYYVSnCNoP6HMRUhRJBA6j
	 QP6xyI3+GN2V3rz6LcI68L1Hs0xVsDRPLb9+/n8CXZzXShkDk+I+S0Iav2aEWuZ2oqnfa
	 qwmcErCh/VLq3hE8z/0NoJ8RfrpjT9VNKCZV9xSIm8HUP1CQhW3saPnQbF0OrIyUeCNRt
	 3Y99mjrQZVxat3LxN91CE9HRT3BxIVYoscDw/JmY8hJwQg1ZcU5ALj9hY08z7F6b/sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JLOxrCNb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88224606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88224606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=JLOxrCNb
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so3054692a12.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606207; cv=none;
        d=google.com; s=arc-20260327;
        b=Rz3rM2cc50v++ALT8h2irSEwzJUhIUInRGu9TFy6iZ/ridhj2egBxJX/j3Odjyg670
         6Jgpfl1cwyUNSgenw1VzXSEEHJI/PVSxr7IDd40O6+YnEniJ+EuFCSdV3rlWy3gcvmSz
         QGDF8I+uIrm/LhGiagVGGbfWvh7OKQEeKINS7MeYr8k9uMxaB4aF1kYj2AS6wL68mkV/
         1ih6QF/d0gtKJql6QkL6E0CK8jgb2KxREzZFh9b2XDSapy7hO+dPPRL7LGKTuyKW5vYv
         QNgQpQ38WLQRHhnKfeAebcfEH8Kio3KizPXYn4KdWld9pSfyc9FmcUTFa0x6r/3pDRLY
         pJdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        fh=CRbeurAiRYvKYMSq4lEYsakLMhwVCqFPL5acJV3Ppmo=;
        b=NU+3FMGI9Gss3vxy+uYnS2mLvWN/iU3I0j6z1jhbPU/3yULbflc2ziiR4LNtXCgFg0
         OntllkKBKHoh0NflTkBTLntMowrfm3UFgDQfTZEmjI8oo52sK7m0JWBQg0ZJQ1J/OkNO
         HcaYQCoA/lMLQWJE7+v+50hRjqqb47QH3YJpviia5r0UZmwXC97p4/Qi0KUPttJigRKJ
         MAFDezYX6yNgYHESgQaljFbCQ6o8Vo+w2SRRy5DQIfQA+Kh9oglHUD5EOO9WI6kf4Qj8
         KlOFG/gXSCIUBz3b7KYnBq/XEFVSt+T60riARoJIlAMWbGBL+/kb3srfIM9VCiHb/gBd
         r3Pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797606207; x=1798211007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=JLOxrCNbuPQWZX5wNNNdWdlizdGeeJ6D/TO6jYYZ1jxePxZnLZfTVdcwbxCuhVpVmd
         +8YEGJ9dXbMedO4wH/ogmN123gqsJWZH6feUehbZu7rvjU85kJD4PRSl7Pk+hTrGZNxl
         +ksvei9pgc0Gqz3fq+gDcZvwiRmTTo8NpqIwlka+tVBoLXm+OYjIPVthoGFulhDPhov9
         VarW1T2k5uJYi8aSJ2GX12RjIYlys2CN3mYVWBIZZf7oRSfHH+GhYUgOt/aRd5YvnAoZ
         57uXaoc9nSjGSxVUyagdTKQHy3AXaEup7H3z1gPHlKaE/EidOQYYvedHSG2cmvX99ZC4
         WMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606207; x=1798211007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ze5WWw586yeH0K3bKVcycnyzoy6lXjM++ubutujdZM=;
        b=fxmvUgOT/8uhZK0rLPv1MFlfjTIfOEd/Mav8eQ8USEZyytqivSA7QlQ0eajNPHs90L
         6eTnGmxrQGRJDKHg1FIW+UmsqSsFfbID6l5SO/oxyMMXgMCCSHUkKPPjZxNGsXUO2hyw
         wGOs/DH13jBxZDnA+weLCYYf0v7KKL030+8CEneO+UiPngNANeZ60iUGnMqdg/Wta/od
         1e6+BiXioV/BC1oEYqX91+rGmwVgzkDlRCO5NLNpPCULmlonCEeNmfUsIU23/77hQBPm
         paEhmuahx+lAgesHmTOzxoe8EdoZnllS8KQT3oVNJtn7mWRZEhw9y5mobDkNDIq1r1Gg
         lNpg==
X-Forwarded-Encrypted: i=1; AL+hErHvYTgy6F5HgdVVz2zC+FzcFkhbjzLgJvfIrspybVqmL33poXJJws5PL3zlW1mfhEcGvgao89k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7D/2rX2gdDS9iIGcWFm+KgATleXPrH47RtmXbzHEQVN0S6Lwk
	gg/jDbg8tESGYydzmTos6DKYhw/dDDe7U0KqzsKutAxE0b1ywF39HRg2gCiHN7Rj8eNxBxYN/i0
	Doi1VnmmUxj7dRa8w7NUj2xUdLBOV3rx/qoR/q1e9lA==
X-Gm-Gg: AZFdTZdVObZOHDIUsqwG2knz4MXRTTD4plKyaECa3J245Df+EyAtPsi/msrBdGcz/oc
	AIzrI5vlWT2Ulrk7er1hgroJXFzXul8RjPD5uU0aJsdJhVsPBDrkk2zdL589+S4Y0iYG92g/6VY
	8Lw7uvZ+2wgQUySCRphyLldQg7mwyQYc2VvrQk6A0jt7/pgwdn7SXYXx5K3oFeHFFdSuFAklttc
	mV8LD1xgIFbS0NkO9xksF5VV4CfnUVbqTwNcRXZtFd5g7/91dBGNuHVs5CukDrjVScwvdhh76Z5
	ohy1tNFMiKCJMD1tzv0lGUhPV8N2V5wDPOkm7qpEa2TQD819VeyqWd2x9ULQ6L0YeTyn/q5/774
	2hlsClSZ1uUHQ8nVBJgiBmHifO5OYCzcxgKvpaEOSbp9+TExqJLm3MQP/6WZtcs/0HFAAKpdhW5
	CTTBClfzrA9tfERImYZrDPZAE0cU0jk6aP3lDMJjK2bfl0E7lA+tl28G6savk4EHBESGED
X-Received: by 2002:a05:6402:c50b:20b0:6cb:3a38:6f35 with SMTP id
 4fb4d7f45d1cf-6ccaf496c4dmr1197364a12.9.1797606206560; Fri, 18 Dec 2026
 07:03:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218080359.19123-1-frederic.nass@clyso.com> <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
In-Reply-To: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:02:58 +0100
X-Gm-Features: Aa3M54q9Am7ASui89YnH42NPP7QU_nHRd9nO2h4-VrrOT71-6i6odn9biKh7VpE
Message-ID: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
	"Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, 
	Tal Zussman <tz2294@columbia.edu>, Tian Xun Ng <luckilystar08@gmail.com>, 
	=?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

What follows is an LLM response to your message.

On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
> What follows below is an LLM review of the patch.
[...]
> The last sentence doesn't hold for block devices on current kernels.
> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
> generic_file_llseek_size() only takes f_lock when
> file_seek_cur_needs_f_lock() says so:

This was true from v6.15 to v7.4-rc2, but it no longer is. The
condition quoted in the review was the wrong way round in
da06e3c51794, and that was fixed by

  1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

in v7.4-rc3, with backports in 6.18.y and 7.3.y. Since that commit
file_seek_cur_needs_f_lock() returns true for a file that has neither
FMODE_ATOMIC_POS nor ->iterate_shared, so SEEK_CUR on a block device
updates f_pos under f_lock.

The patch is based on v7.4-rc7, which has that commit. block-7.4 and
for-7.5/block are based on -rc1 and -rc2 and don't have it, so I
suppose the review was run against one of them.

> So with this applied, relative seeks from threads sharing one fd can
> lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
> on one fd of a null_blk device, starting from offset 0, three runs
> each:

The same test on a loop device gives these final offsets over three
runs (8000000 means no lost update):

                            without the patch   with the patch
  v7.4-rc7                  8000000 x3          8000000 x3
  v7.4-rc7, old cond. (*)   8000000 x3          4006557, 3887625,
                                                3795021
  v6.1.187                  8000000 x3          8000000 x3

  (*) file_seek_cur_needs_f_lock() put back to what it was before
      1448959fe3d0

So the review's result is reproducible, but only on a tree that has
da06e3c51794 without 1448959fe3d0. For stable: 6.1.y, 6.6.y and 6.12.y
don't have da06e3c51794 and take f_lock unconditionally, and 6.18.y and
7.3.y have both commits.

> Can the commit message say what actually happens, and that the
> SEEK_CUR serialization goes away?

It doesn't go away on a tree with 1448959fe3d0, but the commit message
should say that and name the commit, instead of the vague "where
needed". I'll send a v2 with only the commit message changed.

One thing to be aware of: if the patch goes into a branch that is still
based on -rc1 or -rc2, SEEK_CUR on a block device is only serialized
again once that branch is merged with -rc3 or later.

For transparency: as for the patch itself, this was checked and the
tests were run (KVM guest in our lab) with the help of an AI coding
assistant (Claude Code).

Thanks,
Fr=C3=A9d=C3=A9ric
