Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950745;
	b=j4ziTj0rBiCZSF/0RFH+c89G1Q+AqlKByyld49D6CQQNfQ6Ns6zWUU10dmMvWpEfoatG
	 bj2hdS5FHWpy9dDvzBzaRQ6WWu1edQ9q7WndZ+0hlA7Y2aPqe4v7oxf3eBkyv3cflHwoC
	 JYKHo+R0eygegr9FlGVN3nKw6FgBqVOpYBefXKk4eNEGpschNfc1+YxjcISfLF9Xefib1
	 PAFv0LOCv2vdR1fR8O6/Z4yYWLNNe/LnjR2YcMH7mBQ1095t4FavcCZjaLJr5sp2TDrfo
	 VJmWEiduuQpKQCdvb/16zzIUjR0mtWsF1I8dS5OvPoJxTxAaCT0iQPlatu1WJXp8Xtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
	b=CuvKhmCM3KjMkLgJb3AmcJFaPCdH67RoFfwJvYtVWIlmgP7SIZyq7QWiAPekE9A+eocD
	 gemgQBm7nSyaz7nFdQUvECp/YGIXtUDjabV6AErLNoKtYQsYvlCf3ygxdTRvIi9h5zxAa
	 EFlAr9wPCgG6ATmgsCykXgKP9f22O5/phirX6JpjIQSimw0WgqzqPL22oxO6UsCcCsIjg
	 WbP5//+rlWrLIhsxJIdky65qFXeksGWdVRXvU0R4VXv3oUa7xJT03esWYwd6sr/lY2aMe
	 RUlMGfvTIJt3lfUZ1HG2f6BOv8eZTdqxJhbpQICs2eyDp/mkrdzWVtMgUj/0T9JNuYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fvr3cTmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76135606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76135606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fvr3cTmG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELX38465050
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:45:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LtZvMTaAH1w1Yzr94NiTasUX
	AxOp49LWoH0evL8B3fs=; b=dSKajSAkE1yV3ZncSKDw4OSABYyFLQmmoBAitG1v
	yXd2yTMhOD0TepKeDCRZQXSyF/Zw1UVmWJA+5wdU1SOBpgRWT+Eg9dGANm6qXBah
	hFa9nwdSxhTBiorBLLlXtNbq2a/5d+XECeoSaEYELyzpDRYZkz5RQpQnpWuP7S/1
	atcVZg104bOPVceGytga4zQkihyv304n5LqGSWCsT9ZBP6Vr9ZnLaRrtq7BBAvoq
	ufsT8gACd20dcq03j+ekQ1S5EwC5/gnC4Nkw+CzSLfQJgFeH8m+Hg84hW9AwzLvr
	5CBwFd6cCdUM8WrkgiZVsvVZAeb8Jd8+u/rlwAXTthc4Gw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thme7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:45:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so142247885a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797950744; x=1798555544; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=Fvr3cTmG+M+p6eJgSht+YiSbJgldarir01dPQttWHB7eRrckTSKUa1zeYLVpHewu0M
         1X4pm5byXnrdvMMkZ89gIU1g7e7z5d6yh7qAEM7LmvbCLmw2wLw66OX8fqUYMUVs38Ry
         kvMH8Qi76YMDqVnYTjhNyBKGKjq9rVW4ALku3UK2fe7as2BhnNVDVymR0p30XROZ4Osu
         Zzx65KHofbVQs3o5sD9Zhnt/lsh/73NRqnB9vyS726d0KI7EMtmDzPWGBQVdS0CaH+SG
         73SO4AcP1jmW0tqy+9RT0VzCRCvecd50GUrgIRa0vk9QCE8PeeskSrJVdfYo1C+B1+Fm
         ua5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950744; x=1798555544;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=D5UwdeQuvKBt0i17suKOg0EdC/Re3/cWRDAW7I6eSTk1lLyVVNZalq+4JS+esIgWf5
         Bnt4NR8rjcDQJlVXdvjAWZXUyXULkLFWwE9sWuYuzdTD8HrR0pNg/ZvO9m1NDACrH4DG
         JYreI5s3hluvF/ZvK8THVjMzkA5f4H29VRa6YxCcuBWSYCCGhgGGhmjV6buBGDUs083L
         qTb3tSukKy0qnol9cwZiIvE4IhZY3Tq1ntao/quSOR3R4cWaXp+2KteGjMicjZHNGe0/
         +4HbVieoWG7Vo/65YhxGVFuqMcZ/XOJTYn1rXMCyNzgofgiY9FQ6ZsxC9BKBwy+NBYxD
         TB8Q==
