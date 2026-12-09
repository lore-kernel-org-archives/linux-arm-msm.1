Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782265;
	b=lKscsi1Am+218Hyji8loHnvwGpEDUj5D9XXxMRrooaLypbU86Bd9eHfgJEtlpZhmfImG
	 McR+qByYjsIKPJ8Eij903SWHSinFm5OXIK2JkWwEPxWpMZO1rDmBFEtIyhe3e7ZyqmumB
	 atfmF1t8gtGUER9d6Cwxs8WpC+h8LQCD+orMEKm1xUaR7yrPU4jBNGNnuSMlToTfqChko
	 JMeSiePEfCQYQ7Kn8TtHrR4PcuZLG1S8aIBcpcSy6+E2+cTJnyc7wgTZty1ogN4RdH9wk
	 DPq51t/I7U4h+aQzM5hDcF1tCi1l724iK5iazrDU/DSUpewyBKMs09Po7N+rNREW82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782265;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=liMVXtTwbvI/XGt+3p6J6E6V17Hfj7cGAc8oUFJ67aA=;
	b=JQz6jiESCgVvFhCTjRANelfzKg1T5HY4SnS/lLH1LVwoJmPGk2/wtpg9w6dGiQtCkieR
	 kLsEpQoqNRu2X17hYI7QvPmoJsSVnCxDXwsL1FC4sPR/JJ4j5WQd8RX7fzIQt3RG2irP0
	 wTWI1PqLqxFfKef7rt5+tbQ9Z0QWPEERGWXWCn0tNElDTjOB3M5wrpn0X0EjRFtuEc4BT
	 alJJOjYFaaxk66YEA01L78Uj3LwhAMCuGqAFbEfm361F2av0efZQtOQk1f8UNP+bYN2Z1
	 JxZNlwUoq2JLsD8SSrPMV+TAFfTtZpXO5MBfOSnyQmHHuVMOXauzLqbkWqvwh+cG6yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhGW8QJ0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiKUoGCV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC18606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 02:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhGW8QJ0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PiKUoGCV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk6TL2796817
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 02:11:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=liMVXtTwbvI/XGt+3p6J6E6V
	17Hfj7cGAc8oUFJ67aA=; b=lhGW8QJ0YrA8uoeqqc4TdrRAyzkApJjaZD+O1kE1
	uFV/eGfvNykExelDZQNQtOCgKSwL9p0vYuxSWPGK+PgM0z8eduDYEESnsLOFB4WT
	QmsuQSqpmyr4K9eg4ReZ7erHm0FGBHolUjsLN2ah7/iMDOj8WPuNPiXkUjB0XFzL
	LsTM2rcqlzyF2MXIkFT8Xnneb5x3VbnyO+aJjFua/P6ooh/MnH9auGibUPUv9aRp
	qmoNB2WaiTUA+i5EB+Fl4Pi7rYHfPzN6yxWxNAw51zwOgZttd7nHl5LqtobbhCEs
	cKKr8UFWR5CHvqA2CPcBfdXsNqX2wPK9YqSpkhFAA4w/hQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv1f62-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:11:03 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so556809eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 18:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796782263; x=1797387063; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=liMVXtTwbvI/XGt+3p6J6E6V17Hfj7cGAc8oUFJ67aA=;
        b=PiKUoGCVNLK5BlexKoVuZ8SXj9lVxWD3RztUzRNaY8tFaQ6nMzPxSzzWg2lOij5I8/
         nmBw0qRa8K/Uj1QMm76vQGakOZEY2va5/iKvE8elzEq1U2qUxp6D3HbV+95al4SfQVD+
         OqIl1YtVz4S6w1lT0ayGgwNq79veNiMY4ilzq4lrbwpxzSIvwR0W7S8ENtGUdGtKqlC6
         MYYncyJm9t7l6xML3MJfOpMj8uJdU3MPCfyqt6JF35QaWtvAtIV8N7sHsVfBw2u4d8bf
         O0UhJYyaAKf4MPCVSZ+ldAr6+qjXe3hSpigAmVgSe4gdlO6F3EZ+aEtmQinBt0eByUtt
         HrVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782263; x=1797387063;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=liMVXtTwbvI/XGt+3p6J6E6V17Hfj7cGAc8oUFJ67aA=;
        b=P1ArN1YjAOsxQkztTLSsIluIUUBnbxsNVlKPnA37NbMRBUYNJn6knEoRPHmCgOlL72
         5HQNINS0/dmp/nTIyRRysKalsXPK4vO9kgHmfRPOAQLFfzeMPpSSs0W7yOHGKUJOZKNq
         JaST0q+8mSWboBQj9FmDbBWRufSy1YSQk9xID8P77YLX8MUZyWqxmJBZD8EfV/diBNTf
         jiElAMny6undDtEn1VrFUay57KDeGqGQg/hlWRlzWgogfKFIzj+bZiYDvA5A5pVWAmiD
         W7x3q2f4yAAmDcNXyJWtiUuUrE+DkKpxNEHbtr2ZoS0mzecolS5/ssQ2ResbQAEx4oUo
         sufw==
