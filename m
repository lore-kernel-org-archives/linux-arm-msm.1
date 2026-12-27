Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340473;
	b=FiNOMQr/jLR3cG0aolXFzaXuGzb6bO8Y3oB3vJoRv4WCWN8IKuz2QY7hZK6vIbooOdHq
	 UdidjPgdv0k7h7NdgTiAqoI2yaSlXJ6NmET5cB/e9+osova/CcbaGWUn1QzrTsyZRseLg
	 3G5nB06oM1F3SJJ9fsGTc9wENXw2U1J5y96kwgXdmBORScU7osS13T0eLucjECvE2FDOV
	 +/gm0zRh0reY5O7wSueGC17lP6FVUbYxCufTJk82VPdIQFXsXkztnuoFDYiyyFzL/HekZ
	 JOVTB+rymhaafFQb+DEM9m6dYtQTQ4m0IBbBxqtC7bqsU9PyXfK9ezSdiCBLru8VV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340473;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
	b=x5nqmxTnpEkxFjGw8z+0NtPUOSlm+xbBDNLk9WFjCegFr9SF/EsGLK9s+OaG4WMg2wBr
	 xqBjYtjxRs34ZD1OoG/csU7v9MO4sGCbxRX7TFq64+nLTIkA3KvkRzk8/ObTOySBy8J5U
	 gF0KUlFnlJzoBlJaXRIm0XxzN/+0wkW+qxCLf7O6lpqZwDLy+X1syeD0kcRhXhGIC2kun
	 y79t6y74DsamOmH/tNsZZajxxQPHXhgjm6Wt8UotVrp7B14OpXZTieR2Y+Zcr1emILyq3
	 Zj8Wgy3WyX6z4y/rQ6C7gO+qX28V1JMn/jNYNb9MBF40TjqxJ7uNehFAn2okPhg+AxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj+1lGWI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfX4URVN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93046606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93046606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj+1lGWI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfX4URVN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0l0gn857886
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4T1AnGbjSDHNDSAqd3vDzuJQ
	n7nkg7JlUwHz0/WZabo=; b=Fj+1lGWIDyGNE9Dzbp3dHNXizWdMksK4a0ZJMQak
	3C5UrAyUc+vhJVU3PFgFsE5ST0rcCky0W9SFPjioJRAGz2ouFjAso/h9VEtU30au
	r9MrXdPfoRjcLJ7cQQ9ucrdlbp3FbgeZmhWXSIOpZcZbHw8cZoAcQkv+o4XgDHzM
	XoTD5el8GubJpCFLXaTJJ/Fz23H4OuhCdX5S4BeDfA58ZHZdq6UMfOULugB92OG+
	h4KgFx8A9wC09tBNYndDRo/xKUS2bMdyz5IYXo8/ZYVoFl4guysHuXSZ/CnGIIxP
	3+wRvjThYFkBUE+F3QRkhGt/lVRsYm1NNUHgfVXkudTYRw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjsn8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:01:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-952cd9b0194so916106885a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798340470; x=1798945270; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
        b=IfX4URVNYt4LKPJjibjdN6/KgEz/ciB6n/cqLU7jx0KnU5VprSxcU2mMfKzqVq0Cfb
         3nFR/drn46TJquRTe57Ulgrs8/6BoAOHUEtBVPUJqYM2oGWP3299P5XHB2gkAgg9Lkqi
         c6Mo6fJI8GtNAs6UKz969Ow5yCN6QmlLxn2+aeTkbX0+K0D10tF1TpK7tNTPV2kaK9rM
         FtfcQewpKkzBGMQvQ+CcE3H6vnU0tO38xKX9a/eLfy+091Es0tYPzwoI0wZfz1QMXB9Z
         Rn/X+Ws7JufuX6U/JLj66K5k0Kr4VwhB/plRdfcWQHvr2qOMfNsG+itcSrc9BKKf3Qw1
         mHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340470; x=1798945270;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
        b=2nDxkGil/u+4wd4vVGOWYAgV/8yR1/c87qf+nABJVVc9N1w1nNjHBZQedYMi8rVTYI
         8PzswFpJzTxbAouYO6scJL+n+Ffaj1BNvL7MJJ7y5WwDOLg9PiuxBi7qNddCPVrlZQDS
         JGSp6aGsipY+Fjv0Tbbh+XWkHsDBYOiAB7eTvWfl5eg9jIi28Hs38bRsxBXYzJWn/Cmj
         IjDHVn4ECySt95fydXfeefnhYG4eGS8GiuuKSzfCjVYatoFOWM//M+rm5kwnk6e7ytIO
         jB1pFwwo82ecOqQF9BjueYE62Aj36cTW6XBVN+K8EamcW3pkHNwuO4SXfjlvQcmpiNVI
         wezA==
