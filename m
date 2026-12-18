Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596533;
	b=Fg9K3FxdjidDYBSeFjdPE06Lc2Pm9nZvVbTGkx1Zr8Tp12WoOrhJBntJGkeWAxt9myll
	 YQMoiwiBMvWreKVUW9rzpd5BvXllPE+XJ4MVNKHK6tYdYg3lOlLK1def354zAaj/AtYE5
	 Vd5uGAeqZb+NwVyRAUloLQ0QA0vKJsBV4SOnqLPY4nQLoftbFiWKup4XehxSaGkEmgWCY
	 XJ/+0EqaGcQ6WxMRDI+zcNoXcjcrcuu0XIP7YvKHHiq+kIe4QG7laMKHdHM1C3CxGAUld
	 82i3h7a/FDGTADgQO4QgDA2rlS49/imEfUXWL1EGdAQHSpSES3NwAg1K+Qs51Ys33Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
	b=LDus2RqJi/3qHrWb4JqhOBmybBtR+c4Y6enMLQGpp32rLM3tsHg9/Ui60fmsF7kGDXQm
	 fgwSn35FHbeH+WT7ugQRqMWYJ6QmuJBzujdWuIsRZRSEHk6/BmGgxL9P9+UueKyEz7LWD
	 //mXPaB4jFlw6sNC/BGa+ZlbaYV+Xxa/N1M43RecF0iwdd+DSF4uAQ6Vuk+GYfWbhpZyZ
	 +Vjq1LqfXK4qpKDBj0GXXE2BKhmsrwEH3kq5hKI8FF6rfrH4yCe79muZoWOuQZ/9qdWly
	 B8J6y5sA01l7MdjWmGkKaDot3og3faE74z7b3sOlD07sLiQxkaIOscC3skMSEbPHqjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNtkD+2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kpluU/Po";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87728606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87728606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNtkD+2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kpluU/Po
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1qI3795101
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Gd3jq0cBHnX9lvfMj9D5FI3N
	3j6M+iVhlNMDRrKNU10=; b=NNtkD+2bFBr3rtuPqDDSru3QR7cfUzRkvZiFtsLU
	/tFlCGT7MxQ9dKAJH3bCYbsNMIJIFzO3z8nObG28Vq6B9O7oZispHYUY7CQEv8BS
	XQZROh7UXGiphsSkcFVwu+p0HfEFfV/eEBxo2ABUgdlsx64kPLK7aec6Yt4S5CXk
	N+bHHP+ZV8224HUiUzbQQ3LIulS2ZNkYk1UgTs+CUs0mPwFqToJu31ov5YQVNoCQ
	z3E7bmcX7wzeGAbKJ33nrgP0uFtJeW85ZryztGt+Hhzemrh5aT5p3C6u1F2kuLCA
	QqzxI7QD4rwjF7qmluf6Q62+Hc9IJ2m3kdAGkreSt+lfkg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm31476m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2714204a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596530; x=1798201330; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
        b=kpluU/Po1m8Afael9+Wm3mpomnF+fXmwUTQGx2dFEBCSPyiAJWE5EP+AS1uOUtVgry
         4TQgB9SHEC5gsjjEDuHrzEHWYtjdzOrZfkjQLQn6H5H0l5uQlHyjAwsD8B56rGF0hJ/W
         b/6c2+DqVJFIvxEV99v6mepRL9/Uj/GJdsANhxUQ7jMKUkU8yo91DqaAcfNqg1YIxI53
         RJUk1BU5w6XB2nS7a6fsTBOHnvXQLpNP2cmdxIowNO0pDmN1r7AilVCq8/4LtU8m+ujU
         8w2/IIndP0VhQt7vsDC3ZDuy2xDezvBKXyLn2OBTyxt2lwlxb+USsTDnAEq+C9l/p69D
         GYLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596530; x=1798201330;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
        b=CBYcQqP63ff5ZTYm5NEzWCEC9k8JW7gq7wfZUveXU/ZNfVeEo/3618SSl+yY14acdf
         c5o82YwuP28ySGy9PoEYhk5via3aw4/dqs+wMlxVPHKqPlsETNDGFIiVxedZFnPFGR2B
         HeB5BhxWvF4XrBT3wPtyjal8TY0jRiTmxZZhJJZ96YbTIsOR406OV6g39oDk0RmR2ApJ
         6tnrdkTnKmI3pNo71jzRakPUzVW1N1VoPvzS8wJFdF5KVonzY0j/APLs+0rgnUDVVc2I
         Nd5txHYTEAcgA7LVsjob3q1gy8ZYLNI8K2+t1qI4OO/X/GcA9LLnZSRVjyaTEsw1zBkT
         5PrA==