X-Forwarded-Encrypted: i=1; AL+hErF7xkaOAi1hfucqqiQe0Z8uwFjm4RHkYYxdIT39e91dzhBt1IB2x+t05Ff93aRp+OzFaVRnOv/pj8UQ8JKN@vger.kernel.org
X-Gm-Message-State: AB4q+uGyvq1MrR6Lv7FvGCTXRgL2LMsXNq/VGazRcbRkZBTBgcOtgbTF
	aYqoxKWmXtz2bXQWGYGGPI/fLvNLkCuXoZr2doXGpDCBsroP63wvlhyrF6onL4uC8tTowX8+Cfv
	4gx4bejgmCMhQfQxJV4XnvDA0/o1w7SG72SmR5FeuNnODNhFxRPl3DMMdtFFccxwROisQ
X-Gm-Gg: AZFdTZe/Niv7t1SP/zZci+XgQKuJFh4Qr4fj26SLlpC6GuSwPRUwRjo6ieeSgFBS7ZJ
	+vBE9Fai4nuMqlTo7g0c4v0OQczWDrhihm2hSxeuAsDsSbvb+skTr7LvETq6s72TegwlKDJ+OpD
	v+BnkVqpJEkVb7e29/2fFSajFW2//9FgRuHvqWsQF52i6cokIJBqGx7Ygk2b0yQlD659NOQkPoz
	FHPAaVSaNUpR00R+Z1Hm4EFwFYO2n51nl9O1pcsFHfTXgyUGmvfk+JU6ehtpheaOu033Y9ujJNr
	qRtgUw22wmH07ndi1y64LTfsOvwi+1oboC45V58mc8DfYFykvdiwkVar/40c64/wUbBklrpSto0
	TZRJeQS2gUpM++YjjDk8r0fP4ay1zgAElD9UhgDD2d027Nn2DHKjuvsJE3drtVaksH9fZdwUqx0
	ZGBJOhD7+xTToxz/ftaJuYXLSQVyxyBQLHqyRm0Fc7MIdw+/vHqKiSLkS5gnHMsJj/9PetMZU2
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424300185a.14.1797950743518;
        Tue, 22 Dec 2026 06:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424291185a.14.1797950742986;
        Tue, 22 Dec 2026 06:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a5b6sm2105501e87.73.2026.12.22.06.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:45:41 -0800 (PST)
Date: Tue, 22 Dec 2026 16:45:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
Message-ID: <jv5lreg3r2t33uw35aneojnid6vuh4hmtwz7hp6ekpyqfm6td4@jvz7oc76zdp2>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX8xSgjmaTMtDz
 +IZdHaj+eb1KHCoUCgL2JwgxE5sKTDE1MhdUlbZ/RUI0i1MVs+JzZQoorJNpG4vQq8jx1u0g+wK
 w1SuuU3nPpc0Be1LSANIAHwkj5OB+80=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX4ULX5Ks4yB3I
 +JiGNOvyGKqf/4gWd+bg3B+XPxAIdpB3BbAHkGvSWYdNF4IY3WKb4Yk9tW0p+P2A+jhxf/Vt8dR
 dmhSdqx3Q63MaX6Tt/WlhJekX3PpBzOD+0PTxI/S7pDPbPLhZOj8OFUYUze5hAxlEiIsKkqgIpv
 1lkuXt7c4a7nl32X1n8OCIiar0ZTbB0SDDgLAdssQp+7ZED3f0sJ/qyGQwFo/nW92F6oey6m6la
 usoXt3kCh9xF4G5ma5USqvbQgKJtxZVhFuxEp9LtTdDFaMlB9m5YxYe0rorDW1/mu0IgBiVa+Sg
 a/ZN9LbCTnZJejLrb2Wz6zQzmVasAuhw/M2533ku9ZCL2w3qEjvVzM1w2bcdjfe+I4pQ2IVpaju
 yx86J+29OnFPfgV43sq+rpYB8cCpTtP8GefLjDGIETOIvejNkvVMe0ca0l98L3RRWbBw5jnMGRI
 cS/rdujj4ajMGq8HDWA==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8d18 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=V7AilBcXzoWRsOkWEVQA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: jsyj4f-x31kyuupsv2fnrm10qjXweBgY
X-Proofpoint-ORIG-GUID: jsyj4f-x31kyuupsv2fnrm10qjXweBgY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220042

On Tue, Dec 22, 2026 at 03:32:17PM +0100, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
