Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405475;
	b=vN0UPvQB5cpFNRcXTjeCoJ5G58XjONop3GzAZid0FJGKnzFbnJR5dDdVh3SvW+mx3YXc
	 43LXWzOL07oK0pIfWhPfhQLR3A3lT0d5n7MwDrs99qVv09ESeJZMpOzROcy0iS/mpOmd4
	 uJ0AgO9GC0qlCPZzEK2XL39dGYsg8L6zQ01IHh1+2f8ZHUY3rh8RcT6xDBTkoGZ59kbkI
	 ilNgwtZlnju0Frax6iXqSBDb9l6RXYz1gjPnJ0xdZAvRO3b5D2vCSAH6Jv5k/Opr2n6xK
	 HROzF+wDwZMnhsWj1sVpIVTD7Z5UiTXdnN2PRyr3rngF/JxLodKYPe5b6xS+WfiwCCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
	b=N1YiszDbw1y/hee4OdgQwxtRSfzUKqlJUlw2r/R/PmYSgLX2qX+4egdEH/wDkaihTV8d
	 F0+g3B1Aj78gdSFkEalcTGM2/25uE8LKeVqDCx1NZUxD/1Pvnj8/JHfO1QlhKft1rbw2g
	 O3ZRQAPdHtEQ7jz8Qr9M92PJ+ieuxYQCBSy8vEGuRgu1KDSSEq/h1E1EybP1XcGwm8YjM
	 cNM5ig38U8IyHDWaIYs48mIeeZu8QfXPJGryWYZmCHhb1rD6FgZGumhiXiVjGJC78Fdyr
	 45qHHdvek4NW/Qd7uVfQfiobvOSay7MmbsLYr+QZUrVd/9wTowsLBJmsrEU+oEfe6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDdzYhIX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC86606A338
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC86606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m6q9Bl1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDdzYhIX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK0u6n1977379
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ztLyjtT6SpHzxTA1/+v3R3Md
	07Foay4psMCfWWUQ4r4=; b=m6q9Bl1QX97DV1BlOFy/6fqS9LflJpoaLbIzTYJk
	zWy9H5QhjxYDaXMebKjyRgC45nurk8Vvco8m3APpyLUuIa6QcvSHyod1u3CoT7F1
	micw3XtByf8r5pG1ajNloynMfPUStkibros2COslxXQI9h+CJ8rwif+qsm4c1Fax
	2MEdlmVQIaxmDKgXY5C+glKlgRP+cIqM4Vp8e45jpDsjXfxs1s7vCI6kqlnLNnCR
	sOtiq9jDPItRM7IAWuE9YIBKe/lXk7PHIhOhhyDr2xspdOy9iFJce895nE/AagO8
	qCFm5x5cAkNRnNo4Un3MLcOK6Y9otArZPYKRxcrU+DBxCQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fb8xk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:04:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so296717585a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 13:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405473; x=1799010273; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=XDdzYhIXtGg3m5wUVpYwo+PmgxWirUrHPhY7IQ+ktV9SPnGhesDuf5PVe7Vjsr6hOB
         2FKNy1Hz1Y9vQBoLrQvFMuJQ5fo0E3aVPlQEMj0SSCSpXIY0i3aLGnEE+tQaxQ6iGntx
         pQbxvCl+UbmNLwtoxfdfQ1X/HF3rsYVYpIWatYEdyUhjwB5ZCKm574XLVf2CqtXu5Zhm
         wpQ219/JXq3tc2wXQJ4nySmX4cug/nN0lwcLrALGqyTqFhwHeI1EYuSX2fENFExE337P
         UxaW6ZAZF8Jm4OoZUljSFQzqdBE2+ISGBIcupV6mCdaN3n1nZjWTc3waWyuEbZ1iJr/c
         DJ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405473; x=1799010273;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztLyjtT6SpHzxTA1/+v3R3Md07Foay4psMCfWWUQ4r4=;
        b=ATa7FubRtQeuybhStWCZO7jf08bFENNuK1qFx/av1uSMtAMGja7asFJKK1vYt5MFSg
         467lboSbMmU0ZdIP89ZX3rpHVyez4oKwEwSib0/4sEFjCp2ns0O/I35MfD+cxNtGQIur
         qb5Eo43DNqUOzDguivJ6s4ysJZFuR0tbYm/FL1qJ9/WMZe0wX4UyeuI4JE2YtFjFXJbW
         f9Gv/5dfMgsjuOJFGCmWVW++37+QUE6x2PqTnDLAWOh3qrYclwC7IiRPHiSHLP3Rht8X
         D6T70fvuThyuMrZbLF3h5yHI6U+OrkcjDrWZGFU5xQdVYxzlxMZu7HbDTTgfQyAoN4MA
         XqoA==
