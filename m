Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089403;
	b=pkUDGJfM5tTK1JP3pVGhseGkHitZ3+PUtuuLOqRhSoOLzVe2nP2aXam9SHVYX02SUeuh
	 eprblsiPN7+Zw8R9nDxOozRNuUsKFYi0EAlHxVvQpMS3D6DOkWmUcpejk6lDAdenZmPlC
	 ELLVzfA18apt+82oQPSzVtf4Xn55v5DOeykaxUQjNaOQgI0iFYjvX0IW04Xhszn0O5azw
	 roP0sR0ngeFmVIINtPNPuoepopsvkjIZXiNvqw4wh7vqVbsi6U5h+ADkRzDVpEXXkUFLl
	 Vw6uj0tl4uE2rWtLZ+IP1OQh/9Wz2R/UwRxBU0Gae+tc0N6tKzEGDj+fZSKfcl6i3Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
	b=leFxLM4pW2XuQHMJpObrGl3H8mXmTKo/8ZtiF5jkLKsU96XBs7S8J7DMeiupgNkSlyVS
	 I949drMXnOs5GAEkQ4jbpKN/ic9FDpcNEgTYOaJV/LCyqgi7ucFzyzy49/n+KyviUrlXz
	 z1fLukaIPts8aE9PpbcPtU0I9us2aImPRGJmbgrqUTjZr8VN0lKh/yfnGWCnmgV+aXdid
	 jTBAoKAmTUKeRwz25pM6b/yBwsSahlFe7b7jPP/1PEN9Og8gBElkr6k2nQnKHx/aEcuv5
	 lECxZLKgv6OnS9UyOkrnmTX/G/xe/yii8voWp9GWhdVIibK4zSBpmJv7xETPUtd8REA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2zLnfpr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkFA1RQX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8FB606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 01:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8FB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2zLnfpr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkFA1RQX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WM4w410069
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 01:43:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HSZv9pkRnCGcqBWkjWr0FlNF
	4KxfJZ4fTuhpxJXXBuA=; b=c2zLnfprq1vM/TTJjsIkuiW5boWPSKibmrhKcm+N
	CyL3wWEHFNJggiC/Qeqice7WKmk1aFm3nneHlrFSRNlnRkcF8J8HDeW/8+aBiq/E
	T2rLpEzsxc3Ok1AAuJQ6HjyxEwHnOVSwBwmg8PzaZjM8g2Pajc/HYsrgJZtbafK4
	LBBjAFU95+dprytWiCX4BZAnlkxCB8drE8gid/NL1Mbhc5VNC02iL5l4SdYsS5U9
	IH6RQHsYn8G2vh1h6pLmFPvnJ/xeyfxmncLTzNG7tu6TceRMUJubnqCi75Uk6dau
	w/czBLCUiI83AL7DHYUMmLZI4ccbZT6En7MXHKRuqYiH4A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udb1yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:43:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so10652893eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796089400; x=1796694200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
        b=dkFA1RQXn0x1I3IrCiuPJr7oVzI59V2Ii0pFC4nPejkpbZBQ/d4Dj8V0a1AGkDufWL
         ik21t8rR2hSliF7LfLo71YZO/ppZ/IaqiJi6Lllg0f5Ho8wjzxOH2ns72AUuEj0bZK7R
         Fwohv/95l0WBUODYTFyEM6qeFEUTx6jOR2RN8dwYoNu3CQ6GG8cZyy7Q4PWXcCVJ8G/S
         b65CJEatLLtLUGh7k/QZ40QkMTxEF98u0YzwyJNKh3oI6wfHxAd/gLxQAPRLIQWcPHZA
         XYFq3SwU/i2IJJRDLHUUvqSK9nR/q+mFucsdwoTyouhX+KfGbo2Xwy3HGKt4xD+EoOlS
         Vn8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089400; x=1796694200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSZv9pkRnCGcqBWkjWr0FlNF4KxfJZ4fTuhpxJXXBuA=;
        b=m1j7EX4vZ5KTR7YxjrUBYnjSMl80D7fA3nkrP1cjRr6gG0XxKUXC7AW8zP2nDMO2lk
         HxETVeAPv9+6UTwvpdDUi+e1JhHRzzpX46O2dAEDvUOfupXxLvGPxnfyV4gQfksszXj7
         H+7vl95B+qynIEzyHmTu3VNLy5trbtwxsQmonRyt8S4oBPwVVFA+eUCp90QfRLjUHsYR
         QuaMO3RPHm6L6hhYAtbtuvQUhdhq/09nJX/V4jGy50SPX04fJP9xureYi/Wp1eR/bztX
         Umx1QXRV0T0ceqQhPKT2Lgn8MeW+D1/2Kg1Vs86UTtYi1YKRPlI7wuvaiid1trnskjLx
         5BmQ==
X-Forwarded-Encrypted: i=1; AL+hErGfY1w8UyW0TKb32JzZnDzvHi2G9EpdNvdCDg12ck+dY40XT4jR0N4g7LgTGQT/Y/5YvKskpmN1Re00F8Oh@vger.kernel.org
X-Gm-Message-State: APuU4Z/ecPLhawaBCPa6KWhf/M7DsVy4hICB8bUxNW9a6csnp1OwaLlC
	Q4VwD2ZMs8xsxMbFrS78sPlRZu2NBbRXVWsFnvL8WXhI1W30b0OFN7ezmNiFKhbTh02iuKuH8Gf
	WRtNTsGgpjs0L/QiBa9DFkdu+1n4NkLqwVR3MOiBy+kIKPRzf6zdi1Vmaybr2xbMlcna/
