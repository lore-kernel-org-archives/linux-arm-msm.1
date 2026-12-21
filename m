Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797825854;
	b=DiFN3cWw7FSVihbrevSxczMykCfhY0A+VjE/nP8LqtsolyKMdAbjMxh2fyLr7as+Kl0I
	 UVulyL84qw33uWK08s5GdSEVqrlZZJF+1gyrblKYndjbokIfWPYM08rcbMQvpWH2f9HZQ
	 18v5NAcP+nC6GTIBCJpEFKw9WyhM9vBgdcvQdYZfpkufA4Z1U5guZVvqWPrnUD8hD8P4K
	 7hs7Yb0GeHwR7ei7Ndh373Q9BLsE1gKym0OkTGG0dh3wxRvrfKayXsQ4dvYXEe3ReeDiJ
	 bwGJoYVGk2cWUztDJFwmdSQLAvzubAZg9/LSsy0yD3JZrgjR9+s8CYZWERcjq6G5CZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
	b=L2JDNbDM9rLANanClRoPSoy6HxghYOg7i6Zf8BQ/DvmZgy6FR71I3426EnjoOPw3qLY8
	 5EIH3QRH+Be/+pDfOjJ97dkLHTdFX/MxSVwZ28yeyxYWv/VnkorrMsk5PgS6r4QEDcsLe
	 GVo2ShGk+UdoUAx3gszHBnFTr7XAm8FonS4jMkuaKjT5G0OCYRTEw32IlMfIMALj6MTCU
	 y9/oQlXoF8VzZujFm056e4ZCL2ZdPgz5VvtllqDqmorymtiwqvdQPjT5AKSdWfmQz/HCx
	 7V+wXb54lzW9ApBqORV9xAzQVKkWrXei9odEVq7DN2zSryBiqqHRVJE7uvUPa9As25A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ephq9g0E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLVBR0M9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6366D606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6366D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ephq9g0E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLVBR0M9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v3tK937218
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=; b=ephq9g0EB/+eUtF9
	vBIpIhBiME0bqOeDyCWvnRoumHcJ8tVwNd9TNtwKD/RCqL0JmqIg0j63VDO7/lft
	bfbYM/yIEjzomuHJnBsmUBXtimcAHfkys9JrHQzVJS2UOT5dGSkyED+0Iii4lHSx
	ppY39EiayQGm3emKmw0aJFkkGm3dmo87jTaDJ9C5gl6B8mVLWbtjz+tEUBm/YuZJ
	/Esh3eC7eyubYjlu9IyLAJGOjjFy6LEJ2Y+RBbnZ+3jDvlZEkmrVk6ebUNnuL2Il
	JG8QUvejGb2WTCUI0+E0xhqr3JCK6RBIK9N+0SSZj5wWlaVOnVDoESh9DaEki+GN
	1v4NSw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544kj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:04:12 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso1026414a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825852; x=1798430652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
        b=VLVBR0M9Bjaj0841PT30Dib1UmwS1kRIuy59Py4OjZ5y+LkPmJJH2Nr6y1NY5OcRSy
         T3Z+nFUmHBUEzgJE4j4m8uMAwOTCLZHSIx1woqW+q2ky3+9MVNLS5oLeRKwCKt0ixkD+
         FmrNL5vjiauJOcIzUQuf+r3si/fGflne2O9A+zIPUlieJyucshael4EmJKCpAVLnWKcY
         ByvDkxS6Xlr+I/XwXTucm++zW9MuGD3CtLKERf94k9XPgBOIJ1OcVkjiBQxoIagCwrvr
         wEs5m1acnc0AY3+cH+hh9mM6A3NQ9eW+/CrdunVUXZaRsJBoLp++BOhSX4h3cGNOaFA+
         peVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825852; x=1798430652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
        b=I+aBSxO4qjXPG9VMAo8o5/erxwgcrk2acrKrAcwD++6jA9OCQwxbM1gG7jBc/JGGHX
         XNaeHPyXedcKfmQ2gk71MMo+RLY/DRj/Um2/fTTVEdPBip3liAx1hn12HS+Z0ezLlYBN
         Aj6uEgnQ+MvHTF6N1gc/JvlhQjuF0Hj0ESihPxcjX4k6K9xGFyXZ6EBuFiOeaSuabE6m
         g08OTv+b2EfKgl2SkL1ecQJZp+BTMhDsSAmsPIEW7c47oBEkNmeRpl9MzcgtbObQrX2D
         Y2Uu+hOwqOs0ciHf2YehGb4xDXKhg0/7rijUDCgkotluD6u45Uc+0xxSKdCW1J2g6LVR
         dgUw==