X-Forwarded-Encrypted: i=1; AL+hErGXqAqLJKOYtJxO0f82g/MtfZ4G8eo3HtmeSwFzfE7AH9OH61+6W1+zs9i/UzlOnoYIOL/j0BwuyjT3vDeE@vger.kernel.org
X-Gm-Message-State: AB4q+uHnhODL/g9ikjZgSsFJPo849ORtrgmQrGPpVgnG5tPjd+8CCf6x
	Vd8A3FT1BUZ4dS+VCL3henSMJjVhrzzTW5SOgl1qC3ZFRhndxvlCrXfsZ+dN9D4Tudy2/gWkWAK
	7HAxeiWAJD59ilEOCTzMKvpQ4DhI/FqyooMXaoVcAnbiu2aVF9RNEBJcuZ315S1ByK61g
X-Gm-Gg: AZFdTZfav9Gq8pHd8GndIN50bi/DH/Q+VX6QF+SNK3qOFwwGxGg2cFeuVsmIOwORy1F
	ugmohJSeupvZCEwZoe2GlzZTBuCbw8vqAl46HThwkzUuiCHRpjpkRdNzhA+cDDhFq15oLt2rr2m
	S68a0yTsGsiA0G4Low88cs57QNRgvzZobX4pUPoz0SFdgvtWG5hQWB2dwblRfdyieew5IJ8gmS+
	vJqPIP0GgzZLPadj1TFtR21KPZG54/NE3G/ZtSYbA5n6pU0eCCg9SSuzIfIS5WVk2+dAaJRk5Ea
	QlPgv52xi/WqcijXJsZXrypMP8Co03IfgXLJfvf5pwszDWOxOy0HslSiDg2jm+3PqENMbVWFJbO
	vvhXj1485UV2V0QxBSrMHZVzjutrnzMqkobRdYxOVIua+Y2rm8jFx7TGxVfVdg+SDb34DUeHTSw
	PT9rql3f4UjexzSrmTOVLYGo/E5JeR1N4Ci0E0Ang7R++w6PzG2ERlf80BXu+kAOAQFsGsqpgh
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936060785a.2.1798405473397;
        Sun, 27 Dec 2026 13:04:33 -0800 (PST)
X-Received: by 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id af79cd13be357-95627a356ddmr2936056185a.2.1798405472924;
        Sun, 27 Dec 2026 13:04:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf6ea53ce8sm54280991fa.5.2026.12.27.13.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:04:30 -0800 (PST)
Date: Sun, 27 Dec 2026 23:04:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>, Daniel Stone <daniels@collabora.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
Message-ID: <uwf3ct2fciitunzlejxwnbenocmtqnhpyvztux7sdziwukq2ie@4ingbfp4xzt5>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
 <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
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
In-Reply-To: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
X-Proofpoint-GUID: yWaysgpqMerq1qJpyeRHNXFkK0RMKgIl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX7zMNaxnMaHbm
 s5xEEqT96lQGJRgNH30+msPQUqlqX1FSlR3wNT9DgHC1qXh1Qh8WMfDfRLAkVxXJvLjDNjyUdxk
 dCVLOAGIT9oaGIiys04bs1jDJ5Mf7UECDJF+in4Jb6dQktCRrSlKHTGgyDq7WNpmQyBjkyHpeXq
 tYFAllr4qX6XbVFFzEcpNqDaID/Uinasx7GH7VUo8WJwxIXe5esPVEC+Y4MIwlkrPuB6peFGLyN
 qXrKqeumXEi6L6lTFgPNxOqB5OoTlfICihZ7ePYXdzbKWi4QEWPdOu24rmdSM6I/Y6RvmowqTzM
 2Ruff2YGy1EAIIqeIQJ5X8kfHxZhPGPGFYt7ygvXG0n/R01Xp5BbPvs0WsL89LoA6ikQtHWKuDy
 wxqcH5/T//p9tltiAZDe0NS3GseNyGA0Op9/T8BN/bmy61DtVvqcIaDKuQGeD7JrdOvdnFrXORE
 bLBNNJYetiHic54suZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX0SlsANIQ/fwP
 0fIyyHcKIpG7YCeF5407q+IwA1vJveoeO4bVau7vuRx9obIvdCApZOZQDmkMl7OMnkw5Nt7g9gV
 XKfxPj5SpJUlNC3k5kxCXZO7yhpPFsU=
X-Proofpoint-ORIG-GUID: yWaysgpqMerq1qJpyeRHNXFkK0RMKgIl
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b317d62 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=QQeLAh7waIJTev7zmgYA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270083

On Fri, Dec 18, 2026 at 03:08:52PM +0100, Konrad Dybcio wrote:
> On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> > V4L2 M2M decoder drivers have no automated testing on real hardware, so
> > their regressions are found by hand, if at all. DRM has been running IGT
> > on boards in the freedesktop.org farms for a while through
> > drivers/gpu/drm/ci. This series does the same for the media decoders: it
> > adds drivers/media/ci, which builds the kernel, boots it on boards in the
> > Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> > suites through GStreamer and FFmpeg, with deqp-runner comparing the
> > results against expectations kept in the tree.
> > 
> > Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> > Both fail the pipeline on an unexpected result, a firmware crash or an
> > IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> > firmware crashes at random or too many results still change from run to
> > run. Stateless decoders only run through GStreamer.
> 
> This is amazing, thanks for pursuing it!

Let's see if it gets any feedback from media maintainers.

-- 
With best wishes
Dmitry