X-Forwarded-Encrypted: i=1; AL+hErHIlI673wjO5JPQvyVVU9qc0a3s3kMoL8vTgB50uSVRszOO2AZFZ7L5Te9nQO+m/2H/TbHh6smCqI7qa3BR@vger.kernel.org
X-Gm-Message-State: AB4q+uErA/Gtda8axjFTjEi01zVT7L53PQgH2OA5C0s9nR7ANCT8Z/hZ
	sSTfPOy2scXnQE41+/SMZiJ07wZlP7VHOU3JOWx3v/n2XtOMTkG4lsNMTDbUKRqph5GyCaC0IAm
	dBkDs98MpLeLdFQE8qHcp8hpP2IWZaRJlxm8N6I6pBXhG/KxQ2GiYKl5kprIdOJqZ/Grn
X-Gm-Gg: AZFdTZfp8UwDFLbMYTGZnQ0MWYZeEJfnP/hdBAMa9QcunLyIRKnPawVaQhcLeYV1+mr
	k9Gj5UfVOmVZ/jC77do+m9n06B7s3zgFsYXF2nouYl4/y94VvAsnZthHulzYxMV+P7QXtatTrau
	/Wut1EzRilBu5ao3apyaxjSTRJA6RzOp+ku46KtkZLANuz8ReVq5p+iTZs64OxxNiQeEbsBLOwu
	fvUyYEx43EaLQKTb0MoYwtDoCSWYj8qbtGzeddemPLCRJKGaGTG8FH3UTfKK5KchODcUxD9lbCI
	T2WG8Ny0wPUI7erROclBTlDS7m7kPHUW6p1LH8ucsV7c8dw+NYDuLAWApj0k7UfcnaO+jaoibkD
	av/LxXhJBiHDYoga3uEwx6ExPFsA8ZqckrvR7v986IMp9q6o7IX2Lz27jIWye6SWa5caCN4sd8c
	7XZs/RKjNW14fk2w==
X-Received: by 2002:a05:7300:e9c7:20b0:387:702a:f166 with SMTP id 5a478bee46e88-389bc35210bmr1354055eec.18.1796782263049;
        Tue, 08 Dec 2026 18:11:03 -0800 (PST)
X-Received: by 2002:a05:7300:e9c7:20b0:387:702a:f166 with SMTP id 5a478bee46e88-389bc35210bmr1354022eec.18.1796782262307;
        Tue, 08 Dec 2026 18:11:02 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm2869305eec.27.2026.12.08.18.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:11:02 -0800 (PST)
Date: Wed, 9 Dec 2026 10:10:56 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, quic_bkumar@quicinc.com,
        quic_chennak@quicinc.com, amahesh@qti.qualcomm.com,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH v4] misc: fastrpc: map ADSP remote heap into remoteproc
 IOMMU domain
