Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885855;
	b=Y3tpPTQMEj5Cj/Lp4aqJHZx29fBRuqIR3XgEUP2GLi+nhzV0ZVws0wlxnby6iaMWyig0
	 32eY0OdTtbIgy6leM1qBuwARKgDvHsFUQeEABXOTxojw3zBi1UK7Ugft1CW/Wj5hVsE29
	 5G3pNldSMZOAYX/tEnXXke6yrvjY3FfXn6iHWKGmR5U47UPR45Iq69VlcC3l3ZRusCEwQ
	 ANv22oADBt3Gxg3DgTztDHTW6kBWDPIh0wZvfQFzjWG+lo82b3QatfAE5ic8pGwzNEjW2
	 WzKA7FC+wEXZBkr3Jhye7CH7F4M9PZxzcgcJ50tK9k42Y0XUz6VV86licixriaUgS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=qMUJAa0Ar0C+NJLZAA2jNQvU7bHACB/YXacdYUyzu4k=;
	b=Ap0mLElJ4rRldctniFsR4vT+mfIgGocVRj/9fBrXpyihIgdquks65CZXsWrRwICj0pqi
	 S8YK5Op8zG3hxZdBVPbnCd2p2ggQ763PJ6TmEDlPDZnBZbOkssSUWm3+Lp0Awnds1dlvc
	 PMgOBCstDxMjRulhQRDskCa0VDsuKrf3rpGA+fImtqu4HjkD4On6bIwwXR6UELzYHvoVJ
	 8DhUFpHx/5+labAuZh9MQG72BpdtLsd3LL2siPwfTj1fOAt0mhHUZQMAbkgte3oF6ZW25
	 UFWzuhjxO4zmMoRTgjOACBZWAJcEXQ22GmZijU9KTS1GCPcOgMyn6/mm3APrj91TnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tNuud95l;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51DA606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D51DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tNuud95l
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2417f38baso113807b3a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 12:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797885853; x=1798490653; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qMUJAa0Ar0C+NJLZAA2jNQvU7bHACB/YXacdYUyzu4k=;
        b=tNuud95lVjEq8d1Im2KS6hkSf2W0OFYpEqrGfWAfHIaPYJI0IlWslrzaxU6DPhcnqp
         8/eBkQOSWNC//3iket6aqFW5rb3/H9Igi4rLfeu9mNytU1cYnnNRDSyNUi8AfgWYXfbS
         SPWlwiIyJNYtrbcsCgXs1KD8fO+2YbrOk9lef6k3/ONRAPuKi7Wb7ss2KY3BMVHzNvKm
         gN1pOiJw4rAijDt4KZYSf9bwqeihzSIk/goq7K/Nu7gPcbp2aJMJsthcQMYKDHiIIJ4/
         LJ7oAlS/rYPKtos5lRGdwpG+3bTYeaWiUhzcqXuYrIUO0f8YjVRrb4oX3jmVdhm/JuC4
         9Uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885853; x=1798490653;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMUJAa0Ar0C+NJLZAA2jNQvU7bHACB/YXacdYUyzu4k=;
        b=0vgR5MsnkRUvjQPlrzr2hn2fpCBgsFXz+TVj327+nfEe3n8ivoWA00fhH4M0uvn+Jp
         keuqcNH/aCBS6nW00qo1WP2O+/UhM3gvEYofkBC5rZVVHxQolbAElVX7VLuhWfYsScW4
         FbV59cd3o1b4BaXMbfyDGEtVpgMpRBUDwCwJLqqq8gkBcr/cIGalWT727zbj7tNajx+q
         6vYk5XxTEkT6lBQR8zsZQHnP397zqhCptcCsMA03OSj2rqgb4lhZ2N11Q9MW8n9JcbUA
         xBNttBWWcsDQMmGzYow6GbeESo4tIry0dEdOq7IDObZcjOYpJnjZU9Y6FdIR2KjXZhr0
         6T6w==
