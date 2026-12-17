Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505256;
	b=CEmQCwdFQezpZlyxumOYpb7chM6SJXayZgUifF8i2xaui3WPULhFFNfaWVM2o+3er48K
	 psd3DgLh4AHp3/2IeAJa4GniN/VlmfJqMFyKk5Inox3OrDnwci17I5+NIiLrWy9VZOl/7
	 iRBuNmYqu/YrqB8CCkG9IqJW5Zj8+k//oidaf6xZ3MLV//1S398+FHacovYCe9DuZvUGp
	 KRaJAaBEQnq5UteHvYVxrlNX+FBAjioDX7gdhH+nvNHI30/ZnI4JZlCpzv9RokKtWcFcQ
	 fjPYKNRxIrkraWzOjTQqpVXWOuJPw4NjeRpEORVJB50ETTcccFH1eivP9/DYreP/rYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
	b=tyqOREAF9LqKkX2e3TokIZyI+FIcmI2Abl1xRtri+6PeMuhVlCtQafxqPrYYXnX3pyPC
	 Gbes/f2a2hPdKQzrVGMP6y/jxZPWlAlE8VpbdZnwHo0SG0HLCJ/76MhDUy5pI7Z5WL2In
	 sHIvMcYuexz1jlv8aHPIrcHN2Qpwl3+4HcCFMop3e05HPydFbQTooBDePMA2UqpmuyHnR
	 0lVaX5Io5sGlLX6zu0UQFDJCmYU448mwEbjr+VEsJsTuznqve23Y1IZpYzGn9LrCpGcch
	 oZFiG5yqRqghQ6NcxYU+5nN/DKnCssN3vXIUEet+kiLU3pUWH2W8T3ewoL8JQT458yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7M5piP9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0kzsiQG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A988F606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A988F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7M5piP9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0kzsiQG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoIrt3206944
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PvfCCKVkI25sjkHNG5LNdHrM
	P+5Ozgd515yd9ComIGE=; b=l7M5piP9rywxR64I0e6Vx3xe7toynKP3G1xvHnVa
	yQQuAL8MP0ywSH4JzUA66B1wSxFtasEbkoeBe6Azy8T4XGZKp5nQqiCdH86o1PWi
	ZpKOLa/9BdI0fiWEt6R7ULuGXEGwdmXclexQWb1ftOdsk+qEswWEP0uy8djTiDD+
	WjOkXH+2BQXZx+qZzxkNJKOjWX6SVX8TcCheOb+rWBBvJyCCcjObTTuqOS85IjRR
	Yf/NLL1G7bSBw0ncsIw//SDVhyH2C54RM8ZJdk4qphZHPsVX2kL+K0fn14vzEjox
	PeBSBrEE20T2DCC37jiYDb3MCkDbF6OHhyN4qZStH0sB7A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygv27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:00:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so846142a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505254; x=1798110054; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
        b=i0kzsiQGa8avAali6lWwCHOHOClM81zOCck8+excnmAIObKMhTss0DuKwUURKiaF4Q
         5PBNhwof6bSMs6zQvYYzUgu5vKBk6pvjuG7i3xQYNm0RFOlSm2JibnSW2HiNZYKSMWWR
         ActCS3PwQyT9iYc8p5Ays8h1368e3iou9cRDZLMYUKrAwwWD7BRlW0i/V278xIaJe06A
         /0I0tsJ4Nt3pl6m4EPqY9wNXwiC8+hJZV/8/K1xSfNjYKC29TwpzK64eUOZZKd1KKcYT
         8ZVZfjVtGI4ZWSlWnmkWhxc/gK8opZDcLq7JhJ8XWx5YUN1sAQ31HOHdv2VfGn4V2PiO
         MYGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505254; x=1798110054;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
        b=qH0BrYQp5z4nchD14+AzzjNk8qpX8hSaKJ7FGIMqwZOY6LorKQWU0W1g7e29XV3Wc2
         OqKPRUtFPXxaF/4rdgcV5HkYNwVzuWtjdHkf/L3b/Kgv8awPCU5z4O3N+j1zdh5BfDtq
         PFaWf6OqUDpWb5kTfKYAQPI2spBCrbSNKsRpD4rIkwYLeLaToXDOkZZfgK4n+O0HH9ni
         B77z6IZ69FhfbZ+o7D9QUTjaGxCcuaqr3EcOVQx183Wik2ba7cxVU/4kYo2pZgTnLBES
         d5jwgdXiGckVEQL8HFc6e9lE9pZlNSLWr6AC3RwCgKfl2v1b2JG0taH/mc2AmoY7S9b5
         kEdw==
X-Forwarded-Encrypted: i=1; AL+hErH5zgPDYQJcSzuZD+qZcnZ5tpWzAu7xiSWZfMCljVil6PbMI+Hc0ul4W1mWLUdyBGsFjYiUf1jFUJmBM7E/@vger.kernel.org
X-Gm-Message-State: AB4q+uH1zssJy4U1p+X4RSmY8XPmxktfeghOv1CSHyHy7yzoZiO4rhsb
	mls1DkP98LrAkVjKXwBeZivg1x772ag4zetJrw8Uy9CXDOblwDSZM8uYsJAXYKoQQSa0hjD/qS5
	wUfvm+T9sipXN9ZKwlaKbvidPd3VJFo4AMRHetryTItiXMQdPMJuqLGC+pR4gH/QHN1Wa
