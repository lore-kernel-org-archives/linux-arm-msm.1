Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731079;
	b=0qZHIrhpI1REIrg2+zvGk0PmQH67LBPuzyh0oJgs5Iz8UQ3wGVryDtwDtLT/tfFfmZAw
	 iJvEvh/PcP686q9I2JA5awNxfXqlZCLZVVVKPAtugCcJjA6nQpQwavtLdAYQW47kjVROd
	 SE1d/9lvPM5hU7Z0amj5atsinx//YRjJyzFqTv1oCGiOGOdAlkL5zM/n4GXESkhEVowC1
	 MkOVri6/wf768750ZKV6VvNbEH46pwke80N+V0WBo8ZC8ghbv4rw8AfIl4LzMZkGBi2WZ
	 A7gMGpoqO9lnueU2lR0rGx7KHAbxG+0pkm0o9wi/0qF/o+3rbA4N0TeKN+67xStD+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731079;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
	b=3G6n/MKY1wxyXgwzi1ZIQqBc5BXKdCoJaA2fR3GvrMee8smYeb9JEIp5Oxvtlv1OzD0q
	 dPdCcMy1+88MrYU2uR8BhljSg7c9SRHKcJXrTN3EbcOnD8Eqj0bY1nPmXK1+IkwxzatFD
	 nYwqCAXptisF1t019PnHO+7nmPqA1jS+OdsuT02PHhaeFsOK8c4q/al6l9TRcsmcqCIuq
	 sQ0B9xuHMXBktN2z+8Xm9R4+3yPGPSs4f7x8ir0wLGftrJ4sL5RYwtjap9iBAWlVcmevi
	 L/KVyUC0p2efpEkkqM4JuUvuouf3kHPpbIO4aE4aiq3AwINjBhWwRufR6DlmNw67qBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEiy1Aeh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gj+wDkn4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933E5606A68A
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933E5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEiy1Aeh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gj+wDkn4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg09T1027490
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wGAxoFkYkU9b3S5CodvXTRyI
	fKM0nOmT6nUlhrTeHe8=; b=IEiy1AehCFXtuyeyp1I9wfFI5eN+2zR35KaMDYDP
	PjsRpvA6jI7t011lUfuNQij1qJ6XMO1eYdvdMcIuWLBl4F8POecLJME5SaqczzsU
	4czrqadUSxbqvcmIsHSq9wmRuTsdX6TF1Su69YCgtgKJpQawyvyr6wsj0x25frE7
	QU43vrl0mcy/UDNt9flZ8DjEx1h67BW66Qvjst+h1mvKI2gEe52QxkOW70nuHGf1
	PZabQ+cw1sg6+pMtw/hyXkPOux8ETvxsjyPOBx2Vvw06IyTKsHIE0RPtIB1ta0Eq
	Rnf3zqq5VLzo6gV0Ksi2KX3WFb4oP/FY/FGgYpSylU99sQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxa7wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:31:15 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91256a7b7b3so96607816d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798731075; x=1799335875; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
        b=gj+wDkn4t3Lo1P3kapwWq3rfSpv2xjpsOXji85KyzRmQnv1G0GNZMZIt4pULGhBHCA
         5dhiwa3rNz6awjjM1IIpegepl9LYH407VKAVjwd4CR1ybqxmUjZnnMm4OM5nzRj6ya2z
         dVQY1yJU7vrc4+7hrtt+gd8+pgW71eTpoT3eCBuBdNXpb4K98tm6p1dMPsHr4JsMQUnE
         LYNv6o1ZTKie6gs9JnIkYvMJp2OwNtH7UNV0dQNz3t45Xru1ZRRRCNiqoqHsKYW6ZBxx
         ALxE605Yt7DYUSnqNkPleblKST3Uvc5VkE4A0Ns7BUdNi1c0MPph++kqJi7V4Evx0xnI
         wrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731075; x=1799335875;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wGAxoFkYkU9b3S5CodvXTRyIfKM0nOmT6nUlhrTeHe8=;
        b=ERWf9M7J/tZsCa8hL1ip6uJdyqvtdW+NVDxN9hINm0MpWl9X5/ygSapmyNOXSL38qW
         +FmahO/VKC053mt95ckk1ViF1Dq8tfT6EITI/eyPi4MCLdoWMUsaZDfN9rZLpa4PvXDG
         DAqf7n49EMx86oafjniLj6kB7vkI1OoPc0OUElG2Lclw0+poMHfHORiBFl4/76OVi8n/
         VG9jnNnMitaPs7PbGyj0KfR8a8JnX3ELJ1CLmayDhsOkzXlA8LuWUcnfE7gEhHMzP3pd
         Y0uv0jiKOAtXtItGq/WLjK692OXPRnQNjVBo+tNJH/c7f4H001/IRXz4jryXEtwEXOx1
         ocfQ==
