Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331600;
	b=ycSM0yBvHcODwQn4ChQpevSnD2YI7zYTZDAWZ4ElWw2pCbUSSOo4pfFIGQKi1KAYW9Io
	 WWcERZfhphqJR8lh79/eHzBJb/Te3J8hlFuIB7LQnllO9r4jjyBoDYQs0e/JuJ3glrzVv
	 bOEqrh2F7TXTQ+zIHXcVRlJO0gIYNB7JtQuEKRhfXWGf9Px2/XhHMVFI9AwjgakLOi+No
	 lStGmQLS9aA/SO3f6lt/yOYYNLd9TkBJZQxBkDr8GUR5tnah+XexRD6zOcqrB0/04yd48
	 FEPv6yhgbqGjVDg/p93Q26UQVn3OnGtdTGS5SIB+pemAa6pzV3kVFk5yWAUgtd3Um8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
	b=ayEnhT84toLY6gDfRlrVq9yoC3oIRV7ePps9AIPe2pPFVtDHGMhqZML2mXooJftmuw/A
	 DQTsHrQnt14l/ZSl7fDHKKYjQ6whb+eQQJZ5O8yIuel8d5BNN2T4J+yTiCCb+51P3Eg6Y
	 1tlMQhzp04XTkNVtMfCBid+8N+YsaE+BL2nwF0JWiBblycw1czTa9EXPQTksu8VUTU60u
	 M5jJPl6kodtHA7lOcQwjyUFytwCg0Q+QfQbWoIJMhlVU3dHBcx7/RT24CitNZpKhRHf2u
	 BTyrtJkJ3VH5hZ2Lx/ENwRddg1pBP6R0mfjunTabBAyOdnJn4A80Am5D+emW4dYJuIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+FVYvQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZH4X/83Y";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B624606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B624606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+FVYvQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZH4X/83Y
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0Uxrw2367784
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TUrW8oLTW82P9moi8g3yAAGk
	VDIAEY05x0mo+SsFZO0=; b=a+FVYvQw2cj0qYw1s/YTtg9JR6oSwLbc+sDYgweQ
	qobzfH92A7Nty7NN8eQRJSF6bP+gU5vzY9YZ9wtwh3eB6JSQdJAkBMkr8zKHMTk6
	BCm83JbGPuHEufGkxZCeLevwSql57l66kF3XiQ+xlPaZWkN61tFR8RyNbIcbGrax
	1ym7ekMpLXwKYS9io6+RtLsLtSUJlwx+eRr/yMd1d0HsanaK5WzYNT2XEqDsTV6n
	FfJHlzFJNX1UlCdmTdkzVZB/wriinLRMnPjHCOB8FAhVOc3zxrjtIAw5+hJfSaDW
	Bd1V2Bgd/Gt1xLc+DZAuqBpzixlRvp6fIoABxJrD2A7ysQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7hjm8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:33:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9538d0fc59aso902856485a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 16:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798331597; x=1798936397; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
        b=ZH4X/83Yy6Nl1/c6UDpo2EyXcehWRXiE/+Hsim0RmQWXwaeeRc0SRftToZX7k87kfG
         OQcZVPkUmj95+Hyr/+QZF5kPJ/7zgneQ+fDCBXsFeZZ8z+CeCmi489wIVmaMqrKYxTnP
         pwJeYl2eK09fTMcjCrKGp7+yuUf4sLpzWGQxMMJRqIH98jIz/DkwCLX6wjNyi8qe7n5p
         1rdYdhbFwPxC3IfwHa8gfDhqqvZioSb1XtNHVk4uqHFob7ogU9ZhoJmzCC0F1rk4iASJ
         o/7LE8kouPn/4l7MkzC5vEeyCRf/rLadY3OD1uqLmAOzVXZDRoqfrPPOxlI036Dtlpjh
         mg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331597; x=1798936397;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
        b=GEpeIzD3I41KjdSEVc1593r7LI0EB7YRpRiLccWwxG07IaTHYYdkli+DCcCItCiigC
         8Bj4hcIq9echQ06OvU2yA9OgWOUHYVHC1QAIYFZiKMq+8JY2Ep0Q+dPom3l9LR4qdLPX
         KFAEJuS3qnvAondsgYOy+KK1roXfZhg3ycOUOYiIW3gOFdLBi1syPTcgY9iuDhMRL9dY
         kZaL0XOZrdIca4hrfKH32SJ0yiLwI7/HSTrYIno7BPypCyPGT+LEiKs+ctCvG9k8aDOC
         696hY/t5da8JqHQnQLYtEcWJBh3Asv3JYL1E8z4D8hYrDnqPmoaExIaSj8ucxqqjzkcU
         31lA==
X-Forwarded-Encrypted: i=1; AL+hErF8e8vuBkfoR4HAy/JCvzMeuaNbRL9jpf17VGCm3kE2TuZ3YpH3EmLUBWg4I3e17ujud6eR//HDXdCNvXit@vger.kernel.org
X-Gm-Message-State: AB4q+uHxQ/XKZns45rZWKfvbpTfG+VKVwr0gTvZ7rx1pkFbk3YL8mvKE
	01rzUShrEoXB7CzxJoDrNguyMvpSvMiAs9xJZNx9YRavbC7BldJqZERBdLXRLey1HmUInkPJils
	FXmXkU1CR84mumYepG7visKV/RAQ4deikzUs+2zZ5VYImr4Qij5M0RumTUPYYL7tHQxgP
