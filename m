Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334898;
	b=v8E1dQrX5mbW7F4l7hHwdq5ksijtSwx6UF02xkQcKXsM9NKbUzVWycQNF41TBl0MU/Zz
	 1gMmn4xS9b4AUNRsS525ZgBaTsUETkSl4RRGMscLsHhnCz9mGnUEgv3cUsWSl1wY4UYuT
	 TxWJmSa2jVyvEA7cqQEidqxrpAwuH0DHN+c9hDtIGDwIq20O0WjnWesG0m566/scGgHch
	 q8+U7zsOm0WBUaI7gZ6U9WcJZhL3PMRmZ7C7DpZpcfC1iEMEBpoj0CpsAYUukHwThAyC2
	 Q6RCH5Mu1AB5mlnTCRB0sAh8y5q7p8cFpMbwlURbAkIL9Otjj+NaHYPmm6CkRYpkk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
	b=1WtRhZ8vck2+xFcZf2Zwa5aOdvGO8HGg5EHDhIPbKnl4nSoLW6i6MT3ZRFrr1k0nSX7q
	 PGMUr5kyEc1Dj9MF+tMhd04jhrhy4TGRoUMVYi+9RXVOX6Gr9D1kNGfK/FwS1w3P8CF1b
	 S+lp+mdmWsFpmAJk17kDFmvHNxPgxr9R1fSMlYK6HUuRELeWl9qCnMrO6kpO0ALEC694e
	 w5wV9ajFku4a/OVRMMt8h1y5Sx3680dDtiO9P2ojkhsowzOXkoYBz+b3Q/DEiYHy7YaNJ
	 a6ue6k1lWQi4YojBltP0SHWYAV9LOPTPIkeC7CZGys+OGOMMMYsF16qQ9S5JtrS+3NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWYTwUC2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=itE7Bzt1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB269606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB269606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWYTwUC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=itE7Bzt1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBamFR1749250
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YUYjllV9r2PSoIL+k/vHjWe0
	k6WH/dszHAVwx/M9Nrw=; b=FWYTwUC28r2YbyOZr6Qc/0xhAnfHwtMdJs8pXU6f
	Yunkn9yCdCxHFuijYfNiv8EallTzDoYzx+dYN2CEh3I1pNYxafvhp70lYSCmG7zH
	nve6gi07/m2/H9htTIUb3TqdWm2YMXB4zDXeQ5pH5MLCdfLJDLCfOrdpZEDx/CAc
	wgH+z/v/c2L5a+RPWULDf9GfnCRwqftzMVM/2OZcTWmjORitWkif5fWTy++th4zY
	PZBRcRZ/2J8EmFSX8Wns0Qj5y+HC0GwzcTzllUgDlZoiENfbyCZhgs8BHWTNkTNX
	NyNBDYzgQnbqMsUUSxBTZp7u/gLp7A8Qf6Mn7Vs3Whlt6w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1abm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea074cb4fso7740341cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334896; x=1797939696; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
        b=itE7Bzt1h0g2nQmI209XNor38Gw8nMvrw7AqhK3WdGo8vBWwVANkaA6KzYoKu+fkmL
         9j+mZeq0aZJjVxBS4X7nLHqVkdw2Wd1tOYfwI+9s2GdpZa2jcm9s4exmn78XpYuUFuJ8
         7Ud0413VnjKKDmaexSlKDjWsLS+edYRj8YE9LBx2EbIY2JHjR7Nqnq2zZJnp+pXdQHDP
         lgDk7k6GriXl6fS4t2Sz5fl+SbkEGZOWNYKn81HGJK+oD/WSFqm7wO9gJMICP9MVkpGp
         LkwwKq4Es+m7yZ82NN5++RGA+P2ZfBWRVv+QBLLU1vKZCOjEnskLfoOF2DLIoL5g/jgX
         WOIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334896; x=1797939696;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
        b=HNp5abRhmh3YRiABIXfP6lBaTIRNk0fAyW56ULcP9EYFSaJSdH91zdE5JKTNOiRPT3
         YIAWX97HMYFQZ8c6CYuaLWFwnfkCdQeo+jnVF0dRv05ZFucE8bJiXLdT5nPILdM0D7M8
         fKOT7Sb18ioCZ8p57trEOsdYNnbJ4kFn7Gzqu9/CYdGuuP/IO++qURPc/Unpmw8eU5uH
         YVBy00H3Wo907hFAarTeQGirMKJfsVee+w3qvdsImwaCCRfHrYWXlk9Kbh+8R/ypsLoa
         iBJiZEqA/6X7+xz+kuTAPyNW8uHzKudyYBpD5Ie6HJKY1Abs0xQlX9lpcM+AnKTdHP77
         Y9sw==
