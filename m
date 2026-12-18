Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565333;
	b=4XGl+JsKZDQySxuhhcRi41/N41Blc2kSK+yGZFQ9Q3EcCNR8JwN8JXW7A9uFqLxx1+MM
	 XiddhiMS6/vGyeAJzPFNj8N6dgNT3UoelSImMpaQF/UR7rpCJWIiQ0tsfsajgK1wv1WGL
	 AISGAqYSuRxJxRZny3Qc3onCJzmqy2Jih686EoDh6vRri23vJ0wzYSb4QOyGMyybGLXQz
	 emWFmlxdC/KBeGno69N6lrW4ImWrpk+3FVGgFgPXLOEyWJdiP3Rx7lGCkLe9NIkxpceUJ
	 UMbW9k6hzGWX+2rcGDywll29DNWOgnQviAmQQRyfAU3irpdaU0kYIbRnBEUB4C8bqMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
	b=ueItndtcqxR4hCki4iUv0GaoLo2GZhkfMP45EYIHRr9djKCwIv3TQ+LtlCDb9GxdZJlh
	 YxQBv6wcxGLeZ9eqSyf6AYkvBzqwVW3tgOpxIOGejMKkRMO65Voz/TfIjhqIzI9A1BEm0
	 PUF02rCAjSCltbwWJq6xiNz06905mYooVCE3WXsHxwtwXvKN4Eh2Fqh2wjm0X4/MGe8C7
	 wN1bsgFnFzU1y3cgrNbZe2z08rKTuJTm00t/Wa3l10/Q30RBTMaOelUxuK8DyTORwG+Lw
	 otfyoRm3TbRdT6RbUgsgM8sqfJ3SXQbldlY8vbR9fO4ukr2YNQ2ULyDEXI9MsNnlL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNClisGk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WCtor36Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF3F606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF3F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNClisGk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WCtor36Q
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bmbu4144829
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:42:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EjpPqBwK66amVw+3gspNt9/0
	S/JGdI854u3FZsMFGuo=; b=WNClisGkIH6PuJzW9ua0hZRs5H6UKDuzb4p5uWMQ
	cw9VIlaCnmgO7oTm8ihLJCYEryFBDfaVDDPCagNhJlnamkju4vY0PS+Z6Mgk4rj7
	s5Cx7yDSJMYHieBObkDaeNIW6rRfIZ6rZULqyO2TRdLjlkJNdRHD7Ht3hVOugQbH
	KH997skRUsqkSTzAqc9JMb/jKfFcosDKOZmiIYjDJSfdxuSAE7eXbuxHO2BUfV4Y
	ucK9wxZXg6zOUWFdGPtmUT5PMklhKak2GJTl5cNX7+xBRsaVut87OpTgylUuRkAp
	DHya9RBHQeJk6fIuhkrFoN2EhH/yHAiIQpGHQwLYnCWXng==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h9mda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:42:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so269274785a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797565331; x=1798170131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
        b=WCtor36QQTEh59a6XPxsYfpD5Wmn+/TYwmiRx/HTD2c45CyCwthycwvTzLB8ELrht8
         ZXsHSg1SMOz0nahmGWd3inuKJRcIIIWULlU5P2XqcVrcZf2VrQWF5tm+nLy7HQR+05uz
         2ocuCyg9WYGpKhqIEKaRMi41ryJP8IUjNix71lpBMDWyUNeiVcgiFEDeRivafw7Osu5+
         HkJOn/zlr4i4hq2d/KZ8SRJHWhx6ox//yc/ndGl2/A30WS4l4vSxssaI6mB6WhIaHB9x
         1ArpXKMJ+egfARZVKxfr8SoxpWfCSwzLYDI3/y3xtTc1J3Vl6ARlJXeVkXKH2WERl3KP
         xT8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565331; x=1798170131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EjpPqBwK66amVw+3gspNt9/0S/JGdI854u3FZsMFGuo=;
        b=TRFTJXwuUY/PNI6uVfGIj20wnjfj3vqwSsNjnuImjwgoCKS5VnAGg1vkEsVShafPpH
         K6+v/UzhYslGX1FEQJ53rPIWGsBA80qLIKSjTU+UyROEd/zWmRmEW9i3PHiokmOH/yku
         GsyBWkFn2zKr7E4AxsSTNTvFSfpH2nrW55P6EUBYrkU0UVCHn9FQUDSh1QX6iBm3LCWA
         fmvHXcGN4u8BpzKxY8hBbe3HAs6pecQfsB3+M/vp5RD3cnAjWH7Yb0jPSDjguyYddKRH
         earytluRU50zi2d5IArCoCcleOM9FqHO2gz2br0p0ZmFGvlvkKjFfe9l3pZamtBOGOUg
         oHlg==
X-Forwarded-Encrypted: i=1; AL+hErHiiug7AJ/RegCBkTSlupzakKD8pa2ZNkHnCa3dYQ/ljw7CkuyKa8wIb4bilgzOfYLDoQmhf4weTBLl3YLd@vger.kernel.org
X-Gm-Message-State: AB4q+uH9k33U94QSlVoZZS1+chEzz8Q8+SK7DBIU6+Y/eHGUEgN6s70E
	6AJIE7AyfKPOd0fvwJXvf0wdPzP7hKTcTkSxk8hUajwktD5O3utyt3OCtlMwRg0BLh0TdiL/2XB
	0jMaeec8upDR5UrYT48r+gZp1oUP8IHN+zwxlTEcJTLxAhZAozv0lNaKtlDlSgIVL5Rrx