X-Gm-Gg: AZFdTZd1PAlCD+jtiV1WVaDtFfTJPlE3Ztyp5OVnlLwY2gWOf5CbvmV463gY0/fMQeS
	bVz5OG+n85NzHunKbdGe4O/OD3rYIGBByzodj3nAfiqtNJyoptnPVUhnNT0u9LsZC/maZ6rAXqU
	ZT1nw/2RDDaVuHOXvOkJlKHFGZECDtZMUQMTJTD/yHvsxNAgAdWp+eZ4FPdHuX3cY4MdSXr+Fvw
	UOh4xjgNotyU3/zm8w8OXGl8yRPvwtHQ6HBjq/I7PBO/5BRU9k+eGyzZsvyjqblPuCILgj8KdpL
	zbBiycChEw8Oz/nl3Isces+YClXDgOPNSDvxn56Uo1voLwoAlQWbKmEBDc7VjnWSQ0iCUqjspaH
	iy24erxMg4J9UhUd6P65HrB4w/PuCXu1RME5DMM1gEVyxwbX0ebZJGZYMMx4gaObwcIs0+acMVN
	+l+Umww738+Rn07C5Y2HQb6Dkgf/lJEhDMCSmQVo8qNLNpZVeu+zcnyxU9Hxs7NfWjELrTXbgy
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id af79cd13be357-9562b26849fmr3042172985a.13.1798331597324;
        Sat, 26 Dec 2026 16:33:17 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id af79cd13be357-9562b26849fmr3042170585a.13.1798331596861;
        Sat, 26 Dec 2026 16:33:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4364571e87.6.2026.12.26.16.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:33:15 -0800 (PST)
Date: Sun, 27 Dec 2026 02:33:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user
 in dma-buf ops
Message-ID: <x4rwohrpplgly7gdyin3excdjszfq33omecq6flzhfftqi7flz@5inlze6on7wp>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: qkvHti92gWYauTlTfXWd2LTDrNJ7mgss
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX1PcHxoDrZGGt
 G8HoeEkxl3oaYwDDNQ9fz9KDfm88fSNNMgHtXuJwvtwNSuLO+Vn3RKu0eLCwezzjlFtFtw0iScq
 U+z3MFCtKkAzBpcUNE0d7fSGEOvzO6Iqiwqa8d4iBKgi2e8BbeOjC462NHTOZ5gCbmP3CpPdDGZ
 4Dq3QrkxvlCC2efMWqK0g5ILkhngCXUK4nTZ6yAo3pzImlwTIUs2XeJhzQPIfK4rMJm5eITZ6od
 jp8sMlqxobJ1ikJ+N0ej5gh4oVbf6iZpWzwyOrYURYhPwE2/PG8zKL7e38z8/S4d+6Y26u3a1Bo
 gB1q4FN6FEBLpbTBOOOLR4XCA0800UhQSIk+FQhT6TIRLi9lIKCA97aI/8QWWymkylypFZ6dcPK
 BgEjkLQMcWVmqQLX3uM8Gd+lEOn0BDapvx9bf0IHHnqLmmMEL/9Qx7dagqzOV7QUE8m74lCdOYk
 Zmy8iygh9y39jR7p2cw==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b305cce cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=WpZiZIXuInD2bgGw8VAA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: qkvHti92gWYauTlTfXWd2LTDrNJ7mgss
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX5/8W9h8+a7cI
 dJhKTgL/nP2GLlVkDjmnaeQtu349KLkSYzs6gLzScDHM3gJI3IWv4AF+Jz1bWCeZiH8a/LEdVdx
 xBSHTIbEc5r6J8oo8lGROnScQQouN5w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270001

On Sun, Dec 13, 2026 at 10:41:37PM +0800, Shawn Guo wrote:
> A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
> dma-buf that can outlive the fastrpc file it was allocated from, but
> it holds no reference on that file's fastrpc_user. The dma-buf
> release, attach and mmap ops nevertheless dereference buf->fl->cctx
> to strip the SID bits from the DSP address. If the fastrpc fd is
> closed first, e.g. when the remoteproc is stopped, the dma-buf release
> reads freed memory:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
>   ...
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x34/0x70 [fastrpc]
>   lr : dma_buf_release+0x40/0xa0
>   Call trace:
>    fastrpc_release+0x34/0x70 [fastrpc] (P)
>    dma_buf_release+0x40/0xa0
>    dentry_kill+0xec/0x2d4
>    finish_dput+0x1c/0x90
>    dput+0x3c/0x40
>    __fput+0x110/0x2f0
>    delayed_fput+0x4c/0x68
> 
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user. Remove
> fastrpc_ipa_to_dma_addr(), which has no users left.
> 
> The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
> among many test cycles. Whether it happens depends on the dma-buf being
> released after the fastrpc fd and on the freed fastrpc_user having been
> reused.
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> # SM8150 HDK
-- 
With best wishes
Dmitry
