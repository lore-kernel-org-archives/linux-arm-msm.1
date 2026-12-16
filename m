Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427101;
	b=vlrjQXMQ0oWfqCuKbnqQg3h+yopZiRRWf0uCgG5IVV5fej4HJwoSnRlw4puif7//kZq/
	 D9ISlcflKnvFq9FlASeHZK05Y7FP3sRuVoO7vvF1KcHXi/iNhb1Ebue9q6JrxHJBTeSfs
	 HQe/0s1U2jPGTcd6ZkWUfTxyD/OEUCpjRvCrfmVuX+4RBkeXJWqIayT9RjCDihyY7tIdf
	 kTl/BjqseDWisakaNsgVHj2/n2UbVWIP6MBjkGfgdG8bHR9f4cYiSpDbKbPkhLJR2KLkT
	 VVy43AXweYqdkpo64gFoOlAkydFfK0lbLA/DN2uMoOpmQm9zrFeja+GiyRHz79q51+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
	b=GE9aqj7eSwMepq2j4ttLM0phoI2AXhD9deb7AjvWIEklgblr2Ss1TQuspIaEM+53+TBO
	 zgOpnF3r7YfrZu77XOiSWNlnrUsY7ElUDoOMr2itcMSYzPvPPiHBoxsoRKsWHsRP8m/A5
	 ClaiEBToughYlBFWNa1n7kRT6l/TrBz4nGg036TRdTkb8ke9ULyNHCdof2IXzwlufBvEl
	 iZOvYplPW9GJFYBKuHf3EYRKIsTtKtWEuKp8c3B+NFjTjaOfkvse+AJ9MY18K1J7NE9XW
	 +PxGe/AH5pJPAcE8DL9MPL4HbMWiNEvN0owaV502k4IQ2kRM4QcASJEz7sxZDaI3WgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL2spYeL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9gAa7d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38590606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38590606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL2spYeL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9gAa7d
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLuP258930
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=; b=IL2spYeLX6ighzEe
	aBhQK31n/t3V7fq8zNryLUjmFTT1yqqxyiqWGLTeouslsbWylsP4zQXj4OLb2Dnn
	nVa0ZCEosRhGfT0hniXeNyLXhX4oQ/xpnn3MZSHGyrgyx1o7QvsJo2rGU8YY41/j
	e8DMfLYX35dA3ydLDD+Argy28vECYUuMkeE+opdgIJOd0ahsVxgimtp8nXyCS2YP
	P6BFB2DivpCFI6ynIachYWrPuaTPRf3d3wx/wdbGO2AoUe07pm9uf/TsSKTKaC5f
	ZWjQk+bkqEdb72HeZ/i6gU1D3Gh4LJoFuW+VKvdFGB9AmHmd7vfYggi0RZjm0WuR
	H9J1Ow==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gw70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:18:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c4b74fe36so29531485a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427099; x=1798031899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
        b=RU9gAa7dPjqkz4pOB1HqhMhgv03U/QqXxpfz7dXCECfPewf2tRq424cXLe6GEsjkEA
         bvZIDjTOlfOJZmOgFkesGyQCgleVrTL7ba2bWnjgrp9zHTHmO77X1kprvMGQ7l9/8cNb
         8iYpc5pSr/1kFWG8WnNeo16OXTbKCkh6sgpJl/yCV3OI4xBZmP/3NnQnwiYK/jAfJvtC
         2uO1Agc2XM65bpa+psvsG9vN2cx8u813lQhsSBN15Kzol1DwlaYD2w6AjnRR5qUlciDw
         OVw6gU2ksyjz3W+Bwg8ELZ/lpBKCqsh7h1vx3IumehZdbB9z83Ixsn51L1s0Kvx9LphO
         0nDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427099; x=1798031899;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Br4KY4oka969nb75tyKE0mEEbexPcYRlK7XCQUSplGY=;
        b=0BqJ9Lu6mOaqChZDOjwi/16k+6EQTJCPz6yA+a0gRiyDYJp+YRYY1xLOXHZcyN7KHm
         mK20eRdvjiSx0RQ4kHdAqwOpAfboToVErGxSfDKaKc7+I12rz7bl5kopq85hyV1EQIoy
         67bOBpjSjEtLKHbaKcKDnFGjsYNZqkWjkXhIWVcQh60vuxvWaAO75l24yIHtOzwaBsZp
         KgdpIwowXZQluzWJSoexOahgxl+93vnvsHuCgXpUnssIAx/cY48yKxKlDjGCGKE/qE8a
         aCBvT6JM+z/PM/bkWEKc7XIJIWZNPxh2t8Xqirs1rL88l3XmDmX8WL5Kx1qo6zHct3NK
         4W8A==
