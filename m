Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914021;
	b=3mCc2S7sbN2HGhZbub+AonUDq5wEYxvlnfCsgbvYqeFACfEaB7ztHWSxsj6g6qiH7tLt
	 gePejzL0tXTUZ932g4F8eVlAdv7eA7DOFKIFL+2t8H0DajZlFKE1l4LJu0M0AR2U3lpXC
	 Wa7jPWLL0VyM9wRhplZ+JAi3IcYZENwuiu8ZJAWEOiQ2GsCV4+sWktAyHcSVE4YyfFELu
	 xB8vn5VdB3Y41yrA9voOj6cjHb4UQUzXu+MxMIsdMbrABpRc/+fFyLDa9gcjlXPl98r04
	 SpScqt98/RU4Ne/GVx1bfnKVlNxkauqqfCWxEqMTtdA/QzOzueEOBr6FcCWT2TuSZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ifklJpDv1ttZy3P4QHtW1tqyYG39bir1bstlWNdqWrY=;
	b=IaIdniNJRFG2r7O7V4W4JgiDZDyo/q3yiC+VhQxRM3tHPV/td/otSVXKevrPEzfCgPzS
	 36FO52ht4pd2MZ+bD0hf+sylOHtsg5Hy674bQZexpzcgPJMaTstXbgpcttTFwM1Yydq70
	 yFkdxFucixqRxZz24pkNJCFoOzR699SCZhYDGuQyDaF0XZDq3XJdm3AuEMg/7PKWWcqWs
	 kn287BAEyYbxXzChiXwjlpmk8Z0NUXTI86Y6OVxGCe/k6JYq1A5jBpC23ge1XUb/OOU73
	 sPh19ZB3ZJI870JF0kodOc+gW4m2e89X6LGrzS0QUAr9k7vu/J3CZeROBUfKnzMju/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+zBKDuU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrVXHYxq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF8B606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+zBKDuU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrVXHYxq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUFTN1282668
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:46:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ifklJpDv1ttZy3P4QHtW1tqy
	YG39bir1bstlWNdqWrY=; b=n+zBKDuUeM/Pfgx43xOAT5xK1ajaYAxWRGE8aCzM
	sd7aKEVw3zvF6jUUTTirVBslu7GCioJNAhRaX+nOABPCGgFf/GA145ftDKu4NMrK
	FnGiP2Ci/ligheKMqkZMl4h1qATsx5eKQkFcZlquKKPAH6d/ksBq+X4JxjhLFhAK
	1y6u+UjtD8KTUrEADrNntV1RjMWKSTNDgh6NcmLV4hH/sKO62Y57kbtFFn7BkPAU
	OueoYyoz3QvWAB0bCgMdctpfj7MCeQ77bY9jlZPezvKsy4YmCpcv0OgKuUhvTb74
	g8dgJwqOzfb3VgCBq3lZgaB8mXmf1JRNKXYNWrYsAp1iCw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw168a2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:46:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so1038596a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914019; x=1797518819; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ifklJpDv1ttZy3P4QHtW1tqyYG39bir1bstlWNdqWrY=;
        b=IrVXHYxqixDwA+/3Anw1u73K/YA9cDwSG5f6q/cWSrD2AB+64DbkLgxJzQ3jemyChs
         DqX9esq7f6uQBhNlj7hIeJipHpl7XWseoyMsjA4dpRCwvjThnB5Hb1SfLV/VCM7Za1Ev
         VFViFXzX1rStwKRrm+CI9ZfjaT7MetqMs1loORyD1UynirEdS1j1xY5sHiPr5leu+KG2
         3gz7OgWkLaNHUn7SSIZML/PL3stY4YIUDzdMQll/I0T2HIJ94H6FJzTkSgGxBf4hp2Uh
         tmnoNFfxsFsadIk6f/2czEK9x/F0P4bXksE0nI06la/SQK0ztYqSyHRzLKsHuqWCLSX2
         k26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914019; x=1797518819;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ifklJpDv1ttZy3P4QHtW1tqyYG39bir1bstlWNdqWrY=;
        b=AQEe2nAenZ1l0X6N5Rt3CLy7ugZ1qTzf4eeqJ34Lf9rmzvmwXeI/mKpRdw8Jmp9QxD
         rRSL8IZkS+2L+BOxUtRyCPHdSRN89TyGkHkvhFqSLfIfHEYXaFrKi8A90jJYwAhS9rgn
         AH2XL/ysldBJhwL5PdR5eNlPZcKu8o50TeGPLM7Vw16o5pxTAGOoQQMTEvVEJT8MYpOx
         Au4dZ5oxlfZ62NO2yQsarhZhDb1nprEZXX248awI7r1omswBx2pRITntb1R50X1ehRwp
         FUmoP4wlhdRyeWzyagIzKiBcwqLU0U1+tCkBnz9ZBLhSRnDTKzHvu6yiu41Q2krlleaU
         6quQ==