X-Forwarded-Encrypted: i=1; AL+hErEA0gfZnU/s6ZRExPqMHsOpVDEGDQt/BA8xzS+fAXlo9pdQDmmpgXILL0LywcLupXDpCg4+sXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSutCQv7w5Ju1RN17JM3Q6jBoHpsmbISBxg/55tO8Q5SRKS8CP
	G/e9FmYU+SUDy2oGTi3888NDvGJSrPlYbtKYDkNmtR/+zoIEpSW+joX52NU+NGXiOFE=
X-Gm-Gg: AZFdTZdSb26v+4WW3PxebgSbOOWxdXQOgEmB7LjcRCXtocj3BoIfJjoS1LMn6Oa7bx2
	ea8O6wxL4UplkBAHWK5K4dP9XqqU/3RP4MiX0foPIHwbJ+X0nk60ickOaYzGVA1uCpoNZnflK4U
	1BGjObZncsq5Cg5tgGLvNp2wqJx2540ah90Umh8KKgVCqRXXAaOcC2WMsxJlVq9w6w6dB4VxpJS
	Eqw/gesfx7urbQNzOvnZNWQMTFu0jUYlMskyHzw1lY6u5KG6rfyqHuOnpHsD0mnV11GEB+AbOq9
	N/LUgLeaFAzXo/W8m1trMKuSWMUP7PVhDNqIOHjIg8k7yWMbC4rbeotcmv2v+bQ0L3/nQux6z3r
	9jFvliJljygLZjfepgTEaO/e97Isl4NWmaOj2oYXOV8ZEQZpu51Zg8s0eEKZXR+ZqHa9cDTduoG
	bUe3pOSUV2up9hFo8skZzCBgyz4m/Fc7KCfVi8C/sT2kD19apFzdYjPANdDyzp47dfShCYY51Ds
	N873uLvq2jtgQoAScloPPGiWu98sHkaNjvzWZog6cVXWCKOY4zNcV8DrQYiAGhhfCVrUBk/0Pza
	/66XBzPyYVk5kyrjkQ83n9/ofpZWyNu0YBmlEhBH83UNiQ5wfOAiA+4hTzATVsag2i8694xRrls
	5dcsKgam2Uz61Rr+uSAs2MtkR00RXkA==
X-Received: by 2002:a05:6a00:194d:b0:8e9:395e:9346 with SMTP id d2e1a72fcca58-8f2460c2c6dmr6343161b3a.37.1797885852934;
        Mon, 21 Dec 2026 12:44:12 -0800 (PST)
Received: from smtpclient.apple (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm6258495b3a.54.2026.12.21.12.44.11
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 12:44:12 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ext4, doc: remove unnecessary bracket
From: Andreas Dilger <adilger@dilger.ca>
In-Reply-To: <20261221171316.1184659-1040-sashal@kernel.org>
Date: Mon, 21 Dec 2026 14:44:00 -0600
Cc: patches@lists.linux.dev,
 stable@vger.kernel.org,
 Manuel Ebner <manuelebnerli@mailbox.org>,
 Jan Kara <jack@suse.cz>,
 Randy Dunlap <rdunlap@infradead.org>,
 Theodore Ts'o <tytso@mit.edu>,
 corbet@lwn.net,
 linux-ext4@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <086B4B51-C3E8-4964-9F30-D358DB6A7A16@dilger.ca>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1040-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.3)

Backporting a one-character typo fix in a documentation file seems like
a waste of time and effort?

Cheers, Andreas

> On Dec 21, 2026, at 11:05, Sasha Levin <sashal@kernel.org> wrote:
>=20
> From: Manuel Ebner <manuelebnerli@mailbox.org>
>=20
> [ Upstream commit addc6c34e5aec1ee279d820b3468718adda38040 ]
>=20
> Fix sentence structure to improve readability
>=20
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Jan Kara <jack@suse.cz>
> CC: Randy Dunlap <rdunlap@infradead.org>
> Acked-by: Randy Dunlap <rdunlap@infradead.org>
> Link: =
https://patch.msgid.link/20260916104251.296148-3-manuelebnerli@mailbox.org=