X-Forwarded-Encrypted: i=1; AL+hErGrad5I2WzaEQixxeu9ObS0XfU1twinCsa4Dc8O2/A2yFLFVVGshKEb0lIHS63h0ZaMxXil00d4szdMgAHy@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ZZpjtHempcbahTZmBsp9mMzm7dAtIoF4Q5nVV8mb60FLA6I+
	TqELx8rErCxqrwnPREktyPkkzNeOUHrBAxm1Frgqv1WEASIjZCd9ESsobPbEpL6/khAoYTgZfrc
	RV73XJ3g9UHPJNS99Aft8i1PgRSSCfcXU17wRJTNSkGMbQvKlpJ8ZBVIqQPIcfmmOzPg6
X-Gm-Gg: AZFdTZexRU5jsIXFQ1OInsV0PuKB7zuJvuyKjN1eUqvQzomyVkC7hVqXyWy3Kt+Zrne
	VtbydctFZB/8najj2aFPM5Yzqw9VhRGGyW90MJvYr0ey5zq8QA2H4GdY/LGWQK62DTN2hhiyv5Y
	tBPZ1GNp4POzo+HRWC219FZlLqdlWQ4dDnuGlzVlj5ajnhKq77xiib1D9sff/5KPtM5Gqh87jho
	QKKDJ3oVt2U8R8S9y7vefVhpdfnk0UqpXs44FPEeLutpH2eKkABEi7SEcrmb40xmkxTyvyMNAfF
	A37Cria5sy0mx46EwJnUeXWnZ81ULp8jnUYkh1vtC6bLFkMAHWuuFqgIz7ffS005j/bUF5uebcJ
	qvDdSfksmtzcl58upkqCAgQ/ikRHPevIY15vHoWS27lJyS6OBaEX4c5y+PZXWqUAwFE1Rq6j5p6
	YLSRMNNg==
X-Received: by 2002:a05:620a:5414:20b0:94c:8f16:c249 with SMTP id af79cd13be357-94d41c336d7mr404405885a.0.1797427099380;
        Wed, 16 Dec 2026 05:18:19 -0800 (PST)
X-Received: by 2002:a05:620a:5414:20b0:94c:8f16:c249 with SMTP id af79cd13be357-94d41c336d7mr404400185a.0.1797427098917;
        Wed, 16 Dec 2026 05:18:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1859963a12.32.2026.12.16.05.18.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:18:18 -0800 (PST)
Message-ID: <ab58764b-a3f6-480c-a7cd-747e7b24a723@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:18:14 +0100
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
Subject: Re: [PATCH v3 02/11] drm/msm/dp: reset cached link_info before
 reading DPCD capabilities
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
        Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: GcB0uMGBCvxeZygSUIppeIpvIm8GF9Qt
X-Proofpoint-GUID: GcB0uMGBCvxeZygSUIppeIpvIm8GF9Qt
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228f9b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=yrlwwkQUulXYprMGPzgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX52rX9F0hIe3D
 +Nwk5s2UdJRm74aEFW6GEi/OUa9/WXUGQ04osSaBpIKOFf+LdE3HGBZjoDnmUtPf2SSXbS8+0hF
 hqy0Uv0ZIKIInw325X02H6NDyL/gR8c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX9DDi6sNg8m1L
 yD0fAo4/aixwT6UDP5wLtQqHWvEailaofNFfzRoFM94mqARV9P1hxtwfepZYR4IA5sGnqtSFiff
 niLKVSnGCpZ/EpSjVFmEfzdAvIGuqjOWdVe4ETk4hxvAIYXw2kg8xB/8+TmVj3wh+ezwJ2I7r2e
 RtiIBQS4M+zukflgh7rrgSkfYibtsix/04yEbmCyI20IM5QUtn8B4WfIY/QyuLp0r6iYA907U3e
 kySzlll9tPECFvf9IZJEEE4JA9qmCPnN/gGp+TSJp/06t6L/7makhpqUHpzhDF9czqzijTPtt/p
 wYjdVbaHsmGtW7QcPD+p3GPuchLfkgiXKNVcJWvafxOwTFsCCT8yAgQsbXLsr+DS+n76Xdp/GmF
 d4Q40LfJREiojfeAQS32/NR1Vf8DSCibcIdUPq58psBgoefju5YRKKclm0T1+kPLZjSf2B2hIq+
 3Fgd8lPz/ODMDp8T0ow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> Commit ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link
> rates table") guarded the drm_dp_max_link_rate() fallback in
> msm_dp_panel_read_dpcd() behind if (!link_info->rate) so eDP v1.4+
> SUPPORTED_LINK_RATES entries take precedence when present.
> 
> However, link_info is not cleared across hotplug cycles. Once a monitor
> has been connected and link_info->rate is non-zero, unplugging it and
> connecting a different DisplayPort sink skips the fallback and reuses
> stale rate, use_rate_set, and capability flags from the previous sink.
> 
> Zero out link_info before parsing DPCD capabilities.
> 
> Fixes: ed100aa239be ("drm/msm/dp: Enable support for eDP v1.4+ link rates table")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