Message-ID: <axi4sLQDNI_wisPI@QCOM-aGQu4IUr3Y>
References: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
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
In-Reply-To: <20261201-fastrpc-kvm-iommu-v4-b4-v4-1-b83c79d2c541@oss.qualcomm.com>
X-Proofpoint-GUID: pfsUlLbkdwgP_AtXrhRQtynOSuWMOwmm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXz2CkcC/0iaQO
 xHWn362qvaqP1oOalQMOhI/Tr0tFhTkBJuvxCAhsIJOe7MuFkya6QfYvtBCwRpuFDdQXF4RyxYt
 62Kiz6rY+l07coGjcvS6y2X+iP9YGyGSNhgAxM6yVdj63UcfEoNNvmXNd8/l0P4Su32jkjhQaiT
 8zHGYUZ8d8sDAYSTHEXhmDbCaUXxcGW+pmmXBS7U//MSyFOYeuIElunb12+fl+DwCcmXMb32WEC
 0rsoxG/Az7b6cfl7kYNVbr1Is01tOEFcmZ5aJFAX6QYQGX3Gir8JKK9dWNq3seSCxLF24mnpBTG
 6Cb36YSJFyeDjm4NpDTIwMnDvMwCu0vnsMWou649Gvm8CwG8HiYbLeKverbMa4oF0t+AiKKtLCo
 Tj5nmTEFhurxVUwfvPbw7PsfKRJgtwxWSpo7R/yvFJmrmcEAiLppJBmNInzZNWbcY92P/Ccs7zU
 ji9oIi5ZWVQn9yhVjUA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18b8b7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=kgexbQJi7rUOJ39mBU0A:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: pfsUlLbkdwgP_AtXrhRQtynOSuWMOwmm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX4FrMH0sS+klz
 VFAs+mwBwWmFsoRhIY6PIfsuH++uwGN6vv/uwHdYjRh0VrgNwIsJGnK/LDzvnRH/8oYiAh57vBs
 rj6RRCuWKW4BLP9QkuvH3pff+ZAwYdw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006

On Tue, Dec 01, 2026 at 07:40:02PM +0530, Anandu Krishnan E wrote:
> On Qualcomm platforms without Gunyah/QHEE, the kernel runs at EL2
> without a separate hypervisor to manage inter-VM memory access
> control.  In this configuration the remoteproc is assigned its own
> IOMMU domain, and any memory carveout the DSP must access requires
> an explicit mapping into that domain before the DSP can reach it.
> 
> The existing code calls qcom_scm_assign_mem() to transfer ownership
> of the ADSP remote heap carveout from HLOS to the DSP VM.  This SCM
> call is only meaningful when a separate hypervisor (e.g. Gunyah) is
> present to enforce inter-VM memory access control.  On platforms
> without such a hypervisor, the carveout must instead be mapped into
> the remoteproc's IOMMU domain via an identity mapping (IOVA == PA)
> using iommu_map().  Without this mapping the DSP triggers an SMMU
> translation fault when accessing the remote heap during audio PD
> static process creation.
> 
> Detect whether the remoteproc has an IOMMU by checking for the
> "iommus" property on the remoteproc DT node and store the result in
> a new use_iommu_map flag in fastrpc_channel_ctx.  When the flag is
> set, map the carveout into the remoteproc's IOMMU domain instead of
> calling qcom_scm_assign_mem().  Introduce fastrpc_remote_heap_map()
> and fastrpc_remote_heap_unmap() helpers to encapsulate the IOMMU
> domain lookup and map/unmap operations, and a shared
> fastrpc_remote_heap_release() helper that tears the mapping (or SCM
> assignment) back down, used both from fastrpc_rpmsg_remove() and
> from fastrpc_rpmsg_probe()'s error path.
> 
> Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

It fixes an EL2 boot issue on Nord, so

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com> # Nord RRD, EL2