> Signed-off-by: Theodore Ts'o <tytso@mit.edu>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>=20
> LLM Generated explanations, may be completely bogus:
>=20
> Backport `addc6c34e5aec` to the checked-out **v7.3.6** tree under your
> documentation-fix exception. Its ext4 guide contains an unmatched
> opening parenthesis in the sentence about rebuilding a directory index
> with `e2fsck -D`. The patch applies cleanly, and I verified that the
> rendered page changes only at the corrected punctuation. The benefit =
is
> clearer recovery guidance for readers. The edit has no kernel runtime
> effect.
>=20
> ### Phase 1 =E2=80=94 Commit message
>=20
> | Step | Record: |
> |---|---|
> | 1.1 Subject | `ext4, doc` is the subsystem prefix. The verb is
> `remove`. The stated intent is to improve sentence structure. |
> | 1.2 Tags | `Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>` =
=C2=B7
> `Reviewed-by: Jan Kara <jack@suse.cz>` =C2=B7 `CC: Randy Dunlap
> <rdunlap@infradead.org>` =C2=B7 `Acked-by: Randy Dunlap
> <rdunlap@infradead.org>` =C2=B7 `Signed-off-by: Theodore Ts'o
> <tytso@mit.edu>`. The `Link:` trailer identifies the [v2 =
submission](htt
> ps://patch.msgid.link/20260916104251.296148-3-
> manuelebnerli@mailbox.org). There are no `Fixes:`, `Reported-by:`,
> `Tested-by:`, or stable `Cc:` trailers. |
> | 1.3 Body | The author identifies readability as the problem. The =
diff
> shows the cause: an opening parenthesis that never closes. The message
> gives no affected version, runtime symptom, or bug report. |
> | 1.4 Hidden fix | The stated intent accounts for the entire diff. =
There
> is no hidden change to checksum handling or recovery. |
>=20
> ### Phase 2 =E2=80=94 Diff
>=20
> | Step | Record: |
> |---|---|
> | 2.1 Inventory | One file, one hunk, one insertion and one deletion. =
No
> function is modified. [Changed sentence](/home/sasha/linux-
> cve/Documentation/filesystems/ext4/directory.rst:432) |
> | 2.2 Before and after | `directory index (which` becomes `directory
> index, which`. The sentence still gives the same command, condition, =
and
> reason for rebuilding the index. |
> | 2.3 Mechanism | An editorial correction replaces an unmatched =
opening
> parenthesis with a comma before the explanatory clause. |
> | 2.4 Quality | The edit is minimal. Both versions of the complete =
page
> rendered without warnings, and their HTML bodies differed only at the
> intended punctuation. |
>=20
> ### Phase 3 =E2=80=94 Git history
>=20
> | Step | Record: |
> |---|---|
> | 3.1 Blame | `60edae3a0424f` introduced the wording when Darrick J.
> Wong imported the directory-layout chapter in 2018. The commit is =
absent
> from v4.18 and present in v4.19-rc1 and v4.19, making v4.19 the first
> final release containing it. It is an ancestor of local `HEAD`. |
> | 3.2 Introducing commit | There is no `Fixes:` target. The =
introducing
> commit was verified independently from blame and its added text. |
> | 3.3 File history | `3103084afcf23` removed escaping in nearby lines.
> `4b471b736ea1c` revised the hash-tree description. The unmatched
> parenthesis survived both edits. |
> | 3.4 Author | The author-scoped history of `fs/ext4` and its
> documentation returned this candidate as Manuel Ebner=E2=80=99s only =
match on
> `origin/master`, and none on local `HEAD`. The local maintainer entry
> names Theodore Ts=E2=80=99o as maintainer and Jan Kara as reviewer.
> [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:9852) |
> | 3.5 Dependencies | The commit references no prerequisite. Its =
parent=E2=80=99s
> complete file blob matches the local `HEAD` blob, and the patch =
applies
> independently. |
>=20
> ### Phase 4 =E2=80=94 Mailing lists
>=20
> | Step | Record: |
> |---|---|
> | 4.1 Discussion | `b4 dig` matched v2 by patch ID. In v1, Ebner =
deleted
> the parenthesis. Dunlap suggested closing it or using a comma. V2
> adopted the comma, Dunlap acknowledged it, and Kara confirmed his =
review
> still applied. V2 was the latest revision found. Neither thread
> contained a NAK or stable nomination. [v1 =
discussion](https://lore.kerne
> l.org/all/20260902143254.702971-2-manuelebnerli@mailbox.org/) =C2=B7 =
[v2 disc
> ussion](https://lore.kernel.org/all/20260916104251.296148-3-
> manuelebnerli@mailbox.org/) |
> | 4.2 Recipients | `b4 dig -w` confirmed that Ts=E2=80=99o, Kara, =
Dunlap,
> Jonathan Corbet, the other listed ext4 reviewers, and the =
`linux-ext4`,
> `linux-doc`, and `linux-kernel` lists received the submission. |
> | 4.3 Bug report | The commit link leads to the patch. The retrieved
> threads document the punctuation problem. They give no report of a
> failed recovery or a count of affected users. |
> | 4.4 Series | V1 and v2 were revisions of one patch. The =
maintainer=E2=80=99s
> reply identifies it as `[1/1]`. |
> | 4.5 Stable discussion | Stable-archive searches by subject, message
> ID, and date-bounded topic terms returned no matches. An unrestricted
> body search timed out, so the archive-wide absence of discussion is
> unverified. |
>=20
> ### Phase 5 =E2=80=94 Code semantics
>=20
> | Step | Record: |
> |---|---|
> | 5.1 Functions | The sole hunk changes an ordinary reStructuredText
> paragraph. There are no modified or added functions. |
> | 5.2 Callers | No function has a changed call site. |
> | 5.3 Callees | `e2fsck -D` appears as reader-facing text. The =
document
> does not invoke it. |
> | 5.4 Reachability | Readers encounter the defect when reading the
> directory-index checksum section. There is no syscall, mount, or
> recovery execution path through the edit. |
> | 5.5 Similar patterns | A search of the local ext4 documentation =
found
> the exact malformed phrase once. |
>=20
> ### Phase 6 =E2=80=94 Local applicability
>=20
> | Step | Record: |
> |---|---|
> | 6.1 Presence | `git describe HEAD` returned `v7.3.6`, consistent =
with
> the Makefile. The typo is present at [directory.rst line
> 432](/home/sasha/linux-
> cve/Documentation/filesystems/ext4/directory.rst:432). |
> | 6.2 Backport difficulty | Clean apply. `git apply --check` passed.
> Applying the patch to a temporary copy of the local file produced a
> byte-for-byte match with the candidate=E2=80=99s resulting file. |
> | 6.3 Equivalent fix | The old wording is still present, and the local
> file is identical to the candidate=E2=80=99s preimage. No equivalent =
correction
> is in this checkout. |
>=20
> ### Phase 7 =E2=80=94 Subsystem
>=20
> | Step | Record: |
> |---|---|
> | 7.1 Criticality | **IMPORTANT** subsystem, ext4. The affected =
material
> is its on-disk directory-format documentation. |
> | 7.2 Activity | The latest 20 subsystem entries include active fixes =
to
> mapping, encryption, and directory handling. The local history of this
> documentation file shows five entries since its move to the current
> path. |
>=20
> ### Phase 8 =E2=80=94 Impact and risk
>=20
> | Step | Record: |
> |---|---|
> | 8.1 Population | Readers consulting the ext4 directory-index
> documentation. |
> | 8.2 Trigger | Reading the paragraph exposes the typo. No privilege,
> kernel configuration, or timing condition is required. The frequency =
of
> readership is unverified. |
> | 8.3 Severity | **LOW.** The sentence has malformed punctuation. The
> prescribed recovery command and its meaning are intact. |
> | 8.4 Trade-off | The readability benefit is small and verified by
> review. Regression risk is negligible given the identical preimage,
> clean application, and rendered-output comparison. |
>=20
> ### Phase 9 =E2=80=94 Stable criteria and decision
>=20
> | Step | Record: |
> |---|---|
> | 9.1 Evidence | The defect exists locally, the reviewer-requested
> wording resolves it, and the patch applies and renders correctly. The
> case against backporting is its low severity. The in-tree rules =
exclude
> trivial edits without user benefit. Here the demonstrated benefit is
> readability, and your rubric expressly includes documentation fixes.
> [Local stable =
rules](/home/sasha/linux-cve/Documentation/process/stable-
> kernel-rules.rst:30) |
> | 9.2 Criteria | **1 PASS** =E2=80=94 reviewed and render-tested. **2 =
PASS** =E2=80=94
> corrects a visible defect for documentation readers. **3 FAIL** =E2=80=94=

