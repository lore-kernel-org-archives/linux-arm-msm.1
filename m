Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806191;
	b=vYAkKhWWe8TFvcyRYJpV8B5Bezuu9xkKs2K4FZnkA62AENUImolQgPSydflkRQZaGy3p
	 J8vUyFbj4uBFuu4O2/iST0xCHWNA6H340tqHUoeJwRYy0jlv+Ua99+hJTFv6fPhfYrpRe
	 YWs5MYx9kyfHN24KuB7eHaTN9fPcJ2fS5vH62Hi7yyanCIJl1ZSaJ6rX2Qiw1mS5ghZ/9
	 gg855nzRyfF7FnetN2VPDrgf9rp3Heu+ctatHStG3swzft7vlVVjOzaFq/Z1++iYaSnHj
	 BUyXaN328OOvm7fmiOkbJtF0uWJ2m32CA9UE6zr8Krszv/rZUpHvELd5OHcmT0s/LPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
	b=gTYcD6Uys3xPQe3xNcsK19D/2J+hzBrBw3LIPU3c5VYWTQwVw5p8ZWogOxLKdNt12K9n
	 GMkYviMne7AfzrkiCP2qZ2R5jrdtsB09ap31ODd7vZeGiF7YCmzC58aFv7O9m8gTTU6ly
	 3FFjA7DDp0Bv/W2xMIyQNBR/0zG7WjQtsttihquzrrYzcOxdDhBQV9lirSk5W10aS7qmW
	 tMCnubXxdbkJFGe0M3bEvMlla0Wlkvb05/kdpt3DJdDvmQatGMH+hWq2X7pt6Sw+L0uNo
	 pxq4fS1E38GM41su6AMaEwVYqXQzmILxfQ+R8+0K6D1LlDEmJY6QJe5/3Ory1LiJdKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrshdOBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpnMT2sa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E2E606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrshdOBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpnMT2sa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aACt031057
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=; b=VrshdOBy1wR3oXCX
	WhlaDyg2JQmgPaDLumm8+crP3UQDfSJ2fSebwZenOrC2Xk+6+LUNSSuoK4zXPQmp
	A1vvRHw3MAlLxCweorPlFRQpWwHm/3mR7nfYBg3m5iYZlOkoCtVdhr5ux56vKQnl
	vxgerPQT9rZgalTMTmoTXXGCTFo3y+MPKc++gbgqqgB4K5PNMs9eWfYpQqRauJpZ
	JyVXWfiRcjEmXG1Mohwq3W28eRdlKDeZ66dBon1bXB6I9S4rIa08XA7r2NnTwh4y
	IOoWoUmWZSYGdz43EiQQrVPh38knWsJI1aI5+krSXhuhfxMbG5k1GPvZ4fHmiaLW
	SqGjfQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2rus-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:49:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so1406331cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806189; x=1797410989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
        b=gpnMT2sagjsOy+ztGFqh4fGe+NGXT9vQVvPRrVOfsh/IIwys3WJ9lDHCBjtZ7tGCxt
         lTJEb8ixDHBIq2RHYjxUizo7/37yvmjyRg8OQzsgc44/XIYeyYzvhFMq8uQX6EhMoJCj
         AlHVBZFnh4u9WUWR16FGR+9i7s4B+mrt6hooexpcyvxyhn7oe+t/9tIjUbHWB297pAZr
         AAPWLpxr+4zuBEkxOPh/9vJ+rHnchtrbkSUEouWpD3gfRZA8hUAlAJpUXcjqtMIyRpI8
         HM4Tf1ZK8rFR7sVj//J556phRe/NGnS2+rIjVXotMBNz2xWGzhxLOiHJO6AKGfHfTXbI
         MMwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806189; x=1797410989;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
        b=jTgr/HO5Zi44rK8iMTE7sjJSjIpz6mwF1fRO732v0KQnrOISu8O22g1dyu/gAo+UsO
         fPjYwHwuVzuIlC8HPNHJyzigMw3ntKiWQfIu/81pVNDM9ko6wrVLaItzxc60qbf5o3ZX
         CWLa1DA3flEf8FKxGP0sU1fvQocQJfMWqroTlYlLQtIpgbTGWEuEx2X9UiTjG2+6hW27
         WpeWxg05GGj6dXqxK2yFv2gTTL6DofInStzr2INob7tyAFjzprqeo0hD6vIgNVT+45n1
         e7lCNTUKlAanrBvnz4NzV8WFL/bnups9riEnn2h5n6Owv91ox7EK/0YqWS5XXDGdP6n1
         Qdlw==
