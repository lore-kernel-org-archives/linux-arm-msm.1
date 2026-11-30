Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026242;
	b=Xck9Ob+uCzltUY3ksZmgHFHm2QGUiiHeQVtekTnk/9wOUyJqupumQLb/DAZ3WgXnNrHZ
	 knoF0rKFpi6kd+PC7CBA0IqRzXwuZzLaCxp6nyErSgkGpDp51gHNL5YjEPgJERVfhhWk6
	 IjtB+49aJJhEUSEfgPF15HYBAee1W3Lm3Y+Ntu7k2X6J0KQfJ3rG7RWMds9EQIgFW8W3R
	 ++HB95rQxr+FNLcwfQ8TvqU/5QIYiw6dDqPsppfPLWxZzLvAD8JC9a2cq/oYjHXUDy7do
	 uiq8HaYVIiOBUg0o6oq/PMU9Qh8BfOOIIq7ydw19ZMcLwd/MfTBH4ZysjS7zy+DFU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
	b=2XyXRlWs4bky4rHPaAbNSumRmEJBthynU16nQgogOM39dHhtYLtFhrMTFr2NmcT6stnv
	 j+q8dAPTHFQnjUOVzi/w4yn8I2nZ7OEKislwXCLUIdAUFTAito1/PuPpEtKMjuWs5lfXh
	 VMcp8+ry0KXSeLUOV+t4B2qYZ5mSHo9yrBJ4K0N7SBAX3CVHXxXy4sG3D4JgCe+HMeuVv
	 CmJFqM2yVOJHx96PASMnZFtf/DE8Ih3KkpsqvU4c/voPC8d6irp+bRkg3EpGY+SH1Sag0
	 i/Mk/7peqN9H2u4/ax8fNaVGfYISMhkhT/1i7dBT3mKjkllKcYPEDXjQZ+be2r2G/Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mf8IZrXo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8cn1ojm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8315606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8315606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mf8IZrXo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8cn1ojm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6qd0s2863619
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=; b=mf8IZrXoALy/fniV
	gKr4aQResKTtHwBmZmj7Ay0Yqax7G+Of5fdMfvf7xy9Qj3I/gh69DvUS3vhBWFpx
	onsBr0Ley2MeZdQvS7QUEXp7ZUYMA0oE40thOG1gX1lFcB6W7OGgn/VIpsdbBIoX
	qz09Q+kKNveC5fCAdHrebH897hFVHK7xJJ7NAQeR/omSVY7VBoTgM72JS9UmUxXC
	GmtnFYwOvZOFqVGt9LbRKJ7bz6sCD2BCxtEV+t4LWhhVpooI18ysI+l/IyQ5jyu1
	BZiUkESbaBCT+2SfoIFNtiGF5zVlKvHRfNp7ml27B+TQPtCSdRpLK/WY5OvTICl6
	G7gNqQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenmfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:10:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso7210237b3a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026240; x=1796631040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
        b=G8cn1ojm/Z3AycWG2dnCUbVWjrcGuAegfDzF0Av3Spj+YnLOYgl0PcaHARPTKqCsyM
         hF4dMjW4ZNHz3cVVDcdMVvBiZcXaVUkhmkgFDLZh7ebvBZG1OqATrobCoB5hhYvho315
         lGq8AWMaps2AhWVciCSroQ/aeDRdTIMo3WWr5eiWHFUqp40EkYGofPA8jsMe9jN3oFMn
         P7otCpj23Y9oD5Ii4hx+xavWaHCNecy/pcmj5gVhgUba1A2CCYJyw62u3y6fiP8o84TJ
         wfmm3QaV4xRrNl6DgQ6kTdpbMvRjUVy3EShS61rTg8+pdIjUeK2q368DBX9fLcDBt0tE
         l7fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026240; x=1796631040;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQn/ZX9hSYmtgu9T1Km8o2S9lNroS6eLW62MIHZROrc=;
        b=rJGC7TmMwLx67I2N2+o+nRd2faLO8HmQJppAsXe6Phm7SHLt4NkKKGsF7+i59J/+rx
         sI/zigru5urBgdVVGEIEWYzYSiPLrWZwJlDXTJW1KlN57X15+Nj4jbuvioKnZqobZx/d
         bBmmamrlJNHeM16axVACzYiXRpemevJ/I5FCVls9krRjHuhMnutFSoGKSl3d7/kkInKM
         evVylYpSz7KXBANHaHzQuwOMRVZlQK3E3t0TiFOatMuIYZarLn8Om5/NMhs0YdgwEOww
         XLfevD9j1Jo0vA5Nr+5Kscix6De+Ptw4YUYPbVRAXo1Iz7wtX/KmxBrx8SbO/lZOksNW
         vIfg==