X-Forwarded-Encrypted: i=1; AL+hErFkjAEFqUaQRApKvZxipS9e8ssQMh+F6xpQnwCHlBPKOLyfIQIeX/edmieYNTWxG93UG7CSwCSm0O/nOo0Z@vger.kernel.org
X-Gm-Message-State: AB4q+uH3EMEpbAmFY+0yYobKvyRic8R4Wc0mIjlH3v8X32voFAMoO8e0
	dYwky6dcroafX3cQGTmp3jewaTBcvw+j45Dxr6qgq7iigwO2OeTkrI92/C8DkUG6YHiQZpFp4SZ
	fngOvrZ/35J79UyXmHpLI3leZBEvKH4nkww7gtTS38kpeyGnRT10tHaBbFPVdCLqqCPcJ
X-Gm-Gg: AZFdTZdrReTd5ievoyy4EYZRmhi94e5TQidT+hQH6/TsmYxEWhBTquuGzfXCB/luJV2
	aAnUw6Ux2scedCYhPl5rGPX27bL8ucrPjvyDpOiFYcujaFVG/v44H+I3rUYV9XWRVhyY09Oayo1
	/QZEd+j0kF5fvsvG6hu51X4hBoOM7ZwfZ+saBaEbCHFdd8Z98HExyYmnjwSz/xfIwOwFIdVOGdi
	JughKVpyBI0/LtHSYJjX+2L6UPXliumdhi35CrCUulLoYMdZuIBmI9bJ1cfIFAkS1nzF5w1hCPO
	L0PhtNFI6zVjD7fpOXA5a9IXgohXbQNfU+TseaVo0bztkw5OR+6Zzrvm7gNVP+bK5bKN9nROweO
	Rgd+dzdcicSuOdXdtUmeYneUBFscMQpGhHbISkiMwf92qVwDolv5HoxH7kzhiig6wzwAGhW6H0Y
	epJ7Z+jqeJHUzPe30=
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b86f5037f8mr6403491a91.60.1796914018891;
        Thu, 10 Dec 2026 06:46:58 -0800 (PST)
X-Received: by 2002:a17:90b:4acb:b0:3b5:9d6a:ff85 with SMTP id 98e67ed59e1d1-3b86f5037f8mr6403453a91.60.1796914018350;
        Thu, 10 Dec 2026 06:46:58 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb54a48sm4080304b3a.53.2026.12.10.06.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:46:57 -0800 (PST)
Date: Thu, 10 Dec 2026 22:46:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel
 removal
Message-ID: <axq7XNVnJUJFzsjK@QCOM-aGQu4IUr3Y>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
 <20261209200535.4083406-1-gabin278@gmail.com>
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
In-Reply-To: <20261209200535.4083406-1-gabin278@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfXwASc4SvBTGTL
 2R50Sz4JbffPeqg6y34a8eLPrHJwJ5bqcdgyUL5+tbJAVNwB6wz+51tgtPRJ/N/qkhHSBw86879
 xRIjcU7KBomtb9nKhxKsrDBhe0CvIOY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX7b2SiPG/p/Su
 t5COpELSw+wsj/67K5Nbd4X54+sKgOlnTqELSWIXZ+/U7o1B/ruQ9zjuES4OT7KOzqYt51PJ73W
 8vYAbucqRjoYna1pvuYNIpBgIzFbW1JpuobXVwkC+D2FYYRZruMBo7RtDo+oLA3NxfjdcvpNvlV
 G5UUR0o7+keBdMPqf+L9k2liWXRJVL/y0PxBFOWckaT2b4hjDMyJ4Qni6ml+0KJSlumqCHTiuwU
 fZwe6Y4XnuZsjnZyjuTTP1tBJftOyU/cVPTXcCcxTITwZkETklEtJ/4bdMSusNlW/3/TsFyNurg
 hsus8IQKe/tPzz5XZJ5uaaJ2mZPFrWfvr1n8iKO6uwqEtA9Qjjxfl0ChpRKOz/QzBJskmYxiXia
 3NNHEpJJuqknFiv9r9blWnpX3Gz8h1ebaN6WXcSaK2qbPhIVfa8mZ3wilUtk2yeHmstaLC0qOz/
 Km+rPCmVv/YfV3WpS+w==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1abb63 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=1MYZmqk13_TOz4GYvY0A:9 a=CjuIK1q_8ugA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: bRyVH6f83eycbH3__xbS0FDx7nodVFm7
