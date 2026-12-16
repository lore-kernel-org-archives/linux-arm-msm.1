Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424170;
	b=A4kssKFpWirka/+oTvGT6+uDOq4VyoFi1C1ljIOZqbMtoX4s8+yysMvTmpn5ZpoTZTy2
	 AmUYDb7nUeWsARZ+yhEaP/a+hs3u+LWq416rNtG3W66+r9jqZN1UmP9N2alW2IK9ofQg8
	 qSqEXAVV8h4fBq3xHa14O0XWwe9mHzvPDhNc86M9Dlv9Jpx2SnoDDCizRTP9xXO490+LP
	 GIcOdCOwyCJTkM+FyT+HiQ1Icz7vqJRzUG24ogI5ej9HzjcivXY6eOUNZQPIJMRuIRp4m
	 1loYrDqnTsbpIxflAsJYRsIl05Lv1cVmwsKueNw9ij0I0HRsWNfkdMoDYSvGXG+qlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
	b=hwXo8ystGyqfMfguwi7Ih/zz/bF4Sf8ff0qUtxIS3qajRGXBy/4g3Qus4u2YVp9wGqv8
	 c+yIuM0HJuGKa2ZmGoiUnyfzdeQXokCw89+/6aJckR79OBV1H4oXqRDtyZ/xo1xh9HJWW
	 BNt0AYajClSBPXVmR9Z51oeTRPf5yDPeeSXxKQQsEzZxnmEjAjdnDjhOb0nFyv7XDgzF4
	 4zlskQ80yT6JcgRz0CyRDf2Z0cP8cI65p3knU19swCRL6s/+jmuYVMvuPwWZWEylyYoQK
	 oof6ATMo/SeM01+QjTu8xqL0wmFQdKbS5R7pVF+J33CYPhnRYl1u8n0zCde08OhV5OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGUAPKXL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G33YV9uu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBDC606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBDC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGUAPKXL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G33YV9uu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6oo2935476
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=g+XhQCzl2opQq8PXqfHVqQE9
	VdZsv0b1qoCCYXdbhyE=; b=WGUAPKXLQY+sqUnGauVO+Wee1GCXcA7xGsYnb/jk
	HJMlJGKyjHaIFtcVISJv/rg2nnIP80vklMY0VNLpmuBqllkGnqxq7d/Dhpyc6RcA
	CSWuppWvaJD3uF2i7TXlQyEqQLTzQJz6b5DhdA7lGu4OFKa9K7Dv4LWmWUHCPiPU
	GXB94j91hcCtDRnpel3xSetljEFvq1ZEm+yaRYN7MZTlz//gzd64sdZCmlpa5AV8
	G30wTRwxW7taRYELv4vPwY5q43OK4m/erhEAVjaFZIx5Ic1covDMJ+hq4Vtn/prN
	unHWqM5Fr/vEUwc7H1103I6gvVFteeDb/fcny5J/Zmqu8g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46guu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:28 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so46153261cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424168; x=1798028968; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
        b=G33YV9uuYw8r4QK7VuN7uGKMz9fZsMkUQIb6AhegZf9iuwr0vvNB8kt3CE8ty/1QBn
         VC0Tw3mGpRr8t8Rsyg8TYMc+et4KfOS5rr67VRkFTUxWYHbyxs0FL/jgixVPgbHn087a
         L6j5MlUL7oqvbsCsVyJf4hdG0ugF5m217vOz16CSE2ak3r2dygmW2gQxseCzR6/V0P62
         dodmzdDlewcq5Y81uoyTg4ZFkSavOwLSgmaqdaf5xokMik5qdk+w53GNryQnIFhSWlOj
         WO0p/UyvXnp3nG9I6hLtZN/ddmXU+9ucTNgU/JLq0nw/309U2Uw/d9gwytQSQKnXQnqp
         iD+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424168; x=1798028968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
        b=eXeNgP73nPMU5duPhyru8pTNsuLYLNfGBAp2U0xPPL2si+r9I5Y73uAE+KspA4BUzZ
         WZYnNzo+6cNZk3LmcrGYyz093f5/kqU0Nrg3XhbPxrpampL9TTQTvJrne3VIl2SuEOUQ
         dy7mTGKtk1XROBsJm66IU1aBzhYbbvJjaObNAWJ7yyRK0Rx3sEfZyES2poQeRutgAKg0
         eQzLZqD7j1vREJBwIu60gbzJD8EEAXtY5MSx+0u5wqeM8CxXrBoo8TlixlhLp0K0FZ+1
         suH1D7Jbd2hX27hdpN7PAcJ2kEu3v2stMdKcWm+X8gpRCJnBtPxSxu60VgmsVRvYa5Qp
         QXqQ==
X-Forwarded-Encrypted: i=1; AL+hErEOXwaulS9lSABKeZ8aKDZL/HPBgSWDyWaXOTsIfWk4wmVsE2hufjqVnn262fOD893rnVj29qqGrCX9xJ0Y@vger.kernel.org
X-Gm-Message-State: AB4q+uFARMcqquPRR4tPwORFkYbNwbfx8+rUs6dwkhOTUJaVX3FNkDDI
	7byZFep6Okdzi+/P2gsh1UGWCsEGgaWcgz06w39e9wEcZ3hAae7is/xMX52SAirlqbGQEJ4VzvR
	YhWbLV/0MxEVdyoyW9gYj+yL+/SXFMDGzs8eVET4Ccf8Xin33hiJe027XE+amVzelKMNOfF1Yjo
	v9