X-Forwarded-Encrypted: i=1; AL+hErFvmvDULVzobr/WQIuDZYx0PKYHd6Xon72VawrcgNoSmJi8pnJ2QoU0MAAamrdRUtexAE2in17Sr0SCl1gC@vger.kernel.org
X-Gm-Message-State: APuU4Z+mBMdcWwXAjgPknv+9QyxwEoJAHPNyXBErQF8Hc8iQDPFPCbPp
	4SAi1CqZjTK3AfUouO3pKIz1jOdiSd3kD8okLj48G85Oz3nL1EpZyGcqoAPBHekUGOJWi5wTgmd
	b58Y7/yQ2e9LxBWzLDlMDL1Ct3JSy2jcS+8TG73zpqe9xIId7D5t1FoS6C7SB40T5grpM
X-Gm-Gg: AZFdTZehbphUAD+ho65Ir3Ljt39F4wvMInsMbAWPJV4N2vq3fz7o+PbcWwAtmkE2Czi
	J94rxN9gDUmb7HQ29841HNfNKoSczM/iyR1/HcrYTaDFvBYlLB37crCbh99jVLlL+cD7ueNpP0L
	cuH6rWCW2xJmGSi3A4PhNYFLwAK2EC9H5r7WcFwIqh54Nh8R5/MIDY5KXTev1R5rw+7h8anpKbM
	KpQIAcTryLtXA9ofy2P2EFmqIxDxjkLttZ4Wp52PfsEhDKjBAreSbuscSj8Ki7focYAqMkPyChG
	g+yCeGgNEl2YfBEyf+aujcszzr1wfzKhKDJ7jUy1PNUqlBrgJ8i3hPgU1n/2e0TPn9XhwILr6fb
	i8ZI4vQhwkbHsDwPXLO/Oz+Lzftp1RCh3lHr9HGNzgYassTskFbY5SEawlhZQ135gqtdzJegiWh
	GvDg==
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id d2e1a72fcca58-8c876739fb1mr29997087b3a.0.1796026240286;
        Mon, 30 Nov 2026 00:10:40 -0800 (PST)
X-Received: by 2002:a05:6a00:368d:b0:8b0:5457:9477 with SMTP id d2e1a72fcca58-8c876739fb1mr29997070b3a.0.1796026239812;
        Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c86d821637sm17631033b3a.0.2026.11.30.00.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:10:39 -0800 (PST)
Message-ID: <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:40:35 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: fix self-deadlock in
 fastrpc_notify_users()
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dhzOCfdjRd2AQSy-1y6-251eDstdiubl
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d2f80 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g--68duIi62PeIg6pEMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXzAJ7bsGe9GE8
 NQpEgR5Kiq1k5w7y0MXF9JsThYBkq9VGRRxwhi8KD4CyBgwaaqvPMep8XhAySKFcoFr67THTSUd
 60i7EZCBiwiQ83ut0Ty71a6srTZKvw59NuDZmjjurO2avDPPxO2f6KtFohCKBKBy/e+5ZshrPWA
 tZmXF4RUkiu4g1ex0MgFtNKDgDRo/p/8ljcPmqSSOeJG6q+IHiBCCNXvySZ6bv7u1Pmj/FAQ0Rb
 4+2eJuS3I+hnxemBMACBnGX2dk6Ei5AI2sxIqjuigpxalZW+NXXzXZpcQ2rS8psLuaKVnuwSNuW
 6FoKZEsu835dMjtqui163oEKRqevrdeSNAhOX5/mZBxm3n3efDJ7Hsy0s+B2e4GOKz5haG259Eb
 PMKQxS3X9wWzAR2oxWbCwiAz2+6pKRUukqCQRw/R7ezKq6FzOagn/2pyu94tssC6q0NdYhVCXob
 Mx1sWJsonHqbnvoVqJQ==
X-Proofpoint-GUID: dhzOCfdjRd2AQSy-1y6-251eDstdiubl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX52voZqCgiOek
 l8GlNEowP+dU6OcX16wFi/AE92lpG0H3pvZoudVR60v8ug19yNOxJQ3HBwLfXgn01T+R8y1zEkA
 WGeGbH9io6J/wbC1B13iVjuobYG8ZtU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 30-11-2026 09:22, Shawn Guo wrote:
> fastrpc_notify_users() holds user->lock while it walks the pending and
> interrupted lists, and calls fastrpc_context_schedule_put_work() for
> each context. That helper takes ctx->fl->lock, which is the same lock,
> so the CPU spins on a lock it already holds. Since the caller,
> fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
> the CPU is stuck with IRQs off. Any invoker woken by the preceding
> complete() then spins on fl->lock as well.
> 
> This is hit on every remoteproc stop of a DSP with an active fastrpc
> user, e.g. on Nord Ride:
> 
>   echo stop > /sys/class/remoteproc/remoteproc1/state
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   ...
>   Call trace:
>    queued_spin_lock_slowpath+0x248/0x340 (P)
>    fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
>    fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
> 
> Add __fastrpc_context_schedule_put_work() for callers that already
> hold fl->lock, and use it in fastrpc_notify_users().
> 
> Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I believe this[1] addresses the same issue, can you have a look at this?

[1]
https://lore.kernel.org/all/20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com/