X-Forwarded-Encrypted: i=1; AL+hErG4A8UtaqOj7w9kkfqHToSA2Ny7RZx/wvdx7ghkaBh0MdNkfp+71ao5MHeLYi8UZ3tTswEmUD2OtDc841A4@vger.kernel.org
X-Gm-Message-State: AB4q+uGAtsuDRyWdd0iWqWfrVEZP5Pkau9DaWeCg6/T3x0E6yTl9ghvb
	5fGI5U5UZmXr5wjqGhk/zovxGTdNtAkWMe8q1eScRg2bWUqS8kk6PqBrtsq/wnrK0TrlU59RXxA
	BKjUEVeAKX93S/pyHMj+KmFdaXbeXA762pib2GvY0LWUrczgsBiu8xD0n2Uody3QaPLPt
X-Gm-Gg: AZFdTZdUpTjZU15z28RA8qWakcX5YnavjjrIxoaKSpGG5nuAf9KFN9YL9C47hG+tgJ1
	aLau89yIbVzq+dkz3gw98GtKS6c0OoZQaYXFHod4C0QSerrV+CaLMSPlx4tu3E7GqyzOrFHfNYg
	2up45+R1oj/bGCUo1f2p65uwJ995uI9aJa3QsfYZSY70JHdQieRCrK2E2XcELbaA3Y/N/IikoJF
	4oiM4G0sYe8JqP9i49ddormzoJErvhTdskzWIe6cBLxFP4inCRDbRtQCqq1rkzexfvHnyvGWMmY
	IgM0jgONtJqlHaUiCBNWXMeaH8KB/iqtJwDJ8L/U96aVjQ4SnfQj3R3+UsPEfBMepe3iAx7nE8t
	1yCmWaeDd14PI6Co8ihp9ZaSAPvcSsC5/tHwsFFPCiskZl33GRpkpq95yTC/rPFQFfU/CA8or
X-Received: by 2002:a05:622a:581a:b0:560:3107:417f with SMTP id d75a77b69052e-56031074de8mr25859511cf.16.1797334895905;
        Tue, 15 Dec 2026 03:41:35 -0800 (PST)
X-Received: by 2002:a05:622a:581a:b0:560:3107:417f with SMTP id d75a77b69052e-56031074de8mr25859051cf.16.1797334895216;
        Tue, 15 Dec 2026 03:41:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm40651655e9.7.2026.12.15.03.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:41:34 -0800 (PST)
Date: Tue, 15 Dec 2026 13:41:32 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
Message-ID: <x2ru3fwl7vodigpt6eyprr2rp6mil5fqz74ymlxlxcr5tqyspu@jigjget2rj5h>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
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
In-Reply-To: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX1KAYabLswRt4
 Z3ckekYKar/x7OgUeTYrDKE41yFucCELcagVDrTEhX0RCXfF4W2p1UZRtpK+FNQLFpHcpMCkOg9
 WenCylkNtPcPPmgx9cI1db69QSaxzRQ=
X-Proofpoint-GUID: AHHU4r37b2wI1evNInkh89y_idG25ekJ
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b212770 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=9vDqW820VKp5GmDB8EMA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX6KPuoYnviyoV
 QeVwIjQKo2pL6gyI/rFEYp+F4kYem4hYJnfb/Nk2995x1qRpnrKW8rg9OnpCx/r7vgeCLlKF/HD
 TYgh/BETTteHLnDtsLht3N/HgIlMkATEH2Enn5b1qK6dc6rbzienD5s6mpSEs3hcURdYULbKQ+o
 2w/mMH/KMAQEzBkG4V0yKnQvlzmzpAR0aSloRNyH4t7A8wFOFg0PFi7XQU18ohFPtio3tvW8AnQ
 EuQAg+iUv5eZBrqk7Xdu3RvXgT2wVqsV43SvxZ+M2jJeFl5q0tO0vDYVyjVYYtFKh8FN+YD45O2
 P2oOv1DFYhuNQFvS2Lc8rs9ao/7BgsTDadynpdfFhwSCvUBAHSE9/GKwmHeLcsPO99Uthzr/6s4
 KgL89V7AEi5HFkpC9KS8DHsuZXvhXlEBmUsu0wpLWGCBpCRbIXuPuHrTZx+DzoCYB6F30yv+3jD
 6PESLeZILQgBaFdZlqQ==
X-Proofpoint-ORIG-GUID: AHHU4r37b2wI1evNInkh89y_idG25ekJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046

On 26-12-14 20:07:22, Akhil P Oommen wrote:
> Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
> settings differ. Replace the inherited table with a Mahua GPU OPP
> table to fix both.
> 
> Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