> cosmetic severity, with no operational failure established. **4 PASS** =
=E2=80=94
> one changed line in one file. **5 PASS** =E2=80=94 no feature or API =
change. **6
> PASS** =E2=80=94 applies exactly to v7.3.6. |
> | 9.3 Exception | Documentation fix. |
> | 9.4 Decision | Include the one-line correction in this tree under =
the
> stated exception. |
>=20
> ### Verification
>=20
> - **Phase 1.** A path-limited exact-subject search located
>  `addc6c34e5aec` on `origin/master`. I checked its subject, body, and
>  trailers against the supplied message.
> - **Phase 2.** `git show --numstat`, the full diff, and `git diff
>  --check` confirmed the single punctuation edit and clean whitespace.
> - **Phase 3.** Blame at local `HEAD` and at the candidate=E2=80=99s =
parent
>  identified the same origin. I inspected the introducing diff, checked
>  release and `HEAD` ancestry, and searched path-limited file, author,
>  and topic histories.
> - **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch ID
>  match, revisions, recipients, and v2 thread. `lei` retrieved the v1
>  discussion and queried the stable archive. Direct web fetches failed,
>  and the unrestricted body search timed out. The thread findings come
>  from the retrieved mail.
> - **Phase 5.** Manual hunk inspection and `git grep` verified the =
prose-
>  only scope and the single occurrence of the malformed phrase in the
>  ext4 documentation.
> - **Phase 6.** `git describe`, the Makefile, blob comparison, `git =
apply
>  --check`, and an application to a temporary copy verified the target
>  and exact backport. Full-page Docutils HTML comparison verified the
>  rendered result.
> - **Phase 7.** The local `MAINTAINERS` entry and path-limited =
subsystem
>  history verified ownership and activity.
> - **Phases 8=E2=80=939.** I checked the impact assessment against the =
original
>  and rendered paragraphs, the review discussion, the in-tree stable
>  rules, and your documentation exception.
>=20
> **YES**
>=20
> Documentation/filesystems/ext4/directory.rst | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/Documentation/filesystems/ext4/directory.rst =
b/Documentation/filesystems/ext4/directory.rst
> index 9b003a4d453fe..6d8021309ca45 100644
> --- a/Documentation/filesystems/ext4/directory.rst
> +++ b/Documentation/filesystems/ext4/directory.rst
> @@ -429,7 +429,7 @@ block (precisely the length of one dx_entry) are =
used to store a
> ``count`` entries in the dx_root/dx_node structures are adjusted as
> necessary to fit the dx_tail into the block. If there is no space for
> the dx_tail, the user is notified to run e2fsck -D to rebuild the
> -directory index (which will ensure that there's space for the =
checksum.
> +directory index, which will ensure that there's space for the =
checksum.
> The dx_tail structure is 8 bytes long and looks like this:
>=20
> .. list-table::
> --=20
> 2.53.0
>=20


Cheers, Andreas