X-Gm-Gg: AZFdTZfh9n1NFDXDX6gu5kzIiqlc5ieyY1ne+AvXMfkA+yFyWrAhJqaCD+AX9tHwY0A
	DUSbUZ3Kff7PDoEqz9V51M2nbTdAoP77erCkVKVkEe2LMqxgDV7NayPPWCExLeYgXxEzRfkYifU
	gPukAKd8S1+qm8lKkRAspeKohWK57oUMyKqXHkVkcgTQwtBH8efSiq3K0mMn/g43QU9FZb1JWGp
	5uQHISVG2ENvXzSW1UdTtVfpaNARviAZ+zM3xeOisllz//s6MVWlAxP7e9riGPhYZLzAeecNU9g
	Tme+P1O1U1CclgeM7l2lu9fG/GLx0KB8EUo1JuQ/4e2GQ/jEkN34pDmNu0uIY6IHzsXIdO3LXxN
	3+9JlC1mQKnDbzwb5aFZQEedGieyLqbozImFSoe47MOIig3T8rXUbkpg7q3Tc608qUHNtrEDC4k
	WC8Dm5TZV7X/UnWw==
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-386c5d37550mr20440692eec.0.1796089400320;
        Mon, 30 Nov 2026 17:43:20 -0800 (PST)
X-Received: by 2002:a05:693c:8084:b0:386:c5d3:72fe with SMTP id 5a478bee46e88-386c5d37550mr20440669eec.0.1796089399782;
        Mon, 30 Nov 2026 17:43:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm18851666eec.22.2026.11.30.17.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:43:19 -0800 (PST)
Date: Tue, 1 Dec 2026 09:43:14 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix self-deadlock in
 fastrpc_notify_users()
Message-ID: <aw4mMpG-BuFtewv0@QCOM-aGQu4IUr3Y>
References: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
 <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bc85a7b5-887b-43e6-b929-ea7ffafb153c@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfX+CkPE8vdUnBF
 6snUAV9HdSxmxhMXoNUbjFk96MpbYyB2V2bJhsZtLsxWcOn/Dw9qVxVIMhlfS8b1a8VCoVLaluw
 E6cufukGExVSUagC06YWuykeaiMfykU=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0e2639 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=g--68duIi62PeIg6pEMA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNiBTYWx0ZWRfX1gmVO6E2NMFa
 TOr9yI6C28ISFJhx8UfyJzT0nN2HjhX6osWhAtK4peNTIlZAoCKhYHIbZTk9j1/a0CnA3Rf2Wgo
 JcN5kVgwWg5HIFHeCk0ali8yih5vKpfQl7BHdWtPkVcNmUCvtMPqCzSRqUdROlrycGFDDoUOriM
 rt+bHDnCvtEgEwoHX8tKbkGsecDUWjCB4gQ99mej6VfVgUdqo7lb7Utwlm1b3EPzaZVEDvIQdpw
 XZtU40p/1TyajGpJDIi2EubmV0OTqpoNCc+vGj0o/tbKeLiDHmYdNii6UKBP2q4hNM/l7++2s8Q
 ytDVzmU/dH2+kgrzgCO1f1Oc+dhpeSQAvbhOP1Wm4HJupXfLRCwsPXiy5Cktj/pK3Mn5NVlEv7g
 0iE1t2PF2Y+Ri99f+ftTSTbIdR7HXwuwsU2BtQxJnO/eh8n7z5GC2ip8BOvQn2G3tBKoyiTL0cS
 yeT/KcmkkZ8a69y+C5A==
X-Proofpoint-GUID: xD0a3e-i1dNQHPBqwza-cpGwy5E23BkN
X-Proofpoint-ORIG-GUID: xD0a3e-i1dNQHPBqwza-cpGwy5E23BkN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010006

On Mon, Nov 30, 2026 at 01:40:35PM +0530, Ekansh Gupta wrote:
> On 30-11-2026 09:22, Shawn Guo wrote:
> > fastrpc_notify_users() holds user->lock while it walks the pending and
> > interrupted lists, and calls fastrpc_context_schedule_put_work() for
> > each context. That helper takes ctx->fl->lock, which is the same lock,
> > so the CPU spins on a lock it already holds. Since the caller,
> > fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
> > the CPU is stuck with IRQs off. Any invoker woken by the preceding
> > complete() then spins on fl->lock as well.
> > 
> > This is hit on every remoteproc stop of a DSP with an active fastrpc
> > user, e.g. on Nord Ride:
> > 
> >   echo stop > /sys/class/remoteproc/remoteproc1/state
> >   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
> >   ...
> >   Call trace:
> >    queued_spin_lock_slowpath+0x248/0x340 (P)
> >    fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
> >    fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]
> > 
> > Add __fastrpc_context_schedule_put_work() for callers that already
> > hold fl->lock, and use it in fastrpc_notify_users().
> > 
> > Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> 
> I believe this[1] addresses the same issue, can you have a look at this?

Thanks for the pointer, Ekansh!

Indeed! The pointed patch works for me. My version can be discarded then.

Shawn

> 
> [1]
> https://lore.kernel.org/all/20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com/