X-Forwarded-Encrypted: i=1; AL+hErEQpyZXG44OAIUx8UZGQRy53553WTruADmaXHcRrDcJOk3vQoJ/lrkxpnfpNTQGmnSzz/KA8NrqzEGvktwr@vger.kernel.org
X-Gm-Message-State: AB4q+uGFpE6qZ90jz9FaD1MvSw9pwo4hKUWWg66KdjU7CjEqO13SA/ms
	w4Zhglbbm+NLSAZi+K8PtTf/8NSdeOoL+06NekiEH+wAmZJuF25r4RqNuOXUcX8ySFIuTc6QvN9
	m8dMwhkOUIGe0zeI/xL4JPrEMBv3teLT6vnh8xU3HmNS0vs15MTYY/3u8fEogK5cLgzcj
X-Gm-Gg: AZFdTZe3x4KUUUrnZciDubSE1i8voYz4K9K2qt0h28qnPaODOQw/SREJINe4pThA7Eg
	FajdR++GxWfGZjeasrpUiYkPPCw3CcErFyp4wX2lU/AK8zOUpQsEnCc1MC0SfyfAZjnYjlyz+qC
	NxDgm1X7xejDIHF/joL+lM45/7MNoW21Rtj6NcSlxBmjCvmbhjXqLiF/WyltTTRDVl2HLfaTafk
	Ffzyx5f2pYLph8EHrXUB/tXiAdHrAanBm8ZJi0m9TejKfIGlVNNME2e75Lb/oUbXpdly2b2UoDD
	54kdSILGnmehkNcaiNtNJqBGYzhQ8mMtz0gKZarlZDudY/5EhPSzIaH1oQJKiWDklNwI2UiOHEh
	vQc7/2Mzmox8ft1AQa+hodzYzEAt7DYXRNZ/uxXT4LIx2HgSG1B/DRWuTQF4gLjpVnhwJ8fpb9w
	/cbBrEwJtMPGXo1nh1Z8lcJf1Rii/0jZoWJaec2sLkYH4dlBg/EtAbTg8rYpEloCBjer19Xn7t
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr2947377985a.78.1798340470549;
        Sat, 26 Dec 2026 19:01:10 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr2947373985a.78.1798340470121;
        Sat, 26 Dec 2026 19:01:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c751f9838fsm11795651fa.19.2026.12.26.19.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:01:08 -0800 (PST)
Date: Sun, 27 Dec 2026 05:01:06 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Dzmitry Sankouski <dsankouski@gmail.com>,
        Taniya Das <quic_tdas@quicinc.com>,
        Mike Turquette <mturquette@linaro.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Boyd <sboyd@codeaurora.org>
Subject: Re: [PATCH 1/5] clk: qcom: clk-rcg2: fix clk_rcg2_calc_mnd()
 producing wrong M/N/pre_div
Message-ID: <rove3scpgpw7s7idmxh5uxqgnciahwb6p4j7befdgaz5xxiub4@2dszele6lfw4>
References: <20260406-clk-qcom-gpclk-fixes-v1-0-7a14fe64552d@radxa.com>
 <20260406-clk-qcom-gpclk-fixes-v1-1-7a14fe64552d@radxa.com>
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
In-Reply-To: <20260406-clk-qcom-gpclk-fixes-v1-1-7a14fe64552d@radxa.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX7kxQTohPU8Nt
 RIw/GucTDrseEqz6xLi1haxDx9GHuPu0xMzsuMRQwTZKiYdJJO6EVs2EwltXs+cefkrxf6b1GA6
 pCiCHAw9T9OTEINGvYLP1JOUO520WwQ=
