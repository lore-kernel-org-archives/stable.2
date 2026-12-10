Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891355;
	b=mULDStlEwYsEJizdiihVcnk5zn7fq8bXcKmrDaiyowObhp3w+46dgettYb4ksvlHZuiV
	 1XbnEEmSuBCH+Vci1fQ+ZNQp47y2Un8H4KWeFR+kmAv26RUtQwb9OlXxR2bUcn9cfQgc9
	 4h5j/cjMiirUn+5+yG4pT4LtXtkcrQSgZFDr2uhf84dwEehZgwSGrsZAoKUlrUjoH6go3
	 Z/7cyaY5mp7yZkUvn2WmJqjtl6caR249/rb/kzWE9/NxwFgI18UqrD9LBbjckZHnBthsA
	 /b+zv/xV8W5kOxQh6fmmXw00ikjHZwGzPSIIqtHTLmWNvcyYtbvZxeOaPRluh85wvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/1QHz7fvHLwL0h05TSBbfzmcNFGIriHOIC1PgEM8ROk=;
	b=esqJfwDnyAwEyMTL40mK+ZjsJRDxNbRFlMMta7ne7PG25mmTB1UBuKHUssfdmCQokUAC
	 H9pLzBGRqtSmdehXokAVMD2ovaOXl3snH29Ha/Fq7OV5Ls9c/XZc9wY+St0XbUbdC3mEg
	 8NAJo0TJRY4WBxKru8h3ufPb8zBCrmOS5wfI9Mz+3g6uE9PeknywXYs5j8t2nmqIDliDO
	 n7jotkXi/9QM8EiXSrn02fCGQPucDPBVdJ256hTo27jycFM5MktugIdph/UjvQJwo/wNO
	 ETL2xf9ODQIf1hX6Q4ZoAgVwpqGm4hSqDV8vgb8/lpB5Yt3J/geceJc/gYehuOdmUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFJg93yW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F2A606A31A;
	Thu, 10 Dec 2026 08:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFJg93yW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE231F0092B;
	Thu, 10 Dec 2026 08:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891355;
	bh=/1QHz7fvHLwL0h05TSBbfzmcNFGIriHOIC1PgEM8ROk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hFJg93yWn9zOhFEJq2LazFkuXLDCbqVP2XsszvQTOUBy2hrjRSu8WuZ47+zcXSDhp
	 TZ8ByVTHCGhS8O67rpjtOqqaqZNM3gtNQ4wRE7ltebO/oGDnJLRW04bId0kN2hLqz8
	 3Q/rWU7d7FrxLwfaBX0XWShGDZ/SrxzcoNOALe75nnD2cj+0mKxuTdQBjVrATf3c50
	 H/o9vj4DdSR72rtG2Yquo9NK6potOTk7GYQzrA9vocaO8n31OaCD5azpcQ2FB7h7Ot
	 wWj6wVQdjIRFYgObTZ0lOlbpFMcUZyNFmODPD2dtWFso/pvLOQep0gMaHpoKgKM3mC
	 9e1L6/zcoJwCQ==
Date: Thu, 10 Dec 2026 16:29:11 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, shivakumarmar@google.com
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <axpi1y__uIyQfVoh@tzungbi-laptop>
References: <20261210064517.2061918-1-shivakumarmar@chromium.org>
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
Content-Disposition: inline
In-Reply-To: <20261210064517.2061918-1-shivakumarmar@chromium.org>

On Thu, Dec 10, 2026 at 06:45:17AM +0000, Shiva kumar Martalu Gachanti wrote:
> When the EC negotiates with docks that trigger repeated VCONN swaps
> (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
> Currently, cros_ec_typec registers the cable sysfs object early with
> blank (0x0) identity VDOs and marks sop_prime_disc_done = true.
> Subsequent SOP' discovery notifications are then ignored, leaving the
> cable identity VDOs blank and core cable descriptor properties (active,
> pd_revision, and plug type) stale.
> 
> [...]

Applied to

    https://git.kernel.org/pub/scm/linux/kernel/git/chrome-platform/linux.git for-next

[1/1] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
      commit: 25484d889f8eef3ca1aa5ee00b72d585569879f8

Thanks!
