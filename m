Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915402;
	b=FkE5vqXXe58Bd95UrXCD9F2sDNDkzeoPUluU6e9uicyonDx2gywDAByq3MAiyCLuDBJa
	 CVnVnx9tTWQWoP3VapHpoLyebEeCB/i+11hGgb0cl+fmHjXlpzUGIT8PsLXnsGJAznS+5
	 MyAUfWknqNgYQijpQW3S2ld/AuSYJsO44uAy0+8fH60WBdWqfiXpGZcbaey/tZ1NDJmDM
	 Rpz8KRNgbjsZ5Isb9csEsmQCG7DrNyYbAXdxSr3JET2nFnsw2zC50VAMmNyPBLVPCR8ah
	 S/CsbRm27i3GuqZKVAbL0Pr85OJFcmH58+VYEmrP+3B4OyeZNaB0eBgB+yG2bY8XhNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
	b=pQBC1bd5okNtP43uH7KDBwxP/8QIeXl94dDiRwJle5nMjCOxC0kXjefBB6O9kiJZT11k
	 xCT+KduLFgU5ElDZg9DPFoUoh1mrjBAFoGUe31D95yIztHYjJbJAZPhTY86gKX7o9j6WX
	 f9eHGPpkbNJFpwgcdEpNUu97Kyyf3SNtFBWm2mFNCf/fL24aWrrIFhaaU86oJhB+XaVHF
	 GrjElSe5VGj18lVFQ6O840uFGJ5xw/+yssa+ChoX657O+1HECLjSpDGrS0nYHtVOddcGQ
	 6k3dq0f3EOhIGfZorU4Nxf3vtGpFR57KvtvYQ50DNbkCdxYIDXAm1/jSQT7sdJnKxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i6nadyMB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHwXd9cn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62473606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62473606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i6nadyMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHwXd9cn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADNchH3177839
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+bCD13TyNpgibQHRdmzGWVX1
	ZQw10jMLiGojGKdu2lg=; b=i6nadyMB4F+Pmzzz8nZQRtFnnMj27lTykjmMn1UQ
	fmox/I4kMyNqLgd5y+wPo3E/+dTMTkXn6Bgft3kAIUIs0yJxqpO/PCdkgPoew40j
	4yPD39KifdN6HlolitEHizw1hhMFlYEh4V+uVY3cVaxsNVb78sH8UFq2bryh8IHW
	uzLr5poJJL81Em1apAQDSqhrsTRXmQ1Tr8gNMwK0sQqePkhWm7co02oFoFGI2DSg
	TGz9iHHVtt1RTfeox8QZmhCdkYbQmB7BeXh9JxTWwPyJC52+xfoByQKUjG2+EqDH
	9MOhJUoyEoFlRBXti4SignJNWEt4KhlrcFPepfkjP5cTCg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8hrrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:10:00 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so3655066eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796915400; x=1797520200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
        b=NHwXd9cnqIsPGAnFjwQ15CgE6jkt1LVqJcoWt1UqI8kJ21EKUT/ahdTw/Z86krN5NG
         1puRg+2JhiXbJX37SL1J6Jvs6O8R/tsHBkor+22yHExqeLh0Ite694ouXvtA+c9mefRf
         7bMOFv2k/XwCI6tbVsZ7Kir0+tURfLMjf5v1Rsknz+1CjUxuGS89tvFW1EWI7Dq+4ACu
         SLEF2jCwWgs0CK2hY8bV6OBBfrm0hxCMKdqC4dx5JeKYisOjpX7/D9dgPR1PQQ9qslNT
         rrW3hH8dcMUNcR0NapHmaqUnlfiJr8pvAIjqPJzFS2w08HUOcCd20b2H0H6P8/RpKhqK
         sDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915400; x=1797520200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
        b=WVdR3yhvo5f3F9t1CZF1Sjdlh5kzP02fjEb8GmRPJtsfVL7SWcVx9XmprD0mRrn2hp
         PZX/ngJGhaEi8VKdeNBPmoWHJEBYcU/C8mq4shAQ4ERCWCjOjQ+Bnc3q2a0YtZHVl4m/
         KTmeDfYMLx3GIhFkXGfhu7UGXeZHU/70CM5YJ3MnREzNEOLguQp1cBzAfW8HfLyMI0I6
         oRNOf+JFIt9WwWe2a1BA1MlgeJbma52THEX/jXZ8VFl1ySR1GGTrIj3O/Jb2dGuFJ4rj
         9mmK2k3B8uRdIng/hEVTyhlFJ35EnOc+gkoEIkYr2jiimXABMtXgOx2ndxdF97XbQ/fF
         87TQ==