X-Forwarded-Encrypted: i=1; AL+hErF3Iyznu9UBVvJZr+fIHSVespBFEb99sqdphLnHI7ruU6svBZSUEq3QyKYE4knYSjwjh4V2FTZTRBvMt4gM@vger.kernel.org
X-Gm-Message-State: AB4q+uEIY+YXowB7GltpAAM7yRJ1gdoDyuq64+Jq6C6SQXku+VcQd5c3
	qqfmz3BUBenZ7X4/xDsh/6fddzTYW96beJRXpCm4TKbdo1AgrAY8Aq50/3NzjPIGn7Zb1zu6mnX
	dsHMmUSyApm1dDO3oY2jHI6yP5ZAS6OxQNJ1GJYMpCpBngb1sv0qjCjMtDGAX4dZMR8Xj
X-Gm-Gg: AZFdTZfkJKK/p2D+Upst5/kHel1FLzqUBFnLDFrup4OU1oCJwfPEkHdWfnm6Uvpnv4B
	NIa+qVCYDQlFeB384DYV7FmxpqLtsZcABIQ5JV1dc38TifxSFJeoluBAfsQieLkASqNwUW3aMgQ
	qWdeaJSDyS4dJTKywetXRCESXceJoxom5I0moKPkZbp72qFhkiX84BKjsn+h3QBA1zk/rrefug9
	H7GJm3qU+IgNYtxk2J7Mt50/nRpxmDsAFc7qpdXcnNHOYMNdA2L3XbFykA3rJwBEpWs2S3ohVjC
	pK2Sv40/+ctKpe2kB9sRpsVOZ0dMRAyLrfJPPmSKAnjTnkk6l/CIRjE24tiCePr3FHJ6mszaMj9
	2L60Xg46kjiE2A1A071J7z81h6TFi+x8skebUjEFBuK/hplDtD/Mzq/xHmW0PBFt4/PvZgi5kE0
	4ZjQpJDirDt/gfjg==
X-Received: by 2002:a05:6372:4587:b0:423:c44:d478 with SMTP id adf61e73a8af0-429e8f8ddcdmr5210058637.16.1797596530384;
        Fri, 18 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a05:6372:4587:b0:423:c44:d478 with SMTP id adf61e73a8af0-429e8f8ddcdmr5210019637.16.1797596529853;
        Fri, 18 Dec 2026 04:22:09 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm8683926a12.9.2026.12.18.04.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:22:09 -0800 (PST)
Date: Fri, 18 Dec 2026 17:52:02 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v8 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <gntr5zatdpj2xzu53mthpnshfgrrqsrdnsa5vxzo526d5nygrn@xsi64iyzhv6p>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
 <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>
 <20261217-acoustic-almond-bloodhound-c44b7f@quoll>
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
In-Reply-To: <20261217-acoustic-almond-bloodhound-c44b7f@quoll>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX7YCp7SUB0Vum
 Dtrvx5Yvy4O2OnnVizTi41tkND3Z8VWr7oltSr8KZ6Z+EViN0ene2T8ySs0B0gSbyicVm3GnqVw
 5+w6sNUYXG5h1SrET9EMRdrVjAkTHko=