X-Forwarded-Encrypted: i=1; AL+hErEqJawTdslB9RwUBbpgq1QnQWTD9lxYIrbKovq+Dc80pPagT2DrJt74XMareEaPsoHvqqMWhXUooeK9FZw7@vger.kernel.org
X-Gm-Message-State: AB4q+uGjQ+iASNigClgfCKJqYfDnhXl+ByfjS/RMzrM9Yo/p13OrRpz/
	BTUIrnOqj9ixxntnZvML0knpB52s/0TbR9XHcaE6Cq17F4lfVF7svPLfoCoWDG4bK1oHWQGeNv1
	RwGH97xPoVnz2S+32qjpFB/wkx5WWwKGAIpEoj2q5vpaKQRspNZb90FYTJxrLBDxa67Ye
X-Gm-Gg: AZFdTZcx4NpT7lLUC8ZqicI4VPvX+OjpR1YNM9sTYWmiOKxT8JXxDidvkq/P4XB5tTd
	tj1tg9rUHt2GI1Mubp2fy+t2D4oqNKQUzCJkFD7+6nSrcsstjyX555HgMLJl6SECemgxcsDDQ0a
	TKNal5mA4WTUCI66jbIXkgqlVHegX2eQV7+WDgleGSUxmKtRCjOtjM3j5KCD3dnLHHFmTSrG751
	KDszcUGtAr503rvYZLdjmpk2jZFtU/nqhGPdQYLAClRETOXFyHAjtmh1PtLTOigRmPwpzgPOExN
	dLttWQ+rRnyU/GGlKQqlcMzW7hxgHG/zRN05S+Hkoa7cOS5808qKIKvBWpRyAS2H4y7JAh8OG75
	130JWo3X28srHFxL/Fh+w2zJHQvQqfqKyUvagH2meC1G9X9gFG9aRqRLz2rM4iuJTPwhQGJDgI6
	hslrz6YSJ16NSZVsNegA==
X-Received: by 2002:a17:90b:560d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bb9c3237a4mr84187a91.12.1797825852212;
        Sun, 20 Dec 2026 20:04:12 -0800 (PST)
X-Received: by 2002:a17:90b:560d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bb9c3237a4mr84170a91.12.1797825851552;
        Sun, 20 Dec 2026 20:04:11 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm9951017a91.4.2026.12.20.20.04.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:04:11 -0800 (PST)
Message-ID: <6229c764-cd8f-42f6-bb57-4c05c0dd4e88@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:06 +0530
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
Subject: Re: [PATCH] bus: mhi: ep: Fix slab cache destroy order on
 registration failure
To: Luyao Bai <bailuyao1997@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>,
        Yuho Choi <oss.patchbox@gmail.com>, Frank Li <Frank.Li@nxp.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220185409.3912428-1-bailuyao1997@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261220185409.3912428-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX7kIdER0OxIoe
 nsZWeR/r70fQw0KpobbEJuQvCxlNmbpNzorbM1Dgzk0GG/kpK1JsB3li94gf7IwhHpQ+b5kQcXI
 YEZlEtBDWkAK4z8H9Vz+n1Voy+uWct95k+Buuhxf1Xn815i2+wJU4tWmt1xlR5lFvMqVnHeHEnm
 bqMHxiAp1+QwSKnGdsag5JNKGnG0Wh6fZUVq8T8vK9mhDMPziE93QuIkyRZ+d3rVsa1j8jN3PgB
 HYPvfrVKS4sTGOs8mcEvSqjt7EyUbn1zz8U2N1cWyLVUCdz/1193W95uaCVf6LmiW/tEyv6/eGA
 vqavYlMpTBWyRj7XyiNI521KFis0YNkPGM36obgy3vogAAnO0ELha4M25gygCF4JTVWMAz61Ajk
 6eMynJSs6iVSsotdyZCJDRLgKoELjxg8MDv1pHQz2dCxEy/iSJlDgo1vIoY3L1PxiF7UCX3rHl4
 aiaM+7vfALRsQjr1HSg==
