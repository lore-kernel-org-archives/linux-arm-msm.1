Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640182;
	b=c7um+UqcAfxE13ZEBPB+b4/TBqg2hJW+cLxug+0Te1juKwElW0qjkbjBJjBEiz54tkXC
	 kFxY10p0l4BhW9yk/KdcTX+1IigrWX58FG1C8CGm6yjS9io/f9NXP4fJYZJKugfFErrIV
	 vr+ibtV3IHGbWiMCldz4V5YI5leeyqK5Uy5sVgR6iiLR8TfiOnFG7OpFRH/GW5/aQXfTP
	 /TOyFJiHwfgUyDEHT79BCbH2Z9W6t1YcGYoBx7o6+G1Rr84XuloYSt1hwS08QzTqda/Ct
	 nrWgUbbiXsrzlHeul1D/sJe+DSrXipQ20E2+Znh+83epm1zF4SWhVjQUKJ2erGDo9ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
	b=ShtHwtl0/oRHUFs44bwyRlvYMZo06tjlHkvG8vVYCahrUNU5VhkLyZ5rV7DD69f+aM/8
	 oPrtkTfG52KcKe7KF0HqfFCtLdt6JPThjnEuPBx85gIAxGd0JLvRkXS4PwwcWczzyIbYc
	 1wiemhu7Vg3rENo+wizMW6a+kipcnegG0kE0eBnplJCbugCz6RCT1uE5rKFWkT2YKqWGd
	 YvIQRbvFdIEsUCBXYRI1BLmhSnzPUEDFmfdxZE6sqljUDsYb2AIG3Dxrb0GhQrprWyBr+
	 3F+iblxrCrdbwuzy+Swt9ZlmvielCpAXlxtyXha7jmsnep7kL88mANLuNcO0i+bt9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQh66bkZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4vrfr7x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B74F606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B74F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fQh66bkZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4vrfr7x
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ4CA2876567
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=; b=fQh66bkZ1P8oE7EA
	8xvE1q+FE5gj+pXrr1Tg/C4V+LHNHQhDQP0VOjMMzkzH5ESwv6K13arnR9sJnb2x
	H02EzOTMNVjhRqv7SnO6vb3+uq8LE6p/dhH8+ieCxk68KCm6jFJ79rGSkRo+lIDq
	9OeQUxNtl2dvDWCoveydnLm4gtkE4mPUbGUGOMKufjgrrxsDJK9Xu0W3hBgrbWdn
	mRcERvPjAW3729OGvRjXL+diqT/LRTDqntW/go8NS8TPKPcSo1HQedb6c+ueZL+C
	ofEbbz+Uf7ss/3go2IE4+vRj+MjeZJWoRSUL2II1L73Ng7WpAKZPP0RazrWfD4Hn
	R/zxfw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau876c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:43:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so5788041cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640180; x=1797244980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=B4vrfr7xQa/t/hywQlUe3aJXTUjB2htf2hOHf/O/PLmybSjI3YhZc9PXyJeET4wZa/
         OfW4WbupJrGm64XehZlRlT8KGg6V6A+lKjyotw43Ly9LP/YYOiZIwDpNthkBa7p4v0iS
         0/HRD0sCVL2zNNsB64L4C+UcAYGujNYJvDSuaz518659T/icxFq7vzRh9vFy7SekTT8Q
         RzzD5e6lYV3pQkCH+SXCDpp4AOy3IRolZvsjKLkGtbVXFidQUfhalhM+nDDL+mWIqXfG
         GaxYBDbZ1ku0uNRytAFg6F8EthUrE4njHaMh5XY0eXI3N3c8W0kbViEaW8LEP3X6x/4S
         gKxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640180; x=1797244980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3y3H4Z+g1iP6oYt76XTUnkQnj8bbYqoezdEdUFquM=;
        b=o9warRvUKwxF2H/3KAW7E9FHvAeyPz8DVok5pElhzE2dN1i34lrWjnYrBfjRWuZij7
         /ydHOC1QP+By9tzETsz90+tJQ4Hl/bSlA5atX1WgfGNWCAp7Ly7XYseAaNUV2MG4Bity
         qre/aEbzaaIACuShAHFsGmztSrP3t+PGjhLRn6dRuWTTmmr6WyHoR4+/9XWrSDg9Y+W9
         z0Jq7Wf6jLhWukGh285A3j7FvI+Ol0F4gRx9rgNnRVIau93W+EY0SZK2BlAINUWR8pYd
         xhga89W3L5121ltm6wsHu/yJ3U/DRiUxC86s4M4EYmV/iHqZJ8cLGJXpJGktCCD9iiP0
         5agQ==
