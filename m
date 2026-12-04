Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356306;
	b=qLkmIpmxKnlP9HeINDo9OTUBaF3HGiRhHv4z3yGq9kIesYMNyg+SIceGEZmJo1AfgtZD
	 nLufuh7TI3L9yb9A/xwt6CpH30oCQnKDM6wQfiST7+E/uBNEYu8iEnUtHB1UOIcoAgQPc
	 9GIY6eIXJnfg+7oX3G3fZsvfGzaV2lxP9zFzfY2mtTCdRJ9vjxwBEUgUBqi6mx9vJ/Myj
	 fyhDEjwkyk52CoN26LGbCNTN1thei86bs7Onh1yJFLMvFklWbtqb0MTemZmOgJAVuPWAQ
	 Tr8XijqdP285JlphwJaK6v6c7e5et66rCO9TwYUDYQZAwK68yvWph4jLSxG6x+ASm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356306;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zgg3lyIrhN5aox3KG2G+O/PEiwjUR8Ep7TugjrkmrK0=;
	b=GyLfxwSGAZikcnC8JHqZmleQT5SN75p+SgWbov/kAIcQ4OkRJzyhyJEq6Didv4qBat2z
	 aoq46rKpdrmfUFVOWH5SSHvuwnFWiH93g+2WGh6yaOsB5kodyXMDiDRWX2A7+RSqZPKkV
	 IAZru7co0odBF89t3E8mLBt8iIL+wcXDdCyXs8XxxZse/bXbWn/EHWHfkLYpOD3OrCcLq
	 vRzL+7NaHHrN+GcvKU9GPQjgQunvfGhLOSlXCBZi64l7eE4dBLbxXl0na4Uv+nJmNFq31
	 JsEVoud92caX9/Uveg9TAHAuPSOkH9zrOKf2j2AzjynsP9kp9UYcXEi2tRHNQ5G1dLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ8FsfJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C41606A333;
	Fri,  4 Dec 2026 03:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ8FsfJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73F21F00897;
	Fri,  4 Dec 2026 03:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356306;
	bh=zgg3lyIrhN5aox3KG2G+O/PEiwjUR8Ep7TugjrkmrK0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JJ8FsfJyzmb3QgPggcWnePc15/RS22p2zYa4I2K9V89DVQcjkXGAhu2eLbsm63NJW
	 pjY7CQ4p/zVzhlpkhfq5OB8c/o354+fgVk8XJHaZhp6S8Nh9KFdTehvAnbBoFdPOWq
	 37dXFJDGv0zQ+J8YbT4i+E1/1d5WzAsCTEoJI/UeWujnJBsKoBs2gU01quKajK8l1/
	 ytLUK4GcQcBVNze1Bxnc0bgHSQuJNgbxA9IPq/ELkiX2qID/cVb0i/Mc84RErAukxr
	 t0zDL9QlrwDVgGCGImLvdfsrxwIa96WdnAYmCgHMkKriuvpDqPaEE4DYD4huT0X1bW
	 lkU0W0w7kO/4w==
Subject: Re: [PATCH can-next v4 4/6] can: bittiming:
 can_update_sample_point(): harden sample point error calculation on unsigned
 operands
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, socketcan@hartkopp.net, wg@grandegger.com,
 davem@davemloft.net, kernel@pengutronix.de, linux-can@vger.kernel.org,
 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org, byu@xidian.edu.cn,
 wencheng@xidian.edu.cn, kuba@kernel.org
Date: Fri, 04 Dec 2026 03:51:45 +0000
Message-ID: <179635630551.3142.12791372946774563795@kernel.org>
In-Reply-To: <20261202-bittiming-fix-conversion-v4-4-fae7aaaf3191@pengutronix.de>
References: <20261202-bittiming-fix-conversion-v4-4-fae7aaaf3191@pengutronix.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes a bug that does not exist in
  can_update_sample_point() (drivers/net/can/dev/calc_bittiming.c).

--

can: bittiming: can_update_sample_point(): harden sample point error calculation on unsigned operands

This commit changes how can_update_sample_point() computes
sample_point_error. It now uses abs_diff() instead of abs() on the
difference of two unsigned int operands, so the calculation stays
unsigned.

> Both operands are unsigned int, the subtraction may wrap instead of
> becoming negative, abs() resolves an unsigned int argument to its int
> branch. A wrapped difference is therefore reinterpreted as a small positive
> value instead of the large error it actually represents.

[Severity: Low]
Is this description accurate? It reads as if the old code mis-rated
sample point candidates, but the change does not seem to alter behaviour.

The abs() macro in include/linux/math.h handles an unsigned int through
the int branch:

	({ signed type __x = (x); __x < 0 ? -__x : __x; })

Say sample_point is larger than sample_point_reference by a small d. The
subtraction wraps to 2^32 - d, the int conversion turns that into -d, and
abs() returns d. That is the true error, and abs_diff() returns the same
value.

Also, sample_point_error is only used under this guard in
can_update_sample_point():

	if (sample_point <= sample_point_reference &&
	    sample_point_error < best_sample_point_error) {

*sample_point_error_ptr only gets best_sample_point_error, and that is
only updated inside this branch. On that path the subtraction cannot
wrap.

The reference also stays below 1000. For the nominal, FD data and XL data
bittiming, can_validate_bittiming() in drivers/net/can/dev/netlink.c
rejects larger user values:

	if (bt->sample_point >= 1000) {
		NL_SET_ERR_MSG(extack, "sample point must be between 0 and 100%");
		return -EINVAL;
	}

The defaults from can_calc_sample_point_nrz() and
can_calc_sample_point_pwm() are in the 520..875 range.

The wording looks like it was carried over from the companion patch
"can: bittiming: can_calc_bittiming(): harden bitrate error calculation
on unsigned operands". Could the commit message describe this as a
type-safety and consistency cleanup with no functional change?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191%40pengutronix.de