X-Gm-Gg: AZFdTZeCsY89zRdFNGX/lJoJ6UKgM+VqCiECzpv/uZWwWOcQy+bfl1Jgp/OWFe7ZlOp
	4RV/Yc86/O9l0r1R0xAadP1ZanlxwtP0f+o4VDntLADd1S1wNNrPM+3qbZKJg3u6kxJi3wmpAdM
	ZnPA2TaDGYf5Or8+PaQmy2D8Wsv0wkxKCKjKZqtAqB6ZhG11SIJKyfxW7pWXpvizBWqsk5cUXU8
	Mrw2elRmJGgOyMhX1afWTW1bFhmFdt6KRa+L82TVhVMeZd13fGyUJOGneiGYjKnDeXbifHPOyVz
	6TU7jKgu1uSfJ4wEBZ8gRTf7pnvAbFX3PdYTLFE29r8o5t85njFSxhYDtj+hZCd/6+15WlFmHDb
	KWAazC2sWJFWDcN+eTkImkdV3gPKymWk05z2d8+gNBYr04kU+1b3nfQY8RmH8Hmywyyz4qQDQf7
	CCHsb6icVSgWJ1GZI6xQ==
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b96ff91bbamr1161405a91.35.1797505253568;
        Thu, 17 Dec 2026 03:00:53 -0800 (PST)
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b96ff91bbamr1161370a91.35.1797505252941;
        Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Received: from hu-vkatoch-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm15464055a91.17.2026.12.17.03.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Date: Thu, 17 Dec 2026 16:30:44 +0530
From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Message-ID: <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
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
In-Reply-To: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23c0e6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=CoI22NZCbBiBGQKEAIYA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX65kascc8bZ+O
 H458py6BcrYDMc3Umgy1BVVjP+cMdmpYu2IxlUGO/JX1jH9NrlFxtdmP0yt0n47DLbru7DC9LRU
 VxinxQjN0c5EsOzst/LI/avPpmgOVVs=
X-Proofpoint-ORIG-GUID: ZTsCQSOPvw9n76dhfoJcma3evxbV0STo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX5kE5Qz8gjiNc
 YJO2Dw0TqmNQEi0BGsEl+ixXmRicPxuegAeBUzoZRI9dvS0MYVeZErdJbobSmQ6jnF5Q1d7lI5B
 uCZ4j08YKOUSCCvgcult2+WwBf1XxkMTWChAnyHvwq55B3SAUQVtO4trlxHDq7l4NR91hhaOzS/
 MnrkEgrbK5DIVddIbvo7g6ZcqtNjH0ci9+f2vsm0xIJwLljrRocEfYvYzLRQvzrzqLOeI+j62FH
 HcgkoayJCXPXkz6xeGPDIy5EtsipuQm8DY63eGS9SvBnjpQ7zvqRy33uBv4I7fb0A0s6a3mvJkm
 T1poe4E4LSRPBUCey776GM1sh06uHGMPMK/IqSVG/4JY5QJ3wjPfpWjMvYzZMAP+EuP2WYlVO4o
 dldHhW9oy/OxBO9SSDFIWLHD2zFqN5mAumn0fH9/u3RNY16GaBf6kZbzDtC/lgh8lntjUXeTnrV
 bOVyFavBPim4gVhM2TA==
X-Proofpoint-GUID: ZTsCQSOPvw9n76dhfoJcma3evxbV0STo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > The driver uses the presence of iommu-ranges on a context bank node to
> > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > the IOVA ranges the IOMMU allocator may use for that device; any range
> > not listed is left unused.
> > 
> > Add iommu-ranges to the compute-cb subnode properties so the DT
> > validator accepts it on context bank nodes.
> > 
> > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > allow platforms that require 64-bit values in iommu-ranges to pass
> > binding validation.
> > 
> > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > ---
> >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > index e945c8ba75e3..f4ca9a767255 100644
> > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > @@ -73,10 +73,10 @@ properties:
> >      $ref: /schemas/types.yaml#/definitions/uint32-array
> >  
> >    "#address-cells":
> > -    const: 1
> > +    enum: [1, 2]
> 
> What do the '2' address cells mean here? The context bank nodes are not
> directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> matter anything here.
> 
You're right, they don't mean anything for the context banks; reg is
only the context bank ID.

I bumped the cells only because iommu-ranges is currently defined in
dt-schema as being encoded with the parent's #address-cells 
and #size-cells. The extended window starts at 16 GiB, so it needs two
address cells, and a 1/0 parent has no size cell at all.

Would it be acceptable to fix the core instead: change the iommu-ranges
definition in dt-schema so that its encoding does not depend on the 
parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
If so, I'll post that to devicetree-spec and link it from the
next revision of this series.
> >  
> >    "#size-cells":
> > -    const: 0
> > +    enum: [0, 2]
> >  
> >  patternProperties:
> >    "(compute-)?cb@[0-9]*$":
> > @@ -98,6 +98,8 @@ patternProperties:
> >          minItems: 1
> >          maxItems: 10
> >  
> > +      iommu-ranges: true
> > +
> >        qcom,nsessions:
> >          $ref: /schemas/types.yaml#/definitions/uint32
> >          default: 1
> > 
> > -- 
> > 2.34.1
> > 
> 
> -- 
> With best wishes
> Dmitry