X-Proofpoint-ORIG-GUID: coEOVxBwu0kOOxrHgB3hFao29_SiTHH4
X-Proofpoint-GUID: coEOVxBwu0kOOxrHgB3hFao29_SiTHH4
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28a53c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gqJ-sqv1lv1iOKuRV44A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX7j4MaMwM2PYz
 QEbIkfxy6REcv9UOiV/M1MURZWNt4jllT8+reRQyllS4kE2Bl2KMWR7+UwrI9bwSPYq+V8FYA8B
 ELj7p7dHgVHPwjBz7934LrtpqpfEHMk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011



On 12/21/2026 12:24 AM, Luyao Bai wrote:
> mhi_ep_register_controller() creates ev_ring_el_cache, then
> tre_buf_cache, then ring_item_cache, but the error labels release them
> as ring_item_cache, ev_ring_el_cache, tre_buf_cache.
>
> When creating ring_item_cache fails, the code jumps to
> err_destroy_tre_buf_cache, which only destroys tre_buf_cache, so
> ev_ring_el_cache is leaked. When creating tre_buf_cache fails, the code
> jumps to err_destroy_ev_ring_el_cache and then also calls
> kmem_cache_destroy() on the NULL tre_buf_cache, which is harmless but
> shows the order is wrong.
>
> Swap the two labels so the caches are destroyed in the reverse order of
> creation.
>
> This was found with an experimental script that looks for error labels
> whose order does not mirror the order in which the function acquires
> things. We wrote it for a research project that turns review feedback on
> earlier kernel patches into search rules. The hit was then checked by an
> AI code review agent, and I confirmed it by reading the code.
>
> I have no MHI endpoint hardware. I tested in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c, booted with slab_nomerge, with a test module
> that fills a struct mhi_ep_cntrl with stub callbacks and calls
> mhi_ep_register_controller() with the N-th allocation made to fail
> (fail-nth), for N = 1..151. Without this patch, each of the 4
> registrations that fail while creating the third cache leaves one
> mhi_ep_event_ring_el cache in /proc/slabinfo. With this patch, 6
> registrations fail at that step and no cache is left. Not tested with a
> real endpoint controller.
>
> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> warnings.
>
> Fixes: 62210a26cd4f ("bus: mhi: ep: Use slab allocator where applicable")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
Reviewed-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.
> ---
>  drivers/bus/mhi/ep/main.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
>
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
>
> diff --git a/drivers/bus/mhi/ep/main.c b/drivers/bus/mhi/ep/main.c
> index 4be20c368536..f84e409e75e0 100644
> --- a/drivers/bus/mhi/ep/main.c
> +++ b/drivers/bus/mhi/ep/main.c
> @@ -1587,10 +1587,10 @@ int mhi_ep_register_controller(struct mhi_ep_cntrl *mhi_cntrl,
>  	destroy_workqueue(mhi_cntrl->wq);
>  err_destroy_ring_item_cache:
>  	kmem_cache_destroy(mhi_cntrl->ring_item_cache);
> -err_destroy_ev_ring_el_cache:
> -	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
>  err_destroy_tre_buf_cache:
>  	kmem_cache_destroy(mhi_cntrl->tre_buf_cache);
> +err_destroy_ev_ring_el_cache:
> +	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
>  err_free_cmd:
>  	kfree(mhi_cntrl->mhi_cmd);
>  err_free_ch:
>
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