X-Forwarded-Encrypted: i=1; AL+hErEHFVWQUSts9thh4Q3GEYR6caVBUJEyFEz04lqAxvpNV9PJA8qKr6f1bCQpsUVTkrmb2P+LcK3upvEI7Zc1@vger.kernel.org
X-Gm-Message-State: AB4q+uGF9c61UgjFSEVteo2Gswm2tKnzFnrJaQX2QFfy2CyiN6vjJJP/
	Ac0x2XUYr3mu+/LraQMHnp4/FFWafGqikZ6VnWo9E7J4dxHpdHTIv+HA1x49KsUX0dRfKJ4ne52
	YRuKW21huP7fhly0Qx4Y6C3sDG9sqfFmp5ZNhp/EafadHY496PUKAVx2p6lkBAlyddu1P
X-Gm-Gg: AZFdTZd1gD52Oam8kLoQt3JDYKCsqSH5J0fan/CQoCUaDWjAkfV7RP435Q/wBjPp6Cr
	7Lv0WtOkfbt0g98AgkCWBr798SJbYMkcul1CQsfQV1jKA/JS3eSpyWVCm48P3wODik1XvDCg+Sz
	NN6lgKQf+UqaKVntiBOKlZ4sOhz68e9kEJ5AW+FWcI/TabB9XZFpW1gVILx2ovjUuNHu5IHgLYo
	rJ2a7ya6N1yLJXH7rZPK1h4W0SMlMDl4HsBWAyQSE9L8HQ55F3xOJuZUk0DxDskijy4LEJEPZwi
	U6Du4A77YOOjnI5dhIr/2svcv1J39S9Yg2Nql1X9LdEivqZYC8KgQ85FEQFMxmsHhtSlgrV/eUj
	q3BjdytfuVxtva7j9/+qknhQBAqTQASWDJ8C1nxwn7divlpq0fx2YO4PcVIGequdkBmDj1Llnsj
	ENg3u9j4Tvtni/X0nA3eVhX9WcprJWTBDeFg/5FYQJs6tQqDy5zfYnN9y0W5kD1NvXnfN2pLGv
X-Received: by 2002:a05:6214:c27:b0:924:81c2:45a7 with SMTP id 6a1803df08f44-9249fc724f2mr494971476d6.16.1798731074787;
        Thu, 31 Dec 2026 07:31:14 -0800 (PST)
X-Received: by 2002:a05:6214:c27:b0:924:81c2:45a7 with SMTP id 6a1803df08f44-9249fc724f2mr494969466d6.16.1798731073183;
        Thu, 31 Dec 2026 07:31:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6bb9sm6729181e87.2.2026.12.31.07.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:31:11 -0800 (PST)
Date: Thu, 31 Dec 2026 17:31:10 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jun Nie <jun.nie@linaro.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/8] drm/msm/dpu: do not use DSC merge_3d for writeback
Message-ID: <cqqfxk5bu7v62wjrjobgzyg4bmmukslk5gsy63xjapxbzi23a7@blxede23fk2a>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-2-a6a88d928aa4@linaro.org>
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
In-Reply-To: <20261112-cwb-upstream-v1-2-a6a88d928aa4@linaro.org>
X-Proofpoint-GUID: vEBuC5alpe_lJ5uTQyKk25SFEzvGx40w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX1rEIrWaSlVcG
 s13dOJB4pSkpxbVzkZFAw0nIpcthrBKSFfIEgFDtBoqwuF47f0b1ebHmNSsOsw/FsGiivAkq3ig
 YeCvFeMa541lxoMv+AdMr1lq0db1sX5mVN9TQZ/DZRuEE9x/Zqw1bxYIq16BXDfHTl8aIjkGdiU
 aGOxAfhQ1bV5/CC8eXik1Os2Kdq8sWkIao8gyd4yUIJX+VQfi8mQTcy2lPJajMaE6l0VX5hoEcU
 6+O5oxaqbc7sDzSjVNPV5VhY4EYasK9RYgqyWCa/gN9ZcJB3nVuQ+Z63PyysjXqeBJ15O+xzGms
 RBXPbyXsvLbjOdkl9eua+uO+joq4LOuWMnNwSFkH92eN1ePd6NDUoNcJYCDJbOz/zEIbB7M5Qe2
 0PM+T2C3zMmVseLmuUsSDX2bxkYCeefMVFXDvfvKoXbrwPQuUOZ6JDsImgl3QnioSBc+O/tFb0P
 JBF5owzgefuheSOSaOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXwzpMYRoLqbZ9
 jLiMt2mEqGpl3gj3BwGOwsSqRubjuLkF78ytgz/88h4dNHZ0E6u8TFzfUr1k9cd4D5rdQByXYta
 OpqEFbRwkeUSSIa4qZYDSVkEfWRSc2I=
X-Proofpoint-ORIG-GUID: vEBuC5alpe_lJ5uTQyKk25SFEzvGx40w
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b367543 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=Klgr90jeMJw8uo-bpkkA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061

On Thu, Nov 12, 2026 at 03:52:03PM +0800, Jun Nie wrote:
> Writeback does not output DSC-compressed data as it is meaning less.
> So reject to use DSC merge_3d for writeback encoder.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