X-Gm-Gg: AZFdTZfSTJO/Kc88rvoV3WfGtygd2eaK6QBobmq19BrCd4dEVOLU4kz21nnYJE06DqC
	zuwXHG1mBMp3fgvegtGEB1QHA72UalsDg9mhkfHI6AUiVH+mvRRolRWhWsiVqz/78AnbZBwOyzx
	hgWbQhmqGNHjUq2az3pNrzRBu6p2ivwX/pLv/zYtcT9OmeIRabFcVYC/f9u2DSWDnCQ+uh5dfgz
	UMQZ9hIUExn9K6b+hsy5rKHy9xehILX+pbFDfG+Vjd6rVnYz7cmQF91Bl0w1l5tL8tW8ZGEAWGE
	pgl/YYtuNYIuG3gNFjHYFfBIdGwAada61VWIx7wCgtURo8AqOGhUvC9V1Tu/TDaUIZ9UdEhkWtP
	n8tRmB75rD9giiZ8AosRNxggUhgovD06dG6ejIIar0XcDK2fk/Z5dvTXjWBTd60WCgUvnemhJC3
	M3jVAfhvDqlMNln+ybaK/AhnigbDpKjkxfOhcjBNvSOp+QDSAgj82DhZH/h8qeSGNKq5C5D9go
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id d75a77b69052e-5603dda8d74mr41147931cf.29.1797424167683;
        Wed, 16 Dec 2026 04:29:27 -0800 (PST)
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id d75a77b69052e-5603dda8d74mr41147611cf.29.1797424167277;
        Wed, 16 Dec 2026 04:29:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df37627bsm6113941fa.40.2026.12.16.04.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:29:26 -0800 (PST)
Date: Wed, 16 Dec 2026 14:29:24 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: misc: qcom,fastrpc: add iommu-ranges
 support for context bank
Message-ID: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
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
In-Reply-To: <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b228428 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=GMoaFNFQSz3BR7jWtz4A:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: dJpXnj307k9O-yLjkdzzUQKUzL0l9gBV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXzdPc0++LsFon
 Fcxlq4VrcBP5sstdRq3jj3M/98t8Lhrlf3xPuPPt7rQY8HpHFR46vrRlKS6hmWqYnAAHE/P10HT
 S8WfO+VtmorUQC/zVU1bS2aLiaknY8g=
X-Proofpoint-ORIG-GUID: dJpXnj307k9O-yLjkdzzUQKUzL0l9gBV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2VJV9tXyHR83
 sg+bQRkgnqECdnKqhYUoeyaNpxMG8Vrqt1zXHIK9zNlf1EEhBJ0ARflq4WdpLRvuT/mLJiGLwj/
 DJ2Zh4JTs9DGR5k11uN2HXgy1k4wiZHKh6uMJFRpe/KnhpTlpB0zI0/tkEztUNRA+vFbWqHOY5m
 9QFjACiLtwwwn2ehBRaz5iCnvRpGknQOVCk+NzMPUAADmw2O4T00YdQFcU4wVqexHafrQb7Msns
 ng/VfJD4Z1ntFbJliPoRG1H9ls9oBmVv8y1c2FQC4CHoeY2DNkwMgxIAD5wThAfJ9bG7EwtW1Yo
 OpcrIgvL37I4AawBh/dgCYfVb58xy//MaJdfFh+9NwQb49jLsyTmt2Aiio7DImCoZNZGeetwwkI
 blQMap1GbmvXaPTOO7fkZtJoBL1g9qySxCIgNq6SDr2pIZsVFGxsuBuXZ/2Z4inOYw/YdnhUCKQ
 ovHGxll+5CdP813L10Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160049

On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> The driver uses the presence of iommu-ranges on a context bank node to
> identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> the IOVA ranges the IOMMU allocator may use for that device; any range
> not listed is left unused.
> 
> Add iommu-ranges to the compute-cb subnode properties so the DT
> validator accepts it on context bank nodes.
> 
> Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> allow platforms that require 64-bit values in iommu-ranges to pass
> binding validation.
> 
> Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> index e945c8ba75e3..f4ca9a767255 100644
> --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> @@ -73,10 +73,10 @@ properties:
>      $ref: /schemas/types.yaml#/definitions/uint32-array
>  
>    "#address-cells":
> -    const: 1
> +    enum: [1, 2]

What do the '2' address cells mean here? The context bank nodes are not
directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
matter anything here.

>  
>    "#size-cells":
> -    const: 0
> +    enum: [0, 2]
>  
>  patternProperties:
>    "(compute-)?cb@[0-9]*$":
> @@ -98,6 +98,8 @@ patternProperties:
>          minItems: 1
>          maxItems: 10
>  
> +      iommu-ranges: true
> +
>        qcom,nsessions:
>          $ref: /schemas/types.yaml#/definitions/uint32
>          default: 1
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
