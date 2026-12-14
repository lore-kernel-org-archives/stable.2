Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258113;
	b=OK0aNUAee29bcF88MmPVwXGjbh2F9Ykus6G34/VmDbL0jcHr28mlrRYnkmUm4zE8p5Xb
	 JwcbNDM0/IH2adviTaUumyNPuFXJKWj3cDxlsKCfilcBsPUei/EvJRPx4/nms1RPwoTM6
	 GiRLuWIf0VRA+Q/R08l4qpDryH8SqjpgRgQ7ztaIEUSG8IOEvJ2KQ54p0AjlO0hrrs2CT
	 Gn9kh7EJhx9ky5Got2vpDONusiibMCeWGP/SK2pK3nTGP1d6y8RCFUjIK6ZhP1y90g/dh
	 4XWbOUPKuw3FpBfClx8EbiVBrcfXamaXhXZiI3at+0+gDaSBMif/5mkqPH/rvGdXaTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258113;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=WPoRTOYZqpYOtqrVEl6EHbm+8hW1oVgQBUREhlYiBys=;
	b=fLZR4LrKnCvx2xlOJHQadQaR8xg4NLAxU2gsVF3EWWZDI0KaejFScS1ZMLOnltKj3tRE
	 48PXNeYuv4lHxPtSjBTxsXY49h5ZC80hSUxkYiFq+rrGHcLAkv1Xq702cBt/NYUxNLylX
	 dx0DreClMV3jI8MgCyAXNHHmYSzeqTdB2+N1WCUBFvB/iJj29HjqtvbbniC4g0ZyaB/dN
	 qso1MhZoLxWrMcknRM3pGID8BhSkPakCD5l4dy1PgHTCIE7mzyIOBLoBylr0EGF3EEbag
	 KN0zExmWDP+OKc5XC7007byPS8g4xciyhA1mtcJWdNCsS5ea5+LY6OZHnBaen+jjE4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oNMPQtk5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.54
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012054.outbound.protection.outlook.com [40.107.209.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B94606A31D;
	Mon, 14 Dec 2026 14:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oNMPQtk5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qC4QyVnDvHVU9svQqHT8YxNaSpDkfz2OCiek1tcv9Euf3xhibDlPLjkhxzTX9a7Rk/up76hz7pCcTQif2EYvM05D5aqMch4s3OLWqha1h6zIiIONBGbcUgugiPKRhl97FXWkv8Me9Iyspsoubu0GfjjfNf2b9TsLPbltKih7FHnuX64uUnpyFY6oM7qiCyx6emV6G3cJfH7a6d10tdvLwlBYU9a2pskSu4ZBsz9297dVTVDuEZcJ9blARZireNB/If3Ef6bnULLQdgeH75xwhf2Ota9LMs2ieg8ntfZrY1AlVhiPNle1oh73BeCzFhtxn6HW3i5XP3/56OX5EqJycw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WPoRTOYZqpYOtqrVEl6EHbm+8hW1oVgQBUREhlYiBys=;
 b=jlnGeTv2pQUiMkHX2TkfRT6Q7ovrORMKJFyYY29l3lwY4MS92bnZ2EfqjtJ2vsW1V8BNyIJUb7dgp+ks+/vLEZTVhlB+YcqpmSuSQOvkWAIgAAe6BAPBt43RxZmFwZoHN0AhJBVlNfc6oya5IX2vgoFpIVyC4otQQGumqZSgYx2LTwxzmXHz5S7TJOE7yz1EkOWbmbv9zSKgrYeC/Af4C6gkQQ36QxP+rdh7mOSpSyyr097DibqbzBzgAJbZt29s5W0xTsR/3dTwxk5Jmh8ZKFJBM6EL5E3ILmnUJDC/Kuq21tz+CJK7EzZskbhspy/5vMtPa7HYkZYZ+Ox4lKK0jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WPoRTOYZqpYOtqrVEl6EHbm+8hW1oVgQBUREhlYiBys=;
 b=oNMPQtk5IkDYgp8IrHc5OI4pJbPTAy9UbLHKb+I+apa1zZvUM26HVLNAzawl7ZZQ3M9NvUpxugj5quUIrFDEpd3eDdACIv8FkkG9EBQkZSnEFHW59ehrWdSc7EWyfEy82u/sJCO8htLDcK080lSrHJf+H8ssZ9uOh4XOvBUEhgrpquPF0FwIReAcLXL70GPbu3lnU+oSI1WHeyFfvHZSSAV6W1XaYi66sNJrLmCbBQmF61+8B5qzeSj0CY68fWrexfEDhwA9U1R1nIVFbcTnYpijQrZBKb/MtqNl6FWTODvyJ59tUtNHQpM0fZ2MC9H9kC2R2hCH+sBXUSRxzv/TSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SN7PR12MB7956.namprd12.prod.outlook.com (2603:10b6:806:328::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 14:21:48 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:21:48 +0000
Date: Mon, 14 Dec 2026 16:21:39 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Eric Hagberg <ehagberg@janestreet.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>, Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, James Hageman <jhageman@janestreet.com>
Subject: Re: [PATCH net 0/2] igmp, mld: do not send empty MODE_IS_INCLUDE
 records
Message-ID: <20261214142139.GA1213028@shredder>
References: <20261211192103.207547-1-ehagberg@janestreet.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211192103.207547-1-ehagberg@janestreet.com>
X-ClientProxiedBy: TL0P290CA0013.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::20) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SN7PR12MB7956:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fd69aa4-f9dd-4348-0adf-08df59ed96d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|56012099006|11063799006|5023799004|6133799003|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OieYjTtf2HckNr6Txs+rJqs49AX2WxmAEZMPQCfB4CA00NWKlvNE7ye/T6WQJTe4iggAxbYbB0m0gQ3+8i08owAOQ48d2gqAe6iEMOsgGziqQeNFygJouS8CKYPyRnaKypDF52Vcs5D9eXynM0zop/xgJhzitMGg9QAEefjd2UUe0Fjz1eE34N6xsIO0ZgzUafuIKwnYgmaAdq0SA2qoxrh+pY1Iei1WQ4rcDxndiL8fhiAyeU03nq5Yga8AeQcrMf7ll3aRoHQ2KC0+GyAxqvVN/CpCd42Dnq0g0eG0GmOfKuEfvad85G7aWjD05i2XhzIazbYwrAuxe3jLVV7/KwwbXvy8/MSQOM7p/hg+TjE0MRqmvFsNTomguyg8pHE8mVmeYuIl42W2wR2IL4fbSja3enPOOb0q3wyr8PNyZ/RV3bcUReSSdKFExEh+aoT1RwTzUGdiZAo4nbv4PW2nLB2+VEjhxA8rSmAYIZ7TpzDCzd0+Os3MgLN44gMiCHmcZY48owXq7EnbWjTyQZ1PNIW0ikmp4UHCUtVdwmkf6gKJZQDUwB/gdphkguSNHqdn1gBMyLHRf7AM1EDEaH24LVst+/FKFcRUsrklzAXVTHVMKPICgUaDh2ZWTCjSf+Se4Apw7kaEwU01y54cAUd8FW5M8hhmoylTiTNaP4/PChE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YtuC3VC5haGjJL2dSZ+FPXyg7yyeVbGZWNnsmfgW3Fbb1ZT55JEL6VXeeJry?=
 =?us-ascii?Q?j+kvKIRxnsiDqT1ivqn4JlzXeDLIGbmOrJe0Jw29dyajUdjFh8aoi7wyubzR?=
 =?us-ascii?Q?z0cCz+BAIFlQEiWgnv/ii5Vhj2F+q7l7/PpHGKzTw0l2dhvGNeoCtVwwnR03?=
 =?us-ascii?Q?3kc4lkz5SrdpdLRjulDsNe7BPcNDS8+dSVtbvYXtItUlKIJ1qGomqmOmYFAT?=
 =?us-ascii?Q?rKknDRNbff0briMhjgP460W2IooGqqRiVYDlgpyVxUihHjPgXzyKYpnR3SfE?=
 =?us-ascii?Q?K6GJJuI86JTcbjwPBc05gemGxquF0TX0a152Q7FsCJqxA8cEnmfw/H4XVuwW?=
 =?us-ascii?Q?/fS88wPUAF9nwfC/uKgn4O3nvJlujTfnjZUND62DV36vsONFq6cfq44l+ufD?=
 =?us-ascii?Q?/QumtvMm4OtESPRagI/aPXHT0VAWC7r53IaSZLXgTsDila8IrkujcgjJzOFc?=
 =?us-ascii?Q?x89eJEw2Omj5tWP0aaQ0xx7cFXh9Vouz5c+IHWKw4R6FtMIuSVFlJU4r8Zya?=
 =?us-ascii?Q?jcJildu2jYGHyV4Lw8KfGATmtKMgT01O5T2MkOWsCL0v29xi/qs4EwG9Khgw?=
 =?us-ascii?Q?1PC4IXfBPZ2HqaeK8GbS7qeByRBo/e+AyCI2M0YDuph4yIdj4mV3H8uWgs5c?=
 =?us-ascii?Q?skZoOiiwBIdpT8bImTORF062lHEDBciKi73vkA/ek/r1ofHIZ5wOchICLtKM?=
 =?us-ascii?Q?oy5Iu6YhgJh/8g7NBWvrHrhbEQ2jC96YvU8byokYQAyGz0SkEYKaJMUexs9M?=
 =?us-ascii?Q?RbGVG2eIjJw07RYDKXMusxvV7oq2YPlz9PlJ8zBEKxF/Y7G8BbZwd6lhSRtW?=
 =?us-ascii?Q?laf1Ek0Mpf/F3Ir3W1KIWFSTofRZGFwO7DRlkTa1ubXWla8XoHz+MuIrtYZi?=
 =?us-ascii?Q?RkroOFcAxnkUFw1Z7aAonxchthcHFtL6jzgbaHkhB2J6QdA59SauyCN2loOt?=
 =?us-ascii?Q?A1bP1clpYwsDZVmrjtNy/zeC61a8n9hmjE9DDYPVtPaTH2cDwB2odiSbtv3I?=
 =?us-ascii?Q?9PEWb0wZ1oWc7F5PlRnpCohP51cbYhInTmGppY+caGqHNkGcTxKhh3FQTPJb?=
 =?us-ascii?Q?9yY32MUu3lDlKGzJWSE8CeQJ4T5Yvctp7uqcsgK9qj7ozU8XQQcgHqGBW5RS?=
 =?us-ascii?Q?egp9ESCukyG+0SsMO/ZDqsfTyrGEpRJH3lFC6jeqKjRFnxXbWdEcfy3zcF4z?=
 =?us-ascii?Q?g82nO2P4XO5G/Gnp3461mKHSiwJf2BJaqb5PJ7ezdp8z2bBKrhsivBxnqpsc?=
 =?us-ascii?Q?zzYlgkgTyCttf8fvT9axemcbkSivdFY+gRc0cO0sKa0JC09uFx/xtI8zmoxN?=
 =?us-ascii?Q?W/A+xdnInJToMCvL9jJgZ54oBjQQ7y6OztfwO1wes9yNHL1FN949jIRornP/?=
 =?us-ascii?Q?jGUoHtfpPFNWjzDR7727nHFiT+dC0RII9tJIQXAXmj2UreK/jPGWCGD/mfC+?=
 =?us-ascii?Q?5pSH0664o6gVzfThbA49s30kQyqysiZrx6ZvNkWnEALA5PkmJzgLZvgb9x+g?=
 =?us-ascii?Q?ISAuiAWRxcdqbLCq5NHH5YZLshKitP3CnlozAsILvPFVFO+o9qYevLRWz85w?=
 =?us-ascii?Q?xEl8lp81fb73yy8j5TqjwwadnJu9bZPaI+XA2WQxcTuh55DZXyPPxa1OaMNN?=
 =?us-ascii?Q?AVt9Zp3wnFqb/X8SqqfFoZz0HbPM9cPI9jZBYNO7a7wf+Iki5UFfuJXhfbBp?=
 =?us-ascii?Q?Sdv5nIa6pW1U0wvcUL5r8YEMAJ7Y/KxBNKmN14FZWcmBhNQk?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fd69aa4-f9dd-4348-0adf-08df59ed96d8
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:21:48.5200
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bAo5BNx3HVEc+Nn9dqZN40JyCQN3PswsVdrLzJWKWOCPS6LrynkZ4XvxFKNiyM1iLI8RIhsuAt/WLnOo1Bg49Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7956

On Fri, Dec 11, 2026 at 02:21:01PM -0500, Eric Hagberg wrote:
> Linux can answer a Group-and-Source-Specific Query with a
> MODE_IS_INCLUDE record that has no sources. RFC 3376 section 5.2 and
> RFC 3810 section 6.3 say that no response is sent in that case.
> 
> It happens when a socket drops the queried source while the response
> is pending. The other sources of the group are not marked for the
> response, so add_grec() finds nothing to report, but it still emits the
> record header.
> 
> A querier that follows the RFCs ignores such a record. Some snooping
> switches do not. We found the IGMP case on a network where several
> hosts drop the same source of an SSM group within about a second of
> each other. After the empty record the switch (Arista EOS 4.35.4M)
> stopped forwarding the other sources of the group to the host until
> the next General Query. The MLD code has the same logic. I found that
> by reading it, and it has not been seen on a real network.

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

Thanks for describing the real-world problem and how the fix was
tested. Refreshing. Many patches are sent nowadays with the sole
motivation of making a change.

Do you know if the switch is working in IGMPv2 mode? When in IGMPv2 /
MLDv1 mode (the default), the Linux bridge treats IS_IN / TO_IN records
with no sources as a Leave. See commit bc8c20acaea1 ("bridge: multicast:
treat igmpv3 report with INCLUDE and no sources as a leave").

I believe this commit is citing the wrong part of the RFC (section 3.1,
which describes the socket API). The relevant section seems to be 7.3.2
("In the Presence of Older Version Group Members") which says that
IGMPv2 Leave is equivalent to IGMPv3 TO_IN( {} ). IS_IN( {} ) is not
mentioned there and according to section 6.4.1 it does not change the
router's state. So, IS_IN( {} ) shouldn't be treated as a Leave. I will
test the following:

@@ -2986,7 +2986,8 @@ static int br_ip4_multicast_igmp3_report(struct net_bridge_mcast *brmctx,
 		if (nsrcs == 0 &&
 		    (type == IGMPV3_CHANGE_TO_INCLUDE ||
 		     type == IGMPV3_MODE_IS_INCLUDE)) {
-			if (!pmctx || igmpv2) {
+			if (type == IGMPV3_CHANGE_TO_INCLUDE &&
+			    (!pmctx || igmpv2)) {
 				br_ip4_multicast_leave_group(brmctx, pmctx,
 							     group, vid, src);
 				continue;
@@ -3122,7 +3123,8 @@ static int br_ip6_multicast_mld2_report(struct net_bridge_mcast *brmctx,
 		if ((grec->grec_type == MLD2_CHANGE_TO_INCLUDE ||
 		     grec->grec_type == MLD2_MODE_IS_INCLUDE) &&
 		    nsrcs == 0) {
-			if (!pmctx || mldv1) {
+			if (grec->grec_type == MLD2_CHANGE_TO_INCLUDE &&
+			    (!pmctx || mldv1)) {
 				br_ip6_multicast_leave_group(brmctx, pmctx,
 							     &grec->grec_mca,
 							     vid, src);
