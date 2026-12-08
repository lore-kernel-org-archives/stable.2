Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713668;
	b=fD8WCenu2nuW6Zug2KoQvpnOsIncJ8ayfM1jUrkdWwChSgs2nq+tOxXsi1QxdwsZa0e8
	 DI9QMg+JHU4bU5d/kDnkeCL912HKj2k2PNJcVe/scwv+457iIv1AHywk2qIFdW0vJB4Bu
	 zc7V2h5oPRe5Km4ku43V60xgs24/TtTjFfVyatHzdT41QQPbYCq0hWxYa/I/cYM8X9NMH
	 l7e+GaaYulafX4NtDBLly015JspTRfpdD6YVg++GVODpZ4HQ0vLrX1h3MhYsiyWMreFij
	 87I/VxIl3w/1PkS+KeuRT8WMkSXFUww/yoDitCmKyLupkgVyxzwLkvB6NjL8j//9P3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713668;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=BR32ieM3SjV9+aGjUTRhGsoCFer3FQa9BwUS4tKoG58=;
	b=OpMsXrV869Fh+g+JR0SX6/suR+7kNhVF8PCkRSohROg3MSDz431Jz6JLwAZDjWAHA8W+
	 h7kOp/SBMTZbLd/3yoxbrOoLD8KU0s++ZPnlZIi5OquNUkEljECJaR7hGmDUsKRQ448DW
	 snq602Ho7oyA8S1FE5kW/QtwEUYAHqalTK1rWieMU4m/hRqsDou/gus8mPOHcCHDZ8zYM
	 HbTEoQLJYcGzXRnVacuIddxqgCmOMMbI2xLU9gyrtQfHWp/GhtADE5sHGQoIJ4WxTTjzf
	 314b+bOI9Gud48kNdtHQx4Vt0R5StF4F45hl9EXKBxT2umfR7e8LBH36nM96bRpGNVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LOVbbV5s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.57
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011057.outbound.protection.outlook.com [40.93.194.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB91606A31D;
	Tue,  8 Dec 2026 07:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LOVbbV5s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aUL1ibBH0lqRnOgnFHt7xJ0hxFUGuCBVQC5R32udmwE4Tc1u98MDNEpxcgBgHaH42HfDdLiVedkUkccOyQLntjT90hsFkcPhBrdKp+oXAVYQaiujqkZstu/B/bDxruYud8MEinZ5XvCZi/mY2O0gdTvyN50ranXTCfix/mVcvyBc5m2kT15GdZLEo5jP5FiKBRx5QOi9hnnFUhPWcovSVx937+rBAdxQvE45Ehd9NgDpckKpwL68OzrNLutRZZV4oG3FOKOLznRB6wXxbENarXI2PxXStqqTaI6uQEH35OCzZsAs0nT2cXblFk9i9RnSLWGow7Z9AA9izotDKOIF8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BR32ieM3SjV9+aGjUTRhGsoCFer3FQa9BwUS4tKoG58=;
 b=rzCfCFDJ/h8L/LGmPShK9Cwk+9DleY7q3GvYFkJA5SBV4SAhW577vmUSfnu1atNavYPM4EHXCM8L/gqTcDNv81iYkn0x6q2Au5c49hFa0bumdAl9fMfmsMl+0wWTebEGFDw33k1VLtKEvX4x4ALOq6hDpRPwzdHD06V01r6HhM3bNM6Wq3Z93fa+PM0s76jIVY2qanihYB4q+Yx9iZoP0I8B4pvNwRbOicpCJgnrnnwkemdmiKzxg9bszxH56GxX7HH7QerW9RL2qQcT4327l3rwfsn9UvbRhB791OGYD6n81b3ASaRuXyHTVtvUxWMVszfCMogJ3oz3jlTZQPHDbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BR32ieM3SjV9+aGjUTRhGsoCFer3FQa9BwUS4tKoG58=;
 b=LOVbbV5sd5VxwdOIIkhNR+c0bVRPqUlFrUCkHfb0apqmNZmCMvAgvH0pFnW966HL/2MnrKIr3fq4yv0yf3KUypP8bo5jtKcsd5BeKgrvec00HiaXXo92yNMCVuJ/bpO5Jm/r+4avgmV5edo+5nloDNKtGbs7cskCypgDjar34zZxdlaCTyYq5TVMT/SSKEwFEn1O9H1P81h3o8YYJJoIbTnBZFlyo7vQwxMa1dZ/kaD7thyRczpk8aN8l1VBVNHx6zP+DGR6buCV8QDIKj66lXax4EJIANYcuG6Y+gaQMgMrXXYhhJGkd6uLRjf91lCExFgTaLdCOWmRjVsctP/4Lw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SA3PR12MB7806.namprd12.prod.outlook.com (2603:10b6:806:31d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 07:07:44 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:07:44 +0000
From: Ido Schimmel <idosch@nvidia.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	dsahern@kernel.org,
	horms@kernel.org,
	kafai@fb.com,
	weiwan@google.com,
	ozgunkultekin@gmail.com,
	Ido Schimmel <idosch@nvidia.com>,
	stable@vger.kernel.org
Subject: [PATCH net] ipmr: Fix use-after-free when resolving queued packets
Date: Tue,  8 Dec 2026 09:06:00 +0200
Message-ID: <20261208070600.821420-1-idosch@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SA3PR12MB7806:EE_
X-MS-Office365-Filtering-Correlation-Id: ae23499f-1b9a-4dfa-c0c0-08df54f9f4b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|56012099006|10067099003|261022105027099003|261009223027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	kN4CbUP1OhfMLy5KJr1OvQejyC5JXvryS7MP7fn7m2mgiiVvU5Kajt9UvcpYzLUtIjGdGMBwjgnrkkeypncZIK3dOiNp23Cas0F7DHaAV8k/cT9ZUM3r+03v/2WHlth5CGM0T7klMU7aVSB31WKN2B7q4CAVcJYViH0qDuhxevGmrHxLTQLZf/LEa2YbgLCo/vqrETvcW2Gg5HCXDj6hFhtLKjPimG4SdKtrtUNHus88r8jGlw2X07n7fg1lC7ASkGVY17hoDKpOH09E3PjMfDCYVDI4ODd6jraH+X+OeonI4oMUkw8cY5mcVvY4Yd3z4zU8asdlIsolhz/nJeXmTCMzsELMhcc5DT+3VrX0FaXz+3+AcSdUdUnrFAZiFIpDdkbtvAuSuzD0TJAwgJOyg+myz6KVDQBujc8mxdzv4S+iFOpbIMxQ2oM5bpLYhUVDfBtsS0g0GSoV2LxKcmS4hae/B3jxUHboZqOtuqaqyK5Sw1VFAEpm0ZGXnThF6olMpptKSWph9QLjszFg08Xyh+j0tQAue6rerN6jansPMp3x+bIrFGtvrFzgNJWuiRFm/N7jups7qpNVujOlwXDpg+oBeLeylMS6P7Pft9XC0tsmixjSEJ1hLTzYoKDUjybMTfWxmdqZgDrU9PYM5isp45oZ6Ldvc9KzarnQECarQTk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(10067099003)(261022105027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UzN0RkFTMWRKdFlkY1VHNUxkYUllWkx0QWxDNWQrTUlPZ0pURmlOdHNFRkRW?=
 =?utf-8?B?Zk9kVVVlR2ZWS2xOM3RtUEJVdW05d1FiVXRucVZyS1N1QnZvcjhxdGx3Z3RW?=
 =?utf-8?B?dGR0emV3bjJqZFpHa3FpRkZSSUJIQklvV21US08rY2cwalB2clBtcjQralp0?=
 =?utf-8?B?MEFxMEc1TDJmVGJRS29mY1hUSUhjdGhPZUhsTVpNM2k0dTNlWDFoQVlIa2kx?=
 =?utf-8?B?SHZMandGUkdYb0o3ZkVxdHRtbk5iTEJkcnpUWWw2bnByak1Bcm1vTUpPeUVp?=
 =?utf-8?B?VmliL2JlNFhIL2VZMnBhM28xaGdPNTRBWWtBb2MreER0blBrTGZ3b2Yrb2JF?=
 =?utf-8?B?NTVrT0N4QW0rVG42MC8yaWsvZ0lpZEFTODI5SlJleGtLNmpxTEsyVFlxa0xU?=
 =?utf-8?B?bEdzTUJNc0pScGg3cmVFaDlWbzB2UHFtQ05VRzJka0cvNk5QVGFKTlVQdlFT?=
 =?utf-8?B?cmFTbmhraG5EWk4vTkVORENIWlEzSFhYZjBXeFArL2tCWUNzR2dTdHR5MWwy?=
 =?utf-8?B?OEIyY1NoZ2V5VjhGYTVxSkVwenRQTThKTjF6S0tqbGFSSGNhMyt6MVEzZWhN?=
 =?utf-8?B?VjZBQXllSEZabUdyQStqanhhd3FBbnp2VWxlOTd0UFltUFA4bDZxTVc5VEZF?=
 =?utf-8?B?dW9tcDlmK3pUWDh3K1FFNWNXVEx1UVEvOGlEd0hRckErNlFSTklRTGUrMSti?=
 =?utf-8?B?aVh1UG1xZEhXQnpJVWMwdlNNWWhJSENYN3J6bVBiYkdLM0o3WVFVSnQ5Uk9t?=
 =?utf-8?B?ZFppVm5GY2xja1o3SS8rRldxK2o3Y09sdUk5SjRVV3dQZFFlK3R3aWIvWDk3?=
 =?utf-8?B?ZU50djBEK1dVaGxyTXk5NWNQUTV0OS91U3FrOGdNRFhlSGsrU0ZiSTAzSzJq?=
 =?utf-8?B?akZJaUFnRk9PbFdGL1doeFVmRHRsaWhrOWp0c0RUMlQyL0szSGdhTCtEM3Ro?=
 =?utf-8?B?d1N6K0JGRzJWczZYem4vNHIrTDFrcVhCeXcvczJya3gxeHlJR1p3ZkpOeEQw?=
 =?utf-8?B?a25nWmMveU1ISHl4YjBoWEVROHd1VUpRVTZlcjFSSnF4d3p5UmRxbHF5ZzR5?=
 =?utf-8?B?enRSd3lWT0pYNWM1c1lEWGxRMzRIZkNaVVB4Wm9Ud1VrOWQrTnFPZzdlVFB4?=
 =?utf-8?B?ck5pMFd5U2ZSWlM2ejdSTHZZdVFMa3NKbmZWelVuZ1JQSHpMNW9ucGUwWG5E?=
 =?utf-8?B?enNyc3B3UnM4UXdyaVJGWTR6UU9mZVM4d0IrcUJ6TVY1YUF6bXNZS3A5T29X?=
 =?utf-8?B?eUVDYlMzQ1lwVVdtM0xJcEI5a25iNnVYanQvQ2U4MTJwZnFDTHdtT0JIeEVl?=
 =?utf-8?B?UWdMQnFYSEpZZFJZSm1mNWdmZkR3Y3lBMU9GTHdyUjVZdE1YeDBJeXo5T1hB?=
 =?utf-8?B?dXBMSS8xdUlVdFBRQ0dUMlgrUkVRQS9vRm4xSGVPWUI3NUtRME5hcU9valQy?=
 =?utf-8?B?RlNkZjlqTTRRU0daZ1Rkd24rUG1URFU3ZUhNT1owVXBiMjAzNVVCd1JkZkFz?=
 =?utf-8?B?czhMajhPNWZFeWpDSTNZVmRhL1ZFdG53NE93T3ZpM3dQWEdZZVJGRGpWRnpD?=
 =?utf-8?B?Z2M3ZnpTQ0o1UFNkdEdlWDJIenpUL01vMGdKdUFnVjZzUkpzdEVvazJ1aUF2?=
 =?utf-8?B?WWt6azY1aGREaG9SQlFFMENyZW1VcHdFTlZUbEdFUW1ocldkcFFSZk9RdXdW?=
 =?utf-8?B?R1p5M202cll2alJsUU0rSVhYZW1yZVU3RWEvdmlPUExNYldLT1YvMnEzVFVz?=
 =?utf-8?B?Z3BaTWNKQisrRG5RSW1uUTdNeUxXcWdXb3N6WXdHMkl0NU5TRTdlRUVsdEFm?=
 =?utf-8?B?QzR1UW8rUUFaYk40dFYyUUk2SndHUmhmNUUvMUVLRDZMajMvMUZoT0FjR0JS?=
 =?utf-8?B?ckUvWFRNK1pSaXpidUI2TUJXZ0FjeXNEVEgxVExEM0RmUmtFclM4RTFYUWdx?=
 =?utf-8?B?NHNtTjcrbDY4bUZqUHpuODlKckQ3N3FkR2UwNzhIVGV3Y2xIckt3RDYybm9N?=
 =?utf-8?B?b2pIWWVqdWV5V1pYRElJU3FuNGRxRDQvekVXZFAvV0VRRlhJQ3dHeTJQcFVU?=
 =?utf-8?B?WWFTdCtUY3piQlE1RmlKS0NJTjFNcktzRVcwWll3WXZKOC85TXhvbnJUTTBo?=
 =?utf-8?B?ellFaS9SL0JVZkVCUm9JaHovdEFWSFRNejh2S3Vld28yd1dZUzM0K1BJU3Vh?=
 =?utf-8?B?Sm1QQWFqK1h6TjNKbU5ueXFBejkzcmFhVFhzRmZsZXNFdnE5TDhkREV2WHky?=
 =?utf-8?B?cER5TUIyREt0aDEzdFRsdkw1OFk3TEYvNkpHcTRhLzFWZ3h3NG9zMHdORVpy?=
 =?utf-8?Q?64fMGUUqbqcTxvjTnn?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae23499f-1b9a-4dfa-c0c0-08df54f9f4b8
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:07:44.2034
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yac8DS3pZ/Xs10TSLXkxHtbPiehKQP38ZImlS8QEX91TMCntlarxC7wq9wGHnfkVZZdAjCRm/j13G8DA/0cbLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7806

UDP early demux attaches the socket's cached dst to the skb without
taking a reference. Such a dst is only valid in the current RCU
read-side critical section.

When a multicast packet does not match an MFC entry, ip_mr_input()
queues it (or a clone of it) on the unresolved queue of the (S, G) until
user space installs a matching entry or the unresolved entry expires. If
the socket is closed in the meantime, the dst is freed and when the
entry is later resolved the queued packets are forwarded with a dangling
dst, resulting in a use-after-free [1].

Unlike in ip6mr, the dst cannot simply be dropped before queueing the
packet as ip_mr_forward() uses it to identify looped back packets.

Fix by taking a reference on the dst before queueing the packet and drop
the packet if this fails. Do it before taking the unresolved queue lock
since it is a global lock and we want to avoid doing unnecessary work
while holding it. This also avoids creating an unresolved entry and
notifying user space about a packet that is going to be dropped.

[1]
BUG: KASAN: slab-use-after-free in skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
Write of size 4 at addr ffff88800b852080 by task d5-ipmr-noref/328

Call Trace:
<TASK>
[...]
skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
__sock_queue_rcv_skb (net/core/sock.c:512)
sock_queue_rcv_skb_reason (net/core/sock.c:535 net/core/sock.c:526)
ipmr_cache_report (include/net/sock.h:2553 net/ipv4/ipmr.c:1154)
ipmr_prepare_xmit (net/ipv4/ipmr.c:1949)
ipmr_queue_fwd_xmit.isra.0 (net/ipv4/ipmr.c:2016)
ip_mr_forward (net/ipv4/ipmr.c:2182)
ipmr_cache_resolve (net/ipv4/ipmr.c:1063)
ipmr_mfc_add (net/ipv4/ipmr.c:1341)
ip_mroute_setsockopt (net/ipv4/ipmr.c:1550)
[...]

Freed by task 0:
[...]
kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
dst_destroy (net/core/dst.c:122)
rcu_do_batch (kernel/rcu/tree.c:2650)
rcu_core (kernel/rcu/tree.c:2919)
handle_softirqs (kernel/softirq.c:669)
[...]

Fixes: d24406c85d12 ("udp: call dst_hold_safe() in udp_sk_rx_set_dst()")
Cc: stable@vger.kernel.org
Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
---

Notes:
    Sashiko:
    
    [Severity: Medium]
    Can ipmr_cache_unresolved() avoid taking a destination reference for
    packets that will be rejected because the unresolved queue is full?
    
    Answer:
    
    Only packets carrying a NOREF dst (UDP early demux) take an extra
    reference. For other packets skb_dst_force() is a no-op. The other
    option is taking the reference under the global lock, which the commit
    message explains is avoided on purpose.

 net/ipv4/ipmr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index 836f3f95b20c..9c7c8a74c988 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1173,6 +1173,11 @@ static int ipmr_cache_unresolved(struct mr_table *mrt, vifi_t vifi,
 	bool found = false;
 	int err;
 
+	if (!skb_dst_force(skb)) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
+
 	spin_lock_bh(&mfc_unres_lock);
 
 	if (!check_net(net)) {
-- 
2.56.1