X-Forwarded-Encrypted: i=1; AL+hErH7dyTK2Ufp1OO8GpSHiBgxgMr3c1o/T9EGUqea47NCk9RsDvuUzq3q4rGefw2kXYC8aJ/PoZ4EGrt2F7U9@vger.kernel.org
X-Gm-Message-State: APuU4Z/ecDyt8joqdKqU4DeTaqeK0NfrTjen2TcaD4dFp0lM/Tk/waiM
	6F2N8jdLuNP27FqhjNqEd1DhgLLrv0zbqv4sSwZ/cn5n7kfhIPgwVNpfXGz0sT7dKo+UK41aput
	P1d97SWPf216Ik0zgkcGVnKS+brG5Z3ViOODaFSOBf0ppNX3N8dvqt3n4glpS/MKJYT4G
X-Gm-Gg: AZFdTZeTCfv8AoarDXyq52ldKBN1mXZeOdzZUnxtSn6N3KFNDXIk5y/He7RB52zgpH1
	WuSMjGKavmQB3Zzv/Dy29klEn3hVjq2+cMQFf/91HfN/pCSM23IKd4xZcBFkR0wmipYEyxV45Ba
	TO8hXLarqdeeqRSrePi8xH3MQ//w1xdZ/2s79tiJx/ORBs2uU+6YDmXfJRfIPGLicmwJRUNxgSl
	kCto35iWkttxmwiaOJDUMFuBVXJBgzbC9dr06CdI/RK91tqB9iCG7zgNHlBUOQWn0c6ozOpw1vw
	NjXBwERAqLJyPTmmf3aq74Tiy21WozWsAUTcyrvSTQVWWhbmYJq7RzMnejYZLgj1kWUuY4lCLow
	xBYHKg4k+CTzQXDg6aTkghyK92UQTJIRq/lgtWSBzX3x1jKCDpcVMBkwcBlRbOlg7u/6WFzqup1
	laq+52lJO0JlwxprI=
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5fe890c48mr5394939c88.20.1796915399894;
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5fe890c48mr5394917c88.20.1796915399377;
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm25433c88.1.2026.12.10.07.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Date: Thu, 10 Dec 2026 23:09:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
        Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