X-Proofpoint-ORIG-GUID: nHWMX2hYqhKlmkLkeqaFLGobINdyEzGr
X-Proofpoint-GUID: nHWMX2hYqhKlmkLkeqaFLGobINdyEzGr
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b307f77 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=ksxQWNrZAAAA:8
 a=EUspDBNiAAAA:8 a=hSOxjqH0L_6GAIPPKTYA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX0Jge9PI/RaJB
 NjtE5JBx3BH6ueRVFQBvg6mWHy7k9eH40iJysco72aQtWDJ035/G2YszlVBNlOqKcIdkhfM4Q92
 fJjImYefNA9ze7Af3oQbUAFDXazDKUT3wdoDC8LsBsVvN2n3yM5nZtLMXuvKdhuH1qI4d0BaJq7
 0h3wzoOKbDdxIv1S4kyGYOBwyzhIcVB2dpiM2W8eFXrXWSeQ0vHFxHB1pnD0oR5ZDD/9854e/zu
 Bti3ee/eit/wLgGTIQS2KbRTQCXJNJObhaVK/6vfvuUTBLA3b4lCvjWTN3uUfOuNT82iDHwuS5k
 OsFVFevY1xkVyAsHodQ9Wc+8MVT01uNjEgVqiooydsBjhxH5ksfDRtJWOGzntCoaAlU5l5MpyX2
 CjRBjmS3aYvLniyNgW7iISX+iI3Qfy5Qwe8Yj72oGqS3xxN3fPra4gRdGzRF0ZX4YHM1Cgsn0AR
 Q+CMYkjU0n26HaZdMOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270011

On Mon, Apr 06, 2026 at 11:54:33PM +0800, Xilin Wu wrote:
> Fix three related bugs in clk_rcg2_calc_mnd() that cause the GP clock
> MND divider to produce incorrect frequencies and duty cycles:
> 
> 1) n_max and n_candidate are declared as u16 but can hold values
>    exceeding 65535 during computation. When mnd_width is 16 and
>    mnd_max is 65535, even m=1 gives n_max=65536 which overflows u16
>    to 0, making "n_candidate < n_max" always false. Similarly
>    n_candidate overflows on intermediate products (e.g., 15360 * 5 =
>    76800 wraps to 11264), causing the wrong value to be accepted as n.
> 
>    Fix by changing both n_max and n_candidate from u16 to u32.
> 
> 2) n_max is computed as (m + mnd_max), which only accounts for the N
>    register constraint (n - m must fit in mnd_width bits). However,
>    the D register shares the same mnd_width bits but must store values
>    up to 2*n for duty cycle control. When n > mnd_max/2, the D
>    register cannot represent high duty cycles, silently clamping the
>    maximum achievable duty cycle (e.g. to 85% instead of 99%).
> 
>    Fix by computing n_max as (mnd_max + 1) / 2, ensuring 2*n always
>    fits within the D register's bit width.
> 
> 3) When no pre-division is needed (pre_div stays at its initial value
>    of 1), "pre_div > 1 ? pre_div : 0" sets f->pre_div to 0. The
>    subsequent convert_to_reg_val() computes (0 * 2 - 1) which
>    underflows the u8 pre_div field to 255, programming a 128x
>    pre-divider into hardware.
> 
>    Fix by assigning pre_div unconditionally. Since pre_div is
>    initialized to 1 and only multiplied, it is always >= 1. A value
>    of 1 correctly converts to register value 1 via
>    convert_to_reg_val(), which means no pre-division in calc_rate().
> 
> Example with parent=19.2 MHz XO, requesting 25 kHz:
> 
>   Before: m=1, n=48,  pre_div=15 -> 26666 Hz  (6.7% error)
>   After:  m=1, n=768, pre_div=1  -> 25000 Hz  (exact)
> 
> Fixes: 898b72fa44f5 ("clk: qcom: gcc-sdm845: Add general purpose clock ops")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  drivers/clk/qcom/clk-rcg2.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Bjorn, would it be possible to pick it up for the -fixes?


-- 
With best wishes
Dmitry