X-Gm-Message-State: APuU4Z+6KLA1mZ4xHjCQAYZyvnboMJ4Q/MyXb+Frxfeamyk60vPu/0uD
	Xkf074x/ePE3Xrm/7tBVwgI6lTmFxL40jEDkybAqDe/Zy2g8lmwWYICTocK8JYnVuaQxiyvckhk
	+wb0IdSlzbHElVh3f1wEi4W0/CPNG2DgK2UJH8cV8Wh1urrpD+kE4J7/3wkiDOWZBsu+F
X-Gm-Gg: AZFdTZcYM0H4uDy1td1qWyO212EuPz890grPdsN86Q5InjU6yfOaT1W7RG8hx7A7zTs
	78CedvC0k5A1dFKrEKWK6jqXeAjd5lUze8kKshS6AF4t7K3NWc+mOgtbf4DzVxb9dMOdLzd2vkA
	8rpjx4Qdiv0hYzno8kZoEW8B9MzAQ987foLawk4U0lCxTiXWEW8zW26Ez+btzDPw5+J/DkIPBM0
	/El0YmQjs1WIgwPv/s/t2tEYLAMLCnzPhfAIQVVx4LS5tr12UOqULv6wNlYv1550R+/kzG1FwTy
	dQXipG+FQGXozC7L/Z4J+v3iqQPTNE/LI1u4QKdzCDjNeN+kB8LLBv/VnP0UKUG2KTWEHY0c/u0
	q16IRzM3jPELjpsx8b8+jovpOL4eduU5ykGCDGN07iBho3XoWOwLh9kM1mRXVH/5OZJc/FQ==
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr23276231cf.5.1796806189394;
        Wed, 09 Dec 2026 00:49:49 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr23275991cf.5.1796806188947;
        Wed, 09 Dec 2026 00:49:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9995csm60128566b.84.2026.12.09.00.49.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:49:48 -0800 (PST)
Message-ID: <14f1bc28-7872-4632-91de-159f709116a1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:49:46 +0100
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
Subject: Re: [PATCH v2] drm/msm: drop unused GPU vdd/vddcx regulator lookups
To: devopenm@proton.me, Rob Clark <robin.clark@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261208-msm-gpu-defer-v2-1-1795f788ff68@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-gpu-defer-v2-1-1795f788ff68@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: o890vrgHCdTT-YiRm4m8KrvwCghQCW4N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX0Ak4Am+1Xs8v
 PeF/sXMZiuOf1HMqmwnCvU4STcaC7sr5H6mf6Lx1j9530jxYTx/GssbVIUSNjUIPKSH3ZLEWBT8
 5jSzMnwx/d7lkpJxVsK638o8wULs2OCtgsrdPT51fS3TELMvg/BXDQh0RHfKfgTPdDbH+cpgeG8
 50LvCa/KUQmNbecehpmApw+OqfgUn0ywEmbjaxttxF7Pe//ZQJ8ri/+rgsA5zzEuOKgqfIu1lLJ
 Rl4Za+KYv6jcCuPqdLTkC9AlqavXqzF4TC7VqvkVNcJoWtgSD5CFaTU1wS86ccr/nX1POGq9A3k
 4YaKrJp8CWXMcppoK1+e47KC4HvH6jxu4s9L5dauexzSTNbF577PeIb/LS6okTC5Um73+knjC/t
 7O+hu8sEAddwnUzSrUV/JlGqQu0aAea5zrtOxH5bW1dwxo0Fvy6uFJbkLFftDwle2C6EVngxhEI
 uUTYYpCgM70aLMBa+Qg==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b19162e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=E6Sb5jVReQ8hLxIMhd8A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: o890vrgHCdTT-YiRm4m8KrvwCghQCW4N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX1vN1MwLAOQr3
 lY1sBx2s6kYcfQ5zz7RwpIGxvclPKRP1VuKsYE9pUc3LN4XhoJUAR8EKjoVYBY0lKyFAynZegXT
 1wAXIrjpMjMeZziB+Feib4kMC2pIZe8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090031

On 12/8/26 7:43 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> gpu_reg ("vdd") and gpu_cx ("vddcx") are legacy regulator lookups from
> before power supplies were modelled with genpd. Neither supply is
> described by the GPU binding, and no qcom,adreno node under arch/arm/ or
> arch/arm64/ declares them.
> 
> On genpd-based platforms such as MSM8937 the lookups only produce
> "supply vdd not found, using dummy regulator" messages (and the same for
> vddcx) during probe. Drop the lookups along with the enable/disable
> helpers that were their only users, and the now unused regulator include.
> 
> Removing that include leaves msm_gem_shrinker.c without the <linux/swap.h>
> declarations it relied on indirectly, so include the header there
> directly.
> 
> Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Good to see this go

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