Message-ID: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com>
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
In-Reply-To: <20261209215855.4142856-1-gabin278@gmail.com>
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ac0c8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FsV0zD2-Yl0jNc7E0ZAA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: G3Up8K-KIfx3mTYf5IoPCftpuw04YKUc
X-Proofpoint-ORIG-GUID: G3Up8K-KIfx3mTYf5IoPCftpuw04YKUc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX2vE/o3DHRLHg
 QuZgqrBA12iZfEezI+uXtpqBk9cea40h4/GZaUm8nzzj8qDBkej0g0QgFPEXMO2p79Lzy0qh8ab
 LFR3UAxZIQhyLkhJaFGFPA71jalVyI2MIbXuzLNvTJ7Erg69sAMpikWTKrisnmg7cP1/YM4ZQFn
 LQym3zBYaARR62REsV3yc9VzQBlVHvqTpnU/zzPI1/dAFnDrsvMpY3Wk3l0Emx02LhcKPDapoc8
 /7BqkCadnqi7e7cnfB+r+bzOThvEt9IZrZyTpU3+7eJ9fuW++fccJ1A8zgP664bXf1fYrIqvpGv
 1xF4XEtFSeDC3774DSAeGTqf+2yf+u1j2Y5OwSdX/w68TLJaoL67ruCtdzvmA4FubiLAhCVLxPF
 VLk+X0JBNMFR9bQueeSJzI/jNLLfTEJbEz9b/Y9pdjlNVJyEn4veg5FXEd/GKq/9VfiD9LqDB6W
 kU9yZcL+TdRuWOSKCNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX4LhFeKUvNIwF
 gC8OceglUgrx/GnbZ/cNbmwfVxpyP+mU5GHIyiw20ZcV/kwbv9lpHZwXlcR09iZs5C63UOSRFlJ
 q8BrdMGGMOs3aK8mGVNp7BLSDDX3E5g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

Hi Andrey,

On Wed, Dec 09, 2026 at 11:58:55PM +0200, Andrey Derkach wrote:
> On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> > However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> > buf->fl pointer without holding a reference on fl. If the dma_buf
> > outlives the device fd (e.g. passed to another process, or simply
> > released later via delayed_fput), the dma_buf .release callback fires
> > after fl is already freed.
> 
> I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
> "misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
> compute-cb devices across channel removal" backported. Stopping the
> ADSP while a FastCV client waits in an invoke with exported dma-bufs:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
>   Hardware name: Xiaomi Mi 9 SE (DT)
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x30/0x6c [fastrpc]
>   lr : dma_buf_release+0x40/0x9c
>   Call trace:
>    fastrpc_release+0x30/0x6c [fastrpc] (P)
>    dma_buf_release+0x40/0x9c
>    dentry_kill+0x118/0x278
>    finish_dput+0x14/0xa8
>    dput+0x38/0x3c
>    __fput+0x18c/0x2dc
>    delayed_fput+0x44/0x58
>    process_scheduled_works+0x1a0/0x308
>    worker_thread+0x29c/0x3c8
>    kthread+0x10c/0x12c
>    ret_from_fork+0x10/0x20
> 
> The faulting load is buf->fl->cctx->soc_data in the inlined
> fastrpc_buf_free(): by then both the fastrpc_user and the removed
> channel are gone. In this test the stock 7.3.7 driver leaks the
> in-flight context and the user with it, which hides the bug; it shows
> up once the v7.4 fixes free them.
> 
> Your patch fixes the oops, but the reference cycle that sashiko-bot
> pointed out is real. hexagonrpcd loads the PD shell into a buffer from
> FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
> fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
> user is freed, and with the patch the dma-buf keeps the user. Every
> user PD leaks again, about 30 MB each here(MemAvailable -36, -68, -98
> and -128 MB after four CDSP runs; flat without your patch). Gray
> David's "misc: fastrpc: hold fastrpc_user reference for exported
> dma_buf" takes the same reference, so it should leak the same way.
> 
> The direction sashiko-bot suggested works here. buf->fl is only used to
> reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
> fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
> from allocation to free instead, two ADSP restarts with invokes in
> flight pass without an oops and the leak test stays flat (0, +3, +1
> and +2 MB).

I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
that goes one step further and needs no reference at all. The channel is
only needed for soc_data->sid_pos, to strip the SID bits off
buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
in the buffer and passes it to the DMA API directly, so the dma-buf ops
touch neither the fastrpc_user nor the channel.

Could you test it in place of your local fix, together with the compute-cb
patch [2]?

> 
> Could you do a v2 along those lines? I'll test it.

Loic,

Sorry for the overlap! I didn't notice your patch when sending [1].
Would you be fine with going with my version instead of a v2 of yours,
if Andrey tests it good?

Shawn

[1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