It seems that an earlier version of this patch appeared on next-20261127
but later disappeared since next-20261201, so to me it fixes a linux-next
"regression" :)

Shawn

[   26.909752] rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
[   26.916028] rcu:     15-...0: (1 GPs behind) idle=96cc/1/0x4000000000000000 softirq=736/737 fqs=1051
[   26.925146] rcu:     (detected by 1, t=5255 jiffies, g=-711, q=2926 ncpus=18)
[   26.932215] Sending NMI from CPU 1 to CPUs: 15
[   36.940398] After 10 seconds, these CPUs still haven't responded to the NMI: 15
[   36.947921] rcu: rcu_preempt kthread starved for 2495 jiffies! g-711 f0x0 RCU_GP_DOING_FQS(6) ->state=R ->cpu=5
[   36.958282] rcu:     Unless rcu_preempt kthread gets sufficient CPU time, OOM is now expected behavior.
[   36.967663] rcu: RCU grace-period kthread stack dump:
[   36.972871] task:rcu_preempt     state:I stack:0     pid:16    tgid:16    ppid:2      task_flags:0x208040 flags:0x00000010
[   36.984212] Call trace:
[   36.986751]  __switch_to+0xfc/0x1e0 (T)
[   36.990709]  __schedule+0x3dc/0xe20
[   36.994310]  schedule+0x34/0xdc
[   36.997560]  schedule_timeout+0x80/0x104
[   37.001606]  rcu_gp_fqs_loop+0x10c/0x450
[   37.005653]  rcu_gp_kthread+0x108/0x128
[   37.009611]  kthread+0x10c/0x120
[   37.012946]  ret_from_fork+0x10/0x20
[   37.016640] rcu: Stack dump where RCU GP kthread last ran:
[   37.022286] Sending NMI from CPU 1 to CPUs: 5
[   37.026790] NMI backtrace for cpu 5
[   37.026793] CPU: 5 UID: 0 PID: 0 Comm: swapper/5 Not tainted 7.4.0-rc5-next-20261201-00010-gcd5c361aeab7 #22 PREEMPT(full)
[   37.026795] Hardware name: Qualcomm Technologies, Inc. IQ10 RRD (DT)
[   37.026796] pstate: 61400009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   37.026797] pc : cpuidle_enter_state+0xb0/0x380
[   37.026799] lr : cpuidle_enter_state+0xa8/0x380
[   37.026800] sp : ffff8000801c3d90
[   37.026801] x29: ffff8000801c3d90 x28: 0000000000000000 x27: 0000000000000000
[   37.026803] x26: 000000089ef7b4af x25: 0000000000000000 x24: 0000000000000000
[   37.026804] x23: 00000000ffffffff x22: ffff0008015ec080 x21: ffff008f328bb9f8
[   37.026806] x20: 0000000000000001 x19: 000000089ef7f807 x18: 0000000000000001
[   37.026807] x17: 0000000000000004 x16: 0000000000000000 x15: ffff008f328bbd34
[   37.026808] x14: ffff008f328bba70 x13: 0000000000000e99 x12: 0000000000000002
[   37.026810] x11: ffff008f328bbd30 x10: 0000000000000001 x9 : 0000000000000001
[   37.026811] x8 : ffff000801510c38 x7 : ffff3ab7868a4000 x6 : 0000000014c1f3d0
[   37.026812] x5 : 00ffffffffffffff x4 : 0000000000000015 x3 : 0000000000c5ae48
[   37.026814] x2 : ffff3ab7868a4000 x1 : ffff008f328bd380 x0 : 0000000000000000
[   37.026815] Call trace:
[   37.026815]  cpuidle_enter_state+0xb0/0x380 (P)
[   37.026817]  cpuidle_enter+0x34/0x48
[   37.026821]  do_idle+0x148/0x300
[   37.026823]  cpu_startup_entry+0x34/0x40
[   37.026824]  secondary_start_kernel+0x13c/0x15c
[   37.026827]  __secondary_switched+0xc0/0xc4