X-Proofpoint-GUID: giwMj4HunqVub9XJorWQ8ceJjXrBaXat
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b252573 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nPDFQX7Ho9zWGPWsYgoA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX+Pi+S8Mp8KJx
 E1SG/XWrTzSij0QuWaQWRQGisaPy0pQip1Zmw1ohZ6zWzUjrR6VhzQ29o1VMVMvwrjtfnovcT8A
 cfjyaxK2MZH4a+Zbx6l7t34uiVblDVnoUXuRKWy3WIh7MY2oebOXkZBwIzGlDYRSM9ozx7UXR6B
 plGPt+hbWSEwiWj2mwsSrAxtcMlceZHOfRR/KIFRVs5WhpWT3GIr0TOfsD/ao50l5PkxGMHsHiV
 UuVBIqTLzz/6QoerpHEJj94EsAiPjnBZ5SdNxFmNneAy82ojt34+JCYWZ4UCC5xT4dnBGBo/kXU
 BPwtlxYK4sAbc0SZ1lz9qAEtjArGwuITf4wtsGo29hsoK+mKJV2wrAH5kwaq6+gfiyI/gFKgRp6
 L894VEDB21Yrf0tXPOl6CikIPOA/4cTvLwPe3cT+Z8J57uWzmgfQluPF+1LRmNWBQ2fwaz+DaeS
 /qO65lwbbbiiQkkJTew==
X-Proofpoint-ORIG-GUID: giwMj4HunqVub9XJorWQ8ceJjXrBaXat
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On Thu, Dec 17, 2026 at 08:21:32AM +0100, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:07:54PM +0530, Kamal Wadhwa wrote:
> > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > 
> > Some designs integrate the PMIC with the interrupt pin left
> > unconnected, deliberately. That of course compromises some
> > functionality, but the core function of programming the voltage
> > regulators remains there.
> > 
> > Use an allOf: if/then/else to keep interrupt-controller and the
> > interrupt-cells count tied together while allowing interrupts to be
> > described with either the 'interrupts' or 'interrupts-extended'
> > property, matching the existing in-tree qcom,pm8008 users.
> 
> You repeated the diff. Instead say why do you need to encode
> interrupt-cells dependency duplicating one from dtschema.

Sorry - explained it in detail here on newer v9 version  -
https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> > 
> > Also disallow #interrupt-cells in the else branch, alongside
> > interrupts, so that a node omitting interrupt-controller cannot still
> > declare #interrupt-cells and pass dtbs_check.
> > 
> > Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> > Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> > Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/mfd/qcom,pm8008.yaml          | 19 ++++++++++++++++---
> >  1 file changed, 16 insertions(+), 3 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > index 19db1cec4621..e409cd7e7bfb 100644
> > --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > @@ -113,7 +113,6 @@ properties:
> >  required:
> >    - compatible
> >    - reg
> > -  - interrupts
> >    - vdd-l1-l2-supply
> >    - vdd-l3-l4-supply
> >    - vdd-l5-supply
> > @@ -122,8 +121,6 @@ required:
> >    - gpio-controller
> >    - "#gpio-cells"
> >    - gpio-ranges
> > -  - interrupt-controller
> > -  - "#interrupt-cells"
> >    - "#thermal-sensor-cells"
> >  
> >  allOf:
> > @@ -141,6 +138,22 @@ allOf:
> >                  regulator-allowed-modes: false
> >                  regulator-initial-mode: false
> >  
> > +  - if:
> > +      required:
> > +        - interrupt-controller
> > +    then:
> > +      required:
> > +        - "#interrupt-cells"
> 
> Drop this one, core schema enforces it.

ACK - fixed in https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> > +      oneOf:
> > +        - required:
> > +            - interrupts
> > +        - required:
> > +            - interrupts-extended
> 
> Also I do not understand this. Expectation is to require interrupts, if
> dtschema has some limits requiring a quirk here, then your commit msg
> explains that.

Ack - added more about it here in new commit on new v9 version.
https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> Best regards,
> Krzysztof
> 

Regards,
Kamal 