X-Gm-Message-State: APuU4Z/3OLq9AvW5LaDsxaFvA9FPUNK9eb4XNgGK6Mx7O+8q2TrjCZGA
	tFBzTxcpjselbowGpfG3wB9najVrSzjuJVElIGvL4rYdRvMEtNRh4zONP9v544cruIVcsRiJX51
	BEVL/x+InWiAreE3ajNYjWjb4KOs40B0co0y4+KjFsU3ZlSF5+xqGAJrjZFVAnS7SdF5D
X-Gm-Gg: AZFdTZdiDJPrjTPAm4FIvGto9gyURLrl+3GLuLWikYLp/lrRW0XX8Wq7zrDB+D3ENXz
	oo+aRr6VM9EQnQwRK/C+/hDH9X+bUFtvr2KlDjr0/HOqMys/20ZpFSPGkXAZyCHd5aHMFWmXUB1
	+FbjrZLvYBuIzajfUHUCXX4McUbbEOMDGtgcEsr+uGiQ+BVzPABgfHPH47tfmXT6eMrl6JGHW4b
	K9PCOdXNuZd5GOOBQ5KljdnAaqJr7KFFIXhPU3VNk4EzaRcR8xe00lW03xGimGXyQEk7zCSHYKE
	hp38Nn6CXMIITKRAoq14dsMfkTeOwnCU/6hfMs0OpbQCkxAjBkguM7YCD2ei10OQFzCuUNo9rfh
	oFAZIw4xeH0jtOuf2EaL8PG7yfqN3O7jNiaUMaRiWepCfiNlNoJiLBp+KlGx1DWi5Jrzd6w==
X-Received: by 2002:ac8:1193:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e464b28edmr112724181cf.4.1796640180455;
        Mon, 07 Dec 2026 02:43:00 -0800 (PST)
X-Received: by 2002:ac8:1193:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e464b28edmr112723891cf.4.1796640179947;
        Mon, 07 Dec 2026 02:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.42.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:59 -0800 (PST)
Message-ID: <5942b3ee-3607-42cb-b34e-947f884c147a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:57 +0100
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
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
 camcc
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX5XS8PrAKYs7/
 +RRwDgXH2WFHAcU2PIU60pTN3fGH9iSFIcqYt0QUxoTRcaZ2B03AGCM81HaB1peUzb/lSXi0R70
 TRR3gpcoxxOpbMC2lo7lSqezHhATiEI=
X-Proofpoint-ORIG-GUID: KGXKvntnyQI9Oaqv33I-VeD5veEsi4CG
X-Proofpoint-GUID: KGXKvntnyQI9Oaqv33I-VeD5veEsi4CG
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b168db5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX5FJhIW7hmX9o
 4ikAib5qPNB/YDu52xWDE4K1+27+jpRvAkFx5G/VMJi+b0cHQoVk9v0lFg7ItUYUf/HP+D4hbGf
 hF1yq6dXJQVTlmKHE+XFjTeWVTZ7166CRzfs70XfH9XY9NxpWmfN/JdDYLk7uhd1rNOOtfiSOUT
 31uHHFOgDgecsOY26N2FuojFxl1uHqJWrN399UyKl+Ze2tnxx+M4/S9Sw4tUGraFTlk72b/i0l6
 PpRdLo9rHzHIJnPv17HlIJBg3alXr+666/OHibA8Byenu16Y8VLI3Rpuew0XKx4Ggz57x15nxz0
 0uaQtLpm4S/UmtcWo2rrPdQD/+Z8VTJFZn3AbZwt91Dxp5YuLCw481CVqTSadZ9Cnrn4GxCe2/y
 aCGwR83S6QIqfRMsecXbfYfIZjD4AwHAZEEGVZZKZcWbh7+tX1nyfiSZ7IbanO0h/PyAYMCkT9a
 P/QV60CcB44cdKT4fhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