X-Proofpoint-ORIG-GUID: bRyVH6f83eycbH3__xbS0FDx7nodVFm7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058

On Wed, Dec 09, 2026 at 10:05:35PM +0200, Andrey Derkach wrote:
> On Tue, Dec 01, 2026 at 04:44:30PM +0800, Shawn Guo wrote:
> > The memory of an exported dma-buf, of an invoke context and of the init,
> > map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> > device. Userspace may release it only after the channel has been removed,
> > e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> > processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> > devices right away.
> 
> I hit the same on an SDM712 phone (Xiaomi Mi 9 SE), without an exported
> dma-buf. With "misc: fastrpc: drop the DSP-response reference on channel
> removal" (5cb8f2410bee in linux-next, Cc stable), an invoke that is in
> flight when the channel goes away no longer leaks its context, so the
> context and then its fastrpc_user are freed after the compute-cb devices
> are gone. Stopping the ADSP while a FastCV client waits in an invoke
> with dma-buf (system heap) arguments:
> 
>   cma: 151 pages are still in use, not freeing CMA region!
>   cma: 1024 pages are still in use, not freeing CMA region!
>   Unable to handle kernel paging request at virtual address fffeffff7fffffc0
>   Internal error: Oops: 0000000096000144 [#1]  SMP
>   CPU: 1 UID: 0 PID: 8249 Comm: fastcv-test Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
>   Hardware name: Xiaomi Mi 9 SE (DT)
>   pc : dcache_inval_poc_nosync+0x28/0x54
>   lr : arch_sync_dma_for_cpu+0x2c/0x38
>   Call trace:
>    dcache_inval_poc_nosync+0x28/0x54 (P)
>    dma_direct_unmap_sg+0x100/0x228
>    dma_unmap_sg_attrs+0x28/0x58
>    fastrpc_unmap_dma_buf+0x2c/0x38 [fastrpc]
>    dma_buf_unmap_attachment_unlocked+0x5c/0xb0
>    fastrpc_map_put+0xa8/0x190 [fastrpc]
>    fastrpc_user_put+0xd8/0x224 [fastrpc]
>    fastrpc_device_release+0x134/0x174 [fastrpc]
>    __fput+0xf8/0x2dc
>    ____fput+0x14/0x20
>    task_work_run+0xa8/0xc8
>    do_exit+0x1f4/0x7d8
>    do_group_exit+0x70/0x98
>    get_signal+0x524/0x558
>    arch_do_signal_or_restart+0xa4/0x13e4
>    exit_to_user_mode_loop+0x78/0x14c
>    el0_svc+0x78/0x94
>    el0t_64_sync_handler+0x68/0xdc
>    el0t_64_sync+0x198/0x19c
> 
> The same test without that patch doesn't oops: the context keeps its
> reference, and the user and its maps leak instead.
> 
> This was on 7.3.7 with the five fixes from "misc: fastrpc: fixes for
> v7.4" (all but 6/6) and "misc: fastrpc: make put_work scheduling
> lock-free" backported. I couldn't test your patch, as that tree doesn't
> have the fastrpc_cb_devices_create() rework it is based on.
> 
> As the channel removal patch is going to stable, it looks like this one
> has to go there with it.

Agreed. It isn't only exposed by that patch, though: an exported dma-buf
held across a remoteproc restart is enough, which is how I hit it on
Nord. I'll add Fixes and Cc stable in v2.

Shawn