X-Gm-Gg: AZFdTZe/6JNXSZn9s9IlteadFQqUEdP+qGHNpMeP7VFJEQ/sKpIcfFJ/ySb0dJAhpwK
	HWgkI+GM0s88gA5VJO7zEztuZ29eW3dLyz9K3BDrmL2pzY/SqMEsVIcf10n69/wBB3sWnTE1cEF
	Ss/TQm42yOVl5ssWDh9j/ihGK1Lse9d/C+c5YA1qASx5XU0NAYP+gmL6oi3pEd/FLk+tP425g2h
	G2DNzRFal63lDbkcJY3h7xPs9kv35YQ6XgMxLwwMyPcvwkUBhoRSUJ7e3fS/xdfY9tKhNTRa3nb
	u/S9hsz1MxQvgM4t8gRUzcNeRogGUiC6vh5UPg2PgufPuaem2yjpyITr9btI7305KE9Youb/Slw
	YGI/wfxzyATd0Od0acMaC5Lv0ZTGhECssB2KsIYh9fW5GNq2989ot5gCkRMJes1P35mFBk9veZX
	1QgInwOV02XRkwYJN6J5jZgAgd+E6fmFKZkeYf4r1m7et86lSuTVwSUteDlCcVtkriiBzFNtWT
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr775547585a.81.1797565330680;
        Thu, 17 Dec 2026 19:42:10 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr775542485a.81.1797565330146;
        Thu, 17 Dec 2026 19:42:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5476b6acdsm1888122e87.61.2026.12.17.19.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:42:07 -0800 (PST)
Date: Fri, 18 Dec 2026 05:42:04 +0200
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
Message-ID: <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
 <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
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
In-Reply-To: <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfXysWjrDjV97uL
 FZ7BqFim/MhCxyj5pAyYgvqfv7GPhNEaGs2JfoOnM+BAI6afQfhX+6NR6y50JogIS8sssR5x2CI
 eYrGIxgQPaB7dFgqbyTO9u3maeDe7n2awC3RE9OPjV99S7SOmDPtyTMEu2iDotvX9K/7yv9sap8
 7Y3H3m/CdNnaLfVMPsqswsk4LfKnBOj/wynqL2wujZrI4hAZAs0ovwP85RS2Ws1smX6KH2XlKg3
 lkK2fH4y0Q4DsVokAv4ihjnzk3G0tUW2LL1y6+q66x2O/YCy4L5EMTkoW//hR/YosnxfjCnwp42
 kDbBL/OXhdjH90XX6Qs9kEMWwWgaHZhkIiz5G6tfB9dUCa8jRTTBvcI8JBoAX1FWTh7O5K/Suom
 DZ6y+ZtV/V/pXwcswnHVDCP4RU0t30YTSCbyVnY25zKC7ZBhCHdPjvIYcoQyWoeXpJjAGN4CKnO
 I6/9kK++/ehPdcm+oIw==
X-Proofpoint-ORIG-GUID: eW4g0pV2Mll46VjywmZ8fbIync0is3r-
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24ab93 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=poA-x5fWhN7Hkbmk2BIA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNCBTYWx0ZWRfX29DQ5H+0OmQS
 D5tsYc/2WSyix2lbtIUl7A6RWRdmEhjRh1RSYExr6+bQ2Aiwttb4dzDb7yjMmxfVXQMjzqOQ93R
 zVhKZHUblbFWMd0X8vF9G+cyo24Azjg=
X-Proofpoint-GUID: eW4g0pV2Mll46VjywmZ8fbIync0is3r-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180014

On Thu, Dec 17, 2026 at 04:30:44PM +0530, Vinayak Katoch wrote:
> On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> > On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > > The driver uses the presence of iommu-ranges on a context bank node to
> > > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > > the IOVA ranges the IOMMU allocator may use for that device; any range
> > > not listed is left unused.
> > > 
> > > Add iommu-ranges to the compute-cb subnode properties so the DT
> > > validator accepts it on context bank nodes.
> > > 
> > > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > > allow platforms that require 64-bit values in iommu-ranges to pass
> > > binding validation.
> > > 
> > > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > > ---
> > >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > index e945c8ba75e3..f4ca9a767255 100644
> > > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > @@ -73,10 +73,10 @@ properties:
> > >      $ref: /schemas/types.yaml#/definitions/uint32-array
> > >  
> > >    "#address-cells":
> > > -    const: 1
> > > +    enum: [1, 2]
> > 
> > What do the '2' address cells mean here? The context bank nodes are not
> > directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> > matter anything here.
> > 
> You're right, they don't mean anything for the context banks; reg is
> only the context bank ID.
> 
> I bumped the cells only because iommu-ranges is currently defined in
> dt-schema as being encoded with the parent's #address-cells 
> and #size-cells. The extended window starts at 16 GiB, so it needs two
> address cells, and a 1/0 parent has no size cell at all.
> 
> Would it be acceptable to fix the core instead: change the iommu-ranges
> definition in dt-schema so that its encoding does not depend on the 
> parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
> If so, I'll post that to devicetree-spec and link it from the
> next revision of this series.

I think that's a better approach rather than writing zeroes just because
the tool or the code wants them.

> > >  
> > >    "#size-cells":
> > > -    const: 0
> > > +    enum: [0, 2]
> > >  
> > >  patternProperties:
> > >    "(compute-)?cb@[0-9]*$":
> > > @@ -98,6 +98,8 @@ patternProperties:
> > >          minItems: 1
> > >          maxItems: 10
> > >  
> > > +      iommu-ranges: true
> > > +
> > >        qcom,nsessions:
> > >          $ref: /schemas/types.yaml#/definitions/uint32
> > >          default: 1
> > > 
> > > -- 
> > > 2.34.1
> > > 
> > 
> > -- 
> > With best wishes
> > Dmitry

-- 
With best wishes
Dmitry
